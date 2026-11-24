#!/usr/bin/env node
// Automated TypeScript (effect@4.x) <-> MoonBit (opraying/effect) API surface
// & module parity analyzer.
//
// Usage:
//   node scripts/check-parity.mjs                         # summary across all effect/* modules & MBT packages
//   node scripts/check-parity.mjs <filter...>             # drill down into matching module(s) or MBT package (e.g. effect/Effect, Stream, Sql)
//   node scripts/check-parity.mjs --missing [filter...]   # show only unbound candidates (with TS kind/signature hints)
//   node scripts/check-parity.mjs --signatures [filter...] # audit MoonBit vs TypeScript function signatures & channels
//   node scripts/check-parity.mjs --markdown <file.md>    # write full Markdown parity report
//   node scripts/check-parity.mjs --json                  # machine-readable JSON output
//   node scripts/check-parity.mjs --check                 # CI gate: 0 unclassified, 0 undocumented, 0 stale upstream, ratchet
import { spawnSync } from "node:child_process"
import { existsSync, mkdtempSync, readdirSync, readFileSync, rmSync, statSync, writeFileSync, writeSync } from "node:fs"
import { tmpdir } from "node:os"
import { join, resolve } from "node:path"
import { pathToFileURL } from "node:url"
import * as ast from "typescript/unstable/ast"
import { API } from "typescript/unstable/sync"
import {
  ALL_MBT_PACKAGES,
  AT_EFFECT_PACKAGES,
  EFFECT_MODULE_MAP,
  KNOWN_MBT_SERVICES,
  SEMANTIC_EQUIV,
  resolveEffectModuleInfo,
  resolveUpstreamTarget,
} from "./effect-manifest.mjs"
import { loadTsrsIR } from "./tsrs-ir.mjs"

const argv = process.argv.slice(2)
if (argv.includes("-h") || argv.includes("--help")) {
  console.log(`Usage: ./scripts/effect-build.sh parity [options] [filter...]

Options:
  --missing              Show only unbound candidates (with concise TS signatures)
  --signatures           Audit MoonBit vs TypeScript signatures (channels, capabilities, opaque ratio)
  --markdown <file.md>   Write structured Markdown parity report to <file.md>
  --json                 Emit machine-readable JSON parity report
  --check                CI gate: verify 0 unclassified, 0 undocumented MBT fns, 0 stale refs, ratchet
  -h, --help             Show this help message`)
  process.exit(0)
}

const checkMode = argv.includes("--check")
const jsonMode = argv.includes("--json")
const missingOnly = argv.includes("--missing")
const sigsOnly = argv.includes("--signatures")
const mdIdx = argv.indexOf("--markdown")
const mdOut = mdIdx >= 0 ? argv[mdIdx + 1] : undefined
if (mdIdx >= 0 && (!mdOut || mdOut.startsWith("--"))) {
  console.error("parity: --markdown requires an output file path")
  process.exit(2)
}
const filters = argv.filter((a, i) => !a.startsWith("--") && (mdIdx < 0 || i !== mdIdx + 1))

const snake = (s) =>
  s
    .replace(/([A-Z]+)([A-Z][a-z])/g, "$1_$2")
    .replace(/([a-z0-9])([A-Z])/g, "$1_$2")
    .toLowerCase()

// ---- 1. Complete classification of Effect 4.x public modules ------------------

// Single source of truth: populated from EFFECT_MODULE_MAP (plus wildcard entries below).
const BOUND_MODULES = {}
for (const [spec, info] of Object.entries(EFFECT_MODULE_MAP)) {
  if (!spec.endsWith("/*")) BOUND_MODULES[spec] = { ...info }
}

// Provided natively by MoonBit language syntax or moonbitlang/core standard library.
const MBT_STDLIB_MODULES = new Set([
  "effect/Array",
  "effect/BigDecimal",
  "effect/BigInt",
  "effect/Boolean",
  "effect/Bytes",
  "effect/Chunk",
  "effect/Combiner",
  "effect/Data",
  "effect/Equal",
  "effect/Equivalence",
  "effect/Filter",
  "effect/Formatter",
  "effect/Function",
  "effect/Glob",
  "effect/Graph",
  "effect/Hash",
  "effect/HashMap",
  "effect/HashRing",
  "effect/HashSet",
  "effect/Inspectable",
  "effect/Iterable",
  "effect/Match",
  "effect/MutableHashMap",
  "effect/MutableHashSet",
  "effect/MutableList",
  "effect/MutableRef",
  "effect/NonEmptyIterable",
  "effect/Number",
  "effect/Option",
  "effect/Order",
  "effect/Ordering",
  "effect/Predicate",
  "effect/Random",
  "effect/Rational",
  "effect/Record",
  "effect/Reducer",
  "effect/RegExp",
  "effect/Result",
  "effect/String",
  "effect/Struct",
  "effect/TextDiff",
  "effect/Trie",
  "effect/Tuple",
])

// TypeScript-only HKT / compiler / internal AST / protocol-wire helper modules.
const TS_PLUMBING_MODULES = new Set([
  "effect/Brand",
  "effect/Channel",
  "effect/ChannelSchema",
  "effect/Codegen",
  "effect/Differ",
  "effect/Effectable",
  "effect/ErrorReporter",
  "effect/ExecutionPlan",
  "effect/FiberHandle",
  "effect/HKT",
  "effect/JsonSchema",
  "effect/LayerMap",
  "effect/LayerRef",
  "effect/Newtype",
  "effect/Optic",
  "effect/PartitionedSemaphore",
  "effect/Pipeable",
  "effect/PrimaryKey",
  "effect/Pull",
  "effect/RcMap",
  "effect/RcRef",
  "effect/Redactable",
  "effect/References",
  "effect/Request",
  "effect/RequestResolver",
  "effect/Resource",
  "effect/Scheduler",
  "effect/SchemaAST",
  "effect/SchemaGetter",
  "effect/SchemaIssue",
  "effect/SchemaParser",
  "effect/SchemaRepresentation",
  "effect/SchemaTransformation",
  "effect/ScopedCache",
  "effect/ScopedRef",
  "effect/StandardSchema",
  "effect/Symbol",
  "effect/Take",
  "effect/TxChunk",
  "effect/TxDeferred",
  "effect/TxHashMap",
  "effect/TxHashSet",
  "effect/TxPriorityQueue",
  "effect/TxPubSub",
  "effect/TxQueue",
  "effect/TxReentrantLock",
  "effect/TxSemaphore",
  "effect/TxSubscriptionRef",
  "effect/Types",
  "effect/UndefinedOr",
  "effect/Unify",
  "effect/Utils",
  "effect/Version",
  "effect/ai/AiError",
  "effect/ai/AnthropicStructuredOutput",
  "effect/ai/Decision",
  "effect/ai/DecisionModel",
  "effect/ai/IdGenerator",
  "effect/ai/McpClientError",
  "effect/ai/McpSchema",
  "effect/ai/Model",
  "effect/ai/OpenAiStructuredOutput",
  "effect/ai/Response",
  "effect/ai/ResponseIdTracker",
  "effect/ai/Telemetry",
  "effect/ai/Tokenizer",
  "effect/ai/WorkloadIdentity",
  "effect/cli/CliError",
  "effect/cli/CliOutput",
  "effect/cli/CommandSpec",
  "effect/cli/Completions",
  "effect/cli/GlobalFlag",
  "effect/cli/HelpDoc",
  "effect/cli/Param",
  "effect/cli/Primitive",
  "effect/cli/Prompt",
  "effect/cli/TerminalCapabilities",
  "effect/crypto/Cipher",
  "effect/crypto/CryptoError",
  "effect/crypto/KeyFormat",
  "effect/devtools/DevToolsClient",
  "effect/devtools/DevToolsSchema",
  "effect/devtools/DevToolsServer",
  "effect/encoding/EncodingError",
  "effect/eventlog/Event",
  "effect/eventlog/EventLogMessage",
  "effect/eventlog/EventRow",
  "effect/graphql/GraphQLMiddleware",
  "effect/http/FindMyWay",
  "effect/http/HttpBody",
  "effect/http/HttpEffect",
  "effect/http/HttpIncomingMessage",
  "effect/http/HttpMethod",
  "effect/http/HttpPlatform",
  "effect/http/HttpServerRespondable",
  "effect/http/HttpStatus",
  "effect/http/HttpTraceContext",
  "effect/http/Mime",
  "effect/http/MultipartParser",
  "effect/http/ProblemDetails",
  "effect/http/Template",
  "effect/http/Url",
  "effect/http-api/HttpApiError",
  "effect/http-api/HttpApiMiddleware",
  "effect/http-api/HttpApiScalar",
  "effect/http-api/HttpApiSchema",
  "effect/http-api/HttpApiSecurity",
  "effect/http-api/HttpApiSwagger",
  "effect/http-api/HttpApiTest",
  "effect/jose/JoseError",
  "effect/observability/OtlpExporter",
  "effect/observability/OtlpLogger",
  "effect/observability/OtlpMetrics",
  "effect/observability/OtlpProxy",
  "effect/observability/OtlpResource",
  "effect/observability/OtlpSerialization",
  "effect/observability/OtlpTracer",
  "effect/persistence/Persistable",
  "effect/persistence/Persistence",
  "effect/process/CommandLine",
  "effect/protobuf/ProtobufDescriptorProto",
  "effect/reactivity/AsyncResult",
  "effect/reactivity/Hydration",
  "effect/rpc/RpcClientError",
  "effect/rpc/RpcMessage",
  "effect/rpc/RpcMiddleware",
  "effect/rpc/Utils",
  "effect/schema/Model",
  "effect/schema/SchemaAOTCompiler",
  "effect/schema/SchemaCompiler",
  "effect/schema/SchemaJITCompiler",
  "effect/schema/VariantSchema",
  "effect/sql/SqlConnection",
  "effect/sql/SqlModel",
  "effect/sql/SqlResolver",
  "effect/sql/SqlStream",
  "effect/testing/TestSchema",
])

// All 26 effect/* subpath domains & all 24 @effect/* packages are now bound (0 deferred modules).
const OUT_OF_SCOPE_PREFIXES = []
const OUT_OF_SCOPE_MODULES = new Set()

const TS_PLUMBING_PREFIXES = [
  "effect/http/MultipartParser/",
  "effect/schema/",
]

function classifyModule(spec) {
  if (Object.hasOwn(BOUND_MODULES, spec)) return "bound"
  if (MBT_STDLIB_MODULES.has(spec)) return "mbt_stdlib"
  if (TS_PLUMBING_MODULES.has(spec) || TS_PLUMBING_PREFIXES.some((p) => spec.startsWith(p))) return "ts_plumbing"
  if (OUT_OF_SCOPE_MODULES.has(spec) || OUT_OF_SCOPE_PREFIXES.some((p) => spec.startsWith(p))) {
    return "out_of_scope_host"
  }
  return "unclassified"
}

// SEMANTIC_EQUIV is imported from ./effect-manifest.mjs (single source of truth).

// Members superseded by native MoonBit syntax (`|>`, `match`, `gen`, `suberror`) or TS-only type guards.
const NATIVE_MBT_MEMBERS = new Set([
  "Do", "bind", "bindTo", "let", // @Effect.gen direct style
  "pipe", // MoonBit |> operator
  "catchTag", "catchTags", "catchReason", "catchReasons", // MoonBit exhaustive match on suberror
  "match", "matchCause", // MoonBit match on Exit / Cause / Result
  "gen", // @Effect.gen
])

const SKIP_PATTERNS = [
  /TypeId$/,
  /^TypeId$/,
  /^Variance$/,
  /^Symbol$/,
  /^_/,
  /^is[A-Z]/, // TS runtime unknown predicate guards (MoonBit is statically nominal)
  /^makeProto/,
  /^ Proto$/,
  /^Context$/,
]

// ---- 2. Walk upstream Effect modules -------------------------------------------

function walkDist(dir, rel = "") {
  const out = []
  for (const name of readdirSync(dir).sort()) {
    if (name === "internal") continue
    const p = join(dir, name)
    const r = rel ? `${rel}/${name}` : name
    if (statSync(p).isDirectory()) out.push(...walkDist(p, r))
    else if (name.endsWith(".d.ts") && name !== "index.d.ts") {
      out.push("effect/" + r.replace(/\.d\.ts$/, ""))
    }
  }
  return out
}

const allModules = walkDist("node_modules/effect/dist")
for (const spec of allModules) {
  const info = resolveEffectModuleInfo(spec)
  if (info) {
    if (!Object.hasOwn(BOUND_MODULES, spec)) BOUND_MODULES[spec] = info
    TS_PLUMBING_MODULES.delete(spec)
  }
}

// ---- 3. Scan MoonBit .mbti interfaces, FFI bindings & provenance tags --------

const ir = await loadTsrsIR()

const pkgs = readdirSync(".")
  .filter((d) => /^[A-Z]/.test(d) && statSync(d).isDirectory() && existsSync(join(d, "moon.pkg")))
  .sort()
if (pkgs.some((p) => !existsSync(join(p, "pkg.generated.mbti")))) {
  spawnSync("moon", ["info", "--target", "js"], { stdio: "inherit" })
}

const mbtExportsByPkg = new Map()
const mbtQualExportsByPkg = new Map()
const mbtFreeFnsByPkg = new Map()
const mbtMethodsByTypeByPkg = new Map()
const mbtTypesByPkg = new Map()
const mbtCtorsByPkg = new Map()
const mbtCountsByPkg = new Map()
const mbtFnSigsByPkg = new Map()
const mbtGenOpaqueTypesByPkg = new Map()

for (const p of pkgs) {
  const mbti = existsSync(join(p, "pkg.generated.mbti")) ? readFileSync(join(p, "pkg.generated.mbti"), "utf8") : ""
  const names = new Set()
  const qualNames = new Set()
  const freeFns = new Set()
  const methodsByType = new Map()
  const types = new Set()
  const ctors = new Set()
  const fnSigs = []
  let fnCount = 0

  for (const m of mbti.matchAll(/^pub(?:\([^)]*\))? (?:type|struct|enum|suberror|trait) (\w+)/gm)) {
    types.add(m[1])
  }
  for (const m of mbti.matchAll(/^pub(?:\([^)]*\))? (?:enum|suberror) (\w+)(?:\[[^\]]*\])? \{([\s\S]*?)^\}/gm)) {
    const owner = m[1]
    for (const line of m[2].split("\n")) {
      const c = /^\s*([A-Z]\w*)/.exec(line)
      if (c) ctors.add(`${owner}::${c[1]}`)
    }
  }
  for (const line of mbti.split("\n")) {
    const m = /^pub\s+(async\s+)?fn(?:\[([^\]]*)\])?\s+(?:(\w+)::)?(\w+)\(([\s\S]*)\)\s*->\s*([\s\S]+)$/.exec(line.trim())
    if (!m) continue
    fnCount++
    const isAsync = Boolean(m[1])
    const typeParams = m[2] ?? ""
    const recv = m[3]
    const method = m[4]
    const paramsText = m[5]
    const retText = m[6].trim()
    const qualName = recv ? `${recv}::${method}` : method
    fnSigs.push({ qualName, isMethod: Boolean(recv), isAsync, typeParams, paramsText, retText, sigLine: line.trim() })

    names.add(method)
    if (method.endsWith("_")) names.add(method.slice(0, -1))
    qualNames.add(qualName)
    if (recv) {
      if (!methodsByType.has(recv)) methodsByType.set(recv, new Set())
      methodsByType.get(recv).add(method)
      if (method.endsWith("_")) methodsByType.get(recv).add(method.slice(0, -1))
    } else {
      freeFns.add(method)
      if (method.endsWith("_")) freeFns.add(method.slice(0, -1))
    }
  }

  const genOpaque = new Set()
  const typesGenPath = join(p, "types.generated.mbt")
  if (existsSync(typesGenPath)) {
    const tt = readFileSync(typesGenPath, "utf8")
    for (const m of tt.matchAll(/^pub\s+type\s+(\w+)/gm)) genOpaque.add(m[1])
  }
  mbtGenOpaqueTypesByPkg.set(p, genOpaque)

  mbtExportsByPkg.set(p, names)
  mbtQualExportsByPkg.set(p, qualNames)
  mbtFreeFnsByPkg.set(p, freeFns)
  mbtMethodsByTypeByPkg.set(p, methodsByType)
  mbtTypesByPkg.set(p, types)
  mbtCtorsByPkg.set(p, ctors)
  mbtCountsByPkg.set(p, fnCount)
  mbtFnSigsByPkg.set(p, fnSigs)
}

function mbtSymbolExistsInPkg(pkg, sym) {
  if (!mbtExportsByPkg.has(pkg)) return false
  if (sym.includes("::")) {
    return (mbtQualExportsByPkg.get(pkg)?.has(sym) ?? false) || (mbtCtorsByPkg.get(pkg)?.has(sym) ?? false)
  }
  return (
    (mbtQualExportsByPkg.get(pkg)?.has(sym) ?? false) ||
    (mbtTypesByPkg.get(pkg)?.has(sym) ?? false) ||
    (mbtExportsByPkg.get(pkg)?.has(sym) ?? false)
  )
}

function verifySemanticTarget(targetPkgs, rawTarget) {
  const m = /^@([A-Z]\w*)\.(.+)$/.exec(rawTarget)
  if (m) {
    return mbtSymbolExistsInPkg(m[1], m[2])
  }
  return targetPkgs.some((tp) => mbtSymbolExistsInPkg(tp, rawTarget))
}

// Verify every entry in SEMANTIC_EQUIV against real .mbti symbols
const brokenSemanticTargets = []
for (const [spec, semMap] of Object.entries(SEMANTIC_EQUIV)) {
  if (!Object.hasOwn(BOUND_MODULES, spec)) {
    brokenSemanticTargets.push({ spec, tsName: "*", target: "(module not in BOUND_MODULES)" })
    continue
  }
  const info = BOUND_MODULES[spec]
  const targetPkgs = [info.pkg, ...(info.extraPkgs ?? [])]
  for (const [tsName, rawTargets] of Object.entries(semMap)) {
    const list = Array.isArray(rawTargets) ? rawTargets : [rawTargets]
    for (const t of list) {
      if (!verifySemanticTarget(targetPkgs, t)) {
        brokenSemanticTargets.push({ spec, tsName, target: t })
      }
    }
  }
}

// spec -> Set of TS export names directly referenced in .mbt FFI (#module, service.<m>, or Upstream tag)
const ffiBoundBySpec = new Map()
const addFfi = (spec, name) => {
  if (!ffiBoundBySpec.has(spec)) ffiBoundBySpec.set(spec, new Set())
  ffiBoundBySpec.get(spec).add(name)
}

// pkg -> Map<qualName, { file, isGenerated, kind, upstreamRef, extensionNote, resolvedTarget }>
const declProvenanceByPkg = new Map()
const staleUpstreamRefs = []

const mbtScanDirs = ["internal/ffi", ...pkgs]
for (const dir of mbtScanDirs) {
  if (!existsSync(dir)) continue
  const provMap = new Map()
  if (dir !== "internal/ffi") declProvenanceByPkg.set(dir, provMap)

  for (const file of readdirSync(dir).filter((f) => f.endsWith(".mbt") && !f.endsWith("_test.mbt")).sort()) {
    const src = readFileSync(join(dir, file), "utf8")
    const isGenerated = file.endsWith(".generated.mbt")
    for (const m of src.matchAll(/#module\("([^"]+)"\)\s*(?:pub\s+)?extern\s+"js"\s+fn\s+\w+\([\s\S]*?\)\s*->\s*[^\n=]+=\s*"([^"]+)"/g)) {
      addFfi(m[1], m[2])
    }
    for (const m of src.matchAll(/import\("([^"]+)"\)\.then\(\(\w+\)\s*=>\s*\w+\.(\w+)/g)) {
      addFfi(m[1], m[2])
    }
    for (const m of src.matchAll(/fn\s+service_id\s*\(\s*\)\s*(?:->\s*String\s*)?\{\s*"([^"]+)"/g)) {
      addFfi(m[1], m[1].split("/").pop())
    }
    const genSpec = /^\/\/ Generated.* by scripts\/gen-mbt\.mjs from (\S+?)(?:\.|\s|$)/.exec(src)?.[1]
    if (genSpec) {
      for (const m of src.matchAll(/=>\s*service\.(\w+)/g)) addFfi(genSpec, m[1])
    }

    if (dir === "internal/ffi") continue
    const lines = src.split("\n")
    for (let i = 0; i < lines.length; i++) {
      // Track single- or multi-line `pub extend Type with Trait::{m1, m2}` synthesized methods
      if (/^pub\s+extend\s+(\w+)\s+with\b/.test(lines[i])) {
        let extEnd = i
        let extText = lines[i]
        while (!extText.includes("}") && extEnd + 1 < lines.length && extEnd - i < 15) {
          extEnd++
          extText += " " + lines[extEnd].trim()
        }
        const mExt = /^pub\s+extend\s+(\w+)\s+with\s+[\w.@:]+\s*:\s*:\s*\{([^}]+)\}/.exec(extText)
        if (mExt) {
          const ty = mExt[1]
          for (const meth of mExt[2].split(",").map((x) => x.trim()).filter(Boolean)) {
            const qualName = `${ty}::${meth}`
            if (!provMap.has(qualName)) {
              provMap.set(qualName, {
                file,
                isGenerated,
                kind: isGenerated ? "extension-generated" : "extension-handwritten",
                extensionNote: `MoonBit trait extend`,
              })
            }
          }
        }
        continue
      }
      // Track single- or multi-line `pub [async] fn[...] [Type::]name(`
      let fnHeader = lines[i]
      if (/^pub\s+(?:async\s+)?fn\[/.test(lines[i]) && !/^pub\s+(?:async\s+)?fn\[[^\]]*\]/.test(lines[i])) {
        let j = i
        while (j + 1 < lines.length && j - i < 15 && !lines[j].includes("]")) {
          j++
          fnHeader += " " + lines[j].trim()
        }
      }
      const mFn = /^pub\s+(?:async\s+)?fn(?:\[[^\]]*\])?\s+(?:(\w+)::)?(\w+)\s*\(/.exec(fnHeader)
      if (!mFn) continue
      const qualName = mFn[1] ? `${mFn[1]}::${mFn[2]}` : mFn[2]
      let attrTop = i
      while (attrTop > 0 && /^#\S/.test(lines[attrTop - 1])) attrTop--
      let docTop = attrTop
      while (docTop > 0 && /^\/\/\/(?:$|\s|[^|])/.test(lines[docTop - 1])) {
        if (lines[docTop - 1].startsWith("///|")) break
        docTop--
      }
      const docText = lines.slice(docTop, attrTop).join("\n")
      const upMatch = /^\/\/\/\s*-\s*\*\*Upstream\*\*:\s*`([^`]+)`/m.exec(docText)
      const extMatch = /^\/\/\/\s*-\s*\*\*Extension\*\*:\s*(.+)$/m.exec(docText)
      if (upMatch) {
        const upstreamRef = upMatch[1].trim()
        const resolvedTarget = resolveUpstreamTarget(ir, upstreamRef)
        if (!resolvedTarget) {
          staleUpstreamRefs.push({ pkg: dir, file, line: i + 1, qualName, upstreamRef })
        } else {
          addFfi(resolvedTarget.spec, resolvedTarget.exportName)
          if (resolvedTarget.memberName) addFfi(resolvedTarget.spec, resolvedTarget.memberName)
        }
        provMap.set(qualName, {
          file,
          isGenerated,
          kind: isGenerated ? "upstream-generated" : "upstream-handwritten",
          upstreamRef,
          resolvedTarget,
        })
      } else if (extMatch) {
        provMap.set(qualName, {
          file,
          isGenerated,
          kind: isGenerated ? "extension-generated" : "extension-handwritten",
          extensionNote: extMatch[1].trim(),
        })
      } else if (!provMap.has(qualName)) {
        provMap.set(qualName, {
          file,
          isGenerated,
          kind: "undocumented",
        })
      }
    }
  }
}

// ---- 4. Extract TS exports & concise AST signatures (.d.ts + runtime) ----------

function cleanSnippet(src, node, maxLen = 72) {
  if (!node) return "unknown"
  const raw = src
    .slice(node.pos, node.end)
    .replace(/\/\*[\s\S]*?\*\//g, " ")
    .replace(/\/\/[^\n]*/g, " ")
    .replace(/\s+/g, " ")
    .trim()
  return raw.length > maxLen ? raw.slice(0, maxLen - 3) + "..." : raw
}

function summarizeCallable(src, params, retNode, maxLen = 92) {
  const ps = (params ?? []).map((p) => {
    const dots = p.dotDotDotToken ? "..." : ""
    const pName = p.name ? cleanSnippet(src, p.name, 20) : "_"
    const opt = p.questionToken ? "?" : ""
    const pType = p.type ? cleanSnippet(src, p.type, 28) : "unknown"
    return `${dots}${pName}${opt}: ${pType}`
  })
  const ret = retNode ? cleanSnippet(src, retNode, 48) : "void"
  const full = `(${ps.join(", ")}) -> ${ret}`
  return full.length > maxLen ? full.slice(0, maxLen - 3) + "..." : full
}

const distFile = (spec, ext) => resolve("node_modules/effect/dist", spec.replace(/^effect\//, "") + ext)
const boundSpecs = Object.keys(BOUND_MODULES).sort()
const dtsPaths = boundSpecs.map((s) => distFile(s, ".d.ts")).filter((p) => existsSync(p))

const K = ast.SyntaxKind
const work = mkdtempSync(join(tmpdir(), "parity-ts-"))
const dtsMembersBySpec = new Map()
const dtsMetaBySpec = new Map()
const api = new API({ cwd: work })
try {
  const tsconfig = join(work, "tsconfig.json")
  writeFileSync(tsconfig, JSON.stringify({ compilerOptions: { noEmit: true, skipLibCheck: true, types: [] }, files: dtsPaths }))
  const snapshot = api.updateSnapshot({ openProject: tsconfig })
  const program = snapshot.getProjects()[0]?.program
  for (const spec of boundSpecs) {
    const p = distFile(spec, ".d.ts")
    const sf = program?.getSourceFile(p)
    if (!sf) continue
    const src = sf.text ?? readFileSync(p, "utf8")
    const wantIfaces = new Set(BOUND_MODULES[spec].interfaces ?? [])
    const moduleBase = spec.split("/").pop()
    const ifaceMethods = new Set()
    const localMeta = new Map()
    const exportAliases = []

    const recordIfaceMember = (m) => {
      if ((m.kind === K.MethodSignature || m.kind === K.PropertySignature) && m.name?.kind === K.Identifier) {
        const mName = m.name.text
        ifaceMethods.add(mName)
        if (m.kind === K.MethodSignature) {
          localMeta.set(mName, { kind: "interface-method", sig: summarizeCallable(src, m.parameters, m.type) })
        } else if (m.type?.kind === K.FunctionType) {
          localMeta.set(mName, { kind: "interface-method", sig: summarizeCallable(src, m.type.parameters, m.type.type) })
        } else {
          localMeta.set(mName, { kind: "interface-method", sig: cleanSnippet(src, m.type, 76) })
        }
      }
    }

    for (const st of sf.statements) {
      if (st.kind === K.InterfaceDeclaration && st.name?.text) {
        if (wantIfaces.has(st.name.text) || st.name.text === moduleBase) {
          for (const m of st.members ?? []) recordIfaceMember(m)
        }
      } else if (st.kind === K.FunctionDeclaration && st.name?.text) {
        const fName = st.name.text
        const prev = localMeta.get(fName)
        if (!prev || st.type?.kind !== K.FunctionType) {
          localMeta.set(fName, { kind: "fn", sig: summarizeCallable(src, st.parameters, st.type) })
        }
      } else if (st.kind === K.ClassDeclaration && st.name?.text) {
        const heritage = st.heritageClauses?.map((h) => cleanSnippet(src, h, 64)).join(" ") ?? ""
        localMeta.set(st.name.text, { kind: "class", sig: heritage || `class ${st.name.text}` })
      } else if (st.kind === K.VariableStatement) {
        for (const decl of st.declarationList?.declarations ?? []) {
          if (decl.name?.kind !== K.Identifier) continue
          const vName = decl.name.text
          if (vName.endsWith("_base") && decl.type?.typeArguments?.[2]?.kind === K.TypeLiteral) {
            for (const m of decl.type.typeArguments[2].members ?? []) recordIfaceMember(m)
            continue
          }
          const tNode = decl.type
          if (!tNode) {
            localMeta.set(vName, { kind: "const", sig: "unknown" })
          } else if (tNode.kind === K.FunctionType) {
            localMeta.set(vName, { kind: "fn", sig: summarizeCallable(src, tNode.parameters, tNode.type) })
          } else if (tNode.kind === K.TypeLiteral && Array.isArray(tNode.members)) {
            const callSigs = tNode.members.filter((m) => m.kind === K.CallSignature)
            if (callSigs.length > 0) {
              const chosen = callSigs.find((m) => m.type?.kind !== K.FunctionType) ?? callSigs[callSigs.length - 1]
              localMeta.set(vName, { kind: "fn", sig: summarizeCallable(src, chosen.parameters, chosen.type) })
            } else {
              localMeta.set(vName, { kind: "const", sig: cleanSnippet(src, tNode, 80) })
            }
          } else {
            localMeta.set(vName, { kind: "const", sig: cleanSnippet(src, tNode, 80) })
          }
        }
      } else if (st.kind === K.ExportDeclaration && st.exportClause?.elements) {
        for (const el of st.exportClause.elements) {
          const exported = el.name?.text
          const local = el.propertyName?.text ?? exported
          if (exported && local && exported !== local) {
            exportAliases.push([local, exported])
          }
        }
      }
    }

    for (const [local, exported] of exportAliases) {
      if (!localMeta.has(exported) && localMeta.has(local)) {
        localMeta.set(exported, localMeta.get(local))
      }
    }

    dtsMembersBySpec.set(spec, ifaceMethods)
    dtsMetaBySpec.set(spec, localMeta)
  }
} finally {
  api.close()
  rmSync(work, { recursive: true, force: true })
}

const moduleReports = []
for (const spec of boundSpecs) {
  const info = BOUND_MODULES[spec]
  const jsPath = distFile(spec, ".js")
  const rtMod = existsSync(jsPath) ? await import(pathToFileURL(jsPath).href) : {}
  const rtKeys = Object.keys(rtMod)
  const ifaceKeys = [...(dtsMembersBySpec.get(spec) ?? [])]
  const metaMap = dtsMetaBySpec.get(spec) ?? new Map()
  const rawAll = [...new Set([...rtKeys, ...ifaceKeys])].sort()

  const targetPkgs = [info.pkg, ...(info.extraPkgs ?? [])]
  const moduleBase = spec.split("/").pop()
  const recvTypes = info.mbtTypes ?? [moduleBase]

  // Collect valid receiver methods for this module and package-level free functions
  const mbtMethodMap = new Map() // snake_name -> "Type::method"
  for (const tp of targetPkgs) {
    const byType = mbtMethodsByTypeByPkg.get(tp)
    if (!byType) continue
    for (const rt of recvTypes) {
      const mSet = byType.get(rt)
      if (!mSet) continue
      for (const mName of mSet) {
        if (!mbtMethodMap.has(mName)) mbtMethodMap.set(mName, `${rt}::${mName}`)
      }
    }
  }
  const mbtFreeFns = new Map() // snake_name -> qualified free fn
  for (const tp of targetPkgs) {
    // In Effect/, free functions belong to effect/Effect (other modules in Effect/ use qualified types or SEMANTIC_EQUIV)
    if (tp === "Effect" && moduleBase !== "Effect") continue
    for (const fnName of mbtFreeFnsByPkg.get(tp) ?? []) {
      if (!mbtFreeFns.has(fnName)) {
        mbtFreeFns.set(fnName, tp === info.pkg ? fnName : `@${tp}.${fnName}`)
      }
    }
  }
  const mbtTypeMap = new Map() // PascalName -> qualified type
  for (const tp of targetPkgs) {
    for (const tName of mbtTypesByPkg.get(tp) ?? []) {
      if (!mbtTypeMap.has(tName)) {
        mbtTypeMap.set(tName, tp === info.pkg ? `${tp}::${tName}` : `@${tp}.${tName}`)
      }
    }
  }

  const directFfi = ffiBoundBySpec.get(spec) ?? new Set()
  const semMap = Object.hasOwn(SEMANTIC_EQUIV, spec) ? SEMANTIC_EQUIV[spec] : {}
  const rawSet = new Set(rawAll)
  for (const tsKey of Object.keys(semMap)) {
    if (!rawSet.has(tsKey)) {
      brokenSemanticTargets.push({ spec, tsName: tsKey, target: "(TS export missing in upstream module)" })
    }
  }

  const bound = []
  const nativeMbt = []
  const skipped = []
  const unbound = []
  const unboundDetails = []

  for (const name of rawAll) {
    if (Object.hasOwn(semMap, name)) {
      const rawTargets = semMap[name]
      const how = Array.isArray(rawTargets) ? rawTargets.join(" / ") : rawTargets
      bound.push({ ts: name, how })
      continue
    }
    if (name === moduleBase && mbtTypeMap.has(moduleBase)) {
      bound.push({ ts: name, how: mbtTypeMap.get(moduleBase) })
      continue
    }
    if (SKIP_PATTERNS.some((re) => re.test(name))) {
      skipped.push(name)
      continue
    }
    if (directFfi.has(name)) {
      bound.push({ ts: name, how: `ffi:${name}` })
      continue
    }
    if (/^[A-Z]/.test(name)) {
      if (mbtTypeMap.has(name)) {
        bound.push({ ts: name, how: mbtTypeMap.get(name) })
        continue
      }
    } else {
      const sn = snake(name)
      const hit =
        mbtMethodMap.get(sn) ??
        mbtMethodMap.get(sn + "_") ??
        mbtFreeFns.get(sn) ??
        mbtFreeFns.get(sn + "_")
      if (hit) {
        bound.push({ ts: name, how: hit })
        continue
      }
    }
    if (NATIVE_MBT_MEMBERS.has(name)) {
      nativeMbt.push(name)
      continue
    }
    const astInfo = metaMap.get(name)
    const fallbackKind = Object.hasOwn(rtMod, name) && typeof rtMod[name] === "function" ? "fn" : "const"
    const detail = astInfo ?? { kind: fallbackKind, sig: fallbackKind }
    unbound.push(name)
    unboundDetails.push({ name, kind: detail.kind, sig: detail.sig })
  }

  const actionableTotal = bound.length + nativeMbt.length + unbound.length
  const covered = bound.length + nativeMbt.length
  moduleReports.push({
    spec,
    pkg: info.pkg,
    extraPkgs: info.extraPkgs ?? [],
    totalRaw: rawAll.length,
    actionableTotal,
    covered,
    bound,
    nativeMbt,
    skipped,
    unbound,
    unboundDetails,
    pct: actionableTotal === 0 ? 100 : Math.round((covered / actionableTotal) * 1000) / 10,
  })
}

// ---- 5. Summarize module-level classification ----------------------------------

const buckets = { bound: [], mbt_stdlib: [], ts_plumbing: [], out_of_scope_host: [], unclassified: [] }
for (const m of allModules) {
  buckets[classifyModule(m)].push(m)
}

const totalBoundMembers = moduleReports.reduce((s, r) => s + r.bound.length, 0)
const totalNativeMembers = moduleReports.reduce((s, r) => s + r.nativeMbt.length, 0)
const totalUnboundMembers = moduleReports.reduce((s, r) => s + r.unbound.length, 0)
const totalActionable = totalBoundMembers + totalNativeMembers + totalUnboundMembers
const totalMbtPubFns = [...mbtCountsByPkg.values()].reduce((a, b) => a + b, 0)
// Phase 9 Round 2 (#8) removed 42 uncallable fallback-E/R signatures + 5 `selfOrOptions` overloads (3,786 clean bound members).
const MIN_BOUND_RATCHET = 3750

const provenanceCounts = {
  "upstream-generated": 0,
  "upstream-handwritten": 0,
  "extension-generated": 0,
  "extension-handwritten": 0,
  undocumented: 0,
}
const undocumentedSymbols = []
const provenanceByPkg = new Map()

function detectMbtReturnChannel(retText, isMethod) {
  const r = retText.trim()
  if (r.startsWith("@Effect.Layer[") || r.startsWith("Layer[")) return "layer"
  if (r.startsWith("@Effect.Effect[") || r.startsWith("Effect[")) return "effect"
  if (r.startsWith("@Stream.Stream[") || r.startsWith("Stream[")) return "stream"
  if (r.startsWith("@Stream.Sink[") || r.startsWith("Sink[")) return "sink"
  if (r.endsWith("?")) return "option"
  if (r.startsWith("Result[") || /\braise\b/.test(r)) return "result"
  return isMethod ? "sync" : "sync"
}

function detectTsReturnChannel(exp) {
  if (!exp) return "unknown"
  if (exp.kind === "layer" || exp.returnShape?.kind === "layer") return "layer"
  if (exp.kind === "service") return "service"
  if (exp.kind === "reference") return "reference"
  if (exp.returnShape?.kind === "effect") return "effect"
  if (exp.returnShape?.kind === "stream") return "stream"
  if (exp.returnShape?.kind === "sink") return "sink"
  const rt = (exp.returnType ?? "").trim()
  if (/^(?:Option\.)?Option</.test(rt) || exp.returnNullable) return "option"
  // Check top-level union for `| undefined` or `| null` (not nested inside object/function types)
  const topUnionParts = (() => {
    const out = []
    let depth = 0
    let cur = ""
    for (const ch of rt) {
      if ("(<[{".includes(ch)) depth++
      else if (")>]}".includes(ch)) depth--
      if (ch === "|" && depth === 0) {
        out.push(cur.trim())
        cur = ""
      } else cur += ch
    }
    if (cur.trim()) out.push(cur.trim())
    return out
  })()
  if (topUnionParts.length > 1 && (topUnionParts.includes("undefined") || topUnionParts.includes("null"))) return "option"
  if (/^(?:Result\.)?Result</.test(rt)) return "result"
  if (rt.startsWith("Layer<")) return "layer"
  if (rt.startsWith("Effect<")) return "effect"
  if (rt.startsWith("Stream<")) return "stream"
  if (rt.startsWith("Sink<")) return "sink"
  return "sync"
}

function splitTopLevelParams(paramsText) {
  if (!paramsText.trim()) return []
  const out = []
  let depth = 0
  let cur = ""
  for (const ch of paramsText) {
    if ("(<[{".includes(ch)) depth++
    else if (")>]}".includes(ch)) depth--
    if (ch === "," && depth === 0) {
      if (cur.trim()) out.push(cur.trim())
      cur = ""
    } else cur += ch
  }
  if (cur.trim()) out.push(cur.trim())
  return out
}

const atPkgNamesSet = new Set(Object.values(AT_EFFECT_PACKAGES).map((x) => x.pkg))
const sigAudit = {
  compared: 0,
  channelAligned: 0,
  channelMismatches: [],
  capabilityAligned: 0,
  opaqueParamsOrRet: 0,
  totalParamsChecked: 0,
}

for (const p of pkgs) {
  const fnSigs = mbtFnSigsByPkg.get(p) ?? []
  const provMap = declProvenanceByPkg.get(p) ?? new Map()
  const genOpaqueSet = mbtGenOpaqueTypesByPkg.get(p) ?? new Set()
  const pkgCounts = {
    "upstream-generated": 0,
    "upstream-handwritten": 0,
    "extension-generated": 0,
    "extension-handwritten": 0,
    undocumented: 0,
  }
  for (const fnSig of fnSigs) {
    const prov = provMap.get(fnSig.qualName)
    const bucket = prov?.kind ?? "undocumented"
    pkgCounts[bucket] = (pkgCounts[bucket] ?? 0) + 1
    provenanceCounts[bucket] = (provenanceCounts[bucket] ?? 0) + 1
    if (bucket === "undocumented") {
      undocumentedSymbols.push({ pkg: p, qualName: fnSig.qualName, sigLine: fnSig.sigLine })
    }
    if ((bucket === "upstream-generated" || bucket === "upstream-handwritten") && prov?.resolvedTarget?.exp) {
      const exp = prov.resolvedTarget.exp
      const tsChan = detectTsReturnChannel(exp)
      const mbtChan = detectMbtReturnChannel(fnSig.retText, fnSig.isMethod)
      if (tsChan !== "unknown" && tsChan !== "service" && tsChan !== "reference") {
        sigAudit.compared++
        const isAtLiftedSync = atPkgNamesSet.has(p) && (tsChan === "sync" || tsChan === "option") && mbtChan === "effect"
        if (
          tsChan === mbtChan ||
          isAtLiftedSync ||
          (bucket === "upstream-handwritten" && mbtChan === "effect" && tsChan === "sync") ||
          (tsChan === "stream" && (mbtChan === "stream" || mbtChan === "effect"))
        ) {
          sigAudit.channelAligned++
        } else {
          sigAudit.channelMismatches.push({
            pkg: p,
            qualName: fnSig.qualName,
            upstreamRef: prov.upstreamRef,
            tsChan,
            mbtChan,
          })
        }
      }
      if (bucket === "upstream-generated") {
        const rawReq = exp.kind === "layer" ? exp.rIn : exp.returnShape?.rIn ?? exp.returnShape?.r
        if (rawReq && rawReq !== "never") {
          for (const part of rawReq.split("|")) {
            const c = part.replace(/.*\./, "").replace(/<[\s\S]*>$/, "").trim()
            if (Object.hasOwn(KNOWN_MBT_SERVICES, c)) {
              const trShort = KNOWN_MBT_SERVICES[c].trait.replace(/^@[^.]+\./, "")
              if (KNOWN_MBT_SERVICES[c].pkg === p || fnSig.typeParams.includes(trShort)) {
                sigAudit.capabilityAligned++
                break
              }
            }
          }
        }
        const ps = splitTopLevelParams(fnSig.paramsText)
        sigAudit.totalParamsChecked += ps.length
        for (const prm of ps) {
          const idents = prm.match(/\b[A-Z][A-Za-z0-9]*\b/g) ?? []
          if (idents.some((id) => genOpaqueSet.has(id))) sigAudit.opaqueParamsOrRet++
        }
      }
    }
  }
  provenanceByPkg.set(p, pkgCounts)
}

const atPkgReports = []
for (const [atPkg, info] of Object.entries(AT_EFFECT_PACKAGES)) {
  const pkgName = info.pkg
  const mods = Object.values(ir.modules).filter((m) => m.pkgName === atPkg)
  const mbtNames = mbtExportsByPkg.get(pkgName) ?? new Set()
  const mbtTypes = mbtTypesByPkg.get(pkgName) ?? new Set()
  let atActionable = 0
  let atBound = 0
  for (const mod of mods) {
    const directFfi = ffiBoundBySpec.get(mod.spec) ?? new Set()
    const seenExp = new Set()
    for (const exp of mod.exports ?? []) {
      const name = exp.name
      if (!name || seenExp.has(name)) continue
      seenExp.add(name)
      if (SKIP_PATTERNS.some((re) => re.test(name))) continue
      if (NATIVE_MBT_MEMBERS.has(name)) {
        atActionable++
        atBound++
        continue
      }
      atActionable++
      const sn = snake(name)
      const modPrefix = snake(mod.spec.split("/").pop())
      if (
        directFfi.has(name) ||
        mbtTypes.has(name) ||
        mbtNames.has(sn) ||
        mbtNames.has(sn + "_") ||
        mbtNames.has(`${modPrefix}_${sn}`) ||
        mbtNames.has(`${modPrefix}_${sn}_`)
      ) {
        atBound++
      }
    }
  }
  const pct = atActionable === 0 ? 100 : Math.round((atBound / atActionable) * 1000) / 10
  atPkgReports.push({
    atPkg,
    mbtPkg: pkgName,
    mbtPubFns: mbtCountsByPkg.get(pkgName) ?? 0,
    modules: mods.length,
    bound: atBound,
    actionableTotal: atActionable,
    pct,
  })
}
const totalAtModules = atPkgReports.reduce((s, r) => s + r.modules, 0)
const totalAtBound = atPkgReports.reduce((s, r) => s + r.bound, 0)
const totalAtActionable = atPkgReports.reduce((s, r) => s + r.actionableTotal, 0)

// Aggregate by MoonBit package
const byPkg = new Map()
for (const p of pkgs) {
  byPkg.set(p, { pkg: p, mbtPubFns: mbtCountsByPkg.get(p) ?? 0, modules: [], bound: 0, nativeMbt: 0, unbound: 0 })
}
for (const r of moduleReports) {
  const row = byPkg.get(r.pkg)
  if (!row) continue
  row.modules.push(r.spec)
  row.bound += r.bound.length
  row.nativeMbt += r.nativeMbt.length
  row.unbound += r.unbound.length
}

const writeStdout = (text) => {
  writeSync(1, text.endsWith("\n") ? text : text + "\n")
}

// ---- 6. Output modes & CI Gate -------------------------------------------------

if (jsonMode) {
  writeStdout(
    JSON.stringify(
      {
        effectVersion: JSON.parse(readFileSync("node_modules/effect/package.json", "utf8")).version,
        minBoundRatchet: MIN_BOUND_RATCHET,
        brokenSemanticTargets,
        staleUpstreamRefs,
        undocumentedSymbols,
        provenance: provenanceCounts,
        signatures: sigAudit,
        modules: {
          total: allModules.length,
          bound: buckets.bound.length,
          mbt_stdlib: buckets.mbt_stdlib.length,
          ts_plumbing: buckets.ts_plumbing.length,
          out_of_scope_host: buckets.out_of_scope_host.length,
          unclassified: buckets.unclassified,
        },
        members: {
          mbtPubFns: totalMbtPubFns,
          bound: totalBoundMembers,
          nativeMbt: totalNativeMembers,
          unbound: totalUnboundMembers,
          actionableTotal: totalActionable,
          coveragePct: Math.round(((totalBoundMembers + totalNativeMembers) / totalActionable) * 1000) / 10,
        },
        packages: [...byPkg.values()],
        atEffectPackages: atPkgReports,
        moduleReports,
      },
      null,
      2,
    ),
  )
} else {
  if (mdOut) {
    const ver = JSON.parse(readFileSync("node_modules/effect/package.json", "utf8")).version
    const nPkgs = ALL_MBT_PACKAGES.length
    const lines = [
      `# TypeScript (\`effect@${ver}\` + 24 \`@effect/*\` Packages) <-> MoonBit (\`opraying/effect\`) API Parity Report`,
      "",
      "Generated automatically by `./scripts/effect-build.sh parity --markdown` from `node_modules/effect/dist/**/*.d.ts`, `tsrs` semantic IR (`_build/tsrs-ir.json`), and `*/pkg.generated.mbti`.",
      "",
      "## 1. Upstream `effect/*` Module Coverage Summary (26 / 26 Subpath Domains)",
      "",
      "| Category | Module Count | Share | Meaning |",
      "| :--- | ---: | ---: | :--- |",
      `| **Bound in \`opraying/effect\`** | **${buckets.bound.length}** | ${((buckets.bound.length / allModules.length) * 100).toFixed(1)}% | Mapped to the ${nPkgs} public MoonBit packages and audited below |`,
      `| **MoonBit Stdlib / Syntax (\`mbt_stdlib\`)** | **${buckets.mbt_stdlib.length}** | ${((buckets.mbt_stdlib.length / allModules.length) * 100).toFixed(1)}% | Idiomatic in \`moonbitlang/core\` (\`Option\`, \`Result\`, \`Array\`, \`Map\`, \`String\`, \`|>\`, \`match\`) |`,
      `| **TS Type/Compiler Plumbing (\`ts_plumbing\`)** | **${buckets.ts_plumbing.length}** | ${((buckets.ts_plumbing.length / allModules.length) * 100).toFixed(1)}% | HKT, \`Pipeable\`, \`Brand\`, internal AST/wire helpers not exposed to end users |`,
      `| **Deferred Host/Server (\`out_of_scope_host\`)** | **${buckets.out_of_scope_host.length}** | ${((buckets.out_of_scope_host.length / allModules.length) * 100).toFixed(1)}% | Must stay **0** (100% ecosystem domain alignment) |`,
      `| **Unclassified** | **${buckets.unclassified.length}** | ${((buckets.unclassified.length / allModules.length) * 100).toFixed(1)}% | Must stay **0** in CI (flags new modules when upgrading \`effect\`) |`,
      `| **Total \`effect/*\` Modules** | **${allModules.length}** | 100.0% | All non-internal modules in \`effect@${ver}\` |`,
      "",
      `- **MoonBit public functions/methods across ${pkgs.length} packages**: **${totalMbtPubFns}**`,
      `- **Verified \`SEMANTIC_EQUIV\` broken targets**: **${brokenSemanticTargets.length}**`,
      `- **Bound + MoonBit-native members across ${buckets.bound.length} bound \`effect/*\` modules**: **${totalBoundMembers + totalNativeMembers} / ${totalActionable}** (**${(((totalBoundMembers + totalNativeMembers) / totalActionable) * 100).toFixed(1)}%**, bound=${totalBoundMembers}, native=${totalNativeMembers})`,
      `- **Official \`@effect/*\` packages bound**: **${atPkgReports.filter((r) => r.bound > 0 || r.mbtPubFns > 0).length} / ${atPkgReports.length}** (${totalAtModules} submodules, ${totalAtBound} / ${totalAtActionable} TS exports matched)`,
      "",
      "## 2. Official `@effect/*` Package Coverage (24 / 24 Packages)",
      "",
      "| NPM Package | MoonBit Package | Public MBT Fns | TS Modules | Exports Bound | Actionable | Coverage |",
      "| :--- | :--- | ---: | ---: | ---: | ---: | ---: |",
      ...atPkgReports.map(
        (r) =>
          `| \`${r.atPkg}\` | \`${r.mbtPkg}\` | ${r.mbtPubFns} | ${r.modules} | ${r.bound} | ${r.actionableTotal} | ${r.pct.toFixed(1)}% |`,
      ),
      "",
      `## 3. Per-Package Summary (${pkgs.length} Public Packages)`,
      "",
      "| MoonBit Package | Public MBT Fns | Bound `effect/*` Modules | TS Members Bound (`✓`) | Native MBT (`⊕`) | Unbound Candidates (`·`) | Coverage |",
      "| :--- | ---: | ---: | ---: | ---: | ---: | ---: |",
      ...[...byPkg.values()].map((r) => {
        const tot = r.bound + r.nativeMbt + r.unbound
        const pct = tot === 0 ? "100.0%" : (((r.bound + r.nativeMbt) / tot) * 100).toFixed(1) + "%"
        return `| \`${r.pkg}\` | ${r.mbtPubFns} | ${r.modules.length} | ${r.bound} | ${r.nativeMbt} | ${r.unbound} | ${pct} |`
      }),
      "",
      "## 4. `effect/*` Module-by-Module Member Breakdown",
      "",
      "| Effect Module | MBT Package | Covered / Actionable | Coverage | Sample Unbound Candidates |",
      "| :--- | :--- | ---: | ---: | :--- |",
      ...moduleReports.map((r) => {
        const sample =
          r.unboundDetails
            .slice(0, 6)
            .map((u) => `\`${u.name}\` (${u.kind})`)
            .join(", ") || "—"
        return `| \`${r.spec}\` | \`${r.pkg}\` | ${r.covered} / ${r.actionableTotal} | ${r.pct.toFixed(1)}% | ${sample} |`
      }),
      "",
      "## 5. Reverse Provenance & Signature Audit (All Exposed MoonBit Functions)",
      "",
      `| Classification | Symbol Count | Notes |`,
      `| :--- | ---: | :--- |`,
      `| **Upstream Generated (\`- **Upstream**:\` in \`.generated.mbt\`)** | **${provenanceCounts["upstream-generated"]}** | Auto-generated directly from \`effect@4.1.5\` / \`@effect/*\` IR in source order |`,
      `| **Upstream Hand-Written (\`- **Upstream**:\` in hand \`.mbt\`)** | **${provenanceCounts["upstream-handwritten"]}** | Curated MoonBit wrappers traced to upstream exports & doc links |`,
      `| **MoonBit Extensions (\`- **Extension**:\` / \`extend\`)** | **${provenanceCounts["extension-handwritten"] + provenanceCounts["extension-generated"]}** | Direct-style \`gen\`/\`do\`, \`bind\`, capability \`Has*\`, trait/FFI helpers |`,
      `| **Undocumented (\`pkg.generated.mbti\` untracked)** | **${provenanceCounts.undocumented}** | Must stay **0** in CI |`,
      `| **Stale \`- **Upstream**:\` References** | **${staleUpstreamRefs.length}** | Must stay **0** in CI |`,
      "",
      `- **Return-channel alignment**: **${sigAudit.channelAligned} / ${sigAudit.compared}** upstream-traced functions match Effect/Layer/Stream/Sink/Option/Result/Sync semantics`,
      `- **Generated opaque-handle parameter rate**: **${sigAudit.opaqueParamsOrRet} / ${sigAudit.totalParamsChecked}** (${sigAudit.totalParamsChecked ? ((sigAudit.opaqueParamsOrRet / sigAudit.totalParamsChecked) * 100).toFixed(1) : "0.0"}%)`,
      "",
    ]
    writeFileSync(mdOut, lines.join("\n"))
    writeStdout(`parity: wrote ${mdOut} (${allModules.length} effect/* + ${atPkgReports.length} @effect/* packages, ${totalBoundMembers} bound effect/* members, ${totalAtBound} @effect/* members, ${totalMbtPubFns} MBT pub fns)`)
  }

  if (sigsOnly) {
    const outLines = [
      `=== Reverse Provenance & Signature Audit (${totalMbtPubFns} MBT pub fns across ${pkgs.length} pkgs) ===`,
      `Provenance: upstream-generated=${provenanceCounts["upstream-generated"]}, upstream-handwritten=${provenanceCounts["upstream-handwritten"]}, extension-handwritten=${provenanceCounts["extension-handwritten"]}, extension-generated=${provenanceCounts["extension-generated"]}, undocumented=${provenanceCounts.undocumented}, stale-upstream=${staleUpstreamRefs.length}`,
      `Signatures: channel-aligned=${sigAudit.channelAligned}/${sigAudit.compared}, mismatches=${sigAudit.channelMismatches.length}, opaque-param-rate=${sigAudit.totalParamsChecked ? ((sigAudit.opaqueParamsOrRet / sigAudit.totalParamsChecked) * 100).toFixed(1) : "0.0"}%`,
    ]
    if (sigAudit.channelMismatches.length > 0) {
      outLines.push("\nReturn-channel differences:")
      for (const cm of sigAudit.channelMismatches.slice(0, 40)) {
        outLines.push(`  - @${cm.pkg}.${cm.qualName} (${cm.upstreamRef}): TS=${cm.tsChan}, MBT=${cm.mbtChan}`)
      }
    }
    if (undocumentedSymbols.length > 0) {
      outLines.push("\nUndocumented MBT symbols:")
      for (const u of undocumentedSymbols.slice(0, 40)) {
        outLines.push(`  - @${u.pkg}.${u.qualName}: ${u.sigLine}`)
      }
    }
    writeStdout(outLines.join("\n"))
  }

  if (filters.length > 0 || missingOnly) {
    const matched =
      filters.length === 0
        ? moduleReports
        : moduleReports.filter((r) =>
            filters.some(
              (f) => r.spec.toLowerCase().includes(f.toLowerCase()) || r.pkg.toLowerCase() === f.toLowerCase(),
            ),
          )
    if (matched.length === 0) {
      console.error(`parity: no bound module or package matched: ${filters.join(", ")}`)
      process.exit(1)
    }
    const visible = missingOnly ? matched.filter((r) => r.unboundDetails.length > 0) : matched
    const outLines = []
    if (visible.length === 0) {
      outLines.push("parity: 0 unbound candidates across matched module(s)")
    }
    for (const r of visible) {
      outLines.push(`\n=== ${r.spec} -> @${r.pkg} (${r.covered}/${r.actionableTotal} covered, ${r.pct}%) ===`)
      if (!missingOnly) {
        outLines.push(`  Bound (${r.bound.length}): ${r.bound.map((b) => `${b.ts} -> ${b.how}`).join(", ") || "(none)"}`)
        if (r.nativeMbt.length > 0) {
          outLines.push(`  Native MBT ⊕ (${r.nativeMbt.length}): ${r.nativeMbt.join(", ")}`)
        }
      }
      if (r.unboundDetails.length === 0) {
        outLines.push("  Unbound (0): (none)")
      } else {
        outLines.push(`  Unbound (${r.unboundDetails.length}):`)
        for (const u of r.unboundDetails) {
          outLines.push(`    - ${u.name} [${u.kind}] ${u.sig}`)
        }
      }
    }
    writeStdout(outLines.join("\n"))
  } else if (!mdOut && !sigsOnly) {
    const outLines = [
      `=== Effect TS <-> MoonBit Parity Summary (${allModules.length} effect/* modules + ${atPkgReports.length} @effect/* packages) ===`,
      `Modules: bound=${buckets.bound.length}, mbt_stdlib=${buckets.mbt_stdlib.length}, ts_plumbing=${buckets.ts_plumbing.length}, out_of_scope=${buckets.out_of_scope_host.length}, unclassified=${buckets.unclassified.length}`,
      `@effect/* packages: ${atPkgReports.filter((r) => r.bound > 0 || r.mbtPubFns > 0).length}/${atPkgReports.length} bound (${totalAtModules} submodules, ${totalAtBound}/${totalAtActionable} TS exports)`,
      `Members (across ${buckets.bound.length} bound effect/* modules): bound=${totalBoundMembers}, native_mbt=${totalNativeMembers}, unbound=${totalUnboundMembers} -> ${totalBoundMembers + totalNativeMembers}/${totalActionable} (${(((totalBoundMembers + totalNativeMembers) / totalActionable) * 100).toFixed(1)}%), total MBT pub fns=${totalMbtPubFns}`,
      "",
      "Package          MBT Fns  Mods  Bound  Native  Unbound  Coverage",
      "---------------  -------  ----  -----  ------  -------  --------",
      ...[...byPkg.values()].map((r) => {
        const tot = r.bound + r.nativeMbt + r.unbound
        const pct = tot === 0 ? "100.0%" : (((r.bound + r.nativeMbt) / tot) * 100).toFixed(1) + "%"
        return `${r.pkg.padEnd(15)}  ${String(r.mbtPubFns).padStart(7)}  ${String(r.modules.length).padStart(4)}  ${String(r.bound).padStart(5)}  ${String(r.nativeMbt).padStart(6)}  ${String(r.unbound).padStart(7)}  ${pct.padStart(8)}`
      }),
    ]
    writeStdout(outLines.join("\n"))
  }
}

let gateFailed = false
if (buckets.unclassified.length > 0) {
  console.error(`\nparity: ${buckets.unclassified.length} unclassified Effect module(s):`)
  for (const u of buckets.unclassified) console.error(`  - ${u}`)
  gateFailed = true
}
if (buckets.out_of_scope_host.length > 0) {
  console.error(`\nparity: ${buckets.out_of_scope_host.length} deferred out_of_scope_host module(s) remain (must be 0)`)
  gateFailed = true
}
const missingAtPkgs = atPkgReports.filter((r) => r.bound === 0 && r.mbtPubFns === 0)
if (missingAtPkgs.length > 0) {
  console.error(`\nparity: ${missingAtPkgs.length} @effect/* package(s) unbound: ${missingAtPkgs.map((r) => r.atPkg).join(", ")}`)
  gateFailed = true
}
if (brokenSemanticTargets.length > 0) {
  console.error(`\nparity: ${brokenSemanticTargets.length} broken SEMANTIC_EQUIV target(s):`)
  for (const b of brokenSemanticTargets) {
    console.error(`  - ${b.spec}.${b.tsName} -> ${b.target} (missing in pkg.generated.mbti)`)
  }
  gateFailed = true
}
if (undocumentedSymbols.length > 0) {
  console.error(`\nparity: ${undocumentedSymbols.length} undocumented MoonBit pub fn(s) (missing Upstream/Extension tag):`)
  for (const u of undocumentedSymbols.slice(0, 30)) {
    console.error(`  - @${u.pkg}.${u.qualName}`)
  }
  gateFailed = true
}
if (staleUpstreamRefs.length > 0) {
  console.error(`\nparity: ${staleUpstreamRefs.length} stale - **Upstream**: reference(s):`)
  for (const s of staleUpstreamRefs.slice(0, 30)) {
    console.error(`  - ${s.pkg}/${s.file}:${s.line} (${s.qualName}) -> ${s.upstreamRef}`)
  }
  gateFailed = true
}
if (checkMode) {
  if (totalBoundMembers < MIN_BOUND_RATCHET) {
    console.error(`parity: bound member count ${totalBoundMembers} fell below ratchet ${MIN_BOUND_RATCHET}`)
    gateFailed = true
  }
  if (gateFailed) process.exit(1)
  if (!jsonMode) {
    writeStdout(
      `parity: ok (0 unclassified of ${allModules.length} effect/* modules, 0 deferred, ${atPkgReports.length}/${atPkgReports.length} @effect/* packages, 0 undocumented, 0 stale refs, ${totalBoundMembers} bound TS members >= ${MIN_BOUND_RATCHET}, ${totalMbtPubFns} MBT pub fns)`,
    )
  }
}

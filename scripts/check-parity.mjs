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
    // effect/ui/* and effect/ui/kit/* are owned by opraying/effect-ui
    if (rel === "" && name === "ui") continue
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
// Phase 10 Round 2 (M2): Honest consume-only opaque handle ratchets under strict IR v7 `isJsonObject === true`
// gating (down from 951 types / 2,468 sites in Phase 9; 299 / 536 in Wave 1 relied on heuristic `from_json`
// which admitted ~204 non-JSON types, now honestly disqualified while opaque-param-rate improved 17.2% -> 15.8%).
const MAX_CONSUME_ONLY_TYPES = 435
const MAX_CONSUME_ONLY_SITES = 780
// Phase 10 WS-6: Callable lazy `import()` externs must stay <= 150 and 100% justified by peer deps (0 unjustified).
const MAX_PEER_LAZY_FN_EXTERNS = 150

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
  const rt = (exp.kind === "property" ? exp.typeStr ?? "" : exp.returnType ?? "").trim()
  if (/^(?:Option\.)?Option</.test(rt) || exp.returnNullable || (exp.kind === "property" && (exp.optional || exp.nullable))) return "option"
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
const FREE_E_TYPE_VAR_RE = /^(?:E\d*|E[A-Z]\d*|EOut\d*|EIn\d*|[A-Z]E\d*|OutErr(?:\d*|[A-Z])|InErr(?:\d*|[A-Z])|Err(?:\d*|[A-Z]))$/
// Phase 10 Round 2 (Should-Fix #1): `Done` is NO LONGER whitelisted as a safe free-E wrapper;
// only `Exclude<E, Done<...>>` / `ExcludeDone<E>` are safe.
const NON_ERROR_WRAPPER_SET = new Set(["Cause", "Option", "Result", "Exit"])

function splitTopSep(str, sep) {
  const out = []
  let depth = 0
  let inStr = false
  let cur = ""
  for (let i = 0; i < str.length; i++) {
    const ch = str[i]
    if (ch === '"' && str[i - 1] !== "\\") {
      inStr = !inStr
      cur += ch
      continue
    }
    if (!inStr) {
      if ("(<[{".includes(ch)) depth++
      else if (")>]}".includes(ch)) depth--
    }
    if (!inStr && ch === sep && depth === 0) {
      if (cur.trim()) out.push(cur.trim())
      cur = ""
    } else cur += ch
  }
  if (cur.trim()) out.push(cur.trim())
  return out
}

function extractMbtChannelError(retText) {
  const r = retText.trim()
  const m = /^(?:@(?:Effect|Stream)\.)?(Effect|Layer|Stream|Sink)\[([\s\S]+)\]$/.exec(r)
  if (!m) return null
  const args = splitTopSep(m[2], ",")
  const errIdx = m[1] === "Sink" ? 2 : 1
  return args[errIdx]?.trim() ?? null
}

function isSoundFreeTsError(tsErrRaw, tsTypeParams) {
  const s = (tsErrRaw ?? "").trim()
  if (!s || s === "never") return true
  const declaredVars = new Set(
    (tsTypeParams ?? []).map((tp) => tp.split(/\s+extends\s+/)[0].trim()).filter(Boolean),
  )
  const parts = splitTopSep(s, "|")
    .map((p) => p.replace(/^\(([\s\S]*)\)$/, "$1").trim())
    .filter((p) => p && p !== "never" && p !== "undefined")
  if (parts.length === 0) return true
  for (const part of parts) {
    if (declaredVars.has(part) || FREE_E_TYPE_VAR_RE.test(part)) continue
    const mNoInf = /^NoInfer<([\s\S]+)>$/.exec(part)
    if (mNoInf && isSoundFreeTsError(mNoInf[1], tsTypeParams)) continue
    const mExclDone = /^(?:[\w.]+\.)?ExcludeDone<([\s\S]+)>$/.exec(part)
    if (mExclDone && isSoundFreeTsError(mExclDone[1], tsTypeParams)) continue
    const mExcl = /^(?:Exclude|Extract)<([\s\S]+)>$/.exec(part)
    if (mExcl) {
      const first = (splitTopSep(mExcl[1], ",")[0] ?? "").trim()
      if (declaredVars.has(first) || FREE_E_TYPE_VAR_RE.test(first)) continue
    }
    const base = part.replace(/<[\s\S]*>$/, "").split(".").pop()?.trim() ?? ""
    if (NON_ERROR_WRAPPER_SET.has(base)) continue
    return false
  }
  return true
}

const sigAudit = {
  compared: 0,
  channelAligned: 0,
  channelMismatches: [],
  capabilityAligned: 0,
  opaqueParamsOrRet: 0,
  totalParamsChecked: 0,
  consumeOnlyOpaqueTypes: 0,
  consumeOnlyBlockedSites: 0,
  consumeOnlyTop: [],
  unsoundFreeE: [],
  unsoundFreeValueVar: [],
  optionalOptionsRequiredParam: [],
  openStringUnionOpaque: [],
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
  // Phase 10 WS-1.5: Measure consume-only generated opaque handles & blocked parameter sites per package
  for (const opq of genOpaqueSet) {
    const re = new RegExp(`\\b${opq}\\b`)
    let inRet = false
    let paramSites = 0
    for (const fnSig of fnSigs) {
      if (re.test(fnSig.retText) || (fnSig.qualName.startsWith(`${opq}::`) && /\bSelf\b/.test(fnSig.retText))) {
        inRet = true
      }
      if (re.test(fnSig.paramsText)) paramSites++
    }
    if (!inRet && paramSites > 0) {
      sigAudit.consumeOnlyOpaqueTypes++
      sigAudit.consumeOnlyBlockedSites += paramSites
      sigAudit.consumeOnlyTop.push({ pkg: p, type: opq, sites: paramSites })
    }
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
        // Phase 10 WS-3.1: Assert no generated Effect/Layer/Stream/Sink has a free polymorphic `E` unless TS E is `never` or a pure type var
        const mbtErr = extractMbtChannelError(fnSig.retText)
        if (
          mbtErr &&
          mbtErr !== "Error" &&
          /^[A-Z][A-Za-z0-9]*$/.test(mbtErr) &&
          new RegExp(`\\b${mbtErr}\\b`).test(fnSig.typeParams ?? "") &&
          exp.kind !== "service" &&
          exp.kind !== "reference" &&
          (exp.kind === "layer" || exp.returnShape)
        ) {
          const tsErr = exp.kind === "layer" ? (exp.eResolved ?? exp.e) : (exp.returnShape?.eResolved ?? exp.returnShape?.e)
          const freeEFromDifferentParam =
            mbtErr === "E" &&
            !/\bE\b/.test(fnSig.paramsText) &&
            /\bE2\b/.test(fnSig.paramsText) &&
            tsErr &&
            tsErr.trim() !== "never"
          if (!isSoundFreeTsError(tsErr, exp.typeParams) || freeEFromDifferentParam) {
            sigAudit.unsoundFreeE.push({
              pkg: p,
              qualName: fnSig.qualName,
              upstreamRef: prov.upstreamRef,
              tsErr: tsErr ?? "",
            })
          }
        }
        // Regression gate: unsound free output value type variable (e.g. `Effect[B, ...]` where `B` is unbound in params)
        if (exp.kind === "fn" && exp.returnShape?.kind === "effect") {
          const effValM = /Effect\[\s*([A-Z][A-Za-z0-9]*)\s*,/.exec(fnSig.retText)
          const mv = effValM?.[1]
          if (
            mv &&
            !["Unit", "Bool", "String", "Double", "Int32", "Int64", "Bytes", "Json", "Error", "E", "R", "RIn", "REnv"].includes(mv) &&
            new RegExp(`\\b${mv}\\b`).test(fnSig.typeParams ?? "") &&
            !new RegExp(`\\b${mv}\\b`).test(fnSig.paramsText ?? "") &&
            (exp.returnShape.a ?? "").trim() !== "never"
          ) {
            sigAudit.unsoundFreeValueVar.push({
              pkg: p,
              qualName: fnSig.qualName,
              upstreamRef: prov.upstreamRef,
              mbtVar: mv,
            })
          }
        }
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
        // Regression gate 1: optional TS options?: { ... } must never expand into required MoonBit `foo~ : T` params
        if (Array.isArray(exp.params) && exp.params.length > 0) {
          const reqMbtLabels = new Set()
          for (const prm of ps) {
            const lm = /^\s*([a-z_][a-zA-Z0-9_]*)~\s*:/.exec(prm)
            if (lm) reqMbtLabels.add(lm[1])
          }
          if (reqMbtLabels.size > 0) {
            const reqTsNames = new Set()
            for (const tp of exp.params) {
              if (!tp.optional) {
                if (tp.name) reqTsNames.add(tp.name.toLowerCase().replace(/[^a-z0-9]/g, ""))
                if (Array.isArray(tp.optionFields)) {
                  for (const ofld of tp.optionFields) {
                    if (!ofld.optional && ofld.name) reqTsNames.add(ofld.name.toLowerCase().replace(/[^a-z0-9]/g, ""))
                  }
                }
              }
            }
            for (const tp of exp.params) {
              if (!tp.optional || !Array.isArray(tp.optionFields)) continue
              for (const ofld of tp.optionFields) {
                if (!ofld.name) continue
                const norm = ofld.name.toLowerCase().replace(/[^a-z0-9]/g, "")
                if (reqTsNames.has(norm)) continue
                for (const lbl of reqMbtLabels) {
                  if (lbl.replace(/_/g, "") === norm) {
                    sigAudit.optionalOptionsRequiredParam.push({
                      pkg: p,
                      qualName: fnSig.qualName,
                      upstreamRef: prov.upstreamRef,
                      tsParam: tp.name,
                      mbtLabel: lbl,
                    })
                    break
                  }
                }
              }
            }
          }
          // Regression gate 2: open string union `T | (string & {})` on input must map to String, never a generated opaque handle
          const nonMethodPs = fnSig.isMethod ? ps.slice(1) : ps
          for (let i = 0; i < exp.params.length; i++) {
            const tp = exp.params[i]
            if (typeof tp.type !== "string" || !/\|\s*\(?\s*string\s*&\s*\{\s*\}\s*\)?/.test(tp.type)) continue
            const mbtP = nonMethodPs[i]
            if (!mbtP) continue
            const idents = mbtP.match(/\b[A-Z][A-Za-z0-9]*\b/g) ?? []
            const badOpaque = idents.find((id) => genOpaqueSet.has(id))
            if (badOpaque) {
              sigAudit.openStringUnionOpaque.push({
                pkg: p,
                qualName: fnSig.qualName,
                upstreamRef: prov.upstreamRef,
                tsParam: tp.name,
                mbtType: badOpaque,
              })
            }
          }
        }
      }
    }
  }
  provenanceByPkg.set(p, pkgCounts)
}
sigAudit.consumeOnlyTop.sort((a, b) => b.sites - a.sites)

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

// Phase 10 WS-6: Audit every generated lazy `import("...")` extern across all packages.
// Every remaining lazy `import()` MUST be justified by either:
//   (a) a peer dependency in `ir.modules[spec].importedPeerDeps`, or
//   (b) a non-callable constant `Layer` export (`Layer::unsafe_from_promise`, AGENTS.md Tier 4).
const lazyImportAudit = {
  totalGenerated: 0,
  peerDepFns: 0,
  constLayers: 0,
  staticAtEffectFns: 0,
  unjustified: [],
}
for (const pkg of pkgs) {
  if (!existsSync(pkg)) continue
  for (const f of readdirSync(pkg)) {
    if (!f.endsWith(".generated.mbt")) continue
    const txt = readFileSync(join(pkg, f), "utf8")
    for (const _m of txt.matchAll(/^#module\("@effect\/[^"]+"\)/gm)) {
      lazyImportAudit.staticAtEffectFns++
    }
    const lines = txt.split("\n")
    for (let i = 0; i < lines.length; i++) {
      const line = lines[i]
      if (!/^\s*#\|/.test(line)) continue
      const m = /import\("([^"]+)"\)/.exec(line)
      if (!m) continue
      const spec = m[1]
      lazyImportAudit.totalGenerated++
      const isConstLayer = /\.then\(\(m\)\s*=>\s*m\.[A-Za-z0-9_$]+\)\s*$/.test(line)
      const hasPeerDeps = (ir.modules?.[spec]?.importedPeerDeps?.length ?? 0) > 0
      if (isConstLayer) {
        lazyImportAudit.constLayers++
      } else if (hasPeerDeps) {
        lazyImportAudit.peerDepFns++
      } else {
        lazyImportAudit.unjustified.push({ pkg, file: f, line: i + 1, spec, snippet: line.trim() })
      }
    }
  }
}

// Phase 10 Round 2 (M3): Scan ALL `*.generated.mbt` and `*.mbti` files across the workspace for
// machine-local path leaks (`process.cwd()`, `/Users/`, `/home/`, `C:\`). Must stay 0 in CI.
const machineLocalPathLeaks = []
{
  const cwdLiteral = process.cwd()
  const pathLeakRe = /\/Users\/|\/home\/|C:\\/
  const SKIP_SCAN_DIRS = new Set(["node_modules", "_build", ".git", "_release", ".mooncakes"])
  const walkGeneratedAndMbti = (dir) => {
    for (const ent of readdirSync(dir, { withFileTypes: true })) {
      if (SKIP_SCAN_DIRS.has(ent.name)) continue
      const full = dir === "." ? ent.name : join(dir, ent.name)
      if (ent.isDirectory()) {
        walkGeneratedAndMbti(full)
      } else if (ent.name.endsWith(".generated.mbt") || ent.name.endsWith(".mbti")) {
        const txt = readFileSync(full, "utf8")
        if (txt.includes(cwdLiteral) || pathLeakRe.test(txt)) {
          const lines = txt.split("\n")
          for (let i = 0; i < lines.length; i++) {
            const ln = lines[i]
            if (ln.includes(cwdLiteral) || pathLeakRe.test(ln)) {
              machineLocalPathLeaks.push({ file: full, line: i + 1, snippet: ln.trim().slice(0, 140) })
            }
          }
        }
      }
    }
  }
  walkGeneratedAndMbti(".")
}

// Opus F1: Audit every generated `pub fn` whose return type nests an Effect/Stream/Sink/Layer
// carrying a concrete MoonBit `suberror` (or `Error` / `UpstreamError`) inside an outer return wrapper
// (`Effect`, `Option`, tuple, `Result`, `Array`, `Map`, etc.), and assert its body decodes every
// nested typed error channel (0 `undecoded-nested-E` in CI).
const undecodedNestedE = []
{
  const suberrorTypes = new Set(["Effect.UpstreamError"])
  for (const p of pkgs) {
    const mbtiPath = join(p, "pkg.generated.mbti")
    if (!existsSync(mbtiPath)) continue
    const txt = readFileSync(mbtiPath, "utf8")
    for (const m of txt.matchAll(/^pub(?:\([^)]*\))?\s+suberror\s+([A-Za-z0-9_]+)/gm)) {
      if (!(p === "Effect" && m[1] === "NoError")) {
        suberrorTypes.add(`${p}.${m[1]}`)
      }
    }
  }
  const extractBalanced = (s, startIdx, open = "[", close = "]") => {
    let d = 0
    for (let i = startIdx; i < s.length; i++) {
      const ch = s[i]
      if (ch === open) d++
      else if (ch === close) {
        d--
        if (d === 0) return { inner: s.slice(startIdx + 1, i), end: i }
      }
    }
    return null
  }
  const isConcreteSuberror = (errArg, curPkg, tps) => {
    if (!errArg) return false
    const e = errArg.trim()
    if (!e || tps.includes(e)) return false
    if (e === "Error") return true
    const mQual = /^@([A-Za-z0-9_]+)\.([A-Za-z0-9_]+)$/.exec(e)
    if (mQual) return suberrorTypes.has(`${mQual[1]}.${mQual[2]}`)
    if (/^[A-Z][A-Za-z0-9_]*$/.test(e)) return suberrorTypes.has(`${curPkg}.${e}`)
    return false
  }
  const collectNestedContainers = (typeStr, curPkg, tps, depth = 0) => {
    const found = []
    const trimmed = typeStr.trim()
    const re = /(?:@[A-Za-z0-9_]+\.)?(Effect|Stream|Sink|Layer)\[/g
    let m
    while ((m = re.exec(trimmed)) !== null) {
      const kind = m[1]
      const bPos = m.index + m[0].length - 1
      const bal = extractBalanced(trimmed, bPos, "[", "]")
      if (!bal) continue
      const args = splitTopSep(bal.inner, ",")
      const errArg = kind === "Sink" ? args[2] : args[1]
      const isOuter = depth === 0 && m.index === 0 && bal.end === trimmed.length - 1
      found.push({
        kind,
        errArg: errArg?.trim() ?? "",
        isOuter,
        isConcrete: isConcreteSuberror(errArg, curPkg, tps),
      })
      if (args[0]) {
        found.push(...collectNestedContainers(args[0], curPkg, tps, depth + 1))
      }
      re.lastIndex = bal.end + 1
    }
    return found
  }
  const countMatches = (str, re) => (str.match(re) ?? []).length
  for (const p of pkgs) {
    if (!existsSync(p)) continue
    for (const f of readdirSync(p)) {
      if (!f.endsWith(".generated.mbt") || f === "ffi.generated.mbt" || f.endsWith("_ffi.generated.mbt")) continue
      const txt = readFileSync(join(p, f), "utf8")
      const hdrRe = /^pub fn(?:\[([^\]]+)\])?\s+([A-Za-z0-9_:]+)\(/gm
      let m
      while ((m = hdrRe.exec(txt)) !== null) {
        const tps = m[1] ? splitTopSep(m[1], ",").map((s) => s.split(":")[0].trim()) : []
        const fnName = m[2]
        const pBal = extractBalanced(txt, m.index + m[0].length - 1, "(", ")")
        if (!pBal) continue
        const afterParen = txt.slice(pBal.end + 1)
        const retM = /^\s*->\s*([^{]+)\{/.exec(afterParen)
        if (!retM) continue
        const retType = retM[1].replace(/\s+/g, " ").trim()
        const containers = collectNestedContainers(retType, p, tps, 0)
        const nestedConcrete = containers.filter((c) => !c.isOuter && c.isConcrete)
        if (nestedConcrete.length === 0) continue
        const bodyStart = pBal.end + 1 + retM[0].length - 1
        const bBal = extractBalanced(txt, bodyStart, "{", "}")
        const body = bBal?.inner ?? ""
        const need = { Effect: 0, Stream: 0, Sink: 0, Layer: 0 }
        for (const c of containers) {
          if (c.isConcrete) need[c.kind]++
        }
        const have = {
          Effect: countMatches(body, /Effect::decode_(?:error_raw|error_or_upstream_raw|upstream)\b/g),
          Stream: countMatches(body, /\bffi_stream_map_error\b/g),
          Sink: countMatches(body, /\bffi_sink_map_error\b/g),
          Layer: countMatches(body, /Layer::decode_(?:error_raw|error_or_upstream_raw|upstream)\b/g),
        }
        const missing = []
        for (const k of ["Effect", "Stream", "Sink", "Layer"]) {
          if (need[k] > 0 && nestedConcrete.some((c) => c.kind === k) && have[k] < need[k]) {
            missing.push(`${k} (need ${need[k]}, have ${have[k]})`)
          }
        }
        if (missing.length > 0) {
          undecodedNestedE.push({
            pkg: p,
            file: f,
            fnName,
            nested: nestedConcrete.map((c) => `${c.kind}[..., ${c.errArg}, ...]`).join(", "),
            missing: missing.join("; "),
          })
        }
      }
    }
  }
}

// Phase 11 Round 2 (Opus F1): Audit every generated getter in `*/types.generated.mbt` for
// ambiguous handle ownership (multi-declaration handles emitting non-intersection fields or
// single-owner `- **Upstream**:` tags) and field return-handle declaration mismatches (e.g.
// `Jwk.PrivateKey.key: Signature.PrivateKey` returning `Jose.PrivateKey`). Must stay 0 in CI.
const ambiguousGetterOwners = []
{
  const extractReturnedLocalHandle = (retText, localExtSet, isContainerA, wrapper) => {
    let t = (retText ?? "").replace(/\s+/g, " ").replace(/\s*,\s*\]/g, "]").trim()
    if (isContainerA) {
      const mC = /^(?:@[A-Za-z0-9_]+\.)?(?:Effect|Stream|Sink|Layer)\[([\s\S]+)\]$/.exec(t)
      if (!mC) return null
      t = (splitTopSep(mC[1], ",")[0] ?? "").trim()
    }
    if (wrapper === "option") {
      if (t.endsWith("?")) t = t.slice(0, -1).trim()
    } else if (wrapper === "array") {
      const mA = /^Array\[([\s\S]+)\]$/.exec(t)
      if (mA) t = mA[1].trim()
    }
    return localExtSet.has(t) ? t : null
  }
  // Only unwrap direct `T` or nullable `T?` (NOT `Array[T]` / `Map[String, T]` where IR `typeDecl*` is the outer container).
  const unwrapFieldReturnHandle = (retText, localExtSet) => {
    let t = (retText ?? "").replace(/\s+/g, " ").trim()
    while (t.endsWith("?")) t = t.slice(0, -1).trim()
    return localExtSet.has(t) ? t : null
  }
  const normTs = (s) => (s ?? "").replace(/\s+/g, " ").trim()
  for (const p of pkgs) {
    const typesPath = join(p, "types.generated.mbt")
    if (!existsSync(typesPath)) continue
    const typesTxt = readFileSync(typesPath, "utf8")
    const localExtSet = new Set()
    for (const m of typesTxt.matchAll(/#external\s*\npub type ([A-Z][A-Za-z0-9_]*)/g)) {
      localExtSet.add(m[1])
    }
    if (localExtSet.size === 0) continue

    // 1) Collect owning `(typeDeclModule, typeDeclName)` declarations per local handle from all generated module fns
    const handleOwners = new Map() // H -> Map<declKey, Map<tsFieldName, fieldObj>>
    for (const f of readdirSync(p)) {
      if (!f.endsWith(".generated.mbt") || f === "types.generated.mbt" || f === "ffi.generated.mbt" || f.endsWith("_ffi.generated.mbt")) {
        continue
      }
      const txt = readFileSync(join(p, f), "utf8")
      for (const blk of txt.split(/\n\/\/\/\|\n/)) {
        const upM = /\/\/\/\s*-\s*\*\*Upstream\*\*:\s*`([^`]+)`/.exec(blk)
        if (!upM) continue
        const fnM = /^pub\s+(?:async\s+)?fn(?:\[[^\]]*\])?\s+[\w:]+\s*\(([\s\S]*?)\)\s*->\s*([^{]+)/m.exec(blk)
        if (!fnM) continue
        const retStr = fnM[2].trim()
        const resolved = resolveUpstreamTarget(ir, upM[1])
        const exp = resolved?.exp
        if (!exp) continue
        const pairs = [
          { rfs: exp.returnFields, meta: exp.returnFieldsMeta, isContainerA: false },
          { rfs: exp.returnShape?.aReturnFields, meta: exp.returnShape?.aReturnFieldsMeta, isContainerA: true },
        ]
        for (const { rfs, meta, isContainerA } of pairs) {
          if (!Array.isArray(rfs) || rfs.length === 0) continue
          if (!meta?.typeDeclModule || !meta?.typeDeclName) continue
          const h = extractReturnedLocalHandle(retStr, localExtSet, isContainerA, meta.wrapper ?? "none")
          if (!h) continue
          const dKey = `${meta.typeDeclModule}.${meta.typeDeclName}`
          if (!handleOwners.has(h)) handleOwners.set(h, new Map())
          const ownerMap = handleOwners.get(h)
          const fMap = ownerMap.get(dKey) ?? new Map()
          for (const rf of rfs) fMap.set(rf.name, rf)
          ownerMap.set(dKey, fMap)
        }
      }
    }

    // 2) Audit every emitted getter in `<p>/types.generated.mbt`
    for (const blk of typesTxt.split(/\n\/\/\/\|\n/)) {
      const fnM = /^pub\s+fn\s+([A-Z][A-Za-z0-9_]*)::([a-z0-9_]+)\(\s*self\s*:\s*([A-Z][A-Za-z0-9_]*)\s*,?\s*\)\s*->\s*([^{]+)/m.exec(blk)
      if (!fnM) continue
      const [, hName, mName, selfType, retType] = fnM
      if (hName !== selfType || mName === "from_json" || !localExtSet.has(hName)) continue
      const upM = /\/\/\/\s*-\s*\*\*Upstream\*\*:\s*`([^`]+)`/.exec(blk)
      const extFieldM = /\/\/\/\s*Read the `([^`]+)` field of `/.exec(blk)
      const tsFieldName = extFieldM?.[1] ?? upM?.[1]?.split(".").pop() ?? null
      const owners = handleOwners.get(hName)

      if (owners && owners.size > 1) {
        if (upM) {
          ambiguousGetterOwners.push({
            pkg: p,
            getter: `${hName}::${mName}`,
            reason: `multi-owner handle [${[...owners.keys()].sort().join(", ")}] carries single-owner Upstream ref ${upM[1]}`,
          })
        }
        if (tsFieldName) {
          let refField = null
          for (const [dKey, fMap] of owners.entries()) {
            const fObj = fMap.get(tsFieldName)
            if (!fObj) {
              ambiguousGetterOwners.push({
                pkg: p,
                getter: `${hName}::${mName}`,
                reason: `field \`${tsFieldName}\` missing on co-owner \`${dKey}\``,
              })
              break
            }
            if (!refField) {
              refField = fObj
            } else if (
              normTs(refField.typeStr) !== normTs(fObj.typeStr) ||
              Boolean(refField.optional) !== Boolean(fObj.optional) ||
              Boolean(refField.nullable) !== Boolean(fObj.nullable) ||
              (refField.typeDeclModule ?? null) !== (fObj.typeDeclModule ?? null) ||
              (refField.typeDeclName ?? null) !== (fObj.typeDeclName ?? null)
            ) {
              ambiguousGetterOwners.push({
                pkg: p,
                getter: `${hName}::${mName}`,
                reason: `field \`${tsFieldName}\` differs across owners of \`${hName}\` (\`${refField.typeStr}\` vs \`${fObj.typeStr}\`)`,
              })
              break
            }
          }
        }
      }

      const targetH = unwrapFieldReturnHandle(retType, localExtSet)
      if (targetH && tsFieldName && owners && handleOwners.has(targetH)) {
        const targetOwners = handleOwners.get(targetH)
        for (const [ownerDeclKey, fMap] of owners.entries()) {
          const fObj = fMap.get(tsFieldName)
          if (!fObj) continue
          const fDeclKey = fObj.typeDeclModule && fObj.typeDeclName ? `${fObj.typeDeclModule}.${fObj.typeDeclName}` : null
          const isSameModuleParentUnion =
            Boolean(fObj.typeDeclModule) &&
            fObj.typeDeclName === targetH &&
            [...targetOwners.keys()].every((dk) => dk.startsWith(`${fObj.typeDeclModule}.`))
          if (fDeclKey && !targetOwners.has(fDeclKey) && !isSameModuleParentUnion) {
            ambiguousGetterOwners.push({
              pkg: p,
              getter: `${hName}::${mName}`,
              reason: `field \`${ownerDeclKey}.${tsFieldName}\` has decl \`${fDeclKey}\` but returns handle \`${p}.${targetH}\` owned by [${[...targetOwners.keys()].sort().join(", ")}]`,
            })
            break
          }
        }
      }
    }
  }
}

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
        lazyImports: lazyImportAudit,
        machineLocalPathLeaks,
        undecodedNestedE,
        ambiguousGetterOwners,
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
      `- **Consume-only generated opaque handles**: **${sigAudit.consumeOnlyOpaqueTypes} types / ${sigAudit.consumeOnlyBlockedSites} param sites** (ratchet: <= ${MAX_CONSUME_ONLY_TYPES} types / <= ${MAX_CONSUME_ONLY_SITES} sites)`,
      `- **Unsound free-\`E\` generated functions**: **${sigAudit.unsoundFreeE.length}** (must stay **0** in CI)`,
      `- **Optional TS options expanded as required MBT labels**: **${sigAudit.optionalOptionsRequiredParam.length}** (must stay **0** in CI)`,
      `- **Open string union (\`T | (string & {})\`) mapped to opaque handle**: **${sigAudit.openStringUnionOpaque.length}** (must stay **0** in CI)`,
      `- **Undecoded nested-\`E\` generated functions**: **${undecodedNestedE.length}** (must stay **0** in CI)`,
      `- **Ambiguous getter handle owners**: **${ambiguousGetterOwners.length}** (must stay **0** in CI)`,
      `- **Machine-local path leaks (\`*.generated.mbt\`, \`*.mbti\`)**: **${machineLocalPathLeaks.length}** (must stay **0** in CI)`,
      `- **Generated lazy \`import()\` externs**: **${lazyImportAudit.totalGenerated}** (**${lazyImportAudit.peerDepFns}** peer-dep fns <= ${MAX_PEER_LAZY_FN_EXTERNS} + **${lazyImportAudit.constLayers}** constant Layers, **${lazyImportAudit.unjustified.length}** unjustified; **${lazyImportAudit.staticAtEffectFns}** static \`#module("@effect/...")\` fns)`,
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
      `Phase 10 Gates: consume-only=${sigAudit.consumeOnlyOpaqueTypes} types / ${sigAudit.consumeOnlyBlockedSites} sites (ratchet <= ${MAX_CONSUME_ONLY_TYPES} / <= ${MAX_CONSUME_ONLY_SITES}), unsound-free-E=${sigAudit.unsoundFreeE.length}, optional-options-req=${sigAudit.optionalOptionsRequiredParam.length}, open-string-opaque=${sigAudit.openStringUnionOpaque.length}, undecoded-nested-E=${undecodedNestedE.length}, ambiguous-getter-owner=${ambiguousGetterOwners.length}, machine-local-paths=${machineLocalPathLeaks.length}, lazy-imports=${lazyImportAudit.totalGenerated} (${lazyImportAudit.peerDepFns}/${MAX_PEER_LAZY_FN_EXTERNS} peer-dep fns + ${lazyImportAudit.constLayers} const-layers, ${lazyImportAudit.unjustified.length} unjustified; ${lazyImportAudit.staticAtEffectFns} static @effect/* fns)`,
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
if (sigAudit.unsoundFreeE.length > 0) {
  console.error(`\nparity: ${sigAudit.unsoundFreeE.length} generated function(s) have unsound free polymorphic E:`)
  for (const u of sigAudit.unsoundFreeE.slice(0, 30)) {
    console.error(`  - @${u.pkg}.${u.qualName} (${u.upstreamRef}): TS E=${u.tsErr}`)
  }
  gateFailed = true
}
if (sigAudit.unsoundFreeValueVar.length > 0) {
  console.error(`\nparity: ${sigAudit.unsoundFreeValueVar.length} generated function(s) have unsound free output value type var:`)
  for (const u of sigAudit.unsoundFreeValueVar.slice(0, 30)) {
    console.error(`  - @${u.pkg}.${u.qualName} (${u.upstreamRef}): free '${u.mbtVar}'`)
  }
  gateFailed = true
}
if (sigAudit.optionalOptionsRequiredParam.length > 0) {
  console.error(`\nparity: ${sigAudit.optionalOptionsRequiredParam.length} generated function(s) expanded optional TS options into required MoonBit labels:`)
  for (const u of sigAudit.optionalOptionsRequiredParam.slice(0, 30)) {
    console.error(`  - @${u.pkg}.${u.qualName} (${u.upstreamRef}): TS optional '${u.tsParam}' -> MBT required '${u.mbtLabel}~'`)
  }
  gateFailed = true
}
if (sigAudit.openStringUnionOpaque.length > 0) {
  console.error(`\nparity: ${sigAudit.openStringUnionOpaque.length} generated function(s) mapped open string union (T | (string & {})) to opaque handle:`)
  for (const u of sigAudit.openStringUnionOpaque.slice(0, 30)) {
    console.error(`  - @${u.pkg}.${u.qualName} (${u.upstreamRef}): TS '${u.tsParam}' -> MBT opaque '${u.mbtType}'`)
  }
  gateFailed = true
}
if (undecodedNestedE.length > 0) {
  console.error(`\nparity: ${undecodedNestedE.length} generated function(s) have undecoded nested typed E channel(s) (must be 0):`)
  for (const u of undecodedNestedE.slice(0, 30)) {
    console.error(`  - @${u.pkg}.${u.fnName} (${u.pkg}/${u.file}): ${u.nested} [${u.missing}]`)
  }
  gateFailed = true
}
if (ambiguousGetterOwners.length > 0) {
  console.error(`\nparity: ${ambiguousGetterOwners.length} ambiguous getter handle owner(s) (must be 0):`)
  for (const a of ambiguousGetterOwners.slice(0, 30)) {
    console.error(`  - @${a.pkg}.${a.getter}: ${a.reason}`)
  }
  gateFailed = true
}
if (machineLocalPathLeaks.length > 0) {
  console.error(`\nparity: ${machineLocalPathLeaks.length} machine-local path leak(s) in *.generated.mbt / *.mbti (must be 0):`)
  for (const leak of machineLocalPathLeaks.slice(0, 30)) {
    console.error(`  - ${leak.file}:${leak.line}: ${leak.snippet}`)
  }
  gateFailed = true
}
if (checkMode) {
  if (totalBoundMembers < MIN_BOUND_RATCHET) {
    console.error(`parity: bound member count ${totalBoundMembers} fell below ratchet ${MIN_BOUND_RATCHET}`)
    gateFailed = true
  }
  if (sigAudit.consumeOnlyOpaqueTypes > MAX_CONSUME_ONLY_TYPES || sigAudit.consumeOnlyBlockedSites > MAX_CONSUME_ONLY_SITES) {
    console.error(
      `parity: consume-only opaque count ${sigAudit.consumeOnlyOpaqueTypes} types / ${sigAudit.consumeOnlyBlockedSites} sites exceeded ratchet (${MAX_CONSUME_ONLY_TYPES} types / ${MAX_CONSUME_ONLY_SITES} sites)`,
    )
    for (const top of sigAudit.consumeOnlyTop.slice(0, 20)) {
      console.error(`  - ${top.pkg}.${top.type} (${top.sites} sites)`)
    }
    gateFailed = true
  }
  if (lazyImportAudit.unjustified.length > 0) {
    console.error(
      `parity: ${lazyImportAudit.unjustified.length} unjustified generated lazy import() extern(s) (must be 0; only peer-dep modules or constant Layers may use lazy import()):`,
    )
    for (const u of lazyImportAudit.unjustified.slice(0, 20)) {
      console.error(`  - ${u.pkg}/${u.file}:${u.line} (${u.spec}): ${u.snippet}`)
    }
    gateFailed = true
  }
  if (lazyImportAudit.peerDepFns > MAX_PEER_LAZY_FN_EXTERNS) {
    console.error(
      `parity: peer-dep lazy import() function extern count ${lazyImportAudit.peerDepFns} exceeded ratchet ${MAX_PEER_LAZY_FN_EXTERNS}`,
    )
    gateFailed = true
  }
  if (gateFailed) process.exit(1)
  if (!jsonMode) {
    writeStdout(
      `parity: ok (0 unclassified of ${allModules.length} effect/* modules, 0 deferred, ${atPkgReports.length}/${atPkgReports.length} @effect/* packages, 0 undocumented, 0 stale refs, 0 unsound-free-E, 0 undecoded-nested-E, 0 ambiguous-getter-owner, 0 machine-local-paths, consume-only ${sigAudit.consumeOnlyOpaqueTypes}/${MAX_CONSUME_ONLY_TYPES} types & ${sigAudit.consumeOnlyBlockedSites}/${MAX_CONSUME_ONLY_SITES} sites, lazy-imports ${lazyImportAudit.peerDepFns}/${MAX_PEER_LAZY_FN_EXTERNS} peer-fns + ${lazyImportAudit.constLayers} const-layers & 0 unjustified, ${totalBoundMembers} bound TS members >= ${MIN_BOUND_RATCHET}, ${totalMbtPubFns} MBT pub fns)`,
    )
  }
}

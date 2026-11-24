#!/usr/bin/env node
// Semantic MoonBit binding generator powered by `tsrs` IR (`scripts/tsrs-ir.mjs`)
// and the full-ecosystem package map (`scripts/effect-manifest.mjs`).
//
// Features:
//  - Hand-written overlay precedence: never emits symbols already defined in
//    non-generated `.mbt` files of the package.
//  - Zero `@ffi.Js` in public signatures: unmapped handles become package-local
//    `#external pub type` wrappers.
//  - Sound JS ABI marshaling (Phase 9A–9D):
//    * ArrayView[T] at outermost parameter positions (single-alloc FixedArray materialization)
//    * Array[T] returns converted via Array::from_fixed_array / Array::makei everywhere (sync, Effect, Stream, Sink, Map, Option, Result, Tuple)
//    * Bool?, Double?, #external?, T? and T | null marshaled via nullish checks (never raw in extern "js")
//    * Int64 inputs normalized via ffi_i64_out, UInt via ffi_u32_out, Int32 returns via ffi_to_int32
//    * JS Date <-> @Data.Utc via ffi_date_from_utc / ffi_utc_from_date; URL via ffi_url_from_string / ffi_url_to_string
//    * @effect/* lazy Stream/Sink via ffi_stream_unwrap / ffi_sink_unwrap
//    * Context.Reference -> UpstreamReference + generated defaults / override-or-none; value services -> newtypes with 0 prototype methods
//    * Sound E channel via ERROR_DECODER_REGISTRY, UpstreamError, and Error union decoders
//    * Curated shared enums + named-alias auto enums; symmetric Double default + module-keyed INT32_PARAM_TABLE
//    * Opus 4-rule pickPubSymbol + `self` receiver + deduplicated `ffi_opts_*` builders
//
// Usage:
//   node scripts/gen-effect.mjs [--pkg Name]... [--check] [--dry-run]
import { spawnSync } from "node:child_process"
import { createHash } from "node:crypto"
import { existsSync, mkdirSync, readdirSync, readFileSync, unlinkSync, writeFileSync } from "node:fs"
import { join, resolve } from "node:path"
import { fileURLToPath } from "node:url"
import {
  isAllowedExternParam,
  isAllowedExternReturn,
  isDirectFfiType as abiIsDirectFfiType,
  marshalArrayViewIn,
  marshalDateFromUtc,
  marshalEffectOptionIn,
  marshalEffectResultIn,
  marshalInt64In,
  marshalMapIn,
  marshalOptIn,
  marshalTuple2In,
  marshalUIntIn,
  marshalUrlFromString,
  unmarshalArrayOut,
  unmarshalBoolOut,
  unmarshalEffectOptionOut,
  unmarshalEffectResultOut,
  unmarshalInt32Out,
  unmarshalMapOut,
  unmarshalOptBoolOut,
  unmarshalOptOut,
  unmarshalTuple2Out,
  unmarshalUInt32Out,
  unmarshalUrlToString,
  unmarshalUtcFromDate,
} from "./abi.mjs"
import {
  ALL_MBT_PACKAGES,
  AT_EFFECT_PACKAGES,
  CURATED_ENUM_ALIASES,
  CURATED_ENUM_UNIONS,
  DRIVER_PROVIDED_SERVICES,
  EFFECT_MODULE_MAP,
  ERROR_DECODER_REGISTRY,
  INT32_PARAM_TABLE,
  INT32_RETURN_INDEX_FNS,
  KNOWN_MBT_SERVICES,
  resolveExpandedEffectPkg,
} from "./effect-manifest.mjs"
import { loadTsrsIR } from "./tsrs-ir.mjs"

const argv = process.argv.slice(2)
const checkMode = argv.includes("--check")
const dryRun = argv.includes("--dry-run")
const requestedPkgs = []
for (let i = 0; i < argv.length; i++) {
  if (argv[i] === "--pkg" && argv[i + 1]) requestedPkgs.push(argv[++i])
}

const RESERVED_IDENT = new Set([
  "type", "match", "loop", "fn", "let", "mut", "if", "else", "for", "while",
  "in", "is", "as", "pub", "priv", "enum", "struct", "trait", "impl", "with",
  "raise", "try", "catch", "async", "test", "const", "return", "break",
  "continue", "guard", "defer", "self", "local", "resume", "declare",
  "extern", "module", "method", "open", "sealed", "abstract", "derive",
  "noraise", "using", "include", "namespace",
  // MoonBit future-reserved / JS reserved identifiers ([0035])
  "ref", "use", "where", "import", "export", "default", "class", "interface",
  "void", "null", "undefined", "typeof", "instanceof", "new", "delete",
  "yield", "await", "static", "super", "this", "true", "false", "do",
  "switch", "case", "finally", "throw", "var", "function", "package",
  "implements", "protected", "public", "private", "alias", "typealias",
  "traitalias", "fnalias", "suberror", "view", "bench", "main", "init",
  "isnot", "not", "and", "or", "xor", "lsl", "lsr", "asr", "land", "lor",
  "lxor", "shl", "shr", "final", "unsafe", "mod", "throws", "extends",
  "virtual", "override", "synchronized", "volatile", "transient", "debugger",
  "native", "become", "box", "macro", "dyn", "move", "operator",
  "constructor", "assert",
  // MoonBit prelude builtins and future reserved words used/disallowed in code
  "ignore", "lazy", "opaque", "rec", "inline", "readonly",
])

const RESERVED_TYPE_NAMES = new Set([
  "Option", "Result", "Array", "FixedArray", "ReadonlyArray", "Map", "Set",
  "String", "Bytes", "Bool", "Boolean", "Byte", "Char", "Int", "Int16",
  "Int32", "Int64", "UInt", "UInt16", "UInt64", "Float", "Double", "BigInt",
  "Unit", "Error", "Failure", "Self", "Any", "Never", "Unknown", "Object",
  "Function", "Symbol", "Json", "Ref", "Iter", "Iter2", "StringView",
  "BytesView", "ArrayView", "E", "R", "D", "D2", "D3",
  ...ALL_MBT_PACKAGES,
])

const RESERVED_ENUM_CTORS = new Set([
  "None", "Some", "Ok", "Err", "True", "False", "Self", "Error",
])

const NON_SPECIALIZABLE_CONSTRAINTS = new Set([
  "any", "unknown", "object", "never", "void",
  "Any", "Top", "Constraint", "Fields", "SuccessConstraint",
  "LiteralValue", "Algorithm", "PathInput", "FailureMode",
  "ValueSchema", "PayloadSchema", "ProtocolAdapter", "Input",
])

// Strict DAG layering across existing core packages so generated cross-package
// service/type references never introduce circular dependencies.
// Phase 9B: Atom moved to layer 3 (above Stream at layer 2; verified nothing <= 3 imports Atom).
const PKG_LAYER = {
  Effect: 0,
  Schedule: 1, State: 1, Socket: 1, Interop: 1,
  Stream: 2,
  Schema: 3, FileSystem: 3, Async: 3, Atom: 3,
  Data: 4, Path: 4, Process: 4, Encoding: 4, Config: 4,
  Persistence: 5, Http: 5, Sql: 5, Workflow: 5, EventLog: 5, Providers: 5,
  Observe: 6, Rpc: 6, HttpApi: 6, Ai: 6, GraphQL: 6,
  Mcp: 7, Cluster: 7, Cli: 7, Crypto: 7, Testing: 7,
  Chat: 8, Net: 8, Workers: 8, Jose: 8, DevTools: 8,
}
const canDependOn = (fromPkg, toPkg) =>
  fromPkg !== toPkg && (PKG_LAYER[toPkg] ?? 0) < (PKG_LAYER[fromPkg] ?? 9)

export const snake = (s) =>
  s
    .replace(/([A-Z]+)([A-Z][a-z])/g, "$1_$2")
    .replace(/([a-z0-9])([A-Z])/g, "$1_$2")
    .replace(/[^A-Za-z0-9_]/g, "_")
    .replace(/_+/g, "_")
    .replace(/^_|_$/g, "")
    .toLowerCase()

export const ident = (s) => {
  let out = snake(s)
  if (!out) out = "arg"
  if (/^\d/.test(out)) out = "p_" + out
  return RESERVED_IDENT.has(out) ? out + "_" : out
}

export const pascal = (s) => {
  const cleaned = s.replace(/[^A-Za-z0-9_]/g, " ")
  const p = cleaned
    .split(/[\s_]+/)
    .filter(Boolean)
    .map((w) => w[0].toUpperCase() + w.slice(1))
    .join("")
  return /^[A-Z]/.test(p) ? p : "T" + p
}

const GEN_MBT_OWNED_FILES = new Set([
  "file_system.generated.mbt",
  "file_system_ffi.generated.mbt",
  "path.generated.mbt",
  "path_ffi.generated.mbt",
  "spawner.generated.mbt",
  "spawner_ffi.generated.mbt",
  "kvs.generated.mbt",
  "kvs_ffi.generated.mbt",
  "schemas.generated.mbt",
])

export function scanHandWrittenOverlay(pkgDir) {
  const types = new Set()
  const genericTypes = new Set()
  const externalTypes = new Set()
  const suberrors = new Set()
  const fns = new Set()
  const allTopFns = new Set()
  const traits = new Set()
  const upstreamRefs = new Set()
  if (!existsSync(pkgDir)) return { types, genericTypes, externalTypes, suberrors, fns, allTopFns, traits, upstreamRefs }
  for (const f of readdirSync(pkgDir)) {
    if (!f.endsWith(".mbt") || f.endsWith("_test.mbt")) continue
    if (f.endsWith(".generated.mbt") && !GEN_MBT_OWNED_FILES.has(f)) continue
    const src = readFileSync(join(pkgDir, f), "utf8")
    for (const m of src.matchAll(/^pub(?:\(all\))?\s+(?:type|struct|enum|suberror|typealias)\s+(\w+)(\s*\[)?/gm)) {
      types.add(m[1])
      if (m[2]) genericTypes.add(m[1])
    }
    for (const m of src.matchAll(/^#external\s*\n\s*pub(?:\([^)]*\))?\s+type\s+(\w+)(\s*\[)?/gm)) {
      if (!m[2]) externalTypes.add(m[1])
    }
    for (const m of src.matchAll(/^pub(?:\(all\))?\s+suberror\s+(\w+)/gm)) {
      suberrors.add(m[1])
    }
    for (const m of src.matchAll(/^pub(?:\(open\))?\s+trait\s+(\w+)/gm)) {
      traits.add(m[1])
    }
    for (const m of src.matchAll(/^pub\s+(?:async\s+)?fn(?:\[[^\]]*\])?\s+(?:(\w+)::)?(\w+)\s*\(/gm)) {
      fns.add(m[1] ? `${m[1]}::${m[2]}` : m[2])
    }
    for (const m of src.matchAll(/^(?:pub\s+)?(?:async\s+)?(?:extern\s+"js"\s+)?fn(?:\[[^\]]*\])?\s+(\w+)\s*\(/gm)) {
      allTopFns.add(m[1])
    }
    // `curated.mbt` provides higher-level typed wrappers that delegate to generated fns;
    // do not suppress codegen for upstream exports referenced there.
    if (f !== "curated.mbt") {
      for (const m of src.matchAll(/^\/\/\/\s*-\s*\*\*Upstream\*\*:\s*`([^`]+)`/gm)) {
        upstreamRefs.add(m[1].trim())
      }
      for (const m of src.matchAll(/^#module\("([^"]+)"\)\s*\n(?:extern\s+"js"\s+fn\s+\w+\([^)]*\)\s*->\s*[^\n=]+=\s*"([^"]+)")/gm)) {
        upstreamRefs.add(`${m[1]}.${m[2]}`)
      }
    }
  }
  return { types, genericTypes, externalTypes, suberrors, fns, allTopFns, traits, upstreamRefs }
}

function splitTop(str, sep = ",") {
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
      out.push(cur.trim())
      cur = ""
    } else cur += ch
  }
  if (cur.trim()) out.push(cur.trim())
  return out
}

function unwrapOuterType(tStr) {
  let s = (tStr ?? "").trim()
  while (s.startsWith("(") && s.endsWith(")")) {
    let d = 0
    let wrapped = true
    for (let i = 0; i < s.length - 1; i++) {
      if (s[i] === "(") d++
      else if (s[i] === ")") d--
      if (d === 0) {
        wrapped = false
        break
      }
    }
    if (!wrapped) break
    s = s.slice(1, -1).trim()
  }
  return s
}

// Phase 9A/9B (B3 + B9): strip `undefined` and `null` from ANY union (`nonNullish.length >= 1`)
function parseNullishUnion(tStr, extraNullable = false) {
  const parts = splitTop(tStr ?? "", "|")
  const hasUndefined = parts.includes("undefined")
  const hasNull = parts.includes("null") || Boolean(extraNullable)
  const nonNullish = parts.filter((p) => p !== "undefined" && p !== "null")
  if (nonNullish.length >= 1 && (hasUndefined || hasNull)) {
    return {
      optional: true,
      hasUndefined,
      hasNull,
      inner: unwrapOuterType(nonNullish.join(" | ")),
    }
  }
  return {
    optional: false,
    hasUndefined: false,
    hasNull: false,
    inner: unwrapOuterType(tStr ?? ""),
  }
}

function cleanTypeName(raw) {
  const noArgs = raw.replace(/<[\s\S]*>$/, "").trim()
  const parts = noArgs.split(".")
  const tail = parts[parts.length - 1]
  if (!/^[A-Za-z_]\w*$/.test(tail) || tail.length <= 1) return undefined
  const p = pascal(tail)
  return p.length > 1 ? p : undefined
}

function canonicalUnionKey(parts) {
  return [...new Set(parts.map((p) => unwrapOuterType(p.trim())))].sort().join("|")
}

function shortHash(str) {
  return createHash("sha256").update(str).digest("hex").slice(0, 8)
}

function literalToEnumCtor(lit) {
  const raw = lit.slice(1, -1)
  if (!raw) return "Empty"
  let ctor = pascal(raw)
  if (!/^[A-Z]/.test(ctor)) ctor = "V" + ctor
  if (RESERVED_ENUM_CTORS.has(ctor)) ctor += "_"
  return ctor
}

function isStringLiteral(s) {
  return s.length >= 2 && s.startsWith('"') && s.endsWith('"')
}

export function generatePackageCode({ pkgName, moduleSpecs, ir, handOverlay, isAtEffectPkg }) {
  const effPfx = pkgName === "Effect" ? "" : "@Effect."
  const streamPfx = pkgName === "Stream" ? "" : "@Stream."
  const schedPfx = pkgName === "Schedule" ? "" : "@Schedule."
  const statePfx = pkgName === "State" ? "" : "@State."
  const opaqueTypes = new Map()
  const generatedEnums = new Map() // enumName -> { variants: [{ctor, lit}], doc }
  const emittedFns = new Set([...handOverlay.fns])
  const emittedTypes = new Set([...handOverlay.types])
  const emittedTraits = new Set([...handOverlay.traits])
  const valueServiceTypes = new Set()

  const localServices = new Map()
  const localReferences = new Set()
  const localServiceModule = new Map()
  const exportPascalNames = new Set()
  for (const modSpec of moduleSpecs) {
    const mod = ir.modules[modSpec]
    if (!mod) continue
    const modShort = pascal(modSpec.split("/").pop())
    for (const exp of mod.exports) {
      exportPascalNames.add(pascal(exp.name))
      if (exp.kind === "reference") {
        let refName = pascal(exp.name === "Reference" ? modShort : exp.name)
        if (RESERVED_TYPE_NAMES.has(refName) && !(refName === pascal(pkgName) && emittedTypes.has(refName))) {
          refName = refName === pascal(pkgName) ? `${pascal(pkgName)}Ref` : `${pascal(pkgName)}${refName}`
        }
        if (!emittedTypes.has(refName) && !Object.hasOwn(KNOWN_MBT_SERVICES, refName)) {
          localReferences.add(refName)
        }
        continue
      }
      if (exp.kind !== "service") continue
      let svcName = pascal(exp.name === "Service" ? modShort : exp.name)
      if (RESERVED_TYPE_NAMES.has(svcName) && !(svcName === pascal(pkgName) && emittedTypes.has(svcName))) {
        svcName = svcName === pascal(pkgName) ? `${pascal(pkgName)}Service` : `${pascal(pkgName)}${svcName}`
      }
      if (emittedTypes.has(svcName) || Object.hasOwn(KNOWN_MBT_SERVICES, svcName)) continue
      localServices.set(svcName, {
        type: svcName,
        trait: `Has${svcName}`,
        cap: `${snake(svcName)}_cap`,
        isValueService: Boolean(exp.isValueService),
      })
      localServiceModule.set(svcName, modSpec)
    }
  }

  const ensureOpaque = (name, doc = "", ctx = undefined) => {
    let clean = pascal(name)
    if (clean.length <= 1) clean = `${pascal(pkgName)}Handle`
    const isGenericHand = handOverlay.genericTypes?.has(clean)
    if (RESERVED_TYPE_NAMES.has(clean) || isGenericHand) {
      if (clean === pascal(pkgName) && emittedTypes.has(clean) && !isGenericHand) return { mbt: clean, isOpaqueFallback: false }
      clean = clean === pascal(pkgName) ? `${pascal(pkgName)}Handle` : `${pascal(pkgName)}${clean}`
    }
    const activeVals = ctx?.activeTypeVars ? new Set(ctx.activeTypeVars.values()) : null
    if (activeVals?.has(clean)) clean = `${clean}Handle`
    if (emittedTypes.has(clean) || localServices.has(clean) || localReferences.has(clean) || Object.hasOwn(KNOWN_MBT_SERVICES, clean)) {
      return { mbt: clean, isOpaqueFallback: false }
    }
    if (ctx?.dryOpaque) {
      ctx.sawDryOpaque = true
      return { mbt: clean, isOpaqueFallback: true }
    }
    if (!opaqueTypes.has(clean)) opaqueTypes.set(clean, doc)
    return { mbt: clean, isOpaqueFallback: true }
  }

  const refService = (svcName) => {
    if (Object.hasOwn(KNOWN_MBT_SERVICES, svcName)) {
      const info = KNOWN_MBT_SERVICES[svcName]
      if (info.pkg === pkgName) {
        return {
          type: info.type.replace(/^@[^.]+\./, ""),
          trait: info.trait.replace(/^@[^.]+\./, ""),
          cap: info.cap,
        }
      }
      if (canDependOn(pkgName, info.pkg)) {
        return info
      }
    }
    return undefined
  }

  const mapUnknown = (fallbackHint, ctx = undefined) => {
    if (pkgName === "Schema") return { mbt: "Unknown" }
    if (canDependOn(pkgName, "Schema")) return { mbt: "@Schema.Unknown" }
    const oq = ensureOpaque(fallbackHint || `${pascal(pkgName)}Value`, "", ctx)
    return { mbt: oq.mbt, isOpaqueFallback: oq.isOpaqueFallback, isSyntheticFallback: oq.isOpaqueFallback }
  }

  const STATE_GENERIC_CONTAINERS = {
    Ref: 1,
    Queue: 1,
    PubSub: 1,
    SubscriptionRef: 1,
    SynchronizedRef: 1,
    TxRef: 1,
    Deferred: 2,
    Pool: 2,
    FiberSet: 2,
    Cache: 3,
    FiberMap: 3,
  }

  const normalizeTsType = (raw) =>
    (raw ?? "")
      .trim()
      .replace(/\bUint8Array<[^<>]*>/g, "Uint8Array")

  const ffiBlocks = []
  const usedFnNames = new Set([...emittedFns, ...(handOverlay.allTopFns ?? [])])
  const usedFfiNames = new Set([...(handOverlay.allTopFns ?? [])])
  const allocFfiName = (base) => {
    let cand = base
    let n = 2
    while (usedFfiNames.has(cand)) cand = `${base}_${n++}`
    usedFfiNames.add(cand)
    return cand
  }

  // §1.3 Efficiency: Deduplicate `ffi_opts_*` per package by hashing JS body
  const optFfiCache = new Map()
  const allocOrReuseOptsFfi = (mappedFields, hintName) => {
    const sigKey = mappedFields.map((mf) => `${mf.rawKey}:${mf.jsKey}`).join("|")
    if (optFfiCache.has(sigKey)) return optFfiCache.get(sigKey)
    const optFfiName = allocFfiName(hintName)
    const assignLines = mappedFields
      .map((mf) => `#|   if (${mf.jsKey} !== undefined) _o[${JSON.stringify(mf.rawKey)}] = ${mf.jsKey};`)
      .join("\n")
    ffiBlocks.push(
      `extern "js" fn ${optFfiName}(${mappedFields.map((mf) => `${mf.fnName} : @ffi.Js`).join(", ")}) -> @ffi.Js =\n  #| (${mappedFields.map((mf) => mf.jsKey).join(", ")}) => {\n  #|   const _o = {};\n${assignLines}\n  #|   return Object.keys(_o).length ? _o : undefined;\n  #| }`,
    )
    optFfiCache.set(sigKey, optFfiName)
    return optFfiName
  }

  // Lazy JS Date <-> Double(epoch ms) FFI helpers for packages at layer <= 4 (e.g. Schema) that cannot import Data
  let dateFromMsFfi = null
  let dateToMsFfi = null
  const ensureDateFromMsFfi = () => {
    if (dateFromMsFfi) return dateFromMsFfi
    dateFromMsFfi = allocFfiName("ffi_gen_date_from_ms")
    ffiBlocks.push(`extern "js" fn ${dateFromMsFfi}(ms : Double) -> @ffi.Js =\n  #| (ms) => new Date(ms)`)
    return dateFromMsFfi
  }
  const ensureDateToMsFfi = () => {
    if (dateToMsFfi) return dateToMsFfi
    dateToMsFfi = allocFfiName("ffi_gen_date_to_ms")
    ffiBlocks.push(`extern "js" fn ${dateToMsFfi}(d : @ffi.Js) -> Double =\n  #| (d) => d.getTime()`)
    return dateToMsFfi
  }
  let ensureArrayFfiName = null
  const ensureArrayFfi = () => {
    if (ensureArrayFfiName) return ensureArrayFfiName
    ensureArrayFfiName = allocFfiName("ffi_gen_ensure_array")
    ffiBlocks.push(`extern "js" fn ${ensureArrayFfiName}(v : @ffi.Js) -> @ffi.Js =\n  #| (v) => Array.isArray(v) ? v : [v]`)
    return ensureArrayFfiName
  }

  // Q4 + Round 2 (#1/#3/#4/#5): Idempotent, full-fidelity raw error decoders (0 `@ffi.Js` leaks)
  const domainErrJsDecoderCache = new Map()
  const unionTryDecoderCache = new Map()
  const unionJsDecoderCache = new Map()
  let upstreamJsDecoderName = null

  const snapshotFfiState = () => ({
    ffiLen: ffiBlocks.length,
    optFfiEntries: [...optFfiCache.entries()],
    usedFfiNames: new Set(usedFfiNames),
    dateFromMsFfi,
    dateToMsFfi,
    ensureArrayFfiName,
  })
  const restoreFfiState = (snap) => {
    ffiBlocks.length = snap.ffiLen
    optFfiCache.clear()
    for (const [k, v] of snap.optFfiEntries) optFfiCache.set(k, v)
    usedFfiNames.clear()
    for (const n of snap.usedFfiNames) usedFfiNames.add(n)
    dateFromMsFfi = snap.dateFromMsFfi
    dateToMsFfi = snap.dateToMsFfi
    ensureArrayFfiName = snap.ensureArrayFfiName
  }

  const ensureDomainErrJsDecoder = (entry) => {
    const key = `${entry.pkg}.${entry.mbtType}`
    if (domainErrJsDecoderCache.has(key)) return domainErrJsDecoderCache.get(key)
    const pfx = entry.pkg === pkgName ? "" : `@${entry.pkg}.`
    const fnName = allocFfiName(`_gen_decode_err_${snake(entry.mbtType)}`)
    ffiBlocks.push(
      `fn ${fnName}(e : @ffi.Js) -> @ffi.Js {\n  if @ffi.ffi_is_mbt_error(e) {\n    e\n  } else {\n    @ffi.js(${pfx}${entry.fromRawFn}(e.cast()))\n  }\n}`,
    )
    domainErrJsDecoderCache.set(key, fnName)
    return fnName
  }

  const ensureUpstreamJsDecoder = () => {
    if (upstreamJsDecoderName) return upstreamJsDecoderName
    const fnName = allocFfiName("_gen_decode_upstream_err")
    ffiBlocks.push(
      `fn ${fnName}(e : @ffi.Js) -> @ffi.Js {\n  if @ffi.ffi_is_mbt_error(e) {\n    e\n  } else {\n    @ffi.js(${effPfx}upstream_error_from_js(e))\n  }\n}`,
    )
    upstreamJsDecoderName = fnName
    return fnName
  }

  const ensureUnionRawTryDecoder = (tsNames) => {
    const byMbt = new Map()
    for (const n of tsNames) {
      const entry = Object.hasOwn(ERROR_DECODER_REGISTRY, n) ? ERROR_DECODER_REGISTRY[n] : null
      if (!entry) continue
      if (entry.pkg !== pkgName && !canDependOn(pkgName, entry.pkg)) continue
      const k = `${entry.pkg}.${entry.mbtType}`
      if (!byMbt.has(k)) {
        byMbt.set(k, { ...entry, tsTags: [...entry.tsTags] })
      } else {
        const existing = byMbt.get(k)
        for (const t of entry.tsTags) {
          if (!existing.tsTags.includes(t)) existing.tsTags.push(t)
        }
      }
    }
    const reachable = [...byMbt.values()]
    const cacheKey = reachable
      .map((e) => `${e.pkg}.${e.mbtType}:${[...e.tsTags].sort().join(",")}`)
      .sort()
      .join("|")
    if (unionTryDecoderCache.has(cacheKey)) return unionTryDecoderCache.get(cacheKey)
    const suffix = reachable.length === 0 ? "none" : shortHash(cacheKey)
    const fnName = allocFfiName(`_gen_try_decode_union_${suffix}`)
    if (reachable.length === 0) {
      ffiBlocks.push(`fn ${fnName}(_raw : ${effPfx}RawError) -> Error? {\n  None\n}`)
    } else {
      const arms = []
      const usedTags = new Set()
      for (const entry of reachable) {
        const pfx = entry.pkg === pkgName ? "" : `@${entry.pkg}.`
        const tags = entry.tsTags.filter((t) => !usedTags.has(t))
        if (tags.length === 0) continue
        for (const t of tags) usedTags.add(t)
        const pat = tags.map((t) => JSON.stringify(t)).join(" | ")
        arms.push(`    ${pat} => {\n      let _e : Error = ${pfx}${entry.fromRawFn}(_raw)\n      Some(_e)\n    }`)
      }
      ffiBlocks.push(
        `fn ${fnName}(_raw : ${effPfx}RawError) -> Error? {\n  match _raw.tag() {\n${arms.join("\n")}\n    _ => None\n  }\n}`,
      )
    }
    unionTryDecoderCache.set(cacheKey, fnName)
    return fnName
  }

  const ensureUnionJsDecoder = (tsNames) => {
    const tryFn = ensureUnionRawTryDecoder(tsNames)
    if (unionJsDecoderCache.has(tryFn)) return unionJsDecoderCache.get(tryFn)
    const fnName = allocFfiName(`${tryFn}_js`)
    ffiBlocks.push(
      `fn ${fnName}(e : @ffi.Js) -> @ffi.Js {\n  if @ffi.ffi_is_mbt_error(e) {\n    e\n  } else {\n    @ffi.js(${effPfx}raw_error_or_upstream(e.cast(), ${tryFn}))\n  }\n}`,
    )
    unionJsDecoderCache.set(tryFn, fnName)
    return fnName
  }

  // Round 2 (#4): Denylist non-error wrapper/value type names in error channel
  const NON_ERROR_TYPE_NAMES = new Set([
    "Cause",
    "Done",
    "Error",
    "Option",
    "Result",
    "Exit",
  ])
  const ERROR_TYPE_VAR_RE = /^(?:E\d*|E[A-Z]\d*|EOut\d*|EIn\d*|[A-Z]E\d*|OutErr(?:\d*|[A-Z])|InErr(?:\d*|[A-Z])|Err(?:\d*|[A-Z]))$/

  const classifyTsError = (eRaw, ctx) => {
    const trimmed = (eRaw ?? "").trim()
    if (!trimmed || trimmed === "never" || trimmed === "any" || trimmed === "unknown") {
      return { mode: "poly", mbtErr: "E" }
    }
    const parts = splitTop(trimmed, "|")
      .map((p) => unwrapOuterType(p.trim()))
      .filter((p) => p && p !== "never" && p !== "undefined")
    if (parts.length === 0) return { mode: "poly", mbtErr: "E" }

    const typeVars = []
    const concrete = []
    for (const part of parts) {
      if (ctx?.activeTypeVars?.has(part) || ERROR_TYPE_VAR_RE.test(part)) {
        if (!typeVars.includes(part)) typeVars.push(part)
        continue
      }
      if (
        part.includes("?") ||
        part.includes(" extends ") ||
        part.includes("[") ||
        part.includes("=>") ||
        part.includes("{") ||
        part.includes("...") ||
        /^(?:Exclude|Extract|ReasonOf|Without|Unify|NoInfer|ExtractError|Tags|ExcludeTag|ExtractTag)</.test(part)
      ) {
        return { mode: "poly", mbtErr: "E" }
      }
      const noGen = part.replace(/<[\s\S]*>$/, "").trim()
      const segs = noGen.split(".")
      const clean = segs[segs.length - 1]
      if (NON_ERROR_TYPE_NAMES.has(clean)) {
        return { mode: "poly", mbtErr: "E" }
      }
      if (!/^[A-Z][A-Za-z0-9_]*$/.test(clean) || clean.length <= 2) {
        return { mode: "poly", mbtErr: "E" }
      }
      if (!concrete.includes(clean)) concrete.push(clean)
    }
    if (concrete.length === 0) {
      return { mode: "poly", mbtErr: "E" }
    }
    if (typeVars.length > 0) {
      return {
        mode: "mixed_union",
        mbtErr: "Error",
        tsNames: concrete,
        typeVars,
      }
    }
    if (concrete.length === 1) {
      const n = concrete[0]
      const entry = Object.hasOwn(ERROR_DECODER_REGISTRY, n) ? ERROR_DECODER_REGISTRY[n] : null
      if (entry && (entry.pkg === pkgName || canDependOn(pkgName, entry.pkg))) {
        return {
          mode: "domain",
          mbtErr: entry.pkg === pkgName ? entry.mbtType : `@${entry.pkg}.${entry.mbtType}`,
          entry,
          tsName: n,
        }
      }
      return {
        mode: "upstream",
        mbtErr: `${effPfx}UpstreamError`,
        tsName: n,
      }
    }
    return {
      mode: "union",
      mbtErr: "Error",
      tsNames: concrete,
    }
  }

  const errorConstrainedVarsFor = (errInfo, ctx) => {
    if (errInfo?.mode !== "mixed_union" || !errInfo.typeVars?.length) return null
    const s = new Set()
    for (const tv of errInfo.typeVars) {
      s.add(ctx?.activeTypeVars?.get(tv) ?? tv)
    }
    return s
  }

  const errorUnionDocLines = (errInfo) => {
    if (errInfo?.mode === "union") {
      return [`- **Error Union**: \`${errInfo.tsNames.join(" | ")}\` (decoded into MoonBit \`Error\`; match with \`catch\`).`]
    }
    if (errInfo?.mode === "mixed_union") {
      return [`- **Error Union**: \`${[...errInfo.typeVars, ...errInfo.tsNames].join(" | ")}\` (user \`Error\` passes through unchanged; upstream members decoded into MoonBit \`Error\`).`]
    }
    return []
  }

  const errorWitnessLinesFor = (tparams) => {
    const lines = []
    for (const tp of tparams ?? []) {
      const m = /^([A-Za-z0-9_]+)\s*:\s*Error$/.exec(tp.trim())
      if (!m) continue
      const tv = m[1]
      const vn = `_err_${snake(tv)}`
      lines.push(`  let ${vn} : (${tv}) -> Unit raise = _e => raise _e\n  ignore(${vn})\n`)
    }
    return lines.join("")
  }

  const wrapEffectWithError = (rawEffExpr, errInfo) => {
    if (errInfo.mode === "domain") {
      const pfx = errInfo.entry.pkg === pkgName ? "" : `@${errInfo.entry.pkg}.`
      return `${effPfx}Effect::decode_error_raw(${effPfx}unsafe_from_js(${rawEffExpr}), ${pfx}${errInfo.entry.fromRawFn})`
    }
    if (errInfo.mode === "upstream") {
      return `${effPfx}Effect::decode_upstream(${effPfx}unsafe_from_js(${rawEffExpr}))`
    }
    if (errInfo.mode === "union" || errInfo.mode === "mixed_union") {
      const tryFn = ensureUnionRawTryDecoder(errInfo.tsNames)
      return `${effPfx}Effect::decode_error_or_upstream_raw(${effPfx}unsafe_from_js(${rawEffExpr}), ${tryFn})`
    }
    return `${effPfx}unsafe_from_js(${rawEffExpr})`
  }

  const wrapLayerWithError = (layerExpr, errInfo) => {
    if (errInfo.mode === "domain") {
      const pfx = errInfo.entry.pkg === pkgName ? "" : `@${errInfo.entry.pkg}.`
      return `${effPfx}Layer::decode_error_raw(${layerExpr}, ${pfx}${errInfo.entry.fromRawFn})`
    }
    if (errInfo.mode === "upstream") {
      return `${effPfx}Layer::decode_upstream(${layerExpr})`
    }
    if (errInfo.mode === "union" || errInfo.mode === "mixed_union") {
      const tryFn = ensureUnionRawTryDecoder(errInfo.tsNames)
      return `${effPfx}Layer::decode_error_or_upstream_raw(${layerExpr}, ${tryFn})`
    }
    return layerExpr
  }

  const wrapStreamWithError = (rawStreamExpr, errInfo) => {
    if (errInfo.mode === "domain") {
      const dec = ensureDomainErrJsDecoder(errInfo.entry)
      return `${streamPfx}unsafe_from_js(@ffi.ffi_stream_map_error(${rawStreamExpr}, ${dec}))`
    }
    if (errInfo.mode === "upstream") {
      const dec = ensureUpstreamJsDecoder()
      return `${streamPfx}unsafe_from_js(@ffi.ffi_stream_map_error(${rawStreamExpr}, ${dec}))`
    }
    if (errInfo.mode === "union" || errInfo.mode === "mixed_union") {
      const dec = ensureUnionJsDecoder(errInfo.tsNames)
      return `${streamPfx}unsafe_from_js(@ffi.ffi_stream_map_error(${rawStreamExpr}, ${dec}))`
    }
    return `${streamPfx}unsafe_from_js(${rawStreamExpr})`
  }

  const wrapSinkWithError = (rawSinkExpr, errInfo) => {
    if (errInfo.mode === "domain") {
      const dec = ensureDomainErrJsDecoder(errInfo.entry)
      return `${streamPfx}unsafe_sink_from_js(@ffi.ffi_sink_map_error(${rawSinkExpr}, ${dec}))`
    }
    if (errInfo.mode === "upstream") {
      const dec = ensureUpstreamJsDecoder()
      return `${streamPfx}unsafe_sink_from_js(@ffi.ffi_sink_map_error(${rawSinkExpr}, ${dec}))`
    }
    if (errInfo.mode === "union" || errInfo.mode === "mixed_union") {
      const dec = ensureUnionJsDecoder(errInfo.tsNames)
      return `${streamPfx}unsafe_sink_from_js(@ffi.ffi_sink_map_error(${rawSinkExpr}, ${dec}))`
    }
    return `${streamPfx}unsafe_sink_from_js(${rawSinkExpr})`
  }

  // Q3: Curated shared enums & named-alias auto enums
  const lookupCuratedEnum = (unionParts, aliasName) => {
    let key = unionParts ? canonicalUnionKey(unionParts) : null
    let entry = key && Object.hasOwn(CURATED_ENUM_UNIONS, key) ? CURATED_ENUM_UNIONS[key] : null
    if (!entry && aliasName && Object.hasOwn(CURATED_ENUM_ALIASES, aliasName)) {
      const isOpen = unionParts?.some((p) => p === "string" || p === "(string & {})")
      if (!isOpen) entry = CURATED_ENUM_UNIONS[CURATED_ENUM_ALIASES[aliasName]]
    }
    if (!entry) return null
    if (entry.pkg !== pkgName && !canDependOn(pkgName, entry.pkg)) return null
    const pfx = entry.pkg === pkgName ? "" : `@${entry.pkg}.`
    return {
      mbt: `${pfx}${entry.mbtType}`,
      isCuratedEnum: true,
      enumEntry: entry,
      enumPfx: pfx,
      needsConversion: true,
    }
  }

  const tryAutoNamedEnum = (unionParts, meta, ctx) => {
    const aliasName = meta?.typeAliasName
    const aliasMod = meta?.typeAliasModule
    if (!aliasName || !aliasMod) return null
    if (resolveExpandedEffectPkg(aliasMod) !== pkgName) return null
    if (unionParts.length < 2 || unionParts.length > 12) return null
    if (!unionParts.every(isStringLiteral)) return null
    const enumName = pascal(aliasName)
    if (RESERVED_TYPE_NAMES.has(enumName) || localServices.has(enumName) || opaqueTypes.has(enumName)) return null
    if (emittedTypes.has(enumName) && !generatedEnums.has(enumName)) return null

    if (generatedEnums.has(enumName)) {
      const existing = generatedEnums.get(enumName)
      return {
        mbt: enumName,
        isGeneratedEnum: true,
        enumName,
        defaultCtor: existing.variants[0].ctor,
        needsConversion: true,
      }
    }

    const variants = []
    const seenCtors = new Set()
    for (const lit of unionParts) {
      const ctor = literalToEnumCtor(lit)
      if (seenCtors.has(ctor)) return null
      seenCtors.add(ctor)
      variants.push({ ctor, lit })
    }
    if (!ctx?.dryOpaque) {
      generatedEnums.set(enumName, {
        variants,
        doc: `String-literal union \`${aliasName}\` from \`${aliasMod}\`.`,
      })
      emittedTypes.add(enumName)
    }
    return {
      mbt: enumName,
      isGeneratedEnum: true,
      enumName,
      defaultCtor: variants[0].ctor,
      needsConversion: true,
    }
  }

  const mapCoreType = (rawS, pos, fallbackHint, ctx = undefined, meta = undefined) => {
    const s = normalizeTsType(rawS)
    if (!s || s === "any" || s === "unknown") {
      return mapUnknown(fallbackHint, ctx)
    }
    // B6: Symbol-accurate Duration.Input / Duration detection from tsrs-ir v4 (NEVER bare `s === "Input"`)
    if (meta?.isDurationInput) {
      return { mbt: `${effPfx}Duration`, isDurationInput: true }
    }
    if (meta?.isDuration) {
      return { mbt: `${effPfx}Duration`, isDurationInput: Boolean(ctx?.allowDurationInput) }
    }
    // Q3: Closed string-literal unions reported via IR v4 `stringLiteralMembers` (covers named TS aliases whose typeStr is the alias name)
    if (Array.isArray(meta?.stringLiteralMembers) && meta.stringLiteralMembers.length >= 2) {
      const litParts = meta.stringLiteralMembers.map((v) => JSON.stringify(v))
      const curatedMeta = lookupCuratedEnum(litParts, meta.typeAliasName)
      if (curatedMeta) return curatedMeta
      const autoMeta = tryAutoNamedEnum(litParts, meta, ctx)
      if (autoMeta) return autoMeta
      return { mbt: "String", allowedLiterals: litParts }
    }
    if (ctx?.specializedTypeVars?.has(s)) {
      return mapCoreType(ctx.specializedTypeVars.get(s), pos, fallbackHint, ctx)
    }
    if (ctx?.activeTypeVars?.has(s)) {
      const mbtVar = ctx.activeTypeVars.get(s)
      if (pos === "in" && !ctx?.inOptionField && !ctx?.inFn) {
        ctx.boundInputTypeVars.add(mbtVar)
        return { mbt: mbtVar, isTypeVar: true }
      }
      if (ctx.boundInputTypeVars.has(mbtVar)) {
        return { mbt: mbtVar, isTypeVar: true }
      }
      return mapUnknown(fallbackHint, ctx)
    }
    if ((s === "E" && ctx?.allowOuterE) || (s === "R" && ctx?.allowOuterR)) {
      return { mbt: s, isTypeVar: true }
    }
    if (/^[A-Z]\d*$/.test(s)) {
      return mapUnknown(fallbackHint, ctx)
    }
    if (s === "string") return { mbt: "String" }
    if (s === "boolean") return { mbt: "Bool" }
    if (s === "void" || s === "undefined" || s === "never" || s === "null") return { mbt: "Unit" }
    // Q2: Default `number` -> `Double` symmetrically; `Int32` only via curated INT32_PARAM_TABLE (or int-literal union)
    if (s === "number") {
      if (ctx?.forceInt32) return { mbt: "Int32", needsConversion: pos === "out" }
      return { mbt: "Double" }
    }
    // 9A: Int64 input MUST normalize via ffi_i64_out (`BigInt.asIntN(64, x)`)
    if (s === "bigint") return { mbt: "Int64", needsConversion: pos === "in" }
    if (s === "Uint8Array") return { mbt: "Bytes" }
    // B5: JS Date <-> @Data.Utc via ffi_date_from_utc / ffi_utc_from_date
    if (s === "Date") {
      if (pkgName === "Data") return { mbt: "Utc", isJsDate: true, needsConversion: true }
      if (canDependOn(pkgName, "Data")) return { mbt: "@Data.Utc", isJsDate: true, needsConversion: true }
      return { mbt: "Double", isJsDateMillis: true, needsConversion: true }
    }
    // B6: Qualified Duration names only (never bare `"Input"`)
    if (s === "Duration.Input" || s === "DurationInput") {
      return { mbt: `${effPfx}Duration`, isDurationInput: true }
    }
    if (s === "Duration.Duration" || (s === "Duration" && ctx?.modSpec === "effect/Duration")) {
      return { mbt: `${effPfx}Duration`, isDurationInput: Boolean(ctx?.allowDurationInput) }
    }
    // Q3: Curated single-name alias (e.g. Concurrency, LogLevel)
    const curatedSingle = lookupCuratedEnum(null, s.includes(".") ? s.split(".").pop() : s)
    if (curatedSingle) return curatedSingle

    if (isStringLiteral(s)) return { mbt: "String" }

    // B10: URL-only input / output converts via ffi_url_from_string / ffi_url_to_string
    if (s === "URL") return { mbt: "String", isJsUrl: true, needsConversion: true }

    const unionParts = splitTop(s, "|").map((p) => unwrapOuterType(p))
    if (unionParts.length > 1) {
      // Q3: Curated shared enums by sorted canonical member set
      const curated = lookupCuratedEnum(unionParts, meta?.typeAliasName)
      if (curated) return curated

      // B10: `string | URL` (or `string | URL | UrlObject`) on input accepts String directly
      if (pos === "in" && unionParts.includes("string") && unionParts.includes("URL")) {
        return { mbt: "String" }
      }

      // Q3: Auto-generate enum ONLY for named TS string-literal union aliases owned by this package
      const autoEnum = tryAutoNamedEnum(unionParts, meta, ctx)
      if (autoEnum) return autoEnum

      // Open unions `Model | (string & {})` or inline string-literal unions -> String (with doc hint for closed inline literals)
      if (unionParts.every((p) => isStringLiteral(p) || p === "string" || p === "string & {}")) {
        const isClosed = unionParts.every(isStringLiteral)
        return isClosed ? { mbt: "String", allowedLiterals: unionParts } : { mbt: "String" }
      }
      if (unionParts.every((p) => /^-?\d+$/.test(p))) {
        return { mbt: "Int32", needsConversion: pos === "out" }
      }
      if (unionParts.includes("Redacted<string>") && unionParts.includes("string")) {
        if (pkgName === "Providers") return { mbt: "Redacted[String]" }
        if (canDependOn(pkgName, "Providers")) return { mbt: "@Providers.Redacted[String]" }
        const oq = ensureOpaque("RedactedSecret", "", ctx)
        return { mbt: oq.mbt, isOpaqueFallback: oq.isOpaqueFallback }
      }
      if (unionParts.includes("Uint8Array") && unionParts.includes("string")) return { mbt: "String" }
      if (unionParts.includes("Date") && unionParts.includes("number")) return { mbt: "Double" }
      if (unionParts.length === 2) {
        // Handle `T | T[]` / `T | readonly T[]` / `T | Array<T>` / `T | ReadonlyArray<T>` explicitly:
        // on output (`pos === "out"`), JS may return a bare scalar `T` (e.g. `searchParamsFromURL` returning `string | string[]`),
        // so coerce scalars via `Array.isArray(v) ? v : [v]` before `Array::from_fixed_array`!
        const extractArrElem = (u) => {
          const m1 = /^(?:ReadonlyArray|Array)<([\s\S]+)>$/.exec(u)
          if (m1) return unwrapOuterType(m1[1].trim())
          const m2 = /^(?:readonly\s+)?(.+)\[\]$/.exec(u)
          if (m2 && !m2[1].includes("]") && splitTop(m2[1], "|").length === 1) return unwrapOuterType(m2[1].trim())
          return null
        }
        for (let i = 0; i < 2; i++) {
          const arrElem = extractArrElem(unionParts[i])
          const scalar = unwrapOuterType(unionParts[1 - i])
          if (arrElem && arrElem === scalar) {
            const inner = mapCoreType(arrElem, pos, `${fallbackHint}Item`, ctx)
            if (inner && !inner.isFn) {
              return {
                mbt: `Array[${inner.mbt}]`,
                isArray: true,
                innerMapped: inner,
                coerceScalarToArray: pos === "out",
                needsConversion: true,
              }
            }
          }
        }
      }
      if (pos === "in" && unionParts.length === 2) {
        const iterPart = unionParts.find((u) => /^Iterable<([\s\S]+)>$/.test(u))
        const otherPart = unionParts.find((u) => u !== iterPart)
        if (iterPart && otherPart) {
          const iterInner = /^Iterable<([\s\S]+)>$/.exec(iterPart)[1].trim()
          if (iterInner === unwrapOuterType(otherPart)) {
            const inner = mapCoreType(iterInner, pos, `${fallbackHint}Item`, ctx)
            if (inner && !inner.isFn) {
              return { mbt: `Array[${inner.mbt}]`, isArray: true, innerMapped: inner, needsConversion: true }
            }
          }
        }
      }
    }

    // Q5.2: Mechanical callbacks in input positions (all type vars must be bound by earlier params)
    if (pos === "in" && !ctx?.inFn && !ctx?.inOptionField) {
      const fnCtx = { ...ctx, inFn: true, forceInt32: false, flags: { hasUnusableFallbackER: false } }
      const commitFn = (res) => {
        if (fnCtx.flags.hasUnusableFallbackER && ctx?.flags) {
          ctx.flags.hasUnusableFallbackER = true
        }
        return res
      }
      const mLazy = /^LazyArg<([\s\S]+)>$/.exec(s)
      if (mLazy && !mLazy[1].includes("=>")) {
        const retM = mapCoreType(mLazy[1].trim(), "out", `${fallbackHint}Ret`, fnCtx)
        if (retM && !retM.isFn && !retM.isOpaqueFallback) {
          return commitFn({ mbt: `() -> ${retM.mbt}`, isFn: true, arity: 0, retMapped: retM })
        }
      }
      const mPred = /^Predicate<([\s\S]+)>$/.exec(s)
      if (mPred && !mPred[1].includes("=>")) {
        const argM = mapCoreType(mPred[1].trim(), "in", `${fallbackHint}Arg`, fnCtx)
        if (argM && !argM.isFn && !argM.isOpaqueFallback) {
          return commitFn({ mbt: `(${argM.mbt}) -> Bool`, isFn: true, arity: 1, argMapped: argM, retMapped: { mbt: "Bool" }, isPredicate: true })
        }
      }
      const mArrow0 = /^\(\s*\)\s*=>\s*([\s\S]+)$/.exec(s)
      if (mArrow0 && !mArrow0[1].includes("=>")) {
        const retM = mapCoreType(mArrow0[1].trim(), "out", `${fallbackHint}Ret`, fnCtx)
        if (retM && !retM.isFn && !retM.isOpaqueFallback) {
          return commitFn({ mbt: `() -> ${retM.mbt}`, isFn: true, arity: 0, retMapped: retM })
        }
      }
      const mArrowN = /^\(([^()]+)\)\s*=>\s*([\s\S]+)$/.exec(s)
      if (mArrowN && !mArrowN[2].includes("=>")) {
        const pParts = splitTop(mArrowN[1], ",")
        const rawRet = mArrowN[2].trim()
        const isTypePred = /^[A-Za-z_$][\w$]*\s+is\s+[\s\S]+$/.test(rawRet)
        const retM = isTypePred ? { mbt: "Bool" } : mapCoreType(rawRet, "out", `${fallbackHint}Ret`, fnCtx)
        if (retM && !retM.isFn && !retM.isOpaqueFallback) {
          if (pParts.length === 1) {
            const pm = /^[A-Za-z_$][\w$]*\s*:\s*([\s\S]+)$/.exec(pParts[0].trim())
            if (pm && !pm[1].includes("=>")) {
              const argM = mapCoreType(pm[1].trim(), "in", `${fallbackHint}Arg`, fnCtx)
              if (argM && !argM.isFn && !argM.isOpaqueFallback) {
                return commitFn({
                  mbt: `(${argM.mbt}) -> ${retM.mbt}`,
                  isFn: true,
                  arity: 1,
                  argMapped: argM,
                  retMapped: retM,
                  isPredicate: retM.mbt === "Bool",
                })
              }
            }
          } else if (pParts.length === 2) {
            const pm0 = /^([A-Za-z_$][\w$]*)\s*:\s*([\s\S]+)$/.exec(pParts[0].trim())
            const pm1 = /^([A-Za-z_$][\w$]*)\s*:\s*([\s\S]+)$/.exec(pParts[1].trim())
            if (pm0 && pm1 && !pm0[2].includes("=>") && !pm1[2].includes("=>")) {
              const arg0 = mapCoreType(pm0[2].trim(), "in", `${fallbackHint}Arg0`, fnCtx)
              const isIndexArg = pm1[2].trim() === "number" && /^(?:i|idx|index|n)$/.test(pm1[1])
              const arg1 = isIndexArg
                ? { mbt: "Int32", needsConversion: true }
                : mapCoreType(pm1[2].trim(), "in", `${fallbackHint}Arg1`, fnCtx)
              if (arg0 && arg1 && !arg0.isFn && !arg1.isFn && !arg0.isOpaqueFallback && !arg1.isOpaqueFallback) {
                return commitFn({
                  mbt: `(${arg0.mbt}, ${arg1.mbt}) -> ${retM.mbt}`,
                  isFn: true,
                  arity: 2,
                  arg0Mapped: arg0,
                  arg1Mapped: arg1,
                  retMapped: retM,
                  isPredicate: retM.mbt === "Bool",
                })
              }
            }
          }
        }
      }
    }

    const mOpt = /^(?:Option\.)?Option<([\s\S]+)>$/.exec(s)
    if (mOpt) {
      const inner = mapCoreType(mOpt[1].trim(), pos, `${fallbackHint}Value`, ctx)
      if (!inner) return undefined
      return {
        mbt: `${inner.mbt}?`,
        isEffectOption: true,
        needsConversion: true,
        innerMapped: inner,
      }
    }
    const mRes = /^(?:Result\.)?Result<([\s\S]+)>$/.exec(s)
    if (mRes) {
      const parts = splitTop(mRes[1], ",")
      if (parts.length === 1 || parts.length === 2) {
        const okMapped = mapCoreType(parts[0].trim(), pos, `${fallbackHint}Ok`, ctx)
        const errRaw = parts.length === 2 ? parts[1].trim() : "never"
        const errMapped = errRaw === "never"
          ? { mbt: `${effPfx}NoError` }
          : mapCoreType(errRaw, pos, `${fallbackHint}Error`, ctx)
        if (okMapped && errMapped) {
          return {
            mbt: `Result[${okMapped.mbt}, ${errMapped.mbt}]`,
            isEffectResult: true,
            needsConversion: true,
            okMapped,
            errMapped,
          }
        }
      }
    }

    const mRec = /^(?:ReadonlyRecord|Record)<string,\s*([\s\S]+)>$/.exec(s)
    if (mRec) {
      const valM = mapCoreType(mRec[1].trim(), pos, `${fallbackHint}Val`, ctx)
      if (valM && !valM.isFn) {
        return {
          mbt: `Map[String, ${valM.mbt}]`,
          isRecord: true,
          needsConversion: true,
          valMapped: valM,
        }
      }
    }

    // Q5.2: Safe 2-element tuple returns (non-rest, both elements mappable without opaque fallback)
    if (pos === "out") {
      const mTup = /^(?:readonly\s+)?\[([^\[\]]+)\]$/.exec(s)
      if (mTup && !mTup[1].includes("...")) {
        const tParts = splitTop(mTup[1], ",")
        if (tParts.length === 2) {
          const stripLabel = (p) => {
            const lm = /^[A-Za-z_$][\w$]*\??\s*:\s*([\s\S]+)$/.exec(p.trim())
            return lm ? lm[1].trim() : p.trim()
          }
          const e0 = mapCoreType(stripLabel(tParts[0]), "out", `${fallbackHint}First`, ctx)
          const raw1 = stripLabel(tParts[1])
          const e1 =
            ctx?.forceTuple2IndexInt32 && raw1 === "number"
              ? { mbt: "Int32", needsConversion: true }
              : mapCoreType(raw1, "out", `${fallbackHint}Second`, ctx)
          if (e0 && e1 && !e0.isFn && !e1.isFn && !e0.isOpaqueFallback && !e1.isOpaqueFallback) {
            return {
              mbt: `(${e0.mbt}, ${e1.mbt})`,
              isTuple2: true,
              elem0: e0,
              elem1: e1,
              needsConversion: true,
            }
          }
        }
      }
    }

    const mArr = /^(?:ReadonlyArray|Array)<([\s\S]+)>$/.exec(s)
    const mIter = pos === "in" && !mArr ? /^Iterable<([\s\S]+)>$/.exec(s) : null
    const mRoTuple = /^readonly\s*\[\s*([^,\]]+)\s*,\s*\.\.\.\s*([^,\]]+?)\[\]\s*\]$/.exec(s)
    const mMutTuple = /^\[\s*([^,\]]+)\s*,\s*\.\.\.\s*([^,\]]+?)\[\]\s*\]$/.exec(s)
    let bracketInner = null
    if (!mArr && !mIter && !mRoTuple && !mMutTuple && !s.startsWith("{") && unionParts.length === 1) {
      const mb = /^(?:readonly\s+)?(.+)\[\]$/.exec(s)
      if (mb && !mb[1].includes("]")) bracketInner = unwrapOuterType(mb[1].trim())
    }
    const arrInnerRaw =
      mArr?.[1] ??
      mIter?.[1] ??
      (mRoTuple && mRoTuple[1].trim() === mRoTuple[2].trim() ? mRoTuple[1] : null) ??
      (mMutTuple && mMutTuple[1].trim() === mMutTuple[2].trim() ? mMutTuple[1] : null) ??
      bracketInner
    if (arrInnerRaw) {
      const inner = mapCoreType(arrInnerRaw.trim(), pos, `${fallbackHint}Item`, ctx)
      if (!inner || inner.isFn) return undefined
      // B1: ALWAYS `needsConversion: true` because MoonBit Array[T] is `{ buf, len }`, NEVER a raw JS Array!
      return {
        mbt: `Array[${inner.mbt}]`,
        isArray: true,
        innerMapped: inner,
        needsConversion: true,
      }
    }
    const mRed = /^Redacted(?:<|\.)(?:[\w.]*\.)?Redacted<([\s\S]+)>$|^Redacted<([\s\S]+)>$/.exec(s)
    if (mRed) {
      const inner = mapCoreType((mRed[1] ?? mRed[2]).trim(), pos, `${fallbackHint}Secret`, ctx)
      if (pkgName === "Providers") return { mbt: `Redacted[${inner?.mbt ?? "String"}]` }
      if (canDependOn(pkgName, "Providers")) return { mbt: `@Providers.Redacted[${inner?.mbt ?? "String"}]` }
      const oq = ensureOpaque("RedactedSecret", "", ctx)
      return { mbt: oq.mbt, isOpaqueFallback: oq.isOpaqueFallback }
    }

    // Map core Effect generic containers when inside own or higher DAG package
    const mapGenericArgMapped = (argRaw, kind) => {
      const tr = normalizeTsType(argRaw)
      if (tr === "any") return undefined
      if (tr === "never") {
        if (kind === "err") return { mbt: `${effPfx}NoError` }
        if (kind === "env") return { mbt: `${effPfx}NoEnv` }
        return { mbt: "Unit" }
      }
      if (tr === "_") {
        if (kind === "val") return { mbt: "Unit" }
        if (kind === "err") return { mbt: `${effPfx}NoError` }
        if (kind === "env") return { mbt: `${effPfx}NoEnv` }
      }
      const mapped = mapCoreType(tr, pos, fallbackHint, ctx)
      if (mapped?.isFn) return undefined
      if (mapped?.isSyntheticFallback && (kind === "err" || kind === "env")) {
        if (ctx?.flags) ctx.flags.hasUnusableFallbackER = true
      }
      return mapped
    }
    const mapGenericArg = (argRaw, kind) => mapGenericArgMapped(argRaw, kind)?.mbt

    const mEff = /^(?:Effect\.)?Effect<([\s\S]+)>$/.exec(s)
    if (mEff && (pkgName === "Effect" || canDependOn(pkgName, "Effect"))) {
      const args = splitTop(mEff[1], ",")
      const aMapped = mapGenericArgMapped(args[0] ?? "void", "val")
      const eM = mapGenericArg(args[1] ?? "never", "err")
      const rM = mapGenericArg(args[2] ?? "never", "env")
      if (aMapped && eM && rM) {
        const aNeedsConv = Boolean(
          aMapped.needsConversion ||
            aMapped.mbt === "Int64" ||
            aMapped.mbt === "UInt" ||
            aMapped.mbt === "UInt32",
        )
        return {
          mbt: `${effPfx}Effect[${aMapped.mbt}, ${eM}, ${rM}]`,
          isEffectContainer: true,
          aMapped,
          needsConversion: aNeedsConv,
        }
      }
    }
    const mLayer = /^(?:Layer\.)?Layer<([\s\S]+)>$/.exec(s)
    if (mLayer && (pkgName === "Effect" || canDependOn(pkgName, "Effect"))) {
      const args = splitTop(mLayer[1], ",")
      const oM = mapGenericArg(args[0] ?? "never", "env")
      const eM = mapGenericArg(args[1] ?? "never", "err")
      const iM = mapGenericArg(args[2] ?? "never", "env")
      if (oM && eM && iM) return { mbt: `${effPfx}Layer[${oM}, ${eM}, ${iM}]` }
    }
    const mFiber = /^(?:Fiber\.)?Fiber<([\s\S]+)>$/.exec(s)
    if (mFiber && (pkgName === "Effect" || canDependOn(pkgName, "Effect"))) {
      const args = splitTop(mFiber[1], ",")
      const aM = mapGenericArg(args[0] ?? "unknown", "val")
      const eM = mapGenericArg(args[1] ?? "never", "err")
      if (aM && eM) return { mbt: `${effPfx}Fiber[${aM}, ${eM}]` }
    }
    const mStream = /^(?:Stream\.)?Stream<([\s\S]+)>$/.exec(s)
    if (mStream && (pkgName === "Stream" || canDependOn(pkgName, "Stream"))) {
      const args = splitTop(mStream[1], ",")
      const aMapped = mapGenericArgMapped(args[0] ?? "unknown", "val")
      const eM = mapGenericArg(args[1] ?? "never", "err")
      const rM = mapGenericArg(args[2] ?? "never", "env")
      if (aMapped && eM && rM) {
        const aNeedsConv = Boolean(
          aMapped.needsConversion ||
            aMapped.mbt === "Int64" ||
            aMapped.mbt === "UInt" ||
            aMapped.mbt === "UInt32",
        )
        return {
          mbt: `${streamPfx}Stream[${aMapped.mbt}, ${eM}, ${rM}]`,
          isStreamContainer: true,
          aMapped,
          needsConversion: aNeedsConv,
        }
      }
    }
    const mSink = /^(?:Sink\.)?Sink<([\s\S]+)>$/.exec(s)
    if (mSink && (pkgName === "Stream" || canDependOn(pkgName, "Stream"))) {
      const args = splitTop(mSink[1], ",")
      const aM = mapGenericArg(args[0] ?? "void", "val")
      const inM = mapGenericArg(args[1] ?? "unknown", "val")
      const eM = mapGenericArg(args[3] ?? "never", "err")
      const rM = mapGenericArg(args[4] ?? "never", "env")
      if (aM && inM && eM && rM) return { mbt: `${streamPfx}Sink[${aM}, ${inM}, ${eM}, ${rM}]` }
    }
    const mSched = /^(?:Schedule\.)?Schedule<([\s\S]+)>$/.exec(s)
    if (mSched && (pkgName === "Schedule" || canDependOn(pkgName, "Schedule"))) {
      const args = splitTop(mSched[1], ",")
      const oM = mapGenericArg(args[0] ?? "unknown", "val")
      const iM = mapGenericArg(args[1] ?? "unknown", "val")
      const eM = mapGenericArg(args[2] ?? "never", "err")
      const rM = mapGenericArg(args[3] ?? "never", "env")
      if (oM && iM && eM && rM) return { mbt: `${schedPfx}Schedule[${oM}, ${iM}, ${eM}, ${rM}]` }
    }
    const mState = /^(?:[\w.]+\.)?(Ref|Queue|PubSub|SubscriptionRef|SynchronizedRef|TxRef|Deferred|Pool|FiberSet|Cache|FiberMap)<([\s\S]+)>$/.exec(s)
    if (mState && (pkgName === "State" || canDependOn(pkgName, "State"))) {
      const cname = mState[1]
      const arity = STATE_GENERIC_CONTAINERS[cname]
      const args = splitTop(mState[2], ",")
      const mappedArgs = []
      let ok = true
      for (let i = 0; i < arity; i++) {
        const kind = i === arity - 1 && arity >= 2 ? "err" : "val"
        const gm = mapGenericArg(args[i] ?? (kind === "err" ? "never" : "unknown"), kind)
        if (!gm) { ok = false; break }
        mappedArgs.push(gm)
      }
      if (ok) return { mbt: `${statePfx}${cname}[${mappedArgs.join(", ")}]` }
    }

    const named = cleanTypeName(s)
    // Q4: Map registered domain suberrors (e.g. NetAddressError inside Result<InetAddress, NetAddressError>)
    if (named && Object.hasOwn(ERROR_DECODER_REGISTRY, named)) {
      const errEntry = ERROR_DECODER_REGISTRY[named]
      if (errEntry.pkg === pkgName || canDependOn(pkgName, errEntry.pkg)) {
        const pfx = errEntry.pkg === pkgName ? "" : `@${errEntry.pkg}.`
        return {
          mbt: `${pfx}${errEntry.mbtType}`,
          isDomainError: true,
          errorEntry: errEntry,
          errorPfx: pfx,
          needsConversion: pos === "out",
        }
      }
    }
    if (named && Object.hasOwn(KNOWN_MBT_SERVICES, named)) {
      const ref = refService(named)
      if (ref) return { mbt: ref.type, serviceInfo: ref }
    }
    if (named && !["Record", "Omit", "Pick", "Partial", "Readonly", "Exclude", "Extract", "Promise"].includes(named)) {
      const oq = ensureOpaque(named, "", ctx)
      return { mbt: oq.mbt, isOpaqueFallback: oq.isOpaqueFallback }
    }
    const oq = ensureOpaque(fallbackHint || "Options", "", ctx)
    return { mbt: oq.mbt, isOpaqueFallback: oq.isOpaqueFallback, isSyntheticFallback: oq.isOpaqueFallback }
  }

  // B3 + B9: Never strip `?` from `Double?` or `Int64?`; always mark nullish options `needsConversion: true`
  const mapType = (rawType, pos, fallbackHandleHint, ctx = undefined, meta = undefined) => {
    const { optional, hasUndefined, hasNull, inner } = parseNullishUnion(rawType, meta?.nullable)
    const base = mapCoreType(inner, pos, fallbackHandleHint, ctx, meta)
    if (!base) return undefined
    if (optional) {
      return {
        ...base,
        mbt: `${base.mbt}?`,
        optional: true,
        hasUndefined,
        hasNull,
        baseMapped: base,
        needsConversion: true,
      }
    }
    return base
  }

  const toJsExpr = (mbtExpr, mapped, depth = 0) => {
    if (!mapped) return `@ffi.js(${mbtExpr})`
    // B2 + B3: Nullish options (`T | undefined`, `T | null`, `Bool?`, `Double?`, `#external?`)
    if (mapped.optional && !mapped.isEffectOption) {
      const absent = mapped.hasNull && !mapped.hasUndefined ? "null" : "undefined"
      return marshalOptIn(mbtExpr, (v) => toJsExpr(v, mapped.baseMapped, depth + 1), {
        absent,
        varName: `_ov${depth}`,
      })
    }
    // 9A: Int64 input normalization (`BigInt.asIntN(64, x)`) & UInt/UInt32 (`x >>> 0`)
    if (mapped.mbt === "Int64") return marshalInt64In(mbtExpr)
    if (mapped.mbt === "UInt" || mapped.mbt === "UInt32") return marshalUIntIn(mbtExpr)
    // B5: JS Date conversion
    if (mapped.isJsDate) return marshalDateFromUtc(mbtExpr)
    if (mapped.isJsDateMillis) return `${ensureDateFromMsFfi()}(${mbtExpr})`
    // B10: URL-only input conversion
    if (mapped.isJsUrl) return marshalUrlFromString(mbtExpr)
    // Q3: Curated / generated enum -> JS string/number
    if (mapped.isCuratedEnum) return mapped.enumEntry.toJs(mbtExpr, mapped.enumPfx)
    if (mapped.isGeneratedEnum) return `@ffi.js(${mbtExpr}.to_string())`
    if (mapped.isRecord) {
      return marshalMapIn(mbtExpr, (v) => toJsExpr(v, mapped.valMapped, depth + 1), {
        varName: `_mv${depth}`,
      })
    }
    if (mapped.isEffectOption) {
      return marshalEffectOptionIn(mbtExpr, (v) => toJsExpr(v, mapped.innerMapped, depth + 1), {
        varName: `_ov${depth}`,
      })
    }
    if (mapped.isEffectResult) {
      return marshalEffectResultIn(
        mbtExpr,
        (v) => toJsExpr(v, mapped.okMapped, depth + 1),
        (e) => toJsExpr(e, mapped.errMapped, depth + 1),
        { okVar: `_rv${depth}`, errVar: `_re${depth}` },
      )
    }
    if (mapped.isTuple2) {
      return marshalTuple2In(
        mbtExpr,
        (a) => toJsExpr(a, mapped.elem0, depth + 1),
        (b) => toJsExpr(b, mapped.elem1, depth + 1),
        { varName: `_tp${depth}` },
      )
    }
    // §1.3 Efficiency + Q1: Single-allocation FixedArray materialization (works for Array[T] & ArrayView[T])
    if (mapped.isArray) {
      if (mapped.innerMapped?.needsConversion) {
        return marshalArrayViewIn(mbtExpr, {
          elemToJs: (el) => toJsExpr(el, mapped.innerMapped, depth + 1),
          wrapJs: true,
          indexVar: `_ai${depth}`,
        })
      }
      return marshalArrayViewIn(mbtExpr, {
        asJsElem: false,
        wrapJs: true,
      })
    }
    if (mapped.isEffectContainer && mapped.aMapped && mapped.needsConversion && mapped.aMapped.mbt !== "Int32") {
      return `@ffi.ffi_map(@ffi.js(${mbtExpr}), fn(_ec${depth}) { let _ev${depth} : ${mapped.aMapped.mbt} = _ec${depth}.cast(); ${toJsExpr(`_ev${depth}`, mapped.aMapped, depth + 1)} })`
    }
    if (mapped.isStreamContainer && mapped.aMapped && mapped.needsConversion && mapped.aMapped.mbt !== "Int32") {
      return `@ffi.ffi_stream_map(@ffi.js(${mbtExpr}), fn(_sc${depth}) { let _sv${depth} : ${mapped.aMapped.mbt} = _sc${depth}.cast(); ${toJsExpr(`_sv${depth}`, mapped.aMapped, depth + 1)} })`
    }
    return `@ffi.js(${mbtExpr})`
  }

  const fromJsExpr = (jsExpr, mapped, depth = 0) => {
    if (!mapped || mapped.mbt === "Unit") return `ignore(${jsExpr})`
    // B2 + B3: ALL `T?` outputs (Bool?, Double?, Int64?, #external?, String?, Array?, T | null) go through ffi_is_nullish!
    if (mapped.optional && !mapped.isEffectOption) {
      if (mapped.baseMapped?.mbt === "Bool") {
        return unmarshalOptBoolOut(jsExpr, { varName: `_jb${depth}` })
      }
      return unmarshalOptOut(jsExpr, (v) => fromJsExpr(v, mapped.baseMapped, depth + 1), {
        checkNull: true,
        varName: `_jo${depth}`,
      })
    }
    // B2: Normalize JS boolean via ffi_to_bool
    if (mapped.mbt === "Bool") return unmarshalBoolOut(jsExpr)
    // 9A / Q2: Truncate Int32/UInt32 returns via `| 0`
    if (mapped.mbt === "Int32") return unmarshalInt32Out(jsExpr)
    if (mapped.mbt === "UInt" || mapped.mbt === "UInt32") return unmarshalUInt32Out(jsExpr)
    // B5: JS Date -> @Data.Utc
    if (mapped.isJsDate) return unmarshalUtcFromDate(jsExpr)
    if (mapped.isJsDateMillis) return `${ensureDateToMsFfi()}(${jsExpr})`
    // B10: JS URL -> String
    if (mapped.isJsUrl) return unmarshalUrlToString(jsExpr)
    // Q3: Curated / generated enum from JS
    if (mapped.isCuratedEnum) return mapped.enumEntry.fromJs(jsExpr, mapped.enumPfx)
    if (mapped.isGeneratedEnum) {
      return `${mapped.enumName}::from_string((${jsExpr}).cast()).unwrap_or(${mapped.enumName}::${mapped.defaultCtor})`
    }
    // Q4 + Round 2 (#1/#5): Decode domain suberror in Result / sync return positions via idempotent full-fidelity `from_raw`
    if (mapped.isDomainError) {
      return `${effPfx}decode_raw_error((${jsExpr}).cast(), ${mapped.errorPfx}${mapped.errorEntry.fromRawFn})`
    }
    if (mapped.isRecord) {
      return unmarshalMapOut(jsExpr, (v) => fromJsExpr(v, mapped.valMapped, depth + 1), {
        varName: `_mv${depth}`,
      })
    }
    if (mapped.isEffectOption) {
      return unmarshalEffectOptionOut(jsExpr, (v) => fromJsExpr(v, mapped.innerMapped, depth + 1), {
        varName: `_jo${depth}`,
      })
    }
    if (mapped.isEffectResult) {
      return unmarshalEffectResultOut(
        jsExpr,
        (v) => fromJsExpr(v, mapped.okMapped, depth + 1),
        (e) => fromJsExpr(e, mapped.errMapped, depth + 1),
        { varName: `_jr${depth}` },
      )
    }
    if (mapped.isTuple2) {
      return unmarshalTuple2Out(
        jsExpr,
        (a) => fromJsExpr(a, mapped.elem0, depth + 1),
        (b) => fromJsExpr(b, mapped.elem1, depth + 1),
        { varName: `_jt${depth}` },
      )
    }
    // B1: ALWAYS convert JS Array -> MoonBit Array[T] (NEVER raw `.cast()`!)
    if (mapped.isArray) {
      const arrJs = mapped.coerceScalarToArray ? `${ensureArrayFfi()}(${jsExpr})` : jsExpr
      if (mapped.innerMapped?.needsConversion) {
        return unmarshalArrayOut(arrJs, {
          elemFromJs: (el) => fromJsExpr(el, mapped.innerMapped, depth + 1),
          arrVar: `_ja${depth}`,
          indexVar: `_ji${depth}`,
        })
      }
      return unmarshalArrayOut(arrJs, {
        elemType: mapped.innerMapped.mbt,
        arrVar: `_ja${depth}`,
      })
    }
    if (mapped.isEffectContainer && mapped.aMapped && mapped.needsConversion) {
      return `@ffi.ffi_map(${jsExpr}, fn(_ec${depth}) { let _ev${depth} : ${mapped.aMapped.mbt} = ${fromJsExpr(`_ec${depth}`, mapped.aMapped, depth + 1)}; @ffi.js(_ev${depth}) }).cast()`
    }
    if (mapped.isStreamContainer && mapped.aMapped && mapped.needsConversion) {
      return `@ffi.ffi_stream_map(${jsExpr}, fn(_sc${depth}) { let _sv${depth} : ${mapped.aMapped.mbt} = ${fromJsExpr(`_sc${depth}`, mapped.aMapped, depth + 1)}; @ffi.js(_sv${depth}) }).cast()`
    }
    return `(${jsExpr}).cast()`
  }

  // ABI-safe direct extern "js" types via single source of truth (`scripts/abi.mjs`)
  const currentExternalHandles = () => {
    const s = new Set()
    for (const k of opaqueTypes.keys()) s.add(k)
    for (const [k, info] of localServices.entries()) {
      if (!info.isValueService && !valueServiceTypes.has(k)) s.add(k)
    }
    for (const k of handOverlay.externalTypes ?? []) {
      if (!handOverlay.genericTypes?.has(k)) s.add(k)
    }
    return s
  }

  const isDirectFfiParamType = (mbtType) => {
    if (!mbtType) return false
    const ext = currentExternalHandles()
    return abiIsDirectFfiType(mbtType, "in", ext) && isAllowedExternParam(mbtType, { externalTypes: ext })
  }

  const isDirectFfiReturnType = (mbtType) => {
    if (!mbtType) return false
    const ext = currentExternalHandles()
    return abiIsDirectFfiType(mbtType, "out", ext) && isAllowedExternReturn(mbtType, { externalTypes: ext })
  }

  const isPrimitiveOrLiteralConstraint = (c) => {
    if (["string", "boolean", "number", "bigint", "Uint8Array", "URL", "readonly string[]", "string[]"].includes(c)) {
      return true
    }
    const parts = splitTop(c, "|").map((p) => unwrapOuterType(p))
    if (parts.length > 1) {
      if (parts.every((p) => isStringLiteral(p) || p === "string" || p === "string & {}")) return true
      if (parts.every((p) => /^-?\d+$/.test(p))) return true
    }
    return false
  }

  const makeTypeVarCtx = (tsTypeParams, { allowOuterE = false, allowOuterR = false, allowDurationInput = false, modSpec = "", returnTypeStr = "" } = {}) => {
    const activeTypeVars = new Map()
    const specializedTypeVars = new Map()
    const taken = new Set([
      ...RESERVED_TYPE_NAMES,
      ...emittedTypes,
      ...opaqueTypes.keys(),
      ...localServices.keys(),
      ...exportPascalNames,
      "E",
      "R",
      "RIn",
      "D",
      "D2",
      "D3",
      "Self",
    ])
    const allTpNames = new Set(
      (tsTypeParams ?? []).map((rawTp) => rawTp.split(/\s+extends\s+/)[0].trim()),
    )
    const candidates = []
    for (const rawTp of tsTypeParams ?? []) {
      const extIdx = rawTp.indexOf(" extends ")
      const tpName = (extIdx >= 0 ? rawTp.slice(0, extIdx) : rawTp).trim()
      const constraint = extIdx >= 0 ? unwrapOuterType(rawTp.slice(extIdx + 9).trim()) : ""
      if (!/^[A-Z][A-Za-z0-9]{0,5}$/.test(tpName)) continue
      if (tpName === "E" && allowOuterE) continue
      if (tpName === "R" && allowOuterR) continue

      // B10: Specialize `<T extends Concrete>` to `Concrete` when mappable & non-generic
      if (constraint) {
        if (isPrimitiveOrLiteralConstraint(constraint)) {
          specializedTypeVars.set(tpName, constraint)
          continue
        }
        if (
          /^[A-Z][A-Za-z0-9_]*(?:\.[A-Z][A-Za-z0-9_]*)?$/.test(constraint) &&
          !allTpNames.has(constraint)
        ) {
          const clean = cleanTypeName(constraint)
          const knownConcrete =
            clean &&
            !NON_SPECIALIZABLE_CONSTRAINTS.has(clean) &&
            !RESERVED_TYPE_NAMES.has(clean) &&
            !handOverlay.genericTypes?.has(clean) &&
            (emittedTypes.has(clean) ||
              localServices.has(clean) ||
              (Object.hasOwn(KNOWN_MBT_SERVICES, clean) && Boolean(refService(clean))) ||
              Object.hasOwn(CURATED_ENUM_ALIASES, clean) ||
              (Object.hasOwn(ERROR_DECODER_REGISTRY, clean) &&
                (ERROR_DECODER_REGISTRY[clean].pkg === pkgName || canDependOn(pkgName, ERROR_DECODER_REGISTRY[clean].pkg))))
          const usedInRet = new RegExp(`\\b${tpName}\\b`).test(returnTypeStr ?? "")
          if (knownConcrete && !usedInRet) {
            specializedTypeVars.set(tpName, constraint)
            continue
          }
        }
      }
      candidates.push(tpName)
    }
    const deferred = []
    for (const tpName of candidates) {
      const pref = tpName === "Key" ? "K" : tpName === "Value" ? "V" : pascal(tpName)
      const isShortPreferred =
        tpName === "Key" || tpName === "Value" || /^[A-Z]\d?$/.test(tpName) || /^X[A-Z]$/.test(tpName)
      if (isShortPreferred && !taken.has(pref)) {
        taken.add(pref)
        activeTypeVars.set(tpName, pref)
      } else {
        deferred.push(tpName)
      }
    }
    const pool = ["T", "U", "W", "A", "B", "C", "K", "V", "X", "Y", "Z", "T1", "T2", "T3", "T4", "T5"]
    for (const tpName of deferred) {
      const cand = pool.find((c) => !taken.has(c))
      if (!cand) continue
      taken.add(cand)
      activeTypeVars.set(tpName, cand)
    }
    return {
      activeTypeVars,
      specializedTypeVars,
      taken,
      boundInputTypeVars: new Set(),
      allowOuterE,
      allowOuterR,
      allowDurationInput,
      modSpec,
      flags: { hasUnusableFallbackER: false },
    }
  }

  // Q1: Convert outermost parameter Array[T] -> ArrayView[T] ONLY (never nested, never callbacks/returns/externs)
  const outermostParamMbtType = (mapped) =>
    mapped?.isArray ? `ArrayView[${mapped.innerMapped.mbt}]` : mapped.mbt

  const buildParams = (params, modShort, expName, ctx, { reservedSelf = false } = {}) => {
    const mbtParams = []
    const ffiParams = []
    const jsArgNames = []
    const callExprs = []
    const directCallExprs = []
    const directFfiParams = []
    const durTparams = []
    const extraDocNotes = []
    const seenPn = new Set(reservedSelf ? ["self"] : [])
    const paramMeta = []
    let durIdx = 0

    for (let idx = 0; idx < (params ?? []).length; idx++) {
      const p = params[idx]
      if (p.isRest) return undefined
      const isSelfDuration =
        idx === 0 &&
        p.name === "self" &&
        !p.optional &&
        (p.typeStr?.trim() === "Duration" || p.typeStr?.trim() === "Duration.Duration" || (p.isDuration && !p.isDurationInput))
      const forceInt32 = INT32_PARAM_TABLE.has(`${modShort}.${expName}.${p.name}`)
      const paramCtx = {
        ...ctx,
        allowDurationInput: isSelfDuration ? false : ctx.allowDurationInput,
        forceInt32,
      }

      // Expand optional options objects into MoonBit labelled optional arguments when concrete fields exist
      if (
        p.optional &&
        Array.isArray(p.optionFields) &&
        p.optionFields.length > 0 &&
        p.optionFields.length <= 12 &&
        p.optionFields.every((f) => f.optional)
      ) {
        const dryCtx = {
          ...paramCtx,
          dryOpaque: true,
          sawDryOpaque: false,
          inOptionField: true,
          forceInt32: false,
          boundInputTypeVars: new Set(paramCtx?.boundInputTypeVars ?? []),
          flags: { hasUnusableFallbackER: false },
        }
        const mappedFields = []
        const seenOptField = new Set(seenPn)
        let collision = false
        const hasOpaqueFallback = (m) => {
          if (!m) return false
          return Boolean(
            m.isOpaqueFallback ||
              hasOpaqueFallback(m.innerMapped) ||
              hasOpaqueFallback(m.valMapped) ||
              hasOpaqueFallback(m.okMapped) ||
              hasOpaqueFallback(m.errMapped) ||
              hasOpaqueFallback(m.baseMapped),
          )
        }
        for (const f of p.optionFields) {
          if (f.typeStr.includes("=>")) continue
          dryCtx.sawDryOpaque = false
          dryCtx.forceInt32 = INT32_PARAM_TABLE.has(`${modShort}.${expName}.${f.name}`)
          const parsedF = parseNullishUnion(f.typeStr, f.nullable)
          const fm = mapCoreType(parsedF.inner, "in", `${modShort}${pascal(f.name)}`, dryCtx, {
            isDurationInput: f.isDurationInput,
            isDuration: f.isDuration,
            typeAliasName: f.typeAliasName,
            typeAliasModule: f.typeAliasModule,
            stringLiteralMembers: f.stringLiteralMembers,
          })
          if (!fm || dryCtx.sawDryOpaque || hasOpaqueFallback(fm) || fm.isFn) continue
          const fnField = ident(f.name)
          if (seenOptField.has(fnField)) {
            collision = true
            break
          }
          seenOptField.add(fnField)
          const safeJsKey = /^[A-Za-z_$][\w$]*$/.test(f.name) ? (RESERVED_IDENT.has(f.name) ? `opt_${f.name}` : f.name) : fnField
          mappedFields.push({ rawKey: f.name, jsKey: safeJsKey, fnName: fnField, fm, parsedF, fMeta: f })
        }
        if (!collision && mappedFields.length > 0) {
          // Commit any non-dry generated enums / side effects now that expansion succeeded
          const commitCtx = { ...dryCtx, dryOpaque: false }
          for (const mf of mappedFields) {
            commitCtx.forceInt32 = INT32_PARAM_TABLE.has(`${modShort}.${expName}.${mf.rawKey}`)
            mf.fm = mapCoreType(mf.parsedF.inner, "in", `${modShort}${pascal(mf.rawKey)}`, commitCtx, {
              isDurationInput: mf.fMeta.isDurationInput,
              isDuration: mf.fMeta.isDuration,
              typeAliasName: mf.fMeta.typeAliasName,
              typeAliasModule: mf.fMeta.typeAliasModule,
              stringLiteralMembers: mf.fMeta.stringLiteralMembers,
            })
            seenPn.add(mf.fnName)
            const fieldMbt = mf.fm.isDurationInput ? `${effPfx}Duration` : outermostParamMbtType(mf.fm)
            mbtParams.push(`${mf.fnName}? : ${fieldMbt}`)
            if (mf.fm.allowedLiterals?.length) {
              extraDocNotes.push(`- **Allowed \`${mf.fnName}\`**: ${mf.fm.allowedLiterals.map((l) => `\`${l}\``).join(" | ")}`)
            }
          }
          const optFfiName = allocOrReuseOptsFfi(mappedFields, `ffi_opts_${snake(modShort)}_${ident(p.name)}`)
          const packExpr = `${optFfiName}(${mappedFields
            .map((mf) =>
              mf.fm.isDurationInput
                ? `match ${mf.fnName} { Some(_ov) => @ffi.js(_ov); None => @ffi.ffi_undefined() }`
                : `match ${mf.fnName} { Some(_ov) => ${toJsExpr("_ov", mf.fm)}; None => @ffi.ffi_undefined() }`,
            )
            .join(", ")})`
          let pnOpt = ident(p.name)
          while (seenPn.has(pnOpt)) pnOpt += "_"
          seenPn.add(pnOpt)
          const safeRaw = /^[A-Za-z_$][\w$]*$/.test(p.name) ? p.name : pnOpt
          const rawJsName = RESERVED_IDENT.has(safeRaw) ? `arg_${safeRaw}` : safeRaw
          ffiParams.push(`${pnOpt} : @ffi.Js`)
          directFfiParams.push(`${pnOpt} : @ffi.Js`)
          jsArgNames.push(rawJsName)
          callExprs.push(packExpr)
          directCallExprs.push(packExpr)
          paramMeta.push({ name: p.name, optional: p.optional, isOptionsExpanded: true })
          continue
        }
      }

      const pMetaObj = {
        isDurationInput: p.isDurationInput,
        isDuration: p.isDuration,
        nullable: p.nullable,
        typeAliasName: p.typeAliasName,
        typeAliasModule: p.typeAliasModule,
        stringLiteralMembers: p.stringLiteralMembers,
      }
      const mapped = mapType(p.typeStr, "in", `${modShort}${pascal(p.name)}`, paramCtx, pMetaObj)
      if (!mapped) return undefined

      // Q5.3: Use `self` for MoonBit first receiver parameter when TS param is `self` (keep `self_` in extern "js")
      const isSelfParam = !reservedSelf && idx === 0 && p.name === "self" && !p.optional
      let pn = isSelfParam ? "self" : ident(p.name)
      while (seenPn.has(pn)) pn += "_"
      seenPn.add(pn)
      const ffiPn = pn === "self" ? "self_" : pn
      const safeRaw = /^[A-Za-z_$][\w$]*$/.test(p.name) ? p.name : ffiPn
      const rawJsName = RESERVED_IDENT.has(safeRaw) ? `arg_${safeRaw}` : safeRaw

      const litSource = mapped.baseMapped ?? mapped
      if (litSource.allowedLiterals?.length) {
        extraDocNotes.push(`- **Allowed \`${pn}\`**: ${litSource.allowedLiterals.map((l) => `\`${l}\``).join(" | ")}`)
      }

      if (mapped.isDurationInput && !isSelfDuration) {
        if (p.optional) {
          mbtParams.push(`${pn}? : ${effPfx}Duration`)
          ffiParams.push(`${ffiPn} : @ffi.Js`)
          directFfiParams.push(`${ffiPn} : @ffi.Js`)
          jsArgNames.push(rawJsName)
          const ex = `match ${pn} { Some(v) => @ffi.js(v); None => @ffi.ffi_undefined() }`
          callExprs.push(ex)
          directCallExprs.push(ex)
        } else {
          const dt = durIdx === 0 ? "D" : `D${durIdx + 1}`
          durIdx++
          durTparams.push(`${dt} : ${effPfx}ToDuration`)
          mbtParams.push(`${pn} : ${dt}`)
          ffiParams.push(`${ffiPn} : @ffi.Js`)
          directFfiParams.push(`${ffiPn} : @ffi.Js`)
          jsArgNames.push(rawJsName)
          const ex = `@ffi.js(${pn}.to_duration())`
          callExprs.push(ex)
          directCallExprs.push(ex)
        }
      } else if (mapped.isFn) {
        mbtParams.push(`${pn} : ${mapped.mbt}`)
        jsArgNames.push(rawJsName)
        if (mapped.arity === 0) {
          ffiParams.push(`${ffiPn} : () -> @ffi.Js`)
          directFfiParams.push(`${ffiPn} : () -> @ffi.Js`)
          const ex = `fn() { ${toJsExpr(`${pn}()`, mapped.retMapped)} }`
          callExprs.push(ex)
          directCallExprs.push(ex)
        } else if (mapped.arity === 1 && mapped.isPredicate) {
          ffiParams.push(`${ffiPn} : (@ffi.Js) -> Bool`)
          directFfiParams.push(`${ffiPn} : (@ffi.Js) -> Bool`)
          const ex = `fn(_fx) { ${pn}(${fromJsExpr("_fx", mapped.argMapped)}) }`
          callExprs.push(ex)
          directCallExprs.push(ex)
        } else if (mapped.arity === 1) {
          ffiParams.push(`${ffiPn} : (@ffi.Js) -> @ffi.Js`)
          directFfiParams.push(`${ffiPn} : (@ffi.Js) -> @ffi.Js`)
          const retBody = mapped.retMapped.mbt === "Unit"
            ? `{ ${pn}(${fromJsExpr("_fx", mapped.argMapped)}); @ffi.ffi_undefined() }`
            : toJsExpr(`${pn}(${fromJsExpr("_fx", mapped.argMapped)})`, mapped.retMapped)
          const ex = `fn(_fx) { ${retBody} }`
          callExprs.push(ex)
          directCallExprs.push(ex)
        } else if (mapped.arity === 2 && mapped.isPredicate) {
          ffiParams.push(`${ffiPn} : (@ffi.Js, @ffi.Js) -> Bool`)
          directFfiParams.push(`${ffiPn} : (@ffi.Js, @ffi.Js) -> Bool`)
          const ex = `fn(_fx0, _fx1) { ${pn}(${fromJsExpr("_fx0", mapped.arg0Mapped)}, ${fromJsExpr("_fx1", mapped.arg1Mapped)}) }`
          callExprs.push(ex)
          directCallExprs.push(ex)
        } else {
          ffiParams.push(`${ffiPn} : (@ffi.Js, @ffi.Js) -> @ffi.Js`)
          directFfiParams.push(`${ffiPn} : (@ffi.Js, @ffi.Js) -> @ffi.Js`)
          const retBody = mapped.retMapped.mbt === "Unit"
            ? `{ ${pn}(${fromJsExpr("_fx0", mapped.arg0Mapped)}, ${fromJsExpr("_fx1", mapped.arg1Mapped)}); @ffi.ffi_undefined() }`
            : toJsExpr(`${pn}(${fromJsExpr("_fx0", mapped.arg0Mapped)}, ${fromJsExpr("_fx1", mapped.arg1Mapped)})`, mapped.retMapped)
          const ex = `fn(_fx0, _fx1) { ${retBody} }`
          callExprs.push(ex)
          directCallExprs.push(ex)
        }
      } else if (p.optional) {
        const optBase = mapped.baseMapped ?? mapped
        const paramType = outermostParamMbtType(optBase)
        mbtParams.push(`${pn}? : ${paramType}`)
        ffiParams.push(`${ffiPn} : @ffi.Js`)
        directFfiParams.push(`${ffiPn} : @ffi.Js`)
        jsArgNames.push(rawJsName)
        const ex = `match ${pn} { Some(_pv) => ${toJsExpr("_pv", optBase)}; None => @ffi.ffi_undefined() }`
        callExprs.push(ex)
        directCallExprs.push(ex)
      } else if (mapped.isArray) {
        // Q1 + §1.3: Outermost parameter takes ArrayView[T], materialized in single allocation
        mbtParams.push(`${pn} : ArrayView[${mapped.innerMapped.mbt}]`)
        ffiParams.push(`${ffiPn} : @ffi.Js`)
        directFfiParams.push(`${ffiPn} : @ffi.Js`)
        jsArgNames.push(rawJsName)
        const ex = mapped.innerMapped?.needsConversion
          ? `@ffi.js(FixedArray::makei(${pn}.length(), fn(_ai0) { ${toJsExpr(`${pn}[_ai0]`, mapped.innerMapped, 1)} }))`
          : `@ffi.js(FixedArray::from_array(${pn}))`
        callExprs.push(ex)
        directCallExprs.push(ex)
      } else {
        mbtParams.push(`${pn} : ${mapped.mbt}`)
        ffiParams.push(`${ffiPn} : @ffi.Js`)
        const directSafe = !mapped.isTypeVar && !mapped.needsConversion && isDirectFfiParamType(mapped.mbt)
        directFfiParams.push(`${ffiPn} : ${directSafe ? mapped.mbt : "@ffi.Js"}`)
        jsArgNames.push(rawJsName)
        callExprs.push(toJsExpr(pn, mapped))
        directCallExprs.push(directSafe ? pn : toJsExpr(pn, mapped))
      }
      paramMeta.push({
        name: p.name,
        optional: p.optional,
        pn,
        mapped,
        typeAliasModule: p.typeAliasModule,
        declaringModule: p.typeDeclModule ?? p.declaringModule,
      })
    }
    return { mbtParams, ffiParams, directFfiParams, jsArgNames, callExprs, directCallExprs, durTparams, paramMeta, extraDocNotes, seenPn }
  }

  const collectReqs = (rawUnion, reqParamName) => {
    const reqs = []
    for (const raw of splitTop(rawUnion ?? "never", "|")) {
      const clean = raw.replace(/.*\./, "").replace(/<[\s\S]*>$/, "").trim()
      if (!clean || clean === "never" || clean === "R" || clean === "Reactivity" || clean.startsWith("Exclude<")) continue
      const ref = refService(clean)
      if (ref && !reqs.some((x) => x.trait === ref.trait)) reqs.push(ref)
    }
    if (/AiOpen|AiAnthropic|AiBedrock|SqlClickhouse/.test(pkgName) && rawUnion?.includes("HttpClient")) {
      const hc = refService("HttpClient")
      if (hc && !reqs.some((r) => r.trait === hc.trait)) reqs.push(hc)
    }
    const reqConstraint = reqs.length ? `${reqParamName} : ${reqs.map((r) => r.trait).join(" + ")}` : reqParamName
    const capLines = reqs
      .map((r) => {
        const cn = snake(r.type.replace(/.*\./, ""))
        return `  let _cap_${cn} : (${reqParamName}) -> ${effPfx}Provided[${r.type}] = ${r.trait}::${r.cap}\n  ignore(_cap_${cn})\n`
      })
      .join("")
    return { reqs, reqConstraint, capLines }
  }

  const resolveLayerMeta = (modSpec, exp, ctx = undefined) => {
    const provServices = []
    for (const raw of splitTop(exp.rOut ?? "never", "|")) {
      const clean = raw.replace(/.*\./, "").replace(/<[\s\S]*>$/, "").trim()
      if (!clean || clean === "never") continue
      const mapped = DRIVER_PROVIDED_SERVICES[clean] ?? clean
      const ref = refService(mapped)
      if (ref && !provServices.some((x) => x.type === ref.type)) provServices.push(ref)
    }

    let mbtROut = `${effPfx}NoEnv`
    if (provServices.length === 1) {
      mbtROut = `${effPfx}Provided[${provServices[0].type}]`
    } else if (provServices.length > 1) {
      const modBase = pascal(modSpec.split("/").pop())
      const bundleName = ensureOpaque(modBase === pkgName ? `${modBase}Env` : modBase, `Combined services provided by \`${modSpec}\`.`).mbt
      mbtROut = bundleName
    }

    const { reqs, reqConstraint, capLines } = collectReqs(exp.rIn, "RIn")
    const errInfo = classifyTsError(exp.e, ctx)
    return {
      mbtROut,
      reqs,
      reqConstraint,
      capLines,
      errInfo,
      mbtErr: errInfo.mbtErr,
      hasFixedErr: errInfo.mode !== "poly",
    }
  }

  const pkgPrefix = snake(pkgName)
  const allocFnName = (modSpec, rawName) => {
    const modBase = snake(modSpec.split("/").pop() === "index" ? pkgName : modSpec.split("/").pop())
    let shortMod = modBase
    if (shortMod.startsWith(pkgPrefix + "_")) shortMod = shortMod.slice(pkgPrefix.length + 1)
    if (pkgName.startsWith("Platform") && shortMod.startsWith("node_")) shortMod = shortMod.slice(5)
    if (pkgName.startsWith("Platform") && shortMod.startsWith("bun_")) shortMod = shortMod.slice(4)
    if (pkgName.startsWith("Platform") && shortMod.startsWith("browser_")) shortMod = shortMod.slice(8)

    const expSnake = ident(rawName)
    let cand
    if (moduleSpecs.length === 1 || modBase === pkgPrefix) {
      cand = expSnake
    } else if (expSnake.startsWith(shortMod + "_") || expSnake === shortMod) {
      cand = expSnake
    } else {
      cand = `${shortMod}_${expSnake}`
    }
    if (RESERVED_IDENT.has(cand)) cand += "_"
    let finalName = cand
    let n = 2
    while (usedFnNames.has(finalName)) {
      finalName = `${cand}_${n++}`
    }
    usedFnNames.add(finalName)
    return finalName
  }

  const formatDocLines = ({ docBody, doc, upstream, tsSig, apiUrl, sourceUrl, extraLines = [] }) => {
    const lines = []
    const body = docBody?.length ? docBody : doc ? [doc] : []
    for (const l of body) {
      lines.push(l ? `/// ${l}` : "///")
    }
    if (body.length > 0) lines.push("///")
    lines.push(`/// - **Upstream**: \`${upstream}\``)
    if (tsSig) lines.push(`/// - **TS Signature**: \`${tsSig}\``)
    for (const extra of extraLines) lines.push(`/// ${extra}`)
    if (apiUrl) lines.push(`/// - **API Docs**: ${apiUrl}`)
    if (sourceUrl) lines.push(`/// - **Source**: ${sourceUrl}`)
    return lines.join("\n")
  }

  const assembleTparams = (
    inputVars,
    durTparams,
    { includeE = false, errVar = "E", reqVar = null, reqConstraint = "R", usedText = null, errorConstrainedVars = null } = {},
  ) => {
    const out = []
    const seen = new Set()
    const isUsedVar = (tp) => {
      if (usedText === null) return true
      const base = tp.split(":")[0].trim()
      return new RegExp(`\\b${base}\\b`).test(usedText)
    }
    const pushRaw = (tp) => {
      const base = tp.split(":")[0].trim()
      if (seen.has(base)) {
        if (tp.includes(":")) {
          const idx = out.findIndex((x) => x.split(":")[0].trim() === base)
          if (idx >= 0 && !out[idx].includes(":")) out[idx] = tp
        }
        return
      }
      seen.add(base)
      out.push(tp)
    }
    for (const v of inputVars ?? []) {
      if (isUsedVar(v)) {
        const base = v.split(":")[0].trim()
        const constrained = !v.includes(":") && errorConstrainedVars?.has(base) ? `${base} : Error` : v
        pushRaw(constrained)
      }
    }
    if (includeE || (usedText !== null && /\bE\b/.test(usedText))) {
      const base = errVar.split(":")[0].trim()
      const constrained = !errVar.includes(":") && errorConstrainedVars?.has(base) ? `${base} : Error` : errVar
      pushRaw(constrained)
    }
    if (reqVar) pushRaw(reqConstraint)
    for (const d of durTparams ?? []) pushRaw(d)
    return out
  }

  const unwrapPrimaryReturnBase = (retMapped) => {
    if (!retMapped) return null
    let cur = retMapped
    if (cur.isEffectResult && cur.okMapped) cur = cur.okMapped
    else if (cur.isEffectOption && cur.innerMapped) cur = cur.innerMapped
    else if (cur.optional && cur.baseMapped) cur = cur.baseMapped
    if (!cur?.mbt) return null
    return cur.mbt.replace(/\[[\s\S]*\]$/, "")
  }

  const renameFirstParamFromSelf = (bp, newBaseName, exact = false) => {
    if (!bp || !bp.paramMeta?.[0] || bp.paramMeta[0].pn !== "self") return
    let npn = exact ? newBaseName : ident(newBaseName || "input")
    if (npn === "self") npn = "self_"
    while (bp.seenPn?.has(npn)) npn += "_"
    bp.seenPn?.add(npn)
    bp.mbtParams[0] = bp.mbtParams[0].replace(/^self\b/, npn)
    bp.callExprs[0] = bp.callExprs[0].replace(/\bself\b/g, npn)
    bp.directCallExprs[0] = bp.directCallExprs[0].replace(/\bself\b/g, npn)
    bp.paramMeta[0].pn = npn
  }

  // Q5.3: Opus's 4-rule `pickPubSymbol`
  const pickPubSymbol = (modSpec, exp, bp, retMapped = null) => {
    const firstP = bp?.paramMeta?.[0]
    const modShort = pascal(modSpec.split("/").pop())
    const modTypes = EFFECT_MODULE_MAP[modSpec]?.mbtTypes ?? []
    const primaryType = modTypes[0] ?? modShort
    const mIdent = ident(exp.name)

    const isEligibleFirstSelf =
      !isAtEffectPkg &&
      firstP &&
      firstP.name === "self" &&
      !firstP.optional &&
      !firstP.isOptionsExpanded &&
      firstP.mapped?.mbt

    if (isEligibleFirstSelf) {
      // Rule 3: NEVER attach when receiver is a type variable, ToDuration param, builtin, optional, or cross-pkg
      const isTypeVarRecv = Boolean(firstP.mapped.isTypeVar || firstP.mapped.isDurationInput)
      const recvBase = firstP.mapped.mbt.replace(/\[[\s\S]*\]$/, "")
      const isBuiltin =
        !recvBase ||
        recvBase.includes("@") ||
        recvBase.includes("?") ||
        ["String", "Bool", "Int32", "Double", "Int64", "Bytes", "Array", "ArrayView", "Map", "Result", "Unit"].includes(recvBase)
      const isLocalDeclared =
        !isTypeVarRecv &&
        !isBuiltin &&
        (emittedTypes.has(recvBase) || opaqueTypes.has(recvBase) || localServices.has(recvBase))

      // Rule 1: Attach as `T::name` ONLY if first param's type `T` is declared by the same TS module
      const sameTsModule =
        isLocalDeclared &&
        (firstP.declaringModule === modSpec ||
          firstP.typeAliasModule === modSpec ||
          recvBase === modShort ||
          modTypes.includes(recvBase) ||
          localServiceModule.get(recvBase) === modSpec)

      if (sameTsModule) {
        const mKey = `${recvBase}::${mIdent}`
        if (!usedFnNames.has(mKey)) {
          usedFnNames.add(mKey)
          const fName = allocFfiName(`ffi_${snake(recvBase)}_${mIdent}`)
          return { pubName: mKey, ffiName: fName, isMethod: true }
        }
      }

      // Rule 2: Primary-return factory (e.g. IpNetwork.fromInterface(self: IpInterface) -> IpNetwork)
      const retBase = unwrapPrimaryReturnBase(retMapped)
      const primaryDeclared =
        primaryType &&
        !handOverlay.genericTypes?.has(primaryType) &&
        (emittedTypes.has(primaryType) || opaqueTypes.has(primaryType) || localServices.has(primaryType))
      if (primaryDeclared && retBase === primaryType && recvBase !== primaryType) {
        const fKey = `${primaryType}::${mIdent}`
        if (!usedFnNames.has(fKey)) {
          usedFnNames.add(fKey)
          renameFirstParamFromSelf(bp, isBuiltin || isTypeVarRecv ? "input" : recvBase)
          const fName = allocFfiName(`ffi_${snake(primaryType)}_${mIdent}`)
          return { pubName: fKey, ffiName: fName, isMethod: true }
        }
      }
    }

    // Rule 4: Module-prefixed free function (free functions MUST NOT name param `self`, or moonfmt rewrites them into `T::fn` methods)
    renameFirstParamFromSelf(bp, "self_", true)
    const fnName = allocFnName(modSpec, exp.name)
    const ffiName = allocFfiName(`ffi_${fnName}`)
    return { pubName: fnName, ffiName, isMethod: false }
  }

  const extractReturnShapeAMeta = (rs) =>
    rs
      ? {
          nullable: rs.aNullable,
          typeAliasName: rs.aTypeAliasName,
          typeAliasModule: rs.aTypeAliasModule,
          stringLiteralMembers: rs.aStringLiteralMembers,
        }
      : undefined

  const inferValueServiceInner = (serviceType) => {
    const t = normalizeTsType(serviceType)
    if (!t) return null
    if (t === "string") return "String"
    if (t === "boolean") return "Bool"
    if (t === "number") return "Double"
    if (t === "Uint8Array") return "Bytes"
    const parts = splitTop(t, "|").map((p) => unwrapOuterType(p))
    if (parts.length > 1 && parts.every((p) => isStringLiteral(p) || p === "string" || p === "string & {}")) {
      return "String"
    }
    return null
  }

  const moduleFiles = []
  const usedModStems = new Set([
    "ffi",
    "types",
    "schemas",
    ...[...GEN_MBT_OWNED_FILES].map((f) => f.replace(/\.generated\.mbt$/, "")),
  ])
  let totalPubDecls = 0

  for (const modSpec of moduleSpecs) {
    const mod = ir.modules[modSpec]
    if (!mod) continue
    const modShort = pascal(modSpec.split("/").pop())
    const pubBlocks = []

    for (const exp of mod.exports) {
      if (exp.name === "TypeId" || exp.name.endsWith("TypeId")) continue
      // Round 2 (#8): Skip data-last `selfOrOptions` overloads
      if (exp.kind === "fn" && exp.params?.[0]?.name === "selfOrOptions") continue
      const upstreamRef = `${modSpec}.${exp.name}`
      if (handOverlay.upstreamRefs?.has(upstreamRef)) continue

      // B7: Handle `Context.Reference` via UpstreamReference + generated defaults / override-or-none
      if (exp.kind === "reference") {
        let refName = pascal(exp.name === "Reference" ? modShort : exp.name)
        if (RESERVED_TYPE_NAMES.has(refName) && !(refName === pascal(pkgName) && emittedTypes.has(refName))) {
          refName = refName === pascal(pkgName) ? `${pascal(pkgName)}Ref` : `${pascal(pkgName)}${refName}`
        }
        if (emittedTypes.has(refName) || Object.hasOwn(KNOWN_MBT_SERVICES, refName)) continue
        const key = exp.serviceKey || `${modSpec}/${exp.name}`
        emittedTypes.add(refName)
        valueServiceTypes.add(refName)

        let typeDecl = `#external\npub type ${refName}`
        let defaultExpr = null
        if (exp.defaultKind === "string" && typeof exp.defaultLiteral === "string") {
          typeDecl = `pub(all) struct ${refName}(String)`
          defaultExpr = `${refName}(${JSON.stringify(exp.defaultLiteral)})`
        } else if (exp.defaultKind === "boolean" && typeof exp.defaultLiteral === "boolean") {
          typeDecl = `pub(all) struct ${refName}(Bool)`
          defaultExpr = `${refName}(${exp.defaultLiteral ? "true" : "false"})`
        } else if (exp.defaultKind === "number" && typeof exp.defaultLiteral === "number" && Number.isFinite(exp.defaultLiteral)) {
          typeDecl = `pub(all) struct ${refName}(Double)`
          const numLit = Number.isInteger(exp.defaultLiteral) ? `${exp.defaultLiteral}.0` : `${exp.defaultLiteral}`
          defaultExpr = `${refName}(${numLit})`
        } else {
          const inner = inferValueServiceInner(exp.serviceType)
          if (inner) typeDecl = `pub(all) struct ${refName}(${inner})`
        }

        const refDoc = formatDocLines({
          docBody: exp.docBody,
          doc: exp.doc || `\`${exp.name}\` Context.Reference from \`${modSpec}\`.`,
          upstream: upstreamRef,
          tsSig: exp.tsSig,
          apiUrl: exp.apiUrl,
          sourceUrl: exp.sourceUrl,
        })
        pubBlocks.push(`${refDoc}\n${typeDecl}`)
        pubBlocks.push(`pub impl ${effPfx}UpstreamReference for ${refName} with fn reference_id() {\n  "${key}"\n}`)
        pubBlocks.push(`pub extend ${refName} with ${effPfx}UpstreamReference::{reference_id}`)

        if (defaultExpr) {
          const defKey = `${refName}::default_value`
          if (!usedFnNames.has(defKey)) {
            usedFnNames.add(defKey)
            pubBlocks.push(
              `/// Generated upstream default value for \`${upstreamRef}\`.\n///\n/// - **Extension**: Generated \`Context.Reference\` default literal.\npub fn ${defKey}() -> ${refName} {\n  ${defaultExpr}\n}`,
            )
          }
          const accName = ident(refName)
          if (!usedFnNames.has(accName)) {
            usedFnNames.add(accName)
            const getDoc = formatDocLines({
              docBody: [],
              doc: `Read \`${refName}\` from the current Effect context (or its upstream default when not overridden).`,
              upstream: upstreamRef,
              tsSig: exp.tsSig,
              apiUrl: exp.apiUrl,
              sourceUrl: exp.sourceUrl,
            })
            pubBlocks.push(
              `${getDoc}\npub fn[E, R] ${accName}() -> ${effPfx}Effect[${refName}, E, R] {\n  let _ov : ${effPfx}Effect[${refName}?, E, R] = ${effPfx}upstream_reference_override()\n  _ov.map(fn(_v) { _v.unwrap_or(${refName}::default_value()) })\n}`,
            )
          }
        } else {
          const accName = `${ident(refName)}_override`
          if (!usedFnNames.has(accName)) {
            usedFnNames.add(accName)
            const getDoc = formatDocLines({
              docBody: [],
              doc: `Read the override of \`${refName}\` from the current Effect context (\`None\` when Effect's default applies).`,
              upstream: upstreamRef,
              tsSig: exp.tsSig,
              apiUrl: exp.apiUrl,
              sourceUrl: exp.sourceUrl,
            })
            pubBlocks.push(
              `${getDoc}\npub fn[E, R] ${accName}() -> ${effPfx}Effect[${refName}?, E, R] {\n  ${effPfx}upstream_reference_override()\n}`,
            )
          }
        }

        const provKey = `${refName}::provide`
        if (!usedFnNames.has(provKey)) {
          usedFnNames.add(provKey)
          pubBlocks.push(
            `/// Locally override \`${upstreamRef}\` for \`eff\`.\n///\n/// - **Extension**: Generated \`UpstreamReference\` override helper.\npub fn[A, E, R] ${provKey}(eff : ${effPfx}Effect[A, E, R], value : ${refName}) -> ${effPfx}Effect[A, E, R] {\n  eff.provide_upstream_reference(value)\n}`,
          )
        }
        continue
      }

      if (exp.kind === "service") {
        let svcName = pascal(exp.name === "Service" ? modShort : exp.name)
        if (RESERVED_TYPE_NAMES.has(svcName) && !(svcName === pascal(pkgName) && emittedTypes.has(svcName))) {
          svcName = svcName === pascal(pkgName) ? `${pascal(pkgName)}Service` : `${pascal(pkgName)}${svcName}`
        }
        if (emittedTypes.has(svcName) || Object.hasOwn(KNOWN_MBT_SERVICES, svcName)) continue
        const key = exp.serviceKey || `${modSpec}/${exp.name}`
        emittedTypes.add(svcName)
        const capName = `${snake(svcName)}_cap`
        const traitName = `Has${svcName}`
        const accName = ident(svcName)

        const svcDoc = formatDocLines({
          docBody: exp.docBody,
          doc: exp.doc || `\`${exp.name}\` service from \`${modSpec}\`.`,
          upstream: upstreamRef,
          tsSig: exp.tsSig,
          apiUrl: exp.apiUrl,
          sourceUrl: exp.sourceUrl,
        })

        // B7: Primitive-shaped value services emit zero-cost newtype `pub(all) struct Foo(Inner)` + ZERO prototype methods
        const valInner = exp.isValueService ? inferValueServiceInner(exp.serviceType) : null
        if (exp.isValueService) valueServiceTypes.add(svcName)
        const svcTypeDecl = valInner ? `pub(all) struct ${svcName}(${valInner})` : `#external\npub type ${svcName}`
        pubBlocks.push(`${svcDoc}\n${svcTypeDecl}`)
        pubBlocks.push(`pub impl ${effPfx}ServiceTag for ${svcName} with fn service_id() {\n  "${key}"\n}`)
        pubBlocks.push(`pub extend ${svcName} with ${effPfx}ServiceTag::{service_id}`)
        if (!emittedTraits.has(traitName)) {
          emittedTraits.add(traitName)
          pubBlocks.push(`pub(open) trait ${traitName} {\n  fn ${capName}(Self) -> ${effPfx}Provided[${svcName}]\n}`)
          pubBlocks.push(`pub impl ${traitName} for ${effPfx}Provided[${svcName}] with fn ${capName}(self) {\n  self\n}`)
          if (pkgName === "Effect") {
            pubBlocks.push(`pub extend Provided with ${traitName}::{${capName}}`)
          }
        }
        if (!usedFnNames.has(accName)) {
          usedFnNames.add(accName)
          const getDoc = formatDocLines({
            docBody: [],
            doc: `Retrieve \`${svcName}\` from the Effect environment.`,
            upstream: upstreamRef,
            tsSig: exp.tsSig,
            apiUrl: exp.apiUrl,
            sourceUrl: exp.sourceUrl,
          })
          pubBlocks.push(`${getDoc}\npub fn[E, R : ${traitName}] ${accName}() -> ${effPfx}Effect[${svcName}, E, R] {\n  let _cap : (R) -> ${effPfx}Provided[${svcName}] = ${traitName}::${capName}\n  ignore(_cap)\n  ${effPfx}service(${traitName}::${capName})\n}`)
        }

        // B7: NEVER emit prototype methods for value services!
        if (!exp.isValueService) {
          for (const m of exp.methods ?? []) {
            if (m.kind !== "method") continue
            if (m.params?.[0]?.name === "selfOrOptions") continue
            const mUpRef = `${upstreamRef}.${m.name}`
            if (handOverlay.upstreamRefs?.has(mUpRef)) continue
            const mName = ident(m.name)
            const methodKey = `${svcName}::${mName}`
            if (usedFnNames.has(methodKey)) continue
            const retKind = m.returnShape?.kind
            const hasER = retKind === "effect" || ((retKind === "stream" || retKind === "sink") && (pkgName === "Stream" || canDependOn(pkgName, "Stream")))
            const ffiSnap = snapshotFfiState()
            const ctx = makeTypeVarCtx(m.typeParams, {
              allowOuterE: hasER,
              allowOuterR: hasER,
              allowDurationInput: true,
              modSpec,
              returnTypeStr: m.returnShape?.a ?? m.returnType ?? "",
            })
            const bp = buildParams(m.params, svcName, m.name, ctx, { reservedSelf: true })
            if (!bp || ctx.flags.hasUnusableFallbackER) {
              restoreFfiState(ffiSnap)
              continue
            }
            const { mbtParams, directFfiParams, jsArgNames, directCallExprs, durTparams, extraDocNotes } = bp
            const allMbtParams = [`self : ${svcName}`, ...mbtParams]
            const hasSelfFfiCollision = directFfiParams.some((fp) => fp.startsWith("self_ "))
            const recvFfiName = hasSelfFfiCollision ? "recv_" : "self_"
            const allFfiParams = [`${recvFfiName} : ${svcName}`, ...directFfiParams]
            const allJsArgs = [recvFfiName, ...jsArgNames]
            const allCalls = ["self", ...directCallExprs]
            const retCtx = INT32_RETURN_INDEX_FNS.has(`${svcName}.${m.name}`)
              ? { ...ctx, forceTuple2IndexInt32: true }
              : ctx

            if (retKind === "effect") {
              const retAMapped = mapType(m.returnShape.a ?? "unknown", "out", `${svcName}${pascal(m.name)}Result`, retCtx, extractReturnShapeAMeta(m.returnShape)) ?? mapUnknown(`${svcName}Result`, retCtx)
              if (ctx.flags.hasUnusableFallbackER) {
                restoreFfiState(ffiSnap)
                continue
              }
              const ffiName = allocFfiName(`ffi_svc_${snake(svcName)}_${mName}`)
              usedFnNames.add(methodKey)
              ffiBlocks.push(`extern "js" fn ${ffiName}(${allFfiParams.join(", ")}) -> @ffi.Js =\n  #| (${allJsArgs.join(", ")}) => ${recvFfiName}.${m.name}(${jsArgNames.join(", ")})`)
              const errInfo = classifyTsError(m.returnShape.e, ctx)
              const { reqConstraint, capLines } = collectReqs(m.returnShape.r, "R")
              const effRetSig = `${effPfx}Effect[${retAMapped.mbt}, ${errInfo.mbtErr}, R]`
              const tparams = assembleTparams([...ctx.boundInputTypeVars], durTparams, {
                includeE: errInfo.mode === "poly",
                reqVar: "R",
                reqConstraint,
                usedText: `${allMbtParams.join(", ")} -> ${effRetSig}`,
                errorConstrainedVars: errorConstrainedVarsFor(errInfo, ctx),
              })
              const rawEff = `${ffiName}(${allCalls.join(", ")})`
              const mappedEff = retAMapped.needsConversion
                ? `@ffi.ffi_map(${rawEff}, fn(_ev) { let _ec : ${retAMapped.mbt} = ${fromJsExpr("_ev", retAMapped)}; @ffi.js(_ec) })`
                : rawEff
              const finalEff = wrapEffectWithError(mappedEff, errInfo)
              const extraLines = [...extraDocNotes, ...errorUnionDocLines(errInfo)]
              const mDoc = formatDocLines({
                docBody: m.docBody,
                doc: m.doc,
                upstream: mUpRef,
                tsSig: m.tsSig,
                apiUrl: exp.apiUrl,
                sourceUrl: mod.sourceBaseUrl && m.sourceLine ? `${mod.sourceBaseUrl}#L${m.sourceLine}` : exp.sourceUrl,
                extraLines,
              })
              const errWitness = errorWitnessLinesFor(tparams)
              pubBlocks.push(`${mDoc}\npub fn[${tparams.join(", ")}] ${methodKey}(${allMbtParams.join(", ")}) -> ${effRetSig} {\n${capLines}${errWitness}  ${finalEff}\n}`)
            } else if (retKind === "stream" && (pkgName === "Stream" || canDependOn(pkgName, "Stream"))) {
              const retAMapped = mapType(m.returnShape.a ?? "unknown", "out", `${svcName}${pascal(m.name)}Elem`, retCtx, extractReturnShapeAMeta(m.returnShape)) ?? mapUnknown(`${svcName}Elem`, retCtx)
              if (ctx.flags.hasUnusableFallbackER) {
                restoreFfiState(ffiSnap)
                continue
              }
              const ffiName = allocFfiName(`ffi_svc_${snake(svcName)}_${mName}`)
              usedFnNames.add(methodKey)
              ffiBlocks.push(`extern "js" fn ${ffiName}(${allFfiParams.join(", ")}) -> @ffi.Js =\n  #| (${allJsArgs.join(", ")}) => ${recvFfiName}.${m.name}(${jsArgNames.join(", ")})`)
              const errInfo = classifyTsError(m.returnShape.e, ctx)
              const { reqConstraint, capLines } = collectReqs(m.returnShape.r, "R")
              const streamRetSig = `${streamPfx}Stream[${retAMapped.mbt}, ${errInfo.mbtErr}, R]`
              const tparams = assembleTparams([...ctx.boundInputTypeVars], durTparams, {
                includeE: errInfo.mode === "poly",
                reqVar: "R",
                reqConstraint,
                usedText: `${allMbtParams.join(", ")} -> ${streamRetSig}`,
                errorConstrainedVars: errorConstrainedVarsFor(errInfo, ctx),
              })
              const rawStream = `${ffiName}(${allCalls.join(", ")})`
              const mappedStream = retAMapped.needsConversion
                ? `@ffi.ffi_stream_map(${rawStream}, fn(_sv) { let _sc : ${retAMapped.mbt} = ${fromJsExpr("_sv", retAMapped)}; @ffi.js(_sc) })`
                : rawStream
              const finalStream = wrapStreamWithError(mappedStream, errInfo)
              const extraLines = [...extraDocNotes, ...errorUnionDocLines(errInfo)]
              const mDoc = formatDocLines({
                docBody: m.docBody,
                doc: m.doc,
                upstream: mUpRef,
                tsSig: m.tsSig,
                apiUrl: exp.apiUrl,
                sourceUrl: mod.sourceBaseUrl && m.sourceLine ? `${mod.sourceBaseUrl}#L${m.sourceLine}` : exp.sourceUrl,
                extraLines,
              })
              const errWitness = errorWitnessLinesFor(tparams)
              pubBlocks.push(`${mDoc}\npub fn[${tparams.join(", ")}] ${methodKey}(${allMbtParams.join(", ")}) -> ${streamRetSig} {\n${capLines}${errWitness}  ${finalStream}\n}`)
            } else if (retKind === "sink" && (pkgName === "Stream" || canDependOn(pkgName, "Stream"))) {
              const retAMapped = mapType(m.returnShape.a ?? "void", "out", `${svcName}${pascal(m.name)}Done`, retCtx, extractReturnShapeAMeta(m.returnShape)) ?? { mbt: "Unit" }
              const inMapped = mapType(m.returnShape.in ?? "unknown", "in", `${svcName}${pascal(m.name)}In`, ctx) ?? mapUnknown(`${svcName}In`, ctx)
              if (ctx.flags.hasUnusableFallbackER) {
                restoreFfiState(ffiSnap)
                continue
              }
              const ffiName = allocFfiName(`ffi_svc_${snake(svcName)}_${mName}`)
              usedFnNames.add(methodKey)
              ffiBlocks.push(`extern "js" fn ${ffiName}(${allFfiParams.join(", ")}) -> @ffi.Js =\n  #| (${allJsArgs.join(", ")}) => ${recvFfiName}.${m.name}(${jsArgNames.join(", ")})`)
              const errInfo = classifyTsError(m.returnShape.e, ctx)
              const { reqConstraint, capLines } = collectReqs(m.returnShape.r, "R")
              const sinkRetSig = `${streamPfx}Sink[${retAMapped.mbt}, ${inMapped.mbt}, ${errInfo.mbtErr}, R]`
              const tparams = assembleTparams([...ctx.boundInputTypeVars], durTparams, {
                includeE: errInfo.mode === "poly",
                reqVar: "R",
                reqConstraint,
                usedText: `${allMbtParams.join(", ")} -> ${sinkRetSig}`,
                errorConstrainedVars: errorConstrainedVarsFor(errInfo, ctx),
              })
              const rawSink = `${ffiName}(${allCalls.join(", ")})`
              const mappedSink = retAMapped.needsConversion
                ? `@ffi.ffi_sink_map(${rawSink}, fn(_kv) { let _kc : ${retAMapped.mbt} = ${fromJsExpr("_kv", retAMapped)}; @ffi.js(_kc) })`
                : rawSink
              const finalSink = wrapSinkWithError(mappedSink, errInfo)
              const extraLines = [...extraDocNotes, ...errorUnionDocLines(errInfo)]
              const mDoc = formatDocLines({
                docBody: m.docBody,
                doc: m.doc,
                upstream: mUpRef,
                tsSig: m.tsSig,
                apiUrl: exp.apiUrl,
                sourceUrl: mod.sourceBaseUrl && m.sourceLine ? `${mod.sourceBaseUrl}#L${m.sourceLine}` : exp.sourceUrl,
                extraLines,
              })
              const errWitness = errorWitnessLinesFor(tparams)
              pubBlocks.push(`${mDoc}\npub fn[${tparams.join(", ")}] ${methodKey}(${allMbtParams.join(", ")}) -> ${sinkRetSig} {\n${capLines}${errWitness}  ${finalSink}\n}`)
            } else {
              const retMapped = mapType(m.returnType ?? "void", "out", `${svcName}${pascal(m.name)}Out`, retCtx, { nullable: m.returnNullable, typeAliasName: m.returnTypeAliasName, typeAliasModule: m.returnTypeAliasModule, stringLiteralMembers: m.returnStringLiteralMembers }) ?? mapUnknown(`${svcName}Out`, retCtx)
              if (ctx.flags.hasUnusableFallbackER) {
                restoreFfiState(ffiSnap)
                continue
              }
              const ffiName = allocFfiName(`ffi_svc_${snake(svcName)}_${mName}`)
              usedFnNames.add(methodKey)
              ffiBlocks.push(`extern "js" fn ${ffiName}(${allFfiParams.join(", ")}) -> @ffi.Js =\n  #| (${allJsArgs.join(", ")}) => ${recvFfiName}.${m.name}(${jsArgNames.join(", ")})`)
              const tparams = assembleTparams([...ctx.boundInputTypeVars], durTparams, { usedText: `${allMbtParams.join(", ")} -> ${retMapped.mbt}` })
              const tp = tparams.length ? `[${tparams.join(", ")}]` : ""
              const bodyCall = fromJsExpr(`${ffiName}(${allCalls.join(", ")})`, retMapped)
              const mDoc = formatDocLines({
                docBody: m.docBody,
                doc: m.doc,
                upstream: mUpRef,
                tsSig: m.tsSig,
                apiUrl: exp.apiUrl,
                sourceUrl: mod.sourceBaseUrl && m.sourceLine ? `${mod.sourceBaseUrl}#L${m.sourceLine}` : exp.sourceUrl,
                extraLines: extraDocNotes,
              })
              pubBlocks.push(`${mDoc}\npub fn${tp} ${methodKey}(${allMbtParams.join(", ")}) -> ${retMapped.mbt} {\n  ${bodyCall}\n}`)
            }
          }
        }
        continue
      }

      if (exp.kind === "value") continue

      if (exp.kind === "layer") {
        const fnName = allocFnName(modSpec, exp.name)
        const meta = resolveLayerMeta(modSpec, exp)
        const ffiName = allocFfiName(`ffi_${fnName}`)
        const tparams = [
          ...(meta.hasFixedErr ? [] : ["E"]),
          meta.reqConstraint,
        ]
        ffiBlocks.push(`extern "js" fn ${ffiName}() -> @ffi.Js =\n  #| () => import("${modSpec}").then((m) => m.${exp.name})`)
        const layerRetSig = `${effPfx}Layer[${meta.mbtROut}, ${meta.mbtErr}, RIn]`
        const baseLayer = `${effPfx}Layer::unsafe_from_promise(${ffiName})`
        const finalLayer = wrapLayerWithError(baseLayer, meta.errInfo)
        const extraLines = errorUnionDocLines(meta.errInfo)
        const expDoc = formatDocLines({
          docBody: exp.docBody,
          doc: exp.doc,
          upstream: upstreamRef,
          tsSig: exp.tsSig,
          apiUrl: exp.apiUrl,
          sourceUrl: exp.sourceUrl,
          extraLines,
        })
        pubBlocks.push(`${expDoc}\npub fn[${tparams.join(", ")}] ${fnName}() -> ${layerRetSig} {\n${meta.capLines}  ${finalLayer}\n}`)
        continue
      }

      if (exp.kind === "fn" && exp.returnShape?.kind === "layer") {
        const ffiSnap = snapshotFfiState()
        const ctx = makeTypeVarCtx(exp.typeParams, { allowOuterE: true, allowDurationInput: true, modSpec })
        const bp = buildParams(exp.params, modShort, exp.name, ctx)
        if (!bp || ctx.flags.hasUnusableFallbackER) {
          restoreFfiState(ffiSnap)
          continue
        }
        const { mbtParams, ffiParams, directFfiParams, jsArgNames, callExprs, directCallExprs, durTparams, extraDocNotes } = bp
        const fnName = allocFnName(modSpec, exp.name)
        const meta = resolveLayerMeta(modSpec, exp.returnShape, ctx)
        const ffiName = allocFfiName(`ffi_${fnName}`)
        const layerRetSig = `${effPfx}Layer[${meta.mbtROut}, ${meta.mbtErr}, RIn]`
        const tparams = assembleTparams([...ctx.boundInputTypeVars], durTparams, {
          includeE: !meta.hasFixedErr,
          reqVar: "RIn",
          reqConstraint: meta.reqConstraint,
          usedText: `${mbtParams.join(", ")} -> ${layerRetSig}`,
          errorConstrainedVars: errorConstrainedVarsFor(meta.errInfo, ctx),
        })
        const extraLines = [...extraDocNotes, ...errorUnionDocLines(meta.errInfo)]
        const expDoc = formatDocLines({
          docBody: exp.docBody,
          doc: exp.doc,
          upstream: upstreamRef,
          tsSig: exp.tsSig,
          apiUrl: exp.apiUrl,
          sourceUrl: exp.sourceUrl,
          extraLines,
        })

        const errWitness = errorWitnessLinesFor(tparams)
        if (isAtEffectPkg) {
          const loaderFfi = `${ffiName}_load`
          ffiBlocks.push(`extern "js" fn ${loaderFfi}(${ffiParams.join(", ")}) -> @ffi.Js =\n  #| (${jsArgNames.join(", ")}) => import("${modSpec}").then((m) => m.${exp.name}(${jsArgNames.join(", ")}))`)
          const baseLayer = `${effPfx}Layer::unsafe_from_promise(fn() { ${loaderFfi}(${callExprs.join(", ")}) })`
          const finalLayer = wrapLayerWithError(baseLayer, meta.errInfo)
          pubBlocks.push(`${expDoc}\npub fn[${tparams.join(", ")}] ${fnName}(${mbtParams.join(", ")}) -> ${layerRetSig} {\n${meta.capLines}${errWitness}  ${finalLayer}\n}`)
        } else {
          ffiBlocks.push(`#module("${modSpec}")\nextern "js" fn ${ffiName}(${directFfiParams.join(", ")}) -> @ffi.Js = "${exp.name}"`)
          const baseLayer = `${effPfx}unsafe_layer_from_js(${ffiName}(${directCallExprs.join(", ")}))`
          const finalLayer = wrapLayerWithError(baseLayer, meta.errInfo)
          pubBlocks.push(`${expDoc}\npub fn[${tparams.join(", ")}] ${fnName}(${mbtParams.join(", ")}) -> ${layerRetSig} {\n${meta.capLines}${errWitness}  ${finalLayer}\n}`)
        }
      } else if (exp.kind === "fn" && exp.returnShape?.kind === "effect") {
        const ffiSnap = snapshotFfiState()
        const ctx = makeTypeVarCtx(exp.typeParams, {
          allowOuterE: true,
          allowOuterR: true,
          allowDurationInput: true,
          modSpec,
          returnTypeStr: exp.returnShape.a ?? "",
        })
        const bp = buildParams(exp.params, modShort, exp.name, ctx)
        if (!bp || ctx.flags.hasUnusableFallbackER) {
          restoreFfiState(ffiSnap)
          continue
        }
        const { mbtParams, ffiParams, directFfiParams, jsArgNames, callExprs, directCallExprs, durTparams, extraDocNotes } = bp
        const retCtx = INT32_RETURN_INDEX_FNS.has(`${modShort}.${exp.name}`)
          ? { ...ctx, forceTuple2IndexInt32: true }
          : ctx
        const retAMapped = mapType(exp.returnShape.a ?? "unknown", "out", `${modShort}${pascal(exp.name)}Result`, retCtx, extractReturnShapeAMeta(exp.returnShape)) ?? mapUnknown(`${modShort}Result`, retCtx)
        if (ctx.flags.hasUnusableFallbackER) {
          restoreFfiState(ffiSnap)
          continue
        }
        const { pubName, ffiName } = pickPubSymbol(modSpec, exp, bp, retAMapped)
        const errInfo = classifyTsError(exp.returnShape.e, ctx)
        const { reqConstraint, capLines } = collectReqs(exp.returnShape.r, "R")
        const effRetSig = `${effPfx}Effect[${retAMapped.mbt}, ${errInfo.mbtErr}, R]`
        const tparams = assembleTparams([...ctx.boundInputTypeVars], durTparams, {
          includeE: errInfo.mode === "poly",
          reqVar: "R",
          reqConstraint,
          usedText: `${mbtParams.join(", ")} -> ${effRetSig}`,
          errorConstrainedVars: errorConstrainedVarsFor(errInfo, ctx),
        })
        const extraLines = [...extraDocNotes, ...errorUnionDocLines(errInfo)]
        const expDoc = formatDocLines({
          docBody: exp.docBody,
          doc: exp.doc,
          upstream: upstreamRef,
          tsSig: exp.tsSig,
          apiUrl: exp.apiUrl,
          sourceUrl: exp.sourceUrl,
          extraLines,
        })

        const errWitness = errorWitnessLinesFor(tparams)
        if (isAtEffectPkg) {
          ffiBlocks.push(`extern "js" fn ${ffiName}_run(${ffiParams.join(", ")}) -> @ffi.Js =\n  #| (${jsArgNames.join(", ")}) => import("${modSpec}").then((m) => m.${exp.name}(${jsArgNames.join(", ")}))`)
          const rawEff = `@ffi.ffi_flat_map(@ffi.ffi_promise(fn() { ${ffiName}_run(${callExprs.join(", ")}) }), fn(eff) { eff })`
          const mappedEff = retAMapped.needsConversion
            ? `@ffi.ffi_map(${rawEff}, fn(_ev) { let _ec : ${retAMapped.mbt} = ${fromJsExpr("_ev", retAMapped)}; @ffi.js(_ec) })`
            : rawEff
          const finalEff = wrapEffectWithError(mappedEff, errInfo)
          pubBlocks.push(`${expDoc}\npub fn[${tparams.join(", ")}] ${pubName}(${mbtParams.join(", ")}) -> ${effRetSig} {\n${capLines}${errWitness}  ${finalEff}\n}`)
        } else {
          ffiBlocks.push(`#module("${modSpec}")\nextern "js" fn ${ffiName}(${directFfiParams.join(", ")}) -> @ffi.Js = "${exp.name}"`)
          const rawEff = `${ffiName}(${directCallExprs.join(", ")})`
          const mappedEff = retAMapped.needsConversion
            ? `@ffi.ffi_map(${rawEff}, fn(_ev) { let _ec : ${retAMapped.mbt} = ${fromJsExpr("_ev", retAMapped)}; @ffi.js(_ec) })`
            : rawEff
          const finalEff = wrapEffectWithError(mappedEff, errInfo)
          pubBlocks.push(`${expDoc}\npub fn[${tparams.join(", ")}] ${pubName}(${mbtParams.join(", ")}) -> ${effRetSig} {\n${capLines}${errWitness}  ${finalEff}\n}`)
        }
      } else if (exp.kind === "fn" && exp.returnShape?.kind === "stream" && (pkgName === "Stream" || canDependOn(pkgName, "Stream"))) {
        const ffiSnap = snapshotFfiState()
        const ctx = makeTypeVarCtx(exp.typeParams, {
          allowOuterE: true,
          allowOuterR: true,
          allowDurationInput: true,
          modSpec,
          returnTypeStr: exp.returnShape.a ?? "",
        })
        const bp = buildParams(exp.params, modShort, exp.name, ctx)
        if (!bp || ctx.flags.hasUnusableFallbackER) {
          restoreFfiState(ffiSnap)
          continue
        }
        const { mbtParams, ffiParams, directFfiParams, jsArgNames, callExprs, directCallExprs, durTparams, extraDocNotes } = bp
        const retCtx = INT32_RETURN_INDEX_FNS.has(`${modShort}.${exp.name}`)
          ? { ...ctx, forceTuple2IndexInt32: true }
          : ctx
        const retAMapped = mapType(exp.returnShape.a ?? "unknown", "out", `${modShort}${pascal(exp.name)}Elem`, retCtx, extractReturnShapeAMeta(exp.returnShape)) ?? mapUnknown(`${modShort}Elem`, retCtx)
        if (ctx.flags.hasUnusableFallbackER) {
          restoreFfiState(ffiSnap)
          continue
        }
        const { pubName, ffiName } = pickPubSymbol(modSpec, exp, bp, retAMapped)
        const errInfo = classifyTsError(exp.returnShape.e, ctx)
        const { reqConstraint, capLines } = collectReqs(exp.returnShape.r, "R")
        const streamRetSig = `${streamPfx}Stream[${retAMapped.mbt}, ${errInfo.mbtErr}, R]`
        const tparams = assembleTparams([...ctx.boundInputTypeVars], durTparams, {
          includeE: errInfo.mode === "poly",
          reqVar: "R",
          reqConstraint,
          usedText: `${mbtParams.join(", ")} -> ${streamRetSig}`,
          errorConstrainedVars: errorConstrainedVarsFor(errInfo, ctx),
        })
        const extraLines = [...extraDocNotes, ...errorUnionDocLines(errInfo)]
        const expDoc = formatDocLines({
          docBody: exp.docBody,
          doc: exp.doc,
          upstream: upstreamRef,
          tsSig: exp.tsSig,
          apiUrl: exp.apiUrl,
          sourceUrl: exp.sourceUrl,
          extraLines,
        })

        const errWitness = errorWitnessLinesFor(tparams)
        if (isAtEffectPkg) {
          // B4: Lazy @effect/* Stream MUST use ffi_stream_unwrap(ffi_promise(...)) — NEVER ffi_flat_map!
          ffiBlocks.push(`extern "js" fn ${ffiName}_run(${ffiParams.join(", ")}) -> @ffi.Js =\n  #| (${jsArgNames.join(", ")}) => import("${modSpec}").then((m) => m.${exp.name}(${jsArgNames.join(", ")}))`)
          const rawStream = `@ffi.ffi_stream_unwrap(@ffi.ffi_promise(fn() { ${ffiName}_run(${callExprs.join(", ")}) }))`
          const mappedStream = retAMapped.needsConversion
            ? `@ffi.ffi_stream_map(${rawStream}, fn(_sv) { let _sc : ${retAMapped.mbt} = ${fromJsExpr("_sv", retAMapped)}; @ffi.js(_sc) })`
            : rawStream
          const finalStream = wrapStreamWithError(mappedStream, errInfo)
          pubBlocks.push(`${expDoc}\npub fn[${tparams.join(", ")}] ${pubName}(${mbtParams.join(", ")}) -> ${streamRetSig} {\n${capLines}${errWitness}  ${finalStream}\n}`)
        } else {
          ffiBlocks.push(`#module("${modSpec}")\nextern "js" fn ${ffiName}(${directFfiParams.join(", ")}) -> @ffi.Js = "${exp.name}"`)
          const rawStream = `${ffiName}(${directCallExprs.join(", ")})`
          const mappedStream = retAMapped.needsConversion
            ? `@ffi.ffi_stream_map(${rawStream}, fn(_sv) { let _sc : ${retAMapped.mbt} = ${fromJsExpr("_sv", retAMapped)}; @ffi.js(_sc) })`
            : rawStream
          const finalStream = wrapStreamWithError(mappedStream, errInfo)
          pubBlocks.push(`${expDoc}\npub fn[${tparams.join(", ")}] ${pubName}(${mbtParams.join(", ")}) -> ${streamRetSig} {\n${capLines}${errWitness}  ${finalStream}\n}`)
        }
      } else if (exp.kind === "fn" && exp.returnShape?.kind === "sink" && (pkgName === "Stream" || canDependOn(pkgName, "Stream"))) {
        const ffiSnap = snapshotFfiState()
        const ctx = makeTypeVarCtx(exp.typeParams, {
          allowOuterE: true,
          allowOuterR: true,
          allowDurationInput: true,
          modSpec,
          returnTypeStr: exp.returnShape.a ?? "",
        })
        const bp = buildParams(exp.params, modShort, exp.name, ctx)
        if (!bp || ctx.flags.hasUnusableFallbackER) {
          restoreFfiState(ffiSnap)
          continue
        }
        const { mbtParams, ffiParams, directFfiParams, jsArgNames, callExprs, directCallExprs, durTparams, extraDocNotes } = bp
        const retAMapped = mapType(exp.returnShape.a ?? "void", "out", `${modShort}${pascal(exp.name)}Done`, ctx, extractReturnShapeAMeta(exp.returnShape)) ?? { mbt: "Unit" }
        const inMapped = mapType(exp.returnShape.in ?? "unknown", "in", `${modShort}${pascal(exp.name)}In`, ctx) ?? mapUnknown(`${modShort}In`, ctx)
        if (ctx.flags.hasUnusableFallbackER) {
          restoreFfiState(ffiSnap)
          continue
        }
        const { pubName, ffiName } = pickPubSymbol(modSpec, exp, bp, retAMapped)
        const errInfo = classifyTsError(exp.returnShape.e, ctx)
        const { reqConstraint, capLines } = collectReqs(exp.returnShape.r, "R")
        const sinkRetSig = `${streamPfx}Sink[${retAMapped.mbt}, ${inMapped.mbt}, ${errInfo.mbtErr}, R]`
        const tparams = assembleTparams([...ctx.boundInputTypeVars], durTparams, {
          includeE: errInfo.mode === "poly",
          reqVar: "R",
          reqConstraint,
          usedText: `${mbtParams.join(", ")} -> ${sinkRetSig}`,
          errorConstrainedVars: errorConstrainedVarsFor(errInfo, ctx),
        })
        const extraLines = [...extraDocNotes, ...errorUnionDocLines(errInfo)]
        const expDoc = formatDocLines({
          docBody: exp.docBody,
          doc: exp.doc,
          upstream: upstreamRef,
          tsSig: exp.tsSig,
          apiUrl: exp.apiUrl,
          sourceUrl: exp.sourceUrl,
          extraLines,
        })

        const errWitness = errorWitnessLinesFor(tparams)
        if (isAtEffectPkg) {
          // B4: Lazy @effect/* Sink MUST use ffi_sink_unwrap(ffi_promise(...)) — NEVER raw ffi_promise!
          ffiBlocks.push(`extern "js" fn ${ffiName}_run(${ffiParams.join(", ")}) -> @ffi.Js =\n  #| (${jsArgNames.join(", ")}) => import("${modSpec}").then((m) => m.${exp.name}(${jsArgNames.join(", ")}))`)
          const rawSink = `@ffi.ffi_sink_unwrap(@ffi.ffi_promise(fn() { ${ffiName}_run(${callExprs.join(", ")}) }))`
          const mappedSink = retAMapped.needsConversion
            ? `@ffi.ffi_sink_map(${rawSink}, fn(_kv) { let _kc : ${retAMapped.mbt} = ${fromJsExpr("_kv", retAMapped)}; @ffi.js(_kc) })`
            : rawSink
          const finalSink = wrapSinkWithError(mappedSink, errInfo)
          pubBlocks.push(`${expDoc}\npub fn[${tparams.join(", ")}] ${pubName}(${mbtParams.join(", ")}) -> ${sinkRetSig} {\n${capLines}${errWitness}  ${finalSink}\n}`)
        } else {
          ffiBlocks.push(`#module("${modSpec}")\nextern "js" fn ${ffiName}(${directFfiParams.join(", ")}) -> @ffi.Js = "${exp.name}"`)
          const rawSink = `${ffiName}(${directCallExprs.join(", ")})`
          const mappedSink = retAMapped.needsConversion
            ? `@ffi.ffi_sink_map(${rawSink}, fn(_kv) { let _kc : ${retAMapped.mbt} = ${fromJsExpr("_kv", retAMapped)}; @ffi.js(_kc) })`
            : rawSink
          const finalSink = wrapSinkWithError(mappedSink, errInfo)
          pubBlocks.push(`${expDoc}\npub fn[${tparams.join(", ")}] ${pubName}(${mbtParams.join(", ")}) -> ${sinkRetSig} {\n${capLines}${errWitness}  ${finalSink}\n}`)
        }
      } else if (exp.kind === "fn") {
        // B10: For `u: unknown` type guards (`is*`), emit `pub fn[A] is_foo(u : A) -> Bool`
        const isUnknownTypeGuard =
          !isAtEffectPkg &&
          /^is[A-Z]/.test(exp.name) &&
          exp.params?.length === 1 &&
          !exp.params[0].optional &&
          !exp.params[0].isRest &&
          (exp.params[0].typeStr ?? "").trim() === "unknown" &&
          (exp.returnType === "boolean" || /\bis\b/.test(exp.returnType ?? ""))

        if (isUnknownTypeGuard) {
          const ctx = makeTypeVarCtx([], { modSpec })
          const tv = ["A", "T", "U", "V"].find((c) => !ctx.taken.has(c)) ?? "T1"
          const p0 = exp.params[0]
          const pn = ident(p0.name)
          const fnName = allocFnName(modSpec, exp.name)
          const ffiName = allocFfiName(`ffi_${fnName}`)
          const expDoc = formatDocLines({
            docBody: exp.docBody,
            doc: exp.doc,
            upstream: upstreamRef,
            tsSig: exp.tsSig,
            apiUrl: exp.apiUrl,
            sourceUrl: exp.sourceUrl,
          })
          ffiBlocks.push(`#module("${modSpec}")\nextern "js" fn ${ffiName}(${pn} : @ffi.Js) -> Bool = "${exp.name}"`)
          pubBlocks.push(`${expDoc}\npub fn[${tv}] ${fnName}(${pn} : ${tv}) -> Bool {\n  ${ffiName}(@ffi.js(${pn}))\n}`)
          continue
        }

        const ffiSnap = snapshotFfiState()
        const ctx = makeTypeVarCtx(exp.typeParams, {
          allowOuterE: isAtEffectPkg,
          allowOuterR: isAtEffectPkg,
          allowDurationInput: true,
          modSpec,
          returnTypeStr: exp.returnType ?? "",
        })
        const bp = buildParams(exp.params, modShort, exp.name, ctx)
        if (!bp || ctx.flags.hasUnusableFallbackER) {
          restoreFfiState(ffiSnap)
          continue
        }
        const { mbtParams, ffiParams, directFfiParams, jsArgNames, callExprs, directCallExprs, durTparams, extraDocNotes } = bp
        const retCtx = INT32_RETURN_INDEX_FNS.has(`${modShort}.${exp.name}`)
          ? { ...ctx, forceTuple2IndexInt32: true }
          : ctx
        const retMapped = mapType(exp.returnType ?? "void", "out", `${modShort}${pascal(exp.name)}Out`, retCtx, {
          nullable: exp.returnNullable,
          typeAliasName: exp.returnTypeAliasName,
          typeAliasModule: exp.returnTypeAliasModule,
          stringLiteralMembers: exp.returnStringLiteralMembers,
        })
        if (!retMapped || ctx.flags.hasUnusableFallbackER) {
          restoreFfiState(ffiSnap)
          continue
        }
        const { pubName, ffiName } = pickPubSymbol(modSpec, exp, bp, retMapped)
        const expDoc = formatDocLines({
          docBody: exp.docBody,
          doc: exp.doc,
          upstream: upstreamRef,
          tsSig: exp.tsSig,
          apiUrl: exp.apiUrl,
          sourceUrl: exp.sourceUrl,
          extraLines: extraDocNotes,
        })

        if (isAtEffectPkg) {
          const effRetSig = `${effPfx}Effect[${retMapped.mbt}, E, R]`
          const tparams = assembleTparams([...ctx.boundInputTypeVars], durTparams, { includeE: true, reqVar: "R", usedText: `${mbtParams.join(", ")} -> ${effRetSig}` })
          ffiBlocks.push(`extern "js" fn ${ffiName}_run(${ffiParams.join(", ")}) -> @ffi.Js =\n  #| (${jsArgNames.join(", ")}) => import("${modSpec}").then((m) => m.${exp.name}(${jsArgNames.join(", ")}))`)
          const rawEff = `@ffi.ffi_promise(fn() { ${ffiName}_run(${callExprs.join(", ")}) })`
          const wrappedEff = retMapped.needsConversion
            ? `@ffi.ffi_map(${rawEff}, fn(_ev) { let _ec : ${retMapped.mbt} = ${fromJsExpr("_ev", retMapped)}; @ffi.js(_ec) })`
            : rawEff
          pubBlocks.push(`${expDoc}\npub fn[${tparams.join(", ")}] ${pubName}(${mbtParams.join(", ")}) -> ${effRetSig} {\n  ${effPfx}unsafe_from_js(${wrappedEff})\n}`)
        } else if (
          retMapped.isEffectResult &&
          handOverlay.suberrors?.has(retMapped.errMapped?.mbt) &&
          handOverlay.allTopFns?.has("decode_effect_result") &&
          !retMapped.okMapped?.needsConversion
        ) {
          const raiseRetSig = `${retMapped.okMapped.mbt} raise ${retMapped.errMapped.mbt}`
          const tparams = assembleTparams([...ctx.boundInputTypeVars], durTparams, { usedText: `${mbtParams.join(", ")} -> ${raiseRetSig}` })
          const tp = tparams.length ? `[${tparams.join(", ")}]` : ""
          ffiBlocks.push(`#module("${modSpec}")\nextern "js" fn ${ffiName}(${directFfiParams.join(", ")}) -> @ffi.Js = "${exp.name}"`)
          pubBlocks.push(`${expDoc}\npub fn${tp} ${pubName}(${mbtParams.join(", ")}) -> ${raiseRetSig} {\n  decode_effect_result(${ffiName}(${directCallExprs.join(", ")}))\n}`)
        } else {
          const tparams = assembleTparams([...ctx.boundInputTypeVars], durTparams, { usedText: `${mbtParams.join(", ")} -> ${retMapped.mbt}` })
          const tp = tparams.length ? `[${tparams.join(", ")}]` : ""
          const canDirectRet =
            !retMapped.isTypeVar &&
            !retMapped.needsConversion &&
            !retMapped.optional &&
            isDirectFfiReturnType(retMapped.mbt)
          const ffiRet = canDirectRet ? retMapped.mbt : "@ffi.Js"
          ffiBlocks.push(`#module("${modSpec}")\nextern "js" fn ${ffiName}(${directFfiParams.join(", ")}) -> ${ffiRet} = "${exp.name}"`)
          const bodyCall = canDirectRet
            ? `${ffiName}(${directCallExprs.join(", ")})`
            : fromJsExpr(`${ffiName}(${directCallExprs.join(", ")})`, retMapped)
          const warnAttr =
            retMapped.isEffectResult &&
            (retMapped.errMapped?.isDomainError || handOverlay.suberrors?.has(retMapped.errMapped?.mbt))
              ? '#warnings("-result_error_return")\n'
              : ""
          pubBlocks.push(`${expDoc}\n${warnAttr}pub fn${tp} ${pubName}(${mbtParams.join(", ")}) -> ${retMapped.mbt} {\n  ${bodyCall}\n}`)
        }
      }
    }

    if (pubBlocks.length > 0) {
      const segs = modSpec === mod.pkgName ? ["index"] : modSpec.split("/").slice(mod.pkgName === "effect" ? 1 : 2)
      let stem = snake(segs[segs.length - 1] || "index")
      if (usedModStems.has(stem)) {
        stem = segs.length > 1 ? `${snake(segs[segs.length - 2])}_${stem}` : `${stem}_module`
      }
      let finalStem = stem
      let n = 2
      while (usedModStems.has(finalStem)) finalStem = `${stem}_${n++}`
      usedModStems.add(finalStem)

      const modLines = [
        `// Generated by scripts/gen-effect.mjs from tsrs semantic IR (\`${modSpec}\`) for ${pkgName}. Do not edit.`,
        "",
      ]
      for (const b of pubBlocks) modLines.push(`///|\n${b}\n`)
      moduleFiles.push({
        fileName: `${finalStem}.generated.mbt`,
        modSpec,
        text: modLines.join("\n"),
        fnCount: pubBlocks.length,
      })
      totalPubDecls += pubBlocks.length
    }
  }

  // Round 2 (#8): Prune unreferenced opaque handles & enums before writing types.generated.mbt
  const usedCodeText = [...moduleFiles.map((mf) => mf.text), ...ffiBlocks].join("\n")
  for (const hName of [...opaqueTypes.keys()]) {
    if (!new RegExp(`\\b${hName}\\b`).test(usedCodeText)) {
      opaqueTypes.delete(hName)
    }
  }
  for (const eName of [...generatedEnums.keys()]) {
    if (!new RegExp(`\\b${eName}\\b`).test(usedCodeText)) {
      generatedEnums.delete(eName)
    }
  }

  const files = {}
  if (opaqueTypes.size > 0 || generatedEnums.size > 0) {
    const typeLines = [
      `// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for ${pkgName}. Do not edit.`,
      "",
    ]
    for (const [hName, doc] of [...opaqueTypes.entries()].sort((a, b) => a[0].localeCompare(b[0]))) {
      const tDoc = doc ? `/// ${doc}\n///\n/// - **Extension**: Generated opaque handle for \`${pkgName}\`.\n` : `/// - **Extension**: Generated opaque handle for \`${pkgName}\`.\n`
      typeLines.push(`///|\n${tDoc}#external\npub type ${hName}\n`)
    }
    for (const [eName, info] of [...generatedEnums.entries()].sort((a, b) => a[0].localeCompare(b[0]))) {
      const ctors = info.variants.map((v) => `  ${v.ctor}`).join("\n")
      const toStrArms = info.variants.map((v) => `    ${v.ctor} => ${v.lit}`).join("\n")
      const fromStrArms = info.variants.map((v) => `    ${v.lit} => Some(${v.ctor})`).join("\n")
      typeLines.push(
        `///|\n/// ${info.doc}\n///\n/// - **Extension**: Generated named string-union enum for \`${pkgName}\`.\n#derive(Eq)\npub(all) enum ${eName} {\n${ctors}\n}\n`,
      )
      typeLines.push(`///|\npub extend ${eName} with Eq::{equal, not_equal}\n`)
      typeLines.push(
        `///|\npub impl Show for ${eName} with fn output(self, logger) {\n  let s = match self {\n${toStrArms}\n  }\n  logger.write_string(s)\n}\n`,
      )
      typeLines.push(`///|\npub extend ${eName} with Show::{to_string, output}\n`)
      typeLines.push(
        `///|\n/// Parse an upstream string literal into \`${eName}\`.\n///\n/// - **Extension**: Generated enum string parser.\npub fn ${eName}::from_string(s : String) -> ${eName}? {\n  match s {\n${fromStrArms}\n    _ => None\n  }\n}\n`,
      )
    }
    files["types.generated.mbt"] = typeLines.join("\n")
  }
  if (ffiBlocks.length > 0) {
    const ffiLines = [
      `// Generated FFI declarations by scripts/gen-effect.mjs for ${pkgName}. Do not edit.`,
      "",
    ]
    for (const b of ffiBlocks) ffiLines.push(`///|\n${b}\n`)
    files["ffi.generated.mbt"] = ffiLines.join("\n")
  }
  for (const mf of moduleFiles) {
    files[mf.fileName] = mf.text
  }

  const allText = Object.values(files).join("\n")
  const neededImports = new Set()
  if (/@ffi\./.test(allText)) neededImports.add("opraying/effect/internal/ffi")
  for (const m of allText.matchAll(/@([A-Z][A-Za-z0-9]*)\./g)) {
    if (m[1] !== pkgName && ALL_MBT_PACKAGES.includes(m[1])) {
      neededImports.add(`opraying/effect/${m[1]}`)
    }
  }

  return {
    files,
    extraImports: [...neededImports].sort(),
    opaqueCount: opaqueTypes.size,
    enumCount: generatedEnums.size,
    fnCount: totalPubDecls,
    moduleFileCount: moduleFiles.length,
  }
}

function formatWithMoonfmt(filesMap) {
  const out = {}
  for (const [key, content] of Object.entries(filesMap)) {
    const r = spawnSync("moonfmt", ["-"], { input: content, encoding: "utf8", maxBuffer: 64 * 1024 * 1024 })
    if (r.status !== 0) {
      console.error(`gen-effect: moonfmt failed for ${key}:\n` + r.stdout + r.stderr)
      process.exit(1)
    }
    out[key] = r.stdout
  }
  return out
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const ir = await loadTsrsIR()
  const byPkg = new Map()
  const addMod = (pkg, spec, isAt) => {
    if (!byPkg.has(pkg)) byPkg.set(pkg, { isAtEffectPkg: isAt, specs: [] })
    const entry = byPkg.get(pkg)
    if (!entry.specs.includes(spec)) entry.specs.push(spec)
    if (isAt) entry.isAtEffectPkg = true
  }

  for (const [atName, info] of Object.entries(AT_EFFECT_PACKAGES)) {
    const mods = Object.values(ir.modules).filter((m) => m.pkgName === atName).map((m) => m.spec)
    for (const sp of mods) addMod(info.pkg, sp, true)
  }
  for (const spec of Object.keys(ir.modules)) {
    if (spec.startsWith("effect/")) {
      const target = resolveExpandedEffectPkg(spec)
      if (target) addMod(target, spec, false)
    }
  }

  const targets = requestedPkgs.length > 0 ? requestedPkgs : [...byPkg.keys()].sort()
  const pendingFiles = {}
  const targetMeta = {}
  const expectedByPkg = {}

  for (const pkgName of targets) {
    const info = byPkg.get(pkgName)
    if (!info) continue
    const hand = scanHandWrittenOverlay(pkgName)
    const res = generatePackageCode({
      pkgName,
      moduleSpecs: info.specs.sort(),
      ir,
      handOverlay: hand,
      isAtEffectPkg: info.isAtEffectPkg,
    })
    expectedByPkg[pkgName] = new Set()
    for (const [fileName, fileText] of Object.entries(res.files)) {
      const outPath = join(pkgName, fileName)
      pendingFiles[outPath] = fileText
      expectedByPkg[pkgName].add(fileName)
      targetMeta[outPath] = { pkgName, fileName, extraImports: res.extraImports, res }
    }
    targetMeta[pkgName] = { pkgName, extraImports: res.extraImports, res }
  }

  if (Object.keys(pendingFiles).length === 0) {
    console.log("gen-effect: no matching packages")
    process.exit(0)
  }

  const formatted = formatWithMoonfmt(pendingFiles)
  let stale = 0
  let written = 0
  const pkgMoonUpdated = new Set()

  for (const [outPath, content] of Object.entries(formatted)) {
    const { pkgName, extraImports } = targetMeta[outPath]
    if (checkMode) {
      const cur = existsSync(outPath) ? readFileSync(outPath, "utf8") : ""
      if (cur !== content) {
        console.error(`gen-effect: ${outPath} is out of date`)
        stale++
      }
    } else if (!dryRun) {
      mkdirSync(pkgName, { recursive: true })
      if (!pkgMoonUpdated.has(pkgName)) {
        pkgMoonUpdated.add(pkgName)
        const moonPkgPath = join(pkgName, "moon.pkg")
        if (!existsSync(moonPkgPath)) {
          const imps = new Set(["opraying/effect/internal/ffi", ...(pkgName === "Effect" ? [] : ["opraying/effect/Effect"]), ...extraImports])
          const sorted = [...imps].sort()
          writeFileSync(
            moonPkgPath,
            `// Binding package ${pkgName} generated from tsrs semantic IR.\n\nimport {\n${sorted.map((i) => `  "${i}",`).join("\n")}\n}\n\nsupported_targets = "js"\n`,
          )
        } else if (extraImports.length > 0) {
          const curPkg = readFileSync(moonPkgPath, "utf8")
          const mImp = /^([\s\S]*?\bimport\s*\{)([\s\S]*?)(\n\})([\s\S]*)$/m.exec(curPkg)
          if (mImp && !mImp[1].includes('for "test"') && !/^\s*for\s+"test"/.test(mImp[4])) {
            const existing = new Set([...mImp[2].matchAll(/"([^"]+)"/g)].map((m) => m[1]))
            const missing = extraImports.filter((imp) => !existing.has(imp) && imp !== `opraying/effect/${pkgName}`)
            if (missing.length > 0) {
              const added = missing.map((imp) => `  "${imp}",`).join("\n")
              const body = mImp[2].endsWith("\n") ? `${mImp[2]}${added}` : `${mImp[2]}\n${added}`
              writeFileSync(moonPkgPath, `${mImp[1]}${body}${mImp[3]}${mImp[4]}`)
            }
          }
        }
      }
      const prev = existsSync(outPath) ? readFileSync(outPath, "utf8") : undefined
      if (prev !== content) {
        writeFileSync(outPath, content)
        written++
      }
    }
  }

  for (const pkgName of Object.keys(expectedByPkg)) {
    if (!existsSync(pkgName)) continue
    const expectedSet = expectedByPkg[pkgName]
    for (const f of readdirSync(pkgName)) {
      if (!f.endsWith(".generated.mbt") || GEN_MBT_OWNED_FILES.has(f)) continue
      if (!expectedSet.has(f)) {
        const stalePath = join(pkgName, f)
        if (checkMode) {
          console.error(`gen-effect: stale generated file ${stalePath}`)
          stale++
        } else if (!dryRun) {
          unlinkSync(stalePath)
          written++
        }
      }
    }
    const { res } = targetMeta[pkgName]
    if (!checkMode && !dryRun) {
      console.log(`gen-effect: ${pkgName} (${res.moduleFileCount} module file(s), ${res.opaqueCount} opaque types, ${res.enumCount} enums, ${res.fnCount} decls)`)
    }
  }

  if (checkMode) {
    if (stale > 0) process.exit(1)
    console.log(`gen-effect: all ${Object.keys(formatted).length} generated file(s) up to date`)
  } else {
    console.log(`gen-effect: processed ${Object.keys(formatted).length} file(s) (${written} written/cleaned)`)
  }
}

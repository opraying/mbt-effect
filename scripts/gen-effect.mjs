#!/usr/bin/env node
// Semantic MoonBit binding generator powered by `tsrs` IR (`scripts/tsrs-ir.mjs`)
// and the full-ecosystem package map (`scripts/effect-manifest.mjs`).
//
// Features:
//  - Hand-written overlay precedence: never emits symbols already defined in
//    non-generated `.mbt` files of the package.
//  - Zero `@ffi.Js` in public signatures: unmapped handles become package-local
//    `#external pub type` wrappers.
//  - Recognizes `Effect`, `Layer`, `Stream`, `Sink`, `Schedule`, `Schema`,
//    `Context.Service` (emitting `ServiceTag`, `Has<S>`, `Has<S> for Provided[S]`),
//    `Duration.Input`, `Redacted<T>`, `Bytes`, `FixedArray`, and trailing options.
//  - Emits lazy dynamic `import()` wrappers for `@effect/*` packages so `moon check`
//    and `moon test` succeed even when optional peer packages (react/pg/vitest)
//    are not installed in Node, while bundlers statically resolve literal imports.
//
// Usage:
//   node scripts/gen-effect.mjs [--pkg Name]... [--check] [--dry-run]
import { spawnSync } from "node:child_process"
import { existsSync, mkdirSync, readdirSync, readFileSync, unlinkSync, writeFileSync } from "node:fs"
import { join, resolve } from "node:path"
import { fileURLToPath } from "node:url"
import {
  ALL_MBT_PACKAGES,
  AT_EFFECT_PACKAGES,
  DRIVER_PROVIDED_SERVICES,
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

// Strict DAG layering across existing core packages so generated cross-package
// service/type references never introduce circular dependencies.
const PKG_LAYER = {
  Effect: 0,
  Schedule: 1, State: 1, Socket: 1, Interop: 1,
  Stream: 2, Atom: 2,
  Schema: 3, FileSystem: 3, Async: 3,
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
  const suberrors = new Set()
  const fns = new Set()
  const allTopFns = new Set()
  const traits = new Set()
  const upstreamRefs = new Set()
  if (!existsSync(pkgDir)) return { types, genericTypes, suberrors, fns, allTopFns, traits, upstreamRefs }
  for (const f of readdirSync(pkgDir)) {
    if (!f.endsWith(".mbt") || f.endsWith("_test.mbt")) continue
    if (f.endsWith(".generated.mbt") && !GEN_MBT_OWNED_FILES.has(f)) continue
    const src = readFileSync(join(pkgDir, f), "utf8")
    for (const m of src.matchAll(/^pub(?:\(all\))?\s+(?:type|struct|enum|suberror|typealias)\s+(\w+)(\s*\[)?/gm)) {
      types.add(m[1])
      if (m[2]) genericTypes.add(m[1])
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
  return { types, genericTypes, suberrors, fns, allTopFns, traits, upstreamRefs }
}

function splitTop(str, sep = ",") {
  const out = []
  let depth = 0
  let cur = ""
  for (const ch of str) {
    if ("(<[{".includes(ch)) depth++
    else if (")>]}".includes(ch)) depth--
    if (ch === sep && depth === 0) {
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

function parseUndefinedUnion(tStr) {
  const parts = splitTop(tStr, "|")
  const nonUndef = parts.filter((p) => p !== "undefined")
  if (nonUndef.length === 1 && nonUndef.length < parts.length) {
    return { optional: true, inner: unwrapOuterType(nonUndef[0]) }
  }
  return { optional: false, inner: unwrapOuterType(tStr) }
}

function cleanTypeName(raw) {
  const noArgs = raw.replace(/<[\s\S]*>$/, "").trim()
  const parts = noArgs.split(".")
  const tail = parts[parts.length - 1]
  return /^[A-Za-z_]\w*$/.test(tail) ? pascal(tail) : undefined
}

export function generatePackageCode({ pkgName, moduleSpecs, ir, handOverlay, isAtEffectPkg }) {
  const effPfx = pkgName === "Effect" ? "" : "@Effect."
  const opaqueTypes = new Map()
  const emittedFns = new Set([...handOverlay.fns])
  const emittedTypes = new Set([...handOverlay.types])
  const emittedTraits = new Set([...handOverlay.traits])

  const ensureOpaque = (name, doc = "") => {
    let clean = pascal(name)
    const isGenericHand = handOverlay.genericTypes?.has(clean)
    if (RESERVED_TYPE_NAMES.has(clean) || isGenericHand) {
      if (clean === pascal(pkgName) && emittedTypes.has(clean) && !isGenericHand) return clean
      clean = clean === pascal(pkgName) ? `${pascal(pkgName)}Handle` : `${pascal(pkgName)}${clean}`
    }
    if (emittedTypes.has(clean) || localServices.has(clean) || Object.hasOwn(KNOWN_MBT_SERVICES, clean)) return clean
    if (!opaqueTypes.has(clean)) opaqueTypes.set(clean, doc)
    return clean
  }

  const localServices = new Map()
  for (const modSpec of moduleSpecs) {
    const mod = ir.modules[modSpec]
    if (!mod) continue
    const modShort = pascal(modSpec.split("/").pop())
    for (const exp of mod.exports) {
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
      })
    }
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

  const mapUnknown = (fallbackHint) => {
    if (pkgName === "Schema") return { mbt: "Unknown" }
    if (canDependOn(pkgName, "Schema")) return { mbt: "@Schema.Unknown" }
    return { mbt: ensureOpaque(fallbackHint || `${pascal(pkgName)}Value`) }
  }

  const mapCoreType = (s, pos, fallbackHint) => {
    if (!s || s === "any" || s === "unknown" || /^[A-Z]\d*$/.test(s.trim())) {
      return mapUnknown(fallbackHint)
    }
    if (s === "string") return { mbt: "String" }
    if (s === "boolean") return { mbt: "Bool" }
    if (s === "void" || s === "undefined" || s === "never") return { mbt: "Unit" }
    if (s === "number") return { mbt: pos === "in" ? "Int32" : "Double" }
    if (s === "bigint") return { mbt: "Int64" }
    if (s === "Uint8Array" || s.startsWith("Uint8Array<")) return { mbt: "Bytes" }
    if (s === "Date") {
      if (pkgName === "Data") return { mbt: "Utc" }
      if (canDependOn(pkgName, "Data")) return { mbt: "@Data.Utc" }
      return { mbt: "Double" }
    }
    if (s === "Duration.Input" || s === "Input" || s === "DurationInput" || s === "Duration.Duration" || s === "Duration") {
      return { mbt: `${effPfx}Duration`, isDurationInput: true }
    }
    if (s.startsWith("\"") && s.endsWith("\"")) return { mbt: "String" }

    const unionParts = splitTop(s, "|")
    if (unionParts.length > 1) {
      if (unionParts.every((p) => (p.startsWith("\"") && p.endsWith("\"")) || p === "string" || p === "(string & {})")) {
        return { mbt: "String" }
      }
      if (unionParts.includes("Redacted<string>") && unionParts.includes("string")) {
        if (pkgName === "Providers") return { mbt: "Redacted[String]" }
        if (canDependOn(pkgName, "Providers")) return { mbt: "@Providers.Redacted[String]" }
        return { mbt: ensureOpaque("RedactedSecret") }
      }
      if (unionParts.includes("Uint8Array") && unionParts.includes("string")) return { mbt: "String" }
      if (unionParts.includes("Date") && unionParts.includes("number")) return { mbt: "Double" }
    }

    const mOpt = /^(?:Option\.)?Option<([\s\S]+)>$/.exec(s)
    if (mOpt) {
      const inner = mapCoreType(mOpt[1].trim(), pos, `${fallbackHint}Value`)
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
        const okMapped = mapCoreType(parts[0].trim(), pos, `${fallbackHint}Ok`)
        const errRaw = parts.length === 2 ? parts[1].trim() : "never"
        const errMapped = errRaw === "never"
          ? { mbt: `${effPfx}NoError` }
          : mapCoreType(errRaw, pos, `${fallbackHint}Error`)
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

    const mArr = /^(?:ReadonlyArray|Array)<([\s\S]+)>$/.exec(s)
    if (mArr) {
      const inner = mapCoreType(mArr[1].trim(), pos, `${fallbackHint}Item`)
      if (!inner) return undefined
      return {
        mbt: `Array[${inner.mbt}]`,
        isArray: true,
        innerMapped: inner,
        needsConversion: Boolean(inner.needsConversion),
      }
    }
    const mRed = /^Redacted(?:<|\.)(?:[\w.]*\.)?Redacted<([\s\S]+)>$|^Redacted<([\s\S]+)>$/.exec(s)
    if (mRed) {
      const inner = mapCoreType((mRed[1] ?? mRed[2]).trim(), pos, `${fallbackHint}Secret`)
      if (pkgName === "Providers") return { mbt: `Redacted[${inner?.mbt ?? "String"}]` }
      if (canDependOn(pkgName, "Providers")) return { mbt: `@Providers.Redacted[${inner?.mbt ?? "String"}]` }
      return { mbt: ensureOpaque("RedactedSecret") }
    }
    if (s === "URL") return { mbt: "String" }

    const named = cleanTypeName(s)
    if (named && Object.hasOwn(KNOWN_MBT_SERVICES, named)) {
      const ref = refService(named)
      if (ref) return { mbt: ref.type, serviceInfo: ref }
    }
    if (named && !["Record", "Omit", "Pick", "Partial", "Readonly", "Exclude", "Extract", "Promise"].includes(named)) {
      return { mbt: ensureOpaque(named) }
    }
    return { mbt: ensureOpaque(fallbackHint || "Options") }
  }

  const mapType = (rawType, pos, fallbackHandleHint) => {
    const { optional, inner } = parseUndefinedUnion(rawType)
    const base = mapCoreType(inner, pos, fallbackHandleHint)
    if (!base) return undefined
    if (optional && (base.mbt === "Double" || base.mbt === "Int64")) return base
    return optional ? { ...base, mbt: `${base.mbt}?`, optional: true, baseMapped: base } : base
  }

  const toJsExpr = (mbtExpr, mapped, depth = 0) => {
    if (!mapped || !mapped.needsConversion) {
      if (mapped?.isArray) {
        return `@ffi.js(FixedArray::from_array(${mbtExpr}.map(fn(_av${depth}) { @ffi.js(_av${depth}) })))`
      }
      return `@ffi.js(${mbtExpr})`
    }
    if (mapped.isEffectOption) {
      return `match ${mbtExpr} { Some(_ov${depth}) => @ffi.ffi_option_some(${toJsExpr(`_ov${depth}`, mapped.innerMapped, depth + 1)}); None => @ffi.ffi_option_none() }`
    }
    if (mapped.isEffectResult) {
      return `match ${mbtExpr} { Ok(_rv${depth}) => @ffi.ffi_result_succeed(${toJsExpr(`_rv${depth}`, mapped.okMapped, depth + 1)}); Err(_re${depth}) => @ffi.ffi_result_fail(${toJsExpr(`_re${depth}`, mapped.errMapped, depth + 1)}) }`
    }
    if (mapped.isArray) {
      return `@ffi.js(FixedArray::from_array(${mbtExpr}.map(fn(_av${depth}) { ${toJsExpr(`_av${depth}`, mapped.innerMapped, depth + 1)} })))`
    }
    return `@ffi.js(${mbtExpr})`
  }

  const fromJsExpr = (jsExpr, mapped, depth = 0) => {
    if (!mapped || mapped.mbt === "Unit") return `ignore(${jsExpr})`
    if (mapped.isEffectOption) {
      return `{ let _jo${depth} = ${jsExpr}; if @ffi.ffi_option_is_some(_jo${depth}) { Some(${fromJsExpr(`@ffi.ffi_option_value(_jo${depth})`, mapped.innerMapped, depth + 1)}) } else { None } }`
    }
    if (mapped.isEffectResult) {
      return `{ let _jr${depth} = ${jsExpr}; if @ffi.ffi_result_is_ok(_jr${depth}) { Ok(${fromJsExpr(`@ffi.ffi_result_ok(_jr${depth})`, mapped.okMapped, depth + 1)}) } else { Err(${fromJsExpr(`@ffi.ffi_result_err(_jr${depth})`, mapped.errMapped, depth + 1)}) } }`
    }
    if (mapped.isArray && mapped.needsConversion) {
      return `{ let _ja${depth} : FixedArray[@ffi.Js] = (${jsExpr}).cast(); Array::from_fixed_array(_ja${depth}).map(fn(_jx${depth}) { ${fromJsExpr(`_jx${depth}`, mapped.innerMapped, depth + 1)} }) }`
    }
    return `(${jsExpr}).cast()`
  }

  const buildParams = (params, modShort) => {
    const mbtParams = []
    const ffiParams = []
    const jsArgNames = []
    const callExprs = []
    const durTparams = []
    const seenPn = new Set()
    let durIdx = 0
    for (const p of params ?? []) {
      if (p.isRest) return undefined
      const mapped = mapType(p.typeStr, "in", `${modShort}${pascal(p.name)}`)
      if (!mapped) return undefined
      let pn = ident(p.name)
      while (seenPn.has(pn)) pn += "_"
      seenPn.add(pn)
      const safeRaw = /^[A-Za-z_$][\w$]*$/.test(p.name) ? p.name : pn
      const rawJsName = RESERVED_IDENT.has(safeRaw) ? `arg_${safeRaw}` : safeRaw
      if (mapped.isDurationInput) {
        if (p.optional) {
          mbtParams.push(`${pn}? : ${effPfx}Duration`)
          ffiParams.push(`${pn} : @ffi.Js`)
          jsArgNames.push(rawJsName)
          callExprs.push(`match ${pn} { Some(v) => @ffi.js(v); None => @ffi.ffi_undefined() }`)
        } else {
          const dt = durIdx === 0 ? "D" : `D${durIdx + 1}`
          durIdx++
          durTparams.push(`${dt} : ${effPfx}ToDuration`)
          mbtParams.push(`${pn} : ${dt}`)
          ffiParams.push(`${pn} : @ffi.Js`)
          jsArgNames.push(rawJsName)
          callExprs.push(`@ffi.js(${pn}.to_duration())`)
        }
      } else if (p.optional) {
        const optBase = mapped.baseMapped ?? mapped
        mbtParams.push(`${pn}? : ${optBase.mbt}`)
        ffiParams.push(`${pn} : @ffi.Js`)
        jsArgNames.push(rawJsName)
        callExprs.push(`match ${pn} { Some(_pv) => ${toJsExpr("_pv", optBase)}; None => @ffi.ffi_undefined() }`)
      } else if (mapped.isArray) {
        mbtParams.push(`${pn} : ${mapped.mbt}`)
        ffiParams.push(`${pn} : FixedArray[@ffi.Js]`)
        jsArgNames.push(rawJsName)
        callExprs.push(
          mapped.needsConversion
            ? `FixedArray::from_array(${pn}.map(fn(_av0) { ${toJsExpr("_av0", mapped.innerMapped, 1)} }))`
            : `FixedArray::from_array(${pn}.map(fn(x) { @ffi.js(x) }))`,
        )
      } else {
        mbtParams.push(`${pn} : ${mapped.mbt}`)
        ffiParams.push(`${pn} : @ffi.Js`)
        jsArgNames.push(rawJsName)
        callExprs.push(toJsExpr(pn, mapped))
      }
    }
    return { mbtParams, ffiParams, jsArgNames, callExprs, durTparams }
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

  const resolveLayerMeta = (modSpec, exp) => {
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
      const bundleName = ensureOpaque(modBase === pkgName ? `${modBase}Env` : modBase, `Combined services provided by \`${modSpec}\`.`)
      mbtROut = bundleName
    }

    const { reqs, reqConstraint, capLines } = collectReqs(exp.rIn, "RIn")
    let mbtErr = "E"
    let hasFixedErr = false
    const eStr = (exp.e ?? "never").trim()
    if ((eStr === "SqlError" || eStr.endsWith(".SqlError")) && (pkgName === "Sql" || canDependOn(pkgName, "Sql"))) {
      mbtErr = pkgName === "Sql" ? "SqlError" : "@Sql.SqlError"
      hasFixedErr = true
    }
    return { mbtROut, reqs, reqConstraint, capLines, mbtErr, hasFixedErr }
  }

  const usedFnNames = new Set([...emittedFns, ...(handOverlay.allTopFns ?? [])])
  const usedFfiNames = new Set([...(handOverlay.allTopFns ?? [])])
  const allocFfiName = (base) => {
    let cand = base
    let n = 2
    while (usedFfiNames.has(cand)) cand = `${base}_${n++}`
    usedFfiNames.add(cand)
    return cand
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

  const formatDocLines = ({ docBody, doc, upstream, tsSig, apiUrl, sourceUrl }) => {
    const lines = []
    const body = docBody?.length ? docBody : doc ? [doc] : []
    for (const l of body) {
      lines.push(l ? `/// ${l}` : "///")
    }
    if (body.length > 0) lines.push("///")
    lines.push(`/// - **Upstream**: \`${upstream}\``)
    if (tsSig) lines.push(`/// - **TS Signature**: \`${tsSig}\``)
    if (apiUrl) lines.push(`/// - **API Docs**: ${apiUrl}`)
    if (sourceUrl) lines.push(`/// - **Source**: ${sourceUrl}`)
    return lines.join("\n")
  }

  const ffiBlocks = []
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
      const upstreamRef = `${modSpec}.${exp.name}`
      if (handOverlay.upstreamRefs?.has(upstreamRef)) continue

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
        pubBlocks.push(`${svcDoc}\n#external\npub type ${svcName}`)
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

        for (const m of exp.methods ?? []) {
          if (m.kind !== "method") continue
          const mUpRef = `${upstreamRef}.${m.name}`
          if (handOverlay.upstreamRefs?.has(mUpRef)) continue
          const mName = ident(m.name)
          const methodKey = `${svcName}::${mName}`
          if (usedFnNames.has(methodKey)) continue
          const bp = buildParams(m.params, `${svcName}${pascal(m.name)}`)
          if (!bp) continue
          const { mbtParams, ffiParams, jsArgNames, callExprs, durTparams } = bp
          const ffiName = allocFfiName(`ffi_svc_${snake(svcName)}_${mName}`)
          const allMbtParams = [`self : ${svcName}`, ...mbtParams]
          const allFfiParams = [`self_ : @ffi.Js`, ...ffiParams]
          const allJsArgs = ["self_", ...jsArgNames]
          const allCalls = [`@ffi.js(self)`, ...callExprs]
          const mDoc = formatDocLines({
            docBody: m.docBody,
            doc: m.doc,
            upstream: mUpRef,
            tsSig: m.tsSig,
            apiUrl: exp.apiUrl,
            sourceUrl: mod.sourceBaseUrl && m.sourceLine ? `${mod.sourceBaseUrl}#L${m.sourceLine}` : exp.sourceUrl,
          })

          usedFnNames.add(methodKey)
          ffiBlocks.push(`extern "js" fn ${ffiName}(${allFfiParams.join(", ")}) -> @ffi.Js =\n  #| (${allJsArgs.join(", ")}) => self_.${m.name}(${jsArgNames.join(", ")})`)
          if (m.returnShape?.kind === "effect") {
            const retAMapped = mapType(m.returnShape.a ?? "unknown", "out", `${svcName}${pascal(m.name)}Result`) ?? mapUnknown(`${svcName}Result`)
            const { reqConstraint, capLines } = collectReqs(m.returnShape.r, "R")
            const tparams = ["E", reqConstraint, ...durTparams]
            const rawEff = `${ffiName}(${allCalls.join(", ")})`
            const wrappedEff = retAMapped.needsConversion
              ? `@ffi.ffi_map(${rawEff}, fn(_ev) { let _ec : ${retAMapped.mbt} = ${fromJsExpr("_ev", retAMapped)}; @ffi.js(_ec) })`
              : rawEff
            pubBlocks.push(`${mDoc}\npub fn[${tparams.join(", ")}] ${methodKey}(${allMbtParams.join(", ")}) -> ${effPfx}Effect[${retAMapped.mbt}, E, R] {\n${capLines}  ${effPfx}unsafe_from_js(${wrappedEff})\n}`)
          } else {
            const retMapped = mapType(m.returnType ?? "void", "out", `${svcName}${pascal(m.name)}Out`) ?? mapUnknown(`${svcName}Out`)
            const tp = durTparams.length ? `[${durTparams.join(", ")}]` : ""
            const bodyCall = fromJsExpr(`${ffiName}(${allCalls.join(", ")})`, retMapped)
            pubBlocks.push(`${mDoc}\npub fn${tp} ${methodKey}(${allMbtParams.join(", ")}) -> ${retMapped.mbt} {\n  ${bodyCall}\n}`)
          }
        }
        continue
      }

      if (exp.kind === "reference" || exp.kind === "value") continue

      const expDoc = formatDocLines({
        docBody: exp.docBody,
        doc: exp.doc,
        upstream: upstreamRef,
        tsSig: exp.tsSig,
        apiUrl: exp.apiUrl,
        sourceUrl: exp.sourceUrl,
      })

      if (exp.kind === "layer") {
        const fnName = allocFnName(modSpec, exp.name)
        const meta = resolveLayerMeta(modSpec, exp)
        const ffiName = allocFfiName(`ffi_${fnName}`)
        const tparams = [
          ...(meta.hasFixedErr ? [] : ["E"]),
          meta.reqConstraint,
        ]
        ffiBlocks.push(`extern "js" fn ${ffiName}() -> @ffi.Js =\n  #| () => import("${modSpec}").then((m) => m.${exp.name})`)
        pubBlocks.push(`${expDoc}\npub fn[${tparams.join(", ")}] ${fnName}() -> ${effPfx}Layer[${meta.mbtROut}, ${meta.mbtErr}, RIn] {\n${meta.capLines}  ${effPfx}Layer::unsafe_from_promise(${ffiName})\n}`)
        continue
      }

      if (exp.kind === "fn" && exp.returnShape?.kind === "layer") {
        const bp = buildParams(exp.params, modShort)
        if (!bp) continue
        const { mbtParams, ffiParams, jsArgNames, callExprs, durTparams } = bp
        const fnName = allocFnName(modSpec, exp.name)
        const meta = resolveLayerMeta(modSpec, exp.returnShape)
        const ffiName = allocFfiName(`ffi_${fnName}`)
        const tparams = [
          ...(meta.hasFixedErr ? [] : ["E"]),
          meta.reqConstraint,
          ...durTparams,
        ]

        if (isAtEffectPkg) {
          const loaderFfi = `${ffiName}_load`
          ffiBlocks.push(`extern "js" fn ${loaderFfi}(${ffiParams.join(", ")}) -> @ffi.Js =\n  #| (${jsArgNames.join(", ")}) => import("${modSpec}").then((m) => m.${exp.name}(${jsArgNames.join(", ")}))`)
          pubBlocks.push(`${expDoc}\npub fn[${tparams.join(", ")}] ${fnName}(${mbtParams.join(", ")}) -> ${effPfx}Layer[${meta.mbtROut}, ${meta.mbtErr}, RIn] {\n${meta.capLines}  ${effPfx}Layer::unsafe_from_promise(fn() { ${loaderFfi}(${callExprs.join(", ")}) })\n}`)
        } else {
          ffiBlocks.push(`#module("${modSpec}")\nextern "js" fn ${ffiName}(${ffiParams.join(", ")}) -> @ffi.Js = "${exp.name}"`)
          pubBlocks.push(`${expDoc}\npub fn[${tparams.join(", ")}] ${fnName}(${mbtParams.join(", ")}) -> ${effPfx}Layer[${meta.mbtROut}, ${meta.mbtErr}, RIn] {\n${meta.capLines}  ${effPfx}unsafe_layer_from_js(${ffiName}(${callExprs.join(", ")}))\n}`)
        }
      } else if (exp.kind === "fn" && exp.returnShape?.kind === "effect") {
        const bp = buildParams(exp.params, modShort)
        if (!bp) continue
        const { mbtParams, ffiParams, jsArgNames, callExprs, durTparams } = bp
        const fnName = allocFnName(modSpec, exp.name)
        const ffiName = allocFfiName(`ffi_${fnName}`)
        const retAMapped = mapType(exp.returnShape.a ?? "unknown", "out", `${modShort}${pascal(exp.name)}Result`) ?? mapUnknown(`${modShort}Result`)
        const { reqConstraint, capLines } = collectReqs(exp.returnShape.r, "R")
        const tparams = ["E", reqConstraint, ...durTparams]

        if (isAtEffectPkg) {
          ffiBlocks.push(`extern "js" fn ${ffiName}_run(${ffiParams.join(", ")}) -> @ffi.Js =\n  #| (${jsArgNames.join(", ")}) => import("${modSpec}").then((m) => m.${exp.name}(${jsArgNames.join(", ")}))`)
          const rawEff = `@ffi.ffi_flat_map(@ffi.ffi_promise(fn() { ${ffiName}_run(${callExprs.join(", ")}) }), fn(eff) { eff })`
          const wrappedEff = retAMapped.needsConversion
            ? `@ffi.ffi_map(${rawEff}, fn(_ev) { let _ec : ${retAMapped.mbt} = ${fromJsExpr("_ev", retAMapped)}; @ffi.js(_ec) })`
            : rawEff
          pubBlocks.push(`${expDoc}\npub fn[${tparams.join(", ")}] ${fnName}(${mbtParams.join(", ")}) -> ${effPfx}Effect[${retAMapped.mbt}, E, R] {\n${capLines}  ${effPfx}unsafe_from_js(${wrappedEff})\n}`)
        } else {
          ffiBlocks.push(`#module("${modSpec}")\nextern "js" fn ${ffiName}(${ffiParams.join(", ")}) -> @ffi.Js = "${exp.name}"`)
          const rawEff = `${ffiName}(${callExprs.join(", ")})`
          const wrappedEff = retAMapped.needsConversion
            ? `@ffi.ffi_map(${rawEff}, fn(_ev) { let _ec : ${retAMapped.mbt} = ${fromJsExpr("_ev", retAMapped)}; @ffi.js(_ec) })`
            : rawEff
          pubBlocks.push(`${expDoc}\npub fn[${tparams.join(", ")}] ${fnName}(${mbtParams.join(", ")}) -> ${effPfx}Effect[${retAMapped.mbt}, E, R] {\n${capLines}  ${effPfx}unsafe_from_js(${wrappedEff})\n}`)
        }
      } else if (exp.kind === "fn") {
        const bp = buildParams(exp.params, modShort)
        if (!bp) continue
        const { mbtParams, ffiParams, jsArgNames, callExprs, durTparams } = bp
        const retMapped = mapType(exp.returnType ?? "void", "out", `${modShort}${pascal(exp.name)}Out`)
        if (!retMapped) continue
        const fnName = allocFnName(modSpec, exp.name)
        const ffiName = allocFfiName(`ffi_${fnName}`)

        if (isAtEffectPkg) {
          const tparams = ["E", "R", ...durTparams]
          ffiBlocks.push(`extern "js" fn ${ffiName}_run(${ffiParams.join(", ")}) -> @ffi.Js =\n  #| (${jsArgNames.join(", ")}) => import("${modSpec}").then((m) => m.${exp.name}(${jsArgNames.join(", ")}))`)
          const rawEff = `@ffi.ffi_promise(fn() { ${ffiName}_run(${callExprs.join(", ")}) })`
          const wrappedEff = retMapped.needsConversion
            ? `@ffi.ffi_map(${rawEff}, fn(_ev) { let _ec : ${retMapped.mbt} = ${fromJsExpr("_ev", retMapped)}; @ffi.js(_ec) })`
            : rawEff
          pubBlocks.push(`${expDoc}\npub fn[${tparams.join(", ")}] ${fnName}(${mbtParams.join(", ")}) -> ${effPfx}Effect[${retMapped.mbt}, E, R] {\n  ${effPfx}unsafe_from_js(${wrappedEff})\n}`)
        } else if (
          retMapped.isEffectResult &&
          handOverlay.suberrors?.has(retMapped.errMapped?.mbt) &&
          handOverlay.allTopFns?.has("decode_effect_result") &&
          !retMapped.okMapped?.needsConversion
        ) {
          const tp = durTparams.length ? `[${durTparams.join(", ")}]` : ""
          ffiBlocks.push(`#module("${modSpec}")\nextern "js" fn ${ffiName}(${ffiParams.join(", ")}) -> @ffi.Js = "${exp.name}"`)
          pubBlocks.push(`${expDoc}\npub fn${tp} ${fnName}(${mbtParams.join(", ")}) -> ${retMapped.okMapped.mbt} raise ${retMapped.errMapped.mbt} {\n  decode_effect_result(${ffiName}(${callExprs.join(", ")}))\n}`)
        } else {
          const tp = durTparams.length ? `[${durTparams.join(", ")}]` : ""
          ffiBlocks.push(`#module("${modSpec}")\nextern "js" fn ${ffiName}(${ffiParams.join(", ")}) -> @ffi.Js = "${exp.name}"`)
          const bodyCall = fromJsExpr(`${ffiName}(${callExprs.join(", ")})`, retMapped)
          pubBlocks.push(`${expDoc}\npub fn${tp} ${fnName}(${mbtParams.join(", ")}) -> ${retMapped.mbt} {\n  ${bodyCall}\n}`)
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

  const files = {}
  if (opaqueTypes.size > 0) {
    const typeLines = [
      `// Generated auxiliary opaque types by scripts/gen-effect.mjs for ${pkgName}. Do not edit.`,
      "",
    ]
    for (const [hName, doc] of [...opaqueTypes.entries()].sort((a, b) => a[0].localeCompare(b[0]))) {
      const tDoc = doc ? `/// ${doc}\n///\n/// - **Extension**: Generated opaque handle for \`${pkgName}\`.\n` : `/// - **Extension**: Generated opaque handle for \`${pkgName}\`.\n`
      typeLines.push(`///|\n${tDoc}#external\npub type ${hName}\n`)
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
    if (m[1] !== pkgName) neededImports.add(`opraying/effect/${m[1]}`)
  }

  return {
    files,
    extraImports: [...neededImports].sort(),
    opaqueCount: opaqueTypes.size,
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
      console.log(`gen-effect: ${pkgName} (${res.moduleFileCount} module file(s), ${res.opaqueCount} opaque types, ${res.fnCount} decls)`)
    }
  }

  if (checkMode) {
    if (stale > 0) process.exit(1)
    console.log(`gen-effect: all ${Object.keys(formatted).length} generated file(s) up to date`)
  } else {
    console.log(`gen-effect: processed ${Object.keys(formatted).length} file(s) (${written} written/cleaned)`)
  }
}

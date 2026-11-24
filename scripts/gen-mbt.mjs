#!/usr/bin/env node
// Effect module -> MoonBit bindings (.d.ts + .js -> .mbt). Nothing else is
// written: no TypeScript, no JavaScript glue.
//
// Input is a module specifier of an installed package ("effect/FileSystem").
//   - its .d.ts gives the members of a service interface (or Context.ServiceClass):
//     parameters, option objects, rest parameters, and the return type
//     (Effect<A, E, R>, Stream<A, E, R>, Option<A>, or a synchronous value);
//   - its .js is loaded to read the id of the service key (so the generated
//     ServiceTag finds the same key) without importing any constant at run time.
//
// Usage:
//   gen-mbt.mjs <module-specifier> <out.generated.mbt> --service <Interface>
//               [--error <[TsName:]MbtType>=<decode_fn>]...
//               [--opaque <TsName>=<MbtName>]... [--check]
import { spawnSync } from "node:child_process"
import { existsSync, mkdtempSync, readFileSync, rmSync, writeFileSync } from "node:fs"
import { tmpdir } from "node:os"
import { join } from "node:path"
import { fileURLToPath, pathToFileURL } from "node:url"
import * as ast from "typescript/unstable/ast"
import { API } from "typescript/unstable/sync"
import { resolveUpstreamMeta, scanSourceDocs } from "./tsrs-ir.mjs"
import {
  classifyExternType,
  marshalInt64In,
  marshalOptBoolIn,
  marshalOptIn,
  marshalUIntIn,
  optionalParamNeedsJsMarshal,
  unmarshalArrayOut,
  unmarshalBoolOut,
  unmarshalEffectOptionOut,
  unmarshalInt32Out,
  unmarshalOptBoolOut,
  unmarshalOptOut,
} from "./abi.mjs"

const argv = process.argv.slice(2)
const flag = (name) => {
  const out = []
  for (let i = 0; i < argv.length; i++) if (argv[i] === name) out.push(argv[i + 1])
  return out
}
const valued = new Set(["--service", "--error", "--opaque"])
const positional = argv.filter((a, i) => !a.startsWith("--") && !valued.has(argv[i - 1]))
const check = argv.includes("--check")
const [specifier, outFile] = positional
const serviceName = flag("--service")[0]
const fail = (message) => {
  console.error("gen-mbt: " + message)
  process.exit(1)
}
if (!specifier || !outFile || !serviceName) {
  console.error("usage: gen-mbt.mjs <module-specifier> <out.generated.mbt> --service <Interface> [--error <[TsName:]MbtType>=<decode_fn>]... [--opaque <TsName>=<MbtName>]... [--check]")
  process.exit(2)
}
const pair = (s) => {
  const at = s.indexOf("=")
  if (at < 0) fail("expected <TsName>=<name>, got " + s)
  return [s.slice(0, at), s.slice(at + 1)]
}
const errors = new Map()
for (const [lhs, decodeFn] of flag("--error").map(pair)) {
  const colon = lhs.indexOf(":")
  const tsName = colon < 0 ? lhs : lhs.slice(0, colon)
  const mbtType = colon < 0 ? lhs : lhs.slice(colon + 1)
  errors.set(tsName, { mbtType, decodeFn })
}
const opaque = new Map(flag("--opaque").map(pair))

// ---- the two inputs ------------------------------------------------------------
const jsFile = fileURLToPath(import.meta.resolve(specifier, pathToFileURL(join(process.cwd(), "package.json"))))
const dtsFile = jsFile.replace(/\.js$/, ".d.ts")
if (!existsSync(dtsFile)) fail("no declaration file next to " + jsFile)
const runtime = await import(pathToFileURL(jsFile).href)
const key = runtime[serviceName]?.key
if (typeof key !== "string") fail(specifier + " does not export a service key called " + serviceName + " (no string .key)")

const pkgName = specifier.startsWith("@effect/") ? specifier.split("/").slice(0, 2).join("/") : "effect"
const upMeta = resolveUpstreamMeta(pkgName, specifier, process.cwd())
const srcDocs = scanSourceDocs(upMeta.srcPath, dtsFile)

const K = ast.SyntaxKind
const work = mkdtempSync(join(tmpdir(), "gen-mbt-"))
let out
const api = new API({ cwd: work })
try {
  const project = join(work, "tsconfig.json")
  writeFileSync(project, JSON.stringify({ compilerOptions: { noEmit: true, skipLibCheck: true, types: [] }, files: [dtsFile] }))
  const snapshot = api.updateSnapshot({ openProject: project })
  const sf = snapshot.getProjects()[0]?.program.getSourceFile(dtsFile)
  if (!sf) fail("cannot read " + dtsFile)
  out = generate(sf)
} finally {
  api.close()
}

function formatted(text) {
  const file = join(work, "out.mbt")
  writeFileSync(file, text)
  const r = spawnSync("moonfmt", ["-w", file], { encoding: "utf8" })
  if (r.status !== 0) fail("moonfmt failed on the generated code:\n" + r.stdout + r.stderr)
  return readFileSync(file, "utf8")
}
const ffiOutFile = outFile.endsWith(".generated.mbt")
  ? outFile.replace(/\.generated\.mbt$/, "_ffi.generated.mbt")
  : outFile.replace(/\.mbt$/, "_ffi.mbt")
try {
  out.text = formatted(out.text)
  out.ffiText = formatted(out.ffiText)
} finally {
  rmSync(work, { recursive: true, force: true })
}
if (check) {
  const current = existsSync(outFile) ? readFileSync(outFile, "utf8") : ""
  const currentFfi = existsSync(ffiOutFile) ? readFileSync(ffiOutFile, "utf8") : ""
  if (current !== out.text) fail(outFile + " is out of date (run without --check)")
  if (currentFfi !== out.ffiText) fail(ffiOutFile + " is out of date (run without --check)")
  console.log("gen-mbt: " + outFile + " and " + ffiOutFile + " are up to date")
} else {
  writeFileSync(ffiOutFile, out.ffiText)
  writeFileSync(outFile, out.text)
  console.log("gen-mbt: " + outFile + " + " + ffiOutFile + " (" + out.summary + ")")
}

// ---- generate ------------------------------------------------------------------
function generate(sf) {
  class Unsupported extends Error {}
  const snake = (s) => s.replace(/([a-z0-9])([A-Z])/g, "$1_$2").toLowerCase()
  const entityName = (n) => (n.kind === K.Identifier ? n.text : entityName(n.left) + "." + n.right.text)
  const refName = (t) => (t?.kind === K.TypeReference ? entityName(t.typeName) : undefined)
  const reserved = new Set(["type", "match", "loop", "fn", "let", "mut", "if", "else", "for", "while", "in", "is", "as", "pub", "priv", "enum", "struct", "trait", "impl", "with", "raise", "try", "catch", "async", "test", "const", "return", "break", "continue", "guard", "defer", "self", "local", "resume", "declare", "extern", "module", "method"])
  const ident = (s) => (reserved.has(snake(s)) ? snake(s) + "_" : snake(s))

  const aliases = new Map()
  const interfaces = new Map()
  let service
  for (const st of sf.statements) {
    if (st.kind === K.TypeAliasDeclaration) aliases.set(st.name.text, st.type)
    if (st.kind === K.InterfaceDeclaration) {
      interfaces.set(st.name.text, st)
      if (st.name.text === serviceName) service = st
    }
    if (st.kind === K.VariableStatement) {
      for (const decl of st.declarationList.declarations) {
        if (decl.name.kind === K.Identifier && decl.name.text === serviceName + "_base") {
          const t = decl.type
          if (refName(t) === "Context.ServiceClass" && t.typeArguments?.[2]?.kind === K.TypeLiteral) {
            service = t.typeArguments[2]
          }
        }
      }
    }
  }
  if (!service) fail("no interface or ServiceClass " + serviceName + " in " + dtsFile)

  const externalTypes = new Set(["Js", "@ffi.Js", serviceName, ...opaque.values()])

  const flatten = (t) =>
    t.kind === K.ParenthesizedType
      ? flatten(t.type)
      : t.kind === K.UnionType
        ? [...t.types].flatMap(flatten)
        : [t]
  const isNullType = (p) =>
    p.kind === K.NullKeyword || (p.kind === K.LiteralType && p.literal?.kind === K.NullKeyword)
  // TypeScript type -> MoonBit type of a value that crosses as it is.
  function mbt(t, position) {
    switch (t.kind) {
      case K.StringKeyword: return "String"
      case K.BooleanKeyword: return "Bool"
      // A number given to JavaScript is an Int (Int? is not boxed, Double? is);
      // a number that comes back is whatever JavaScript made: a Double.
      case K.NumberKeyword: return position === "in" ? "Int" : "Double"
      case K.BigIntKeyword: return "Int64"
      case K.VoidKeyword: return "Unit"
      case K.LiteralType: if (t.literal.kind === K.StringLiteral) return "String"; break
      case K.UnionType: {
        const parts = flatten(t)
        if (parts.every((p) => p.kind === K.LiteralType && p.literal.kind === K.StringLiteral)) return "String"
        if (position === "in") {
          const names = new Set(parts.map((p) => (p.kind === K.NumberKeyword ? "number" : p.kind === K.StringKeyword ? "string" : refName(p))))
          if (names.size === 2 && names.has("number") && names.has("Date")) return "Double"
          if (names.size === 2 && names.has("string") && names.has("URL")) return "String"
        }
        throw new Unsupported("a union type")
      }
      case K.TypeReference: {
        const name = refName(t)
        if (name === "Uint8Array") return "Bytes"
        if (name === "ByteSize.Input" && position === "in") return "Int"
        if (name === "Brand.Branded" && t.typeArguments?.[0]) return mbt(t.typeArguments[0], position)
        if (name === "ReadonlyArray" || name === "Array") return "FixedArray[" + mbt(t.typeArguments[0], position) + "]"
        if (opaque.has(name)) return opaque.get(name)
        if (aliases.has(name)) return mbt(aliases.get(name), position)
        throw new Unsupported("the type " + name)
      }
    }
    throw new Unsupported("a " + K[t.kind] + " type")
  }
  // Strip `undefined` (and optionally `null` on output) from ANY union containing it (B9).
  const splitUndefined = (t, { stripNull = false } = {}) => {
    const parts = flatten(t)
    const rest = parts.filter((p) => p.kind !== K.UndefinedKeyword && !(stripNull && isNullType(p)))
    if (rest.length > 0 && rest.length < parts.length) {
      const inner = rest.length === 1 ? rest[0] : { kind: K.UnionType, types: rest }
      return { inner, optional: true }
    }
    return { inner: t, optional: false }
  }
  const defined = (t) => splitUndefined(t).inner

  // If `t` is an inline `{ ... }` or a local options interface whose fields are all optional, return its members.
  const optionMembers = (t) => {
    if (t.kind === K.TypeLiteral) return t.members
    const name = refName(t)
    if (name && interfaces.has(name) && name !== serviceName && !opaque.has(name)) {
      const iface = interfaces.get(name)
      if (iface.members.every((m) => m.kind === K.PropertySignature && Boolean(m.postfixToken ?? m.questionToken))) {
        return iface.members
      }
    }
    return undefined
  }

  const docLinesForMember = (member, name, tsSigText) => {
    const srcMeta = srcDocs.memberDocs.get(name)
    const fallbackLead = typeof sf.text === "string" ? sf.text.slice(member.pos, member.name.pos) : ""
    const fallbackBody = /\/\*\*([\s\S]*?)\*\//.exec(fallbackLead)?.[1] ?? ""
    const fallbackSummary = fallbackBody
      .split("\n")
      .map((l) => l.replace(/^\s*\* ?/, "").trim())
      .filter((l) => l && !l.startsWith("@") && !l.startsWith("**"))[0] ?? ""
    const bodyLines = srcMeta?.docBody?.length
      ? srcMeta.docBody
      : fallbackSummary
        ? [fallbackSummary]
        : []
    const lines = []
    for (const l of bodyLines) lines.push(l ? "/// " + l : "///")
    if (bodyLines.length > 0) lines.push("///")
    lines.push("/// - **Upstream**: `" + specifier + "." + serviceName + "." + name + "`")
    if (tsSigText) lines.push("/// - **TS Signature**: `" + tsSigText.replace(/\s+/g, " ").trim() + "`")
    lines.push("/// - **API Docs**: " + upMeta.apiBaseUrl + "#" + serviceName)
    const lineNum = srcMeta?.sourceLine
    if (upMeta.sourceBaseUrl) {
      lines.push("/// - **Source**: " + upMeta.sourceBaseUrl + (lineNum ? "#L" + lineNum : ""))
    }
    return lines.join("\n")
  }
  const sourceOrder = (name) => srcDocs.memberDocs.get(name)?.sourceLine ?? 999999

  const resolveScope = (r) => {
    if (!r || r.kind === K.NeverKeyword) return { bound: "R", useBound: "" }
    if (refName(r) !== "Scope" && refName(r) !== "Scope.Scope") {
      throw new Unsupported("requires " + (refName(r) ?? K[r.kind]))
    }
    return {
      bound: "R : @Effect.HasScope",
      useBound: "let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap\n  ",
    }
  }

  const resolveError = (e) => {
    if (!e || e.kind === K.NeverKeyword) return undefined
    const name = refName(e)
    if (name && errors.has(name)) return errors.get(name)
    throw new Unsupported("fails with " + (name ?? K[e.kind]) + " (no --error for it)")
  }

  const ffiBlocks = []
  const pubBlocks = []
  const skipped = []
  const liftHelpers = new Map()
  let count = 0

  const ensureOptBoolHelper = () => {
    if (!liftHelpers.has("opt_bool_js")) {
      liftHelpers.set(
        "opt_bool_js",
        "fn opt_bool_js(v : Bool?) -> @ffi.Js {\n  " + marshalOptBoolIn("v", { varName: "b" }) + "\n}",
      )
    }
    return "opt_bool_js"
  }

  const assertExternParamAllowed = (externType, where) => {
    const res = classifyExternType(externType, {
      position: "param",
      externalTypes,
      strictExternalOption: true,
    })
    if (!res.allowed) {
      fail("forbidden extern param type `" + externType + "` in " + where + ": " + res.reason)
    }
  }

  // Marshal an input parameter according to `scripts/abi.mjs` so forbidden types
  // (`Bool?`, boxed options, raw `Int64`/`UInt`, etc.) never appear in `extern "js"`.
  const marshalParam = (varName, baseType, isOptional, where) => {
    let externType
    let callExpr
    if (isOptional) {
      if (baseType === "Bool") {
        externType = "@ffi.Js"
        callExpr = ensureOptBoolHelper() + "(" + varName + ")"
      } else if (baseType === "Int64") {
        externType = "@ffi.Js"
        callExpr = marshalOptIn(varName, marshalInt64In)
      } else if (baseType === "UInt") {
        externType = "@ffi.Js"
        callExpr = marshalOptIn(varName, marshalUIntIn)
      } else if (optionalParamNeedsJsMarshal(baseType)) {
        externType = "@ffi.Js"
        callExpr = marshalOptIn(varName)
      } else {
        externType = baseType + "?"
        callExpr = varName
      }
    } else if (baseType === "Int64") {
      externType = "@ffi.Js"
      callExpr = marshalInt64In(varName)
    } else if (baseType === "UInt") {
      externType = "@ffi.Js"
      callExpr = marshalUIntIn(varName)
    } else {
      externType = baseType
      callExpr = varName
    }
    assertExternParamAllowed(externType, where)
    return { externType, callExpr }
  }

  const needsChannelDecode = (baseType) =>
    baseType === "Int" || baseType === "Int32" || baseType.startsWith("Array[")

  const decodeValueExpr = (baseType, jsExpr) => {
    if (baseType === "Int" || baseType === "Int32") return unmarshalInt32Out(jsExpr)
    if (baseType === "Bool") return unmarshalBoolOut(jsExpr)
    if (baseType.startsWith("Array[")) return unmarshalArrayOut(jsExpr)
    return jsExpr + ".cast()"
  }

  const decodeOptExpr = (baseType, jsExpr) => {
    if (baseType === "Bool") return unmarshalOptBoolOut(jsExpr)
    return unmarshalOptOut(jsExpr, (v) => decodeValueExpr(baseType, v))
  }

  const orderedMembers = [...service.members]
    .filter((m) => (m.kind === K.PropertySignature || m.kind === K.MethodSignature) && m.name.kind === K.Identifier)
    .sort((a, b) => sourceOrder(a.name.text) - sourceOrder(b.name.text))

  for (const member of orderedMembers) {
    const name = member.name.text
    try {
      let paramNodes = []
      let ret
      let isGetter = false
      if (member.kind === K.MethodSignature) {
        paramNodes = member.parameters
        ret = member.type
      } else if (member.type?.kind === K.FunctionType) {
        paramNodes = member.type.parameters
        ret = member.type.type
      } else {
        ret = member.type
        isGetter = true
      }
      if (!ret) throw new Unsupported("untyped member")

      // parameters: positional / rest ones, plus trailing options keys
      const extern = [] // { js, type }
      const params = [] // MoonBit parameter declarations
      const args = [] // JavaScript argument expressions
      const call = [] // what the method passes to the extern
      for (const p of paramNodes) {
        const pname = p.name.text
        if (p.dotDotDotToken) {
          const arrName = refName(p.type)
          if ((arrName !== "ReadonlyArray" && arrName !== "Array") || !p.type.typeArguments?.[0]) {
            throw new Unsupported("a non-array rest parameter")
          }
          const elemType = mbt(p.type.typeArguments[0], "in")
          const varName = ident(pname)
          if (elemType === "Int64") {
            assertExternParamAllowed("FixedArray[@ffi.Js]", name + "." + pname)
            extern.push({ js: pname, type: "FixedArray[@ffi.Js]" })
            call.push("FixedArray::makei(" + varName + ".length(), fn(_i) { " + marshalInt64In(varName + "[_i]") + " })")
          } else if (elemType === "UInt") {
            assertExternParamAllowed("FixedArray[@ffi.Js]", name + "." + pname)
            extern.push({ js: pname, type: "FixedArray[@ffi.Js]" })
            call.push("FixedArray::makei(" + varName + ".length(), fn(_i) { " + marshalUIntIn(varName + "[_i]") + " })")
          } else {
            const fixedType = "FixedArray[" + elemType + "]"
            assertExternParamAllowed(fixedType, name + "." + pname)
            extern.push({ js: pname, type: fixedType })
            call.push("FixedArray::from_array(" + varName + ")")
          }
          params.push(varName + " : Array[" + elemType + "]")
          args.push("..." + pname)
          continue
        }
        const { inner: type, optional: typeOpt } = splitUndefined(p.type)
        const optMembers = optionMembers(type)
        if (optMembers) {
          const keys = []
          for (const prop of optMembers) {
            if (prop.kind !== K.PropertySignature || !(prop.postfixToken ?? prop.questionToken)) {
              throw new Unsupported("an options object with a required key")
            }
            const kname = prop.name.text
            let ktype
            try {
              ktype = mbt(defined(prop.type), "in")
            } catch (e) {
              if (e instanceof Unsupported) continue
              throw e
            }
            if (ktype !== "Bool" && ktype !== "Int" && ktype !== "String") continue
            const varName = ident(kname)
            const { externType, callExpr } = marshalParam(varName, ktype, true, name + "." + kname)
            extern.push({ js: kname, type: externType })
            params.push(varName + "? : " + ktype)
            call.push(callExpr)
            keys.push(kname)
          }
          if (keys.length > 0) args.push("{ " + keys.join(", ") + " }")
        } else {
          const ptype = mbt(type, "in")
          const varName = ident(pname)
          const isOpt = Boolean(p.questionToken || typeOpt)
          if (isOpt) {
            if (ptype !== "Bool" && ptype !== "Int" && ptype !== "String") {
              throw new Unsupported("an optional " + ptype + " parameter")
            }
            const { externType, callExpr } = marshalParam(varName, ptype, true, name + "." + pname)
            extern.push({ js: pname, type: externType })
            params.push(varName + "? : " + ptype)
            call.push(callExpr)
          } else {
            const { externType, callExpr } = marshalParam(varName, ptype, false, name + "." + pname)
            extern.push({ js: pname, type: externType })
            params.push(varName + " : " + ptype)
            call.push(callExpr)
          }
          args.push(pname)
        }
      }

      const ffi = "ffi_" + snake(name)
      const tsNodeText = (node) =>
        typeof sf.text === "string" && node ? sf.text.slice(node.pos, node.end).replace(/\s+/g, " ").trim() : ""
      const tsSigText = isGetter
        ? name + ": " + tsNodeText(ret)
        : name + "(" + paramNodes.map((p) => tsNodeText(p)).join(", ") + "): " + tsNodeText(ret)
      const memberDoc = docLinesForMember(member, name, tsSigText)
      const jsExpr = isGetter ? "service." + name : "service." + name + "(" + args.join(", ") + ")"
      const externDecl =
        "extern \"js\" fn " + ffi + "(service : @ffi.Js" + extern.map((x) => ", " + ident(x.js) + " : " + x.type).join("") + ") -> @ffi.Js =\n  #| (service" + extern.map((x) => ", " + x.js).join("") + ") => " + jsExpr
      const ffiCall = ffi + "(@ffi.js(self)" + call.map((c) => ", " + c).join("") + ")"
      const retRef = refName(ret)

      if (retRef === "Effect.Effect" || retRef === "Effect") {
        const [a, e, r] = ret.typeArguments ?? []
        const errInfo = resolveError(e)
        const { bound, useBound } = resolveScope(r)
        const { inner: aInner, optional: aOpt } = a ? splitUndefined(a, { stripNull: true }) : { inner: undefined, optional: false }
        const baseResult = aInner ? mbt(aInner, "out") : "Unit"
        const result = aOpt ? baseResult + "?" : baseResult
        const typeParams = errInfo ? "[" + bound + "]" : "[E, " + bound + "]"
        const errOut = errInfo ? errInfo.mbtType : "E"
        let bodyExpr
        if (aOpt) {
          const decoded = baseResult === "Bool"
            ? "if @ffi.ffi_is_nullish(v) { None } else { Some(@ffi.ffi_to_bool(v)) }"
            : "if @ffi.ffi_is_nullish(v) { None } else { Some(" + decodeValueExpr(baseResult, "v") + ") }"
          const mapped = "@ffi.ffi_map(" + ffiCall + ", fn(v) {\n    let o : " + baseResult + "? = " + decoded + "\n    @ffi.js(o)\n  })"
          if (errInfo) {
            const h = ensureLift(errInfo)
            bodyExpr = h.lift + "(" + mapped + ")"
          } else {
            bodyExpr = "@Effect.unsafe_from_js(" + mapped + ")"
          }
        } else if (needsChannelDecode(baseResult)) {
          const mapped = "@ffi.ffi_map(" + ffiCall + ", fn(v) { @ffi.js(" + decodeValueExpr(baseResult, "v") + ") })"
          if (errInfo) {
            const h = ensureLift(errInfo)
            bodyExpr = h.lift + "(" + mapped + ")"
          } else {
            bodyExpr = "@Effect.unsafe_from_js(" + mapped + ")"
          }
        } else if (errInfo) {
          const h = ensureLift(errInfo)
          bodyExpr = (result === "Unit" ? h.liftUnit : h.lift) + "(" + ffiCall + ")"
        } else if (result === "Unit") {
          liftHelpers.set("lift_infallible_unit", "fn[E, R] lift_infallible_unit(effect : @ffi.Js) -> @Effect.Effect[Unit, E, R] {\n  @Effect.unsafe_from_js(@ffi.ffi_map(effect, fn(_) { @ffi.js(()) }))\n}")
          bodyExpr = "lift_infallible_unit(" + ffiCall + ")"
        } else {
          liftHelpers.set("lift_infallible", "fn[A, E, R] lift_infallible(effect : @ffi.Js) -> @Effect.Effect[A, E, R] {\n  @Effect.unsafe_from_js(effect)\n}")
          bodyExpr = "lift_infallible(" + ffiCall + ")"
        }
        ffiBlocks.push(externDecl)
        pubBlocks.push(
          memberDoc + "\npub fn" + typeParams + " " + serviceName + "::" + ident(name) + "(self : " + serviceName + params.map((p) => ", " + p).join("") + ") -> @Effect.Effect[" + result + ", " + errOut + ", R] {\n  " + useBound + bodyExpr + "\n}",
        )
      } else if (retRef === "Stream.Stream" || retRef === "Stream") {
        const [a, e, r] = ret.typeArguments ?? []
        const errInfo = resolveError(e)
        const { bound, useBound } = resolveScope(r)
        const { inner: aInner, optional: aOpt } = a ? splitUndefined(a, { stripNull: true }) : { inner: undefined, optional: false }
        const baseResult = aInner ? mbt(aInner, "out") : "Unit"
        const result = aOpt ? baseResult + "?" : baseResult
        const typeParams = errInfo ? "[" + bound + "]" : "[E, " + bound + "]"
        const errOut = errInfo ? errInfo.mbtType : "E"
        let rawStream = ffiCall
        if (aOpt) {
          const decoded = baseResult === "Bool"
            ? "if @ffi.ffi_is_nullish(v) { None } else { Some(@ffi.ffi_to_bool(v)) }"
            : "if @ffi.ffi_is_nullish(v) { None } else { Some(" + decodeValueExpr(baseResult, "v") + ") }"
          rawStream = "@ffi.ffi_stream_map(" + rawStream + ", fn(v) {\n    let o : " + baseResult + "? = " + decoded + "\n    @ffi.js(o)\n  })"
        } else if (needsChannelDecode(baseResult)) {
          rawStream = "@ffi.ffi_stream_map(" + rawStream + ", fn(v) { @ffi.js(" + decodeValueExpr(baseResult, "v") + ") })"
        }
        let bodyExpr
        if (errInfo) {
          const suffix = errors.size > 1 ? "_" + snake(errInfo.decodeFn) : ""
          const fnName = "lift_stream" + suffix
          liftHelpers.set(fnName, "fn[A, R] " + fnName + "(stream : @ffi.Js) -> @Stream.Stream[A, " + errInfo.mbtType + ", R] {\n  @Stream.unsafe_from_js(@ffi.ffi_stream_map_error(stream, " + errInfo.decodeFn + "))\n}")
          bodyExpr = fnName + "(" + rawStream + ")"
        } else {
          bodyExpr = "@Stream.unsafe_from_js(" + rawStream + ")"
        }
        ffiBlocks.push(externDecl)
        pubBlocks.push(
          memberDoc + "\npub fn" + typeParams + " " + serviceName + "::" + ident(name) + "(self : " + serviceName + params.map((p) => ", " + p).join("") + ") -> @Stream.Stream[" + result + ", " + errOut + ", R] {\n  " + useBound + bodyExpr + "\n}",
        )
      } else if (retRef === "Sink.Sink" || retRef === "Sink") {
        const [a, input, , e, r] = ret.typeArguments ?? []
        const errInfo = resolveError(e)
        const { bound, useBound } = resolveScope(r)
        const { inner: aInner, optional: aOpt } = a ? splitUndefined(a, { stripNull: true }) : { inner: undefined, optional: false }
        const baseResult = aInner ? mbt(aInner, "out") : "Unit"
        const result = aOpt ? baseResult + "?" : baseResult
        const inType = input ? mbt(input, "in") : "Unit"
        const typeParams = errInfo ? "[" + bound + "]" : "[E, " + bound + "]"
        const errOut = errInfo ? errInfo.mbtType : "E"
        let rawSink = ffiCall
        if (aOpt) {
          const decoded = baseResult === "Bool"
            ? "if @ffi.ffi_is_nullish(v) { None } else { Some(@ffi.ffi_to_bool(v)) }"
            : "if @ffi.ffi_is_nullish(v) { None } else { Some(" + decodeValueExpr(baseResult, "v") + ") }"
          rawSink = "@ffi.ffi_sink_map(" + rawSink + ", fn(v) {\n    let o : " + baseResult + "? = " + decoded + "\n    @ffi.js(o)\n  })"
        } else if (result === "Unit") {
          rawSink = "@ffi.ffi_sink_map(" + rawSink + ", fn(_) { @ffi.js(()) })"
        } else if (needsChannelDecode(baseResult)) {
          rawSink = "@ffi.ffi_sink_map(" + rawSink + ", fn(v) { @ffi.js(" + decodeValueExpr(baseResult, "v") + ") })"
        }
        if (errInfo) {
          rawSink = "@ffi.ffi_sink_map_error(" + rawSink + ", " + errInfo.decodeFn + ")"
        }
        const bodyExpr = "@Stream.unsafe_sink_from_js(" + rawSink + ")"
        ffiBlocks.push(externDecl)
        pubBlocks.push(
          memberDoc + "\npub fn" + typeParams + " " + serviceName + "::" + ident(name) + "(self : " + serviceName + params.map((p) => ", " + p).join("") + ") -> @Stream.Sink[" + result + ", " + inType + ", " + errOut + ", R] {\n  " + useBound + bodyExpr + "\n}",
        )
      } else if (retRef === "Option.Option" || retRef === "Option") {
        const inner = mbt(ret.typeArguments[0], "out")
        const bodyExpr = unmarshalEffectOptionOut(ffiCall, (v) => decodeValueExpr(inner, v), { varName: "o" })
        ffiBlocks.push(externDecl)
        pubBlocks.push(
          memberDoc + "\npub fn " + serviceName + "::" + ident(name) + "(self : " + serviceName + params.map((p) => ", " + p).join("") + ") -> " + inner + "? {\n  " + bodyExpr + "\n}",
        )
      } else {
        const { inner: retInner, optional: retOpt } = splitUndefined(ret, { stripNull: true })
        const baseResult = mbt(retInner, "out")
        const result = retOpt ? baseResult + "?" : baseResult
        const bodyExpr = retOpt
          ? decodeOptExpr(baseResult, ffiCall)
          : baseResult === "Unit"
            ? "ignore(" + ffiCall + ")"
            : decodeValueExpr(baseResult, ffiCall)
        ffiBlocks.push(externDecl)
        pubBlocks.push(
          memberDoc + "\npub fn " + serviceName + "::" + ident(name) + "(self : " + serviceName + params.map((p) => ", " + p).join("") + ") -> " + result + " {\n  " + bodyExpr + "\n}",
        )
      }
      count++
    } catch (error) {
      if (!(error instanceof Unsupported)) throw error
      skipped.push(name + ": " + error.message)
    }
  }

  function ensureLift(errInfo) {
    const suffix = errors.size > 1 ? "_" + snake(errInfo.decodeFn) : ""
    const lift = "lift" + suffix
    const liftUnit = "lift_unit" + suffix
    if (!liftHelpers.has(lift)) {
      liftHelpers.set(lift, "fn[A, R] " + lift + "(effect : @ffi.Js) -> @Effect.Effect[A, " + errInfo.mbtType + ", R] {\n  @Effect.unsafe_from_js(@ffi.ffi_map_error(effect, " + errInfo.decodeFn + "))\n}")
    }
    if (!liftHelpers.has(liftUnit)) {
      liftHelpers.set(liftUnit, "fn[R] " + liftUnit + "(effect : @ffi.Js) -> @Effect.Effect[Unit, " + errInfo.mbtType + ", R] {\n  " + lift + "(@ffi.ffi_map(effect, fn(_) { @ffi.js(()) }))\n}")
    }
    return { lift, liftUnit }
  }

  const cap = snake(serviceName) + "_cap"
  const svcMeta = srcDocs.topExports.get(serviceName)
  const svcLine = svcMeta?.sourceLine
  const svcSrc = upMeta.sourceBaseUrl ? (svcLine ? upMeta.sourceBaseUrl + "#L" + svcLine : upMeta.sourceBaseUrl) : ""
  const svcDoc =
    "/// `" + serviceName + "` of `" + specifier + "`: the service value. Its methods are below.\n" +
    "///\n" +
    "/// - **Upstream**: `" + specifier + "." + serviceName + "`\n" +
    "/// - **API Docs**: " + upMeta.apiBaseUrl + "#" + serviceName + "\n" +
    (svcSrc ? "/// - **Source**: " + svcSrc + "\n" : "")
  const fnGetterName = snake(serviceName)
  const getterDoc =
    "/// The " + serviceName + " of the environment.\n" +
    "///\n" +
    "/// - **Upstream**: `" + specifier + "." + serviceName + "`\n" +
    "/// - **API Docs**: " + upMeta.apiBaseUrl + "#" + serviceName + "\n" +
    (svcSrc ? "/// - **Source**: " + svcSrc + "\n" : "")
  const localOpaque = [...new Set(opaque.values())].filter((n) => !n.includes(".") && !n.startsWith("@"))
  const head = [
    svcDoc + "#external\npub type " + serviceName,
    "/// The key is found by its id (" + "\x60" + key + "\x60" + "), read from the module when this file was generated.\npub impl @Effect.ServiceTag for " + serviceName + " with fn service_id() {\n  \"" + key + "\"\n}",
    "pub extend " + serviceName + " with @Effect.ServiceTag::{service_id}",
    "pub(open) trait Has" + serviceName + " {\n  fn " + cap + "(Self) -> @Effect.Provided[" + serviceName + "]\n}",
    "pub impl Has" + serviceName + " for @Effect.Provided[" + serviceName + "] with fn " + cap + "(self) {\n  self\n}",
    getterDoc + "pub fn[E, R : Has" + serviceName + "] " + fnGetterName + "() -> @Effect.Effect[" + serviceName + ", E, R] {\n  @Effect.service(Has" + serviceName + "::" + cap + ")\n}",
    ...localOpaque.map((name) => "/// Wrapped by hand in this package.\n///\n/// - **Extension**: Opaque JS type handle for `" + specifier + "`.\n#external\npub type " + name),
    ...liftHelpers.values(),
  ]
  const used = pubBlocks.join("\n")
  const helpers = head.filter((b) => {
    const m = /^fn(?:\[.*?\])? ((?:lift|opt_)\w*)\(/.exec(b)
    if (!m) return true
    return new RegExp("\\b" + m[1] + "\\(").test(used + head.join("\n").replace(b, ""))
  })
  const note = skipped.length ? "// Not generated (" + skipped.length + "):\n" + skipped.map((s) => "//   " + s).join("\n") + "\n\n" : ""
  const header = "// Generated by scripts/gen-mbt.mjs from " + specifier + " (.d.ts for the types, src/*.ts for order/docs, .js for the service id). Do not edit.\n//\n"
  const text = header + note + [...helpers, ...pubBlocks].map((b) => "///|\n" + b + "\n").join("\n")
  const ffiText = "// Generated FFI declarations by scripts/gen-mbt.mjs from " + specifier + ". Do not edit.\n\n" + ffiBlocks.map((b) => "///|\n" + b + "\n").join("\n")
  return { text, ffiText, summary: count + " method(s) of " + serviceName + ", " + skipped.length + " skipped", skipped }
}

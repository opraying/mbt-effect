#!/usr/bin/env node
// Effect module -> MoonBit bindings (.d.ts + .js -> .mbt). Nothing else is
// written: no TypeScript, no JavaScript glue.
//
// Input is a module specifier of an installed package ("effect/FileSystem").
//   - its .d.ts gives the members of a service interface: parameters, option
//     objects, and the A / E / R of each returned Effect;
//   - its .js is loaded to read the id of the service key (so the generated
//     ServiceTag finds the same key) without importing any constant at run time.
//
// Output: one .mbt file with
//   - "#external pub type <Service>", its ServiceTag (by id), the capability
//     trait Has<Service> and the accessor <service>();
//   - one method per member that can be typed, calling the member on the
//     service value through an inline extern;
//   - a list of the members that were skipped, and why.
//
// The error type is not generated: "--error <TsName>=<decode_fn>" names a
// hand-written "fn <decode_fn>(@ffi.Js) -> @ffi.Js" of the package, which
// turns the JavaScript failure into the MoonBit suberror called <TsName>.
// "--opaque <TsName>=<MbtName>" declares a type the package wraps by hand.
//
// Usage:
//   gen-mbt.mjs <module-specifier> <out.generated.mbt> --service <Interface>
//               [--error <TsName>=<decode_fn>] [--opaque <TsName>=<MbtName>]... [--check]
import { spawnSync } from "node:child_process"
import { existsSync, mkdtempSync, readFileSync, rmSync, writeFileSync } from "node:fs"
import { tmpdir } from "node:os"
import { join } from "node:path"
import { fileURLToPath, pathToFileURL } from "node:url"
import * as ast from "typescript/unstable/ast"
import { API } from "typescript/unstable/sync"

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
  console.error("usage: gen-mbt.mjs <module-specifier> <out.generated.mbt> --service <Interface> [--error <TsName>=<decode_fn>] [--opaque <TsName>=<MbtName>]... [--check]")
  process.exit(2)
}
const pair = (s) => {
  const at = s.indexOf("=")
  if (at < 0) fail("expected <TsName>=<name>, got " + s)
  return [s.slice(0, at), s.slice(at + 1)]
}
const errorSpec = flag("--error").map(pair)[0]
const opaque = new Map(flag("--opaque").map(pair))

// ---- the two inputs ------------------------------------------------------------
// Resolved from the working directory (the module that depends on the package).
const jsFile = fileURLToPath(import.meta.resolve(specifier, pathToFileURL(join(process.cwd(), "package.json"))))
const dtsFile = jsFile.replace(/\.js$/, ".d.ts")
if (!existsSync(dtsFile)) fail("no declaration file next to " + jsFile)
const runtime = await import(pathToFileURL(jsFile).href)
const key = runtime[serviceName]?.key
if (typeof key !== "string") fail(specifier + " does not export a service key called " + serviceName + " (no string .key)")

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
try {
  out.text = formatted(out.text)
} finally {
  rmSync(work, { recursive: true, force: true })
}
if (check) {
  const current = existsSync(outFile) ? readFileSync(outFile, "utf8") : ""
  if (current !== out.text) fail(outFile + " is out of date (run without --check)")
  console.log("gen-mbt: " + outFile + " is up to date")
} else {
  writeFileSync(outFile, out.text)
  console.log("gen-mbt: " + outFile + " (" + out.summary + ")")
}

// ---- generate ------------------------------------------------------------------
function generate(sf) {
  class Unsupported extends Error {}
  const snake = (s) => s.replace(/([a-z0-9])([A-Z])/g, "$1_$2").toLowerCase()
  const entityName = (n) => (n.kind === K.Identifier ? n.text : entityName(n.left) + "." + n.right.text)
  const refName = (t) => (t?.kind === K.TypeReference ? entityName(t.typeName) : undefined)
  const reserved = new Set(["type", "match", "loop", "fn", "let", "mut", "if", "else", "for", "while", "in", "is", "as", "pub", "priv", "enum", "struct", "trait", "impl", "with", "raise", "try", "catch", "async", "test", "const", "return", "break", "continue", "guard", "self", "local", "resume", "declare", "extern", "module", "method"])
  const ident = (s) => (reserved.has(snake(s)) ? snake(s) + "_" : snake(s))

  const aliases = new Map()
  let service
  for (const st of sf.statements) {
    if (st.kind === K.TypeAliasDeclaration) aliases.set(st.name.text, st.type)
    if (st.kind === K.InterfaceDeclaration && st.name.text === serviceName) service = st
  }
  if (!service) fail("no interface " + serviceName + " in " + dtsFile)

  const flatten = (t) => (t.kind === K.UnionType ? [...t.types].flatMap(flatten) : [t])
  // TypeScript type -> MoonBit type of a value that crosses as it is.
  function mbt(t, position) {
    switch (t.kind) {
      case K.StringKeyword: return "String"
      case K.BooleanKeyword: return "Bool"
      // A number given to JavaScript is an Int (Int? is not boxed, Double? is);
      // a number that comes back is whatever JavaScript made: a Double.
      case K.NumberKeyword: return position === "in" ? "Int" : "Double"
      case K.VoidKeyword: return "Unit"
      case K.LiteralType: if (t.literal.kind === K.StringLiteral) return "String"; break
      case K.UnionType: {
        const parts = flatten(t)
        if (parts.every((p) => p.kind === K.LiteralType && p.literal.kind === K.StringLiteral)) return "String"
        throw new Unsupported("a union type")
      }
      case K.TypeReference: {
        const name = refName(t)
        if (name === "Uint8Array") return "Bytes"
        if (name === "ReadonlyArray" || name === "Array") return "FixedArray[" + mbt(t.typeArguments[0], position) + "]"
        if (opaque.has(name)) return opaque.get(name)
        if (aliases.has(name)) return mbt(aliases.get(name), position)
        throw new Unsupported("the type " + name)
      }
    }
    throw new Unsupported("a " + K[t.kind] + " type")
  }
  // "T | undefined" -> T
  const defined = (t) => {
    const rest = flatten(t).filter((p) => p.kind !== K.UndefinedKeyword)
    return rest.length === 1 ? rest[0] : t
  }
  const doc = (member) => {
    const lead = typeof sf.text === "string" ? sf.text.slice(member.pos, member.name.pos) : ""
    const body = /\/\*\*([\s\S]*?)\*\//.exec(lead)?.[1] ?? ""
    const lines = body.split("\n").map((l) => l.replace(/^\s*\* ?/, "").trim())
    const first = []
    for (const l of lines) {
      if (!l && first.length) break
      if (l.startsWith("@") || l.startsWith("**")) break
      if (l) first.push(l)
    }
    return first.join(" ")
  }

  const blocks = []
  const skipped = []
  let count = 0
  const errorType = errorSpec?.[0]
  for (const member of service.members) {
    if (member.kind !== K.PropertySignature || member.name.kind !== K.Identifier) continue
    const name = member.name.text
    try {
      const fnType = member.type
      if (fnType?.kind !== K.FunctionType) throw new Unsupported("not a function")
      const ret = fnType.type
      if (refName(ret) !== "Effect.Effect") throw new Unsupported("returns " + (refName(ret) ?? K[ret.kind]) + ", not an Effect")
      const [a, e, r] = ret.typeArguments ?? []
      if (e && e.kind !== K.NeverKeyword && refName(e) !== errorType) throw new Unsupported("fails with " + (refName(e) ?? K[e.kind]) + " (no --error for it)")
      let bound = "R"
      let useBound = ""
      if (r && r.kind !== K.NeverKeyword) {
        if (refName(r) !== "Scope" && refName(r) !== "Scope.Scope") throw new Unsupported("requires " + (refName(r) ?? K[r.kind]))
        bound = "R : @Effect.HasScope"
        // The bound is the whole point (a missing "scoped" is a compile error); this line uses it.
        useBound = "let _cap : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap\n  "
      }
      const result = mbt(a, "out")
      // parameters: positional ones, then the keys of a trailing options object
      const extern = [] // { js, type }
      const params = [] // MoonBit parameter declarations
      const args = [] // JavaScript argument expressions
      const call = [] // what the method passes to the extern
      for (const p of fnType.parameters) {
        const pname = p.name.text
        const type = defined(p.type)
        if (type.kind === K.TypeLiteral) {
          const keys = []
          for (const prop of type.members) {
            // TypeScript 7: the "?" of a property is its postfixToken, of a parameter its questionToken.
            if (prop.kind !== K.PropertySignature || !(prop.postfixToken ?? prop.questionToken)) throw new Unsupported("an options object with a required key")
            const kname = prop.name.text
            const ktype = mbt(defined(prop.type), "in")
            extern.push({ js: kname, type: ktype + "?" })
            params.push(ident(kname) + "? : " + ktype)
            call.push(ident(kname))
            keys.push(kname)
          }
          args.push("{ " + keys.join(", ") + " }")
        } else {
          const ptype = mbt(type, "in")
          if (p.questionToken) {
            extern.push({ js: pname, type: ptype + "?" })
            params.push(ident(pname) + "? : " + ptype)
          } else {
            extern.push({ js: pname, type: ptype })
            params.push(ident(pname) + " : " + ptype)
          }
          call.push(ident(pname))
          args.push(pname)
        }
      }
      const ffi = "ffi_" + snake(name)
      const summary = doc(member)
      const eType = e && e.kind !== K.NeverKeyword ? errorType : undefined
      const typeParams = eType ? "[" + bound + "]" : "[E, " + bound + "]"
      const lift = (eType ? "lift" : "lift_infallible") + (result === "Unit" ? "_unit" : "")
      blocks.push(
        "extern \"js\" fn " + ffi + "(service : @ffi.Js" + extern.map((x) => ", " + ident(x.js) + " : " + x.type).join("") + ") -> @ffi.Js =\n  #| (service" + extern.map((x) => ", " + x.js).join("") + ") => service." + name + "(" + args.join(", ") + ")",
        "/// " + "\x60" + serviceName + "." + name + "\x60" + (summary ? ": " + summary : "") + "\npub fn" + typeParams + " " + serviceName + "::" + ident(name) + "(self : " + serviceName + params.map((p) => ", " + p).join("") + ") -> @Effect.Effect[" + result + ", " + (eType ?? "E") + ", R] {\n  " + useBound + lift + "(" + ffi + "(@ffi.js(self)" + call.map((c) => ", " + c).join("") + "))\n}",
      )
      count++
    } catch (error) {
      if (!(error instanceof Unsupported)) throw error
      skipped.push(name + ": " + error.message)
    }
  }

  const cap = snake(serviceName) + "_cap"
  const head = [
    "/// " + "\x60" + serviceName + "\x60" + " of " + "\x60" + specifier + "\x60" + ": the service value. Its methods are below.\n#external\npub type " + serviceName,
    "/// The key is found by its id (" + "\x60" + key + "\x60" + "), read from the module when this file was generated.\npub impl @Effect.ServiceTag for " + serviceName + " with fn service_id() {\n  \"" + key + "\"\n}",
    "pub extend " + serviceName + " with @Effect.ServiceTag::{service_id}",
    "pub(open) trait Has" + serviceName + " {\n  fn " + cap + "(Self) -> @Effect.Provided[" + serviceName + "]\n}",
    "/// The " + serviceName + " of the environment.\npub fn[E, R : Has" + serviceName + "] " + snake(serviceName) + "() -> @Effect.Effect[" + serviceName + ", E, R] {\n  @Effect.service(Has" + serviceName + "::" + cap + ")\n}",
    ...[...opaque.values()].map((name) => "/// Wrapped by hand in this package.\n#external\npub type " + name),
    ...(errorSpec
      ? [
        "fn[A, R] lift(effect : @ffi.Js) -> @Effect.Effect[A, " + errorType + ", R] {\n  @Effect.unsafe_from_js(@ffi.ffi_map_error(effect, " + errorSpec[1] + "))\n}",
        "fn[R] lift_unit(effect : @ffi.Js) -> @Effect.Effect[Unit, " + errorType + ", R] {\n  lift(@ffi.ffi_map(effect, fn(_) { @ffi.js(()) }))\n}",
      ]
      : []),
  ]
  const used = blocks.join("\n")
  const helpers = head.filter((b) => !/^fn(\[.*?\])? (lift\w*)\(/.test(b) || new RegExp("\\b" + /^fn(\[.*?\])? (lift\w*)\(/.exec(b)[2] + "\\(").test(used + head.join("\n").replace(b, "")))
  const note = skipped.length ? "// Not generated (" + skipped.length + "):\n" + skipped.map((s) => "//   " + s).join("\n") + "\n\n" : ""
  const text = "// Generated by scripts/gen-mbt.mjs from " + specifier + " (.d.ts for the types, .js for the service id). Do not edit.\n//\n" + note + [...helpers, ...blocks].map((b) => "///|\n" + b + "\n").join("\n")
  return { text, summary: count + " method(s) of " + serviceName + ", " + skipped.length + " skipped", skipped }
}
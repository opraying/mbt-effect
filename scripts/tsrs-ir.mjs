#!/usr/bin/env node
// Whole-ecosystem TypeScript Semantic IR extractor powered by `tsrs` (`tsrs@7.1.0-beta.tsrs4`).
//
// Extracts exports, call signatures, overloads (picking data-first), Effect v4 channels
// (`Effect<A,E,R>`, `Stream<A,E,R>`, `Sink<A,In,L,E,R>`, `Layer<ROut,E,RIn>`, `Schedule`,
// `Schema.Codec`, `Context.Service` + properties, `Context.Reference`), JSDoc summaries,
// and static ESM/Context.Service keys from `node_modules/effect` (all 435 modules) and all
// `@effect/*` packages without importing peer-dependent `.js` files at build time.
//
// Usage:
//   import { loadTsrsIR } from "./tsrs-ir.mjs"
//   node scripts/tsrs-ir.mjs [--refresh] [filter...]
import { createHash } from "node:crypto"
import { existsSync, mkdirSync, mkdtempSync, readdirSync, readFileSync, rmSync, statSync, writeFileSync } from "node:fs"
import { tmpdir } from "node:os"
import { dirname, join, resolve } from "node:path"
import { fileURLToPath } from "node:url"

const IR_SCHEMA_VERSION = 1
const CACHE_PATH = "_build/tsrs-ir.json"

function walkDistFiles(distDir, rel = "", includeIndex = false) {
  const out = []
  if (!existsSync(distDir)) return out
  for (const name of readdirSync(distDir).sort()) {
    if (name === "internal") continue
    const full = join(distDir, name)
    const r = rel ? `${rel}/${name}` : name
    if (statSync(full).isDirectory()) {
      out.push(...walkDistFiles(full, r, false))
    } else if (name.endsWith(".d.ts")) {
      if (name === "index.d.ts" && !includeIndex) continue
      out.push({ rel: r, dtsPath: resolve(full), jsPath: resolve(full.replace(/\.d\.ts$/, ".js")) })
    }
  }
  return out
}

export function discoverUpstreamModules(repoRoot = process.cwd()) {
  const entries = []
  for (const f of walkDistFiles(join(repoRoot, "node_modules/effect/dist"), "", false)) {
    const sub = f.rel.replace(/\.d\.ts$/, "")
    entries.push({ pkgName: "effect", spec: `effect/${sub}`, dtsPath: f.dtsPath, jsPath: f.jsPath, isIndex: false })
  }
  const atRoot = join(repoRoot, "node_modules/@effect")
  if (existsSync(atRoot)) {
    for (const dirName of readdirSync(atRoot).sort()) {
      const pkgName = `@effect/${dirName}`
      const distDir = join(atRoot, dirName, "dist")
      if (!existsSync(distDir)) continue
      const subs = walkDistFiles(distDir, "", false)
      for (const f of subs) {
        const sub = f.rel.replace(/\.d\.ts$/, "")
        entries.push({ pkgName, spec: `${pkgName}/${sub}`, dtsPath: f.dtsPath, jsPath: f.jsPath, isIndex: false })
      }
      const idxDts = join(distDir, "index.d.ts")
      if (existsSync(idxDts)) {
        const idxText = readFileSync(idxDts, "utf8")
        if (/\bexport\s+(?:declare|const|function|class)\b/.test(idxText)) {
          entries.push({ pkgName, spec: pkgName, dtsPath: resolve(idxDts), jsPath: resolve(idxDts.replace(/\.d\.ts$/, ".js")), isIndex: true })
        }
      }
    }
  }
  return entries
}

function scanJsMetadata(jsPath) {
  const runtimeExports = new Set()
  const serviceKeys = {}
  const constantLayers = new Set()
  if (!existsSync(jsPath)) return { runtimeExports, serviceKeys, constantLayers }
  const js = readFileSync(jsPath, "utf8")

  const strConsts = {}
  for (const m of js.matchAll(/(?:const|let|var)\s+(\w+)\s*=\s*(?:"([^"]+)"|'([^']+)')/g)) {
    strConsts[m[1]] = m[2] ?? m[3]
  }
  const resolveArg = (raw) => {
    const t = raw.trim()
    const lit = /^["']([^"']+)["']$/.exec(t)
    if (lit) return lit[1]
    return Object.hasOwn(strConsts, t) ? strConsts[t] : undefined
  }

  for (const m of js.matchAll(/export\s+(?:async\s+)?function\s*\*?\s*(\w+)/g)) runtimeExports.add(m[1])
  for (const m of js.matchAll(/export\s+(?:const|let|var|class)\s+(\w+)/g)) runtimeExports.add(m[1])
  for (const m of js.matchAll(/export\s*\{([^}]+)\}/g)) {
    for (const item of m[1].split(",")) {
      const cleaned = item.trim().replace(/^type\s+/, "")
      if (!cleaned) continue
      const asMatch = /(\w+)\s+as\s+(\w+)/.exec(cleaned)
      runtimeExports.add(asMatch ? asMatch[2] : cleaned.split(/\s+/)[0])
    }
  }
  for (const m of js.matchAll(/(?:const|let|var|export\s+(?:const|class))\s+(\w+)(?:\s+extends\s+[\w.]+)?\s*(?:=\s*(?:\/\*#__PURE__\*\/\s*)?(?:[\w.]+\.)?(?:Service|Reference)(?:\([^)]*\))*\(([^)]+)\)|\([^)]*\)\s*\(([^)]+)\))/g)) {
    const val = resolveArg(m[2] ?? m[3] ?? "")
    if (val) serviceKeys[m[1]] = val
  }
  const bareIds = []
  for (const m of js.matchAll(/(?:Service|Reference)(?:\([^)]*\))*\(([^)]+)\)/g)) {
    const val = resolveArg(m[1])
    if (val) bareIds.push(val)
  }
  if (bareIds.length > 0) serviceKeys.__defaultIds = bareIds

  for (const m of js.matchAll(/export\s+const\s+(layer\w*|Layer\w*)\s*=/g)) {
    constantLayers.add(m[1])
  }
  return { runtimeExports, serviceKeys, constantLayers }
}

function splitUnionTop(str) {
  if (!str) return []
  const parts = []
  let depth = 0
  let cur = ""
  for (let i = 0; i < str.length; i++) {
    const ch = str[i]
    if (ch === "(" || ch === "<" || ch === "[" || ch === "{") depth++
    else if (ch === ")" || ch === ">" || ch === "]" || ch === "}") depth--
    if (ch === "|" && depth === 0) {
      parts.push(cur.trim())
      cur = ""
    } else cur += ch
  }
  if (cur.trim()) parts.push(cur.trim())
  return parts
}

function classifyTypeShape(checker, Sync, ty, serviceKeys) {
  const tStr = checker.typeToString(ty)

  if (checker.getPropertyOfType(ty, "~effect/Effect")) {
    const variance = checker.getPropertyOfType(ty, "~effect/Effect")
    const vt = variance ? checker.getTypeOfSymbol(variance) : undefined
    const args = extractTypeArgsFallback(tStr, "Effect")
    const channels = vt ? readEffectChannels(checker, Sync, vt) : undefined
    if (checker.getPropertyOfType(ty, "~effect/Context/Service")) {
      const idSym = checker.getPropertyOfType(ty, "Identifier")
      const svcSym = checker.getPropertyOfType(ty, "Service")
      const svcType = svcSym ? checker.getTypeOfSymbol(svcSym) : undefined
      const methods = svcType ? extractServiceMembers(checker, Sync, svcType) : []
      return {
        kind: "service",
        typeStr: tStr,
        identifier: idSym ? checker.typeToString(checker.getTypeOfSymbol(idSym)) : undefined,
        serviceType: svcType ? checker.typeToString(svcType) : undefined,
        methods,
      }
    }
    return { kind: "effect", typeStr: tStr, ...(channels ?? args ?? {}) }
  }
  if (checker.getPropertyOfType(ty, "~effect/Stream")) {
    const variance = checker.getPropertyOfType(ty, "~effect/Stream")
    const vt = variance ? checker.getTypeOfSymbol(variance) : undefined
    return { kind: "stream", typeStr: tStr, ...(vt ? readEffectChannels(checker, Sync, vt) : extractTypeArgsFallback(tStr, "Stream")) }
  }
  if (checker.getPropertyOfType(ty, "~effect/Sink")) {
    return { kind: "sink", typeStr: tStr, ...(extractTypeArgsFallback(tStr, "Sink") ?? {}) }
  }
  if (checker.getPropertyOfType(ty, "~effect/Layer")) {
    const variance = checker.getPropertyOfType(ty, "~effect/Layer")
    const vt = variance ? checker.getTypeOfSymbol(variance) : undefined
    const channels = vt ? readLayerChannels(checker, Sync, vt) : extractLayerArgsFallback(tStr)
    return { kind: "layer", typeStr: tStr, ...channels }
  }
  if (checker.getPropertyOfType(ty, "~effect/Schedule")) {
    return { kind: "schedule", typeStr: tStr }
  }
  if (checker.getPropertyOfType(ty, "~effect/Schema/Schema") || checker.getPropertyOfType(ty, "ast")) {
    const typeProp = checker.getPropertyOfType(ty, "Type")
    const encProp = checker.getPropertyOfType(ty, "Encoded")
    if (typeProp && encProp) {
      return {
        kind: "schema",
        typeStr: tStr,
        decoded: checker.typeToString(checker.getTypeOfSymbol(typeProp)),
        encoded: checker.typeToString(checker.getTypeOfSymbol(encProp)),
      }
    }
  }
  if (checker.getPropertyOfType(ty, "~effect/Context/Reference")) {
    return { kind: "reference", typeStr: tStr }
  }
  const sigs = checker.getSignaturesOfType(ty, Sync.SignatureKind.Call)
  if (sigs.length > 0) return { kind: "fn", typeStr: tStr }
  if (Object.hasOwn(serviceKeys, tStr)) return { kind: "service", typeStr: tStr }
  return { kind: "value", typeStr: tStr }
}

function covariantProp(checker, Sync, ty, propName) {
  const sym = checker.getPropertyOfType(ty, propName)
  if (!sym) return undefined
  const pt = checker.getTypeOfSymbol(sym)
  const sigs = checker.getSignaturesOfType(pt, Sync.SignatureKind.Call)
  if (sigs.length === 0) return undefined
  return checker.typeToString(checker.getReturnTypeOfSignature(sigs[0]))
}

function contravariantProp(checker, Sync, ty, propName) {
  const sym = checker.getPropertyOfType(ty, propName)
  if (!sym) return undefined
  const pt = checker.getTypeOfSymbol(sym)
  const sigs = checker.getSignaturesOfType(pt, Sync.SignatureKind.Call)
  if (sigs.length === 0) return undefined
  const params = sigs[0].getParameters()
  if (params.length === 0) return undefined
  return checker.typeToString(checker.getTypeOfSymbol(params[0]))
}

function readEffectChannels(checker, Sync, vt) {
  const a = covariantProp(checker, Sync, vt, "_A")
  const e = covariantProp(checker, Sync, vt, "_E")
  const r = covariantProp(checker, Sync, vt, "_R")
  if (a === undefined && e === undefined && r === undefined) return undefined
  return { a: a ?? "unknown", e: e ?? "never", r: r ?? "never" }
}

function readLayerChannels(checker, Sync, vt) {
  const rOut = contravariantProp(checker, Sync, vt, "_ROut")
  const e = covariantProp(checker, Sync, vt, "_E")
  const rIn = covariantProp(checker, Sync, vt, "_RIn")
  return { rOut: rOut ?? "never", e: e ?? "never", rIn: rIn ?? "never" }
}

function splitGenericArgs(inner) {
  const out = []
  let depth = 0
  let cur = ""
  for (const ch of inner) {
    if ("(<[{".includes(ch)) depth++
    else if (")>]}".includes(ch)) depth--
    if (ch === "," && depth === 0) {
      out.push(cur.trim())
      cur = ""
    } else cur += ch
  }
  if (cur.trim()) out.push(cur.trim())
  return out
}

function extractTypeArgsFallback(tStr, prefix) {
  const m = new RegExp(`^${prefix}<([\\s\\S]+)>$`).exec(tStr)
  if (!m) return undefined
  const args = splitGenericArgs(m[1])
  return { a: args[0] ?? "unknown", e: args[1] ?? "never", r: args[2] ?? "never" }
}

function extractLayerArgsFallback(tStr) {
  const m = /^Layer<([\s\S]+)>$/.exec(tStr)
  if (!m) return { rOut: "never", e: "never", rIn: "never" }
  const args = splitGenericArgs(m[1])
  return { rOut: args[0] ?? "never", e: args[1] ?? "never", rIn: args[2] ?? "never" }
}

function extractServiceMembers(checker, Sync, svcType) {
  const out = []
  const props = checker.getPropertiesOfType(svcType)
  for (const p of props) {
    if (p.name.startsWith("~")) continue
    const pt = checker.getTypeOfSymbol(p)
    const sigs = checker.getSignaturesOfType(pt, Sync.SignatureKind.Call)
    const doc = formatDoc(p.getDocumentationComment(checker))
    if (sigs.length > 0) {
      const sig = pickDataFirstSignature(checker, Sync, sigs)
      out.push({
        name: p.name,
        kind: "method",
        doc,
        ...serializeSignature(checker, Sync, sig),
      })
    } else {
      out.push({
        name: p.name,
        kind: "property",
        doc,
        typeStr: checker.typeToString(pt),
        retShape: classifyTypeShape(checker, Sync, pt, {}),
      })
    }
  }
  return out
}

function pickDataFirstSignature(checker, Sync, sigs) {
  if (sigs.length === 1) return sigs[0]
  // Prefer the first non-curried data-first overload (skipping Effect's leading data-last `(opt) => (self) => ...`).
  for (const sg of sigs) {
    const rt = checker.getReturnTypeOfSignature(sg)
    if (checker.getSignaturesOfType(rt, Sync.SignatureKind.Call).length === 0) {
      return sg
    }
  }
  return sigs.reduce((best, s) => (s.getParameters().length >= best.getParameters().length ? s : best), sigs[0])
}

function serializeOptionFields(checker, Sync, optType) {
  const nonUndef = splitUnionTop(checker.typeToString(optType)).filter((x) => x !== "undefined")
  if (nonUndef.length !== 1) return undefined
  const targetStr = nonUndef[0]
  if (!targetStr.startsWith("{")) return undefined
  const objTy = checker.getNonNullableType?.(optType) ?? optType
  const props = checker.getPropertiesOfType(objTy)
  if (!props || props.length === 0) return undefined
  const fields = []
  for (const pr of props) {
    if (pr.name.startsWith("~")) continue
    const optional = Boolean(pr.flags & Sync.SymbolFlags.Optional)
    const pt = checker.getTypeOfSymbol(pr)
    const ptStr = checker.typeToString(pt)
    fields.push({ name: pr.name, optional, typeStr: ptStr })
  }
  return fields.length > 0 ? fields : undefined
}

function serializeSignature(checker, Sync, sig) {
  const tparams = (sig.getTypeParameters() ?? []).map((tp) => {
    const name = checker.typeToString(tp)
    const c = checker.getConstraintOfTypeParameter(tp)
    return c ? `${name} extends ${checker.typeToString(c)}` : name
  })
  const hasRest = typeof sig.hasRestParameter === "function" ? sig.hasRestParameter() : Boolean(sig.hasRestParameter)
  const params = sig.getParameters().map((p, idx) => {
    const pt = checker.getTypeOfSymbol(p)
    const ptStr = checker.typeToString(pt)
    const optional = Boolean(p.flags & Sync.SymbolFlags.Optional) || /\|\s*undefined\b/.test(ptStr)
    const isRest = Boolean(hasRest && idx === sig.getParameters().length - 1)
    let optionFields
    if (!isRest && /^(\{\s*readonly\b|\{)/.test(ptStr.replace(/\s*\|\s*undefined$/, ""))) {
      optionFields = serializeOptionFields(checker, Sync, pt)
    }
    return {
      name: p.name,
      optional,
      isRest,
      typeStr: ptStr,
      optionFields,
    }
  })
  const retTy = checker.getReturnTypeOfSignature(sig)
  const retShape = classifyTypeShape(checker, Sync, retTy, {})
  return {
    typeParams: tparams,
    params,
    returnType: checker.typeToString(retTy),
    returnShape: retShape,
  }
}

function formatDoc(raw) {
  if (!raw) return ""
  const text = typeof raw === "string" ? raw : Array.isArray(raw) ? raw.map((p) => p.text ?? "").join("") : ""
  return text.split("\n").map((l) => l.trim()).filter(Boolean)[0] ?? ""
}

function fingerprintInputs(repoRoot) {
  const h = createHash("sha256")
  h.update(String(IR_SCHEMA_VERSION))
  h.update(readFileSync(join(repoRoot, "package.json"), "utf8"))
  const selfPath = fileURLToPath(import.meta.url)
  h.update(readFileSync(selfPath, "utf8"))
  return h.digest("hex")
}

export async function loadTsrsIR(opts = {}) {
  const repoRoot = resolve(opts.repoRoot ?? process.cwd())
  const cacheFile = join(repoRoot, CACHE_PATH)
  const fp = fingerprintInputs(repoRoot)

  if (!opts.refresh && existsSync(cacheFile)) {
    try {
      const cached = JSON.parse(readFileSync(cacheFile, "utf8"))
      if (cached.fingerprint === fp) return cached
    } catch {
      // rebuild on corrupt cache
    }
  }

  const tsrsBin = join(repoRoot, "node_modules/.bin/tsrs")
  const useTsrs = existsSync(tsrsBin)
  const Sync = useTsrs ? await import("tsrs/sync") : await import("typescript/unstable/sync")
  const modules = discoverUpstreamModules(repoRoot)
  const work = mkdtempSync(join(tmpdir(), "tsrs-ir-"))
  const api = useTsrs ? new Sync.API({ cwd: work, tsserverPath: tsrsBin }) : new Sync.API({ cwd: work })

  const outModules = {}
  try {
    const tc = join(work, "tsconfig.json")
    writeFileSync(
      tc,
      JSON.stringify({
        compilerOptions: { noEmit: true, skipLibCheck: true, types: [] },
        files: modules.map((m) => m.dtsPath),
      }),
    )
    const snap = useTsrs ? api.createSnapshot({ openProjects: [tc] }) : api.updateSnapshot({ openProject: tc })
    const proj = useTsrs ? snap.getConfiguredProject(tc) : snap.getProjects()[0]
    const chk = proj.checker

    for (const mod of modules) {
      const sf = proj.program.getSourceFile(mod.dtsPath)
      if (!sf) continue
      const jsMeta = scanJsMetadata(mod.jsPath)
      const modSym = chk.getSymbolAtLocation(sf)
      const expSyms = modSym ? chk.getExportsOfModule(modSym) : []
      const exportsList = []
      const exportedNames = []

      for (const s of expSyms) {
        const name = s.name
        const hasValueFlag = Boolean(s.flags & (Sync.SymbolFlags.Value | Sync.SymbolFlags.Alias))
        const inJs = jsMeta.runtimeExports.has(name) || jsMeta.runtimeExports.size === 0
        if (!hasValueFlag && !inJs) continue

        const ty = chk.getTypeOfSymbol(s)
        const tStr = chk.typeToString(ty)
        if (tStr === "any" && !jsMeta.runtimeExports.has(name) && !(s.flags & Sync.SymbolFlags.Value)) continue

        exportedNames.push(name)
        const sigs = chk.getSignaturesOfType(ty, Sync.SignatureKind.Call)
        const doc = formatDoc(s.getDocumentationComment?.(chk))

        if (sigs.length > 0) {
          const picked = pickDataFirstSignature(chk, Sync, sigs)
          const sigInfo = serializeSignature(chk, Sync, picked)
          exportsList.push({
            name,
            kind: "fn",
            overloadCount: sigs.length,
            doc,
            serviceKey: jsMeta.serviceKeys[name],
            ...sigInfo,
          })
        } else {
          const shape = classifyTypeShape(chk, Sync, ty, jsMeta.serviceKeys)
          const identId =
            typeof shape.identifier === "string" && /^"[^"]+"$/.test(shape.identifier)
              ? shape.identifier.slice(1, -1)
              : undefined
          const serviceKey =
            jsMeta.serviceKeys[name] ??
            identId ??
            (shape.kind === "service" && jsMeta.serviceKeys.__defaultIds?.length === 1
              ? jsMeta.serviceKeys.__defaultIds[0]
              : undefined)
          exportsList.push({
            name,
            kind: shape.kind,
            doc,
            serviceKey,
            typeStr: shape.typeStr,
            ...(shape.kind === "service"
              ? { identifier: shape.identifier, serviceType: shape.serviceType, methods: shape.methods }
              : shape.kind === "layer"
                ? { rOut: shape.rOut, e: shape.e, rIn: shape.rIn, isConstant: jsMeta.constantLayers.has(name) || !sigs.length }
                : shape.kind === "schema"
                  ? { decoded: shape.decoded, encoded: shape.encoded }
                  : {}),
          })
        }
      }

      const ifaceMembers = {}
      const localName = mod.spec.split("/").pop()
      for (const s of expSyms) {
        if (s.flags & Sync.SymbolFlags.Interface || s.name === localName || s.name === "Service") {
          const dt = chk.getDeclaredTypeOfSymbol?.(s)
          if (dt) {
            const members = extractServiceMembers(chk, Sync, dt)
            if (members.length > 0) ifaceMembers[s.name] = members
          }
        }
      }

      outModules[mod.spec] = {
        pkgName: mod.pkgName,
        spec: mod.spec,
        isIndex: mod.isIndex,
        dtsRel: mod.dtsPath.replace(repoRoot + "/", ""),
        jsRel: mod.jsPath.replace(repoRoot + "/", ""),
        runtimeExports: [...jsMeta.runtimeExports].sort(),
        serviceKeys: jsMeta.serviceKeys,
        exports: exportsList,
        interfaces: ifaceMembers,
      }
    }
  } finally {
    api.close()
    rmSync(work, { recursive: true, force: true })
  }

  const ir = {
    schemaVersion: IR_SCHEMA_VERSION,
    backend: useTsrs ? "tsrs" : "typescript",
    fingerprint: fp,
    moduleCount: Object.keys(outModules).length,
    modules: outModules,
  }
  mkdirSync(dirname(cacheFile), { recursive: true })
  writeFileSync(cacheFile, JSON.stringify(ir, null, 2))
  return ir
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const args = process.argv.slice(2)
  const refresh = args.includes("--refresh")
  const jsonOut = args.includes("--json")
  const filters = args.filter((a) => !a.startsWith("--"))
  const t0 = Date.now()
  const ir = await loadTsrsIR({ refresh })
  const dt = Date.now() - t0
  if (filters.length === 0 && !jsonOut) {
    console.log(`tsrs-ir: ${ir.moduleCount} modules indexed via ${ir.backend} in ${dt}ms (cache: ${CACHE_PATH})`)
    process.exit(0)
  }
  const matched = Object.values(ir.modules).filter(
    (m) => filters.length === 0 || filters.some((f) => m.spec.toLowerCase().includes(f.toLowerCase())),
  )
  if (jsonOut) {
    console.log(JSON.stringify(matched, null, 2))
    process.exit(0)
  }
  for (const m of matched) {
    console.log(`\n=== ${m.spec} (${m.exports.length} value exports, ${Object.keys(m.interfaces).length} interfaces) ===`)
    if (Object.keys(m.serviceKeys).length) console.log("  keys:", JSON.stringify(m.serviceKeys))
    for (const e of m.exports) {
      if (e.kind === "fn") {
        const ps = e.params.map((p) => `${p.name}${p.optional ? "?" : ""}: ${p.typeStr}`).join(", ")
        console.log(`  fn ${e.name}(${ps}) -> ${e.returnType}`)
      } else {
        console.log(`  ${e.kind} ${e.name} :: ${e.typeStr}`)
        if (e.methods?.length) {
          for (const md of e.methods) console.log(`    .${md.name} -> ${md.returnType ?? md.typeStr}`)
        }
      }
    }
    for (const [iname, members] of Object.entries(m.interfaces)) {
      console.log(`  interface ${iname} (${members.length} members):`)
      for (const md of members) {
        console.log(`    .${md.name} -> ${md.returnType ?? md.typeStr}`)
      }
    }
  }
}

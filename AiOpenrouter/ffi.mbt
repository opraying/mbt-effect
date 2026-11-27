// Hand-written JS FFI stubs for AiOpenrouter curated bindings.

///|
extern "js" fn ffi_openrouter_module_prop(
  module_id : String,
  name : String,
) -> @ffi.Js =
  #| (moduleId, name) => {
  #|   const cacheKey = Symbol.for("opraying/effect/AiOpenrouter.moduleCache");
  #|   let cache = globalThis[cacheKey];
  #|   if (!cache) {
  #|     cache = Object.create(null);
  #|     globalThis[cacheKey] = cache;
  #|   }
  #|   let mod = cache[moduleId];
  #|   if (!mod) {
  #|     let req = typeof require === "function" ? require : null;
  #|     if (!req) {
  #|       const proc = globalThis.process;
  #|       const nodeMod = proc && typeof proc.getBuiltinModule === "function"
  #|         ? proc.getBuiltinModule("module")
  #|         : null;
  #|       if (!nodeMod || typeof nodeMod.createRequire !== "function") {
  #|         throw new Error("Cannot resolve module exports for " + moduleId);
  #|       }
  #|       const m = (new Error().stack || "").match(/file:\/\/[^\s)]+/);
  #|       const base = m ? m[0].replace(/:\d+:\d+$/, "") : (proc.cwd() + "/package.json");
  #|       req = nodeMod.createRequire(base);
  #|     }
  #|     mod = req(moduleId);
  #|     cache[moduleId] = mod;
  #|   }
  #|   const val = mod[name];
  #|   if (val === undefined) {
  #|     throw new Error("Missing export " + moduleId + "." + name);
  #|   }
  #|   return val;
  #| }

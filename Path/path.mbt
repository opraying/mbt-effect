///|
extern "js" fn ffi_err_reason(error : @ffi.Js) -> String =
  #| (error) => (error && error.reason && typeof error.reason._tag === "string") ? error.reason._tag : (error && error._tag === "BadArgument") ? "BadArgument" : "Unknown"

///|
extern "js" fn ffi_err_op(error : @ffi.Js) -> String =
  #| (error) => (error && error.reason && error.reason.module) ? error.reason.module + "." + error.reason.method : (error && error.module) ? error.module + "." + error.method : "Path"

///|
extern "js" fn ffi_err_msg(error : @ffi.Js) -> String =
  #| (error) => (error && typeof error.message === "string") ? error.message : String(error)

///|
fn decode_platform_error(error : @ffi.Js) -> @ffi.Js {
  @ffi.js(
    @FileSystem.PlatformError(
      reason=@FileSystem.Reason::from_name(ffi_err_reason(error)),
      operation=ffi_err_op(error),
      path=None,
      message=ffi_err_msg(error),
    ),
  )
}

// ---- ParsedPath & FileUrl -------------------------------------------------------

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Path`.
pub fn ParsedPath::root(self : ParsedPath) -> String {
  @ffi.ffi_get(@ffi.js(self), "root").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Path`.
pub fn ParsedPath::dir(self : ParsedPath) -> String {
  @ffi.ffi_get(@ffi.js(self), "dir").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Path`.
pub fn ParsedPath::base(self : ParsedPath) -> String {
  @ffi.ffi_get(@ffi.js(self), "base").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Path`.
pub fn ParsedPath::ext(self : ParsedPath) -> String {
  @ffi.ffi_get(@ffi.js(self), "ext").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Path`.
pub fn ParsedPath::name(self : ParsedPath) -> String {
  @ffi.ffi_get(@ffi.js(self), "name").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Path`.
pub fn FileUrl::href(self : FileUrl) -> String {
  @ffi.ffi_get(@ffi.js(self), "href").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Path`.
pub fn FileUrl::pathname(self : FileUrl) -> String {
  @ffi.ffi_get(@ffi.js(self), "pathname").cast()
}

///|
extern "js" fn ffi_format_path(
  service : @ffi.Js,
  root : String?,
  dir : String?,
  base : String?,
  ext : String?,
  name : String?,
) -> String =
  #| (service, root, dir, base, ext, name) => service.format({ root, dir, base, ext, name })

///|
/// Format a path from components (`Path.format`).
///
/// - **Upstream**: `effect/Path.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Path#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Path.ts#L293
pub fn Path::format(
  self : Path,
  root? : String,
  dir? : String,
  base? : String,
  ext? : String,
  name? : String,
) -> String {
  ffi_format_path(@ffi.js(self), root, dir, base, ext, name)
}

// ---- Synchronous POSIX Path implementation --------------------------------------

///|
#module("effect/Path")
extern "js" fn ffi_path_make(impl_ : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/PlatformError")
extern "js" fn ffi_bad_argument(options : @ffi.Js) -> @ffi.Js = "badArgument"

///|
extern "js" fn ffi_posix_impl(
  succeed : (@ffi.Js) -> @ffi.Js,
  fail : (@ffi.Js) -> @ffi.Js,
  bad_arg : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (succeed, fail, badArg) => {
  #|   const normSegs = (parts, allowAboveRoot) => {
  #|     const out = [];
  #|     for (const p of parts) {
  #|       if (!p || p === ".") continue;
  #|       if (p === "..") {
  #|         if (out.length > 0 && out[out.length - 1] !== "..") out.pop();
  #|         else if (allowAboveRoot) out.push("..");
  #|       } else out.push(p);
  #|     }
  #|     return out;
  #|   };
  #|   const normalize = (p) => {
  #|     if (p.length === 0) return ".";
  #|     const abs = p.startsWith("/");
  #|     const trailing = p.length > 1 && p.endsWith("/");
  #|     let body = normSegs(p.split("/"), !abs).join("/");
  #|     if (!body && !abs) body = ".";
  #|     if (body && trailing) body += "/";
  #|     return (abs ? "/" : "") + body;
  #|   };
  #|   const isAbsolute = (p) => p.startsWith("/");
  #|   const join = (...xs) => {
  #|     const joined = xs.filter((x) => x.length > 0).join("/");
  #|     return joined.length === 0 ? "." : normalize(joined);
  #|   };
  #|   const resolve = (...xs) => {
  #|     let resolved = "";
  #|     let abs = false;
  #|     for (let i = xs.length - 1; i >= 0 && !abs; i--) {
  #|       const p = xs[i];
  #|       if (!p) continue;
  #|       resolved = p + "/" + resolved;
  #|       abs = p.startsWith("/");
  #|     }
  #|     if (!abs) resolved = "/" + resolved;
  #|     const body = normSegs(resolved.split("/"), false).join("/");
  #|     return "/" + body;
  #|   };
  #|   const trimTrailing = (p) => {
  #|     let end = p.length;
  #|     while (end > 1 && p.charCodeAt(end - 1) === 47) end--;
  #|     return p.slice(0, end);
  #|   };
  #|   const dirname = (p) => {
  #|     if (p.length === 0) return ".";
  #|     const s = trimTrailing(p);
  #|     const idx = s.lastIndexOf("/");
  #|     if (idx === -1) return ".";
  #|     if (idx === 0) return "/";
  #|     return s.slice(0, idx);
  #|   };
  #|   const basename = (p, suffix) => {
  #|     if (p.length === 0) return "";
  #|     const s = trimTrailing(p);
  #|     if (s === "/") return "";
  #|     const idx = s.lastIndexOf("/");
  #|     const base = idx === -1 ? s : s.slice(idx + 1);
  #|     return suffix && base.endsWith(suffix) ? base.slice(0, base.length - suffix.length) : base;
  #|   };
  #|   const extname = (p) => {
  #|     const base = basename(p);
  #|     const dot = base.lastIndexOf(".");
  #|     return dot <= 0 ? "" : base.slice(dot);
  #|   };
  #|   const parse = (p) => {
  #|     if (p.length === 0) return { root: "", dir: "", base: "", ext: "", name: "" };
  #|     const root = p.startsWith("/") ? "/" : "";
  #|     const base = basename(p);
  #|     const ext = extname(p);
  #|     const name = ext ? base.slice(0, base.length - ext.length) : base;
  #|     const dir = p === "/" ? "/" : (p.includes("/") ? dirname(p) : "");
  #|     return { root, dir, base, ext, name };
  #|   };
  #|   const format = (o) => {
  #|     const dir = o.dir || o.root || "";
  #|     const base = o.base || ((o.name || "") + (o.ext && !o.ext.startsWith(".") ? "." + o.ext : (o.ext || "")));
  #|     if (!dir) return base;
  #|     return dir === o.root ? dir + base : dir + "/" + base;
  #|   };
  #|   const relative = (from, to) => {
  #|     const a = resolve(from);
  #|     const b = resolve(to);
  #|     if (a === b) return "";
  #|     const as = a === "/" ? [] : a.slice(1).split("/");
  #|     const bs = b === "/" ? [] : b.slice(1).split("/");
  #|     let common = 0;
  #|     while (common < as.length && common < bs.length && as[common] === bs[common]) common++;
  #|     const up = Array(as.length - common).fill("..");
  #|     return [...up, ...bs.slice(common)].join("/");
  #|   };
  #|   const toFileUrl = (p) => {
  #|     if (!p.startsWith("/")) return fail(badArg({ module: "Path", method: "toFileUrl", description: "Path must be absolute: " + p }));
  #|     const href = "file://" + p.split("/").map(encodeURIComponent).join("/");
  #|     return succeed(typeof URL === "function" ? new URL(href) : { href, pathname: p, protocol: "file:" });
  #|   };
  #|   const fromFileUrl = (u) => {
  #|     if (!u || u.protocol !== "file:") return fail(badArg({ module: "Path", method: "fromFileUrl", description: "URL must be of scheme file" }));
  #|     return succeed(decodeURIComponent(u.pathname));
  #|   };
  #|   return { sep: "/", basename, dirname, extname, format, fromFileUrl, isAbsolute, join, normalize, parse, relative, resolve, toFileUrl, toNamespacedPath: (p) => p };
  #| }

///|
/// Portable synchronous POSIX `Path` service (works in `run_sync` and bare Hermes VMs).
///
/// - **Upstream**: `effect/Path.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Path#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Path.ts#L293
pub fn posix() -> Path {
  ffi_path_make(
    ffi_posix_impl(@ffi.ffi_succeed, @ffi.ffi_fail, ffi_bad_argument),
  ).cast()
}

///|
/// Layer providing the synchronous POSIX `Path` service.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Path`.
pub fn[E, RIn] posix_layer() -> @Effect.Layer[@Effect.Provided[Path], E, RIn] {
  @Effect.Layer::succeed(posix())
}

// Hand-written JS FFI declarations for PlatformBun.

///|
extern "js" fn ffi_curated_bun_pull_into_writable(
  pull : @ffi.Js,
  writable : @ffi.Js,
  end_on_done : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (pull, writable, endOnDone, encoding) =>
  #|   import("@effect/platform-bun/BunSink").then((m) => {
  #|     const opts = { pull, writable, onError: (e) => e };
  #|     if (endOnDone !== undefined) opts.endOnDone = endOnDone;
  #|     if (encoding !== undefined) opts.encoding = encoding;
  #|     return m.pullIntoWritable(opts);
  #|   })

///|
extern "js" fn ffi_curated_bun_new_max_bytes_error(
  max_bytes : Double,
) -> @ffi.Js =
  #| (maxBytes) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { MaxBytesError } = req("@effect/platform-bun/BunStream");
  #|   return new MaxBytesError(maxBytes);
  #| }

///|
extern "js" fn ffi_curated_bun_max_bytes_error_value(err : @ffi.Js) -> Double =
  #| (e) => Number(e.maxBytes)

///|
extern "js" fn ffi_curated_bun_max_bytes_error_message(err : @ffi.Js) -> String =
  #| (e) => String(e.message ?? "")

///|
extern "js" fn ffi_curated_bun_is_max_bytes_error(err : @ffi.Js) -> Bool =
  #| (e) => Boolean(e && typeof e === "object" && e._tag === "MaxBytesError")

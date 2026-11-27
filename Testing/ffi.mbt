// ---- Arbitrary ------------------------------------------------------------------

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arb_schema(schema : @ffi.Js) -> @ffi.Js = "schema"

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arb_constant(value : @ffi.Js) -> @ffi.Js = "Constant"

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arb_map(arb : @ffi.Js, f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "map"

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arb_flat_map(
  arb : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "flatMap"

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arb_filter(
  arb : @ffi.Js,
  pred : (@ffi.Js) -> Bool,
) -> @ffi.Js = "filter"

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arb_filter_map(
  arb : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "filterMap"

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arb_array(arb : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "array"

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arb_sample_effect(
  arb : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "sampleEffect"

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arb_check_effect(
  arb : @ffi.Js,
  prop : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "checkEffect"

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arb_format_failure(result : @ffi.Js) -> String? = "formatCheckFailure"

///|
#module("effect/Schema")
extern "js" fn ffi_schema_to_encoded(schema : @ffi.Js) -> @ffi.Js = "toEncoded"

///|
#module("effect/Schema")
extern "js" fn ffi_schema_decode_sync(schema : @ffi.Js) -> (@ffi.Js) -> @ffi.Js = "decodeUnknownSync"

///|
#module("effect/Result")
extern "js" fn ffi_res_succeed(v : @ffi.Js) -> @ffi.Js = "succeed"

///|
#module("effect/Result")
extern "js" fn ffi_res_fail(e : @ffi.Js) -> @ffi.Js = "fail"

///|
extern "js" fn ffi_arb_derive_with_fallback(
  schema : @ffi.Js,
  compile_schema : (@ffi.Js) -> @ffi.Js,
  to_encoded : (@ffi.Js) -> @ffi.Js,
  decode_sync : (@ffi.Js) -> (@ffi.Js) -> @ffi.Js,
  filter_map : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  ok : (@ffi.Js) -> @ffi.Js,
  err : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (schema, compileSchema, toEncoded, decodeSync, filterMap, ok, err) => {
  #|   try {
  #|     return compileSchema(schema);
  #|   } catch {
  #|     const dec = decodeSync(schema);
  #|     return filterMap(compileSchema(toEncoded(schema)), (enc) => {
  #|       try { return ok(dec(enc)); }
  #|       catch (e) { return err(e); }
  #|     });
  #|   }
  #| }

///|
extern "js" fn ffi_arb_array_opts(
  min_length : Int32?,
  max_length : Int32?,
) -> @ffi.Js =
  #| (minLength, maxLength) => {
  #|   const opts = {};
  #|   if (minLength !== undefined) opts.minLength = minLength;
  #|   if (maxLength !== undefined) opts.maxLength = maxLength;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_arb_sample_opts(count : Int32, seed : Int32?) -> @ffi.Js =
  #| (count, seed) => seed === undefined ? { count } : { count, seed }

///|
extern "js" fn ffi_arb_check_opts(runs : Int32?, seed : Int32?) -> @ffi.Js =
  #| (runs, seed) => {
  #|   const opts = {};
  #|   if (runs !== undefined) opts.runs = runs;
  #|   if (seed !== undefined) opts.seed = seed;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_check_tag(res : @ffi.Js) -> String =
  #| (res) => String(res._tag)

///|
extern "js" fn ffi_check_runs(res : @ffi.Js) -> Int32 =
  #| (res) => (res.runs ?? 0) | 0

///|
extern "js" fn ffi_check_shrinks(res : @ffi.Js) -> Int32 =
  #| (res) => (res.shrinks ?? 0) | 0

///|
extern "js" fn ffi_check_initial(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.initialInput

///|
extern "js" fn ffi_check_shrunk(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.shrunkInput

///|
extern "js" fn ffi_check_discards(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.discards ?? 0

// ---- Console & TestConsole ------------------------------------------------------

///|
#module("effect/Console")
extern "js" fn ffi_console_log(msg : String) -> @ffi.Js = "log"

///|
#module("effect/Console")
extern "js" fn ffi_console_error(msg : String) -> @ffi.Js = "error"

///|
#module("effect/Console")
extern "js" fn ffi_console_warn(msg : String) -> @ffi.Js = "warn"

///|
#module("effect/Console")
extern "js" fn ffi_console_info(msg : String) -> @ffi.Js = "info"

///|
#module("effect/Console")
extern "js" fn ffi_console_debug(msg : String) -> @ffi.Js = "debug"

///|
#module("effect/Console")
extern "js" fn ffi_console_trace(msg : String) -> @ffi.Js = "trace"

///|
#module("effect/Console")
extern "js" fn ffi_console_assert(condition : Bool, msg : String) -> @ffi.Js = "assert"

///|
#module("effect/Console")
extern "js" fn ffi_console_dirxml(value : @ffi.Js) -> @ffi.Js = "dirxml"

///|
#module("effect/Console")
extern "js" fn ffi_console_time_log(label : String?) -> @ffi.Js = "timeLog"

///|
extern "js" fn ffi_console_clear_eff() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/Console").clear;
  #| }

///|
extern "js" fn ffi_console_handle_log(c : @ffi.Js, msg : String) -> Unit =
  #| (c, msg) => { c.log(msg); }

///|
extern "js" fn ffi_console_handle_error(c : @ffi.Js, msg : String) -> Unit =
  #| (c, msg) => { c.error(msg); }

///|
extern "js" fn ffi_console_handle_warn(c : @ffi.Js, msg : String) -> Unit =
  #| (c, msg) => { c.warn(msg); }

///|
extern "js" fn ffi_console_handle_info(c : @ffi.Js, msg : String) -> Unit =
  #| (c, msg) => { c.info(msg); }

///|
extern "js" fn ffi_console_handle_debug(c : @ffi.Js, msg : String) -> Unit =
  #| (c, msg) => { c.debug(msg); }

///|
extern "js" fn ffi_console_handle_trace(c : @ffi.Js, msg : String) -> Unit =
  #| (c, msg) => { c.trace(msg); }

///|
#module("effect/testing/TestConsole")
extern "js" fn ffi_test_console_with(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "testConsoleWith"

///|
extern "js" fn ffi_default_console() -> @ffi.Js =
  #| () => globalThis.console

///|
extern "js" fn ffi_make_sync_test_console(
  sync_eff : (() -> @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (syncEff) => {
  #|   const entries = [];
  #|   const rec = (method) => (...parameters) => { entries.push({ method, parameters }); };
  #|   const lines = (method) => syncEff(() => entries.flatMap((e) => e.method === method ? e.parameters : []));
  #|   return {
  #|     assert: rec("assert"), clear: rec("clear"), count: rec("count"), countReset: rec("countReset"),
  #|     debug: rec("debug"), dir: rec("dir"), dirxml: rec("dirxml"), error: rec("error"),
  #|     group: rec("group"), groupCollapsed: rec("groupCollapsed"), groupEnd: rec("groupEnd"),
  #|     info: rec("info"), log: rec("log"), table: rec("table"), time: rec("time"),
  #|     timeEnd: rec("timeEnd"), timeLog: rec("timeLog"), trace: rec("trace"), warn: rec("warn"),
  #|     logLines: lines("log"), errorLines: lines("error"), warnLines: lines("warn"),
  #|     infoLines: lines("info"), debugLines: lines("debug"), traceLines: lines("trace"),
  #|   };
  #| }

///|
extern "js" fn ffi_tc_field(tc : @ffi.Js, field : String) -> @ffi.Js =
  #| (tc, field) => tc[field]

///|
extern "js" fn ffi_to_string_array(items : @ffi.Js) -> FixedArray[String] =
  #| (items) => Array.from(items, (x) => typeof x === "string" ? x : String(x))

///|
extern "js" fn ffi_import_test_console_layer() -> @ffi.Js =
  #| () => import("effect/testing/TestConsole").then((m) => m.layer)

// ---- TestClock ------------------------------------------------------------------

///|
#module("effect/testing/TestClock")
extern "js" fn ffi_test_clock_layer() -> @ffi.Js = "layer"

///|
#module("effect/testing/TestClock")
extern "js" fn ffi_test_clock_adjust(duration : @ffi.Js) -> @ffi.Js = "adjust"

///|
#module("effect/testing/TestClock")
extern "js" fn ffi_test_clock_set_time(timestamp : Double) -> @ffi.Js = "setTime"

///|
#module("effect/testing/TestClock")
extern "js" fn ffi_test_clock_with_live(eff : @ffi.Js) -> @ffi.Js = "withLive"

///|
extern "js" fn ffi_tc_adjust(tc : @ffi.Js, duration : @ffi.Js) -> @ffi.Js =
  #| (tc, duration) => tc.adjust(duration)

///|
extern "js" fn ffi_tc_set_time(tc : @ffi.Js, timestamp : Double) -> @ffi.Js =
  #| (tc, timestamp) => tc.setTime(timestamp)

///|
extern "js" fn ffi_tc_current_time_millis(tc : @ffi.Js) -> @ffi.Js =
  #| (tc) => tc.currentTimeMillis

///|
extern "js" fn ffi_console_handle_group_collapsed(
  c : @ffi.Js,
  label : String?,
) -> Unit =
  #| (c, label) => { if (typeof c.groupCollapsed === "function") { label === undefined ? c.groupCollapsed() : c.groupCollapsed(label); } }

///|
extern "js" fn ffi_console_handle_group_end(c : @ffi.Js) -> Unit =
  #| (c) => { if (typeof c.groupEnd === "function") c.groupEnd(); }

///|
extern "js" fn ffi_console_handle_time_end(
  c : @ffi.Js,
  label : String?,
) -> Unit =
  #| (c, label) => { if (typeof c.timeEnd === "function") { label === undefined ? c.timeEnd() : c.timeEnd(label); } }

///|
extern "js" fn ffi_test_console_make_eff() -> @ffi.Js =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/testing/TestConsole").make;
  #| }

// ---- Redacted & Stdio -----------------------------------------------------------

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_make(value : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_value(redacted : @ffi.Js) -> @ffi.Js = "value"

///|
#module("effect/Stdio")
extern "js" fn ffi_stdio_layer_test(impl_ : @ffi.Js) -> @ffi.Js = "layerTest"

///|
#module("effect/Sink")
extern "js" fn ffi_sink_foreach(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "forEach"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_make_str(text : String) -> @ffi.Js = "make"

///|
#module("effect/Stream")
extern "js" fn ffi_stream_run(stream : @ffi.Js, sink : @ffi.Js) -> @ffi.Js = "run"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_bounded(capacity : Int32) -> @ffi.Js = "bounded"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_offer(queue : @ffi.Js, item : @ffi.Js) -> @ffi.Js = "offer"

///|
#module("effect/Queue")
extern "js" fn ffi_queue_take(queue : @ffi.Js) -> @ffi.Js = "take"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_scoped(eff : @ffi.Js) -> @ffi.Js = "scoped"

///|
extern "js" fn ffi_stdio_test_opts(
  args : FixedArray[String],
  stdin_is_terminal : Bool,
  stdout_is_terminal : Bool,
  stderr_is_terminal : Bool,
  has_stdout : Bool,
  on_stdout : (String) -> Unit,
  has_stderr : Bool,
  on_stderr : (String) -> Unit,
  succeed : (@ffi.Js) -> @ffi.Js,
  sync_ : (() -> @ffi.Js) -> @ffi.Js,
  sink_foreach : ((@ffi.Js) -> @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (args, stdinTty, stdoutTty, stderrTty, hasOut, onOut, hasErr, onErr, succeed, sync_, sinkForEach) => {
  #|   const dec = (chunk) => typeof chunk === "string" ? chunk : new TextDecoder().decode(chunk);
  #|   const opts = {
  #|     args: succeed(args),
  #|     stdinIsTerminal: succeed(stdinTty),
  #|     stdoutIsTerminal: succeed(stdoutTty),
  #|     stderrIsTerminal: succeed(stderrTty),
  #|   };
  #|   if (hasOut) {
  #|     opts.stdout = () => sinkForEach((chunk) => sync_(() => { onOut(dec(chunk)); return undefined; }));
  #|   }
  #|   if (hasErr) {
  #|     opts.stderr = () => sinkForEach((chunk) => sync_(() => { onErr(dec(chunk)); return undefined; }));
  #|   }
  #|   return opts;
  #| }

///|
extern "js" fn ffi_stdio_stdin_is_terminal(io : @ffi.Js) -> @ffi.Js =
  #| (io) => io.stdinIsTerminal

///|
extern "js" fn ffi_stdio_stdout_is_terminal(io : @ffi.Js) -> @ffi.Js =
  #| (io) => io.stdoutIsTerminal

///|
extern "js" fn ffi_stdio_stderr_is_terminal(io : @ffi.Js) -> @ffi.Js =
  #| (io) => io.stderrIsTerminal

///|
extern "js" fn ffi_stdio_stdout_sink(io : @ffi.Js) -> @ffi.Js =
  #| (io) => io.stdout()

///|
extern "js" fn ffi_stdio_stderr_sink(io : @ffi.Js) -> @ffi.Js =
  #| (io) => io.stderr()

///|
extern "js" fn ffi_terminal_display(term : @ffi.Js, text : String) -> @ffi.Js =
  #| (term, text) => term.display(text)

///|
extern "js" fn ffi_terminal_columns(term : @ffi.Js) -> @ffi.Js =
  #| (term) => term.columns

///|
extern "js" fn ffi_terminal_rows(term : @ffi.Js) -> @ffi.Js =
  #| (term) => term.rows

///|
extern "js" fn ffi_terminal_read_line(term : @ffi.Js) -> @ffi.Js =
  #| (term) => term.readLine

///|
extern "js" fn ffi_terminal_size_effect(term : @ffi.Js) -> @ffi.Js =
  #| (term) => term.size

///|
extern "js" fn ffi_terminal_make_mock(
  display : (String) -> Unit,
  lines : FixedArray[String],
  columns : Int32,
  rows : Int32,
  succeed : (@ffi.Js) -> @ffi.Js,
  sync_ : (() -> @ffi.Js) -> @ffi.Js,
  suspend_ : (() -> @ffi.Js) -> @ffi.Js,
  fail_ : (@ffi.Js) -> @ffi.Js,
  flat_map : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  map_ : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  queue_bounded : (@ffi.Js) -> @ffi.Js,
  queue_offer : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (display, lines, columns, rows, succeed, sync_, suspend_, fail_, flatMap, map_, qBounded, qOffer) => {
  #|   let cursor = 0;
  #|   const sizeEff = flatMap(qBounded(1), (q) => map_(qOffer(q, { columns, rows }), () => q));
  #|   const readInputEff = suspend_(() => {
  #|     if (cursor < lines.length) {
  #|       const line = lines[cursor++];
  #|       return flatMap(qBounded(1), (q) =>
  #|         map_(
  #|           qOffer(q, {
  #|             input: { _tag: "Some", value: line },
  #|             key: { name: line, ctrl: false, meta: false, shift: false },
  #|           }),
  #|           () => q,
  #|         ),
  #|       );
  #|     }
  #|     return fail_({
  #|       _tag: "QuitError",
  #|       "~effect/Terminal/QuitError": "~effect/Terminal/QuitError",
  #|       message: "End of terminal input",
  #|     });
  #|   });
  #|   const readLineEff = suspend_(() => {
  #|     if (cursor < lines.length) {
  #|       return succeed(lines[cursor++]);
  #|     }
  #|     return fail_({
  #|       _tag: "QuitError",
  #|       "~effect/Terminal/QuitError": "~effect/Terminal/QuitError",
  #|       message: "End of terminal input",
  #|     });
  #|   });
  #|   return {
  #|     "~effect/Terminal": "~effect/Terminal",
  #|     columns: succeed(columns),
  #|     rows: succeed(rows),
  #|     size: sizeEff,
  #|     readInput: readInputEff,
  #|     readLine: readLineEff,
  #|     display: (text) => sync_(() => { display(String(text)); return undefined; }),
  #|   };
  #| }

///|
extern "js" fn ffi_redacted_label(r : @ffi.Js) -> @ffi.Js =
  #| (r) => typeof r.label === "string" ? r.label : undefined

///|
extern "js" fn ffi_stdio_stdin(io : @ffi.Js) -> @ffi.Js =
  #| (io) => io.stdin

///|
extern "js" fn ffi_terminal_read_input_effect(term : @ffi.Js) -> @ffi.Js =
  #| (term) => term.readInput

///|
extern "js" fn ffi_user_input_text(u : @ffi.Js) -> String? =
  #| (u) => {
  #|   const inp = u && u.input;
  #|   if (typeof inp === "string") return inp;
  #|   if (inp && typeof inp === "object" && inp._tag === "Some" && typeof inp.value === "string") return inp.value;
  #|   return undefined;
  #| }

///|
extern "js" fn ffi_user_input_key_name(u : @ffi.Js) -> String =
  #| (u) => (u && u.key && typeof u.key.name === "string") ? u.key.name : ""

///|
extern "js" fn ffi_user_input_key_ctrl(u : @ffi.Js) -> Bool =
  #| (u) => Boolean(u && u.key && u.key.ctrl)

///|
extern "js" fn ffi_user_input_key_meta(u : @ffi.Js) -> Bool =
  #| (u) => Boolean(u && u.key && u.key.meta)

///|
extern "js" fn ffi_user_input_key_shift(u : @ffi.Js) -> Bool =
  #| (u) => Boolean(u && u.key && u.key.shift)

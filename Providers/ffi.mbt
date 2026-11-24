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
extern "js" fn ffi_stdio_test_opts(
  args : FixedArray[String],
  succeed : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (args, succeed) => ({ args: succeed(args) })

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
extern "js" fn ffi_terminal_make_mock(
  display : (String) -> Unit,
  columns : Int32,
  rows : Int32,
  succeed : (@ffi.Js) -> @ffi.Js,
  sync_ : (() -> @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (display, columns, rows, succeed, sync_) => ({
  #|   columns: succeed(columns),
  #|   rows: succeed(rows),
  #|   display: (text) => sync_(() => { display(String(text)); return undefined; }),
  #| })

///|
extern "js" fn ffi_term_err_msg(error : @ffi.Js) -> String =
  #| (error) => (error && typeof error.message === "string") ? error.message : String(error)

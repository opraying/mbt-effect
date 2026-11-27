// Hand-written JS FFI declarations for PlatformNode.

///|
#module("effect/Effect")
extern "js" fn ffi_curated_node_try_promise_opts(opts : @ffi.Js) -> @ffi.Js = "tryPromise"

///|
extern "js" fn ffi_curated_node_try_opts(load : () -> @ffi.Js) -> @ffi.Js =
  #| (load) => ({ try: () => Promise.resolve().then(load), catch: (e) => e })

///|
extern "js" fn ffi_curated_node_import_prop(
  spec : String,
  name : String,
) -> @ffi.Js =
  #| (spec, name) => import(spec).then((m) => m[name])

///|
extern "js" fn ffi_curated_node_import_prop_try(
  spec : String,
  name : String,
) -> () -> @ffi.Js =
  #| (spec, name) => () => import(spec).then((m) => m[name])

///|
extern "js" fn ffi_curated_node_new_incoming_message(
  source : @ffi.Js,
  on_error : (@ffi.Js) -> @ffi.Js,
  remote_addr : @ffi.Js,
) -> @ffi.Js =
  #| (source, onError, remoteAddr) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { NodeHttpIncomingMessage } = req("@effect/platform-node/NodeHttpIncomingMessage");
  #|   const Option = req("effect/Option");
  #|   const override = remoteAddr === undefined ? undefined : Option.some(remoteAddr);
  #|   return new NodeHttpIncomingMessage(source, onError, override);
  #| }

///|
extern "js" fn ffi_curated_node_incoming_headers(msg : @ffi.Js) -> @ffi.Js =
  #| (m) => m.headers

///|
extern "js" fn ffi_curated_node_incoming_remote_addr(msg : @ffi.Js) -> @ffi.Js =
  #| (m) => {
  #|   const opt = m.remoteAddress;
  #|   return opt && opt._tag === "Some" ? opt.value : undefined;
  #| }

///|
extern "js" fn ffi_curated_node_incoming_text(msg : @ffi.Js) -> @ffi.Js =
  #| (m) => m.text

///|
extern "js" fn ffi_curated_node_new_file_stream(
  info : @ffi.Js,
  parent : @ffi.Js,
) -> @ffi.Js =
  #| (info, parent) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { FileStream } = req("@effect/platform-node/NodeMultipartParser");
  #|   return new FileStream(info, parent);
  #| }

///|
extern "js" fn ffi_curated_node_file_stream_tag(fs : @ffi.Js) -> String =
  #| (fs) => String(fs._tag ?? "")

///|
extern "js" fn ffi_curated_node_file_stream_filename(fs : @ffi.Js) -> @ffi.Js =
  #| (fs) => fs.filename

///|
extern "js" fn ffi_curated_node_pull_into_writable(
  pull : @ffi.Js,
  writable : @ffi.Js,
  end_on_done : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (pull, writable, endOnDone, encoding) =>
  #|   import("@effect/platform-node/NodeSink").then((m) => {
  #|     const opts = { pull, writable, onError: (e) => e };
  #|     if (endOnDone !== undefined) opts.endOnDone = endOnDone;
  #|     if (encoding !== undefined) opts.encoding = encoding;
  #|     return m.pullIntoWritable(opts);
  #|   })

///|
extern "js" fn ffi_curated_node_new_max_bytes_error(
  max_bytes : Double,
) -> @ffi.Js =
  #| (maxBytes) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const { MaxBytesError } = req("@effect/platform-node/NodeStream");
  #|   return new MaxBytesError(maxBytes);
  #| }

///|
extern "js" fn ffi_curated_node_max_bytes_value(err : @ffi.Js) -> Double =
  #| (e) => Number(e.maxBytes)

///|
extern "js" fn ffi_curated_node_err_message(err : @ffi.Js) -> String =
  #| (e) => String(e.message ?? "")

///|
extern "js" fn ffi_curated_node_is_max_bytes_error(err : @ffi.Js) -> Bool =
  #| (e) => Boolean(e && typeof e === "object" && e._tag === "MaxBytesError")

///|
extern "js" fn ffi_curated_node_ws_server_class() -> () -> @ffi.Js =
  #| () => () => import("@effect/platform-node/NodeWS").then((m) => m.Server ?? m.WebSocketServer)

///|
extern "js" fn ffi_curated_node_ws_make_server(
  port : Int32,
  host : @ffi.Js,
) -> () -> @ffi.Js =
  #| (port, host) => () =>
  #|   import("@effect/platform-node/NodeWS").then((m) => {
  #|     const Srv = m.Server ?? m.WebSocketServer;
  #|     const opts = { port };
  #|     if (host !== undefined) opts.host = host;
  #|     return new Srv(opts);
  #|   })

///|
extern "js" fn ffi_curated_node_ws_server_close(srv : @ffi.Js) -> () -> @ffi.Js =
  #| (srv) => () => new Promise((resolve, reject) => srv.close((err) => err ? reject(err) : resolve()))

///|
extern "js" fn ffi_curated_node_undici_headers(init : @ffi.Js) -> () -> @ffi.Js =
  #| (init) => () => import("@effect/platform-node/Undici").then((m) => new m.Headers(init))

///|
extern "js" fn ffi_curated_node_undici_headers_get(
  h : @ffi.Js,
  name : String,
) -> @ffi.Js =
  #| (h, name) => h.get(name)

///|
extern "js" fn ffi_curated_node_undici_response(
  body : @ffi.Js,
  status : @ffi.Js,
  status_text : @ffi.Js,
  headers : @ffi.Js,
) -> () -> @ffi.Js =
  #| (body, status, statusText, headers) => () =>
  #|   import("@effect/platform-node/Undici").then((m) => {
  #|     const init = {};
  #|     if (status !== undefined) init.status = status;
  #|     if (statusText !== undefined) init.statusText = statusText;
  #|     if (headers !== undefined) init.headers = headers;
  #|     return new m.Response(body, init);
  #|   })

///|
extern "js" fn ffi_curated_node_undici_response_status(
  res : @ffi.Js,
) -> @ffi.Js =
  #| (r) => r.status

///|
extern "js" fn ffi_curated_node_undici_response_text(
  res : @ffi.Js,
) -> () -> @ffi.Js =
  #| (r) => () => r.text()

///|
extern "js" fn ffi_curated_node_undici_form_data() -> () -> @ffi.Js =
  #| () => () => import("@effect/platform-node/Undici").then((m) => new m.FormData())

///|
extern "js" fn ffi_curated_node_undici_form_data_append(
  fd : @ffi.Js,
  name : String,
  value : String,
) -> Unit =
  #| (fd, name, value) => { fd.append(name, value); }

///|
extern "js" fn ffi_curated_node_undici_form_data_get(
  fd : @ffi.Js,
  name : String,
) -> @ffi.Js =
  #| (fd, name) => fd.get(name)

///|
extern "js" fn ffi_curated_node_undici_close_event(
  event_type : String,
  code : @ffi.Js,
  reason : @ffi.Js,
  was_clean : @ffi.Js,
) -> () -> @ffi.Js =
  #| (eventType, code, reason, wasClean) => () =>
  #|   import("@effect/platform-node/Undici").then((m) => {
  #|     const init = {};
  #|     if (code !== undefined) init.code = code;
  #|     if (reason !== undefined) init.reason = reason;
  #|     if (wasClean !== undefined) init.wasClean = wasClean;
  #|     return new m.CloseEvent(eventType, init);
  #|   })

///|
extern "js" fn ffi_curated_node_undici_message_event(
  event_type : String,
  data : @ffi.Js,
) -> () -> @ffi.Js =
  #| (eventType, data) => () =>
  #|   import("@effect/platform-node/Undici").then((m) => {
  #|     const init = data === undefined ? undefined : { data };
  #|     return new m.MessageEvent(eventType, init);
  #|   })

///|
extern "js" fn ffi_curated_node_undici_error_event(
  event_type : String,
  message : @ffi.Js,
) -> () -> @ffi.Js =
  #| (eventType, message) => () =>
  #|   import("@effect/platform-node/Undici").then((m) => {
  #|     const init = message === undefined ? undefined : { message };
  #|     return new m.ErrorEvent(eventType, init);
  #|   })

///|
extern "js" fn ffi_curated_node_undici_ws_error(
  event_type : String,
  close_code : @ffi.Js,
  reason : @ffi.Js,
) -> () -> @ffi.Js =
  #| (eventType, closeCode, reason) => () =>
  #|   import("@effect/platform-node/Undici").then((m) => {
  #|     const init = {};
  #|     if (closeCode !== undefined) init.closeCode = closeCode;
  #|     if (reason !== undefined) init.reason = reason;
  #|     return new m.WebSocketError(eventType, init);
  #|   })

///|
extern "js" fn ffi_curated_node_undici_new_1(
  cls_name : String,
  arg : @ffi.Js,
) -> () -> @ffi.Js =
  #| (clsName, arg) => () =>
  #|   import("@effect/platform-node/Undici").then((m) =>
  #|     arg === undefined ? new m[clsName]() : new m[clsName](arg)
  #|   )

///|
extern "js" fn ffi_curated_node_undici_new_mock_sub(
  cls_name : String,
  origin : String,
  agent : @ffi.Js,
) -> () -> @ffi.Js =
  #| (clsName, origin, agent) => () =>
  #|   import("@effect/platform-node/Undici").then((m) => new m[clsName](origin, { agent }))

///|
extern "js" fn ffi_curated_node_undici_agent(
  connections : @ffi.Js,
) -> () -> @ffi.Js =
  #| (connections) => () =>
  #|   import("@effect/platform-node/Undici").then((m) =>
  #|     connections === undefined ? new m.Agent() : new m.Agent({ connections })
  #|   )

///|
extern "js" fn ffi_curated_node_undici_close_dispatcher(
  d : @ffi.Js,
) -> () -> @ffi.Js =
  #| (d) => () => Promise.resolve(typeof d?.close === "function" ? d.close() : undefined)

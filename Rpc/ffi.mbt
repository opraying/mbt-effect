///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_rpc_make(tag : String, options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/rpc/RpcSchema")
extern "js" fn ffi_rpc_stream_schema(
  success : @ffi.Js,
  error : @ffi.Js,
) -> @ffi.Js = "Stream"

///|
#module("effect/rpc/RpcGroup")
extern "js" fn ffi_rpc_group_make() -> @ffi.Js = "make"

///|
#module("effect/rpc/RpcTest")
extern "js" fn ffi_rpc_test_make_client(group : @ffi.Js) -> @ffi.Js = "makeClient"

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_rpc_client_make(group : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_rpc_layer_protocol_http(options : @ffi.Js) -> @ffi.Js = "layerProtocolHttp"

///|
extern "js" fn ffi_rpc_options(
  payload : @ffi.Js,
  success : @ffi.Js,
  error : @ffi.Js,
) -> @ffi.Js =
  #| (payload, success, error) => error === undefined ? { payload, success } : { payload, success, error }

///|
extern "js" fn ffi_group_add(group : @ffi.Js, rpc : @ffi.Js) -> @ffi.Js =
  #| (group, rpc) => group.add(rpc)

///|
extern "js" fn ffi_group_prefix(group : @ffi.Js, pfx : String) -> @ffi.Js =
  #| (group, pfx) => group.prefix(pfx)

///|
extern "js" fn ffi_group_to_layer(
  group : @ffi.Js,
  handler_pairs : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (group, pairs) => group.toLayer(Object.fromEntries(pairs))

///|
extern "js" fn ffi_http_proto_opts(url : String) -> @ffi.Js =
  #| (url) => ({ url })

///|
extern "js" fn ffi_import_ndjson_layer() -> @ffi.Js =
  #| () => import("effect/rpc/RpcSerialization").then((m) => m.layerNdjson)

///|
#module("effect/rpc/RpcMiddleware")
extern "js" fn ffi_rpc_mw_service_factory() -> (String, @ffi.Js) -> @ffi.Js = "Service"

///|
#module("effect/Effect")
extern "js" fn ffi_rpc_eff_context_with(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "contextWith"

///|
#module("effect/Effect")
extern "js" fn ffi_rpc_eff_provide_context(
  eff : @ffi.Js,
  ctx : @ffi.Js,
) -> @ffi.Js = "provideContext"

///|
#module("effect/Context")
extern "js" fn ffi_rpc_ctx_merge(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "merge"

///|
#module("effect/Stream")
extern "js" fn ffi_rpc_stream_unwrap(eff : @ffi.Js) -> @ffi.Js = "unwrap"

///|
extern "js" fn ffi_rpc_mw_stamp_uid(mw : @ffi.Js, id : String) -> @ffi.Js =
  #| (mw, id) => {
  #|   const sym = Symbol.for("opraying.effect.rpcMwSeq");
  #|   const n = (globalThis[sym] = (globalThis[sym] || 0) + 1);
  #|   Object.defineProperty(mw, "__mbt_uid", {
  #|     value: `${id}/__mbt_${n}`,
  #|     enumerable: false,
  #|     configurable: false,
  #|   });
  #|   return mw;
  #| }

///|
extern "js" fn ffi_rpc_mw_id(mw : @ffi.Js) -> String =
  #| (mw) => String((mw && mw.__mbt_uid) || (mw && mw.key) || "")

///|
extern "js" fn ffi_rpc_matches_error(
  rpc : @ffi.Js,
  e : @ffi.Js,
  check_schema : (@ffi.Js, @ffi.Js) -> Bool,
) -> Bool =
  #| (rpc, e, checkSchema) => {
  #|   if (rpc && rpc.errorSchema && checkSchema(rpc.errorSchema, e)) return true;
  #|   if (rpc && rpc.middlewares) {
  #|     for (const mw of rpc.middlewares) {
  #|       if (mw && mw.error && checkSchema(mw.error, e)) return true;
  #|     }
  #|   }
  #|   return false;
  #| }

///|
extern "js" fn ffi_rpc_prefix(rpc : @ffi.Js, pfx : String) -> @ffi.Js =
  #| (rpc, pfx) => rpc.prefix(pfx)

///|
#module("effect/Layer")
extern "js" fn ffi_rpc_layer_provide_merge(
  self_ : @ffi.Js,
  dep : @ffi.Js,
) -> @ffi.Js = "provideMerge"

///|
#module("effect/Layer")
extern "js" fn ffi_rpc_layer_merge_2(a : @ffi.Js, b : @ffi.Js) -> @ffi.Js = "merge"

///|
extern "js" fn ffi_rpc_middleware(rpc : @ffi.Js, mw : @ffi.Js) -> @ffi.Js =
  #| (rpc, mw) => rpc.middleware(mw)

///|
extern "js" fn ffi_group_middleware(group : @ffi.Js, mw : @ffi.Js) -> @ffi.Js =
  #| (group, mw) => group.middleware(mw)

///|
extern "js" fn ffi_group_merge(a : @ffi.Js, b : @ffi.Js) -> @ffi.Js =
  #| (a, b) => a.merge(b)

///|
extern "js" fn ffi_rpc_mw_opts(error : @ffi.Js) -> @ffi.Js =
  #| (error) => error === undefined ? {} : { error }

///|
extern "js" fn ffi_rpc_mw_opt_tag(opts : @ffi.Js) -> String =
  #| (opts) => String(opts && opts.rpc && opts.rpc._tag || "")

///|
extern "js" fn ffi_rpc_mw_opt_headers_pairs(
  opts : @ffi.Js,
) -> FixedArray[@ffi.Js] =
  #| (opts) => {
  #|   const h = opts && opts.headers;
  #|   if (!h || typeof h !== "object") return [];
  #|   const out = [];
  #|   for (const k of Object.keys(h)) {
  #|     const v = h[k];
  #|     if (typeof v === "string") out.push([k, v]);
  #|   }
  #|   return out;
  #| }

///|
extern "js" fn ffi_rpc_pair_key(p : @ffi.Js) -> String =
  #| (p) => String(p[0])

///|
extern "js" fn ffi_rpc_pair_val(p : @ffi.Js) -> String =
  #| (p) => String(p[1])

///|
extern "js" fn ffi_rpc_headers_obj(
  keys : FixedArray[String],
  vals : FixedArray[String],
) -> @ffi.Js =
  #| (keys, vals) => {
  #|   const out = {};
  #|   for (let i = 0; i < keys.length; i++) {
  #|     Object.defineProperty(out, keys[i], {
  #|       value: vals[i],
  #|       enumerable: true,
  #|       writable: true,
  #|       configurable: true,
  #|     });
  #|   }
  #|   return out;
  #| }

///|
extern "js" fn ffi_rpc_call_opts(
  client : @ffi.Js,
  tag : String,
  payload : @ffi.Js,
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (client, tag, payload, headers) => headers === undefined ? client[tag](payload) : client[tag](payload, { headers })

///|
extern "js" fn ffi_is_rpc_client_error(e : @ffi.Js) -> Bool =
  #| (e) => Boolean(e && typeof e === "object" && ("~effect/rpc/RpcClientError" in e || e._tag === "RpcClientError"))

///|
extern "js" fn ffi_rpc_key(rpc : @ffi.Js) -> String =
  #| (r) => String(r.key ?? r._tag ?? "")

///|
extern "js" fn ffi_rpc_payload_schema(rpc : @ffi.Js) -> @ffi.Js =
  #| (r) => r.payloadSchema

///|
extern "js" fn ffi_rpc_success_schema(rpc : @ffi.Js) -> @ffi.Js =
  #| (r) => r.successSchema

///|
extern "js" fn ffi_rpc_error_schema(rpc : @ffi.Js) -> @ffi.Js =
  #| (r) => r.errorSchema

///|
extern "js" fn ffi_rpc_group_request_tags(
  group : @ffi.Js,
) -> FixedArray[String] =
  #| (g) => (g && g.requests && typeof g.requests.keys === "function") ? Array.from(g.requests.keys()) : []

///|
extern "js" fn ffi_rpc_group_omit(
  group : @ffi.Js,
  tags : FixedArray[String],
) -> @ffi.Js =
  #| (g, tags) => g.omit(...tags)

///|
extern "js" fn ffi_rpc_protocol_supports_ack(proto : @ffi.Js) -> Bool =
  #| (p) => Boolean(p.supportsAck)

///|
extern "js" fn ffi_rpc_protocol_supports_transferables(proto : @ffi.Js) -> Bool =
  #| (p) => Boolean(p.supportsTransferables)

///|
extern "js" fn ffi_rpc_ser_content_type(ser : @ffi.Js) -> String =
  #| (s) => String(s.contentType ?? "")

///|
extern "js" fn ffi_rpc_ser_includes_framing(ser : @ffi.Js) -> Bool =
  #| (s) => Boolean(s.includesFraming)

///|
#module("effect/rpc/RpcMiddleware")
extern "js" fn ffi_rpc_mw_layer_client(
  tag : @ffi.Js,
  service : @ffi.Js,
) -> @ffi.Js = "layerClient"

///|
#module("effect/rpc/RpcSchema")
extern "js" fn ffi_rpc_schema_get_stream_schemas(schema : @ffi.Js) -> @ffi.Js = "getStreamSchemas"

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_rpc_server_to_http_effect(
  group : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toHttpEffect"

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_rpc_server_to_http_effect_websocket(
  group : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toHttpEffectWebsocket"

///|
extern "js" fn ffi_rpc_mod_rpc() -> @ffi.Js =
  #| () => (globalThis.__mbt_effect_req ??= process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json"))("effect/rpc/Rpc")

///|
extern "js" fn ffi_rpc_mod_conn_hooks() -> @ffi.Js =
  #| () => (globalThis.__mbt_effect_req ??= process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json"))("effect/rpc/RpcClient").ConnectionHooks

///|
extern "js" fn ffi_rpc_mod_ser() -> @ffi.Js =
  #| () => (globalThis.__mbt_effect_req ??= process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json"))("effect/rpc/RpcSerialization")

///|
extern "js" fn ffi_rpc_server_client_new(id : Int32) -> @ffi.Js =
  #| (id) => new ((globalThis.__mbt_effect_req ??= process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json"))("effect/rpc/Rpc").ServerClient)(id)

///|
extern "js" fn ffi_rpc_server_client_id(sc : @ffi.Js) -> @ffi.Js =
  #| (sc) => sc.id | 0

///|
extern "js" fn ffi_rpc_server_client_annotations(sc : @ffi.Js) -> @ffi.Js =
  #| (sc) => sc.annotations

///|
extern "js" fn ffi_rpc_server_client_annotate(
  sc : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (sc, k, v) => sc.annotate(k, v)

///|
extern "js" fn ffi_rpc_annotate(
  rpc : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (rpc, k, v) => rpc.annotate(k, v)

///|
extern "js" fn ffi_rpc_annotate_merge(rpc : @ffi.Js, ctx : @ffi.Js) -> @ffi.Js =
  #| (rpc, ctx) => rpc.annotateMerge(ctx)

///|
extern "js" fn ffi_rpc_annotations(rpc : @ffi.Js) -> @ffi.Js =
  #| (rpc) => rpc.annotations

///|
extern "js" fn ffi_rpc_defect_schema(rpc : @ffi.Js) -> @ffi.Js =
  #| (rpc) => rpc.defectSchema

///|
extern "js" fn ffi_rpc_middlewares(rpc : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (rpc) => Array.from(rpc.middlewares ?? [])

///|
extern "js" fn ffi_rpc_set_error(
  rpc : @ffi.Js,
  error_schema : @ffi.Js,
) -> @ffi.Js =
  #| (rpc, s) => rpc.setError(s)

///|
extern "js" fn ffi_rpc_set_payload(
  rpc : @ffi.Js,
  payload_schema : @ffi.Js,
) -> @ffi.Js =
  #| (rpc, s) => rpc.setPayload(s)

///|
extern "js" fn ffi_rpc_set_success(
  rpc : @ffi.Js,
  success_schema : @ffi.Js,
) -> @ffi.Js =
  #| (rpc, s) => rpc.setSuccess(s)

///|
extern "js" fn ffi_rpc_conn_hooks_of(
  mod_hooks : @ffi.Js,
  on_connect : @ffi.Js,
  on_disconnect : @ffi.Js,
) -> @ffi.Js =
  #| (H, onConnect, onDisconnect) => H.of({ onConnect, onDisconnect })

///|
extern "js" fn ffi_rpc_conn_hooks_on_connect(hooks : @ffi.Js) -> @ffi.Js =
  #| (h) => h.onConnect

///|
extern "js" fn ffi_rpc_conn_hooks_on_disconnect(hooks : @ffi.Js) -> @ffi.Js =
  #| (h) => h.onDisconnect

///|
extern "js" fn ffi_rpc_group_annotate(
  group : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (g, k, v) => g.annotate(k, v)

///|
extern "js" fn ffi_rpc_group_annotate_merge(
  group : @ffi.Js,
  ctx : @ffi.Js,
) -> @ffi.Js =
  #| (g, c) => g.annotateMerge(c)

///|
extern "js" fn ffi_rpc_group_annotate_rpcs(
  group : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (g, k, v) => g.annotateRpcs(k, v)

///|
extern "js" fn ffi_rpc_group_annotate_rpcs_merge(
  group : @ffi.Js,
  ctx : @ffi.Js,
) -> @ffi.Js =
  #| (g, c) => g.annotateRpcsMerge(c)

///|
extern "js" fn ffi_rpc_group_annotations(group : @ffi.Js) -> @ffi.Js =
  #| (g) => g.annotations

///|
extern "js" fn ffi_rpc_group_of(
  group : @ffi.Js,
  pairs : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (g, pairs) => g.of(Object.fromEntries(pairs))

///|
extern "js" fn ffi_rpc_group_to_handlers(
  group : @ffi.Js,
  pairs : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (g, pairs) => g.toHandlers(Object.fromEntries(pairs))

///|
extern "js" fn ffi_rpc_group_to_layer_handler(
  group : @ffi.Js,
  tag : String,
  handler : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (g, tag, handler) => g.toLayerHandler(tag, handler)

///|
extern "js" fn ffi_rpc_group_access_handler(
  group : @ffi.Js,
  tag : String,
) -> @ffi.Js =
  #| (g, tag) => g.accessHandler(tag)

///|
extern "js" fn ffi_rpc_invoke_accessed_handler(
  fn_js : @ffi.Js,
  payload : @ffi.Js,
  client : @ffi.Js,
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (fn, payload, client, headers) => fn(payload, { client, requestId: 0n, remoteParentSpan: undefined, headers })

///|
extern "js" fn ffi_rpc_mw_client_service_wrap(
  handler : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (handler) => (arg) => handler(arg, (updated) => arg.next({ ...arg.request, ...updated }))

///|
extern "js" fn ffi_rpc_mw_client_req_tag(arg : @ffi.Js) -> String =
  #| (arg) => String(arg?.request?.tag ?? arg?.rpc?._tag ?? "")

///|
extern "js" fn ffi_rpc_mw_client_req_payload(arg : @ffi.Js) -> @ffi.Js =
  #| (arg) => arg?.request?.payload

///|
extern "js" fn ffi_rpc_mw_client_req_headers(arg : @ffi.Js) -> @ffi.Js =
  #| (arg) => arg?.request?.headers ?? {}

///|
extern "js" fn ffi_rpc_mw_client_next_call(
  next_js : @ffi.Js,
  tag : String,
  payload : @ffi.Js,
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (next, tag, payload, headers) => next({ tag, payload, headers })

///|
extern "js" fn ffi_rpc_opt_is_some(opt : @ffi.Js) -> Bool =
  #| (o) => o != null && o._tag === "Some"

///|
extern "js" fn ffi_rpc_opt_value(opt : @ffi.Js) -> @ffi.Js =
  #| (o) => o.value

///|
extern "js" fn ffi_rpc_stream_schemas_success(v : @ffi.Js) -> @ffi.Js =
  #| (v) => v.success

///|
extern "js" fn ffi_rpc_stream_schemas_error(v : @ffi.Js) -> @ffi.Js =
  #| (v) => v.error

///|
extern "js" fn ffi_rpc_ser_prop(mod_ser : @ffi.Js, name : String) -> @ffi.Js =
  #| (m, name) => m[name]

///|
extern "js" fn ffi_rpc_max_buf_new(
  mod_ser : @ffi.Js,
  max_size : Int32,
) -> @ffi.Js =
  #| (m, maxBufferSize) => new m.MaxBufferSizeExceeded({ maxBufferSize })

///|
extern "js" fn ffi_rpc_ndjson_err_new(
  mod_ser : @ffi.Js,
  cause_msg : String,
) -> @ffi.Js =
  #| (m, msg) => new m.NdjsonDecodeError({ cause: new Error(msg) })

///|
extern "js" fn ffi_rpc_max_buf_size(err : @ffi.Js) -> @ffi.Js =
  #| (e) => Number(e?.maxBufferSize ?? 0) | 0

///|
extern "js" fn ffi_rpc_ndjson_cause_message(err : @ffi.Js) -> String =
  #| (e) => e?.cause instanceof Error ? e.cause.message : String(e?.cause ?? "")

///|
extern "js" fn ffi_rpc_raw_tag(err : @ffi.Js) -> String =
  #| (e) => String(e?._tag ?? "")

///|
extern "js" fn ffi_rpc_parser_encode(
  parser : @ffi.Js,
  msg : @ffi.Js,
) -> @ffi.Js =
  #| (p, m) => p.encode(m)

///|
extern "js" fn ffi_rpc_parser_decode_safe(
  parser : @ffi.Js,
  input : String,
) -> @ffi.Js =
  #| (p, s) => { try { return { ok: true, items: Array.from(p.decode(s)) }; } catch (err) { return { ok: false, err }; } }

///|
extern "js" fn ffi_rpc_decode_res_ok(res : @ffi.Js) -> Bool =
  #| (r) => Boolean(r && r.ok)

///|
extern "js" fn ffi_rpc_decode_res_items(res : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (r) => Array.from(r?.items ?? [])

///|
extern "js" fn ffi_rpc_decode_res_err(res : @ffi.Js) -> @ffi.Js =
  #| (r) => r.err

///|
extern "js" fn ffi_rpc_server_write(
  srv : @ffi.Js,
  client_id : Int32,
  msg : @ffi.Js,
) -> @ffi.Js =
  #| (srv, id, msg) => srv.write(id, msg)

///|
extern "js" fn ffi_rpc_server_disconnect(
  srv : @ffi.Js,
  client_id : Int32,
) -> @ffi.Js =
  #| (srv, id) => srv.disconnect(id)

///|
extern "js" fn ffi_rpc_server_options_make(
  on_from_server : (@ffi.Js) -> @ffi.Js,
  supports_ack : @ffi.Js,
  span_prefix : @ffi.Js,
) -> @ffi.Js =
  #| (onFromServer, supportsAck, spanPrefix) => {
  #|   const opts = { onFromServer };
  #|   if (supportsAck !== undefined) opts.supportsAck = supportsAck;
  #|   if (spanPrefix !== undefined) opts.spanPrefix = spanPrefix;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_rpc_server_options_http(
  group : @ffi.Js,
  path : String,
  protocol : String,
  disable_tracing : @ffi.Js,
  span_prefix : @ffi.Js,
) -> @ffi.Js =
  #| (group, path, protocol, disableTracing, spanPrefix) => {
  #|   const opts = { group, path, protocol };
  #|   if (disableTracing !== undefined) opts.disableTracing = disableTracing;
  #|   if (spanPrefix !== undefined) opts.spanPrefix = spanPrefix;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_rpc_server_protocol_prop(
  proto : @ffi.Js,
  name : String,
) -> @ffi.Js =
  #| (p, k) => p[k]

///|
extern "js" fn ffi_rpc_server_protocol_bool(
  proto : @ffi.Js,
  name : String,
) -> Bool =
  #| (p, k) => Boolean(p[k])

///|
extern "js" fn ffi_rpc_set_to_array(set_js : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (s) => Array.from(s ?? [], (x) => x | 0)

///|
extern "js" fn ffi_rpc_server_protocol_end(
  proto : @ffi.Js,
  client_id : Int32,
) -> @ffi.Js =
  #| (p, id) => p.end(id)

///|
extern "js" fn ffi_rpc_server_protocol_send(
  proto : @ffi.Js,
  client_id : Int32,
  response : @ffi.Js,
  transferables : @ffi.Js,
) -> @ffi.Js =
  #| (p, id, msg, trans) => trans === undefined ? p.send(id, msg) : p.send(id, msg, trans)

///|
extern "js" fn ffi_rpc_server_protocol_codec_for(
  proto : @ffi.Js,
  schema : @ffi.Js,
) -> @ffi.Js =
  #| (p, s) => p.codecFor(s)

///|
extern "js" fn ffi_rpc_server_protocol_run(
  proto : @ffi.Js,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (p, f) => p.run((clientId, data) => f(clientId | 0, data))

///|
extern "js" fn ffi_rpc_context_get_string(
  ctx : @ffi.Js,
  key : String,
) -> @ffi.Js =
  #| (ctx, k) => {
  #|   const v = ctx?.mapUnsafe instanceof Map ? ctx.mapUnsafe.get(k) : ctx?.services instanceof Map ? ctx.services.get(k) : ctx?.services?.[k];
  #|   return typeof v === "string" ? v : undefined;
  #| }

///|
extern "js" fn ffi_rpc_mod_touch_rpc() -> String =
  #| () => typeof (globalThis.__mbt_effect_req ??= process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json"))("effect/rpc/Rpc")

///|
extern "js" fn ffi_rpc_make_proto_with_http_proto(res : @ffi.Js) -> @ffi.Js =
  #| (r) => r.protocol

///|
extern "js" fn ffi_rpc_make_proto_with_http_effect(res : @ffi.Js) -> @ffi.Js =
  #| (r) => r.httpEffect

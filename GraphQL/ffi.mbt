///|
#module("effect/graphql/GraphQL")
extern "js" fn ffi_gql_query(name : String, options : @ffi.Js) -> @ffi.Js = "query"

///|
#module("effect/graphql/GraphQL")
extern "js" fn ffi_gql_mutation(name : String, options : @ffi.Js) -> @ffi.Js = "mutation"

///|
#module("effect/graphql/GraphQL")
extern "js" fn ffi_gql_subscription(
  name : String,
  options : @ffi.Js,
) -> @ffi.Js = "subscription"

///|
#module("effect/graphql/GraphQLGroup")
extern "js" fn ffi_gql_group_empty() -> @ffi.Js = "make"

///|
#module("effect/graphql/GraphQLGroup")
extern "js" fn ffi_gql_group_single(op : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/graphql/GraphQLGroup")
extern "js" fn ffi_gql_group_merge(a : @ffi.Js, b : @ffi.Js) -> @ffi.Js = "merge"

///|
#module("effect/graphql/GraphQLClient")
extern "js" fn ffi_gql_client_make(group : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/graphql/GraphQLClient")
extern "js" fn ffi_gql_client_make_test(
  group : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "makeTest"

///|
#module("effect/graphql/GraphQLClient")
extern "js" fn ffi_gql_client_layer_test(
  service_key : @ffi.Js,
  group : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "layerTest"

///|
#module("effect/graphql/GraphQLProtocol")
extern "js" fn ffi_gql_layer_http(options : @ffi.Js) -> @ffi.Js = "layerHttp"

///|
#module("effect/graphql/GraphQLProtocol")
extern "js" fn ffi_gql_layer_ws(options : @ffi.Js) -> @ffi.Js = "layerWebSocket"

///|
#module("effect/graphql/GraphQLResolver")
extern "js" fn ffi_gql_resolver_ordered(
  method_fn : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "ordered"

///|
#module("effect/graphql/GraphQLResolver")
extern "js" fn ffi_gql_resolver_find_by_id(
  method_fn : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "findById"

///|
#module("effect/graphql/GraphQLResolver")
extern "js" fn ffi_gql_resolver_request(
  key : @ffi.Js,
  resolver : @ffi.Js,
) -> @ffi.Js = "request"

///|
#module("effect/graphql/GraphQLClient")
extern "js" fn ffi_gql_client_pages(
  method_fn : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "pages"

///|
#module("effect/graphql/GraphQLClient")
extern "js" fn ffi_gql_client_items(
  method_fn : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "items"

///|
#module("effect/graphql/GraphQLClientError")
extern "js" fn ffi_is_gql_client_error(err : @ffi.Js) -> Bool = "isGraphQLClientError"

///|
#module("effect/Cause")
extern "js" fn ffi_is_no_such_element_error(err : @ffi.Js) -> Bool = "isNoSuchElementError"

///|
#module("effect/Stream")
extern "js" fn ffi_gql_stream_provide(
  stream : @ffi.Js,
  ctx : @ffi.Js,
) -> @ffi.Js = "provide"

///|
extern "js" fn ffi_gql_op_opts(
  document : String,
  variables : @ffi.Js,
  result : @ffi.Js,
) -> @ffi.Js =
  #| (document, variables, result) => variables === undefined ? { document, result } : { document, variables, result }

///|
extern "js" fn ffi_gql_mark_unit_vars(op : @ffi.Js) -> @ffi.Js =
  #| (op) => { op._mbtUnitVars = true; return op }

///|
extern "js" fn ffi_gql_is_unit_vars(op : @ffi.Js) -> Bool =
  #| (op) => Boolean(op && op._mbtUnitVars)

///|
extern "js" fn ffi_gql_group_op_names(group : @ffi.Js) -> FixedArray[String] =
  #| (group) => group.operations.map((op) => op.name)

///|
extern "js" fn ffi_gql_from_entries(pairs : FixedArray[@ffi.Js]) -> @ffi.Js =
  #| (pairs) => Object.fromEntries(pairs)

///|
extern "js" fn ffi_gql_call(
  client : @ffi.Js,
  name : String,
  variables : @ffi.Js,
  partial : Bool,
) -> @ffi.Js =
  #| (client, name, variables, partial) => partial ? client[name](variables, { partial: true }) : client[name](variables)

///|
extern "js" fn ffi_gql_subscribe(
  client : @ffi.Js,
  name : String,
  variables : @ffi.Js,
) -> @ffi.Js =
  #| (client, name, variables) => client[name](variables)

///|
extern "js" fn ffi_gql_ordered_resolver(
  ordered_fn : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  client : @ffi.Js,
  name : String,
  vars_fn : (FixedArray[@ffi.Js]) -> @ffi.Js,
  extract_fn : (@ffi.Js) -> FixedArray[@ffi.Js],
  map_eff : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (ordered, client, name, variables, extract, mapEff) => {
  #|   const orig = client[name];
  #|   const wrapped = Object.assign(
  #|     (vars, opts) => mapEff(orig(vars, opts), (res) =>
  #|       opts && opts.partial === true
  #|         ? { data: { items: extract(res.data) }, errors: res.errors }
  #|         : { items: extract(res) }
  #|     ),
  #|     { operation: orig.operation }
  #|   );
  #|   return ordered(wrapped, { variables, path: ["items"] });
  #| }

///|
extern "js" fn ffi_gql_find_by_id_resolver(
  find_by_id_fn : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  client : @ffi.Js,
  name : String,
  key_fn : (@ffi.Js) -> @ffi.Js,
  vars_fn : (FixedArray[@ffi.Js]) -> @ffi.Js,
  extract_fn : (@ffi.Js) -> FixedArray[@ffi.Js],
  map_eff : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (findById, client, name, key, variables, extract, mapEff) => {
  #|   const orig = client[name];
  #|   const wrapped = Object.assign(
  #|     (vars, opts) => mapEff(orig(vars, opts), (res) =>
  #|       opts && opts.partial === true
  #|         ? { data: { items: extract(res.data) }, errors: res.errors }
  #|         : { items: extract(res) }
  #|     ),
  #|     { operation: orig.operation }
  #|   );
  #|   return findById(wrapped, { key, variables, path: ["items"] });
  #| }

///|
extern "js" fn ffi_gql_wrap_handler_ctx(
  handler : @ffi.Js,
  ctx : @ffi.Js,
  provide_fn : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (handler, ctx, provide) => (vars) => provide(handler(vars), ctx)

///|
extern "js" fn ffi_gql_make_js_page_conn(
  has_next_page : Bool,
  end_cursor : @ffi.Js,
  mbt_conn : @ffi.Js,
) -> @ffi.Js =
  #| (hasNextPage, endCursor, mbtConn) => ({ pageInfo: { hasNextPage, endCursor }, _mbtConn: mbtConn })

///|
extern "js" fn ffi_gql_unwrap_js_page_conn(conn : @ffi.Js) -> @ffi.Js =
  #| (conn) => conn._mbtConn

///|
extern "js" fn ffi_gql_make_js_items_conn(
  has_next_page : Bool,
  end_cursor : @ffi.Js,
  nodes : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (hasNextPage, endCursor, nodes) => ({ pageInfo: { hasNextPage, endCursor }, nodes })

///|
extern "js" fn ffi_gql_paginate(
  paginate_fn : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  client : @ffi.Js,
  name : String,
  build_vars : (@ffi.Js) -> @ffi.Js,
  extract_conn : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (paginateFn, client, name, buildVars, extractConn) => {
  #|   const orig = client[name];
  #|   const wrapped = Object.assign(
  #|     (vars, opts) => {
  #|       const after = vars && typeof vars.after === "string" ? vars.after : undefined;
  #|       return orig(buildVars(after), opts);
  #|     },
  #|     { operation: orig.operation }
  #|   );
  #|   return paginateFn(wrapped, { variables: {}, connection: extractConn });
  #| }

///|
extern "js" fn ffi_gql_http_opts(url : String, query_get : Bool) -> @ffi.Js =
  #| (url, queryGet) => ({ url, queryMethod: queryGet ? "GET" : "POST" })

///|
extern "js" fn ffi_gql_ws_opts(url : String) -> @ffi.Js =
  #| (url) => ({ url })

///|
extern "js" fn ffi_gql_box_err(err : @ffi.Js) -> @ffi.Js =
  #| (err) => ({ __mbtGraphQLError: err })

///|
extern "js" fn ffi_gql_is_boxed_err(err : @ffi.Js) -> Bool =
  #| (err) => Boolean(err !== null && typeof err === "object" && "__mbtGraphQLError" in err)

///|
extern "js" fn ffi_gql_unbox_err(err : @ffi.Js) -> @ffi.Js =
  #| (err) => err.__mbtGraphQLError

///|
extern "js" fn ffi_gql_err_operation(
  err : @ffi.Js,
  fallback : String,
) -> String =
  #| (err, fallback) => (err && typeof err.operation === "string") ? err.operation : fallback

///|
extern "js" fn ffi_gql_err_reason_tag(err : @ffi.Js) -> String =
  #| (err) => (err && err.reason && typeof err.reason._tag === "string") ? err.reason._tag : ""

///|
extern "js" fn ffi_gql_err_message(err : @ffi.Js) -> String =
  #| (err) => {
  #|   if (err && err.reason && typeof err.reason.message === "string") return err.reason.message;
  #|   if (err && typeof err.message === "string") return err.message;
  #|   try { return String(err); } catch { return Object.prototype.toString.call(err); }
  #| }

///|
extern "js" fn ffi_gql_partial_data(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.data

///|
extern "js" fn ffi_gql_partial_errors(res : @ffi.Js) -> FixedArray[String] =
  #| (res) => Array.isArray(res.errors) ? res.errors.map((e) => {
  #|   if (e && typeof e.message === "string") return e.message;
  #|   try { return String(e); } catch { return Object.prototype.toString.call(e); }
  #| }) : []

///|
extern "js" fn ffi_gql_req_op_name(req : @ffi.Js) -> String =
  #| (req) => String(req.operationName ?? "")

///|
extern "js" fn ffi_gql_req_kind(req : @ffi.Js) -> String =
  #| (req) => String(req.kind ?? "query")

///|
extern "js" fn ffi_gql_req_query(req : @ffi.Js) -> String =
  #| (req) => String(req.query ?? "")

///|
extern "js" fn ffi_gql_req_vars_json(req : @ffi.Js) -> String =
  #| (req) => JSON.stringify(req.variables ?? null) ?? "null"

///|
extern "js" fn ffi_gql_scripted_answer(
  body_json : String,
  status : Int32,
) -> @ffi.Js =
  #| (bodyJson, status) => {
  #|   try { return { body: JSON.parse(bodyJson), status }; }
  #|   catch (_) { return { body: bodyJson, status }; }
  #| }

///|
extern "js" fn ffi_gql_scripted_protocol(
  exec_fn : (@ffi.Js) -> @ffi.Js,
  sub_fn : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (execute, subscribe) => ({ execute, subscribe })

///|
extern "js" fn ffi_gql_group_mw_keys(group : @ffi.Js) -> FixedArray[String] =
  #| (g) => Array.isArray(g.middlewares) ? g.middlewares.map((m) => String(m && (m.key ?? m._tag ?? ""))) : []

///|
extern "js" fn ffi_gql_protocol_execute(
  proto : @ffi.Js,
  query : String,
  operation_name : String?,
) -> @ffi.Js =
  #| (p, query, operationName) => p.execute(operationName === undefined ? { kind: "query", query, variables: {} } : { kind: "query", operationName, query, variables: {} })

///|
extern "js" fn ffi_gql_const(
  mod_name : String,
  export_name : String,
) -> @ffi.Js =
  #| (modName, exportName) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/graphql/" + modName)[exportName];
  #| }

///|
extern "js" fn ffi_gql_group_middleware(g : @ffi.Js, mw : @ffi.Js) -> @ffi.Js =
  #| (g, mw) => g.middleware(mw)

///|
extern "js" fn ffi_gql_protocol_subscribe(
  proto : @ffi.Js,
  query : String,
  operation_name : String?,
) -> @ffi.Js =
  #| (p, query, operationName) => p.subscribe(operationName === undefined ? { kind: "subscription", query, variables: {} } : { kind: "subscription", operationName, query, variables: {} })

///|
extern "js" fn ffi_gql_protocol_has_url(proto : @ffi.Js) -> Bool =
  #| (p) => typeof (p && p.url) === "function"

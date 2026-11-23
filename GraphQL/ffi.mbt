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
extern "js" fn ffi_gql_resolver_request(
  key : @ffi.Js,
  resolver : @ffi.Js,
) -> @ffi.Js = "request"

///|
#module("effect/graphql/GraphQLClientError")
extern "js" fn ffi_is_gql_client_error(err : @ffi.Js) -> Bool = "isGraphQLClientError"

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
  #|   return String(err);
  #| }

///|
extern "js" fn ffi_gql_partial_data(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.data

///|
extern "js" fn ffi_gql_partial_errors(res : @ffi.Js) -> FixedArray[String] =
  #| (res) => Array.isArray(res.errors) ? res.errors.map((e) => typeof e.message === "string" ? e.message : String(e)) : []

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
  #| (req) => JSON.stringify(req.variables ?? null)

///|
extern "js" fn ffi_gql_scripted_answer(
  body_json : String,
  status : Int32,
) -> @ffi.Js =
  #| (bodyJson, status) => ({ body: JSON.parse(bodyJson), status })

///|
extern "js" fn ffi_gql_scripted_protocol(
  exec_fn : (@ffi.Js) -> @ffi.Js,
  empty_stream : @ffi.Js,
) -> @ffi.Js =
  #| (execute, emptyStream) => ({ execute, subscribe: () => emptyStream })

// Generated FFI declarations by scripts/gen-effect.mjs for GraphQL. Do not edit.

///|
#module("effect/graphql/GraphQL")
extern "js" fn ffi_is_operation(u : @ffi.Js) -> @ffi.Js = "isOperation"

///|
#module("effect/graphql/GraphQL")
extern "js" fn ffi_other_typename() -> @ffi.Js = "otherTypename"

///|
#module("effect/graphql/GraphQL")
extern "js" fn ffi_enum_literals(literals : @ffi.Js) -> @ffi.Js = "enumLiterals"

///|
#module("effect/graphql/GraphQLClient")
extern "js" fn ffi_client_pages(
  method_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "pages"

///|
#module("effect/graphql/GraphQLClient")
extern "js" fn ffi_client_items(
  method_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "items"

///|
#module("effect/graphql/GraphQLClientError")
extern "js" fn ffi_client_error_is_fatal_close_code(code : @ffi.Js) -> @ffi.Js = "isFatalCloseCode"

///|
#module("effect/graphql/GraphQLGroup")
extern "js" fn ffi_group_is_graph_ql_group(u : @ffi.Js) -> @ffi.Js = "isGraphQLGroup"

///|
#module("effect/graphql/GraphQLMiddleware")
extern "js" fn ffi_middleware_service() -> @ffi.Js = "Service"

///|
#module("effect/graphql/GraphQLMiddleware")
extern "js" fn ffi_middleware_map_request(f : @ffi.Js) -> @ffi.Js = "mapRequest"

///|
#module("effect/graphql/GraphQLProtocol")
extern "js" fn ffi_protocol_make_http(options : @ffi.Js) -> @ffi.Js = "makeHttp"

///|
#module("effect/graphql/GraphQLProtocol")
extern "js" fn ffi_protocol_make_web_socket(options : @ffi.Js) -> @ffi.Js = "makeWebSocket"

///|
#module("effect/graphql/GraphQLResolver")
extern "js" fn ffi_resolver_find_by_id(
  method_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "findById"

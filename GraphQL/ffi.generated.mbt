// Generated FFI declarations by scripts/gen-effect.mjs for GraphQL. Do not edit.

///|
#module("effect/graphql/GraphQL")
extern "js" fn ffi_is_operation(u : @ffi.Js) -> Bool = "isOperation"

///|
#module("effect/graphql/GraphQL")
extern "js" fn ffi_other_typename() -> GraphQLOtherTypenameOut = "otherTypename"

///|
#module("effect/graphql/GraphQL")
extern "js" fn ffi_enum_literals(literals : Literals) -> Refine = "enumLiterals"

///|
#module("effect/graphql/GraphQLClient")
extern "js" fn ffi_client_pages(
  method_ : OperationMethod,
  options : @ffi.Js,
) -> @ffi.Js = "pages"

///|
fn _gen_try_decode_union_2b3687bd(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "GraphQLClientError" => {
      let _e : Error = GraphQLError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
fn _gen_try_decode_union_2b3687bd_js(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(
      @Effect.raw_error_or_upstream(e.cast(), _gen_try_decode_union_2b3687bd),
    )
  }
}

///|
#module("effect/graphql/GraphQLClient")
extern "js" fn ffi_client_items(
  method_ : OperationMethod,
  options : @ffi.Js,
) -> @ffi.Js = "items"

///|
#module("effect/graphql/GraphQLClientError")
extern "js" fn ffi_client_error_is_fatal_close_code(code : Int32) -> Bool = "isFatalCloseCode"

///|
#module("effect/graphql/GraphQLGroup")
extern "js" fn ffi_group_is_graph_ql_group(u : @ffi.Js) -> Bool = "isGraphQLGroup"

///|
#module("effect/graphql/GraphQLMiddleware")
extern "js" fn ffi_middleware_service() -> GraphQLMiddlewareServiceOut = "Service"

///|
#module("effect/graphql/GraphQLMiddleware")
extern "js" fn ffi_middleware_map_request(
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> Implementation = "mapRequest"

///|
#module("effect/graphql/GraphQLProtocol")
extern "js" fn ffi_protocol_make_http(options : @ffi.Js) -> @ffi.Js = "makeHttp"

///|
#module("effect/graphql/GraphQLProtocol")
extern "js" fn ffi_protocol_make_web_socket(options : @ffi.Js) -> @ffi.Js = "makeWebSocket"

///|
#module("effect/graphql/GraphQLResolver")
extern "js" fn ffi_resolver_find_by_id(
  method_ : OperationMethod,
  options : @ffi.Js,
) -> RequestResolver = "findById"

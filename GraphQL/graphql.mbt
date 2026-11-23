///|
/// Classification of a `GraphQLError` failure (`GraphQLClientError.reason`).
#derive(Eq, Debug)
pub(all) enum GraphQLErrorKind {
  Response
  Transport
  Encode
  Decode
  Pagination
  Handler
}

///|
pub extend GraphQLErrorKind with Eq::{equal, not_equal}

///|
pub extend GraphQLErrorKind with Debug::{to_repr}

///|
pub impl Show for GraphQLErrorKind with fn output(self, logger) {
  let label = match self {
    Response => "ResponseError"
    Transport => "TransportError"
    Encode => "EncodeError"
    Decode => "DecodeError"
    Pagination => "PaginationError"
    Handler => "HandlerError"
  }
  logger.write_string(label)
}

///|
pub extend GraphQLErrorKind with Show::{to_string, output}

///|
fn kind_from_reason_tag(tag : String) -> GraphQLErrorKind {
  match tag {
    "ResponseError" => Response
    "TransportError" => Transport
    "EncodeError" => Encode
    "DecodeError" => Decode
    "PaginationError" => Pagination
    _ => Transport
  }
}

///|
/// Typed failure of a GraphQL client operation (`GraphQLClientError`).
#derive(Eq, Debug)
pub(all) suberror GraphQLError {
  GraphQLError(kind~ : GraphQLErrorKind, operation~ : String, message~ : String)
}

///|
pub extend GraphQLError with Eq::{equal, not_equal}

///|
pub extend GraphQLError with Debug::{to_repr}

///|
pub impl Show for GraphQLError with fn output(self, logger) {
  let GraphQLError(kind~, operation~, message~) = self
  logger.write_string("\{operation}: \{kind}: \{message}")
}

///|
pub extend GraphQLError with Show::{to_string, output}

///|
pub fn GraphQLError::response(
  operation~ : String,
  message~ : String,
) -> GraphQLError {
  GraphQLError(kind=Response, operation~, message~)
}

///|
pub fn GraphQLError::handler(
  operation~ : String,
  message~ : String,
) -> GraphQLError {
  GraphQLError(kind=Handler, operation~, message~)
}

///|
pub fn GraphQLError::kind(self : GraphQLError) -> GraphQLErrorKind {
  let GraphQLError(kind~, ..) = self
  kind
}

///|
pub fn GraphQLError::operation(self : GraphQLError) -> String {
  let GraphQLError(operation~, ..) = self
  operation
}

///|
pub fn GraphQLError::message(self : GraphQLError) -> String {
  let GraphQLError(message~, ..) = self
  message
}

///|
fn decode_gql_error(op_name : String, raw : @ffi.Js) -> @ffi.Js {
  if ffi_gql_is_boxed_err(raw) {
    ffi_gql_unbox_err(raw)
  } else if ffi_is_gql_client_error(raw) {
    let err = GraphQLError(
      kind=kind_from_reason_tag(ffi_gql_err_reason_tag(raw)),
      operation=ffi_gql_err_operation(raw, op_name),
      message=ffi_gql_err_message(raw),
    )
    @ffi.js(err)
  } else {
    let err = GraphQLError(
      kind=Transport,
      operation=op_name,
      message=@ffi.ffi_error_message(raw),
    )
    @ffi.js(err)
  }
}

///|
/// Decoded `data` accompanied by GraphQL field `errors` messages (`{ partial: true }`).
pub(all) struct PartialResult[A] {
  data : A
  errors : Array[String]
}

// ---- Operations & Subscriptions -------------------------------------------------

///|
/// Schema-backed GraphQL query or mutation contract (`GraphQL.Operation`).
#external
pub type Operation[Vars, Res]

///|
/// Schema-backed GraphQL subscription contract (`GraphQL.subscription`).
#external
pub type Subscription[Vars, Item]

///|
/// Define a typed GraphQL query (`GraphQL.query`).
pub fn[Vars, VEnc, Res, REnc] query(
  name : String,
  document~ : String,
  variables~ : @Schema.Schema[Vars, VEnc],
  result~ : @Schema.Schema[Res, REnc],
) -> Operation[Vars, Res] {
  ffi_gql_query(
    name,
    ffi_gql_op_opts(document, @ffi.js(variables), @ffi.js(result)),
  ).cast()
}

///|
/// Define a typed GraphQL query with no input variables (`Vars = Unit`).
pub fn[Res, REnc] query_no_vars(
  name : String,
  document~ : String,
  result~ : @Schema.Schema[Res, REnc],
) -> Operation[Unit, Res] {
  ffi_gql_mark_unit_vars(
    ffi_gql_query(
      name,
      ffi_gql_op_opts(document, @ffi.ffi_undefined(), @ffi.js(result)),
    ),
  ).cast()
}

///|
/// Define a typed GraphQL mutation (`GraphQL.mutation`).
pub fn[Vars, VEnc, Res, REnc] mutation(
  name : String,
  document~ : String,
  variables~ : @Schema.Schema[Vars, VEnc],
  result~ : @Schema.Schema[Res, REnc],
) -> Operation[Vars, Res] {
  ffi_gql_mutation(
    name,
    ffi_gql_op_opts(document, @ffi.js(variables), @ffi.js(result)),
  ).cast()
}

///|
/// Define a typed GraphQL mutation with no input variables (`Vars = Unit`).
pub fn[Res, REnc] mutation_no_vars(
  name : String,
  document~ : String,
  result~ : @Schema.Schema[Res, REnc],
) -> Operation[Unit, Res] {
  ffi_gql_mark_unit_vars(
    ffi_gql_mutation(
      name,
      ffi_gql_op_opts(document, @ffi.ffi_undefined(), @ffi.js(result)),
    ),
  ).cast()
}

///|
/// Define a typed GraphQL subscription (`GraphQL.subscription`).
pub fn[Vars, VEnc, Item, IEnc] subscription(
  name : String,
  document~ : String,
  variables~ : @Schema.Schema[Vars, VEnc],
  result~ : @Schema.Schema[Item, IEnc],
) -> Subscription[Vars, Item] {
  ffi_gql_subscription(
    name,
    ffi_gql_op_opts(document, @ffi.js(variables), @ffi.js(result)),
  ).cast()
}

///|
pub fn[Vars, Res] Operation::name(self : Operation[Vars, Res]) -> String {
  @ffi.ffi_get(@ffi.js(self), "name").cast()
}

///|
pub fn[Vars, Res] Operation::kind(self : Operation[Vars, Res]) -> String {
  @ffi.ffi_get(@ffi.js(self), "kind").cast()
}

///|
pub fn[Vars, Res] Operation::document(self : Operation[Vars, Res]) -> String {
  @ffi.ffi_get(@ffi.js(self), "document").cast()
}

///|
pub fn[Vars, Item] Subscription::name(
  self : Subscription[Vars, Item],
) -> String {
  @ffi.ffi_get(@ffi.js(self), "name").cast()
}

///|
pub fn[Vars, Item] Subscription::document(
  self : Subscription[Vars, Item],
) -> String {
  @ffi.ffi_get(@ffi.js(self), "document").cast()
}

// ---- Handler Registration & GraphQLGroup ----------------------------------------

///|
/// Erased mock/test handler registration bound from a typed `Operation` or `Subscription`.
pub struct HandlerEntry {
  priv name : String
  priv fn_js : @ffi.Js
}

///|
/// Bind a typed query or mutation handler for `GraphQLClient::make_test` / `layer_test`.
pub fn[Vars, Res] Operation::handler(
  self : Operation[Vars, Res],
  f : (Vars) -> @Effect.Effect[Res, GraphQLError, @Effect.NoEnv],
) -> HandlerEntry {
  let unit_vars = ffi_gql_is_unit_vars(@ffi.js(self))
  {
    name: self.name(),
    fn_js: @ffi.js(fn(raw_vars : @ffi.Js) -> @ffi.Js {
      let arg : @ffi.Js = if unit_vars { @ffi.js(()) } else { raw_vars }
      @ffi.ffi_map_error(@ffi.js(f(arg.cast())), ffi_gql_box_err)
    }),
  }
}

///|
/// Bind a typed subscription stream handler for `GraphQLClient::make_test` / `layer_test`.
pub fn[Vars, Item] Subscription::handler(
  self : Subscription[Vars, Item],
  f : (Vars) -> @Stream.Stream[Item, GraphQLError, @Effect.NoEnv],
) -> HandlerEntry {
  {
    name: self.name(),
    fn_js: @ffi.js(fn(raw_vars : @ffi.Js) -> @ffi.Js {
      @ffi.ffi_stream_map_error(@ffi.js(f(raw_vars.cast())), ffi_gql_box_err)
    }),
  }
}

///|
/// Collection of GraphQL operations (`effect/graphql/GraphQLGroup`).
#external
pub type GraphQLGroup

///|
pub fn GraphQLGroup::empty() -> GraphQLGroup {
  ffi_gql_group_empty().cast()
}

///|
pub fn[Vars, Res] GraphQLGroup::add(
  self : GraphQLGroup,
  op : Operation[Vars, Res],
) -> GraphQLGroup {
  ffi_gql_group_merge(@ffi.js(self), ffi_gql_group_single(@ffi.js(op))).cast()
}

///|
pub fn[Vars, Item] GraphQLGroup::add_subscription(
  self : GraphQLGroup,
  sub : Subscription[Vars, Item],
) -> GraphQLGroup {
  ffi_gql_group_merge(@ffi.js(self), ffi_gql_group_single(@ffi.js(sub))).cast()
}

///|
pub fn GraphQLGroup::merge(
  self : GraphQLGroup,
  other : GraphQLGroup,
) -> GraphQLGroup {
  ffi_gql_group_merge(@ffi.js(self), @ffi.js(other)).cast()
}

///|
pub fn GraphQLGroup::operation_names(self : GraphQLGroup) -> Array[String] {
  Array::from_fixed_array(ffi_gql_group_op_names(@ffi.js(self)))
}

// ---- GraphQLProtocol & GraphQLClient --------------------------------------------

///|
/// Transport protocol service for `GraphQLClient::make` (`effect/graphql/GraphQLProtocol`).
#external
pub type GraphQLProtocol

///|
pub impl @Effect.ServiceTag for GraphQLProtocol with fn service_id() {
  "effect/graphql/GraphQLProtocol"
}

///|
pub extend GraphQLProtocol with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasGraphQLProtocol {
  fn graphql_protocol_cap(Self) -> @Effect.Provided[GraphQLProtocol]
}

///|
pub impl HasGraphQLProtocol for @Effect.Provided[GraphQLProtocol] with fn graphql_protocol_cap(
  self,
) {
  self
}

///|
/// HTTP GraphQL transport layer (`GraphQLProtocol.layerHttp`).
pub fn[E, RIn : @Http.HasHttpClient] http_protocol_layer(
  url : String,
  query_get~ : Bool = false,
) -> @Effect.Layer[@Effect.Provided[GraphQLProtocol], E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[@Http.HttpClient] = @Http.HasHttpClient::http_client_cap
  @Effect.unsafe_layer_from_js(
    ffi_gql_layer_http(ffi_gql_http_opts(url, query_get)),
  )
}

///|
/// `graphql-transport-ws` WebSocket protocol layer (`GraphQLProtocol.layerWebSocket`).
pub fn[E, RIn : @Socket.HasWebSocketConstructor] websocket_protocol_layer(
  url : String,
) -> @Effect.Layer[@Effect.Provided[GraphQLProtocol], E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[@Socket.WebSocketConstructor] = @Socket.HasWebSocketConstructor::web_socket_constructor_cap
  @Effect.unsafe_layer_from_js(ffi_gql_layer_ws(ffi_gql_ws_opts(url)))
}

///|
/// Encoded GraphQL wire request inspected by `scripted_protocol_layer`.
pub(all) struct GraphQLRequestView {
  operation_name : String
  kind : String
  query : String
  variables_json : String
}

///|
/// Build an in-memory `GraphQLProtocol` layer answering raw JSON GraphQL envelopes
/// (ideal for testing Schema encoding/decoding, `ResponseError`, and `Resolver` batching).
pub fn[E, RIn] scripted_protocol_layer(
  execute : (GraphQLRequestView) -> @Effect.Effect[
    String,
    @Effect.NoError,
    @Effect.NoEnv,
  ],
  status~ : Int32 = 200,
) -> @Effect.Layer[@Effect.Provided[GraphQLProtocol], E, RIn] {
  let empty_items : FixedArray[@ffi.Js] = []
  let empty_stream = @ffi.ffi_stream_from_array(empty_items)
  let proto : GraphQLProtocol = ffi_gql_scripted_protocol(
    fn(req) {
      let view : GraphQLRequestView = {
        operation_name: ffi_gql_req_op_name(req),
        kind: ffi_gql_req_kind(req),
        query: ffi_gql_req_query(req),
        variables_json: ffi_gql_req_vars_json(req),
      }
      @ffi.ffi_map(@ffi.js(execute(view)), fn(body_js) {
        let body_str : String = body_js.cast()
        ffi_gql_scripted_answer(body_str, status)
      })
    },
    empty_stream,
  ).cast()
  @Effect.Layer::succeed(proto)
}

///|
/// Typed GraphQL client service & handle (`effect/graphql/GraphQLClient`).
#external
pub type GraphQLClient

///|
pub impl @Effect.ServiceTag for GraphQLClient with fn service_id() {
  "effect/graphql/GraphQLClient"
}

///|
pub extend GraphQLClient with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasGraphQLClient {
  fn graphql_client_cap(Self) -> @Effect.Provided[GraphQLClient]
}

///|
pub impl HasGraphQLClient for @Effect.Provided[GraphQLClient] with fn graphql_client_cap(
  self,
) {
  self
}

///|
pub fn[E, R : HasGraphQLClient] graphql_client() -> @Effect.Effect[
  GraphQLClient,
  E,
  R,
] {
  @Effect.service(HasGraphQLClient::graphql_client_cap)
}

///|
fn entries_object(entries : Array[HandlerEntry]) -> @ffi.Js {
  let pairs = Array::makei(entries.length(), fn(i) {
    @ffi.ffi_pair(@ffi.js(entries[i].name), entries[i].fn_js)
  })
  ffi_gql_from_entries(FixedArray::from_array(pairs))
}

///|
/// Construct a protocol-backed `GraphQLClient` (`GraphQLClient.make`).
pub fn[E, R : HasGraphQLProtocol] GraphQLClient::make(
  group : GraphQLGroup,
) -> @Effect.Effect[GraphQLClient, E, R] {
  let _cap : (R) -> @Effect.Provided[GraphQLProtocol] = HasGraphQLProtocol::graphql_protocol_cap
  @Effect.unsafe_from_js(ffi_gql_client_make(@ffi.js(group)))
}

///|
/// Construct an in-memory mock `GraphQLClient` directly from typed `HandlerEntry` stubs (`GraphQLClient.makeTest`).
pub fn GraphQLClient::make_test(
  group : GraphQLGroup,
  handlers : Array[HandlerEntry],
) -> GraphQLClient {
  ffi_gql_client_make_test(@ffi.js(group))(entries_object(handlers)).cast()
}

///|
/// Build a `Layer` providing `GraphQLClient` backed by typed test handlers (`GraphQLClient.layerTest`).
pub fn[E, RIn] GraphQLClient::layer_test(
  group : GraphQLGroup,
  handlers : Array[HandlerEntry],
) -> @Effect.Layer[@Effect.Provided[GraphQLClient], E, RIn] {
  let svc_key = @ffi.ffi_service_key_cached("effect/graphql/GraphQLClient")
  @Effect.unsafe_layer_from_js(
    ffi_gql_client_layer_test(svc_key, @ffi.js(group))(entries_object(handlers)),
  )
}

///|
/// Execute a typed query or mutation against `self`.
pub fn[Vars, Res, R] GraphQLClient::execute(
  self : GraphQLClient,
  op : Operation[Vars, Res],
  variables : Vars,
) -> @Effect.Effect[Res, GraphQLError, R] {
  let op_name = op.name()
  let vars_js : @ffi.Js = if ffi_gql_is_unit_vars(@ffi.js(op)) {
    @ffi.ffi_undefined()
  } else {
    @ffi.js(variables)
  }
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(ffi_gql_call(@ffi.js(self), op_name, vars_js, false), fn(
      e,
    ) {
      decode_gql_error(op_name, e)
    }),
  )
}

///|
/// Execute a typed query or mutation with `{ partial: true }`, returning decoded
/// `data` alongside any field-level GraphQL `errors`.
pub fn[Vars, Res, R] GraphQLClient::execute_partial(
  self : GraphQLClient,
  op : Operation[Vars, Res],
  variables : Vars,
) -> @Effect.Effect[PartialResult[Res], GraphQLError, R] {
  let op_name = op.name()
  let vars_js : @ffi.Js = if ffi_gql_is_unit_vars(@ffi.js(op)) {
    @ffi.ffi_undefined()
  } else {
    @ffi.js(variables)
  }
  let raw = ffi_gql_call(@ffi.js(self), op_name, vars_js, true)
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(raw, fn(e) { decode_gql_error(op_name, e) }),
      fn(res) {
        let out : PartialResult[Res] = {
          data: ffi_gql_partial_data(res).cast(),
          errors: Array::from_fixed_array(ffi_gql_partial_errors(res)),
        }
        @ffi.js(out)
      },
    ),
  )
}

///|
/// Subscribe to a typed GraphQL `Subscription` stream on `self`.
pub fn[Vars, Item, R] GraphQLClient::subscribe(
  self : GraphQLClient,
  sub : Subscription[Vars, Item],
  variables : Vars,
) -> @Stream.Stream[Item, GraphQLError, R] {
  let sub_name = sub.name()
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(
      ffi_gql_subscribe(@ffi.js(self), sub_name, @ffi.js(variables)),
      fn(e) { decode_gql_error(sub_name, e) },
    ),
  )
}

// ---- Batched GraphQLResolver ----------------------------------------------------

///|
/// Batched data-loader resolver backed by a `GraphQLClient` operation (`effect/graphql/GraphQLResolver`).
#external
pub type Resolver[Key, Item]

///|
/// Create a positional batch `Resolver` (`GraphQLResolver.ordered`) that coalesces
/// concurrent lookups and deduplicates identical keys per batch.
pub fn[Key, Vars, Res, Item] Resolver::ordered(
  client : GraphQLClient,
  op : Operation[Vars, Res],
  variables~ : (Array[Key]) -> Vars,
  extract~ : (Res) -> Array[Item],
) -> Resolver[Key, Item] {
  ffi_gql_ordered_resolver(
    ffi_gql_resolver_ordered,
    @ffi.js(client),
    op.name(),
    fn(raw_keys) {
      let keys = Array::makei(raw_keys.length(), fn(i) { raw_keys[i].cast() })
      @ffi.js(variables(keys))
    },
    fn(raw_res) {
      let items = extract(raw_res.cast())
      FixedArray::makei(items.length(), fn(i) { @ffi.js(items[i]) })
    },
    @ffi.ffi_map,
  ).cast()
}

///|
/// Request a single `key` through `self` (`GraphQLResolver.request`), batching
/// concurrent fiber calls automatically.
pub fn[Key, Item, R] Resolver::request(
  self : Resolver[Key, Item],
  key : Key,
) -> @Effect.Effect[Item, GraphQLError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(ffi_gql_resolver_request(@ffi.js(key), @ffi.js(self)), fn(
      e,
    ) {
      decode_gql_error("GraphQLResolver", e)
    }),
  )
}

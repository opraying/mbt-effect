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
  NotFound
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
    NotFound => "NotFoundError"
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
/// - **Upstream**: `effect/graphql/GraphQLClientError.ResponseError`
pub fn GraphQLError::response(
  operation~ : String,
  message~ : String,
) -> GraphQLError {
  GraphQLError(kind=Response, operation~, message~)
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn GraphQLError::handler(
  operation~ : String,
  message~ : String,
) -> GraphQLError {
  GraphQLError(kind=Handler, operation~, message~)
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn GraphQLError::not_found(
  operation~ : String,
  message~ : String,
) -> GraphQLError {
  GraphQLError(kind=NotFound, operation~, message~)
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn GraphQLError::kind(self : GraphQLError) -> GraphQLErrorKind {
  let GraphQLError(kind~, ..) = self
  kind
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn GraphQLError::operation(self : GraphQLError) -> String {
  let GraphQLError(operation~, ..) = self
  operation
}

///|
/// - **Upstream**: `effect/graphql/GraphQLClientError.isGraphQLClientError`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQLClientError#isGraphQLClientError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQLClientError.ts#L528
pub fn GraphQLError::message(self : GraphQLError) -> String {
  let GraphQLError(message~, ..) = self
  message
}

///|
let sample_gql_error : GraphQLError = GraphQLError(
  kind=Transport,
  operation="",
  message="",
)

///|
fn decode_gql_error_val(op_name : String, raw : @ffi.Js) -> GraphQLError {
  if @ffi.ffi_same_proto(raw, @ffi.js(sample_gql_error)) {
    raw.cast()
  } else if ffi_is_gql_client_error(raw) {
    GraphQLError(
      kind=kind_from_reason_tag(ffi_gql_err_reason_tag(raw)),
      operation=ffi_gql_err_operation(raw, op_name),
      message=ffi_gql_err_message(raw),
    )
  } else if ffi_is_no_such_element_error(raw) {
    GraphQLError(
      kind=NotFound,
      operation=op_name,
      message=@ffi.ffi_error_message(raw),
    )
  } else {
    GraphQLError(
      kind=Transport,
      operation=op_name,
      message=@ffi.ffi_error_message(raw),
    )
  }
}

///|
/// Full-fidelity decoder from a raw upstream `GraphQLClientError` into MoonBit
/// `GraphQLError` (preserving `kind`, `operation`, and `message`).
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/GraphQL`.
pub fn GraphQLError::from_raw(raw : @Effect.RawError) -> GraphQLError {
  decode_gql_error_val("", @ffi.js(raw))
}

///|
fn decode_gql_error(op_name : String, raw : @ffi.Js) -> @ffi.Js {
  if ffi_gql_is_boxed_err(raw) {
    let inner = ffi_gql_unbox_err(raw)
    if @ffi.ffi_same_proto(inner, @ffi.js(sample_gql_error)) {
      inner
    } else {
      @ffi.js(
        GraphQLError(
          kind=Handler,
          operation=op_name,
          message=@ffi.ffi_error_message(inner),
        ),
      )
    }
  } else if @ffi.ffi_same_proto(raw, @ffi.js(sample_gql_error)) {
    raw
  } else {
    @ffi.js(decode_gql_error_val(op_name, raw))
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
///
/// - **Upstream**: `effect/graphql/GraphQL.query`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQL#query
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQL.ts#L317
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
///
/// - **Upstream**: `effect/graphql/GraphQL.query`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQL#query
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQL.ts#L317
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
///
/// - **Upstream**: `effect/graphql/GraphQL.mutation`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQL#mutation
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQL.ts#L353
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
///
/// - **Upstream**: `effect/graphql/GraphQL.mutation`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQL#mutation
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQL.ts#L353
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
///
/// - **Upstream**: `effect/graphql/GraphQL.subscription`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQL#subscription
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQL.ts#L394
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
/// Define a typed GraphQL subscription with no input variables (`Vars = Unit`).
///
/// - **Upstream**: `effect/graphql/GraphQL.subscription`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQL#subscription
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQL.ts#L394
pub fn[Item, IEnc] subscription_no_vars(
  name : String,
  document~ : String,
  result~ : @Schema.Schema[Item, IEnc],
) -> Subscription[Unit, Item] {
  ffi_gql_mark_unit_vars(
    ffi_gql_subscription(
      name,
      ffi_gql_op_opts(document, @ffi.ffi_undefined(), @ffi.js(result)),
    ),
  ).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/GraphQL`.
pub fn[Vars, Res] Operation::name(self : Operation[Vars, Res]) -> String {
  @ffi.ffi_get(@ffi.js(self), "name").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/GraphQL`.
pub fn[Vars, Res] Operation::kind(self : Operation[Vars, Res]) -> String {
  @ffi.ffi_get(@ffi.js(self), "kind").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/GraphQL`.
pub fn[Vars, Res] Operation::document(self : Operation[Vars, Res]) -> String {
  @ffi.ffi_get(@ffi.js(self), "document").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/GraphQL`.
pub fn[Vars, Item] Subscription::name(
  self : Subscription[Vars, Item],
) -> String {
  @ffi.ffi_get(@ffi.js(self), "name").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/GraphQL`.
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
  priv is_subscription : Bool
  priv fn_js : @ffi.Js
}

///|
/// Service-ful mock/test handler registration whose execution requires environment `R`.
pub struct HandlerEntryIn[R] {
  priv name : String
  priv is_subscription : Bool
  priv fn_js : @ffi.Js
  priv _phantom : R?
}

///|
/// Lift a `NoEnv` `HandlerEntry` into any service environment `R`.
///
/// - **Extension**: GraphQL test handler lifting combinator in `opraying/effect/GraphQL`.
pub fn[R] HandlerEntry::lift(self : HandlerEntry) -> HandlerEntryIn[R] {
  {
    name: self.name,
    is_subscription: self.is_subscription,
    fn_js: self.fn_js,
    _phantom: None,
  }
}

///|
/// Bind a typed query or mutation handler for `GraphQLClient::make_test` / `layer_test`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/GraphQL`.
pub fn[Vars, Res] Operation::handler(
  self : Operation[Vars, Res],
  f : (Vars) -> @Effect.Effect[Res, GraphQLError, @Effect.NoEnv],
) -> HandlerEntry {
  let unit_vars = ffi_gql_is_unit_vars(@ffi.js(self))
  {
    name: self.name(),
    is_subscription: false,
    fn_js: @ffi.js(fn(raw_vars : @ffi.Js) -> @ffi.Js {
      let arg : @ffi.Js = if unit_vars { @ffi.js(()) } else { raw_vars }
      @ffi.ffi_map_error(@ffi.js(f(arg.cast())), ffi_gql_box_err)
    }),
  }
}

///|
/// Bind a service-ful query or mutation handler requiring `R` for `GraphQLClient::layer_test_in`.
///
/// - **Extension**: Service-ful GraphQL operation handler constructor in `opraying/effect/GraphQL`.
pub fn[Vars, Data, Err, R] Operation::handler_in(
  self : Operation[Vars, Data],
  f : (Vars) -> @Effect.Effect[Data, Err, R],
) -> HandlerEntryIn[R] {
  let unit_vars = ffi_gql_is_unit_vars(@ffi.js(self))
  {
    name: self.name(),
    is_subscription: false,
    fn_js: @ffi.js(fn(raw_vars : @ffi.Js) -> @ffi.Js {
      let arg : @ffi.Js = if unit_vars { @ffi.js(()) } else { raw_vars }
      @ffi.ffi_map_error(@ffi.js(f(arg.cast())), ffi_gql_box_err)
    }),
    _phantom: None,
  }
}

///|
/// Bind a typed subscription stream handler for `GraphQLClient::make_test` / `layer_test`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/GraphQL`.
pub fn[Vars, Item] Subscription::handler(
  self : Subscription[Vars, Item],
  f : (Vars) -> @Stream.Stream[Item, GraphQLError, @Effect.NoEnv],
) -> HandlerEntry {
  let unit_vars = ffi_gql_is_unit_vars(@ffi.js(self))
  {
    name: self.name(),
    is_subscription: true,
    fn_js: @ffi.js(fn(raw_vars : @ffi.Js) -> @ffi.Js {
      let arg : @ffi.Js = if unit_vars { @ffi.js(()) } else { raw_vars }
      @ffi.ffi_stream_map_error(@ffi.js(f(arg.cast())), ffi_gql_box_err)
    }),
  }
}

///|
/// Bind a service-ful subscription stream handler requiring `R` for `GraphQLClient::layer_test_in`.
///
/// - **Extension**: Service-ful GraphQL subscription handler constructor in `opraying/effect/GraphQL`.
pub fn[Vars, Data, Err, R] Subscription::handler_in(
  self : Subscription[Vars, Data],
  f : (Vars) -> @Stream.Stream[Data, Err, R],
) -> HandlerEntryIn[R] {
  let unit_vars = ffi_gql_is_unit_vars(@ffi.js(self))
  {
    name: self.name(),
    is_subscription: true,
    fn_js: @ffi.js(fn(raw_vars : @ffi.Js) -> @ffi.Js {
      let arg : @ffi.Js = if unit_vars { @ffi.js(()) } else { raw_vars }
      @ffi.ffi_stream_map_error(@ffi.js(f(arg.cast())), ffi_gql_box_err)
    }),
    _phantom: None,
  }
}

///|
/// Collection of GraphQL operations (`effect/graphql/GraphQLGroup`).
#external
pub type GraphQLGroup

///|
/// - **Upstream**: `effect/graphql/GraphQLGroup.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQLGroup#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQLGroup.ts#L115
pub fn GraphQLGroup::empty() -> GraphQLGroup {
  ffi_gql_group_empty().cast()
}

///|
/// - **Upstream**: `effect/graphql/GraphQLGroup.merge`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQLGroup#merge
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQLGroup.ts#L153
pub fn[Vars, Res] GraphQLGroup::add(
  self : GraphQLGroup,
  op : Operation[Vars, Res],
) -> GraphQLGroup {
  ffi_gql_group_merge(@ffi.js(self), ffi_gql_group_single(@ffi.js(op))).cast()
}

///|
/// - **Upstream**: `effect/graphql/GraphQLGroup.merge`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQLGroup#merge
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQLGroup.ts#L153
pub fn[Vars, Item] GraphQLGroup::add_subscription(
  self : GraphQLGroup,
  sub : Subscription[Vars, Item],
) -> GraphQLGroup {
  ffi_gql_group_merge(@ffi.js(self), ffi_gql_group_single(@ffi.js(sub))).cast()
}

///|
/// - **Upstream**: `effect/graphql/GraphQLGroup.merge`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQLGroup#merge
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQLGroup.ts#L153
pub fn GraphQLGroup::merge(
  self : GraphQLGroup,
  other : GraphQLGroup,
) -> GraphQLGroup {
  ffi_gql_group_merge(@ffi.js(self), @ffi.js(other)).cast()
}

///|
/// - **Upstream**: `effect/graphql/GraphQLGroup.GraphQLGroup.operations`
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
///
/// - **Upstream**: `effect/graphql/GraphQLProtocol.layerHttp`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQLProtocol#layerHttp
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQLProtocol.ts#L713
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
///
/// - **Upstream**: `effect/graphql/GraphQLProtocol.layerWebSocket`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQLProtocol#layerWebSocket
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQLProtocol.ts#L1542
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
fn make_request_view(req : @ffi.Js) -> GraphQLRequestView {
  {
    operation_name: ffi_gql_req_op_name(req),
    kind: ffi_gql_req_kind(req),
    query: ffi_gql_req_query(req),
    variables_json: ffi_gql_req_vars_json(req),
  }
}

///|
/// Build an in-memory `GraphQLProtocol` layer answering raw JSON GraphQL envelopes
/// for both queries/mutations (`execute`) and optional subscriptions (`subscribe`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/GraphQL`.
pub fn[E, RIn] scripted_protocol_layer(
  execute : (GraphQLRequestView) -> @Effect.Effect[
    String,
    @Effect.NoError,
    @Effect.NoEnv,
  ],
  subscribe? : (GraphQLRequestView) -> @Stream.Stream[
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
      let view = make_request_view(req)
      @ffi.ffi_map(@ffi.js(execute(view)), fn(body_js) {
        let body_str : String = body_js.cast()
        ffi_gql_scripted_answer(body_str, status)
      })
    },
    fn(req) {
      match subscribe {
        None => empty_stream
        Some(sub_fn) => {
          let view = make_request_view(req)
          @ffi.ffi_stream_map(@ffi.js(sub_fn(view)), fn(body_js) {
            let body_str : String = body_js.cast()
            ffi_gql_scripted_answer(body_str, status)
          })
        }
      }
    },
  ).cast()
  @Effect.Layer::succeed(proto)
}

///|
/// Build a service-ful in-memory `GraphQLProtocol` layer whose `execute` and optional
/// `subscribe` handlers may access services from `RIn`.
///
/// - **Extension**: Service-ful scripted `GraphQLProtocol` test layer in `opraying/effect/GraphQL`.
pub fn[E, RIn] scripted_protocol_layer_in(
  execute : (GraphQLRequestView) -> @Effect.Effect[String, @Effect.NoError, RIn],
  subscribe? : (GraphQLRequestView) -> @Stream.Stream[
    String,
    @Effect.NoError,
    RIn,
  ],
  status~ : Int32 = 200,
) -> @Effect.Layer[@Effect.Provided[GraphQLProtocol], E, RIn] {
  let svc_key = @ffi.ffi_service_key_cached("effect/graphql/GraphQLProtocol")
  let empty_items : FixedArray[@ffi.Js] = []
  let empty_stream = @ffi.ffi_stream_from_array(empty_items)
  let build = @ffi.ffi_map(@ffi.ffi_effect_context(), fn(ctx) {
    ffi_gql_scripted_protocol(
      fn(req) {
        let view = make_request_view(req)
        let eff = @ffi.ffi_map(@ffi.js(execute(view)), fn(body_js) {
          let body_str : String = body_js.cast()
          ffi_gql_scripted_answer(body_str, status)
        })
        @ffi.ffi_provide_layer(eff, ctx)
      },
      fn(req) {
        match subscribe {
          None => empty_stream
          Some(sub_fn) => {
            let view = make_request_view(req)
            let st = @ffi.ffi_stream_map(@ffi.js(sub_fn(view)), fn(body_js) {
              let body_str : String = body_js.cast()
              ffi_gql_scripted_answer(body_str, status)
            })
            ffi_gql_stream_provide(st, ctx)
          }
        }
      },
    )
  })
  @Effect.unsafe_layer_from_js(@ffi.ffi_layer_effect(svc_key, build))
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
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/GraphQL`.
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
///
/// - **Upstream**: `effect/graphql/GraphQLClient.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQLClient#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQLClient.ts#L274
pub fn[E, R : HasGraphQLProtocol] GraphQLClient::make(
  group : GraphQLGroup,
) -> @Effect.Effect[GraphQLClient, E, R] {
  let _cap : (R) -> @Effect.Provided[GraphQLProtocol] = HasGraphQLProtocol::graphql_protocol_cap
  @Effect.unsafe_from_js(ffi_gql_client_make(@ffi.js(group)))
}

///|
/// Construct an in-memory mock `GraphQLClient` directly from typed `HandlerEntry` stubs (`GraphQLClient.makeTest`).
///
/// - **Upstream**: `effect/graphql/GraphQLClient.makeTest`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQLClient#makeTest
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQLClient.ts#L841
pub fn GraphQLClient::make_test(
  group : GraphQLGroup,
  handlers : Array[HandlerEntry],
) -> GraphQLClient {
  ffi_gql_client_make_test(@ffi.js(group))(entries_object(handlers)).cast()
}

///|
/// Build a `Layer` providing `GraphQLClient` backed by typed test handlers (`GraphQLClient.layerTest`).
///
/// - **Upstream**: `effect/graphql/GraphQLClient.layerTest`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQLClient#layerTest
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQLClient.ts#L892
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
/// Build a service-ful `Layer` providing `GraphQLClient` backed by typed test handlers
/// whose execution requires services in `RIn`.
///
/// - **Extension**: Service-ful GraphQL mock client layer builder in `opraying/effect/GraphQL`.
pub fn[E, RIn] GraphQLClient::layer_test_in(
  group : GraphQLGroup,
  handlers : ArrayView[HandlerEntryIn[RIn]],
) -> @Effect.Layer[@Effect.Provided[GraphQLClient], E, RIn] {
  let svc_key = @ffi.ffi_service_key_cached("effect/graphql/GraphQLClient")
  let build = @ffi.ffi_map(@ffi.ffi_effect_context(), fn(ctx) {
    let pairs : FixedArray[@ffi.Js] = FixedArray::makei(handlers.length(), fn(
      i,
    ) {
      let h = handlers[i]
      let wrapped = if h.is_subscription {
        ffi_gql_wrap_handler_ctx(h.fn_js, ctx, ffi_gql_stream_provide)
      } else {
        ffi_gql_wrap_handler_ctx(h.fn_js, ctx, @ffi.ffi_provide_layer)
      }
      @ffi.ffi_pair(@ffi.js(h.name), wrapped)
    })
    ffi_gql_client_make_test(@ffi.js(group))(ffi_gql_from_entries(pairs))
  })
  @Effect.unsafe_layer_from_js(@ffi.ffi_layer_effect(svc_key, build))
}

///|
/// Execute a typed query or mutation against `self`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/GraphQL`.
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/GraphQL`.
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/GraphQL`.
pub fn[Vars, Item, R] GraphQLClient::subscribe(
  self : GraphQLClient,
  sub : Subscription[Vars, Item],
  variables : Vars,
) -> @Stream.Stream[Item, GraphQLError, R] {
  let sub_name = sub.name()
  let vars_js : @ffi.Js = if ffi_gql_is_unit_vars(@ffi.js(sub)) {
    @ffi.ffi_undefined()
  } else {
    @ffi.js(variables)
  }
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(
      ffi_gql_subscribe(@ffi.js(self), sub_name, vars_js),
      fn(e) { decode_gql_error(sub_name, e) },
    ),
  )
}

// ---- Cursor Pagination (`GraphQLClient.pages` / `items`) ------------------------

///|
/// Cursor pagination metadata (`pageInfo`) for `GraphQLClient::pages` and `GraphQLClient::items`.
#derive(Eq, Debug)
pub(all) struct PageInfo {
  has_next_page : Bool
  end_cursor : String?
}

///|
pub extend PageInfo with Eq::{equal, not_equal}

///|
pub extend PageInfo with Debug::{to_repr}

///|
/// One cursor-paginated connection returned by a GraphQL query (`pageInfo` + `nodes`).
pub(all) struct Connection[Item] {
  page_info : PageInfo
  nodes : Array[Item]
}

///|
/// Page forward through a cursor-paginated GraphQL connection, emitting one `Connection[Item]`
/// per page (`GraphQLClient.pages`).
///
/// - **Upstream**: `effect/graphql/GraphQLClient.pages`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQLClient#pages
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQLClient.ts#L628
pub fn[Vars, Res, Item, R] GraphQLClient::pages(
  self : GraphQLClient,
  op : Operation[Vars, Res],
  variables~ : (String?) -> Vars,
  connection~ : (Res) -> Connection[Item]?,
) -> @Stream.Stream[Connection[Item], GraphQLError, R] {
  let op_name = op.name()
  let raw = ffi_gql_paginate(
    ffi_gql_client_pages,
    @ffi.js(self),
    op_name,
    fn(after_js) {
      let after : String? = if @ffi.ffi_is_nullish(after_js) {
        None
      } else {
        Some(after_js.cast())
      }
      @ffi.js(variables(after))
    },
    fn(res_js) {
      match connection(res_js.cast()) {
        None => @ffi.ffi_null()
        Some(conn) => {
          let cursor_js : @ffi.Js = match conn.page_info.end_cursor {
            Some(c) => @ffi.js(c)
            None => @ffi.ffi_null()
          }
          ffi_gql_make_js_page_conn(
            conn.page_info.has_next_page,
            cursor_js,
            @ffi.js(conn),
          )
        }
      }
    },
  )
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map(
      @ffi.ffi_stream_map_error(raw, fn(e) { decode_gql_error(op_name, e) }),
      ffi_gql_unwrap_js_page_conn,
    ),
  )
}

///|
/// Page forward through a cursor-paginated GraphQL connection, flattening each page's `nodes`
/// into a single typed `Stream[Item, GraphQLError, R]` (`GraphQLClient.items`).
///
/// - **Upstream**: `effect/graphql/GraphQLClient.items`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQLClient#items
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQLClient.ts#L727
pub fn[Vars, Res, Item, R] GraphQLClient::items(
  self : GraphQLClient,
  op : Operation[Vars, Res],
  variables~ : (String?) -> Vars,
  connection~ : (Res) -> Connection[Item]?,
) -> @Stream.Stream[Item, GraphQLError, R] {
  let op_name = op.name()
  let raw = ffi_gql_paginate(
    ffi_gql_client_items,
    @ffi.js(self),
    op_name,
    fn(after_js) {
      let after : String? = if @ffi.ffi_is_nullish(after_js) {
        None
      } else {
        Some(after_js.cast())
      }
      @ffi.js(variables(after))
    },
    fn(res_js) {
      match connection(res_js.cast()) {
        None => @ffi.ffi_null()
        Some(conn) => {
          let cursor_js : @ffi.Js = match conn.page_info.end_cursor {
            Some(c) => @ffi.js(c)
            None => @ffi.ffi_null()
          }
          let nodes : FixedArray[@ffi.Js] = FixedArray::makei(
            conn.nodes.length(),
            fn(i) { @ffi.js(conn.nodes[i]) },
          )
          ffi_gql_make_js_items_conn(
            conn.page_info.has_next_page,
            cursor_js,
            nodes,
          )
        }
      }
    },
  )
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(raw, fn(e) { decode_gql_error(op_name, e) }),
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
///
/// - **Upstream**: `effect/graphql/GraphQLResolver.ordered`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQLResolver#ordered
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQLResolver.ts#L341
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
/// Create a key-matched batch `Resolver` (`GraphQLResolver.findById`) that coalesces
/// concurrent lookups even when results arrive out of order or omit missing keys.
/// Missing keys fail with `GraphQLError(kind=NotFound, ...)`.
///
/// - **Upstream**: `effect/graphql/GraphQLResolver.findById`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQLResolver#findById
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQLResolver.ts#L474
pub fn[Key, Vars, Res, Item] Resolver::find_by_id(
  client : GraphQLClient,
  op : Operation[Vars, Res],
  key~ : (Item) -> Key,
  variables~ : (Array[Key]) -> Vars,
  extract~ : (Res) -> Array[Item],
) -> Resolver[Key, Item] {
  ffi_gql_find_by_id_resolver(
    ffi_gql_resolver_find_by_id,
    @ffi.js(client),
    op.name(),
    fn(raw_item) { @ffi.js(key(raw_item.cast())) },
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
///
/// - **Upstream**: `effect/graphql/GraphQLResolver.request`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/graphql/GraphQLResolver#request
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/graphql/GraphQLResolver.ts#L130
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

///|
/// Return the middleware key names registered directly on this `GraphQLGroup`.
///
/// - **Upstream**: `effect/graphql/GraphQLGroup.GraphQLGroup.middlewares`
pub fn GraphQLGroup::middleware_keys(self : GraphQLGroup) -> Array[String] {
  Array::from_fixed_array(ffi_gql_group_mw_keys(@ffi.js(self)))
}

///|
/// Execute a raw GraphQL operation directly against a `GraphQLProtocol` service
/// and decode its response payload as `Json`.
///
/// - **Upstream**: `effect/graphql/GraphQLProtocol.GraphQLProtocol.execute`
pub fn[R] GraphQLProtocol::execute_json(
  self : GraphQLProtocol,
  query~ : String,
  operation_name? : String,
) -> @Effect.Effect[Json, GraphQLError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_gql_protocol_execute(@ffi.js(self), query, operation_name),
        fn(e) { decode_gql_error("GraphQLProtocol", e) },
      ),
      fn(raw) { @ffi.js(@ffi.ffi_js_to_json(raw)) },
    ),
  )
}

///|
/// Construct a `GraphQLError` representing a transport failure (`effect/graphql/GraphQLClientError.TransportError`).
///
/// - **Upstream**: `effect/graphql/GraphQLClientError.TransportError`
pub fn GraphQLError::transport(
  operation~ : String,
  message~ : String,
) -> GraphQLError {
  GraphQLError(kind=Transport, operation~, message~)
}

///|
/// Construct a `GraphQLError` representing a request encoding failure (`effect/graphql/GraphQLClientError.EncodeError`).
///
/// - **Upstream**: `effect/graphql/GraphQLClientError.EncodeError`
pub fn GraphQLError::encode(
  operation~ : String,
  message~ : String,
) -> GraphQLError {
  GraphQLError(kind=Encode, operation~, message~)
}

///|
/// Construct a `GraphQLError` representing a response decoding failure (`effect/graphql/GraphQLClientError.DecodeError`).
///
/// - **Upstream**: `effect/graphql/GraphQLClientError.DecodeError`
pub fn GraphQLError::decode(
  operation~ : String,
  message~ : String,
) -> GraphQLError {
  GraphQLError(kind=Decode, operation~, message~)
}

///|
/// Construct a `GraphQLError` representing a cursor pagination failure (`effect/graphql/GraphQLClientError.PaginationError`).
///
/// - **Upstream**: `effect/graphql/GraphQLClientError.PaginationError`
pub fn GraphQLError::pagination(
  operation~ : String,
  message~ : String,
) -> GraphQLError {
  GraphQLError(kind=Pagination, operation~, message~)
}

///|
/// Attach a `GraphQLMiddleware` service tag to `self` (`GraphQLGroup.middleware`).
///
/// - **Upstream**: `effect/graphql/GraphQLGroup.GraphQLGroup.middleware`
pub fn GraphQLGroup::with_middleware(
  self : GraphQLGroup,
  middleware : GraphQLMiddlewareServiceOut,
) -> GraphQLGroup {
  ffi_gql_group_middleware(@ffi.js(self), @ffi.js(middleware)).cast()
}

///|
/// Schema for a raw GraphQL `ExecutionResult` envelope (`effect/graphql/GraphQLProtocol.ExecutionResult`).
///
/// - **Upstream**: `effect/graphql/GraphQLProtocol.ExecutionResult`
pub fn execution_result_schema() -> @Schema.Schema[Json, @Schema.Unknown] {
  @Schema.unsafe_from_js(ffi_gql_const("GraphQLProtocol", "ExecutionResult"))
}

///|
/// Execute a raw GraphQL subscription against a `GraphQLProtocol` service
/// and decode each streamed event as `Json` (`GraphQLProtocol.subscribe`).
///
/// - **Upstream**: `effect/graphql/GraphQLProtocol.GraphQLProtocol.subscribe`
pub fn[R] GraphQLProtocol::subscribe_json(
  self : GraphQLProtocol,
  query~ : String,
  operation_name? : String,
) -> @Stream.Stream[Json, GraphQLError, R] {
  let raw = ffi_gql_protocol_subscribe(@ffi.js(self), query, operation_name)
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map(
      @ffi.ffi_stream_map_error(raw, fn(e) {
        decode_gql_error("GraphQLProtocol", e)
      }),
      fn(item) { @ffi.js(@ffi.ffi_js_to_json(item)) },
    ),
  )
}

///|
/// Return `true` when `self` provides a URL resolver (`GraphQLProtocol.url`).
///
/// - **Upstream**: `effect/graphql/GraphQLProtocol.GraphQLProtocol.url`
pub fn GraphQLProtocol::has_url_resolver(self : GraphQLProtocol) -> Bool {
  ffi_gql_protocol_has_url(@ffi.js(self))
}

///|
/// Return `true` when upstream `GraphQLClient.defaultSubscriptionRetry` schedule is available.
///
/// - **Upstream**: `effect/graphql/GraphQLClient.defaultSubscriptionRetry`
pub fn GraphQLClient::has_default_subscription_retry() -> Bool {
  !@ffi.ffi_is_undefined(
    ffi_gql_const("GraphQLClient", "defaultSubscriptionRetry"),
  )
}

///|
/// Return `true` when upstream `GraphQLResolver.aliased` helper is available.
///
/// - **Upstream**: `effect/graphql/GraphQLResolver.aliased`
pub fn Resolver::supports_aliased_batching() -> Bool {
  !@ffi.ffi_is_undefined(ffi_gql_const("GraphQLResolver", "aliased"))
}

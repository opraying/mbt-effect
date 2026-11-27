// Curated MoonBit API for effect/chat/* (ChatError, composite environments,
// service-ful ChatHandler layers, typed ChatTest & ChatService helpers).

///|
/// Structured reason for a `ChatError` (`effect/chat/ChatError.ChatErrorReason`).
#derive(Eq, Debug)
pub(all) enum ChatErrorReason {
  RateLimited(retry_after_ms~ : Double?)
  Unsupported(capability~ : String)
  Transport(retry~ : String)
  PlatformUnavailable(retry~ : String)
  NoAdapter
  Unauthenticated
  Forbidden
  NotFound
  TooLarge(subject~ : String?)
  InvalidRequest
  InvalidResponse
  Unknown(String)
}

///|
pub extend ChatErrorReason with Eq::{equal, not_equal}

///|
pub extend ChatErrorReason with Debug::{to_repr}

///|
pub impl Show for ChatErrorReason with fn output(self, logger) {
  let s = match self {
    RateLimited(retry_after_ms=Some(ms)) => "RateLimited(\{ms}ms)"
    RateLimited(retry_after_ms=None) => "RateLimited"
    Unsupported(capability~) => "Unsupported(\{capability})"
    Transport(retry~) => "Transport(\{retry})"
    PlatformUnavailable(retry~) => "PlatformUnavailable(\{retry})"
    NoAdapter => "NoAdapter"
    Unauthenticated => "Unauthenticated"
    Forbidden => "Forbidden"
    NotFound => "NotFound"
    TooLarge(subject=Some(sub)) => "TooLarge(\{sub})"
    TooLarge(subject=None) => "TooLarge"
    InvalidRequest => "InvalidRequest"
    InvalidResponse => "InvalidResponse"
    Unknown(tag) => tag
  }
  logger.write_string(s)
}

///|
pub extend ChatErrorReason with Show::{to_string, output}

///|
fn chat_error_reason_to_js(reason : ChatErrorReason) -> @ffi.Js {
  match reason {
    RateLimited(retry_after_ms=Some(ms)) =>
      ffi_chat_reason_to_js(
        "RateLimited",
        "retry",
        "retryAfter",
        @ffi.ffi_duration_from_millis(ms),
      )
    RateLimited(retry_after_ms=None) =>
      ffi_chat_reason_to_js("RateLimited", "retry", "", @ffi.ffi_undefined())
    Unsupported(capability~) =>
      ffi_chat_reason_to_js(
        "Unsupported",
        "denied",
        "capability",
        @ffi.js(capability),
      )
    Transport(retry~) =>
      ffi_chat_reason_to_js("Transport", retry, "", @ffi.ffi_undefined())
    PlatformUnavailable(retry~) =>
      ffi_chat_reason_to_js(
        "PlatformUnavailable",
        retry,
        "",
        @ffi.ffi_undefined(),
      )
    NoAdapter =>
      ffi_chat_reason_to_js("NoAdapter", "denied", "", @ffi.ffi_undefined())
    Unauthenticated =>
      ffi_chat_reason_to_js(
        "Unauthenticated",
        "denied",
        "",
        @ffi.ffi_undefined(),
      )
    Forbidden =>
      ffi_chat_reason_to_js("Forbidden", "denied", "", @ffi.ffi_undefined())
    NotFound =>
      ffi_chat_reason_to_js("NotFound", "denied", "", @ffi.ffi_undefined())
    TooLarge(subject=Some(sub)) =>
      ffi_chat_reason_to_js("TooLarge", "denied", "subject", @ffi.js(sub))
    TooLarge(subject=None) =>
      ffi_chat_reason_to_js("TooLarge", "denied", "", @ffi.ffi_undefined())
    InvalidRequest =>
      ffi_chat_reason_to_js(
        "InvalidRequest",
        "denied",
        "",
        @ffi.ffi_undefined(),
      )
    InvalidResponse =>
      ffi_chat_reason_to_js(
        "InvalidResponse",
        "denied",
        "",
        @ffi.ffi_undefined(),
      )
    Unknown(tag) =>
      ffi_chat_reason_to_js(tag, "uncertain", "", @ffi.ffi_undefined())
  }
}

///|
/// Decoded `effect/chat/ChatError.ChatError`.
#derive(Eq, Debug)
pub(all) suberror ChatError {
  ChatError(reason~ : ChatErrorReason, message~ : String)
}

///|
pub extend ChatError with Eq::{equal, not_equal}

///|
pub extend ChatError with Debug::{to_repr}

///|
pub impl Show for ChatError with fn output(self, logger) {
  let ChatError(reason~, message~) = self
  if message.length() > 0 {
    logger.write_string("\{reason}: \{message}")
  } else {
    logger.write_string(reason.to_string())
  }
}

///|
pub extend ChatError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn ChatError::reason(self : ChatError) -> ChatErrorReason {
  let ChatError(reason~, ..) = self
  reason
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn ChatError::message(self : ChatError) -> String {
  let ChatError(message~, ..) = self
  message
}

///|
/// Construct a `ChatError` from decoded upstream error parts.
///
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn ChatError::from_upstream(
  tag : String,
  reason : String?,
  message : String,
) -> ChatError {
  let r : ChatErrorReason = match reason {
    Some("RateLimited") => RateLimited(retry_after_ms=None)
    Some("Unsupported") => Unsupported(capability="")
    Some("Transport") => Transport(retry="uncertain")
    Some("PlatformUnavailable") => PlatformUnavailable(retry="retry")
    Some("NoAdapter") => NoAdapter
    Some("Unauthenticated") => Unauthenticated
    Some("Forbidden") => Forbidden
    Some("NotFound") => NotFound
    Some("TooLarge") => TooLarge(subject=None)
    Some("InvalidRequest") => InvalidRequest
    Some("InvalidResponse") => InvalidResponse
    Some(other) => Unknown(other)
    None => Unknown(tag)
  }
  ChatError(reason=r, message~)
}

///|
let chat_err_sample : ChatError = ChatError(
  reason=Unknown("ChatError"),
  message="",
)

///|
fn is_mbt_chat_error(e : @ffi.Js) -> Bool {
  @ffi.ffi_same_proto(e, @ffi.js(chat_err_sample))
}

///|
fn decode_chat_error_val(raw_e : @ffi.Js) -> ChatError {
  if is_mbt_chat_error(raw_e) {
    return raw_e.cast()
  }
  let e = ffi_chat_error_unwrap(raw_e)
  if is_mbt_chat_error(e) {
    return e.cast()
  }
  let raw_reason = @ffi.ffi_reason_value(e)
  let reason : ChatErrorReason = match @ffi.ffi_reason_tag(e) {
    Some("RateLimited") => {
      let ra_js = ffi_chat_reason_retry_after_ms(
        raw_reason, @ffi.ffi_duration_millis,
      )
      let retry_after_ms : Double? = if @ffi.ffi_is_nullish(ra_js) {
        None
      } else {
        Some(ra_js.cast())
      }
      RateLimited(retry_after_ms~)
    }
    Some("Unsupported") =>
      Unsupported(
        capability=match ffi_chat_reason_str_field(raw_reason, "capability") {
          Some(c) => c
          None => ""
        },
      )
    Some("Transport") =>
      Transport(
        retry=match ffi_chat_reason_str_field(raw_reason, "retry") {
          Some(r) => r
          None => "uncertain"
        },
      )
    Some("PlatformUnavailable") =>
      PlatformUnavailable(
        retry=match ffi_chat_reason_str_field(raw_reason, "retry") {
          Some(r) => r
          None => "retry"
        },
      )
    Some("NoAdapter") => NoAdapter
    Some("Unauthenticated") => Unauthenticated
    Some("Forbidden") => Forbidden
    Some("NotFound") => NotFound
    Some("TooLarge") =>
      TooLarge(subject=ffi_chat_reason_str_field(raw_reason, "subject"))
    Some("InvalidRequest") => InvalidRequest
    Some("InvalidResponse") => InvalidResponse
    Some(other) => Unknown(other)
    None =>
      match @ffi.ffi_error_tag(e) {
        Some(t) => Unknown(t)
        None => Unknown("ChatError")
      }
  }
  ChatError(reason~, message=@ffi.ffi_error_message(e))
}

///|
/// Full-fidelity decoder from a raw upstream `ChatError` (or `ChatMarkdownError`)
/// into MoonBit `ChatError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Chat`.
pub fn ChatError::from_raw(raw : @Effect.RawError) -> ChatError {
  decode_chat_error_val(@ffi.js(raw))
}

///|
fn decode_chat_error(e : @ffi.Js) -> @ffi.Js {
  @ffi.js(decode_chat_error_val(e))
}

// ---- Composite Environments -----------------------------------------------------

///|
/// Composite environment provided by `chat_layer()` (`ChatService | Registry`).
#warnings("-struct_never_constructed")
pub struct ChatEnv {
  chat : @Effect.Provided[ChatService]
  registry : @Effect.Provided[Registry]
}

///|
pub impl HasChatService for ChatEnv with fn chat_service_cap(self) {
  self.chat
}

///|
pub extend ChatEnv with HasChatService::{chat_service_cap}

///|
pub impl HasRegistry for ChatEnv with fn registry_cap(self) {
  self.registry
}

///|
pub extend ChatEnv with HasRegistry::{registry_cap}

///|
/// Composite environment provided by `chat_test_layer()`
/// (`ChatService | ChatTest | Registry`).
#warnings("-struct_never_constructed")
pub struct ChatTestEnv {
  chat : @Effect.Provided[ChatService]
  chat_test : @Effect.Provided[ChatTest]
  registry : @Effect.Provided[Registry]
}

///|
pub impl HasChatService for ChatTestEnv with fn chat_service_cap(self) {
  self.chat
}

///|
pub extend ChatTestEnv with HasChatService::{chat_service_cap}

///|
pub impl HasChatTest for ChatTestEnv with fn chat_test_cap(self) {
  self.chat_test
}

///|
pub extend ChatTestEnv with HasChatTest::{chat_test_cap}

///|
pub impl HasRegistry for ChatTestEnv with fn registry_cap(self) {
  self.registry
}

///|
pub extend ChatTestEnv with HasRegistry::{registry_cap}

///|
/// Layer providing both `ChatService` and `Registry` (`effect/chat/Chat.layer`).
///
/// - **Upstream**: `effect/chat/Chat.layer`
pub fn[E, RIn] chat_layer() -> @Effect.Layer[ChatEnv, E, RIn] {
  @Effect.Layer::unsafe_from_promise(ffi_curated_chat_layer)
}

///|
/// Layer providing `ChatService`, `ChatTest`, and `Registry` in memory
/// (`effect/chat/ChatTest.layer`).
///
/// - **Upstream**: `effect/chat/ChatTest.layer`
pub fn[E, RIn] chat_test_layer(
  platform? : String,
  self_id? : String,
  capabilities? : ArrayView[String],
  interaction_deadline? : @Effect.Duration,
) -> @Effect.Layer[ChatTestEnv, E, RIn] {
  let caps_js : @ffi.Js = match capabilities {
    Some(xs) => @ffi.js(FixedArray::from_array(xs))
    None => @ffi.ffi_undefined()
  }
  let deadline_js : @ffi.Js = match interaction_deadline {
    Some(d) => @ffi.js(d)
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_layer_from_js(
    ffi_curated_chat_test_layer(
      ffi_curated_chat_test_opts(
        opt_string_to_js(platform),
        opt_string_to_js(self_id),
        caps_js,
        deadline_js,
      ),
    ),
  )
}

///|
/// Register a service-ful `ChatAdapter` effect into `Registry` (`effect/chat/ChatAdapter.layer`),
/// unifying adapter dependencies with `RIn : HasRegistry`.
///
/// - **Upstream**: `effect/chat/ChatAdapter.layer`
pub fn[E, RIn : HasRegistry] adapter_layer_in(
  adapter : @Effect.Effect[ChatAdapter, E, RIn],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap_registry : (RIn) -> @Effect.Provided[Registry] = HasRegistry::registry_cap
  ignore(_cap_registry)
  @Effect.unsafe_layer_from_js(ffi_curated_adapter_layer(@ffi.js(adapter)))
}

///|
/// Register a service-free `ChatAdapter` effect into `Registry`.
///
/// - **Extension**: Service-free `ChatAdapter.layer` helper in `opraying/effect/Chat`.
pub fn[E, RIn : HasRegistry] adapter_layer(
  adapter : @Effect.Effect[ChatAdapter, E, @Effect.NoEnv],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap_registry : (RIn) -> @Effect.Provided[Registry] = HasRegistry::registry_cap
  ignore(_cap_registry)
  @Effect.unsafe_layer_from_js(ffi_curated_adapter_layer(@ffi.js(adapter)))
}

// ---- Inbound Event & Message Info Handles ---------------------------------------

///|
/// Inbound chat event delivered to a `ChatHandler` (e.g. `MessageCreated`).
#external
pub type InboundEvent

///|
/// - **Extension**: Field getter for `InboundEvent` in `opraying/effect/Chat`.
pub fn InboundEvent::tag(self : InboundEvent) -> String {
  ffi_inbound_tag(@ffi.js(self))
}

///|
/// - **Extension**: Field getter for `InboundEvent` in `opraying/effect/Chat`.
pub fn InboundEvent::platform(self : InboundEvent) -> String {
  ffi_inbound_platform(@ffi.js(self))
}

///|
/// - **Extension**: Field getter for `InboundEvent` in `opraying/effect/Chat`.
pub fn InboundEvent::thread_id(self : InboundEvent) -> String {
  ffi_inbound_thread_id(@ffi.js(self))
}

///|
/// - **Extension**: Field getter for `InboundEvent` in `opraying/effect/Chat`.
pub fn InboundEvent::kind(self : InboundEvent) -> String {
  ffi_inbound_kind(@ffi.js(self))
}

///|
/// - **Extension**: Field getter for `InboundEvent` in `opraying/effect/Chat`.
pub fn InboundEvent::message_id(self : InboundEvent) -> String {
  ffi_inbound_message_id(@ffi.js(self))
}

///|
/// - **Extension**: Field getter for `InboundEvent` in `opraying/effect/Chat`.
pub fn InboundEvent::text(self : InboundEvent) -> String {
  ffi_inbound_text(@ffi.js(self))
}

///|
/// - **Extension**: Field getter for `InboundEvent` in `opraying/effect/Chat`.
pub fn InboundEvent::author_id(self : InboundEvent) -> String {
  ffi_inbound_author_id(@ffi.js(self))
}

///|
/// - **Extension**: Field getter for `InboundEvent` in `opraying/effect/Chat`.
pub fn InboundEvent::author_is_bot(self : InboundEvent) -> Bool {
  ffi_inbound_author_is_bot(@ffi.js(self))
}

///|
/// - **Extension**: Field getter for `InboundEvent` in `opraying/effect/Chat`.
pub fn InboundEvent::author_is_self(self : InboundEvent) -> Bool {
  ffi_inbound_author_is_self(@ffi.js(self))
}

///|
/// Read-only view of a stored chat message returned by `ChatTest::thread_messages`.
#external
pub type ChatMessageInfo

///|
/// - **Extension**: Field getter for `ChatMessageInfo` in `opraying/effect/Chat`.
pub fn ChatMessageInfo::id(self : ChatMessageInfo) -> String {
  ffi_msg_info_id(@ffi.js(self))
}

///|
/// - **Extension**: Field getter for `ChatMessageInfo` in `opraying/effect/Chat`.
pub fn ChatMessageInfo::text(self : ChatMessageInfo) -> String {
  ffi_msg_info_text(@ffi.js(self))
}

///|
/// - **Extension**: Field getter for `ChatMessageInfo` in `opraying/effect/Chat`.
pub fn ChatMessageInfo::author_id(self : ChatMessageInfo) -> String {
  ffi_msg_info_author_id(@ffi.js(self))
}

///|
/// - **Extension**: Field getter for `ChatMessageInfo` in `opraying/effect/Chat`.
pub fn ChatMessageInfo::author_is_bot(self : ChatMessageInfo) -> Bool {
  ffi_msg_info_author_is_bot(@ffi.js(self))
}

///|
/// - **Extension**: Field getter for `ChatMessageInfo` in `opraying/effect/Chat`.
pub fn ChatMessageInfo::author_is_self(self : ChatMessageInfo) -> Bool {
  ffi_msg_info_author_is_self(@ffi.js(self))
}

// ---- Service-ful ChatHandler Layers ---------------------------------------------

///|
fn opt_bool_to_js(v : Bool?) -> @ffi.Js {
  match v {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
}

///|
fn opt_int32_to_js(v : Int32?) -> @ffi.Js {
  match v {
    Some(n) => @ffi.js(n)
    None => @ffi.ffi_undefined()
  }
}

///|
fn opt_string_to_js(v : String?) -> @ffi.Js {
  match v {
    Some(s) => @ffi.js(s)
    None => @ffi.ffi_undefined()
  }
}

///|
/// Creates a `ChatHandler` layer from an event handler with no service
/// dependencies (`effect/chat/ChatHandler.layer`).
///
/// - **Upstream**: `effect/chat/ChatHandler.layer`
pub fn[HE, LE, RIn] handler_layer(
  handle : (InboundEvent) -> @Effect.Effect[Unit, HE, @Effect.NoEnv],
  deliver_self? : Bool,
) -> @Effect.Layer[@Effect.Provided[ChatHandler], LE, RIn] {
  @Effect.unsafe_layer_from_js(
    ffi_curated_handler_layer(
      fn(ev) { @ffi.js(handle(ev.cast())) },
      ffi_chat_handler_opts(opt_bool_to_js(deliver_self)),
    ),
  )
}

///|
/// Creates a `ChatHandler` layer whose event handler depends on services in
/// `RIn` (e.g. `ChatService` from `ChatTestEnv` or `ChatEnv`).
///
/// - **Extension**: Service-ful `ChatHandler` layer constructor in `opraying/effect/Chat`.
pub fn[HE, LE, RIn] handler_layer_in(
  handle : (InboundEvent) -> @Effect.Effect[Unit, HE, RIn],
  deliver_self? : Bool,
) -> @Effect.Layer[@Effect.Provided[ChatHandler], LE, RIn] {
  @Effect.unsafe_layer_from_js(
    ffi_curated_handler_layer(
      fn(ev) { @ffi.js(handle(ev.cast())) },
      ffi_chat_handler_opts(opt_bool_to_js(deliver_self)),
    ),
  )
}

// ---- Typed ChatTest & ChatService Helpers ---------------------------------------

///|
/// Make the next `times` (default 1) calls to `op` fail with `reason`.
///
/// - **Upstream**: `effect/chat/ChatTest.ChatTest.failNext`
pub fn[E, R] ChatTest::fail_next(
  self : ChatTest,
  op : String,
  reason : ChatErrorReason,
  times? : Int32,
  landed? : Bool,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    ffi_chat_test_fail_next_reason(
      @ffi.js(self),
      op,
      chat_error_reason_to_js(reason),
      opt_int32_to_js(times),
      opt_bool_to_js(landed),
    ),
  )
}

///|
/// Record a user message in a test thread and return the `InboundEvent`
/// (without delivering it to `ChatHandler`).
///
/// - **Extension**: Typed `ChatTest.userPosts` helper in `opraying/effect/Chat`.
pub fn[E, R] ChatTest::user_post_text(
  self : ChatTest,
  platform~ : String,
  id~ : String,
  text~ : String,
  author_id? : String,
  is_bot? : Bool,
  mentions_self? : Bool,
) -> @Effect.Effect[InboundEvent, E, R] {
  @Effect.unsafe_from_js(
    ffi_chat_test_user_posts_text(
      @ffi.js(self),
      platform,
      id,
      text,
      opt_string_to_js(author_id),
      opt_bool_to_js(is_bot),
      opt_bool_to_js(mentions_self),
    ),
  )
}

///|
/// Deliver an `InboundEvent` to the `ChatHandler` service in `R`.
///
/// - **Extension**: Typed `ChatTest.deliver` helper in `opraying/effect/Chat`.
pub fn[R : HasChatHandler] ChatTest::deliver_event(
  self : ChatTest,
  event : InboundEvent,
) -> @Effect.Effect[Unit, ChatError, R] {
  let _cap : (R) -> @Effect.Provided[ChatHandler] = HasChatHandler::chat_handler_cap
  ignore(_cap)
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_chat_test_deliver_event(@ffi.js(self), @ffi.js(event)),
        decode_chat_error,
      ),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
/// Read all messages currently stored in a test thread, oldest first.
///
/// - **Extension**: Typed `ChatTest.messages` helper in `opraying/effect/Chat`.
pub fn[E, R] ChatTest::thread_messages(
  self : ChatTest,
  platform~ : String,
  id~ : String,
) -> @Effect.Effect[Array[ChatMessageInfo], E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_chat_test_messages_list(@ffi.js(self), platform, id), fn(
      raw,
    ) {
      let arr : FixedArray[ChatMessageInfo] = raw.cast()
      @ffi.js(Array::from_fixed_array(arr))
    }),
  )
}

///|
/// Post a Markdown message through `ChatService`, decoding failures into
/// `ChatError`.
///
/// - **Extension**: Typed `ChatService.post` helper in `opraying/effect/Chat`.
pub fn[R] ChatService::post_text(
  self : ChatService,
  platform~ : String,
  id~ : String,
  markdown : String,
) -> @Effect.Effect[Posted, ChatError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_chat_service_post_text(@ffi.js(self), platform, id, markdown),
      decode_chat_error,
    ),
  )
}

///|
/// Fetch a single message by ID through `ChatService`, decoding failures into
/// `ChatError`.
///
/// - **Extension**: Typed `ChatService.fetchMessage` helper in `opraying/effect/Chat`.
pub fn[R] ChatService::fetch_message_checked(
  self : ChatService,
  platform~ : String,
  id~ : String,
  message_id : String,
) -> @Effect.Effect[ChatServiceFetchMessageResult, ChatError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_chat_service_fetch_msg(@ffi.js(self), platform, id, message_id),
      decode_chat_error,
    ),
  )
}

///|
/// Post Markdown of any length using the `ChatService` in `R`, splitting into
/// parts when needed and decoding `ChatError` / `ChatMarkdownError` failures.
///
/// - **Extension**: Capability-typed `ChatMarkdown.post` helper in `opraying/effect/Chat`.
pub fn[R : HasChatService] post_markdown(
  platform~ : String,
  id~ : String,
  markdown : String,
) -> @Effect.Effect[ChatResult, ChatError, R] {
  let _cap : (R) -> @Effect.Provided[ChatService] = HasChatService::chat_service_cap
  ignore(_cap)
  markdown_post(platform~, id~, markdown).map_error(fn(u) {
    ChatError::from_raw(u.raw())
  })
}

///|
/// Return the platform name configured on this `ChatTest` harness.
///
/// - **Upstream**: `effect/chat/ChatTest.ChatTest.platform`
pub fn ChatTest::platform(self : ChatTest) -> String {
  ffi_chat_test_platform(@ffi.js(self))
}

///|
/// Return the bot self-identifier configured on this `ChatTest` harness.
///
/// - **Upstream**: `effect/chat/ChatTest.ChatTest.selfId`
pub fn ChatTest::self_id(self : ChatTest) -> String {
  ffi_chat_test_self_id(@ffi.js(self))
}

///|
/// Inspect recorded adapter calls on this `ChatTest` harness as `Array[Json]`.
///
/// - **Upstream**: `effect/chat/ChatTest.ChatTest.calls`
pub fn[E, R] ChatTest::calls_json(
  self : ChatTest,
) -> @Effect.Effect[Array[Json], E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_chat_test_calls(@ffi.js(self)), fn(raw) {
      let arr : FixedArray[@ffi.Js] = raw.cast()
      let out = Array::makei(arr.length(), fn(i) { @ffi.ffi_js_to_json(arr[i]) })
      @ffi.js(out)
    }),
  )
}

///|
/// Handle for a platform's native message streaming transport (`ChatAdapter.NativeStream`).
///
/// - **Extension**: Opaque handle for `effect/chat/ChatAdapter.NativeStream`.
#external
pub type NativeStream

///|
/// Result of a `NativeStream::append` call.
///
/// - **Extension**: Record representing `{ state, held }`.
pub(all) struct NativeStreamAppendResult {
  state : String
  held : Int32
}

///|
/// Read the static capability/limit descriptor for this `ChatAdapter`.
///
/// - **Upstream**: `effect/chat/ChatAdapter.ChatAdapter.descriptor`
pub fn ChatAdapter::descriptor(self : ChatAdapter) -> Descriptor {
  ffi_chat_adapter_descriptor(@ffi.js(self)).cast()
}

///|
/// Read the optional `NativeStream` implementation on this `ChatAdapter`.
///
/// - **Upstream**: `effect/chat/ChatAdapter.ChatAdapter.nativeStream`
pub fn ChatAdapter::native_stream(self : ChatAdapter) -> NativeStream? {
  let raw = ffi_chat_adapter_native_stream(@ffi.js(self))
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Read all registered adapter descriptors from the `Registry`.
///
/// - **Upstream**: `effect/chat/ChatAdapter.Registry.descriptors`
pub fn[E, R] Registry::descriptors(
  self : Registry,
) -> @Effect.Effect[Array[Descriptor], E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_chat_registry_descriptors(@ffi.js(self)), fn(raw) {
      let arr : FixedArray[@ffi.Js] = raw.cast()
      let out : Array[Descriptor] = Array::makei(arr.length(), fn(i) {
        arr[i].cast()
      })
      @ffi.js(out)
    }),
  )
}

///|
/// Read the platform name from an adapter `Descriptor`.
///
/// - **Extension**: Field getter for `Descriptor.platform`.
pub fn Descriptor::platform(self : Descriptor) -> String {
  ffi_descriptor_platform(@ffi.js(self))
}

///|
/// Read the supported capability names on an adapter `Descriptor`.
///
/// - **Extension**: Snapshot `Descriptor.capabilities` as `Array[String]`.
pub fn Descriptor::capabilities(self : Descriptor) -> Array[String] {
  let arr : FixedArray[String] = ffi_descriptor_capabilities(@ffi.js(self)).cast()
  Array::makei(arr.length(), fn(i) { arr[i] })
}

///|
/// Read `limits.messageLength` on an adapter `Descriptor`.
///
/// - **Extension**: Field getter for `Descriptor.limits.messageLength`.
pub fn Descriptor::message_length(self : Descriptor) -> Int32 {
  @ffi.ffi_to_int32(ffi_descriptor_message_length(@ffi.js(self)))
}

///|
/// Start a native streaming message on a thread.
///
/// - **Extension**: Wrapper for `NativeStream.start`.
pub fn[R] NativeStream::start(
  self : NativeStream,
  platform~ : String,
  id~ : String,
  markdown~ : String,
  recipient? : String,
  continues? : String,
) -> @Effect.Effect[Posted, ChatError, R] {
  let rec_js = match recipient {
    Some(r) => @ffi.js(r)
    None => @ffi.ffi_undefined()
  }
  let cont_js = match continues {
    Some(c) => @ffi.js(c)
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_native_stream_start(
        @ffi.js(self),
        platform,
        id,
        markdown,
        rec_js,
        cont_js,
      ),
      fn(raw_e) { @ffi.js(decode_chat_error_val(raw_e)) },
    ),
  )
}

///|
/// Append a Markdown delta to an open native stream.
///
/// - **Extension**: Wrapper for `NativeStream.append`.
pub fn[R] NativeStream::append(
  self : NativeStream,
  platform~ : String,
  id~ : String,
  message_id~ : String,
  markdown~ : String,
  flush? : Bool,
) -> @Effect.Effect[NativeStreamAppendResult, ChatError, R] {
  let flush_js = match flush {
    Some(b) => @ffi.js(b)
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      @ffi.ffi_map(
        ffi_native_stream_append(
          @ffi.js(self),
          platform,
          id,
          message_id,
          markdown,
          flush_js,
        ),
        fn(raw) {
          @ffi.js(NativeStreamAppendResult::{
            state: ffi_native_stream_append_state(raw),
            held: @ffi.ffi_to_int32(ffi_native_stream_append_held(raw)),
          })
        },
      ),
      fn(raw_e) { @ffi.js(decode_chat_error_val(raw_e)) },
    ),
  )
}

///|
/// Stop an open native stream (`end` is `"done"` or `"rotating"`).
///
/// - **Extension**: Wrapper for `NativeStream.stop`.
pub fn[R] NativeStream::stop(
  self : NativeStream,
  platform~ : String,
  id~ : String,
  message_id~ : String,
  end~ : String = "done",
) -> @Effect.Effect[Bool, ChatError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      @ffi.ffi_map(
        ffi_native_stream_stop(@ffi.js(self), platform, id, message_id, end),
        fn(raw) { @ffi.js(ffi_native_stream_stop_stopped(raw)) },
      ),
      fn(raw_e) { @ffi.js(decode_chat_error_val(raw_e)) },
    ),
  )
}

///|
/// Detail string `"file_refused"` set on `Denied` errors when a file is rejected.
///
/// - **Upstream**: `effect/chat/ChatError.fileRefused`
pub fn chat_error_file_refused() -> String {
  ffi_chat_export("effect/chat/ChatError", "fileRefused").cast()
}

///|
/// Detail string `"interaction_expired"` set when `openModal` missed the deadline.
///
/// - **Upstream**: `effect/chat/ChatError.interactionExpired`
pub fn chat_error_interaction_expired() -> String {
  ffi_chat_export("effect/chat/ChatError", "interactionExpired").cast()
}

///|
/// Schema for `ChatAdapter.Descriptor` capability literals.
///
/// - **Upstream**: `effect/chat/ChatError.Capability`
pub fn chat_error_capability_schema() -> @Schema.Schema[String, String] {
  ffi_chat_export("effect/chat/ChatError", "Capability").cast()
}

///|
/// Schema for `ChatError` retryability literals (`"retry" | "uncertain" | "denied"`).
///
/// - **Upstream**: `effect/chat/ChatError.Retry`
pub fn chat_error_retry_schema() -> @Schema.Schema[String, String] {
  ffi_chat_export("effect/chat/ChatError", "Retry").cast()
}

///|
/// Schema for the `Forbidden` `ChatErrorReason` class.
///
/// - **Upstream**: `effect/chat/ChatError.Forbidden`
pub fn chat_error_forbidden_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatError", "Forbidden").cast()
}

///|
/// Schema for the `InvalidRequest` `ChatErrorReason` class.
///
/// - **Upstream**: `effect/chat/ChatError.InvalidRequest`
pub fn chat_error_invalid_request_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatError", "InvalidRequest").cast()
}

///|
/// Schema for the `InvalidResponse` `ChatErrorReason` class.
///
/// - **Upstream**: `effect/chat/ChatError.InvalidResponse`
pub fn chat_error_invalid_response_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatError", "InvalidResponse").cast()
}

///|
/// Schema for the `NoAdapter` `ChatErrorReason` class.
///
/// - **Upstream**: `effect/chat/ChatError.NoAdapter`
pub fn chat_error_no_adapter_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatError", "NoAdapter").cast()
}

///|
/// Schema for the `NotFound` `ChatErrorReason` class.
///
/// - **Upstream**: `effect/chat/ChatError.NotFound`
pub fn chat_error_not_found_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatError", "NotFound").cast()
}

///|
/// Schema for the `PlatformUnavailable` `ChatErrorReason` class.
///
/// - **Upstream**: `effect/chat/ChatError.PlatformUnavailable`
pub fn chat_error_platform_unavailable_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatError", "PlatformUnavailable").cast()
}

///|
/// Schema for the `RateLimited` `ChatErrorReason` class.
///
/// - **Upstream**: `effect/chat/ChatError.RateLimited`
pub fn chat_error_rate_limited_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatError", "RateLimited").cast()
}

///|
/// Schema for the `TooLarge` `ChatErrorReason` class.
///
/// - **Upstream**: `effect/chat/ChatError.TooLarge`
pub fn chat_error_too_large_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatError", "TooLarge").cast()
}

///|
/// Schema for the `Transport` `ChatErrorReason` class.
///
/// - **Upstream**: `effect/chat/ChatError.Transport`
pub fn chat_error_transport_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatError", "Transport").cast()
}

///|
/// Schema for the `Unauthenticated` `ChatErrorReason` class.
///
/// - **Upstream**: `effect/chat/ChatError.Unauthenticated`
pub fn chat_error_unauthenticated_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatError", "Unauthenticated").cast()
}

///|
/// Schema for the `Unknown` `ChatErrorReason` class.
///
/// - **Upstream**: `effect/chat/ChatError.Unknown`
pub fn chat_error_unknown_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatError", "Unknown").cast()
}

///|
/// Schema for the `Unsupported` `ChatErrorReason` class.
///
/// - **Upstream**: `effect/chat/ChatError.Unsupported`
pub fn chat_error_unsupported_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatError", "Unsupported").cast()
}

///|
/// Union schema for all inbound `ChatEvent` variants.
///
/// - **Upstream**: `effect/chat/ChatEvent.ChatEvent`
pub fn chat_event_schema() -> @Schema.Schema[ChatEventEvent, @Schema.Unknown] {
  ffi_chat_export("effect/chat/ChatEvent", "ChatEvent").cast()
}

///|
/// Schema for `ChatEvent.MessageCreated`.
///
/// - **Upstream**: `effect/chat/ChatEvent.MessageCreated`
pub fn chat_event_message_created_schema() -> @Schema.Schema[
  ChatEventEvent,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatEvent", "MessageCreated").cast()
}

///|
/// Schema for `ChatEvent.ReactionAdded`.
///
/// - **Upstream**: `effect/chat/ChatEvent.ReactionAdded`
pub fn chat_event_reaction_added_schema() -> @Schema.Schema[
  ChatEventEvent,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatEvent", "ReactionAdded").cast()
}

///|
/// Schema for `ChatEvent.ReactionRemoved`.
///
/// - **Upstream**: `effect/chat/ChatEvent.ReactionRemoved`
pub fn chat_event_reaction_removed_schema() -> @Schema.Schema[
  ChatEventEvent,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatEvent", "ReactionRemoved").cast()
}

///|
/// Schema for `ChatEvent.StopRequested`.
///
/// - **Upstream**: `effect/chat/ChatEvent.StopRequested`
pub fn chat_event_stop_requested_schema() -> @Schema.Schema[
  ChatEventEvent,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatEvent", "StopRequested").cast()
}

///|
/// Schema for `ChatEvent.ThreadKind` literals (`"channel" | "thread" | "direct"`).
///
/// - **Upstream**: `effect/chat/ChatEvent.ThreadKind`
pub fn chat_event_thread_kind_schema() -> @Schema.Schema[String, String] {
  ffi_chat_export("effect/chat/ChatEvent", "ThreadKind").cast()
}

///|
/// Schema for the `ChatHandler.NotAccepted` rejection error.
///
/// - **Upstream**: `effect/chat/ChatHandler.NotAccepted`
pub fn chat_handler_not_accepted_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatHandler", "NotAccepted").cast()
}

///|
/// Type-erased interaction definition handle (`Button | Select | Modal | Command`).
///
/// - **Extension**: Opaque handle for `effect/chat/ChatInteraction.Definition`.
#external
pub type InteractionDefinition

///|
/// Group of interaction definitions for declarative handler registration.
///
/// - **Extension**: Opaque handle for `effect/chat/ChatInteraction.Group`.
#external
pub type InteractionGroup

///|
/// Registered definition and handler entry held inside `InteractionRegistry`.
///
/// - **Extension**: Opaque handle for `effect/chat/ChatInteraction.Registered`.
#external
pub type InteractionRegistered

///|
/// Registry service holding registered `ChatInteraction` definitions and handlers.
///
/// - **Extension**: Service handle for `effect/chat/ChatInteraction.Registry`.
#external
pub type InteractionRegistry

///|
/// Return the service id for `effect/chat/ChatInteraction/Registry`.
///
/// - **Extension**: `@Effect.ServiceTag` service identifier.
pub fn InteractionRegistry::service_id() -> String {
  "effect/chat/ChatInteraction/Registry"
}

///|
pub impl @Effect.ServiceTag for InteractionRegistry with fn service_id() {
  InteractionRegistry::service_id()
}

///|
/// Capability trait for accessing `InteractionRegistry`.
///
/// - **Extension**: Witness trait for `InteractionRegistry`.
pub(open) trait HasInteractionRegistry {
  fn interaction_registry_cap(Self) -> @Effect.Provided[InteractionRegistry]
}

///|
pub impl HasInteractionRegistry for @Effect.Provided[InteractionRegistry] with fn interaction_registry_cap(
  self,
) {
  self
}

///|
/// Composite environment provided by `interaction_layer`.
///
/// - **Extension**: Carries `Handler` and `InteractionRegistry`.
pub(all) struct InteractionEnv {
  handler : @Effect.Provided[Handler]
  registry : @Effect.Provided[InteractionRegistry]
}

///|
/// Extract `Handler` capability from `InteractionEnv`.
///
/// - **Extension**: Capability witness getter.
pub fn InteractionEnv::handler_cap(
  self : InteractionEnv,
) -> @Effect.Provided[Handler] {
  self.handler
}

///|
/// Extract `InteractionRegistry` capability from `InteractionEnv`.
///
/// - **Extension**: Capability witness getter.
pub fn InteractionEnv::interaction_registry_cap(
  self : InteractionEnv,
) -> @Effect.Provided[InteractionRegistry] {
  self.registry
}

///|
pub impl HasHandler for InteractionEnv with fn handler_cap(self) {
  self.handler
}

///|
pub impl HasInteractionRegistry for InteractionEnv with fn interaction_registry_cap(
  self,
) {
  self.registry
}

///|
/// Access the `InteractionRegistry` service from the Effect environment.
///
/// - **Extension**: Service accessor for `InteractionRegistry`.
pub fn[E, R : HasInteractionRegistry] interaction_registry() -> @Effect.Effect[
  InteractionRegistry,
  E,
  R,
] {
  @Effect.service(HasInteractionRegistry::interaction_registry_cap)
}

///|
/// Convert a `Button` definition into a generic `InteractionDefinition`.
///
/// - **Extension**: Upcast `Button` to `InteractionDefinition`.
pub fn Button::as_definition(self : Button) -> InteractionDefinition {
  @ffi.js(self).cast()
}

///|
/// Convert a `Select` definition into a generic `InteractionDefinition`.
///
/// - **Extension**: Upcast `Select` to `InteractionDefinition`.
pub fn Select::as_definition(self : Select) -> InteractionDefinition {
  @ffi.js(self).cast()
}

///|
/// Convert a `Modal` definition into a generic `InteractionDefinition`.
///
/// - **Extension**: Upcast `Modal` to `InteractionDefinition`.
pub fn Modal::as_definition(self : Modal) -> InteractionDefinition {
  @ffi.js(self).cast()
}

///|
/// Convert a `Command` definition into a generic `InteractionDefinition`.
///
/// - **Extension**: Upcast `Command` to `InteractionDefinition`.
pub fn Command::as_definition(self : Command) -> InteractionDefinition {
  @ffi.js(self).cast()
}

///|
/// Read the id of an `InteractionDefinition`.
///
/// - **Extension**: Field getter for `Definition.id`.
pub fn InteractionDefinition::id(self : InteractionDefinition) -> String {
  ffi_chat_def_id(@ffi.js(self))
}

///|
/// Read the kind string (`"button" | "select" | "modal" | "command"`) of a definition.
///
/// - **Extension**: Field getter for `Definition.kind`.
pub fn InteractionDefinition::kind(self : InteractionDefinition) -> String {
  ffi_chat_def_kind(@ffi.js(self))
}

///|
/// Read the `_tag` of a `ClickReply`.
///
/// - **Extension**: Tag helper for `ClickReply`.
pub fn ClickReply::tag(self : ClickReply) -> String {
  ffi_chat_tag(@ffi.js(self))
}

///|
/// Erase a `ClickReply` to `@Schema.Unknown` for uniform group handlers.
///
/// - **Extension**: Type-erasing helper for `ClickReply`.
pub fn ClickReply::to_unknown(self : ClickReply) -> @Schema.Unknown {
  @ffi.js(self).cast()
}

///|
/// Read the `_tag` of a `SubmitReply`.
///
/// - **Extension**: Tag helper for `SubmitReply`.
pub fn SubmitReply::tag(self : SubmitReply) -> String {
  ffi_chat_tag(@ffi.js(self))
}

///|
/// Erase a `SubmitReply` to `@Schema.Unknown` for uniform group handlers.
///
/// - **Extension**: Type-erasing helper for `SubmitReply`.
pub fn SubmitReply::to_unknown(self : SubmitReply) -> @Schema.Unknown {
  @ffi.js(self).cast()
}

///|
/// Read the `_tag` of a `CommandReply`.
///
/// - **Extension**: Tag helper for `CommandReply`.
pub fn CommandReply::tag(self : CommandReply) -> String {
  ffi_chat_tag(@ffi.js(self))
}

///|
/// Erase a `CommandReply` to `@Schema.Unknown` for uniform group handlers.
///
/// - **Extension**: Type-erasing helper for `CommandReply`.
pub fn CommandReply::to_unknown(self : CommandReply) -> @Schema.Unknown {
  @ffi.js(self).cast()
}

///|
/// Schema for `ChatInteraction.Ack`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.Ack`
pub fn chat_interaction_ack_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatInteraction", "Ack").cast()
}

///|
/// Schema for `ChatInteraction.ButtonClicked`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.ButtonClicked`
pub fn chat_interaction_button_clicked_schema() -> @Schema.Schema[
  ChatInteractionEvent,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatInteraction", "ButtonClicked").cast()
}

///|
/// Schema for `ChatInteraction.Close`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.Close`
pub fn chat_interaction_close_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatInteraction", "Close").cast()
}

///|
/// Schema for `ChatInteraction.CommandInvoked`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.CommandInvoked`
pub fn chat_interaction_command_invoked_schema() -> @Schema.Schema[
  ChatInteractionEvent,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatInteraction", "CommandInvoked").cast()
}

///|
/// Schema for `ChatInteraction.Defer`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.Defer`
pub fn chat_interaction_defer_schema() -> @Schema.Schema[
  ChatInteractionDeferOut,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatInteraction", "Defer").cast()
}

///|
/// Schema for `ChatInteraction.Errors`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.Errors`
pub fn chat_interaction_errors_schema() -> @Schema.Schema[
  FieldErrors,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatInteraction", "Errors").cast()
}

///|
/// Union schema for all inbound `ChatInteraction.Interaction` events.
///
/// - **Upstream**: `effect/chat/ChatInteraction.Interaction`
pub fn chat_interaction_schema() -> @Schema.Schema[
  ChatInteractionEvent,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatInteraction", "Interaction").cast()
}

///|
/// Schema for `ChatInteraction.Late`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.Late`
pub fn chat_interaction_late_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatInteraction", "Late").cast()
}

///|
/// Schema for `ChatInteraction.ModalSubmitted`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.ModalSubmitted`
pub fn chat_interaction_modal_submitted_schema() -> @Schema.Schema[
  ChatInteractionEvent,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatInteraction", "ModalSubmitted").cast()
}

///|
/// Schema for `ChatInteraction.OpenModal`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.OpenModal`
pub fn chat_interaction_open_modal_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatInteraction", "OpenModal").cast()
}

///|
/// Schema for `ChatInteraction.Respond`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.Respond`
pub fn chat_interaction_respond_schema() -> @Schema.Schema[
  ChatInteractionRespondOut,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatInteraction", "Respond").cast()
}

///|
/// Schema for `ChatInteraction.SelectChanged`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.SelectChanged`
pub fn chat_interaction_select_changed_schema() -> @Schema.Schema[
  ChatInteractionEvent,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatInteraction", "SelectChanged").cast()
}

///|
/// Schema for `ChatInteraction.Visibility` literals (`"ephemeral" | "public"`).
///
/// - **Upstream**: `effect/chat/ChatInteraction.Visibility`
pub fn chat_interaction_visibility_schema() -> @Schema.Schema[String, String] {
  ffi_chat_export("effect/chat/ChatInteraction", "Visibility").cast()
}

///|
/// Pre-built `Ack` reply value (`effect/chat/ChatInteraction.ack`).
///
/// - **Upstream**: `effect/chat/ChatInteraction.ack`
pub fn interaction_ack() -> ClickReply {
  ffi_chat_export("effect/chat/ChatInteraction", "ack").cast()
}

///|
/// Pre-built `Close` reply value (`effect/chat/ChatInteraction.close`).
///
/// - **Upstream**: `effect/chat/ChatInteraction.close`
pub fn interaction_close() -> SubmitReply {
  ffi_chat_export("effect/chat/ChatInteraction", "close").cast()
}

///|
/// Group interaction definitions so their handlers can be registered together.
///
/// - **Upstream**: `effect/chat/ChatInteraction.group`
pub fn interaction_group(
  definitions : ArrayView[InteractionDefinition],
) -> InteractionGroup {
  let arr = FixedArray::makei(definitions.length(), fn(i) {
    @ffi.js(definitions[i])
  })
  ffi_ci_group(arr).cast()
}

///|
/// Add additional definitions to an existing `InteractionGroup`.
///
/// - **Extension**: Wrapper for `Group.add`.
pub fn InteractionGroup::add(
  self : InteractionGroup,
  definitions : ArrayView[InteractionDefinition],
) -> InteractionGroup {
  let arr = FixedArray::makei(definitions.length(), fn(i) {
    @ffi.js(definitions[i])
  })
  ffi_ci_group_add(@ffi.js(self), arr).cast()
}

///|
/// Merge other `InteractionGroup`s into this group.
///
/// - **Extension**: Wrapper for `Group.merge`.
pub fn InteractionGroup::merge(
  self : InteractionGroup,
  groups : ArrayView[InteractionGroup],
) -> InteractionGroup {
  let arr = FixedArray::makei(groups.length(), fn(i) { @ffi.js(groups[i]) })
  ffi_ci_group_merge(@ffi.js(self), arr).cast()
}

///|
/// List the definition ids belonging to an `InteractionGroup`.
///
/// - **Extension**: Snapshot `group.definitions.keys()` as `Array[String]`.
pub fn InteractionGroup::ids(self : InteractionGroup) -> Array[String] {
  let arr : FixedArray[String] = ffi_ci_group_ids(@ffi.js(self)).cast()
  Array::makei(arr.length(), fn(i) { arr[i] })
}

///|
/// Build a layer registering handlers keyed by definition id into `InteractionRegistry`.
///
/// - **Extension**: Wrapper for `Group.toLayer`.
pub fn[E, RIn : HasInteractionRegistry] InteractionGroup::to_layer(
  self : InteractionGroup,
  handlers : Map[
    String,
    (ChatInteractionEvent) -> @Effect.Effect[
      @Schema.Unknown,
      @Effect.NoError,
      @Effect.NoEnv,
    ],
  ],
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  let _cap : (RIn) -> @Effect.Provided[InteractionRegistry] = HasInteractionRegistry::interaction_registry_cap
  ignore(_cap)
  let obj = ffi_ci_obj_empty()
  handlers.each(fn(k, h) {
    ffi_ci_obj_set_handler(obj, k, fn(ev) { @ffi.js(h(ev.cast())) })
  })
  @Effect.unsafe_layer_from_js(ffi_ci_group_to_layer(@ffi.js(self), obj))
}

///|
/// Build the `ChatInteraction` routing `Handler` and empty `InteractionRegistry` layer.
///
/// - **Upstream**: `effect/chat/ChatInteraction.layer`
pub fn[E, RIn] interaction_layer(
  unhandled? : (ChatInteractionEvent, @Schema.Unknown) -> @Effect.Effect[
    Unit,
    @Effect.NoError,
    @Effect.NoEnv,
  ],
) -> @Effect.Layer[InteractionEnv, E, RIn] {
  let cb = match unhandled {
    Some(f) =>
      ffi_ci_wrap_unhandled(fn(ev, why) { @ffi.js(f(ev.cast(), why.cast())) })
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_layer_from_js(ffi_ci_layer(cb))
}

///|
/// Construct a registered interaction entry for manual registration.
///
/// - **Extension**: Construct `{ definition, handle }` for `InteractionRegistry.register`.
pub fn InteractionRegistered::make(
  definition~ : InteractionDefinition,
  handle~ : (ChatInteractionEvent) -> @Effect.Effect[
    @Schema.Unknown,
    @Effect.NoError,
    @Effect.NoEnv,
  ],
) -> InteractionRegistered {
  ffi_ci_registered_make(@ffi.js(definition), fn(ev) {
    @ffi.js(handle(ev.cast()))
  }).cast()
}

///|
/// Read the `InteractionDefinition` from a registered entry.
///
/// - **Extension**: Field getter for `Registered.definition`.
pub fn InteractionRegistered::definition(
  self : InteractionRegistered,
) -> InteractionDefinition {
  ffi_ci_registered_def(@ffi.js(self)).cast()
}

///|
/// Register interaction entries in the `InteractionRegistry`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.Registry.register`
pub fn[E, R] InteractionRegistry::register(
  self : InteractionRegistry,
  entries : ArrayView[InteractionRegistered],
) -> @Effect.Effect[Unit, E, R] {
  let arr = FixedArray::makei(entries.length(), fn(i) { @ffi.js(entries[i]) })
  @Effect.unsafe_from_js(ffi_ci_registry_register(@ffi.js(self), arr))
}

///|
/// Look up a registered interaction by definition id in `InteractionRegistry`.
///
/// - **Upstream**: `effect/chat/ChatInteraction.Registry.get`
pub fn[E, R] InteractionRegistry::get(
  self : InteractionRegistry,
  id : String,
) -> @Effect.Effect[InteractionRegistered?, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_ci_registry_get(@ffi.js(self), id), fn(raw) {
      let out : InteractionRegistered? = if @ffi.ffi_is_nullish(raw) {
        None
      } else {
        Some(raw.cast())
      }
      @ffi.js(out)
    }),
  )
}

///|
/// Error raised when `ChatMarkdown` could not deliver its full input.
///
/// - **Extension**: Opaque handle for `effect/chat/ChatMarkdown.ChatMarkdownError`.
#external
pub type ChatMarkdownError

///|
/// Construct a `ChatMarkdownError` with an `Overflow` cause.
///
/// - **Upstream**: `effect/chat/ChatMarkdown.ChatMarkdownError`
pub fn ChatMarkdownError::overflow(
  remaining~ : String,
  posted~ : ArrayView[@Schema.Unknown] = [],
  remaining_fence? : String,
  uncertain? : String,
) -> ChatMarkdownError {
  let posted_arr = FixedArray::makei(posted.length(), fn(i) {
    @ffi.js(posted[i])
  })
  let fence_js = match remaining_fence {
    Some(s) => @ffi.js(s)
    None => @ffi.ffi_undefined()
  }
  let unc_js = match uncertain {
    Some(s) => @ffi.js(s)
    None => @ffi.ffi_undefined()
  }
  ffi_chat_markdown_error_overflow(remaining, posted_arr, fence_js, unc_js).cast()
}

///|
/// Read the redacted summary message of a `ChatMarkdownError`.
///
/// - **Extension**: Field getter for `ChatMarkdownError.message`.
pub fn ChatMarkdownError::message(self : ChatMarkdownError) -> String {
  ffi_chat_markdown_error_message(@ffi.js(self))
}

///|
/// Read the undelivered remaining Markdown text on a `ChatMarkdownError`.
///
/// - **Extension**: Field getter for `ChatMarkdownError.remaining`.
pub fn ChatMarkdownError::remaining(self : ChatMarkdownError) -> String {
  ffi_chat_markdown_error_remaining(@ffi.js(self))
}

///|
/// Schema for `ChatMessage.Attachment`.
///
/// - **Upstream**: `effect/chat/ChatMessage.Attachment`
pub fn chat_message_attachment_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatMessage", "Attachment").cast()
}

///|
/// Schema for `ChatMessage.Author`.
///
/// - **Upstream**: `effect/chat/ChatMessage.Author`
pub fn chat_message_author_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatMessage", "Author").cast()
}

///|
/// Schema for `ChatMessage.ChatMessage`.
///
/// - **Upstream**: `effect/chat/ChatMessage.ChatMessage`
pub fn chat_message_schema() -> @Schema.Schema[
  ChatMessageMessage,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatMessage", "ChatMessage").cast()
}

///|
/// Schema for `ChatMessage.Mention`.
///
/// - **Upstream**: `effect/chat/ChatMessage.Mention`
pub fn chat_message_mention_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatMessage", "Mention").cast()
}

///|
/// Schema for `ChatMessage.ReplyTo`.
///
/// - **Upstream**: `effect/chat/ChatMessage.ReplyTo`
pub fn chat_message_reply_to_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatMessage", "ReplyTo").cast()
}

///|
/// Schema for `ChatTest.ConformanceFailure`.
///
/// - **Upstream**: `effect/chat/ChatTest.ConformanceFailure`
pub fn chat_test_conformance_failure_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatTest", "ConformanceFailure").cast()
}

///|
/// Schema for `ChatTest.NoSuchElement`.
///
/// - **Upstream**: `effect/chat/ChatTest.NoSuchElement`
pub fn chat_test_no_such_element_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatTest", "NoSuchElement").cast()
}

///|
/// Schema for `ChatThread.ChatThread`.
///
/// - **Upstream**: `effect/chat/ChatThread.ChatThread`
pub fn chat_thread_schema() -> @Schema.Schema[
  ChatThreadMakeOut,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatThread", "ChatThread").cast()
}

///|
/// String codec schema `ChatThread.FromString` (`"{platform}:{id}"`).
///
/// - **Upstream**: `effect/chat/ChatThread.FromString`
pub fn chat_thread_from_string_schema() -> @Schema.Schema[
  ChatThreadMakeOut,
  String,
] {
  ffi_chat_export("effect/chat/ChatThread", "FromString").cast()
}

///|
/// Schema for `ChatUi.Action`.
///
/// - **Upstream**: `effect/chat/ChatUi.Action`
pub fn chat_ui_action_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatUi", "Action").cast()
}

///|
/// Schema for `ChatUi.ButtonStyle` literals (`"default" | "primary" | "danger"`).
///
/// - **Upstream**: `effect/chat/ChatUi.ButtonStyle`
pub fn chat_ui_button_style_schema() -> @Schema.Schema[String, String] {
  ffi_chat_export("effect/chat/ChatUi", "ButtonStyle").cast()
}

///|
/// Schema for `ChatUi.LinkButton`.
///
/// - **Upstream**: `effect/chat/ChatUi.LinkButton`
pub fn chat_ui_link_button_schema() -> @Schema.Schema[
  ChatUiLinkButtonOut,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatUi", "LinkButton").cast()
}

///|
/// Schema for `ChatUi.ModalElement`.
///
/// - **Upstream**: `effect/chat/ChatUi.ModalElement`
pub fn chat_ui_modal_element_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatUi", "ModalElement").cast()
}

///|
/// Schema for `ChatUi.SelectOption`.
///
/// - **Upstream**: `effect/chat/ChatUi.SelectOption`
pub fn chat_ui_select_option_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  ffi_chat_export("effect/chat/ChatUi", "SelectOption").cast()
}

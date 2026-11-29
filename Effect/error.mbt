// ---- Raw Error Handle (zero @ffi.Js in public API) ------------------------------

///|
/// Opaque handle to a raw JavaScript error value passed to full-fidelity
/// domain error decoders (`<Err>::from_raw`) without exposing `@ffi.Js` in
/// public package signatures.
#external
pub type RawError

///|
/// Upstream `_tag` of a raw error (or `"UpstreamError"` when untagged).
///
/// - **Extension**: MoonBit JS FFI raw error accessor in `opraying/effect/Effect`.
pub fn RawError::tag(self : RawError) -> String {
  match @ffi.ffi_error_tag(@ffi.js(self)) {
    Some(t) => t
    None => "UpstreamError"
  }
}

///|
/// Nested `reason._tag` of a raw error when present.
///
/// - **Extension**: MoonBit JS FFI raw error accessor in `opraying/effect/Effect`.
pub fn RawError::reason_tag(self : RawError) -> String? {
  @ffi.ffi_reason_tag(@ffi.js(self))
}

///|
/// Formatted message of a raw error.
///
/// - **Extension**: MoonBit JS FFI raw error accessor in `opraying/effect/Effect`.
pub fn RawError::message(self : RawError) -> String {
  @ffi.ffi_error_message(@ffi.js(self))
}

///|
/// Read an arbitrary property from the underlying JS error as `Json`, returning
/// `None` when the property is missing or nullish.
///
/// Non-JSON JavaScript property types are normalized as strings: function-valued
/// fields return their JavaScript source text, `bigint` and non-finite `number`
/// fields return their decimal/string representations, and nested objects/arrays
/// are depth-bounded (32 levels) to guard against circular references.
///
/// - **Extension**: MoonBit JS FFI raw error accessor in `opraying/effect/Effect`.
pub fn RawError::get(self : RawError, key : String) -> Json? {
  let v = @ffi.ffi_raw_get(@ffi.js(self), key)
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(@ffi.ffi_js_to_json(v))
  }
}

///|
/// Read the nested `cause` property of the underlying JS error, returning
/// `None` when absent or nullish.
///
/// - **Extension**: MoonBit JS FFI raw error accessor in `opraying/effect/Effect`.
pub fn RawError::cause(self : RawError) -> RawError? {
  let c = @ffi.ffi_raw_cause(@ffi.js(self))
  if @ffi.ffi_is_nullish(c) {
    None
  } else {
    Some(c.cast())
  }
}

///|
/// Construct an empty `RawError` placeholder (for synthetic `UpstreamError`
/// values built in MoonBit code).
///
/// - **Extension**: MoonBit JS FFI raw error constructor in `opraying/effect/Effect`.
pub fn RawError::empty() -> RawError {
  @ffi.ffi_obj_new().cast()
}

///|
/// Decode a raw upstream `NoSuchElementError` into MoonBit `NoSuchElementError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Effect`.
pub fn NoSuchElementError::from_raw(raw : RawError) -> NoSuchElementError {
  ignore(raw)
  NoSuchElementError
}

///|
/// Decode a raw upstream `TimeoutError` into MoonBit `TimeoutError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Effect`.
pub fn TimeoutError::from_raw(raw : RawError) -> TimeoutError {
  TimeoutError(message=raw.message())
}

///|
/// Decode a raw upstream `IllegalArgumentError` into MoonBit `IllegalArgumentError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Effect`.
pub fn IllegalArgumentError::from_raw(raw : RawError) -> IllegalArgumentError {
  IllegalArgumentError(message=raw.message())
}

///|
/// Decode a raw upstream `ExceededCapacityError` into MoonBit `ExceededCapacityError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Effect`.
pub fn ExceededCapacityError::from_raw(raw : RawError) -> ExceededCapacityError {
  ExceededCapacityError(message=raw.message())
}

///|
/// Decode a raw upstream `UnknownError` into MoonBit `UnknownError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Effect`.
pub fn UnknownError::from_raw(raw : RawError) -> UnknownError {
  UnknownError(message=raw.message())
}

// ---- Universal Upstream Error ---------------------------------------------------

///|
/// Universal decoded error for upstream Effect/TypeScript errors that do not
/// have a dedicated MoonBit `suberror` type.
///
/// `tag` is the upstream `_tag` (or `"UpstreamError"` when untagged), `reason`
/// is the nested `reason._tag` when present, `message` is the formatted error
/// message, and `raw` retains the original JS error handle for inspecting
/// extra properties (`raw.get(key)`) or nested causes (`raw.cause()`).
///
/// Note: Error types passed through decoders must be `suberror`s (other
/// MoonBit values like plain structs lack a prototype `$tag` and will be
/// treated as raw JS errors).
pub(all) suberror UpstreamError {
  UpstreamError(
    tag~ : String,
    reason~ : String?,
    message~ : String,
    raw~ : RawError,
  )
}

///|
pub impl Eq for UpstreamError with fn equal(self, other) {
  let UpstreamError(tag=t1, reason=r1, message=m1, ..) = self
  let UpstreamError(tag=t2, reason=r2, message=m2, ..) = other
  t1 == t2 && r1 == r2 && m1 == m2
}

///|
pub extend UpstreamError with Eq::{equal, not_equal}

///|
pub impl @debug.Debug for UpstreamError with fn to_repr(self) {
  @debug.Repr::literal(self.to_string())
}

///|
pub extend UpstreamError with @debug.Debug::{to_repr}

///|
pub impl Show for UpstreamError with fn output(self, logger) {
  let UpstreamError(tag~, reason~, message~, ..) = self
  match reason {
    Some(r) =>
      if message.length() > 0 {
        logger.write_string("\{tag}(\{r}): \{message}")
      } else {
        logger.write_string("\{tag}(\{r})")
      }
    None =>
      if message.length() > 0 {
        logger.write_string("\{tag}: \{message}")
      } else {
        logger.write_string(tag)
      }
  }
}

///|
pub extend UpstreamError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn UpstreamError::tag(self : UpstreamError) -> String {
  let UpstreamError(tag~, ..) = self
  tag
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn UpstreamError::reason(self : UpstreamError) -> String? {
  let UpstreamError(reason~, ..) = self
  reason
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn UpstreamError::message(self : UpstreamError) -> String {
  let UpstreamError(message~, ..) = self
  message
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn UpstreamError::raw(self : UpstreamError) -> RawError {
  let UpstreamError(raw~, ..) = self
  raw
}

///|
/// Decode a raw upstream error into `UpstreamError`, passing already-decoded
/// MoonBit errors through unchanged.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Effect`.
pub fn UpstreamError::from_raw(raw : RawError) -> UpstreamError {
  decode_upstream_error_val(@ffi.js(raw))
}

///|
let sample_upstream_error : UpstreamError = UpstreamError(
  tag="",
  reason=None,
  message="",
  raw=@ffi.ffi_undefined().cast(),
)

///|
fn decode_upstream_error_val(e : @ffi.Js) -> UpstreamError {
  if @ffi.ffi_same_proto(e, @ffi.js(sample_upstream_error)) {
    e.cast()
  } else {
    let tag = match @ffi.ffi_error_tag(e) {
      Some(t) => t
      None => "UpstreamError"
    }
    let reason = @ffi.ffi_reason_tag(e)
    let message = @ffi.ffi_error_message(e)
    UpstreamError(tag~, reason~, message~, raw=e.cast())
  }
}

///|
fn decode_upstream_error(e : @ffi.Js) -> @ffi.Js {
  @ffi.js(decode_upstream_error_val(e))
}

///|
/// Decode a raw JavaScript error value into `UpstreamError`, passing
/// already-decoded MoonBit errors through unchanged.
///
/// - **Extension**: MoonBit JS FFI error decoder in `opraying/effect/Effect`.
pub fn[V] upstream_error_from_js(raw : V) -> UpstreamError {
  decode_upstream_error_val(@ffi.js(raw))
}

///|
/// Decode a raw JavaScript error value using `try_decode(tag, reason, message)`,
/// passing already-decoded MoonBit errors through unchanged and falling back to
/// `UpstreamError` when `try_decode` returns `None`.
///
/// - **Extension**: MoonBit JS FFI error decoder in `opraying/effect/Effect`.
pub fn[V] error_or_upstream_from_js(
  raw : V,
  try_decode : (String, String?, String) -> Error?,
) -> Error {
  let e = @ffi.js(raw)
  if @ffi.ffi_is_mbt_error(e) {
    return e.cast()
  }
  let tag = match @ffi.ffi_error_tag(e) {
    Some(t) => t
    None => "UpstreamError"
  }
  let reason = @ffi.ffi_reason_tag(e)
  let message = @ffi.ffi_error_message(e)
  match try_decode(tag, reason, message) {
    Some(decoded) => decoded
    None => UpstreamError(tag~, reason~, message~, raw=e.cast())
  }
}

///|
/// Decode a `RawError` into a concrete MoonBit error `E` via `decode(raw)`,
/// passing already-decoded MoonBit errors through unchanged.
///
/// - **Extension**: MoonBit JS FFI error decoder in `opraying/effect/Effect`.
pub fn[E] decode_raw_error(raw : RawError, decode : (RawError) -> E) -> E {
  let e = @ffi.js(raw)
  if @ffi.ffi_is_mbt_error(e) {
    e.cast()
  } else {
    decode(raw)
  }
}

///|
/// Decode a `RawError` using full-fidelity `try_decode(raw)`, passing
/// already-decoded MoonBit errors through unchanged and falling back to
/// `UpstreamError` when `try_decode` returns `None`.
///
/// - **Extension**: MoonBit JS FFI error decoder in `opraying/effect/Effect`.
pub fn raw_error_or_upstream(
  raw : RawError,
  try_decode : (RawError) -> Error?,
) -> Error {
  let e = @ffi.js(raw)
  if @ffi.ffi_is_mbt_error(e) {
    return e.cast()
  }
  match try_decode(raw) {
    Some(decoded) => decoded
    None => decode_upstream_error_val(e)
  }
}

///|
/// Decode raw JavaScript errors in the failure channel of `self` into
/// `UpstreamError`, passing already-decoded MoonBit errors through unchanged.
/// Zero-cost on the success path.
///
/// - **Extension**: MoonBit JS FFI error-channel decoder in `opraying/effect/Effect`.
pub fn[A, R] Effect::decode_upstream(
  self : Effect[A, UpstreamError, R],
) -> Effect[A, UpstreamError, R] {
  @ffi.ffi_map_error(@ffi.js(self), decode_upstream_error).cast()
}

///|
/// Normalize raw JavaScript errors in the open `Error` failure channel of `self`
/// into `UpstreamError`, passing any compiled MoonBit `suberror` (such as
/// application errors) through unchanged.
///
/// - **Extension**: MoonBit JS FFI open `Error` boundary guard in `opraying/effect/Effect`.
pub fn[A, R] Effect::decode_error_to_upstream(
  self : Effect[A, Error, R],
) -> Effect[A, Error, R] {
  @ffi.ffi_map_error(@ffi.js(self), fn(e) {
    if @ffi.ffi_is_mbt_error(e) {
      e
    } else {
      @ffi.js(decode_upstream_error_val(e))
    }
  }).cast()
}

///|
/// Decode raw JavaScript errors in the failure channel of `self` into a
/// concrete MoonBit error `E` via `decode(tag, reason, message)`, passing
/// already-decoded MoonBit errors through unchanged.
///
/// - **Extension**: MoonBit JS FFI error-channel decoder in `opraying/effect/Effect`.
pub fn[A, E, R] Effect::decode_error(
  self : Effect[A, E, R],
  decode : (String, String?, String) -> E,
) -> Effect[A, E, R] {
  @ffi.ffi_map_error(@ffi.js(self), fn(e) {
    if @ffi.ffi_is_mbt_error(e) {
      return e
    }
    let tag = match @ffi.ffi_error_tag(e) {
      Some(t) => t
      None => "UpstreamError"
    }
    let reason = @ffi.ffi_reason_tag(e)
    let message = @ffi.ffi_error_message(e)
    @ffi.js(decode(tag, reason, message))
  }).cast()
}

///|
/// Decode raw JavaScript errors in the failure channel of `self` into a
/// concrete MoonBit error `E` via full-fidelity `decode(raw)`, passing
/// already-decoded MoonBit errors through unchanged.
///
/// - **Extension**: MoonBit JS FFI error-channel decoder in `opraying/effect/Effect`.
pub fn[A, E, R] Effect::decode_error_raw(
  self : Effect[A, E, R],
  decode : (RawError) -> E,
) -> Effect[A, E, R] {
  @ffi.ffi_map_error(@ffi.js(self), fn(e) {
    if @ffi.ffi_is_mbt_error(e) {
      e
    } else {
      @ffi.js(decode(e.cast()))
    }
  }).cast()
}

///|
/// Decode raw JavaScript errors in the failure channel of `self` into MoonBit's
/// open `Error` type via `try_decode(tag, reason, message)`, passing
/// already-decoded MoonBit errors through unchanged and falling back to
/// `UpstreamError`.
///
/// - **Extension**: MoonBit JS FFI error-channel decoder in `opraying/effect/Effect`.
pub fn[A, R] Effect::decode_error_or_upstream(
  self : Effect[A, Error, R],
  try_decode : (String, String?, String) -> Error?,
) -> Effect[A, Error, R] {
  @ffi.ffi_map_error(@ffi.js(self), fn(e) {
    @ffi.js(error_or_upstream_from_js(e, try_decode))
  }).cast()
}

///|
/// Decode raw JavaScript errors in the failure channel of `self` into MoonBit's
/// open `Error` type via full-fidelity `try_decode(raw)`, passing
/// already-decoded MoonBit errors through unchanged and falling back to
/// `UpstreamError`.
///
/// - **Extension**: MoonBit JS FFI error-channel decoder in `opraying/effect/Effect`.
pub fn[A, R] Effect::decode_error_or_upstream_raw(
  self : Effect[A, Error, R],
  try_decode : (RawError) -> Error?,
) -> Effect[A, Error, R] {
  @ffi.ffi_map_error(@ffi.js(self), fn(e) {
    @ffi.js(raw_error_or_upstream(e.cast(), try_decode))
  }).cast()
}

///|
/// Decode raw JavaScript errors in the failure channel of a `Layer` into
/// `UpstreamError`, passing already-decoded MoonBit errors through unchanged.
///
/// - **Extension**: MoonBit JS FFI error-channel decoder in `opraying/effect/Effect`.
pub fn[ROut, RIn] Layer::decode_upstream(
  self : Layer[ROut, UpstreamError, RIn],
) -> Layer[ROut, UpstreamError, RIn] {
  @ffi.ffi_layer_catch(@ffi.js(self), fn(e) {
    @ffi.ffi_layer_unwrap(@ffi.ffi_fail(decode_upstream_error(e)))
  }).cast()
}

///|
/// Normalize raw JavaScript errors in the open `Error` failure channel of `self`
/// into `UpstreamError`, passing any compiled MoonBit `suberror` through
/// unchanged.
///
/// - **Extension**: MoonBit JS FFI open `Error` boundary guard in `opraying/effect/Effect`.
pub fn[ROut, RIn] Layer::decode_error_to_upstream(
  self : Layer[ROut, Error, RIn],
) -> Layer[ROut, Error, RIn] {
  @ffi.ffi_layer_catch(@ffi.js(self), fn(e) {
    let decoded = if @ffi.ffi_is_mbt_error(e) {
      e
    } else {
      @ffi.js(decode_upstream_error_val(e))
    }
    @ffi.ffi_layer_unwrap(@ffi.ffi_fail(decoded))
  }).cast()
}

///|
/// Decode raw JavaScript errors in the failure channel of a `Layer` into a
/// concrete MoonBit error `E` via `decode(tag, reason, message)`, passing
/// already-decoded MoonBit errors through unchanged.
///
/// - **Extension**: MoonBit JS FFI error-channel decoder in `opraying/effect/Effect`.
pub fn[ROut, E, RIn] Layer::decode_error(
  self : Layer[ROut, E, RIn],
  decode : (String, String?, String) -> E,
) -> Layer[ROut, E, RIn] {
  @ffi.ffi_layer_catch(@ffi.js(self), fn(e) {
    let decoded = if @ffi.ffi_is_mbt_error(e) {
      e
    } else {
      let tag = match @ffi.ffi_error_tag(e) {
        Some(t) => t
        None => "UpstreamError"
      }
      let reason = @ffi.ffi_reason_tag(e)
      let message = @ffi.ffi_error_message(e)
      @ffi.js(decode(tag, reason, message))
    }
    @ffi.ffi_layer_unwrap(@ffi.ffi_fail(decoded))
  }).cast()
}

///|
/// Decode raw JavaScript errors in the failure channel of a `Layer` into a
/// concrete MoonBit error `E` via full-fidelity `decode(raw)`, passing
/// already-decoded MoonBit errors through unchanged.
///
/// - **Extension**: MoonBit JS FFI error-channel decoder in `opraying/effect/Effect`.
pub fn[ROut, E, RIn] Layer::decode_error_raw(
  self : Layer[ROut, E, RIn],
  decode : (RawError) -> E,
) -> Layer[ROut, E, RIn] {
  @ffi.ffi_layer_catch(@ffi.js(self), fn(e) {
    let decoded = if @ffi.ffi_is_mbt_error(e) {
      e
    } else {
      @ffi.js(decode(e.cast()))
    }
    @ffi.ffi_layer_unwrap(@ffi.ffi_fail(decoded))
  }).cast()
}

///|
/// Decode raw JavaScript errors in the failure channel of a `Layer` into
/// MoonBit's open `Error` type via `try_decode(tag, reason, message)`, passing
/// already-decoded MoonBit errors through unchanged and falling back to
/// `UpstreamError`.
///
/// - **Extension**: MoonBit JS FFI error-channel decoder in `opraying/effect/Effect`.
pub fn[ROut, RIn] Layer::decode_error_or_upstream(
  self : Layer[ROut, Error, RIn],
  try_decode : (String, String?, String) -> Error?,
) -> Layer[ROut, Error, RIn] {
  @ffi.ffi_layer_catch(@ffi.js(self), fn(e) {
    @ffi.ffi_layer_unwrap(
      @ffi.ffi_fail(@ffi.js(error_or_upstream_from_js(e, try_decode))),
    )
  }).cast()
}

///|
/// Decode raw JavaScript errors in the failure channel of a `Layer` into
/// MoonBit's open `Error` type via full-fidelity `try_decode(raw)`, passing
/// already-decoded MoonBit errors through unchanged and falling back to
/// `UpstreamError`.
///
/// - **Extension**: MoonBit JS FFI error-channel decoder in `opraying/effect/Effect`.
pub fn[ROut, RIn] Layer::decode_error_or_upstream_raw(
  self : Layer[ROut, Error, RIn],
  try_decode : (RawError) -> Error?,
) -> Layer[ROut, Error, RIn] {
  @ffi.ffi_layer_catch(@ffi.js(self), fn(e) {
    @ffi.ffi_layer_unwrap(
      @ffi.ffi_fail(@ffi.js(raw_error_or_upstream(e.cast(), try_decode))),
    )
  }).cast()
}

// ---- Curated Shared Core Enums --------------------------------------------------

///|
/// Concurrency limit for Effect and Stream operations
/// (`number | "unbounded" | "inherit"`).
#derive(Eq, @debug.Debug)
pub(all) enum Concurrency {
  Bounded(Int32)
  Unbounded
  Inherit
}

///|
pub extend Concurrency with Eq::{equal, not_equal}

///|
pub extend Concurrency with @debug.Debug::{to_repr}

///|
pub impl Show for Concurrency with fn output(self, logger) {
  let s = match self {
    Bounded(n) => n.to_string()
    Unbounded => "unbounded"
    Inherit => "inherit"
  }
  logger.write_string(s)
}

///|
pub extend Concurrency with Show::{to_string, output}

///|
/// Parse a `Concurrency` string (`"unbounded"`, `"inherit"`, or a non-negative
/// 32-bit decimal integer string).
///
/// - **Extension**: MoonBit curated enum helper in `opraying/effect/Effect`.
pub fn Concurrency::from_string(s : String) -> Concurrency? {
  match s {
    "unbounded" => Some(Unbounded)
    "inherit" => Some(Inherit)
    _ => {
      guard s.length() > 0 else { return None }
      let mut acc : Int64 = 0L
      for i = 0; i < s.length(); i = i + 1 {
        let cu = s.code_unit_at(i).to_int()
        guard cu >= 48 && cu <= 57 else { return None }
        let d = (cu - 48).to_int64()
        if acc > (2147483647L - d) / 10L {
          return None
        }
        acc = acc * 10L + d
      }
      Some(Bounded(acc.to_int()))
    }
  }
}

///|
/// Effect logging severity and threshold sentinel (`effect/LogLevel.LogLevel`).
#derive(Eq, @debug.Debug)
pub(all) enum LogLevel {
  All
  Fatal
  Error
  Warn
  Info
  Debug
  Trace
  None_
}

///|
pub extend LogLevel with Eq::{equal, not_equal}

///|
pub extend LogLevel with @debug.Debug::{to_repr}

///|
pub impl Show for LogLevel with fn output(self, logger) {
  let s = match self {
    All => "All"
    Fatal => "Fatal"
    Error => "Error"
    Warn => "Warn"
    Info => "Info"
    Debug => "Debug"
    Trace => "Trace"
    None_ => "None"
  }
  logger.write_string(s)
}

///|
pub extend LogLevel with Show::{to_string, output}

///|
/// Parse an upstream Effect `LogLevel` string (`"All"`, `"Fatal"`, `"Error"`,
/// `"Warn"`, `"Info"`, `"Debug"`, `"Trace"`, `"None"`).
///
/// - **Extension**: MoonBit curated enum helper in `opraying/effect/Effect`.
pub fn LogLevel::from_string(s : String) -> LogLevel? {
  match s {
    "All" => Some(All)
    "Fatal" => Some(Fatal)
    "Error" => Some(Error)
    "Warn" => Some(Warn)
    "Info" => Some(Info)
    "Debug" => Some(Debug)
    "Trace" => Some(Trace)
    "None" => Some(None_)
    _ => None
  }
}

///|
/// Backpressure strategy for buffered queues and streams
/// (`"dropping" | "sliding" | "suspend"`).
#derive(Eq, @debug.Debug)
pub(all) enum BackpressureStrategy {
  Dropping
  Sliding
  Suspend
}

///|
pub extend BackpressureStrategy with Eq::{equal, not_equal}

///|
pub extend BackpressureStrategy with @debug.Debug::{to_repr}

///|
pub impl Show for BackpressureStrategy with fn output(self, logger) {
  let s = match self {
    Dropping => "dropping"
    Sliding => "sliding"
    Suspend => "suspend"
  }
  logger.write_string(s)
}

///|
pub extend BackpressureStrategy with Show::{to_string, output}

///|
/// Parse a `BackpressureStrategy` string (`"dropping"`, `"sliding"`,
/// `"suspend"`).
///
/// - **Extension**: MoonBit curated enum helper in `opraying/effect/Effect`.
pub fn BackpressureStrategy::from_string(s : String) -> BackpressureStrategy? {
  match s {
    "dropping" => Some(Dropping)
    "sliding" => Some(Sliding)
    "suspend" => Some(Suspend)
    _ => None
  }
}

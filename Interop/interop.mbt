///|
/// How one constructor of a `suberror` looks in TypeScript: the `_tag` and
/// the names of its payload fields, in declaration order.
#derive(Eq)
pub struct ErrorTag {
  tag : String
  fields : Array[String]
}

///|
pub extend ErrorTag with Eq::{equal, not_equal}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Interop`.
pub fn ErrorTag::new(
  tag : String,
  fields~ : ArrayView[String] = [],
) -> ErrorTag {
  { tag, fields: fields.to_owned(), }
}

///|
/// A `suberror` that TypeScript can read as a tagged union
/// (`Effect.catchTag`, `Effect.catchTags`, `Match`).
///
/// Write the patterns with explicit labels and no `..`: the compiler then
/// checks that every constructor is covered and that the field names exist.
///
/// ```mbt nocheck
/// pub(all) suberror UserError {
///   NotFound(id~ : Int32)
///   Invalid(id~ : Int32, reason~ : String)
/// }
///
/// impl @Interop.TaggedError for UserError with fn error_tag(self) {
///   match self {
///     NotFound(id=_) => @Interop.ErrorTag::new("NotFound", fields=["id"])
///     Invalid(id=_, reason=_) =>
///       @Interop.ErrorTag::new("Invalid", fields=["id", "reason"])
///   }
/// }
/// ```
pub(open) trait TaggedError {
  fn error_tag(Self) -> ErrorTag
}

///|
/// An `E` that carries `_tag` and named field getters for TypeScript. It is
/// the same object as the `E` (MoonBit can still match on it): the
/// constructor's JavaScript prototype is decorated once, nothing is copied.
#external
pub type Tagged[E]

///|
/// The MoonBit error behind a tagged one. Identity.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Interop`.
pub fn[E] Tagged::inner(self : Tagged[E]) -> E = "%identity"

///|
/// Make the typed failure readable by TypeScript. Use it on the effects a
/// package exports; the cost is paid on the failure path only.
///
/// The value stays the MoonBit error (`===`): `_tag`, the named fields,
/// `toJSON` and Node's inspect hook live on the constructor's prototype.
/// They are therefore not *own* properties: `{ ...e }`, `Object.keys(e)`
/// and deep equality do not see them. Use `e.toJSON()` or `tagged_plain`
/// for those.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Interop`.
pub fn[A, E : TaggedError, R] tagged(
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, Tagged[E], R] {
  @ffi.ffi_map_error(@ffi.js(effect), fn(e) {
    let error : E = e.cast()
    let spec = error.error_tag()
    @ffi.ffi_tag_error(e, spec.tag, FixedArray::from_array(spec.fields), false)
  }).cast()
}

///|
/// Recover the underlying MoonBit error type `E` from `Tagged[E]` (identity at run time).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Interop`.
pub fn[A, E, R] untag(
  effect : @Effect.Effect[A, Tagged[E], R],
) -> @Effect.Effect[A, E, R] = "%identity"

///|
/// A plain copy of an `E`: `{ _tag, ...fields }` with own properties and
/// nothing of MoonBit in it. It is not a MoonBit value any more and cannot
/// be handed back as an `E`.
#external
pub type TaggedPlain[E]

///|
/// Fail with plain tagged objects instead of the MoonBit errors: for
/// callers that spread, compare deeply, `structuredClone`, or parse with
/// `onExcessProperty: "error"`. One allocation per failure.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Interop`.
pub fn[A, E : TaggedError, R] tagged_plain(
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, TaggedPlain[E], R] {
  @ffi.ffi_map_error(@ffi.js(effect), fn(e) {
    let error : E = e.cast()
    let spec = error.error_tag()
    @ffi.ffi_tag_error(e, spec.tag, FixedArray::from_array(spec.fields), true)
  }).cast()
}

///|
/// A failure value made by TypeScript: a tagged object, an `Error`, or
/// anything else. Decode it into a `suberror` to handle it in MoonBit, and
/// keep the handle in the decoded error to hand the original back unchanged.
#external
pub type JsError

///|
/// View an `@Effect.RawError` (e.g. from `UpstreamError::raw()`) as a `JsError`.
/// Identity at run time.
///
/// - **Extension**: MoonBit JS FFI error bridge in `opraying/effect/Interop`.
pub fn JsError::from_raw(raw : @Effect.RawError) -> JsError = "%identity"

///|
/// The `_tag` of the value, if it has a string one.
///
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn JsError::tag(self : JsError) -> String? {
  @ffi.ffi_error_tag(@ffi.js(self))
}

///|
extern "js" fn ffi_err_get_string_raw(e : @ffi.Js, field : String) -> @ffi.Js =
  #| (e, field) => (e !== null && typeof e === "object" && typeof e[field] === "string") ? e[field] : undefined

///|
extern "js" fn ffi_err_get_int_raw(e : @ffi.Js, field : String) -> @ffi.Js =
  #| (e, field) => (e !== null && typeof e === "object" && typeof e[field] === "number" && Number.isInteger(e[field]) && e[field] >= -2147483648 && e[field] <= 2147483647) ? (e[field] | 0) : undefined

///|
/// Read a string field from `self`, returning `None` when missing or non-string.
///
/// - **Extension**: Typed JS error field accessor in `opraying/effect/Interop`.
pub fn JsError::get_string(self : JsError, field : String) -> String? {
  let v = ffi_err_get_string_raw(@ffi.js(self), field)
  if @ffi.ffi_is_undefined(v) {
    None
  } else {
    Some(v.cast())
  }
}

///|
/// Read a 32-bit integer field from `self`, returning `None` when missing,
/// non-numeric, fractional, or outside `Int32` bounds.
///
/// - **Extension**: Typed JS error field accessor in `opraying/effect/Interop`.
pub fn JsError::get_int(self : JsError, field : String) -> Int32? {
  let v = ffi_err_get_int_raw(@ffi.js(self), field)
  if @ffi.ffi_is_undefined(v) {
    None
  } else {
    Some(@ffi.ffi_to_int32(v))
  }
}

///|
/// Read a property. Unchecked: the caller states its type.
///
/// - **Extension**: MoonBit JS FFI / `ServiceTag` capability bridge.
pub fn[T] JsError::unsafe_get(self : JsError, field : String) -> T {
  @ffi.ffi_get(@ffi.js(self), field).cast()
}

///|
/// The `_tag` of the nested `reason` property on compound Effect errors (if any).
///
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn JsError::reason_tag(self : JsError) -> String? {
  @ffi.ffi_reason_tag(@ffi.js(self))
}

///|
/// The nested `reason` object on compound Effect errors (if present).
///
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn JsError::reason(self : JsError) -> JsError? {
  let r = @ffi.ffi_reason_value(@ffi.js(self))
  if @ffi.ffi_is_undefined(r) {
    None
  } else {
    Some(r.cast())
  }
}

///|
/// `message` of an `Error`, else the value as a string.
///
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn JsError::message(self : JsError) -> String {
  @ffi.ffi_error_message(@ffi.js(self))
}

///|
/// The same JavaScript value (`===`).
///
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn JsError::is_same(self : JsError, other : JsError) -> Bool {
  @ffi.ffi_same(@ffi.js(self), @ffi.js(other))
}

///|
pub impl Show for JsError with fn output(self, logger) {
  logger.write_string(@ffi.ffi_to_string(@ffi.js(self)))
}

///|
pub extend JsError with Show::{to_string, output}

///|
/// Turn the failures of an effect made by TypeScript into a MoonBit error
/// type, on the failure path only. A value that `decode` does not know
/// (`None`) is outside the declared error type: it becomes a defect.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Interop`.
pub fn[A, E, R] decode_error(
  effect : @Effect.Effect[A, JsError, R],
  decode : (JsError) -> E?,
) -> @Effect.Effect[A, E, R] {
  @ffi.ffi_catch(@ffi.js(effect), fn(e) {
    match decode(e.cast()) {
      Some(error) => @ffi.ffi_fail(@ffi.js(error))
      None => @ffi.ffi_die(e)
    }
  }).cast()
}

///|
/// Fail with the original TypeScript value again (the inverse of
/// `decode_error`, for errors that keep their `JsError`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Interop`.
pub fn[A, E, R] encode_error(
  effect : @Effect.Effect[A, E, R],
  encode : (E) -> JsError,
) -> @Effect.Effect[A, JsError, R] {
  @ffi.ffi_map_error(@ffi.js(effect), fn(e) { @ffi.js(encode(e.cast())) }).cast()
}

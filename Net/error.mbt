///|
/// Checked network-address or DNS parsing failure
/// (`effect/net/NetAddress.NetAddressError`).
#derive(Eq, Debug)
pub(all) suberror NetAddressError {
  NetAddressError(tag~ : String, message~ : String)
}

///|
pub extend NetAddressError with Eq::{equal, not_equal}

///|
pub extend NetAddressError with Debug::{to_repr}

///|
pub impl Show for NetAddressError with fn output(self, logger) {
  let NetAddressError(tag~, message~) = self
  if message.length() > 0 {
    logger.write_string("\{tag}: \{message}")
  } else {
    logger.write_string(tag)
  }
}

///|
pub extend NetAddressError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn NetAddressError::tag(self : NetAddressError) -> String {
  let NetAddressError(tag~, ..) = self
  tag
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn NetAddressError::message(self : NetAddressError) -> String {
  let NetAddressError(message~, ..) = self
  message
}

///|
/// Construct a `NetAddressError` from decoded upstream error parts.
///
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn NetAddressError::from_upstream(
  tag : String,
  reason : String?,
  message : String,
) -> NetAddressError {
  let t = match reason {
    Some(r) => r
    None => tag
  }
  NetAddressError(tag=t, message~)
}

///|
#warnings("-unused_value")
fn decode_net_address_error_val(e : @ffi.Js) -> NetAddressError {
  if @ffi.ffi_is_mbt_error(e) {
    return e.cast()
  }
  let tag = match @ffi.ffi_error_tag(e) {
    Some(t) => t
    None => "NetAddressError"
  }
  NetAddressError(tag~, message=@ffi.ffi_error_message(e))
}

///|
/// Full-fidelity decoder from a raw upstream `NetAddressError` into MoonBit
/// `NetAddressError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Net`.
pub fn NetAddressError::from_raw(raw : @Effect.RawError) -> NetAddressError {
  decode_net_address_error_val(@ffi.js(raw))
}

///|
#warnings("-unused_value")
fn decode_net_address_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(decode_net_address_error_val(e))
  }
}

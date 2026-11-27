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
  let tag = match @ffi.ffi_reason_tag(e) {
    Some(r) => r
    None =>
      match @ffi.ffi_error_tag(e) {
        Some(t) => t
        None => "NetAddressError"
      }
  }
  NetAddressError(tag~, message=@ffi.ffi_error_message(e))
}

///|
/// Checked DNS lookup/resolution failure (`effect/net/Dns.DnsError`).
#derive(Eq, Debug)
pub(all) suberror DnsError {
  DnsError(tag~ : String, hostname~ : String, code~ : String, message~ : String)
}

///|
pub extend DnsError with Eq::{equal, not_equal}

///|
pub extend DnsError with Debug::{to_repr}

///|
pub impl Show for DnsError with fn output(self, logger) {
  let DnsError(tag~, hostname~, code~, message~) = self
  if message.length() > 0 {
    logger.write_string("\{tag}: \{message}")
  } else if hostname.length() > 0 && code.length() > 0 {
    logger.write_string("\{tag} (\{code}) for \{hostname}")
  } else {
    logger.write_string(tag)
  }
}

///|
pub extend DnsError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn DnsError::tag(self : DnsError) -> String {
  let DnsError(tag~, ..) = self
  tag
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn DnsError::hostname(self : DnsError) -> String {
  let DnsError(hostname~, ..) = self
  hostname
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn DnsError::code(self : DnsError) -> String {
  let DnsError(code~, ..) = self
  code
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn DnsError::message(self : DnsError) -> String {
  let DnsError(message~, ..) = self
  message
}

///|
extern "js" fn ffi_dns_err_str(e : @ffi.Js, key : String) -> String =
  #| (e, key) => (e !== null && typeof e === "object" && typeof e[key] === "string") ? e[key] : ""

///|
extern "js" fn ffi_dns_err_code(e : @ffi.Js) -> String =
  #| (e) => {
  #|   if (e && e.reason && typeof e.reason.code === "string") return e.reason.code;
  #|   if (e && typeof e.code === "string") return e.code;
  #|   if (e && typeof e.method === "string") return e.method;
  #|   return "";
  #| }

///|
/// Full-fidelity decoder from a raw upstream `DnsError` into MoonBit `DnsError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Net`.
pub fn DnsError::from_raw(raw : @Effect.RawError) -> DnsError {
  let e = @ffi.js(raw)
  if @ffi.ffi_is_mbt_error(e) {
    return e.cast()
  }
  let tag = match @ffi.ffi_reason_tag(e) {
    Some(r) => r
    None =>
      match @ffi.ffi_error_tag(e) {
        Some(t) => t
        None => "DnsError"
      }
  }
  DnsError(
    tag~,
    hostname=ffi_dns_err_str(e, "hostname"),
    code=ffi_dns_err_code(e),
    message=@ffi.ffi_error_message(e),
  )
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

///|
extern "js" fn ffi_net_dns_record_types() -> FixedArray[String] =
  #| () => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return Array.from(req("effect/net/Dns").recordTypes, String);
  #| }

///|
extern "js" fn ffi_net_addr_const(name : String) -> @ffi.Js =
  #| (name) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/net/NetAddress")[name];
  #| }

///|
/// List all supported DNS record type names (`Dns.recordTypes`).
///
/// - **Upstream**: `effect/net/Dns.recordTypes`
pub fn dns_record_types() -> Array[String] {
  Array::from_fixed_array(ffi_net_dns_record_types())
}

///|
/// IPv4 loopback address `127.0.0.1` (`NetAddress.ipv4Loopback`).
///
/// - **Upstream**: `effect/net/NetAddress.ipv4Loopback`
pub fn address_ipv4_loopback() -> Ipv4Address {
  ffi_net_addr_const("ipv4Loopback").cast()
}

///|
/// IPv6 loopback address `::1` (`NetAddress.ipv6Loopback`).
///
/// - **Upstream**: `effect/net/NetAddress.ipv6Loopback`
pub fn address_ipv6_loopback() -> Ipv6Address {
  ffi_net_addr_const("ipv6Loopback").cast()
}

///|
/// Pair of `(ipv4Loopback, ipv6Loopback)` (`NetAddress.loopbackAddresses`).
///
/// - **Upstream**: `effect/net/NetAddress.loopbackAddresses`
pub fn address_loopback_addresses() -> (Ipv4Address, Ipv6Address) {
  let pair = ffi_net_addr_const("loopbackAddresses")
  let v4 : Ipv4Address = @ffi.ffi_tuple_at(pair, 0).cast()
  let v6 : Ipv6Address = @ffi.ffi_tuple_at(pair, 1).cast()
  (v4, v6)
}

///|
/// IPv4 unspecified address `0.0.0.0` (`NetAddress.ipv4Unspecified`).
///
/// - **Upstream**: `effect/net/NetAddress.ipv4Unspecified`
pub fn address_ipv4_unspecified() -> Ipv4Address {
  ffi_net_addr_const("ipv4Unspecified").cast()
}

///|
/// IPv6 unspecified address `::` (`NetAddress.ipv6Unspecified`).
///
/// - **Upstream**: `effect/net/NetAddress.ipv6Unspecified`
pub fn address_ipv6_unspecified() -> Ipv6Address {
  ffi_net_addr_const("ipv6Unspecified").cast()
}

///|
/// IPv4 broadcast address `255.255.255.255` (`NetAddress.ipv4Broadcast`).
///
/// - **Upstream**: `effect/net/NetAddress.ipv4Broadcast`
pub fn address_ipv4_broadcast() -> Ipv4Address {
  ffi_net_addr_const("ipv4Broadcast").cast()
}

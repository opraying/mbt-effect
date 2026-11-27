// Built-in `effect/Schema` constant exports and remaining schema utilities.

///|
fn[T, Enc] schema_export(name : String) -> Schema[T, Enc] {
  make(ffi_module_prop("effect/Schema", name))
}

///|
fn int64_from_js_bigint(v : @ffi.Js) -> Int64 raise SchemaError {
  let neg_one : Int64 = -1L
  let res = ffi_js_bigint_to_i64(@ffi.js(neg_one), v)
  if ffi_sync_ok(res) {
    ffi_sync_val(res).cast()
  } else {
    raise SchemaError(message=ffi_sync_err(res))
  }
}

///|
fn int64_to_js_bigint(n : Int64) -> @ffi.Js {
  @ffi.ffi_i64_out(n)
}

///|
fn[Enc] wrap_js_bigint_decoded(raw : @ffi.Js) -> Schema[Int64, Enc] {
  let neg_one : Int64 = -1L
  if ffi_i64_is_signed_js_bigint(@ffi.js(neg_one)) {
    make(raw)
  } else {
    let base : Schema[Unknown, Enc] = make(raw)
    base.transform_try(u => int64_from_js_bigint(@ffi.js(u)), fn(n) {
      int64_to_js_bigint(n).cast()
    })
  }
}

///|
/// Constructs a decode-only `SchemaAST.Link`.
///
/// - **Upstream**: `effect/Schema.linkDecoding`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#linkDecoding
pub fn link_decoding() -> SchemaLinkOut {
  ffi_link_decoding()
}

///|
/// Instantiates a `Schema.Class` directly from already-validated fields without
/// re-running the constructor's schema pass.
///
/// - **Upstream**: `effect/Schema.makeClassTrusted`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#makeClassTrusted
pub fn[C, F] make_class_trusted(self_ : C, fields : F) -> Unknown {
  ffi_make_class_trusted(@ffi.js(self_), @ffi.js(fields))
}

///|
/// Applies optional minimum and/or maximum length constraints to a length-indexed schema.
///
/// - **Upstream**: `effect/Schema.withArrayLengthConstraints`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Schema#withArrayLengthConstraints
#warnings("-unused_trait_bound")
pub fn[T : HasLength, Enc] with_array_length_constraints(
  self_ : Schema[T, Enc],
  minimum? : Int32,
  maximum? : Int32,
) -> Schema[T, Enc] {
  let min_js = match minimum {
    Some(n) => @ffi.js(n)
    None => @ffi.ffi_undefined()
  }
  let max_js = match maximum {
    Some(n) => @ffi.js(n)
    None => @ffi.ffi_undefined()
  }
  make(ffi_with_array_length_constraints(@ffi.js(self_), min_js, max_js))
}

///|
/// Decodes a decimal string into a `BigDecimal` (`Schema.BigDecimalFromString`).
///
/// - **Upstream**: `effect/Schema.BigDecimalFromString`
pub fn big_decimal_from_string() -> Schema[BigDecimal, String] {
  schema_export("BigDecimalFromString")
}

///|
/// Schema for 64-bit integers backed by JavaScript `bigint` (`Schema.BigInt`).
///
/// - **Upstream**: `effect/Schema.BigInt`
pub fn big_int() -> Schema[Int64, Unknown] {
  wrap_js_bigint_decoded(ffi_module_prop("effect/Schema", "BigInt"))
}

///|
/// Schema for byte sizes (`Schema.ByteSize`).
///
/// - **Upstream**: `effect/Schema.ByteSize`
pub fn byte_size() -> Schema[Int64, Unknown] {
  wrap_js_bigint_decoded(ffi_module_prop("effect/Schema", "ByteSize"))
}

///|
/// Decodes a `bigint` into a `ByteSize` (`Schema.ByteSizeFromBigInt`).
///
/// - **Upstream**: `effect/Schema.ByteSizeFromBigInt`
pub fn byte_size_from_big_int() -> Schema[Int64, Unknown] {
  wrap_js_bigint_decoded(ffi_module_prop("effect/Schema", "ByteSizeFromBigInt"))
}

///|
/// Decodes a non-negative `Double` byte count into a `ByteSize` (`Schema.ByteSizeFromNumber`).
///
/// - **Upstream**: `effect/Schema.ByteSizeFromNumber`
pub fn byte_size_from_number() -> Schema[Int64, Double] {
  wrap_js_bigint_decoded(ffi_module_prop("effect/Schema", "ByteSizeFromNumber"))
}

///|
/// Parses a human-readable byte size string (e.g. `"10 KiB"`) into a `ByteSize`
/// (`Schema.ByteSizeFromString`).
///
/// - **Upstream**: `effect/Schema.ByteSizeFromString`
pub fn byte_size_from_string() -> Schema[Int64, String] {
  wrap_js_bigint_decoded(ffi_module_prop("effect/Schema", "ByteSizeFromString"))
}

///|
/// Schema for an HTTP `Cookie` (`Schema.Cookie`).
///
/// - **Upstream**: `effect/Schema.Cookie`
pub fn cookie() -> Schema[Unknown, Unknown] {
  schema_export("Cookie")
}

///|
/// Schema for a collection of HTTP `Cookies` (`Schema.Cookies`).
///
/// - **Upstream**: `effect/Schema.Cookies`
pub fn cookies() -> Schema[Unknown, Unknown] {
  schema_export("Cookies")
}

///|
/// Schema for a JavaScript `Date` instance (`Schema.Date`).
///
/// - **Upstream**: `effect/Schema.Date`
pub fn date() -> Schema[Unknown, Unknown] {
  schema_export("Date")
}

///|
/// Schema for an Effect `DateTime.Utc` (`Schema.DateTimeUtc`).
///
/// - **Upstream**: `effect/Schema.DateTimeUtc`
pub fn date_time_utc() -> Schema[Unknown, Unknown] {
  schema_export("DateTimeUtc")
}

///|
/// Decodes a JavaScript `Date` into `DateTime.Utc` (`Schema.DateTimeUtcFromDate`).
///
/// - **Upstream**: `effect/Schema.DateTimeUtcFromDate`
pub fn date_time_utc_from_date() -> Schema[Unknown, Unknown] {
  schema_export("DateTimeUtcFromDate")
}

///|
/// Decodes an HTTP-date string into `DateTime.Utc` (`Schema.DateTimeUtcFromHttpDate`).
///
/// - **Upstream**: `effect/Schema.DateTimeUtcFromHttpDate`
pub fn date_time_utc_from_http_date() -> Schema[Unknown, String] {
  schema_export("DateTimeUtcFromHttpDate")
}

///|
/// Decodes epoch milliseconds into `DateTime.Utc` (`Schema.DateTimeUtcFromMillis`).
///
/// - **Upstream**: `effect/Schema.DateTimeUtcFromMillis`
pub fn date_time_utc_from_millis() -> Schema[Unknown, Double] {
  schema_export("DateTimeUtcFromMillis")
}

///|
/// Decodes an ISO-8601 string into `DateTime.Utc` (`Schema.DateTimeUtcFromString`).
///
/// - **Upstream**: `effect/Schema.DateTimeUtcFromString`
pub fn date_time_utc_from_string() -> Schema[Unknown, String] {
  schema_export("DateTimeUtcFromString")
}

///|
/// Schema for an Effect `DateTime.Zoned` (`Schema.DateTimeZoned`).
///
/// - **Upstream**: `effect/Schema.DateTimeZoned`
pub fn date_time_zoned() -> Schema[Unknown, Unknown] {
  schema_export("DateTimeZoned")
}

///|
/// Decodes an ISO-8601 zoned timestamp string into `DateTime.Zoned` (`Schema.DateTimeZonedFromString`).
///
/// - **Upstream**: `effect/Schema.DateTimeZonedFromString`
pub fn date_time_zoned_from_string() -> Schema[Unknown, String] {
  schema_export("DateTimeZonedFromString")
}

///|
/// Schema for a DNS A record (`Schema.DnsARecord`).
///
/// - **Upstream**: `effect/Schema.DnsARecord`
pub fn dns_a_record() -> Schema[Unknown, Unknown] {
  schema_export("DnsARecord")
}

///|
/// Schema for a DNS AAAA record (`Schema.DnsAaaaRecord`).
///
/// - **Upstream**: `effect/Schema.DnsAaaaRecord`
pub fn dns_aaaa_record() -> Schema[Unknown, Unknown] {
  schema_export("DnsAaaaRecord")
}

///|
/// Schema for a DNS CAA record (`Schema.DnsCaaRecord`).
///
/// - **Upstream**: `effect/Schema.DnsCaaRecord`
pub fn dns_caa_record() -> Schema[Unknown, Unknown] {
  schema_export("DnsCaaRecord")
}

///|
/// Schema for a DNS CNAME record (`Schema.DnsCnameRecord`).
///
/// - **Upstream**: `effect/Schema.DnsCnameRecord`
pub fn dns_cname_record() -> Schema[Unknown, Unknown] {
  schema_export("DnsCnameRecord")
}

///|
/// Schema for a DNS MX record (`Schema.DnsMxRecord`).
///
/// - **Upstream**: `effect/Schema.DnsMxRecord`
pub fn dns_mx_record() -> Schema[Unknown, Unknown] {
  schema_export("DnsMxRecord")
}

///|
/// Schema for a DNS NAPTR record (`Schema.DnsNaptrRecord`).
///
/// - **Upstream**: `effect/Schema.DnsNaptrRecord`
pub fn dns_naptr_record() -> Schema[Unknown, Unknown] {
  schema_export("DnsNaptrRecord")
}

///|
/// Schema for a DNS NS record (`Schema.DnsNsRecord`).
///
/// - **Upstream**: `effect/Schema.DnsNsRecord`
pub fn dns_ns_record() -> Schema[Unknown, Unknown] {
  schema_export("DnsNsRecord")
}

///|
/// Schema for a DNS PTR record (`Schema.DnsPtrRecord`).
///
/// - **Upstream**: `effect/Schema.DnsPtrRecord`
pub fn dns_ptr_record() -> Schema[Unknown, Unknown] {
  schema_export("DnsPtrRecord")
}

///|
/// Union schema for all DNS record types (`Schema.DnsRecord`).
///
/// - **Upstream**: `effect/Schema.DnsRecord`
pub fn dns_record() -> Schema[Unknown, Unknown] {
  schema_export("DnsRecord")
}

///|
/// Literal union schema for DNS record type strings (`Schema.DnsRecordType`).
///
/// - **Upstream**: `effect/Schema.DnsRecordType`
pub fn dns_record_type() -> Schema[String, String] {
  schema_export("DnsRecordType")
}

///|
/// Schema for a DNS SOA record (`Schema.DnsSoaRecord`).
///
/// - **Upstream**: `effect/Schema.DnsSoaRecord`
pub fn dns_soa_record() -> Schema[Unknown, Unknown] {
  schema_export("DnsSoaRecord")
}

///|
/// Schema for a DNS SRV record (`Schema.DnsSrvRecord`).
///
/// - **Upstream**: `effect/Schema.DnsSrvRecord`
pub fn dns_srv_record() -> Schema[Unknown, Unknown] {
  schema_export("DnsSrvRecord")
}

///|
/// Schema for a DNS TLSA record (`Schema.DnsTlsaRecord`).
///
/// - **Upstream**: `effect/Schema.DnsTlsaRecord`
pub fn dns_tlsa_record() -> Schema[Unknown, Unknown] {
  schema_export("DnsTlsaRecord")
}

///|
/// Schema for a DNS TXT record (`Schema.DnsTxtRecord`).
///
/// - **Upstream**: `effect/Schema.DnsTxtRecord`
pub fn dns_txt_record() -> Schema[Unknown, Unknown] {
  schema_export("DnsTxtRecord")
}

///|
/// Schema for a branded DNS domain name string (`Schema.DomainName`).
///
/// - **Upstream**: `effect/Schema.DomainName`
pub fn domain_name() -> Schema[String, String] {
  schema_export("DomainName")
}

///|
/// Decodes and validates a domain name string (`Schema.DomainNameFromString`).
///
/// - **Upstream**: `effect/Schema.DomainNameFromString`
pub fn domain_name_from_string() -> Schema[String, String] {
  schema_export("DomainNameFromString")
}

///|
/// Schema for `@Effect.Duration` (`Schema.Duration`).
///
/// - **Upstream**: `effect/Schema.Duration`
pub fn duration() -> Schema[@Effect.Duration, @Effect.Duration] {
  schema_export("Duration")
}

///|
/// Decodes an ISO-8601 duration string into `@Effect.Duration` (`Schema.DurationFromIsoString`).
///
/// - **Upstream**: `effect/Schema.DurationFromIsoString`
pub fn duration_from_iso_string() -> Schema[@Effect.Duration, String] {
  schema_export("DurationFromIsoString")
}

///|
/// Decodes nanosecond `bigint` values into `@Effect.Duration` (`Schema.DurationFromNanos`).
///
/// - **Upstream**: `effect/Schema.DurationFromNanos`
pub fn duration_from_nanos() -> Schema[@Effect.Duration, Unknown] {
  schema_export("DurationFromNanos")
}

///|
/// Decodes human-readable duration strings (e.g. `"5 seconds"`) into `@Effect.Duration`
/// (`Schema.DurationFromString`).
///
/// - **Upstream**: `effect/Schema.DurationFromString`
pub fn duration_from_string() -> Schema[@Effect.Duration, String] {
  schema_export("DurationFromString")
}

///|
/// Schema for a standard Web `File` instance (`Schema.File`).
///
/// - **Upstream**: `effect/Schema.File`
pub fn file() -> Schema[Unknown, Unknown] {
  schema_export("File")
}

///|
/// Schema for a standard Web `FormData` instance (`Schema.FormData`).
///
/// - **Upstream**: `effect/Schema.FormData`
pub fn form_data() -> Schema[Unknown, Unknown] {
  schema_export("FormData")
}

///|
/// Schema for Effect HTTP `Headers` (`Schema.Headers`).
///
/// - **Upstream**: `effect/Schema.Headers`
pub fn headers() -> Schema[Unknown, Unknown] {
  schema_export("Headers")
}

///|
/// Schema for a network `Host` (`IpAddress | ScopedIpv6Literal | DomainName`, `Schema.Host`).
///
/// - **Upstream**: `effect/Schema.Host`
pub fn host() -> Schema[Unknown, Unknown] {
  schema_export("Host")
}

///|
/// Decodes a host string into a `Host` (`Schema.HostFromString`).
///
/// - **Upstream**: `effect/Schema.HostFromString`
pub fn host_from_string() -> Schema[Unknown, String] {
  schema_export("HostFromString")
}

///|
/// Schema for a `HostPort` pair (`Schema.HostPort`).
///
/// - **Upstream**: `effect/Schema.HostPort`
pub fn host_port() -> Schema[Unknown, Unknown] {
  schema_export("HostPort")
}

///|
/// Decodes a `"host:port"` string into `HostPort` (`Schema.HostPortFromString`).
///
/// - **Upstream**: `effect/Schema.HostPortFromString`
pub fn host_port_from_string() -> Schema[Unknown, String] {
  schema_export("HostPortFromString")
}

///|
/// Schema for a socket `InetAddress` (`Schema.InetAddress`).
///
/// - **Upstream**: `effect/Schema.InetAddress`
pub fn inet_address() -> Schema[Unknown, Unknown] {
  schema_export("InetAddress")
}

///|
/// Decodes an `"ip:port"` string into `InetAddress` (`Schema.InetAddressFromString`).
///
/// - **Upstream**: `effect/Schema.InetAddressFromString`
pub fn inet_address_from_string() -> Schema[Unknown, String] {
  schema_export("InetAddressFromString")
}

///|
/// Schema for an IPv4 `InetAddressV4` (`Schema.InetAddressV4`).
///
/// - **Upstream**: `effect/Schema.InetAddressV4`
pub fn inet_address_v4() -> Schema[Unknown, Unknown] {
  schema_export("InetAddressV4")
}

///|
/// Schema for an IPv6 `InetAddressV6` (`Schema.InetAddressV6`).
///
/// - **Upstream**: `effect/Schema.InetAddressV6`
pub fn inet_address_v6() -> Schema[Unknown, Unknown] {
  schema_export("InetAddressV6")
}

///|
/// Schema for an `IpAddress` (`Schema.IpAddress`).
///
/// - **Upstream**: `effect/Schema.IpAddress`
pub fn ip_address() -> Schema[Unknown, Unknown] {
  schema_export("IpAddress")
}

///|
/// Decodes an IPv4 or IPv6 string into `IpAddress` (`Schema.IpAddressFromString`).
///
/// - **Upstream**: `effect/Schema.IpAddressFromString`
pub fn ip_address_from_string() -> Schema[Unknown, String] {
  schema_export("IpAddressFromString")
}

///|
/// Schema for an `IpInterface` (`Schema.IpInterface`).
///
/// - **Upstream**: `effect/Schema.IpInterface`
pub fn ip_interface() -> Schema[Unknown, Unknown] {
  schema_export("IpInterface")
}

///|
/// Decodes a CIDR interface string into `IpInterface` (`Schema.IpInterfaceFromString`).
///
/// - **Upstream**: `effect/Schema.IpInterfaceFromString`
pub fn ip_interface_from_string() -> Schema[Unknown, String] {
  schema_export("IpInterfaceFromString")
}

///|
/// Schema for a link-local IP address (`Schema.IpLinkLocalAddress`).
///
/// - **Upstream**: `effect/Schema.IpLinkLocalAddress`
pub fn ip_link_local_address() -> Schema[Unknown, Unknown] {
  schema_export("IpLinkLocalAddress")
}

///|
/// Decodes a link-local IP address string (`Schema.IpLinkLocalAddressFromString`).
///
/// - **Upstream**: `effect/Schema.IpLinkLocalAddressFromString`
pub fn ip_link_local_address_from_string() -> Schema[Unknown, String] {
  schema_export("IpLinkLocalAddressFromString")
}

///|
/// Schema for a loopback IP address (`Schema.IpLoopbackAddress`).
///
/// - **Upstream**: `effect/Schema.IpLoopbackAddress`
pub fn ip_loopback_address() -> Schema[Unknown, Unknown] {
  schema_export("IpLoopbackAddress")
}

///|
/// Decodes a loopback IP address string (`Schema.IpLoopbackAddressFromString`).
///
/// - **Upstream**: `effect/Schema.IpLoopbackAddressFromString`
pub fn ip_loopback_address_from_string() -> Schema[Unknown, String] {
  schema_export("IpLoopbackAddressFromString")
}

///|
/// Schema for a multicast IP address (`Schema.IpMulticastAddress`).
///
/// - **Upstream**: `effect/Schema.IpMulticastAddress`
pub fn ip_multicast_address() -> Schema[Unknown, Unknown] {
  schema_export("IpMulticastAddress")
}

///|
/// Decodes a multicast IP address string (`Schema.IpMulticastAddressFromString`).
///
/// - **Upstream**: `effect/Schema.IpMulticastAddressFromString`
pub fn ip_multicast_address_from_string() -> Schema[Unknown, String] {
  schema_export("IpMulticastAddressFromString")
}

///|
/// Schema for an `IpNetwork` (`Schema.IpNetwork`).
///
/// - **Upstream**: `effect/Schema.IpNetwork`
pub fn ip_network() -> Schema[Unknown, Unknown] {
  schema_export("IpNetwork")
}

///|
/// Decodes a CIDR network string into `IpNetwork` (`Schema.IpNetworkFromString`).
///
/// - **Upstream**: `effect/Schema.IpNetworkFromString`
pub fn ip_network_from_string() -> Schema[Unknown, String] {
  schema_export("IpNetworkFromString")
}

///|
/// Schema for a unicast IP address (`Schema.IpUnicastAddress`).
///
/// - **Upstream**: `effect/Schema.IpUnicastAddress`
pub fn ip_unicast_address() -> Schema[Unknown, Unknown] {
  schema_export("IpUnicastAddress")
}

///|
/// Decodes a unicast IP address string (`Schema.IpUnicastAddressFromString`).
///
/// - **Upstream**: `effect/Schema.IpUnicastAddressFromString`
pub fn ip_unicast_address_from_string() -> Schema[Unknown, String] {
  schema_export("IpUnicastAddressFromString")
}

///|
/// Schema for an unspecified IP address (`Schema.IpUnspecifiedAddress`).
///
/// - **Upstream**: `effect/Schema.IpUnspecifiedAddress`
pub fn ip_unspecified_address() -> Schema[Unknown, Unknown] {
  schema_export("IpUnspecifiedAddress")
}

///|
/// Decodes an unspecified IP address string (`Schema.IpUnspecifiedAddressFromString`).
///
/// - **Upstream**: `effect/Schema.IpUnspecifiedAddressFromString`
pub fn ip_unspecified_address_from_string() -> Schema[Unknown, String] {
  schema_export("IpUnspecifiedAddressFromString")
}

///|
/// Schema for an `Ipv4Address` (`Schema.Ipv4Address`).
///
/// - **Upstream**: `effect/Schema.Ipv4Address`
pub fn ipv4_address() -> Schema[Unknown, Unknown] {
  schema_export("Ipv4Address")
}

///|
/// Decodes an IPv4 address string (`Schema.Ipv4AddressFromString`).
///
/// - **Upstream**: `effect/Schema.Ipv4AddressFromString`
pub fn ipv4_address_from_string() -> Schema[Unknown, String] {
  schema_export("Ipv4AddressFromString")
}

///|
/// Schema for an IPv4 broadcast address (`Schema.Ipv4BroadcastAddress`).
///
/// - **Upstream**: `effect/Schema.Ipv4BroadcastAddress`
pub fn ipv4_broadcast_address() -> Schema[Unknown, Unknown] {
  schema_export("Ipv4BroadcastAddress")
}

///|
/// Decodes an IPv4 broadcast address string (`Schema.Ipv4BroadcastAddressFromString`).
///
/// - **Upstream**: `effect/Schema.Ipv4BroadcastAddressFromString`
pub fn ipv4_broadcast_address_from_string() -> Schema[Unknown, String] {
  schema_export("Ipv4BroadcastAddressFromString")
}

///|
/// Schema for an `Ipv4Interface` (`Schema.Ipv4Interface`).
///
/// - **Upstream**: `effect/Schema.Ipv4Interface`
pub fn ipv4_interface() -> Schema[Unknown, Unknown] {
  schema_export("Ipv4Interface")
}

///|
/// Decodes an IPv4 CIDR interface string (`Schema.Ipv4InterfaceFromString`).
///
/// - **Upstream**: `effect/Schema.Ipv4InterfaceFromString`
pub fn ipv4_interface_from_string() -> Schema[Unknown, String] {
  schema_export("Ipv4InterfaceFromString")
}

///|
/// Schema for an `Ipv4Network` (`Schema.Ipv4Network`).
///
/// - **Upstream**: `effect/Schema.Ipv4Network`
pub fn ipv4_network() -> Schema[Unknown, Unknown] {
  schema_export("Ipv4Network")
}

///|
/// Decodes an IPv4 CIDR network string (`Schema.Ipv4NetworkFromString`).
///
/// - **Upstream**: `effect/Schema.Ipv4NetworkFromString`
pub fn ipv4_network_from_string() -> Schema[Unknown, String] {
  schema_export("Ipv4NetworkFromString")
}

///|
/// Schema for a private IPv4 address (`Schema.Ipv4PrivateAddress`).
///
/// - **Upstream**: `effect/Schema.Ipv4PrivateAddress`
pub fn ipv4_private_address() -> Schema[Unknown, Unknown] {
  schema_export("Ipv4PrivateAddress")
}

///|
/// Decodes a private IPv4 address string (`Schema.Ipv4PrivateAddressFromString`).
///
/// - **Upstream**: `effect/Schema.Ipv4PrivateAddressFromString`
pub fn ipv4_private_address_from_string() -> Schema[Unknown, String] {
  schema_export("Ipv4PrivateAddressFromString")
}

///|
/// Schema for an `Ipv6Address` (`Schema.Ipv6Address`).
///
/// - **Upstream**: `effect/Schema.Ipv6Address`
pub fn ipv6_address() -> Schema[Unknown, Unknown] {
  schema_export("Ipv6Address")
}

///|
/// Decodes an IPv6 address string (`Schema.Ipv6AddressFromString`).
///
/// - **Upstream**: `effect/Schema.Ipv6AddressFromString`
pub fn ipv6_address_from_string() -> Schema[Unknown, String] {
  schema_export("Ipv6AddressFromString")
}

///|
/// Schema for an `Ipv6Interface` (`Schema.Ipv6Interface`).
///
/// - **Upstream**: `effect/Schema.Ipv6Interface`
pub fn ipv6_interface() -> Schema[Unknown, Unknown] {
  schema_export("Ipv6Interface")
}

///|
/// Decodes an IPv6 CIDR interface string (`Schema.Ipv6InterfaceFromString`).
///
/// - **Upstream**: `effect/Schema.Ipv6InterfaceFromString`
pub fn ipv6_interface_from_string() -> Schema[Unknown, String] {
  schema_export("Ipv6InterfaceFromString")
}

///|
/// Schema for an `Ipv6Network` (`Schema.Ipv6Network`).
///
/// - **Upstream**: `effect/Schema.Ipv6Network`
pub fn ipv6_network() -> Schema[Unknown, Unknown] {
  schema_export("Ipv6Network")
}

///|
/// Decodes an IPv6 CIDR network string (`Schema.Ipv6NetworkFromString`).
///
/// - **Upstream**: `effect/Schema.Ipv6NetworkFromString`
pub fn ipv6_network_from_string() -> Schema[Unknown, String] {
  schema_export("Ipv6NetworkFromString")
}

///|
/// Schema for an IPv6 unique local address (`Schema.Ipv6UniqueLocalAddress`).
///
/// - **Upstream**: `effect/Schema.Ipv6UniqueLocalAddress`
pub fn ipv6_unique_local_address() -> Schema[Unknown, Unknown] {
  schema_export("Ipv6UniqueLocalAddress")
}

///|
/// Decodes an IPv6 unique local address string (`Schema.Ipv6UniqueLocalAddressFromString`).
///
/// - **Upstream**: `effect/Schema.Ipv6UniqueLocalAddressFromString`
pub fn ipv6_unique_local_address_from_string() -> Schema[Unknown, String] {
  schema_export("Ipv6UniqueLocalAddressFromString")
}

///|
/// Schema for a `MacAddress` (`Schema.MacAddress`).
///
/// - **Upstream**: `effect/Schema.MacAddress`
pub fn mac_address() -> Schema[Unknown, Unknown] {
  schema_export("MacAddress")
}

///|
/// Decodes a MAC address string (`Schema.MacAddressFromString`).
///
/// - **Upstream**: `effect/Schema.MacAddressFromString`
pub fn mac_address_from_string() -> Schema[Unknown, String] {
  schema_export("MacAddressFromString")
}

///|
/// Schema for a MAC broadcast address (`Schema.MacBroadcastAddress`).
///
/// - **Upstream**: `effect/Schema.MacBroadcastAddress`
pub fn mac_broadcast_address() -> Schema[Unknown, Unknown] {
  schema_export("MacBroadcastAddress")
}

///|
/// Decodes a MAC broadcast address string (`Schema.MacBroadcastAddressFromString`).
///
/// - **Upstream**: `effect/Schema.MacBroadcastAddressFromString`
pub fn mac_broadcast_address_from_string() -> Schema[Unknown, String] {
  schema_export("MacBroadcastAddressFromString")
}

///|
/// Schema for a locally administered MAC address (`Schema.MacLocallyAdministeredAddress`).
///
/// - **Upstream**: `effect/Schema.MacLocallyAdministeredAddress`
pub fn mac_locally_administered_address() -> Schema[Unknown, Unknown] {
  schema_export("MacLocallyAdministeredAddress")
}

///|
/// Decodes a locally administered MAC address string (`Schema.MacLocallyAdministeredAddressFromString`).
///
/// - **Upstream**: `effect/Schema.MacLocallyAdministeredAddressFromString`
pub fn mac_locally_administered_address_from_string() -> Schema[Unknown, String] {
  schema_export("MacLocallyAdministeredAddressFromString")
}

///|
/// Schema for a multicast MAC address (`Schema.MacMulticastAddress`).
///
/// - **Upstream**: `effect/Schema.MacMulticastAddress`
pub fn mac_multicast_address() -> Schema[Unknown, Unknown] {
  schema_export("MacMulticastAddress")
}

///|
/// Decodes a multicast MAC address string (`Schema.MacMulticastAddressFromString`).
///
/// - **Upstream**: `effect/Schema.MacMulticastAddressFromString`
pub fn mac_multicast_address_from_string() -> Schema[Unknown, String] {
  schema_export("MacMulticastAddressFromString")
}

///|
/// Schema for a unicast MAC address (`Schema.MacUnicastAddress`).
///
/// - **Upstream**: `effect/Schema.MacUnicastAddress`
pub fn mac_unicast_address() -> Schema[Unknown, Unknown] {
  schema_export("MacUnicastAddress")
}

///|
/// Decodes a unicast MAC address string (`Schema.MacUnicastAddressFromString`).
///
/// - **Upstream**: `effect/Schema.MacUnicastAddressFromString`
pub fn mac_unicast_address_from_string() -> Schema[Unknown, String] {
  schema_export("MacUnicastAddressFromString")
}

///|
/// Schema for a universally administered MAC address (`Schema.MacUniversallyAdministeredAddress`).
///
/// - **Upstream**: `effect/Schema.MacUniversallyAdministeredAddress`
pub fn mac_universally_administered_address() -> Schema[Unknown, Unknown] {
  schema_export("MacUniversallyAdministeredAddress")
}

///|
/// Decodes a universally administered MAC address string (`Schema.MacUniversallyAdministeredAddressFromString`).
///
/// - **Upstream**: `effect/Schema.MacUniversallyAdministeredAddressFromString`
pub fn mac_universally_administered_address_from_string() -> Schema[
  Unknown,
  String,
] {
  schema_export("MacUniversallyAdministeredAddressFromString")
}

///|
/// Schema for a mutable JSON value (`Schema.MutableJson`).
///
/// - **Upstream**: `effect/Schema.MutableJson`
pub fn mutable_json() -> Schema[Unknown, Unknown] {
  schema_export("MutableJson")
}

///|
/// Schema for any non-null JavaScript object (`Schema.ObjectKeyword`).
///
/// - **Upstream**: `effect/Schema.ObjectKeyword`
pub fn object_keyword() -> Schema[Unknown, Unknown] {
  schema_export("ObjectKeyword")
}

///|
/// Schema for a JavaScript `PropertyKey` (`string | number | symbol`, `Schema.PropertyKey`).
///
/// - **Upstream**: `effect/Schema.PropertyKey`
pub fn property_key() -> Schema[Unknown, Unknown] {
  schema_export("PropertyKey")
}

///|
/// Schema for an Effect `Rational` (`Schema.Rational`).
///
/// - **Upstream**: `effect/Schema.Rational`
pub fn rational() -> Schema[Unknown, Unknown] {
  schema_export("Rational")
}

///|
/// Decodes a rational string (e.g. `"3/4"`) into `Rational` (`Schema.RationalFromString`).
///
/// - **Upstream**: `effect/Schema.RationalFromString`
pub fn rational_from_string() -> Schema[Unknown, String] {
  schema_export("RationalFromString")
}

///|
/// Decodes `Cookies` into a plain JS `Record<string, string>` (`Schema.RecordFromCookies`).
///
/// - **Upstream**: `effect/Schema.RecordFromCookies`
pub fn record_from_cookies() -> Schema[Unknown, Unknown] {
  schema_export("RecordFromCookies")
}

///|
/// Decodes `UrlParams` into a plain JS record (`Schema.RecordFromUrlParams`).
///
/// - **Upstream**: `effect/Schema.RecordFromUrlParams`
pub fn record_from_url_params() -> Schema[Unknown, Unknown] {
  schema_export("RecordFromUrlParams")
}

///|
/// Schema for a JavaScript `RegExp` instance (`Schema.RegExp`).
///
/// - **Upstream**: `effect/Schema.RegExp`
pub fn reg_exp() -> Schema[Unknown, Unknown] {
  schema_export("RegExp")
}

///|
/// Schema for an HTTP `Retry-After` value (`Schema.RetryAfter`).
///
/// - **Upstream**: `effect/Schema.RetryAfter`
pub fn retry_after() -> Schema[Unknown, Unknown] {
  schema_export("RetryAfter")
}

///|
/// Decodes an HTTP `Retry-After` header string (`Schema.RetryAfterFromString`).
///
/// - **Upstream**: `effect/Schema.RetryAfterFromString`
pub fn retry_after_from_string() -> Schema[Unknown, String] {
  schema_export("RetryAfterFromString")
}

///|
/// Schema for a scoped IPv6 literal string (`Schema.ScopedIpv6Literal`).
///
/// - **Upstream**: `effect/Schema.ScopedIpv6Literal`
pub fn scoped_ipv6_literal() -> Schema[String, String] {
  schema_export("ScopedIpv6Literal")
}

///|
/// Decodes a scoped IPv6 literal string (`Schema.ScopedIpv6LiteralFromString`).
///
/// - **Upstream**: `effect/Schema.ScopedIpv6LiteralFromString`
pub fn scoped_ipv6_literal_from_string() -> Schema[String, String] {
  schema_export("ScopedIpv6LiteralFromString")
}

///|
/// Schema for a `SemVer` value (`Schema.SemVer`).
///
/// - **Upstream**: `effect/Schema.SemVer`
pub fn sem_ver() -> Schema[Unknown, Unknown] {
  schema_export("SemVer")
}

///|
/// Decodes a semantic version string into `SemVer` (`Schema.SemVerFromString`).
///
/// - **Upstream**: `effect/Schema.SemVerFromString`
pub fn sem_ver_from_string() -> Schema[Unknown, String] {
  schema_export("SemVerFromString")
}

///|
/// Schema for a `SemVerRange` (`Schema.SemVerRange`).
///
/// - **Upstream**: `effect/Schema.SemVerRange`
pub fn sem_ver_range() -> Schema[Unknown, Unknown] {
  schema_export("SemVerRange")
}

///|
/// Decodes a semantic version range string into `SemVerRange` (`Schema.SemVerRangeFromString`).
///
/// - **Upstream**: `effect/Schema.SemVerRangeFromString`
pub fn sem_ver_range_from_string() -> Schema[Unknown, String] {
  schema_export("SemVerRangeFromString")
}

///|
/// Schema for a `SocketAddress` (`Schema.SocketAddress`).
///
/// - **Upstream**: `effect/Schema.SocketAddress`
pub fn socket_address() -> Schema[Unknown, Unknown] {
  schema_export("SocketAddress")
}

///|
/// Schema for Standard Schema v1 failure results (`Schema.StandardSchemaV1FailureResult`).
///
/// - **Upstream**: `effect/Schema.StandardSchemaV1FailureResult`
pub fn standard_schema_v1_failure_result() -> Schema[Unknown, Unknown] {
  schema_export("StandardSchemaV1FailureResult")
}

///|
/// String schema preserving autocomplete-friendly literal type hints
/// (`Schema.StringForLiteralAutocomplete`).
///
/// - **Upstream**: `effect/Schema.StringForLiteralAutocomplete`
pub fn string_for_literal_autocomplete() -> Schema[String, String] {
  schema_export("StringForLiteralAutocomplete")
}

///|
/// Schema for a `DateTime.TimeZone` (`Schema.TimeZone`).
///
/// - **Upstream**: `effect/Schema.TimeZone`
pub fn time_zone() -> Schema[Unknown, Unknown] {
  schema_export("TimeZone")
}

///|
/// Decodes an IANA or offset string into `DateTime.TimeZone` (`Schema.TimeZoneFromString`).
///
/// - **Upstream**: `effect/Schema.TimeZoneFromString`
pub fn time_zone_from_string() -> Schema[Unknown, String] {
  schema_export("TimeZoneFromString")
}

///|
/// Schema for a `DateTime.TimeZone.Named` (`Schema.TimeZoneNamed`).
///
/// - **Upstream**: `effect/Schema.TimeZoneNamed`
pub fn time_zone_named() -> Schema[Unknown, Unknown] {
  schema_export("TimeZoneNamed")
}

///|
/// Decodes an IANA zone string into `DateTime.TimeZone.Named` (`Schema.TimeZoneNamedFromString`).
///
/// - **Upstream**: `effect/Schema.TimeZoneNamedFromString`
pub fn time_zone_named_from_string() -> Schema[Unknown, String] {
  schema_export("TimeZoneNamedFromString")
}

///|
/// Schema for a `DateTime.TimeZone.Offset` (`Schema.TimeZoneOffset`).
///
/// - **Upstream**: `effect/Schema.TimeZoneOffset`
pub fn time_zone_offset() -> Schema[Unknown, Unknown] {
  schema_export("TimeZoneOffset")
}

///|
/// Schema for a Web `URL` instance (`Schema.URL`).
///
/// - **Upstream**: `effect/Schema.URL`
pub fn url() -> Schema[Unknown, Unknown] {
  schema_export("URL")
}

///|
/// Schema for a Web `URLSearchParams` instance (`Schema.URLSearchParams`).
///
/// - **Upstream**: `effect/Schema.URLSearchParams`
pub fn url_search_params() -> Schema[Unknown, Unknown] {
  schema_export("URLSearchParams")
}

///|
/// Schema for a `UnixPathAddress` (`Schema.UnixPathAddress`).
///
/// - **Upstream**: `effect/Schema.UnixPathAddress`
pub fn unix_path_address() -> Schema[Unknown, Unknown] {
  schema_export("UnixPathAddress")
}

///|
/// Decodes a Unix socket path string into `UnixPathAddress` (`Schema.UnixPathAddressFromString`).
///
/// - **Upstream**: `effect/Schema.UnixPathAddressFromString`
pub fn unix_path_address_from_string() -> Schema[Unknown, String] {
  schema_export("UnixPathAddressFromString")
}

///|
/// Schema for Effect HTTP `UrlParams` (`Schema.UrlParams`).
///
/// - **Upstream**: `effect/Schema.UrlParams`
pub fn url_params() -> Schema[Unknown, Unknown] {
  schema_export("UrlParams")
}

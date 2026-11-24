// Generated FFI declarations by scripts/gen-effect.mjs for Net. Do not edit.

///|
extern "js" fn ffi_svc_address_resolver_resolve(
  self_ : AddressResolver,
  target : AddressResolverTarget,
  options : AddressResolverOptionsHandle,
) -> @ffi.Js =
  #| (self_, target, options) => self_.resolve(target, options)

///|
fn _gen_try_decode_union_0e050eb4(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "NetAddressError" => {
      let _e : Error = NetAddressError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_address_resolver_options(scope_id : @ffi.Js) -> @ffi.Js =
  #| (scopeId) => {
  #|   const _o = {};
  #|   if (scopeId !== undefined) _o["scopeId"] = scopeId;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/net/AddressResolver")
extern "js" fn ffi_address_resolver_make(
  dns : @ffi.Js,
  options : @ffi.Js,
) -> AddressResolverMakeOut = "make"

///|
#module("effect/net/AddressResolver")
extern "js" fn ffi_address_resolver_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_is_record_type(u : @ffi.Js) -> Bool = "isRecordType"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_is_dns_record(u : @ffi.Js) -> Bool = "isDnsRecord"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_make_record(
  type_ : @ffi.Js,
  fields : RecordFields,
) -> @ffi.Js = "makeRecord"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_make_record_unsafe(
  type_ : @ffi.Js,
  fields : RecordFields,
) -> RecordFor = "makeRecordUnsafe"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_record_format_record(self_ : DnsRecord) -> String = "formatRecord"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_reverse_name(address : IpAddress) -> DomainName = "reverseName"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_name_server_from_string(input : String) -> @ffi.Js = "nameServerFromString"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_name_server_from_input(input : String) -> @ffi.Js = "nameServerFromInput"

///|
extern "js" fn ffi_opts_dns_options(family : @ffi.Js) -> @ffi.Js =
  #| (family) => {
  #|   const _o = {};
  #|   if (family !== undefined) _o["family"] = family;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_dns_lookup(
  self_ : Dns,
  host : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, host, options) => self_.lookup(host, options)

///|
extern "js" fn ffi_svc_dns_resolve(
  self_ : Dns,
  name : String,
  type_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name, arg_type) => self_.resolve(name, arg_type)

///|
extern "js" fn ffi_svc_dns_reverse(self_ : Dns, address : String) -> @ffi.Js =
  #| (self_, address) => self_.reverse(address)

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_make(impl_ : @ffi.Js) -> DnsMakeOut = "make"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_make_static(zone : StaticZone) -> @ffi.Js = "makeStatic"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_layer_static(zone : StaticZone) -> @ffi.Js = "layerStatic"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_is_domain_name(u : @ffi.Js) -> Bool = "isDomainName"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_is_host(u : @ffi.Js) -> Bool = "isHost"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_is_host_port(u : @ffi.Js) -> Bool = "isHostPort"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_domain_name_from_string(input : String) -> @ffi.Js = "domainNameFromString"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_domain_name_from_string_unsafe(
  input : String,
) -> DomainName = "domainNameFromStringUnsafe"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_domain_name_from_input(input : String) -> @ffi.Js = "domainNameFromInput"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_domain_name_from_input_unsafe(
  input : String,
) -> DomainName = "domainNameFromInputUnsafe"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_from_string(input : String) -> @ffi.Js = "hostFromString"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_from_string_unsafe(input : String) -> Host = "hostFromStringUnsafe"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_from_input(input : String) -> @ffi.Js = "hostFromInput"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_from_input_unsafe(input : String) -> Host = "hostFromInputUnsafe"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_format_host(self_ : Host) -> String = "formatHost"

///|
#module("effect/net/Host")
extern "js" fn ffi_domain_name_is_fully_qualified(self_ : DomainName) -> Bool = "isFullyQualified"

///|
#module("effect/net/Host")
extern "js" fn ffi_domain_name_to_fully_qualified(
  self_ : DomainName,
) -> DomainName = "toFullyQualified"

///|
#module("effect/net/Host")
extern "js" fn ffi_domain_name_to_relative(self_ : DomainName) -> DomainName = "toRelative"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_port(host : Host, port : Int32) -> @ffi.Js = "hostPort"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_port_unsafe(host : Host, port : Int32) -> HostPort = "hostPortUnsafe"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_port_from_string(input : String) -> @ffi.Js = "hostPortFromString"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_port_from_string_unsafe(input : String) -> HostPort = "hostPortFromStringUnsafe"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_port_from_input(input : String) -> @ffi.Js = "hostPortFromInput"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_port_from_input_unsafe(input : String) -> HostPort = "hostPortFromInputUnsafe"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_port_format_host_port(self_ : HostPort) -> String = "formatHostPort"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_parse_hosts_file(text : String) -> HostsTable = "parseHostsFile"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_is_ipv4_interface(u : @ffi.Js) -> Bool = "isIpv4Interface"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_is_ipv6_interface(u : @ffi.Js) -> Bool = "isIpv6Interface"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_is_ip_interface(u : @ffi.Js) -> Bool = "isIpInterface"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_make(
  address : @ffi.Js,
  prefix_length : Int32,
) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_ip_interface_options(prefix : @ffi.Js) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_ipv4_from_string(
  input : String,
  options : @ffi.Js,
) -> @ffi.Js = "ipv4FromString"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_ipv6_from_string(
  input : String,
  options : @ffi.Js,
) -> @ffi.Js = "ipv6FromString"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_from_string(
  input : String,
  options : @ffi.Js,
) -> @ffi.Js = "fromString"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_ipv4_from_input(
  input : String,
  options : @ffi.Js,
) -> @ffi.Js = "ipv4FromInput"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_ipv6_from_input(
  input : String,
  options : @ffi.Js,
) -> @ffi.Js = "ipv6FromInput"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_from_input(
  input : String,
  options : @ffi.Js,
) -> @ffi.Js = "fromInput"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_from_input_unsafe(
  input : String,
  options : @ffi.Js,
) -> IpInterface = "fromInputUnsafe"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_make_unsafe(
  address : @ffi.Js,
  prefix_length : Int32,
) -> IpInterface = "makeUnsafe"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_from_string_unsafe(
  input : String,
  options : @ffi.Js,
) -> IpInterface = "fromStringUnsafe"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_format(self_ : IpInterface) -> String = "format"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_is_ipv4_network(u : @ffi.Js) -> Bool = "isIpv4Network"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_is_ipv6_network(u : @ffi.Js) -> Bool = "isIpv6Network"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_is_ip_network(u : @ffi.Js) -> Bool = "isIpNetwork"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_make(
  address : @ffi.Js,
  prefix_length : Int32,
) -> @ffi.Js = "make"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_from_address(
  address : @ffi.Js,
  prefix_length : Int32,
) -> @ffi.Js = "fromAddress"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_from_interface(self_ : IpInterface) -> IpNetwork = "fromInterface"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_ipv4_from_string(input : String) -> @ffi.Js = "ipv4FromString"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_ipv6_from_string(input : String) -> @ffi.Js = "ipv6FromString"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_from_string(input : String) -> @ffi.Js = "fromString"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_ipv4_from_input(input : String) -> @ffi.Js = "ipv4FromInput"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_ipv6_from_input(input : String) -> @ffi.Js = "ipv6FromInput"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_from_input(input : String) -> @ffi.Js = "fromInput"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_from_input_unsafe(input : String) -> IpNetwork = "fromInputUnsafe"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_make_unsafe(
  address : @ffi.Js,
  prefix_length : Int32,
) -> IpNetwork = "makeUnsafe"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_from_address_unsafe(
  address : @ffi.Js,
  prefix_length : Int32,
) -> IpNetwork = "fromAddressUnsafe"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_from_string_unsafe(input : String) -> IpNetwork = "fromStringUnsafe"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_format(self_ : IpNetwork) -> String = "format"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_first_address(self_ : IpNetwork) -> @ffi.Js = "firstAddress"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_last_address(self_ : IpNetwork) -> Family = "lastAddress"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_address_count(self_ : IpNetwork) -> Int64 = "addressCount"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_contains(
  self_ : IpNetwork,
  address : IpAddress,
) -> Bool = "contains"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_contains_network(
  self_ : IpNetwork,
  other : IpNetwork,
) -> Bool = "containsNetwork"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_overlaps(
  self_ : IpNetwork,
  other : IpNetwork,
) -> Bool = "overlaps"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_ipv4_address(u : @ffi.Js) -> Bool = "isIpv4Address"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_ipv6_address(u : @ffi.Js) -> Bool = "isIpv6Address"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_ip_address(u : @ffi.Js) -> Bool = "isIpAddress"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_width(address : IpAddress) -> @ffi.Js = "width"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_family_of(self_ : NetAddressSelf) -> @ffi.Js = "familyOf"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_family(self_ : @ffi.Js, family : String) -> Bool = "isFamily"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_mac_address(u : @ffi.Js) -> Bool = "isMacAddress"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_inet_address_v4(u : @ffi.Js) -> Bool = "isInetAddressV4"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_inet_address_v6(u : @ffi.Js) -> Bool = "isInetAddressV6"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_inet_address(u : @ffi.Js) -> Bool = "isInetAddress"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_unix_path_address(u : @ffi.Js) -> Bool = "isUnixPathAddress"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_socket_address(u : @ffi.Js) -> Bool = "isSocketAddress"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv4_from_bytes_unsafe(bytes : Bytes) -> Ipv4Address = "ipv4FromBytesUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv6_from_bytes_unsafe(bytes : Bytes) -> Ipv6Address = "ipv6FromBytesUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv4_from_octets(octets : @ffi.Js) -> @ffi.Js = "ipv4FromOctets"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv6_from_segments(segments : @ffi.Js) -> @ffi.Js = "ipv6FromSegments"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_mac_address_from_octets(octets : @ffi.Js) -> @ffi.Js = "macAddressFromOctets"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_mac_address_from_string(input : String) -> @ffi.Js = "macAddressFromString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_mac_address_from_string_unsafe(
  input : String,
) -> MacAddress = "macAddressFromStringUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_mac_address_from_input(input : String) -> @ffi.Js = "macAddressFromInput"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_mac_address_from_input_unsafe(
  input : String,
) -> MacAddress = "macAddressFromInputUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv4_from_string(input : String) -> @ffi.Js = "ipv4FromString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv6_from_string(input : String) -> @ffi.Js = "ipv6FromString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ip_from_string(input : String) -> @ffi.Js = "ipFromString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ip_from_string_unsafe(input : String) -> IpAddress = "ipFromStringUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ip_from_input(input : String) -> @ffi.Js = "ipFromInput"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ip_from_input_unsafe(input : String) -> IpAddress = "ipFromInputUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv4_from_input(input : String) -> @ffi.Js = "ipv4FromInput"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv6_from_input(input : String) -> @ffi.Js = "ipv6FromInput"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_scoped_ipv6_literal(u : @ffi.Js) -> Bool = "isScopedIpv6Literal"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_scoped_ipv6_literal_from_string(
  input : String,
) -> @ffi.Js = "scopedIpv6LiteralFromString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_scoped_ipv6_literal_from_input(
  input : String,
) -> @ffi.Js = "scopedIpv6LiteralFromInput"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_ipv4_address_ipv4_to_octets(
  self_ : Ipv4Address,
) -> NetAddressIpv4ToOctetsOut = "ipv4ToOctets"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_ipv6_address_ipv6_to_segments(
  self_ : Ipv6Address,
) -> NetAddressIpv6ToSegmentsOut = "ipv6ToSegments"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_ipv6_address_ipv6_to_octets(self_ : Ipv6Address) -> @ffi.Js = "ipv6ToOctets"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_mac_address_mac_address_to_octets(
  self_ : MacAddress,
) -> NetAddressMacAddressToOctetsOut = "macAddressToOctets"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_mac_address_format_mac_address(self_ : MacAddress) -> String = "formatMacAddress"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_mac_broadcast(self_ : @ffi.Js) -> Bool = "isMacBroadcast"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_mac_multicast(self_ : @ffi.Js) -> Bool = "isMacMulticast"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_mac_unicast(self_ : @ffi.Js) -> Bool = "isMacUnicast"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_mac_locally_administered(self_ : @ffi.Js) -> Bool = "isMacLocallyAdministered"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_mac_universally_administered(
  self_ : @ffi.Js,
) -> Bool = "isMacUniversallyAdministered"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_ip_address_match_(
  self_ : IpAddress,
  options : NetAddressOptionsHandle,
) -> NetAddressMatchOut = "match"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_ip_address_format_ip(self_ : IpAddress) -> String = "formatIp"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_unspecified(self_ : @ffi.Js) -> Bool = "isUnspecified"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_loopback(self_ : @ffi.Js) -> Bool = "isLoopback"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_multicast(self_ : @ffi.Js) -> Bool = "isMulticast"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_broadcast(self_ : @ffi.Js) -> Bool = "isBroadcast"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_unicast(self_ : @ffi.Js) -> Bool = "isUnicast"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_link_local(self_ : @ffi.Js) -> Bool = "isLinkLocal"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_private(self_ : @ffi.Js) -> Bool = "isPrivate"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_unique_local(self_ : @ffi.Js) -> Bool = "isUniqueLocal"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_ipv6_address_is_ipv4_mapped(self_ : Ipv6Address) -> Bool = "isIpv4Mapped"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_ipv4_address_to_ipv4_mapped(
  self_ : Ipv4Address,
) -> Ipv6Address = "toIpv4Mapped"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_ipv6_address_from_ipv4_mapped(
  self_ : Ipv6Address,
) -> @ffi.Js = "fromIpv4Mapped"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_ip_address_to_canonical(self_ : IpAddress) -> IpAddress = "toCanonical"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_v4(
  address : Ipv4Address,
  port : Int32,
) -> @ffi.Js = "inetAddressV4"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_v6(
  address : Ipv6Address,
  port : Int32,
  options : @ffi.Js,
) -> @ffi.Js = "inetAddressV6"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address(
  address : IpAddress,
  port : Int32,
) -> @ffi.Js = "inetAddress"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_unsafe(
  address : IpAddress,
  port : Int32,
) -> InetAddress = "inetAddressUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_from_ip_string(
  address : String,
  port : Int32,
) -> @ffi.Js = "inetAddressFromIpString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_from_ip_string_unsafe(
  address : String,
  port : Int32,
) -> InetAddress = "inetAddressFromIpStringUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_from_native_unsafe(
  host : String,
  port : Int32,
  scope_ids : @ffi.Js,
) -> InetAddress = "inetAddressFromNativeUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_from_host_string(
  host : String,
  port : Int32,
  scope_ids : @ffi.Js,
) -> @ffi.Js = "inetAddressFromHostString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_scope_id_from_interface(
  addresses : @ffi.Js,
) -> @ffi.Js = "scopeIdFromInterface"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_scope_ids_from_interfaces(
  interfaces : @ffi.Js,
) -> NetMap = "scopeIdsFromInterfaces"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_from_string(input : String) -> @ffi.Js = "inetAddressFromString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_from_string_unsafe(
  input : String,
) -> InetAddress = "inetAddressFromStringUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_from_input(input : String) -> @ffi.Js = "inetAddressFromInput"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_from_input_unsafe(
  input : String,
) -> InetAddress = "inetAddressFromInputUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_inet_address_format_host(self_ : InetAddress) -> String = "formatHost"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_inet_address_format_native_host(
  self_ : InetAddress,
  scope_ids : ReadonlyMap,
  platform : @ffi.Js,
) -> String = "formatNativeHost"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_format_multicast_interface(
  network_interface : NetAddressNetworkInterface,
  scope_ids : ReadonlyMap,
  platform : @ffi.Js,
) -> String = "formatMulticastInterface"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_inet_address_format_inet(self_ : InetAddress) -> String = "formatInet"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_ip_address_format_url_host(self_ : IpAddress) -> String = "formatUrlHost"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_to_url(
  self_ : NetAddressSelf,
  scheme : @ffi.Js,
) -> @ffi.Js = "toUrl"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_format_url(
  self_ : NetAddressSelf,
  scheme : @ffi.Js,
) -> @ffi.Js = "formatUrl"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_format_url_unsafe(
  self_ : NetAddressSelf,
  scheme : @ffi.Js,
) -> String = "formatUrlUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_format_url_host_string(host : String) -> String = "formatUrlHostString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_unix_path_address(path : String) -> UnixPathAddress = "unixPathAddress"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_unix_path_address_format_unix_path(
  self_ : UnixPathAddress,
) -> String = "formatUnixPath"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_socket_address_from_input(input : String) -> @ffi.Js = "socketAddressFromInput"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_socket_address_from_input_unsafe(
  input : String,
) -> SocketAddress = "socketAddressFromInputUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_socket_address_format_socket_address(
  self_ : SocketAddress,
) -> String = "formatSocketAddress"

///|
extern "js" fn ffi_get_host_port_tag(self_ : HostPort) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_host_port_host(self_ : HostPort) -> Host =
  #| (self_) => self_.host

///|
extern "js" fn ffi_get_host_port_port(self_ : HostPort) -> @ffi.Js =
  #| (self_) => self_.port

///|
extern "js" fn ffi_get_ip_interface_tag(self_ : IpInterface) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_ip_interface_address(self_ : IpInterface) -> IpAddress =
  #| (self_) => self_.address

///|
extern "js" fn ffi_get_ip_interface_prefix_length(
  self_ : IpInterface,
) -> @ffi.Js =
  #| (self_) => self_.prefixLength

///|
extern "js" fn ffi_get_ip_network_tag(self_ : IpNetwork) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_ip_network_address(self_ : IpNetwork) -> Family =
  #| (self_) => self_.address

///|
extern "js" fn ffi_get_ip_network_prefix_length(self_ : IpNetwork) -> @ffi.Js =
  #| (self_) => self_.prefixLength

///|
extern "js" fn ffi_get_ipv4_address_tag(self_ : Ipv4Address) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_ipv6_address_tag(self_ : Ipv6Address) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_mac_address_tag(self_ : MacAddress) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_unix_path_address_tag(self_ : UnixPathAddress) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_unix_path_address_path(
  self_ : UnixPathAddress,
) -> String =
  #| (self_) => self_.path

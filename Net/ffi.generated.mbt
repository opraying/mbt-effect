// Generated FFI declarations by scripts/gen-effect.mjs for Net. Do not edit.

///|
extern "js" fn ffi_svc_address_resolver_resolve(
  self_ : @ffi.Js,
  target : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, target, options) => self_.resolve(target, options)

///|
#module("effect/net/AddressResolver")
extern "js" fn ffi_address_resolver_make(
  dns : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/net/AddressResolver")
extern "js" fn ffi_address_resolver_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_is_record_type(u : @ffi.Js) -> @ffi.Js = "isRecordType"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_is_dns_record(u : @ffi.Js) -> @ffi.Js = "isDnsRecord"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_make_record(
  type_ : @ffi.Js,
  fields : @ffi.Js,
) -> @ffi.Js = "makeRecord"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_make_record_unsafe(
  type_ : @ffi.Js,
  fields : @ffi.Js,
) -> @ffi.Js = "makeRecordUnsafe"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_format_record(self_ : @ffi.Js) -> @ffi.Js = "formatRecord"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_reverse_name(address : @ffi.Js) -> @ffi.Js = "reverseName"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_name_server_from_string(input : @ffi.Js) -> @ffi.Js = "nameServerFromString"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_name_server_from_input(input : @ffi.Js) -> @ffi.Js = "nameServerFromInput"

///|
extern "js" fn ffi_svc_dns_lookup(
  self_ : @ffi.Js,
  host : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, host, options) => self_.lookup(host, options)

///|
extern "js" fn ffi_svc_dns_resolve(
  self_ : @ffi.Js,
  name : @ffi.Js,
  type_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name, arg_type) => self_.resolve(name, arg_type)

///|
extern "js" fn ffi_svc_dns_reverse(
  self_ : @ffi.Js,
  address : @ffi.Js,
) -> @ffi.Js =
  #| (self_, address) => self_.reverse(address)

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_make(impl_ : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_make_static(zone : @ffi.Js) -> @ffi.Js = "makeStatic"

///|
#module("effect/net/Dns")
extern "js" fn ffi_dns_layer_static(zone : @ffi.Js) -> @ffi.Js = "layerStatic"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_is_domain_name(u : @ffi.Js) -> @ffi.Js = "isDomainName"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_is_host(u : @ffi.Js) -> @ffi.Js = "isHost"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_is_host_port(u : @ffi.Js) -> @ffi.Js = "isHostPort"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_domain_name_from_string(input : @ffi.Js) -> @ffi.Js = "domainNameFromString"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_domain_name_from_string_unsafe(
  input : @ffi.Js,
) -> @ffi.Js = "domainNameFromStringUnsafe"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_domain_name_from_input(input : @ffi.Js) -> @ffi.Js = "domainNameFromInput"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_domain_name_from_input_unsafe(
  input : @ffi.Js,
) -> @ffi.Js = "domainNameFromInputUnsafe"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_from_string(input : @ffi.Js) -> @ffi.Js = "hostFromString"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_from_string_unsafe(input : @ffi.Js) -> @ffi.Js = "hostFromStringUnsafe"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_from_input(input : @ffi.Js) -> @ffi.Js = "hostFromInput"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_from_input_unsafe(input : @ffi.Js) -> @ffi.Js = "hostFromInputUnsafe"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_format_host(self_ : @ffi.Js) -> @ffi.Js = "formatHost"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_is_fully_qualified(self_ : @ffi.Js) -> @ffi.Js = "isFullyQualified"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_to_fully_qualified(self_ : @ffi.Js) -> @ffi.Js = "toFullyQualified"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_to_relative(self_ : @ffi.Js) -> @ffi.Js = "toRelative"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_port(host : @ffi.Js, port : @ffi.Js) -> @ffi.Js = "hostPort"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_port_unsafe(host : @ffi.Js, port : @ffi.Js) -> @ffi.Js = "hostPortUnsafe"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_port_from_string(input : @ffi.Js) -> @ffi.Js = "hostPortFromString"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_port_from_string_unsafe(input : @ffi.Js) -> @ffi.Js = "hostPortFromStringUnsafe"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_port_from_input(input : @ffi.Js) -> @ffi.Js = "hostPortFromInput"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_port_from_input_unsafe(input : @ffi.Js) -> @ffi.Js = "hostPortFromInputUnsafe"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_format_host_port(self_ : @ffi.Js) -> @ffi.Js = "formatHostPort"

///|
#module("effect/net/Host")
extern "js" fn ffi_host_parse_hosts_file(text : @ffi.Js) -> @ffi.Js = "parseHostsFile"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_is_ipv4_interface(u : @ffi.Js) -> @ffi.Js = "isIpv4Interface"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_is_ipv6_interface(u : @ffi.Js) -> @ffi.Js = "isIpv6Interface"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_is_ip_interface(u : @ffi.Js) -> @ffi.Js = "isIpInterface"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_make(
  address : @ffi.Js,
  prefix_length : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_ipv4_from_string(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "ipv4FromString"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_ipv6_from_string(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "ipv6FromString"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_from_string(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromString"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_ipv4_from_input(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "ipv4FromInput"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_ipv6_from_input(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "ipv6FromInput"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_from_input(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromInput"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_from_input_unsafe(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromInputUnsafe"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_make_unsafe(
  address : @ffi.Js,
  prefix_length : @ffi.Js,
) -> @ffi.Js = "makeUnsafe"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_from_string_unsafe(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromStringUnsafe"

///|
#module("effect/net/IpInterface")
extern "js" fn ffi_ip_interface_format(self_ : @ffi.Js) -> @ffi.Js = "format"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_is_ipv4_network(u : @ffi.Js) -> @ffi.Js = "isIpv4Network"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_is_ipv6_network(u : @ffi.Js) -> @ffi.Js = "isIpv6Network"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_is_ip_network(u : @ffi.Js) -> @ffi.Js = "isIpNetwork"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_make(
  address : @ffi.Js,
  prefix_length : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_from_address(
  address : @ffi.Js,
  prefix_length : @ffi.Js,
) -> @ffi.Js = "fromAddress"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_from_interface(self_ : @ffi.Js) -> @ffi.Js = "fromInterface"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_ipv4_from_string(input : @ffi.Js) -> @ffi.Js = "ipv4FromString"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_ipv6_from_string(input : @ffi.Js) -> @ffi.Js = "ipv6FromString"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_from_string(input : @ffi.Js) -> @ffi.Js = "fromString"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_ipv4_from_input(input : @ffi.Js) -> @ffi.Js = "ipv4FromInput"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_ipv6_from_input(input : @ffi.Js) -> @ffi.Js = "ipv6FromInput"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_from_input(input : @ffi.Js) -> @ffi.Js = "fromInput"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_from_input_unsafe(input : @ffi.Js) -> @ffi.Js = "fromInputUnsafe"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_make_unsafe(
  address : @ffi.Js,
  prefix_length : @ffi.Js,
) -> @ffi.Js = "makeUnsafe"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_from_address_unsafe(
  address : @ffi.Js,
  prefix_length : @ffi.Js,
) -> @ffi.Js = "fromAddressUnsafe"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_from_string_unsafe(input : @ffi.Js) -> @ffi.Js = "fromStringUnsafe"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_format(self_ : @ffi.Js) -> @ffi.Js = "format"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_first_address(self_ : @ffi.Js) -> @ffi.Js = "firstAddress"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_last_address(self_ : @ffi.Js) -> @ffi.Js = "lastAddress"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_address_count(self_ : @ffi.Js) -> @ffi.Js = "addressCount"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_contains(
  self_ : @ffi.Js,
  address : @ffi.Js,
) -> @ffi.Js = "contains"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_contains_network(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js = "containsNetwork"

///|
#module("effect/net/IpNetwork")
extern "js" fn ffi_ip_network_overlaps(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js = "overlaps"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_ipv4_address(u : @ffi.Js) -> @ffi.Js = "isIpv4Address"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_ipv6_address(u : @ffi.Js) -> @ffi.Js = "isIpv6Address"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_ip_address(u : @ffi.Js) -> @ffi.Js = "isIpAddress"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_width(address : @ffi.Js) -> @ffi.Js = "width"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_family_of(self_ : @ffi.Js) -> @ffi.Js = "familyOf"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_family(
  self_ : @ffi.Js,
  family : @ffi.Js,
) -> @ffi.Js = "isFamily"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_mac_address(u : @ffi.Js) -> @ffi.Js = "isMacAddress"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_inet_address_v4(u : @ffi.Js) -> @ffi.Js = "isInetAddressV4"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_inet_address_v6(u : @ffi.Js) -> @ffi.Js = "isInetAddressV6"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_inet_address(u : @ffi.Js) -> @ffi.Js = "isInetAddress"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_unix_path_address(u : @ffi.Js) -> @ffi.Js = "isUnixPathAddress"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_socket_address(u : @ffi.Js) -> @ffi.Js = "isSocketAddress"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv4_from_bytes_unsafe(bytes : @ffi.Js) -> @ffi.Js = "ipv4FromBytesUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv6_from_bytes_unsafe(bytes : @ffi.Js) -> @ffi.Js = "ipv6FromBytesUnsafe"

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
extern "js" fn ffi_address_mac_address_from_string(input : @ffi.Js) -> @ffi.Js = "macAddressFromString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_mac_address_from_string_unsafe(
  input : @ffi.Js,
) -> @ffi.Js = "macAddressFromStringUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_mac_address_from_input(input : @ffi.Js) -> @ffi.Js = "macAddressFromInput"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_mac_address_from_input_unsafe(
  input : @ffi.Js,
) -> @ffi.Js = "macAddressFromInputUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv4_from_string(input : @ffi.Js) -> @ffi.Js = "ipv4FromString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv6_from_string(input : @ffi.Js) -> @ffi.Js = "ipv6FromString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ip_from_string(input : @ffi.Js) -> @ffi.Js = "ipFromString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ip_from_string_unsafe(input : @ffi.Js) -> @ffi.Js = "ipFromStringUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ip_from_input(input : @ffi.Js) -> @ffi.Js = "ipFromInput"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ip_from_input_unsafe(input : @ffi.Js) -> @ffi.Js = "ipFromInputUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv4_from_input(input : @ffi.Js) -> @ffi.Js = "ipv4FromInput"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv6_from_input(input : @ffi.Js) -> @ffi.Js = "ipv6FromInput"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_scoped_ipv6_literal(u : @ffi.Js) -> @ffi.Js = "isScopedIpv6Literal"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_scoped_ipv6_literal_from_string(
  input : @ffi.Js,
) -> @ffi.Js = "scopedIpv6LiteralFromString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_scoped_ipv6_literal_from_input(
  input : @ffi.Js,
) -> @ffi.Js = "scopedIpv6LiteralFromInput"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv4_to_octets(self_ : @ffi.Js) -> @ffi.Js = "ipv4ToOctets"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv6_to_segments(self_ : @ffi.Js) -> @ffi.Js = "ipv6ToSegments"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_ipv6_to_octets(self_ : @ffi.Js) -> @ffi.Js = "ipv6ToOctets"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_mac_address_to_octets(self_ : @ffi.Js) -> @ffi.Js = "macAddressToOctets"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_format_mac_address(self_ : @ffi.Js) -> @ffi.Js = "formatMacAddress"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_mac_broadcast(self_ : @ffi.Js) -> @ffi.Js = "isMacBroadcast"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_mac_multicast(self_ : @ffi.Js) -> @ffi.Js = "isMacMulticast"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_mac_unicast(self_ : @ffi.Js) -> @ffi.Js = "isMacUnicast"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_mac_locally_administered(
  self_ : @ffi.Js,
) -> @ffi.Js = "isMacLocallyAdministered"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_mac_universally_administered(
  self_ : @ffi.Js,
) -> @ffi.Js = "isMacUniversallyAdministered"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_match_(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "match"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_format_ip(self_ : @ffi.Js) -> @ffi.Js = "formatIp"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_unspecified(self_ : @ffi.Js) -> @ffi.Js = "isUnspecified"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_loopback(self_ : @ffi.Js) -> @ffi.Js = "isLoopback"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_multicast(self_ : @ffi.Js) -> @ffi.Js = "isMulticast"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_broadcast(self_ : @ffi.Js) -> @ffi.Js = "isBroadcast"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_unicast(self_ : @ffi.Js) -> @ffi.Js = "isUnicast"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_link_local(self_ : @ffi.Js) -> @ffi.Js = "isLinkLocal"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_private(self_ : @ffi.Js) -> @ffi.Js = "isPrivate"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_unique_local(self_ : @ffi.Js) -> @ffi.Js = "isUniqueLocal"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_is_ipv4_mapped(self_ : @ffi.Js) -> @ffi.Js = "isIpv4Mapped"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_to_ipv4_mapped(self_ : @ffi.Js) -> @ffi.Js = "toIpv4Mapped"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_from_ipv4_mapped(self_ : @ffi.Js) -> @ffi.Js = "fromIpv4Mapped"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_to_canonical(self_ : @ffi.Js) -> @ffi.Js = "toCanonical"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_v4(
  address : @ffi.Js,
  port : @ffi.Js,
) -> @ffi.Js = "inetAddressV4"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_v6(
  address : @ffi.Js,
  port : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "inetAddressV6"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address(
  address : @ffi.Js,
  port : @ffi.Js,
) -> @ffi.Js = "inetAddress"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_unsafe(
  address : @ffi.Js,
  port : @ffi.Js,
) -> @ffi.Js = "inetAddressUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_from_ip_string(
  address : @ffi.Js,
  port : @ffi.Js,
) -> @ffi.Js = "inetAddressFromIpString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_from_ip_string_unsafe(
  address : @ffi.Js,
  port : @ffi.Js,
) -> @ffi.Js = "inetAddressFromIpStringUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_from_native_unsafe(
  host : @ffi.Js,
  port : @ffi.Js,
  scope_ids : @ffi.Js,
) -> @ffi.Js = "inetAddressFromNativeUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_from_host_string(
  host : @ffi.Js,
  port : @ffi.Js,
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
) -> @ffi.Js = "scopeIdsFromInterfaces"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_from_string(input : @ffi.Js) -> @ffi.Js = "inetAddressFromString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_from_string_unsafe(
  input : @ffi.Js,
) -> @ffi.Js = "inetAddressFromStringUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_from_input(input : @ffi.Js) -> @ffi.Js = "inetAddressFromInput"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_inet_address_from_input_unsafe(
  input : @ffi.Js,
) -> @ffi.Js = "inetAddressFromInputUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_format_host(self_ : @ffi.Js) -> @ffi.Js = "formatHost"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_format_native_host(
  self_ : @ffi.Js,
  scope_ids : @ffi.Js,
  platform : @ffi.Js,
) -> @ffi.Js = "formatNativeHost"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_format_multicast_interface(
  network_interface : @ffi.Js,
  scope_ids : @ffi.Js,
  platform : @ffi.Js,
) -> @ffi.Js = "formatMulticastInterface"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_format_inet(self_ : @ffi.Js) -> @ffi.Js = "formatInet"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_format_url_host(self_ : @ffi.Js) -> @ffi.Js = "formatUrlHost"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_to_url(self_ : @ffi.Js, scheme : @ffi.Js) -> @ffi.Js = "toUrl"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_format_url(
  self_ : @ffi.Js,
  scheme : @ffi.Js,
) -> @ffi.Js = "formatUrl"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_format_url_unsafe(
  self_ : @ffi.Js,
  scheme : @ffi.Js,
) -> @ffi.Js = "formatUrlUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_format_url_host_string(host : @ffi.Js) -> @ffi.Js = "formatUrlHostString"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_unix_path_address(path : @ffi.Js) -> @ffi.Js = "unixPathAddress"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_format_unix_path(self_ : @ffi.Js) -> @ffi.Js = "formatUnixPath"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_socket_address_from_input(
  input : @ffi.Js,
) -> @ffi.Js = "socketAddressFromInput"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_socket_address_from_input_unsafe(
  input : @ffi.Js,
) -> @ffi.Js = "socketAddressFromInputUnsafe"

///|
#module("effect/net/NetAddress")
extern "js" fn ffi_address_format_socket_address(self_ : @ffi.Js) -> @ffi.Js = "formatSocketAddress"

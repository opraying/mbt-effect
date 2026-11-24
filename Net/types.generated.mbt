// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Net. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type AddressResolverDns

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type AddressResolverMakeOut

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type AddressResolverOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type AddressResolverTarget

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type DnsImpl

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type DnsMakeOut

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type DnsMakeStaticOutOk

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type DnsRecord

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type DomainName

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Family

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type FamilyAddress

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Host

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type HostPort

///|
/// Read the `_tag` field of `HostPort`.
///
/// - **Upstream**: `effect/net/Host.HostPort._tag`
/// - **TS Signature**: `_tag: "HostPort"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/net/Host#HostPort
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/net/Host.ts#L83
pub fn HostPort::tag(self : HostPort) -> String {
  ffi_get_host_port_tag(self)
}

///|
/// Read the `host` field of `HostPort`.
///
/// - **Upstream**: `effect/net/Host.HostPort.host`
/// - **TS Signature**: `host: Host`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/net/Host#HostPort
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/net/Host.ts#L84
pub fn HostPort::host(self : HostPort) -> Host {
  ffi_get_host_port_host(self)
}

///|
/// Read the `port` field of `HostPort`.
///
/// - **Upstream**: `effect/net/Host.HostPort.port`
/// - **TS Signature**: `port: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/net/Host#HostPort
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/net/Host.ts#L85
pub fn HostPort::port(self : HostPort) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_host_port_port(self))
}

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type HostsTable

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Inet

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type InetAddress

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type InetAddressV4

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type InetAddressV6

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type IpAddress

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type IpInterface

///|
/// Read the `_tag` field of `IpInterface`.
///
/// - **Upstream**: `effect/net/IpInterface.IpInterface._tag`
/// - **TS Signature**: `_tag: "IpInterface"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/net/IpInterface#IpInterface
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/net/IpInterface.ts
pub fn IpInterface::tag(self : IpInterface) -> String {
  ffi_get_ip_interface_tag(self)
}

///|
/// Read the `address` field of `IpInterface`.
///
/// - **Upstream**: `effect/net/IpInterface.IpInterface.address`
/// - **TS Signature**: `address: IpAddress`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/net/IpInterface#IpInterface
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/net/IpInterface.ts#L62
pub fn IpInterface::address(self : IpInterface) -> IpAddress {
  ffi_get_ip_interface_address(self)
}

///|
/// Read the `prefixLength` field of `IpInterface`.
///
/// - **Upstream**: `effect/net/IpInterface.IpInterface.prefixLength`
/// - **TS Signature**: `prefixLength: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/net/IpInterface#IpInterface
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/net/IpInterface.ts#L63
pub fn IpInterface::prefix_length(self : IpInterface) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_ip_interface_prefix_length(self))
}

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type IpNetwork

///|
/// Read the `_tag` field of `IpNetwork`.
///
/// - **Upstream**: `effect/net/IpNetwork.IpNetwork._tag`
/// - **TS Signature**: `_tag: "IpNetwork"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/net/IpNetwork#IpNetwork
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/net/IpNetwork.ts
pub fn IpNetwork::tag(self : IpNetwork) -> String {
  ffi_get_ip_network_tag(self)
}

///|
/// Read the `address` field of `IpNetwork`.
///
/// - **Upstream**: `effect/net/IpNetwork.IpNetwork.address`
/// - **TS Signature**: `address: Family<A>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/net/IpNetwork#IpNetwork
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/net/IpNetwork.ts
pub fn IpNetwork::address(self : IpNetwork) -> Family {
  ffi_get_ip_network_address(self)
}

///|
/// Read the `prefixLength` field of `IpNetwork`.
///
/// - **Upstream**: `effect/net/IpNetwork.IpNetwork.prefixLength`
/// - **TS Signature**: `prefixLength: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/net/IpNetwork#IpNetwork
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/net/IpNetwork.ts
pub fn IpNetwork::prefix_length(self : IpNetwork) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_ip_network_prefix_length(self))
}

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv4Address

///|
/// Read the `_tag` field of `Ipv4Address`.
///
/// - **Upstream**: `effect/net/NetAddress.Ipv4Address._tag`
/// - **TS Signature**: `_tag: "Ipv4Address"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/net/NetAddress#Ipv4Address
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/net/NetAddress.ts#L29
pub fn Ipv4Address::tag(self : Ipv4Address) -> String {
  ffi_get_ipv4_address_tag(self)
}

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv4Interface

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv4Network

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv6Address

///|
/// Read the `_tag` field of `Ipv6Address`.
///
/// - **Upstream**: `effect/net/NetAddress.Ipv6Address._tag`
/// - **TS Signature**: `_tag: "Ipv6Address"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/net/NetAddress#Ipv6Address
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/net/NetAddress.ts#L29
pub fn Ipv6Address::tag(self : Ipv6Address) -> String {
  ffi_get_ipv6_address_tag(self)
}

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv6Interface

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv6Network

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type MacAddress

///|
/// Read the `_tag` field of `MacAddress`.
///
/// - **Upstream**: `effect/net/NetAddress.MacAddress._tag`
/// - **TS Signature**: `_tag: "MacAddress"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/net/NetAddress#MacAddress
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/net/NetAddress.ts#L29
pub fn MacAddress::tag(self : MacAddress) -> String {
  ffi_get_mac_address_tag(self)
}

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type NetAddressInterfacesItem

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type NetAddressIpv4ToOctetsOut

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type NetAddressIpv6ToSegmentsOut

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type NetAddressMacAddressToOctetsOut

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type NetAddressMatchOut

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type NetAddressNetworkInterface

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type NetAddressOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type NetAddressSelf

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type NetMap

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type NetworkInterfaceAddress

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type ReadonlyMap

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type RecordFields

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type RecordFor

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type ScopedIpv6Literal

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type SocketAddress

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type StaticZone

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type UnixPathAddress

///|
/// Read the `_tag` field of `UnixPathAddress`.
///
/// - **Upstream**: `effect/net/NetAddress.UnixPathAddress._tag`
/// - **TS Signature**: `_tag: "UnixPathAddress"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/net/NetAddress#UnixPathAddress
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/net/NetAddress.ts#L29
pub fn UnixPathAddress::tag(self : UnixPathAddress) -> String {
  ffi_get_unix_path_address_tag(self)
}

///|
/// Read the `path` field of `UnixPathAddress`.
///
/// - **Upstream**: `effect/net/NetAddress.UnixPathAddress.path`
/// - **TS Signature**: `path: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/net/NetAddress#UnixPathAddress
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/net/NetAddress.ts#L385
pub fn UnixPathAddress::path(self : UnixPathAddress) -> String {
  ffi_get_unix_path_address_path(self)
}

///|
/// String-literal union `IpFamily` from `effect/net/NetAddress`.
///
/// - **Extension**: Generated named string-union enum for `Net`.
#derive(Eq)
pub(all) enum IpFamily {
  IPv4
  IPv6
}

///|
pub extend IpFamily with Eq::{equal, not_equal}

///|
pub impl Show for IpFamily with fn output(self, logger) {
  let s = match self {
    IPv4 => "IPv4"
    IPv6 => "IPv6"
  }
  logger.write_string(s)
}

///|
pub extend IpFamily with Show::{to_string, output}

///|
/// Parse an upstream string literal into `IpFamily`.
///
/// - **Extension**: Generated enum string parser.
pub fn IpFamily::from_string(s : String) -> IpFamily? {
  match s {
    "IPv4" => Some(IPv4)
    "IPv6" => Some(IPv6)
    _ => None
  }
}

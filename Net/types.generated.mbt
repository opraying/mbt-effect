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
pub type AddressResolverOptions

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
pub type DnsOptions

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
pub type DomainNameInput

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
pub type HostInput

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type HostPort

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type HostPortInput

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
pub type InetAddressInput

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
pub type Input

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type IpAddress

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type IpAddressInput

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type IpInterface

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type IpInterfaceInput

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type IpNetwork

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type IpNetworkInput

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv4Address

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv4AddressInput

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv4Interface

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv4InterfaceInput

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv4Network

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv4NetworkInput

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv6Address

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv6AddressInput

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv6Interface

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv6InterfaceInput

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv6Network

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type Ipv6NetworkInput

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type MacAddress

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type MacAddressInput

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type MakeOptions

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
pub type NetAddressOctets

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type NetAddressOptions

///|
/// - **Extension**: Generated opaque handle for `Net`.
#external
pub type NetAddressSegments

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
pub type ScopedIpv6LiteralInput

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

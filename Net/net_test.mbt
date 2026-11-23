///|
test "Net: IpAddress, Ipv4Address, Ipv6Address predicates and formatters" {
  let ip_priv = @Net.address_ip_from_string_unsafe("192.168.1.10")
  let ip_loop = @Net.address_ip_from_string_unsafe("127.0.0.1")
  let ip_unspec = @Net.address_ip_from_string_unsafe("0.0.0.0")
  let ip_bcast = @Net.address_ip_from_string_unsafe("255.255.255.255")
  let ip_ll = @Net.address_ip_from_string_unsafe("169.254.1.1")
  let ip_mc = @Net.address_ip_from_string_unsafe("224.0.0.1")
  let ip_v6 = @Net.address_ip_from_string_unsafe("::1")

  assert_eq(ip_priv.format_ip(), "192.168.1.10")
  assert_eq(@Net.address_is_ipv4_address(@Schema.Unknown::from(ip_priv)), true)
  assert_eq(@Net.address_is_ipv6_address(@Schema.Unknown::from(ip_priv)), false)
  assert_eq(@Net.address_is_ip_address(@Schema.Unknown::from(ip_priv)), true)
  assert_eq(@Net.address_is_private(@Schema.Unknown::from(ip_priv)), true)
  assert_eq(@Net.address_is_loopback(@Schema.Unknown::from(ip_loop)), true)
  assert_eq(@Net.address_is_unspecified(@Schema.Unknown::from(ip_unspec)), true)
  assert_eq(@Net.address_is_broadcast(@Schema.Unknown::from(ip_bcast)), true)
  assert_eq(@Net.address_is_link_local(@Schema.Unknown::from(ip_ll)), true)
  assert_eq(@Net.address_is_multicast(@Schema.Unknown::from(ip_mc)), true)

  assert_eq(@Net.address_is_ipv6_address(@Schema.Unknown::from(ip_v6)), true)
  assert_eq(@Net.address_is_loopback(@Schema.Unknown::from(ip_v6)), true)
  assert_eq(ip_v6.format_url_host(), "[::1]")

  let inet = @Net.address_inet_address_from_ip_string_unsafe("127.0.0.1", 8080)
  assert_eq(inet.format_host(), "127.0.0.1")
  assert_eq(inet.format_inet(), "127.0.0.1:8080")

  let unix = @Net.address_unix_path_address("/tmp/app.sock")
  assert_eq(unix.format_unix_path(), "unix:///tmp/app.sock")
}

///|
test "Net: IpNetwork CIDR, Dns helpers, and Effect.run_sync" {
  assert_eq(@Net.Dns::service_id(), "effect/net/Dns")
  assert_eq(
    @Net.host_is_domain_name(@Schema.Unknown::from("example.com")),
    true,
  )
  assert_eq(@Net.host_is_domain_name(@Schema.Unknown::from("")), false)

  let ip_priv = @Net.address_ip_from_string_unsafe("192.168.1.10")
  let ip_loop = @Net.address_ip_from_string_unsafe("127.0.0.1")
  let net = @Net.ip_network_from_string_unsafe("192.168.1.0/24")
  let sub = @Net.ip_network_from_string_unsafe("192.168.1.128/25")

  assert_eq(net.format(), "192.168.1.0/24")
  assert_eq(net.address_count(), 256L)
  assert_eq(net.contains(ip_priv), true)
  assert_eq(net.contains(ip_loop), false)
  assert_eq(net.contains_network(sub), true)
  assert_eq(net.overlaps(sub), true)

  let rev = @Net.dns_reverse_name(ip_priv)
  assert_eq(rev.is_fully_qualified(), false)

  let eff : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
      let addr = @Effect.sync(fn() {
        @Net.address_ip_from_string_unsafe("10.0.0.1")
      }).bind(g)
      addr.format_ip()
    },
  )
  assert_eq(eff.run_sync(), "10.0.0.1")
}

///|
test "Net: dns_name_server_from_string returns native Result[InetAddress, NetAddressError]" {
  let ok_res = @Net.dns_name_server_from_string("8.8.8.8")
  let formatted = match ok_res {
    Ok(inet) => inet.format_inet()
    Err(_) => "err"
  }
  assert_eq(formatted, "8.8.8.8:53")

  let bad_res = @Net.dns_name_server_from_string("not-a-valid-ip")
  match bad_res {
    Ok(_) => abort("expected invalid IP error")
    Err(e) => assert_true(@Effect.tag_of(e) is Some(_))
  }
}

///|
test "Net: Phase 8 generated Int32 width and IpAddress method syntax" {
  let ip4 = @Net.address_ip_from_string_unsafe("10.1.2.3")
  let ip6 = @Net.address_ip_from_string_unsafe("::1")
  assert_eq(@Net.address_width(ip4), 32)
  assert_eq(@Net.address_width(ip6), 128)
  assert_eq(ip4.format_ip(), "10.1.2.3")
  assert_eq(ip6.format_url_host(), "[::1]")
}

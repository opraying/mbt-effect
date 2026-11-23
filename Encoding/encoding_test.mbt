///|
#derive(Eq, Debug)
struct AppCfg {
  name : String
  port : Int32
}

///|
fn app_cfg_schema() -> @Schema.Schema[AppCfg, @Schema.Wire] {
  @Schema.struct2(
    fn(name, port) { AppCfg::{ name, port } },
    @Schema.field("name", @Schema.string(), fn(c) { c.name }),
    @Schema.field("port", @Schema.int(), fn(c) { c.port }),
  )
}

///|
test "base64, base64url, hex, toml, yaml, ndjson, and sse codecs" {
  let b64 = @Encoding.base64_encode_string("holt+effect")
  assert_eq(@Encoding.base64_decode_string(b64), "holt+effect")
  let b64u = @Encoding.base64url_encode_string("a/b+c?")
  assert_eq(@Encoding.base64url_decode_string(b64u), "a/b+c?")
  let hex = @Encoding.hex_encode(b"\xde\xad\xbe\xef")
  assert_eq(hex, "deadbeef")
  assert_eq(@Encoding.hex_decode(hex), b"\xde\xad\xbe\xef")

  let toml_cfg = @Encoding.decode_toml(
    "name = \"holt\"\nport = 8080\n",
    app_cfg_schema(),
  ).run_sync()
  assert_eq(toml_cfg, AppCfg::{ name: "holt", port: 8080 })

  let yaml_cfg = @Encoding.decode_yaml(
    "name: holt-yaml\nport: 9090\n",
    app_cfg_schema(),
  ).run_sync()
  assert_eq(yaml_cfg, AppCfg::{ name: "holt-yaml", port: 9090 })

  let src : @Stream.Stream[AppCfg, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      AppCfg::{ name: "a", port: 1 },
      AppCfg::{ name: "b", port: 2 },
    ],
  )
  let lines = @Encoding.ndjson_encode(src, app_cfg_schema())
  let roundtrip = @Encoding.ndjson_decode(lines, app_cfg_schema())
    .run_collect()
    .run_sync()
  assert_eq(
    roundtrip,
    [AppCfg::{ name: "a", port: 1 }, AppCfg::{ name: "b", port: 2 }],
  )

  let sse = @Encoding.parse_sse([
    "id: 1\nevent: delta\n",
    "data: {\"ok\":true}\n\nevent: done\ndata: bye\n\n",
  ])
  assert_eq(sse, [
    @Encoding.SseEvent::{ event: "delta", data: "{\"ok\":true}", id: Some("1") },
    @Encoding.SseEvent::{ event: "done", data: "bye", id: Some("1") },
  ])
}

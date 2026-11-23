///|
#derive(Eq, Debug)
struct AppCfg {
  name : String
  port : Int32
}

///|
fn app_cfg_schema() -> @Schema.Schema[AppCfg, @Schema.Wire] {
  @Schema.struct2(
    fn(name, port) { AppCfg::{ name, port, } },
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
  assert_eq(toml_cfg, AppCfg::{ name: "holt", port: 8080, })

  let yaml_cfg = @Encoding.decode_yaml(
    "name: holt-yaml\nport: 9090\n",
    app_cfg_schema(),
  ).run_sync()
  assert_eq(yaml_cfg, AppCfg::{ name: "holt-yaml", port: 9090, })

  let src : @Stream.Stream[AppCfg, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      AppCfg::{ name: "a", port: 1, },
      AppCfg::{ name: "b", port: 2, },
    ],
  )
  let lines = @Encoding.ndjson_encode(src, app_cfg_schema())
  let roundtrip = @Encoding.ndjson_decode(lines, app_cfg_schema())
    .run_collect()
    .run_sync()
  assert_eq(roundtrip, [
    AppCfg::{ name: "a", port: 1, },
    AppCfg::{ name: "b", port: 2, },
  ])

  let sse = @Encoding.parse_sse([
    "id: 1\nevent: delta\n", "data: {\"ok\":true}\n\nevent: done\ndata: bye\n\n",
  ])
  assert_eq(sse, [
    @Encoding.SseEvent::{
      event: "delta",
      data: "{\"ok\":true}",
      id: Some("1"),
    },
    @Encoding.SseEvent::{ event: "done", data: "bye", id: Some("1"), },
  ])
}

///|
#derive(Eq, Debug)
struct IniCfg {
  host : String
  tls : Bool
}

///|
fn ini_cfg_schema() -> @Schema.Schema[IniCfg, @Schema.Wire] {
  @Schema.struct2(
    fn(host, tls) { IniCfg::{ host, tls, } },
    @Schema.field("host", @Schema.string(), fn(c) { c.host }),
    @Schema.field("tls", @Schema.bool(), fn(c) { c.tls }),
  )
}

///|
test "ini, json5, jsonc, and csv row/schema codecs" {
  let ini_val = @Encoding.decode_ini(
    "; server config\nhost = 127.0.0.1\ntls = true\n",
    ini_cfg_schema(),
  ).run_sync()
  assert_eq(ini_val, IniCfg::{ host: "127.0.0.1", tls: true, })

  let j5 = @Encoding.decode_json5(
    "// json5 with unquoted keys & trailing comma\n{ name: 'holt-j5', port: 7070, }\n",
    app_cfg_schema(),
  ).run_sync()
  assert_eq(j5, AppCfg::{ name: "holt-j5", port: 7070, })

  let bad_j5 : Result[@Schema.Unknown, @Encoding.EncodingError] = Ok(
    @Encoding.parse_json5("{ port: }"),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_j5 is Err(_))

  let jc = @Encoding.decode_jsonc(
    "/* block */ { \"name\": \"holt-jc\", \"port\": 6060 } // line\n",
    app_cfg_schema(),
  ).run_sync()
  assert_eq(jc, AppCfg::{ name: "holt-jc", port: 6060, })

  let bad_jc : Result[@Schema.Unknown, @Encoding.EncodingError] = Ok(
    @Encoding.parse_jsonc("{ \"port\": 6060, }"),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_jc is Err(_))

  // CSV raw rows
  let row_src : @Stream.Stream[Array[String], @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      ["name", "note"],
      ["Alice, Jr.", "line1\nline2"],
      ["Bob", "plain"],
    ],
  )
  let row_csv = @Encoding.csv_encode_rows(row_src)
  let row_out = @Encoding.csv_decode_rows(row_csv).run_collect().run_sync()
  assert_eq(row_out, [
    ["name", "note"],
    ["Alice, Jr.", "line1\nline2"],
    ["Bob", "plain"],
  ])

  // CSV schema-backed records
  let rec_src : @Stream.Stream[AppCfg, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      AppCfg::{ name: "api,v1", port: 8080, },
      AppCfg::{ name: "worker", port: 9091, },
    ],
  )
  let rec_csv = @Encoding.csv_encode_schema(rec_src, app_cfg_schema())
  let rec_parts = rec_csv.run_collect().run_sync()
  assert_eq(rec_parts[0], "name,port\n")
  let rec_chunks : @Stream.Stream[String, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array(
    rec_parts,
  )
  let rec_out = @Encoding.csv_decode_schema(rec_chunks, app_cfg_schema())
    .run_collect()
    .run_sync()
  assert_eq(rec_out, [
    AppCfg::{ name: "api,v1", port: 8080, },
    AppCfg::{ name: "worker", port: 9091, },
  ])

  // Synchronous schema decoders & native MoonBit Json parsers
  assert_eq(
    @Encoding.decode_toml_sync(
      "name = \"sync\"\nport = 3000\n",
      app_cfg_schema(),
    ),
    AppCfg::{ name: "sync", port: 3000, },
  )
  assert_eq(
    @Encoding.decode_yaml_sync("name: ysync\nport: 3001\n", app_cfg_schema()),
    AppCfg::{ name: "ysync", port: 3001, },
  )
  assert_eq(
    @Encoding.decode_ini_sync("host = 0.0.0.0\ntls = false\n", ini_cfg_schema()),
    IniCfg::{ host: "0.0.0.0", tls: false, },
  )
  assert_eq(
    @Encoding.decode_json5_sync(
      "{ name: 'j5sync', port: 3002, }",
      app_cfg_schema(),
    ),
    AppCfg::{ name: "j5sync", port: 3002, },
  )
  assert_eq(
    @Encoding.decode_jsonc_sync(
      "/* c */ {\"name\":\"jcsync\",\"port\":3003}",
      app_cfg_schema(),
    ),
    AppCfg::{ name: "jcsync", port: 3003, },
  )

  let bad_schema_toml : Result[AppCfg, @Encoding.EncodingError] = Ok(
    @Encoding.decode_toml_sync(
      "name = \"bad\"\nport = \"not-int\"\n",
      app_cfg_schema(),
    ),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_schema_toml is Err(_))

  assert_eq(@Encoding.parse_toml_json("a = 1\n"), { "a": 1 })
  assert_eq(@Encoding.parse_yaml_json("a: 2\n"), { "a": 2 })
  assert_eq(@Encoding.parse_ini_json("a = hi\n"), { "a": "hi" })
  assert_eq(@Encoding.parse_json5_json("{ a: 3, }"), { "a": 3 })
  assert_eq(@Encoding.parse_jsonc_json("// c\n{\"a\": 4}"), { "a": 4 })
}

///|
test "Encoding: Phase 8 unpadded base64 and lenient decode raise EncodingError" {
  assert_eq(@Encoding.base64_encode_unpadded("hello"), "aGVsbG8")
  assert_eq(@Encoding.base64_encode_unpadded("f"), "Zg")
  assert_eq(@Encoding.base64_decode_lenient("aGVsbG8"), b"hello")
  let caught = try {
    let _ = @Encoding.base64_decode_lenient("bad!base64")
    false
  } catch {
    @Encoding.EncodingError(_) => true
  }
  assert_true(caught)
}

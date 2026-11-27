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

///|
suberror ForeignEncodingErr {
  ForeignEncodingErr(String)
}

///|
extern "js" fn ffi_test_foreign_enc_as_raw(
  e : ForeignEncodingErr,
) -> @Effect.RawError =
  #| (e) => e

///|
extern "js" fn ffi_test_enc_err_as_raw(
  e : @Encoding.EncodingError,
) -> @Effect.RawError =
  #| (e) => e

///|
async test "Encoding: Tar, Zip, Xml, JsonArray, Sse streams, SchemaBinary, and foreign error guard" {
  // 1. Tar round-trip
  let tar_files : Array[(String, Bytes)] = [
    ("hello.txt", b"hello tar"),
    ("dir/empty.bin", b""),
  ]
  let tar_bytes = (
    @Encoding.tar_encode_files(tar_files) :
    @Effect.Effect[Bytes, @Encoding.EncodingError, @Effect.NoEnv]).run_sync()
  assert_true(tar_bytes.length() > 0)
  let tar_out = (
    @Encoding.tar_decode_files(tar_bytes) :
    @Effect.Effect[
      Array[(String, Bytes)],
      @Encoding.EncodingError,
      @Effect.NoEnv,
    ]).run_sync()
  assert_eq(tar_out, tar_files)

  // 2. Zip round-trip (async because Deflate uses Web Streams CompressionStream)
  let zip_files : Array[(String, Bytes)] = [
    ("a.txt", b"hello zip"),
    ("empty.dat", b""),
  ]
  let zip_bytes = (
      @Encoding.zip_encode_files(zip_files) :
      @Effect.Effect[Bytes, @Encoding.EncodingError, @Effect.NoEnv])
    |> @Async.wait
  assert_true(zip_bytes.length() > 0)
  let zip_out = (
      @Encoding.zip_decode_files(zip_bytes) :
      @Effect.Effect[
        Array[(String, Bytes)],
        @Encoding.EncodingError,
        @Effect.NoEnv,
      ])
    |> @Async.wait
  assert_eq(zip_out, zip_files)

  // 3. Xml round-trip
  let xml_events : Array[@Encoding.XmlEvent] = [
    @Encoding.XmlEvent::StartElement(name="item", attributes={ "id": "42" }),
    @Encoding.XmlEvent::Text("a & b"),
    @Encoding.XmlEvent::Comment("note"),
    @Encoding.XmlEvent::EndElement(name="item"),
  ]
  let xml_text = (
    @Encoding.xml_encode(xml_events) :
    @Effect.Effect[String, @Encoding.EncodingError, @Effect.NoEnv]).run_sync()
  assert_eq(xml_text, "<item id=\"42\">a &amp; b<!--note--></item>")
  let xml_back = (
    @Encoding.xml_parse(xml_text) :
    @Effect.Effect[
      Array[@Encoding.XmlEvent],
      @Encoding.EncodingError,
      @Effect.NoEnv,
    ]).run_sync()
  assert_eq(xml_back, xml_events)

  // 4. JsonArray streaming round-trip + pointer extraction
  let ja_src : @Stream.Stream[AppCfg, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      AppCfg::{ name: "one", port: 1001, },
      AppCfg::{ name: "two", port: 1002, },
    ],
  )
  let ja_encoded = @Encoding.json_array_encode(ja_src, app_cfg_schema())
  let ja_decoded = @Encoding.json_array_decode(ja_encoded, app_cfg_schema())
    .run_collect()
    .run_sync()
  assert_eq(ja_decoded, [
    AppCfg::{ name: "one", port: 1001, },
    AppCfg::{ name: "two", port: 1002, },
  ])

  let nested_json : @Stream.Stream[String, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      "{\"items\":[{\"name\":\"ptr\",\"port\":4000}]}",
    ],
  )
  let ptr_decoded = @Encoding.json_array_decode(
      nested_json,
      app_cfg_schema(),
      pointer="/items",
    )
    .run_collect()
    .run_sync()
  assert_eq(ptr_decoded, [AppCfg::{ name: "ptr", port: 4000, }])

  // 5. SSE streaming encode/decode round-trip
  let sse_in : Array[@Encoding.SseEvent] = [
    @Encoding.SseEvent::{ event: "ping", data: "hi", id: Some("1"), },
    @Encoding.SseEvent::{ event: "done", data: "bye", id: Some("2"), },
  ]
  let sse_stream : @Stream.Stream[
    @Encoding.SseEvent,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Stream.Stream::from_array(sse_in)
  let sse_wire = @Encoding.sse_encode_events(sse_stream)
  let sse_out = @Encoding.sse_decode_events(sse_wire).run_collect().run_sync()
  assert_eq(sse_out, sse_in)

  // 6. SchemaBinary encode/decode round-trip + malformed bytes failure
  let sample = AppCfg::{ name: "bin", port: 9000, }
  let bin_bytes = @Encoding.schema_binary_encode(app_cfg_schema(), sample)
  assert_true(bin_bytes.length() > 0)
  assert_eq(@Encoding.schema_binary_decode(app_cfg_schema(), bin_bytes), sample)
  let bad_bin : Result[AppCfg, @Encoding.EncodingError] = Ok(
    @Encoding.schema_binary_decode(app_cfg_schema(), b"\xff\xff"),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_bin is Err(_))

  // 7. EncodingError::from_raw guards against foreign suberrors
  let foreign = ffi_test_foreign_enc_as_raw(ForeignEncodingErr("foreign"))
  let decoded_err = @Encoding.EncodingError::from_raw(foreign)
  let @Encoding.EncodingError(message~) = decoded_err
  assert_true(message.length() > 0)

  let genuine = ffi_test_enc_err_as_raw(
    @Encoding.EncodingError(message="bad-frame"),
  )
  assert_eq(@Encoding.EncodingError::from_raw(genuine).message(), "bad-frame")

  // 8. json_array_decode invalid RFC 6901 pointer fails cleanly in stream channel & circular null-proto guard
  let bad_ptr_eff : @Effect.Effect[
    @Effect.Exit[Array[AppCfg], @Encoding.EncodingError],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Encoding.json_array_decode(
      nested_json,
      app_cfg_schema(),
      pointer="items",
    )
    .run_collect()
    .exit()
  let bad_ptr_exit = bad_ptr_eff.run_sync()
  let bad_ptr_caught = match bad_ptr_exit {
    Failure(Fail(@Encoding.EncodingError(message~))) => message.length() > 0
    _ => false
  }
  assert_true(bad_ptr_caught)

  let circ_err = @Encoding.EncodingError::from_raw(
    ffi_test_enc_circ_null_proto(),
  )
  assert_true(circ_err.message().length() > 0)

  let str_direct = @Encoding.schema_binary_to_codec_direct(@Schema.string())
  let enc_d = str_direct.encode_sync("direct-ok")
  assert_eq(str_direct.decode_sync(enc_d), "direct-ok")

  let str_strict = @Encoding.schema_binary_to_codec_strict(@Schema.string())
  let enc_s = str_strict.encode_sync("strict-ok")
  assert_eq(str_strict.decode_sync(enc_s), "strict-ok")

  let bin_one = @Encoding.schema_binary_encode_unknown_sync(
    @Schema.string(),
    @Schema.Unknown::from("unk-bin"),
  )
  let decoded_one : String = @Encoding.schema_binary_decode(
    @Schema.string(),
    bin_one,
  )
  assert_eq(decoded_one, "unk-bin")

  let bin_many = @Encoding.schema_binary_encode_many_unknown_sync(
    @Schema.string(),
    [@Schema.Unknown::from("unk-bin"), @Schema.Unknown::from("unk-bin-2")],
  )
  assert_true(bin_many.length() > bin_one.length())
}

///|
extern "js" fn ffi_test_enc_circ_null_proto() -> @Effect.RawError =
  #| () => {
  #|   const o = Object.create(null);
  #|   o.self = o;
  #|   return o;
  #| }

///|
test "Encoding: SseEvent::encode_wire, sse_encode_retry, SchemaBinary integer schemas, and EncodingError constructors" {
  let ev = @Encoding.SseEvent::{ event: "tick", data: "42", id: None, }
  assert_eq(ev.encode_wire(), "event: tick\ndata: 42\n\n")
  assert_eq(@Encoding.sse_encode_retry(3000), "retry: 3000\n\n")

  let i32_s = @Encoding.schema_binary_int32()
  let raw_b = @Encoding.schema_binary_encode(i32_s, -77)
  assert_eq(@Encoding.schema_binary_decode(i32_s, raw_b), -77)

  assert_eq(@Encoding.EncodingError::csv("bad").message(), "bad")
  assert_eq(@Encoding.EncodingError::sse("err").message(), "err")
}

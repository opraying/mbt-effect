// Phase 9 Runtime & Effect v4 `ai-docs` Idiom Verification Suite (Round 2).
// Exercises every Phase 9A-9D + Round 2 Opus Must-Fix (#1-#10) at runtime
// in both debug (`moon test --target js`) and release (`--release`) modes.

///|
#module("node:os")
extern "js" fn os_tmpdir() -> String = "tmpdir"

///|
#module("node:fs")
extern "js" fn fs_mkdtemp_sync(prefix : String) -> String = "mkdtempSync"

///|
#module("effect/Context")
extern "js" fn ctx_add(ctx : @ffi.Js, key : @ffi.Js, val : @ffi.Js) -> @ffi.Js = "add"

///|
#module("effect/Cause")
extern "js" fn cause_combine(a : @ffi.Js, b : @ffi.Js) -> @ffi.Js = "combine"

///|
#module("effect/Effect")
extern "js" fn effect_fail_cause(cause : @ffi.Js) -> @ffi.Js = "failCause"

///|
#module("effect/SchemaRepresentation")
extern "js" fn schema_bigint_from_repr(
  doc : @ffi.Js,
  opts : @ffi.Js,
) -> @ffi.Js = "fromRepresentation"

///|
#module("effect/Schema")
extern "js" fn schema_decode_unknown_exit(schema : @ffi.Js) -> @ffi.Js = "decodeUnknownExit"

///|
extern "js" fn check_bigint_filter_ok(
  from_repr : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  decode_exit : (@ffi.Js) -> @ffi.Js,
  filter : @Schema.Filter,
  candidate_dec : String,
) -> Bool =
  #| (fromRepr, decodeExit, filter, candidateDec) => {
  #|   const base = fromRepr({ representation: { _tag: "BigInt", checks: [] }, references: {} }, { revivers: [] });
  #|   const checked = base.check(filter);
  #|   const exit = decodeExit(checked)(BigInt(candidateDec));
  #|   return exit && exit._tag === "Success";
  #| }

///|
extern "js" fn make_node_readable_opts(
  chunks : FixedArray[String],
) -> @PlatformNode.NodeStreamOptions =
  #| (chunks) => {
  #|   const { Readable } = process.getBuiltinModule("node:stream");
  #|   return { evaluate: () => Readable.from(chunks) };
  #| }

///|
extern "js" fn make_node_writable_opts(
  log : @ffi.Js,
) -> @PlatformNode.NodeSinkOptions =
  #| (log) => {
  #|   const { Writable } = process.getBuiltinModule("node:stream");
  #|   return {
  #|     evaluate: () => new Writable({
  #|       objectMode: true,
  #|       write(chunk, _enc, cb) {
  #|         log.push(typeof chunk === "string" ? chunk : Buffer.from(chunk).toString("utf8"));
  #|         cb();
  #|       },
  #|     }),
  #|     onError: (e) => e,
  #|   };
  #| }

///|
extern "js" fn new_log_arr() -> @ffi.Js =
  #| () => []

///|
extern "js" fn read_log_arr(arr : @ffi.Js) -> FixedArray[String] =
  #| (arr) => arr

///|
extern "js" fn js_bigint_is_exact(v : @ffi.Js, expected_dec : String) -> Bool =
  #| (v, expectedDec) => typeof v === "bigint" && v === BigInt(expectedDec)

///|
extern "js" fn with_tool_strict(
  tool : @ffi.Js,
  strict_val : @ffi.Js,
  add_fn : (@ffi.Js, @ffi.Js, @ffi.Js) -> @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (tool, strictVal, addFn, key) => ({
  #|   ...tool,
  #|   annotations: addFn(tool.annotations, key, strictVal),
  #| })

///|
extern "js" fn make_sql_row_raw() -> @Sql.Row =
  #| () => ({
  #|   zero: 0,
  #|   one: 1,
  #|   nil: null,
  #|   undef: undefined,
  #|   t: true,
  #|   f: false,
  #|   str_zero: "0",
  #|   str_false: "false",
  #|   str_false_upper: "FALSE",
  #|   str_empty: "",
  #|   str_one: "1",
  #|   str_true: "true",
  #| })

///|
extern "js" fn make_raw_js_err(
  tag : String,
  reason : String,
  message : String,
) -> @ffi.Js =
  #| (tag, reason, message) => reason ? ({ _tag: tag, reason: { _tag: reason }, message }) : ({ _tag: tag, message })

///|
extern "js" fn make_raw_http_status_err(
  status : Int32,
  message : String,
) -> @ffi.Js =
  #| (status, message) => ({
  #|   _tag: "HttpClientError",
  #|   reason: { _tag: "StatusCodeError", response: { status } },
  #|   message,
  #| })

///|
extern "js" fn make_raw_platform_err(
  reason : String,
  op : String,
  path : String,
  message : String,
) -> @ffi.Js =
  #| (reason, op, path, message) => ({
  #|   _tag: "PlatformError",
  #|   reason: { _tag: reason, module: "FileSystem", method: op, pathOrDescriptor: path, description: message },
  #|   message,
  #| })

///|
extern "js" fn make_mock_pg_client(
  fail_with_sql_err : Bool,
  fail_fn : (@ffi.Js) -> @ffi.Js,
) -> @SqlPg.PgClient =
  #| (failWithSqlErr, failFn) => ({
  #|   withTransaction: (eff) =>
  #|     failWithSqlErr
  #|       ? failFn({ _tag: "SqlError", reason: { _tag: "ConnectionError" }, message: "tx conn lost" })
  #|       : eff,
  #| })

///|
extern "js" fn make_plain_js_obj() -> @Schema.Unknown =
  #| () => ({ plain: true })

///|
extern "js" fn js_context_has_key_val(
  ctx : @ffi.Js,
  key_id : String,
  expected : String,
) -> Bool =
  #| (ctx, keyId, expected) => ctx && ctx.mapUnsafe && ctx.mapUnsafe.get(keyId) === expected

///|
suberror UserPayloadErr {
  UserBoom(Int32)
}

///|
suberror UserEmptyErr {
  UserEmpty
}

///|
suberror RetryErr {
  Transient(Int32)
}

// ---- 1. Real @effect/platform-node NodeFileSystem absent Bool? test (B2) -------

///|
async test "Phase 9 B2: real @effect/platform-node NodeFileSystem handles omitted Bool? flags without -1" {
  let root = fs_mkdtemp_sync(os_tmpdir() + "/mbt-p9-nodefs-")
  let dir_a = root + "/a"
  let dir_b = root + "/b"
  let prog : @Effect.Effect[
    Array[String],
    @FileSystem.PlatformError,
    @Effect.Provided[@FileSystem.FileSystem],
  ] = @Effect.gen(g => {
    let fs = @FileSystem.file_system().bind(g)
    // Omit `recursive` (previously passed `-1` -> ERR_INVALID_ARG_TYPE on real node:fs!)
    fs.make_directory(dir_a).bind(g)
    fs.make_directory(dir_a + "/sub/deep", recursive=true).bind(g)
    fs.write_file_string(dir_a + "/hello.txt", "phase9").bind(g)
    // Omit `ok`/`readable`/`writable`
    fs.access(dir_a + "/hello.txt").bind(g)
    // Omit `overwrite`/`preserve_timestamps`
    fs.copy(dir_a, dir_b).bind(g)
    // Omit `recursive`
    let entries = fs.read_directory(dir_b).bind(g)
    // Omit `recursive`/`force`
    fs.remove(dir_b + "/hello.txt").bind(g)
    // Clean up entire temp directory
    fs.remove(root, recursive=true, force=true).bind(g)
    Array::from_fixed_array(entries)
  })
  let fs_layer : @Effect.Layer[
    @Effect.Provided[@FileSystem.FileSystem],
    @FileSystem.PlatformError,
    @Effect.NoEnv,
  ] = @PlatformNode.file_system_layer()
  let entries = prog.provide_layer(fs_layer) |> @Async.wait
  assert_eq(entries.length(), 2)
  assert_true(entries.contains("hello.txt"))
  assert_true(entries.contains("sub"))
}

// ---- 2. Int64 negative & UInt32 high-bit boundary normalization (Tightened #1 & #4) ----

///|
test "Phase 9 ABI: Int64 negatives reach JS as signed BigInt, Schema filter enforces -10L, UInt32 max round-trips" {
  let neg_one = -1L
  let min_i64 = -9223372036854775808L
  let computed_neg = 0L - 42L
  assert_true(js_bigint_is_exact(@ffi.ffi_i64_out(neg_one), "-1"))
  assert_true(
    js_bigint_is_exact(@ffi.ffi_i64_out(min_i64), "-9223372036854775808"),
  )
  assert_true(js_bigint_is_exact(@ffi.ffi_i64_out(computed_neg), "-42"))

  // Tightened #4: pin exact negative Duration::nanos(-1L) value (signed -1L, not 2^64-1)
  let d_neg = @Effect.Duration::nanos(-1L)
  let d_pos = @Effect.Duration::nanos(500L)
  assert_eq(@Effect.duration_to_nanos(d_neg), Some(-1L))
  assert_true(@Effect.Duration::is_negative(d_neg))
  assert_eq(@Effect.duration_to_nanos(d_pos), Some(500L))

  // Schema.int64() encode/decode negative & Int64::min
  let s = @Schema.int64()
  assert_eq(s.encode_sync(-1L), "-1")
  assert_eq(s.encode_sync(min_i64), "-9223372036854775808")
  assert_eq(s.decode_sync("-1"), -1L)
  assert_eq(s.decode_sync("-9223372036854775808"), min_i64)

  // Tightened #1: actually decode -11 (FAIL), -10 (PASS), -5 (PASS) through BigInt >= -10L filter!
  let ge_neg10 = @Schema.is_greater_than_or_equal_to_big_int(-10L)
  assert_false(
    check_bigint_filter_ok(
      schema_bigint_from_repr, schema_decode_unknown_exit, ge_neg10, "-11",
    ),
  )
  assert_true(
    check_bigint_filter_ok(
      schema_bigint_from_repr, schema_decode_unknown_exit, ge_neg10, "-10",
    ),
  )
  assert_true(
    check_bigint_filter_ok(
      schema_bigint_from_repr, schema_decode_unknown_exit, ge_neg10, "-5",
    ),
  )

  // Protobuf UInt32 max (4294967295U) round-trip
  let w = @Protobuf.ProtobufWriter::make()
  w.uint32_u(4294967295U)
  let bytes = w.finish()
  let r = @Protobuf.ProtobufReader::from_bytes(bytes)
  assert_eq(r.uint32_u(), 4294967295U)
}

// ---- 3. Array[T] returns (sync + Map[String, Array[String]] + Effect + Stream + Sink) ----

///|
test "Phase 9 B1: Array[T] returns work with .length() and [0] across sync, Map, Effect, Stream, Sink" {
  // Sync Map[String, Array[String]] including scalar `string | string[]` normalization!
  let params = @Http.server_request_search_params_from_url(
    "https://example.com/search?single=hello&multi=one&multi=two",
  )
  match params.get("single") {
    Some(arr) => {
      assert_eq(arr.length(), 1)
      assert_eq(arr[0], "hello")
    }
    None => abort("expected 'single' search param")
  }
  match params.get("multi") {
    Some(arr) => {
      assert_eq(arr.length(), 2)
      assert_eq(arr[0], "one")
      assert_eq(arr[1], "two")
    }
    None => abort("expected 'multi' search param")
  }

  // Effect[Array[Int32]]
  let eff_arr : @Effect.Effect[Array[Int32], @Effect.NoError, @Effect.NoEnv] = @Effect.all([
      @Effect.succeed(10),
      @Effect.succeed(20),
      @Effect.succeed(30),
    ],
  )
  let res_eff = eff_arr.run_sync()
  assert_eq(res_eff.length(), 3)
  assert_eq(res_eff[0], 10)
  assert_eq(res_eff[2], 30)

  // Stream[Array[Int32]] via grouped(2) -> run_collect() -> Array[Array[Int32]]
  let s_grouped : @Stream.Stream[Array[Int32], @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      1, 2, 3, 4, 5,
    ],
  ).grouped(2)
  let chunks = s_grouped.run_collect().run_sync()
  assert_eq(chunks.length(), 3)
  assert_eq(chunks[0].length(), 2)
  assert_eq(chunks[0][0], 1)
  assert_eq(chunks[0][1], 2)
  assert_eq(chunks[2].length(), 1)
  assert_eq(chunks[2][0], 5)

  // Sink[Array[Int32], Int32, ...] via Sink::collect_all()
  let sink_res : @Effect.Effect[Array[Int32], @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      7, 8, 9,
    ],
  ).run(@Stream.Sink::collect_all())
  let collected = sink_res.run_sync()
  assert_eq(collected.length(), 3)
  assert_eq(collected[0], 7)
}

// ---- 4. Absent Bool? / Double? / #external? / `null` returns (B2 + B3 + Missing d) ----

///|
test "Phase 9 B2+B3: absent undefined AND null returns decode to None without $tag crash" {
  // Bool? absent (`undefined`) -> None (NOT Some(false)!), false -> Some(false), true -> Some(true)
  let base_tool = @Ai.Tool::make(
    "ping",
    description="ping",
    parameters=@Schema.string(),
    success=@Schema.string(),
  )
  let strict_key = @ffi.ffi_service_key_cached(@Ai.Strict::reference_id())
  assert_eq(@Ai.tool_get_strict_mode(base_tool), None)
  assert_eq(
    @Ai.tool_get_strict_mode(
      with_tool_strict(@ffi.js(base_tool), @ffi.js(false), ctx_add, strict_key),
    ),
    Some(false),
  )
  assert_eq(
    @Ai.tool_get_strict_mode(
      with_tool_strict(@ffi.js(base_tool), @ffi.js(true), ctx_add, strict_key),
    ),
    Some(true),
  )

  // Double? absent (`undefined`) -> None without TypeError reading .$tag
  assert_eq(@Process.child_process_parse_fd_name("not-an-fd"), None)
  assert_eq(@Process.child_process_parse_fd_name("fd3"), Some(3.0))

  // Missing (d): JS `null` return through a generated `T?` (`DeliverAt.toMillis` returns `number | null`)
  assert_eq(@Cluster.deliver_at_to_millis(make_plain_js_obj()), None)

  // #external? absent (`Option.none` / `undefined`) -> None without TypeError reading .$tag
  assert_true(@Data.date_time_make_zoned_from_string("not-a-date") is None)
  assert_true(
    @Data.date_time_make_zoned_from_string("2025-01-01T00:00:00.000Z[UTC]")
    is Some(_),
  )
  assert_true(@FileSystem.byte_size_from_string("invalid-size") is None)
  match @FileSystem.byte_size_from_string("2 KiB") {
    Some(bs) => assert_eq(bs.to_number(), Some(2048.0))
    None => abort("expected Some(ByteSize)")
  }
}

// ---- 5. Cookies::make_cookie (B5 Date + B9 options + Q3 enums) -----------------

///|
test "Phase 9 B5+B9+Q3: Cookies::make_cookie with Utc expires, SameSite::Strict, CookiePriority::High" {
  // 2025-01-01T00:00:00.000Z
  let utc = @Data.Utc::from_epoch_millis(1735689600000.0)
  let res = @Http.cookies_make_cookie(
    "sid",
    "tok123",
    domain="example.com",
    expires=utc,
    max_age=@Effect.Duration::seconds(60),
    path="/",
    priority=@Http.CookiePriority::High,
    http_only=true,
    secure=true,
    same_site=@Http.SameSite::Strict,
  )
  guard res is Ok(cookie) else { abort("expected Ok(Cookie)") }
  let header = cookie.serialize_cookie()
  assert_true(header.contains("sid=tok123"))
  assert_true(header.contains("Domain=example.com"))
  assert_true(header.contains("Expires=Wed, 01 Jan 2025 00:00:00 GMT"))
  assert_true(header.contains("Max-Age=60"))
  assert_true(header.contains("Path=/"))
  assert_true(header.contains("Priority=High"))
  assert_true(header.contains("HttpOnly"))
  assert_true(header.contains("Secure"))
  assert_true(header.contains("SameSite=Strict"))

  // B5 output direction: DateTime::to_date_utc converts JS Date back to @Data.Utc
  let dt : @Data.DateTime = @ffi.js(utc).cast()
  let back_utc = dt.to_date_utc()
  assert_eq(back_utc.to_epoch_millis(), 1735689600000.0)
}

// ---- 6. DateTime::make_zoned & ByteSize (B6 — no bogus ToDuration) -------------

///|
test "Phase 9 B6: DateTime::make_zoned with Disambiguation enum and ByteSize::from_string" {
  let utc = @Data.Utc::from_epoch_millis(1735689600000.0)
  let zoned_opt = @Data.date_time_make_zoned(
    @ffi.js(utc).cast(),
    adjust_for_time_zone=false,
    disambiguation=@Data.Disambiguation::Compatible,
  )
  guard zoned_opt is Some(z) else { abort("expected Some(Zoned)") }
  assert_eq(z.to_epoch_millis(), 1735689600000.0)
  assert_eq(@Data.Disambiguation::Compatible.to_string(), "compatible")
  assert_true(
    @Data.Disambiguation::from_string("reject") ==
    Some(@Data.Disambiguation::Reject),
  )
}

// ---- 7. @effect/platform-node NodeStream / NodeSink lazy unwrap (B4) -----------

///|
async test "Phase 9 B4: PlatformNode NodeStream & NodeSink lazy unwrap at runtime" {
  // NodeStream::from_readable lazy Stream.unwrap
  let readable_stream : @Stream.Stream[
    @Schema.Unknown,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformNode.stream_from_readable(
    options=make_node_readable_opts(["hello ", "platform-node"]),
  )
  let raw_chunks = readable_stream.run_collect() |> @Async.wait
  let str_chunks = raw_chunks.map(fn(x) {
    let s : String = @ffi.js(x).cast()
    s
  })
  assert_eq(str_chunks, ["hello ", "platform-node"])

  // NodeSink::from_writable lazy Sink.unwrap
  let sink_log = new_log_arr()
  let writable_sink : @Stream.Sink[Unit, String, @Effect.NoError, @Effect.NoEnv] = @PlatformNode.sink_from_writable(
    options=make_node_writable_opts(sink_log),
  )
  let run_eff : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
      "chunk-1", "chunk-2",
    ],
  ).run(writable_sink)
  run_eff |> @Async.wait
  assert_eq(Array::from_fixed_array(read_log_arr(sink_log)), [
    "chunk-1", "chunk-2",
  ])
}

// ---- 8. Full-fidelity unions, NetAddressError, IpNetwork, SubscriptionRef (Tightened #2) ----

///|
test "Phase 9 B8+Q4+Must-Fix #5: exact union branch + full-fidelity HttpClientError & PlatformError in unions" {
  // Tightened #2: pin EXACT decoder branch on real generated `Chat::from_json` (SchemaError!)
  let bad_chat : @Effect.Effect[@Ai.Chat, Error, @Effect.NoEnv] = @Ai.Chat::from_json(
    "{not valid json",
  )
  let caught_chat = try {
    ignore(bad_chat.run_sync())
    "ok"
  } catch {
    @Schema.SchemaError(..) => "schema"
    @Effect.UpstreamError(tag~, ..) => "upstream:" + tag
    _ => "other"
  }
  assert_eq(caught_chat, "schema")

  // Full-fidelity HttpClientError(StatusCode(404)) + PlatformError(operation~, path~) inside union decoder!
  let union_try = fn(raw : @Effect.RawError) -> Error? {
    match raw.tag() {
      "HttpClientError" => Some(@Http.HttpClientError::from_raw(raw))
      "PlatformError" => Some(@FileSystem.PlatformError::from_raw(raw))
      _ => None
    }
  }
  let raw_http : @Effect.Effect[Unit, Error, @Effect.NoEnv] = @Effect.unsafe_from_js(
    @ffi.ffi_fail(make_raw_http_status_err(404, "not found")),
  ).decode_error_or_upstream_raw(union_try)
  let http_res = try {
    raw_http.run_sync()
    "ok"
  } catch {
    @Http.HttpClientError(reason=StatusCode(code), message~) =>
      "http:\{code}:\{message}"
    _ => "other"
  }
  assert_eq(http_res, "http:404:not found")

  let raw_plat : @Effect.Effect[Unit, Error, @Effect.NoEnv] = @Effect.unsafe_from_js(
    @ffi.ffi_fail(
      make_raw_platform_err("NotFound", "open", "/etc/missing", "enoent"),
    ),
  ).decode_error_or_upstream_raw(union_try)
  let plat_res = try {
    raw_plat.run_sync()
    "ok"
  } catch {
    @FileSystem.PlatformError(reason=NotFound, operation~, path~, ..) =>
      "plat:\{operation}:\{path.unwrap_or("")}"
    _ => "other"
  }
  assert_eq(plat_res, "plat:FileSystem.open:/etc/missing")

  // NetAddressError decoded from Result + Q5.3 IpNetwork::from_interface factory
  match @Net.ip_network_from_string("not-a-cidr") {
    Err(NetAddressError(tag~, message~)) => {
      assert_eq(tag, "NetAddressError")
      assert_true(message.length() > 0)
    }
    Ok(_) => abort("expected Err(NetAddressError)")
  }
  guard @Net.ip_interface_from_string("192.168.1.42/24") is Ok(iface) else {
    abort("expected Ok(IpInterface)")
  }
  let net = @Net.IpNetwork::from_interface(iface)
  assert_true(@Net.ip_network_is_ip_network(net))

  // SubscriptionRef::get_and_update_some_effect (Effect[A?, ...] callback conversion)
  let sref_prog : @Effect.Effect[
    (Int32, Int32, Int32),
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    let r = @State.SubscriptionRef::make(10).bind(g)
    let prev1 = r
      .get_and_update_some_effect(fn(_) { @Effect.succeed(None) })
      .bind(g)
    let prev2 = r
      .get_and_update_some_effect(fn(v) { @Effect.succeed(Some(v + 5)) })
      .bind(g)
    let after = r.get().bind(g)
    (prev1, prev2, after)
  })
  assert_eq(sref_prog.run_sync(), (10, 10, 15))
}

// ---- 9. Missing (a): Idempotence of error decoders (Must-Fix #1) ---------------

///|
test "Phase 9 Must-Fix #1: payload and payload-less MoonBit suberrors pass through all decoders untouched" {
  // 1) Double decode_upstream preserves original UpstreamError (no clobbering to [object Object])
  let once : @Effect.Effect[Unit, @Effect.UpstreamError, @Effect.NoEnv] = @Effect.unsafe_from_js(
    @ffi.ffi_fail(make_raw_js_err("CookiesError", "InvalidValue", "bad")),
  ).decode_upstream()
  let twice = once.decode_upstream()
  match twice.run_sync_exit() {
    Failure(Fail(UpstreamError(tag~, reason~, message~))) => {
      assert_eq(tag, "CookiesError")
      assert_eq(reason, Some("InvalidValue"))
      assert_eq(message, "bad")
    }
    _ => abort("expected original UpstreamError after double decode_upstream")
  }

  // 2) Payload `UserBoom(7)` passes through decode_error_or_upstream_raw untouched
  let e_payload : @Effect.Effect[Unit, Error, @Effect.NoEnv] = @Effect.fail(
      UserBoom(7),
    )
    .widen_error()
    .decode_error_or_upstream_raw(fn(_) { None })
  let r_payload = try {
    e_payload.run_sync()
    "ok"
  } catch {
    UserBoom(n) => "boom:\{n}"
    @Effect.UpstreamError(tag~, ..) => "clobbered:" + tag
    _ => "other"
  }
  assert_eq(r_payload, "boom:7")

  // 3) Payload-less `UserEmpty` passes through decode_error_or_upstream_raw untouched
  let e_empty : @Effect.Effect[Unit, Error, @Effect.NoEnv] = @Effect.fail(
      UserEmpty,
    )
    .widen_error()
    .decode_error_or_upstream_raw(fn(_) { None })
  let r_empty = try {
    e_empty.run_sync()
    "ok"
  } catch {
    UserEmpty => "empty-ok"
    @Effect.UpstreamError(tag~, ..) => "clobbered:" + tag
    _ => "other"
  }
  assert_eq(r_empty, "empty-ok")

  // 4) Domain decoder (`PlatformError::from_raw` / `HttpClientError::from_raw`) is idempotent
  let orig_http = @Http.HttpClientError(
    reason=StatusCode(418),
    message="teapot",
  )
  let redec_http = @Http.HttpClientError::from_raw(@ffi.js(orig_http).cast())
  assert_eq(redec_http, orig_http)

  let orig_plat = @FileSystem.PlatformError(
    reason=PermissionDenied,
    operation="write",
    path=Some("/root/x"),
    message="denied",
  )
  let redec_plat = @FileSystem.PlatformError::from_raw(
    @ffi.js(orig_plat).cast(),
  )
  match redec_plat {
    PlatformError(
      reason=PermissionDenied,
      operation="write",
      path=Some("/root/x"),
      message="denied"
    ) => ()
    _ => abort("expected idempotent PlatformError::from_raw")
  }
}

// ---- 10. Missing (b): Failing Stream & failing Layer with domain/upstream errors ----

///|
test "Phase 9 Missing (b): failing Stream (PlatformError) and failing Layer (SqlError + UpstreamError)" {
  // Failing Stream: FileSystem::stream on missing file produces decoded PlatformError(NotFound)
  let fs = @FileSystem.memory()
  let layer = @FileSystem.layer(fs)
  let stream_prog : @Effect.Effect[
    Array[Bytes],
    @FileSystem.PlatformError,
    @Effect.Provided[@FileSystem.FileSystem],
  ] = @Effect.gen(g => {
    let f = @FileSystem.file_system().bind(g)
    f.stream("/does-not-exist.bin").run_collect().bind(g)
  })
  match stream_prog.provide_layer(layer).run_sync_exit() {
    Failure(Fail(PlatformError(reason=NotFound, ..))) => ()
    _ => abort("expected decoded PlatformError(NotFound) from Stream")
  }

  // Failing Layer: Layer::decode_error_or_upstream_raw decodes SqlError AND falls back to UpstreamError
  let raw_sql_layer_js : @Effect.Layer[@Effect.NoEnv, @ffi.Js, @Effect.NoEnv] = @Effect.Layer::fail(
    make_raw_js_err("SqlError", "ConnectionError", "layer db down"),
  )
  let raw_sql_layer : @Effect.Layer[@Effect.NoEnv, Error, @Effect.NoEnv] = @Effect.unsafe_layer_from_js(
    raw_sql_layer_js,
  ).decode_error_or_upstream_raw(fn(r) {
    if r.tag() == "SqlError" {
      Some(@Sql.SqlError::from_raw(r))
    } else {
      None
    }
  })
  let eff_ok : @Effect.Effect[Int32, Error, @Effect.NoEnv] = @Effect.succeed(1)
  let layer_sql_res = try {
    ignore(eff_ok.provide_layer(raw_sql_layer).run_sync())
    "ok"
  } catch {
    @Sql.SqlError(message~, ..) => "sql:" + message
    _ => "other"
  }
  assert_eq(layer_sql_res, "sql:layer db down")

  // Layer::decode_error_or_upstream_raw idempotent passthrough on MoonBit suberror
  let user_err : Error = UserBoom(42)
  let user_fail_layer : @Effect.Layer[@Effect.NoEnv, Error, @Effect.NoEnv] = @Effect.Layer::fail(
    user_err,
  ).decode_error_or_upstream_raw(fn(_) { None })
  let layer_user_res = try {
    ignore(eff_ok.provide_layer(user_fail_layer).run_sync())
    "ok"
  } catch {
    UserBoom(n) => "user:\{n}"
    _ => "other"
  }
  assert_eq(layer_user_res, "user:42")
}

// ---- 11. Missing (c): `E | ConcreteError` (`PgClient::with_transaction`, Must-Fix #3) ----

///|
test "Phase 9 Must-Fix #3: PgClient::with_transaction preserves user payload/empty suberror AND decodes SqlError" {
  // Case 1: inner effect fails with user payload suberror `UserBoom(99)` -> untouched in catch!
  let pg_ok = make_mock_pg_client(false, @ffi.ffi_fail)
  let tx_user_payload : @Effect.Effect[Unit, Error, @Effect.NoEnv] = pg_ok.with_transaction(
    @Effect.fail(UserBoom(99)),
  )
  let r1 = try {
    tx_user_payload.run_sync()
    "ok"
  } catch {
    UserBoom(99) => "user-payload-ok"
    @Sql.SqlError(..) => "sql"
    _ => "other"
  }
  assert_eq(r1, "user-payload-ok")

  // Case 2: inner effect fails with payload-less suberror `UserEmpty` -> untouched in catch!
  let tx_user_empty : @Effect.Effect[Unit, Error, @Effect.NoEnv] = pg_ok.with_transaction(
    @Effect.fail(UserEmpty),
  )
  let r2 = try {
    tx_user_empty.run_sync()
    "ok"
  } catch {
    UserEmpty => "user-empty-ok"
    @Sql.SqlError(..) => "sql"
    _ => "other"
  }
  assert_eq(r2, "user-empty-ok")

  // Case 3: transaction wrapper itself fails with raw JS SqlError -> decoded to @Sql.SqlError!
  let pg_fail = make_mock_pg_client(true, @ffi.ffi_fail)
  let inner_ok : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    1,
  )
  let tx_sql_fail : @Effect.Effect[Int32, Error, @Effect.NoEnv] = pg_fail.with_transaction(
    inner_ok,
  )
  let r3 = try {
    ignore(tx_sql_fail.run_sync())
    "ok"
  } catch {
    @Sql.SqlError(message~, ..) => "sql:" + message
    UserBoom(_) => "user"
    _ => "other"
  }
  assert_eq(r3, "sql:tx conn lost")
}

// ---- 12. Missing (e): Concurrency::Bounded(n) actually limits concurrency ------

///|
async test "Phase 9 Missing (e): Concurrency::Bounded(2) limits concurrent in-flight fibers" {
  let in_flight : Ref[Int32] = { val: 0, }
  let max_in_flight : Ref[Int32] = { val: 0, }
  let work : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.gen(g => {
      in_flight.val = in_flight.val + 1
      if in_flight.val > max_in_flight.val {
        max_in_flight.val = in_flight.val
      }
      @Effect.sleep(15).bind(g)
      in_flight.val = in_flight.val - 1
      1
    },
  )
  let bounded = work.replicate_effect(
    6,
    concurrency=@Effect.Concurrency::Bounded(2),
  )
  let res_bounded = bounded |> @Async.wait
  assert_eq(res_bounded.length(), 6)
  assert_true(max_in_flight.val >= 1 && max_in_flight.val <= 2)

  // Contrast with Unbounded: all 6 run concurrently
  in_flight.val = 0
  max_in_flight.val = 0
  let unbounded = work.replicate_effect(
    6,
    concurrency=@Effect.Concurrency::Unbounded,
  )
  let res_unbounded = unbounded |> @Async.wait
  assert_eq(res_unbounded.length(), 6)
  assert_true(max_in_flight.val >= 4)
}

// ---- 13. Missing (f): Effect::sandbox returns Cause[E] (Must-Fix #4) -----------

///|
test "Phase 9 Must-Fix #4: Effect::sandbox exposes typed Fail, Die, and compound Cause[E]" {
  // Typed failure -> Cause::Fail(UserBoom(5))
  let sb_fail : @Effect.Effect[
    Int32,
    @Effect.Cause[UserPayloadErr],
    @Effect.NoEnv,
  ] = @Effect.fail(UserBoom(5)).sandbox()
  match sb_fail.run_sync_exit() {
    Failure(Fail(Fail(UserBoom(5)))) => ()
    _ => abort("expected sandbox Failure(Fail(Fail(UserBoom(5))))")
  }

  // Defect -> caught in typed error channel as Cause::Die(defect)!
  let sb_die : @Effect.Effect[
    Int32,
    @Effect.Cause[UserPayloadErr],
    @Effect.NoEnv,
  ] = @Effect.die("sandbox-kaboom").sandbox()
  match sb_die.run_sync_exit() {
    Failure(Fail(Die(d))) => assert_true(d.message().contains("sandbox-kaboom"))
    _ => abort("expected sandbox Failure(Fail(Die(_)))")
  }

  // Compound cause -> preserved inside Cause[E] returned by sandbox
  let sb_compound : @Effect.Effect[
    Unit,
    @Effect.Cause[UserPayloadErr],
    @Effect.NoEnv,
  ] = @Effect.fail(UserBoom(1)).ensuring(@Effect.die("sb-fin")).sandbox()
  match sb_compound.run_sync_exit() {
    Failure(Fail(c)) => {
      assert_eq(c.reasons().length(), 2)
      assert_true(c.has_die())
    }
    _ => abort("expected compound Cause inside sandbox")
  }
}

// ---- 14. Upstream Context.Reference read & override round-trip (Tightened #6) --

///|
test "Phase 9 B7+Q5.1: 5 Upstream Context.References + raw Context map interop + Some(undefined) guard" {
  let prog : @Effect.Effect[
    (String, String, Bool, String, Bool, Bool, Bool, Bool, Bool),
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    let def_cur_lvl = @Effect.current_log_level().bind(g)
    let read_in_override : @Effect.Effect[
      (String, Bool),
      @Effect.NoError,
      @Effect.NoEnv,
    ] = @Effect.gen(g2 => {
      let lvl = @Effect.current_log_level().bind(g2)
      let ctx : @ffi.Js = @Effect.unsafe_from_js(@ffi.ffi_effect_context()).bind(
        g2,
      )
      let matched = js_context_has_key_val(
        ctx, "effect/References/CurrentLogLevel", "Warn",
      )
      (lvl.0, matched)
    })
    let (over_cur_lvl, seen_in_effect_ctx) = @Effect.CurrentLogLevel::provide(
      read_in_override,
      @Effect.CurrentLogLevel("Warn"),
    ).bind(g)

    // Additional references: MinimumLogLevel, TracerEnabled, TracerTimingEnabled, SafeIntegers
    let def_min_lvl = @Effect.minimum_log_level().bind(g)
    let def_tracer = @Effect.tracer_enabled().bind(g)
    let over_tracer = @Effect.TracerEnabled::provide(
      @Effect.tracer_enabled(),
      @Effect.TracerEnabled(false),
    ).bind(g)
    let def_timing = @Effect.tracer_timing_enabled().bind(g)
    let def_safe = @Sql.safe_integers().bind(g)
    let over_safe = @Sql.SafeIntegers::provide(
      @Sql.safe_integers(),
      @Sql.SafeIntegers(true),
    ).bind(g)

    // §3.3.3: explicit `undefined` override decodes to None (falls back to default), not Some(undefined)
    let undef_override_eff : @Effect.Effect[
      @Effect.CurrentLogLevel?,
      @Effect.NoError,
      @Effect.NoEnv,
    ] = @Effect.unsafe_from_js(
      @ffi.ffi_provide_service(
        @ffi.js(
          (
            @Effect.upstream_reference_override() :
            @Effect.Effect[
              @Effect.CurrentLogLevel?,
              @Effect.NoError,
              @Effect.NoEnv,
            ]),
        ),
        @ffi.ffi_service_key_cached(@Effect.CurrentLogLevel::reference_id()),
        @ffi.ffi_undefined(),
      ),
    )
    let undef_is_none = undef_override_eff.bind(g) is None

    (
      def_cur_lvl.0,
      over_cur_lvl,
      seen_in_effect_ctx,
      def_min_lvl.0,
      def_tracer.0,
      over_tracer.0,
      def_timing.0,
      def_safe.0,
      over_safe.0 && undef_is_none,
    )
  })
  assert_eq(
    prog.run_sync(),
    ("Info", "Warn", true, "Info", true, false, true, false, true),
  )
}

// ---- 15. ArrayView[T] inputs (Tightened #5: exact cookie counts & values) ------

///|
test "Phase 9 Q1: ArrayView[T] accepts literal, Array, FixedArray, and slice with exact values" {
  // Literal
  let c1 = @Http.cookies_from_set_cookie(["a=1", "b=2"])
  assert_eq(c1.to_record().length(), 2)
  assert_eq(c1.get_value("a"), Some("1"))
  assert_eq(c1.get_value("b"), Some("2"))

  // Array
  let arr : Array[String] = ["x=10", "y=20", "z=30"]
  let c2 = @Http.cookies_from_set_cookie(arr)
  assert_eq(c2.to_record().length(), 3)
  assert_eq(c2.get_value("x"), Some("10"))
  assert_eq(c2.get_value("z"), Some("30"))

  // FixedArray
  let fixed : FixedArray[String] = ["k=v"]
  let c3 = @Http.cookies_from_set_cookie(fixed)
  assert_eq(c3.to_record().length(), 1)
  assert_eq(c3.get_value("k"), Some("v"))

  // Slice arr[1:3] -> contains ONLY y=20 and z=30 (NOT x=10)
  let c4 = @Http.cookies_from_set_cookie(arr[1:3])
  assert_eq(c4.to_record().length(), 2)
  assert_eq(c4.get_value("x"), None)
  assert_eq(c4.get_value("y"), Some("20"))
  assert_eq(c4.get_value("z"), Some("30"))

  // Effect.all with literal, Array, FixedArray, slice
  let eff_arr : Array[@Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv]] = [
    @Effect.succeed(1),
    @Effect.succeed(2),
    @Effect.succeed(3),
  ]
  let eff_fixed : FixedArray[
    @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv],
  ] = [@Effect.succeed(4), @Effect.succeed(5)]
  assert_eq(@Effect.all(eff_arr).run_sync(), [1, 2, 3])
  assert_eq(@Effect.all(eff_fixed).run_sync(), [4, 5])
  assert_eq(@Effect.all(eff_arr[1:3]).run_sync(), [2, 3])
}

// ---- 16. Four idiomatic Effect v4 `ai-docs` mini-scenarios (Tightened #3 + Must-Fix #10) ----

///|
test "Phase 9 ai-docs #1 + Must-Fix #10: fn_traced1, exact compound Cause shape, Cause::map single invocation" {
  let traced : (Int32) -> @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.fn_traced1(
    "user.load",
    async fn(g, id : Int32) -> String raise @Effect.NoError {
      let base : Int32 = @Effect.succeed(id * 2).bind(g)
      "user-\{base}"
    },
  )
  assert_eq(traced(21).run_sync(), "user-42")

  // Tightened #3: exact observed compound cause shape on ensuring(fail, die)
  let compound : @Effect.Effect[Unit, RetryErr, @Effect.NoEnv] = @Effect.fail(
    Transient(1),
  ).ensuring(@Effect.die("finalizer boom"))
  match compound.run_sync_exit() {
    Failure(cause) => {
      assert_false(cause.is_fail())
      assert_true(cause.is_die())
      assert_eq(cause.reasons().length(), 2)
      assert_eq(cause.failures().length(), 0)
      assert_eq(cause.defects().length(), 2)
    }
    Success(_) => abort("expected compound Failure")
  }

  // Must-Fix #10: Cause::map invokes `f` strictly ONCE per failure on a two-failure compound cause!
  let two_fail_raw = cause_combine(
    @ffi.ffi_cause_fail(@ffi.js(Transient(10))),
    @ffi.ffi_cause_fail(@ffi.js(Transient(20))),
  )
  let two_fail_eff : @Effect.Effect[Unit, RetryErr, @Effect.NoEnv] = @Effect.unsafe_from_js(
    effect_fail_cause(two_fail_raw),
  )
  guard two_fail_eff.run_sync_exit() is Failure(two_fail_cause) else {
    abort("expected Failure(two_fail_cause)")
  }
  assert_eq(two_fail_cause.failures().length(), 2)
  let map_calls : Ref[Int32] = { val: 0, }
  let mapped = two_fail_cause.map(fn(e) {
    map_calls.val = map_calls.val + 1
    let Transient(n) = e
    n * 10
  })
  // Strictly 2 calls (NOT 3!)
  assert_eq(map_calls.val, 2)
  assert_eq(mapped.failure_option(), Some(100))
  assert_eq(mapped.failures(), [100, 200])
}

///|
test "Phase 9 ai-docs #2: Schedule retry succeeds on 3rd attempt" {
  let attempts : Ref[Int32] = { val: 0, }
  let flaky : @Effect.Effect[String, RetryErr, @Effect.NoEnv] = @Effect.defer_(fn() {
    attempts.val = attempts.val + 1
    if attempts.val < 3 {
      @Effect.fail(Transient(attempts.val))
    } else {
      @Effect.succeed("recovered-on-\{attempts.val}")
    }
  })
  let retried = @Schedule.retry(flaky, @Schedule.Schedule::recurs(3))
  assert_eq(retried.run_sync(), "recovered-on-3")
  assert_eq(attempts.val, 3)
}

///|
test "Phase 9 ai-docs #3: Stream + Sink pipeline + zip_with_index Int32" {
  let pipeline : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Stream.Stream::from_array([
        1, 2, 3, 4, 5, 6,
      ],
    )
    .filter(fn(n) { n % 2 == 0 })
    .map(fn(n) { n * 10 })
    .run(@Stream.Sink::fold(0, fn(acc, x) { acc + x }))
  assert_eq(pipeline.run_sync(), 120)

  // Must-Fix #8: Stream::zip_with_index returns Int32 index (not Double)
  let indexed : @Effect.Effect[
    Array[(String, Int32)],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Stream.Stream::from_array(["a", "b", "c"]).zip_with_index().run_collect()
  assert_eq(indexed.run_sync(), [("a", 0), ("b", 1), ("c", 2)])
}

///|
test "Phase 9 ai-docs #4: Sql Row::opt_bool & Row::bool normalize 0/1 and string booleans" {
  let row = make_sql_row_raw()
  assert_eq(row.opt_bool("zero"), Some(false))
  assert_eq(row.opt_bool("one"), Some(true))
  assert_eq(row.opt_bool("nil"), None)
  assert_eq(row.opt_bool("undef"), None)
  assert_eq(row.opt_bool("t"), Some(true))
  assert_eq(row.opt_bool("f"), Some(false))
  assert_eq(row.bool("zero"), false)
  assert_eq(row.bool("one"), true)
  // §1.5 string-encoded SQL booleans ("0"/"false"/"FALSE"/"") -> false, "1"/"true" -> true
  assert_eq(row.opt_bool("str_zero"), Some(false))
  assert_eq(row.opt_bool("str_false"), Some(false))
  assert_eq(row.opt_bool("str_false_upper"), Some(false))
  assert_eq(row.opt_bool("str_empty"), Some(false))
  assert_eq(row.opt_bool("str_one"), Some(true))
  assert_eq(row.opt_bool("str_true"), Some(true))
  assert_eq(row.bool("str_zero"), false)
  assert_eq(row.bool("str_false"), false)
  // Strict pattern-match check
  match row.opt_bool("one") {
    Some(true) => ()
    _ => abort("expected canonical Some(true) for SQL 1")
  }
  match row.opt_bool("zero") {
    Some(false) => ()
    _ => abort("expected canonical Some(false) for SQL 0")
  }
}

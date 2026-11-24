///|
#external
type RawJsErr

///|
extern "js" fn make_raw_js_err(
  tag : String,
  reason : String,
  message : String,
) -> RawJsErr =
  #| (tag, reason, message) => reason ? ({ _tag: tag, reason: { _tag: reason }, message }) : (tag ? ({ _tag: tag, message }) : ({ message }))

///|
suberror DemoDomainErr {
  DemoDomainErr(String)
}

///|
test "UpstreamError: Effect::decode_upstream decodes tag, reason, message" {
  let fail_raw : @Effect.Effect[Int32, RawJsErr, @Effect.NoEnv] = @Effect.fail(
    make_raw_js_err("CookiesError", "InvalidCookieName", "bad cookie"),
  )
  let eff : @Effect.Effect[Int32, @Effect.UpstreamError, @Effect.NoEnv] = @Effect.unsafe_from_js(
    fail_raw,
  ).decode_upstream()
  let caught = try {
    ignore(eff.run_sync())
    "ok"
  } catch {
    @Effect.UpstreamError(tag~, reason~, message~) =>
      "\{tag}|\{reason.unwrap_or("")}|\{message}"
    _ => "other"
  }
  assert_eq(caught, "CookiesError|InvalidCookieName|bad cookie")

  let untagged_raw : @Effect.Effect[Int32, RawJsErr, @Effect.NoEnv] = @Effect.fail(
    make_raw_js_err("", "", "plain fail"),
  )
  let untagged : @Effect.Effect[Int32, @Effect.UpstreamError, @Effect.NoEnv] = @Effect.unsafe_from_js(
    untagged_raw,
  ).decode_upstream()
  match untagged.run_sync_exit() {
    Failure(Fail(e)) => {
      assert_eq(e.tag(), "UpstreamError")
      assert_eq(e.reason(), None)
      assert_eq(e.message(), "plain fail")
      assert_eq(e.to_string(), "UpstreamError: plain fail")
    }
    _ => abort("expected Failure(Fail(UpstreamError))")
  }
}

///|
test "UpstreamError: Effect::decode_error_or_upstream dispatches domain and falls back" {
  let try_dec = fn(tag : String, _reason : String?, msg : String) -> Error? {
    if tag == "DemoDomainErr" {
      Some(DemoDomainErr(msg))
    } else {
      None
    }
  }
  let raw_known : @Effect.Effect[Int32, RawJsErr, @Effect.NoEnv] = @Effect.fail(
    make_raw_js_err("DemoDomainErr", "", "boom"),
  )
  let eff_known : @Effect.Effect[Int32, Error, @Effect.NoEnv] = @Effect.unsafe_from_js(
    raw_known,
  ).decode_error_or_upstream(try_dec)
  let r1 = try {
    ignore(eff_known.run_sync())
    "ok"
  } catch {
    DemoDomainErr(m) => "domain:" + m
    @Effect.UpstreamError(tag~, ..) => "upstream:" + tag
    _ => "other"
  }
  assert_eq(r1, "domain:boom")

  let raw_other : @Effect.Effect[Int32, RawJsErr, @Effect.NoEnv] = @Effect.fail(
    make_raw_js_err("QuitError", "", "quit"),
  )
  let eff_other : @Effect.Effect[Int32, Error, @Effect.NoEnv] = @Effect.unsafe_from_js(
    raw_other,
  ).decode_error_or_upstream(try_dec)
  let r2 = try {
    ignore(eff_other.run_sync())
    "ok"
  } catch {
    DemoDomainErr(_) => "domain"
    @Effect.UpstreamError(tag~, message~, ..) => "upstream:" + tag + ":" + message
    _ => "other"
  }
  assert_eq(r2, "upstream:QuitError:quit")
}

///|
test "UpstreamError: Layer::decode_upstream decodes layer failures" {
  let fail_layer_raw : @Effect.Layer[@Effect.NoEnv, RawJsErr, @Effect.NoEnv] = @Effect.Layer::fail(
    make_raw_js_err("BootErr", "MissingKey", "missing"),
  )
  let fail_layer : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ] = @Effect.unsafe_layer_from_js(fail_layer_raw).decode_upstream()
  let eff : @Effect.Effect[Int32, @Effect.UpstreamError, @Effect.NoEnv] = @Effect.succeed(
    1,
  )
  match eff.provide_layer(fail_layer).run_sync_exit() {
    Failure(Fail(e)) => {
      assert_eq(e.tag(), "BootErr")
      assert_eq(e.reason(), Some("MissingKey"))
      assert_eq(e.message(), "missing")
    }
    _ => abort("expected decoded UpstreamError from Layer")
  }
}

///|
test "Curated enums: Concurrency, LogLevel, BackpressureStrategy round-trip" {
  assert_eq(@Effect.Concurrency::Unbounded.to_string(), "unbounded")
  assert_eq(@Effect.Concurrency::Inherit.to_string(), "inherit")
  assert_eq(@Effect.Concurrency::Bounded(4).to_string(), "4")
  assert_eq(
    @Effect.Concurrency::from_string("unbounded"),
    Some(@Effect.Concurrency::Unbounded),
  )
  assert_eq(
    @Effect.Concurrency::from_string("inherit"),
    Some(@Effect.Concurrency::Inherit),
  )
  assert_eq(
    @Effect.Concurrency::from_string("16"),
    Some(@Effect.Concurrency::Bounded(16)),
  )
  assert_eq(@Effect.Concurrency::from_string("bad"), None)

  assert_eq(@Effect.LogLevel::Info.to_string(), "Info")
  assert_eq(@Effect.LogLevel::None_.to_string(), "None")
  assert_eq(@Effect.LogLevel::from_string("Warn"), Some(@Effect.LogLevel::Warn))
  assert_eq(@Effect.LogLevel::from_string("None"), Some(@Effect.LogLevel::None_))
  assert_eq(@Effect.LogLevel::from_string("nope"), None)

  assert_eq(@Effect.BackpressureStrategy::Dropping.to_string(), "dropping")
  assert_eq(@Effect.BackpressureStrategy::Sliding.to_string(), "sliding")
  assert_eq(@Effect.BackpressureStrategy::Suspend.to_string(), "suspend")
  assert_eq(
    @Effect.BackpressureStrategy::from_string("sliding"),
    Some(@Effect.BackpressureStrategy::Sliding),
  )
  assert_eq(@Effect.BackpressureStrategy::from_string("other"), None)
}

///|
struct TestMinLogLevel(String)

///|
impl @Effect.UpstreamReference for TestMinLogLevel with fn reference_id() {
  "effect/References/MinimumLogLevel"
}

///|
struct TestTracerEnabled(Bool)

///|
impl @Effect.UpstreamReference for TestTracerEnabled with fn reference_id() {
  "effect/References/TracerEnabled"
}

///|
test "UpstreamReference: override-or-none read, provide, and Layer::upstream_reference" {
  let read_level : @Effect.Effect[String?, @Effect.NoError, @Effect.NoEnv] = @Effect.upstream_reference_override().map(fn(
      opt : TestMinLogLevel?,
    ) {
      match opt {
        Some(v) => Some(v.0)
        None => None
      }
    },
  )
  let read_tracer : @Effect.Effect[Bool?, @Effect.NoError, @Effect.NoEnv] = @Effect.upstream_reference_override().map(fn(
      opt : TestTracerEnabled?,
    ) {
      match opt {
        Some(v) => Some(v.0)
        None => None
      }
    },
  )
  let prog : @Effect.Effect[
    (String?, String?, String?, Bool?, Bool?),
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    let before = read_level.bind(g)
    let overridden = read_level
      .provide_upstream_reference(TestMinLogLevel("Warn"))
      .bind(g)
    let via_layer = read_level
      .provide_layer(@Effect.Layer::upstream_reference(TestMinLogLevel("Error")))
      .bind(g)
    let tracer_before = read_tracer.bind(g)
    let tracer_off = read_tracer
      .provide_upstream_reference(TestTracerEnabled(false))
      .bind(g)
    (before, overridden, via_layer, tracer_before, tracer_off)
  })
  assert_eq(
    prog.run_sync(),
    (None, Some("Warn"), Some("Error"), None, Some(false)),
  )
}

///|
suberror UnitDemoErr {
  UnitDemoErr
}

///|
test "Error decoders are idempotent on payload and payload-less MoonBit suberrors" {
  // 1. decode_upstream applied twice preserves original tag/reason/message
  let raw_cookie : @Effect.Effect[Int32, RawJsErr, @Effect.NoEnv] = @Effect.fail(
    make_raw_js_err("CookiesError", "InvalidCookieName", "bad cookie"),
  )
  let once : @Effect.Effect[Int32, @Effect.UpstreamError, @Effect.NoEnv] = @Effect.unsafe_from_js(
    raw_cookie,
  ).decode_upstream()
  let twice = once.decode_upstream()
  match twice.run_sync_exit() {
    Failure(Fail(@Effect.UpstreamError(tag~, reason~, message~))) => {
      assert_eq(tag, "CookiesError")
      assert_eq(reason, Some("InvalidCookieName"))
      assert_eq(message, "bad cookie")
    }
    _ => abort("expected preserved UpstreamError after double decode_upstream")
  }

  // 2. Payload suberror passes through decode_error_or_upstream_raw untouched
  let user_payload : @Effect.Effect[Int32, Error, @Effect.NoEnv] = @Effect.fail(
    DemoDomainErr("keep-me"),
  ).widen()
  let after_raw = user_payload.decode_error_or_upstream_raw(fn(_) { None })
  let r1 = try {
    ignore(after_raw.run_sync())
    "ok"
  } catch {
    DemoDomainErr(m) => "preserved:" + m
    @Effect.UpstreamError(tag~, ..) => "clobbered:" + tag
    _ => "other"
  }
  assert_eq(r1, "preserved:keep-me")

  // 3. Payload-less suberror passes through decode_error_or_upstream_raw untouched
  let user_unit : @Effect.Effect[Int32, Error, @Effect.NoEnv] = @Effect.fail(
    UnitDemoErr,
  ).widen()
  let after_unit = user_unit.decode_error_or_upstream_raw(fn(_) { None })
  let r2 = try {
    ignore(after_unit.run_sync())
    "ok"
  } catch {
    UnitDemoErr => "preserved:unit"
    @Effect.UpstreamError(tag~, ..) => "clobbered:" + tag
    _ => "other"
  }
  assert_eq(r2, "preserved:unit")

  // 4. Raw JS error still dispatches through RawError accessors
  let raw_js_eff : @Effect.Effect[Int32, RawJsErr, @Effect.NoEnv] = @Effect.fail(
    make_raw_js_err("DemoDomainErr", "SubReason", "from-js"),
  )
  let raw_js : @Effect.Effect[Int32, Error, @Effect.NoEnv] = @Effect.unsafe_from_js(
    raw_js_eff,
  ).decode_error_or_upstream_raw(fn(r) {
    if r.tag() == "DemoDomainErr" {
      Some(DemoDomainErr(r.reason_tag().unwrap_or("") + ":" + r.message()))
    } else {
      None
    }
  })
  let r3 = try {
    ignore(raw_js.run_sync())
    "ok"
  } catch {
    DemoDomainErr(m) => m
    _ => "other"
  }
  assert_eq(r3, "SubReason:from-js")
}

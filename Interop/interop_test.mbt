///|
suberror AppError {
  NotFound(String)
  Invalid(Int32)
}

///|
#external
priv type JsAny

///|
fn[T] to_js(value : T) -> JsAny = "%identity"

///|
fn[T] from_js(value : JsAny) -> T = "%identity"

///|
extern "js" fn js_read(value : JsAny, key : String) -> String =
  #| (value, key) => String(value[key])

///|
extern "js" fn js_json(value : JsAny) -> String =
  #| (value) => JSON.stringify(value)

///|
extern "js" fn js_object(tag : String, retry_after : Int32) -> JsAny =
  #| (tag, retryAfter) => ({ _tag: tag, retryAfter })

///|
extern "js" fn js_error(message : String) -> JsAny =
  #| (message) => new Error(message)

///|
#module("node:util")
extern "js" fn js_inspect(value : JsAny) -> String = "inspect"

///|
extern "js" fn js_own_keys(value : JsAny) -> String =
  #| (value) => Object.keys(value).join(",")

///|
extern "js" fn js_is_plain(value : JsAny) -> Bool =
  #| (value) => Object.getPrototypeOf(value) === Object.prototype

///|
#module("effect/Effect")
extern "js" fn js_fail(error : JsAny) -> JsAny = "fail"

///|
/// The real `Effect.catchTag` of the TypeScript library.
#module("effect/Effect")
extern "js" fn js_catch_tag(
  effect : JsAny,
  tag : String,
  f : (JsAny) -> JsAny,
) -> JsAny = "catchTag"

///|
suberror UserError {
  UserNotFound(id~ : Int32)
  UserInvalid(id~ : Int32, reason~ : String)
  Unavailable
}

///|
impl @Interop.TaggedError for UserError with fn error_tag(self) {
  match self {
    UserNotFound(id=_) => @Interop.ErrorTag::new("UserNotFound", fields=["id"])
    UserInvalid(id=_, reason=_) =>
      @Interop.ErrorTag::new("UserInvalid", fields=["id", "reason"])
    Unavailable => @Interop.ErrorTag::new("Unavailable")
  }
}

///|
fn user(id : Int32) -> @Effect.Effect[String, UserError, @Effect.NoEnv] {
  if id == 1 {
    @Effect.succeed("ada")
  } else if id < 0 {
    @Effect.fail(UserInvalid(id~, reason="negative"))
  } else if id == 503 {
    @Effect.fail(Unavailable)
  } else {
    @Effect.fail(UserNotFound(id~))
  }
}

///|
test "tagged: TypeScript sees _tag and named fields on the same object" {
  guard @Interop.tagged(user(7)).run_sync_exit() is Failure(Fail(e)) else {
    abort("expected a failure")
  }
  let seen = to_js(e)
  assert_eq(js_read(seen, "_tag"), "UserNotFound")
  assert_eq(js_read(seen, "id"), "7")
  assert_eq(js_json(seen), "{\"_tag\":\"UserNotFound\",\"id\":7}")
  // Nothing was copied: MoonBit still matches on the value.
  assert_true(e.inner() is UserNotFound(id=7))
  guard @Interop.tagged(user(-2)).run_sync_exit() is Failure(Fail(invalid)) else {
    abort("expected a failure")
  }
  assert_eq(
    js_json(to_js(invalid)),
    "{\"_tag\":\"UserInvalid\",\"id\":-2,\"reason\":\"negative\"}",
  )
  guard @Interop.tagged(user(503)).run_sync_exit() is Failure(Fail(constant)) else {
    abort("expected a failure")
  }
  assert_eq(js_json(to_js(constant)), "{\"_tag\":\"Unavailable\"}")
  assert_true(constant.inner() is Unavailable)
  // console.log / util.inspect show the tagged form; the own keys stay MoonBit's.
  assert_eq(js_inspect(seen), "{ _tag: 'UserNotFound', id: 7 }")
  assert_eq(js_own_keys(seen), "_0")
}

///|
test "tagged_plain: a plain object with own properties, no MoonBit value" {
  guard @Interop.tagged_plain(user(-2)).run_sync_exit() is Failure(Fail(e)) else {
    abort("expected a failure")
  }
  let seen = to_js(e)
  assert_true(js_is_plain(seen))
  assert_eq(js_own_keys(seen), "_tag,id,reason")
  assert_eq(
    js_json(seen),
    "{\"_tag\":\"UserInvalid\",\"id\":-2,\"reason\":\"negative\"}",
  )
  guard @Interop.tagged_plain(user(503)).run_sync_exit()
    is Failure(Fail(constant)) else {
    abort("expected a failure")
  }
  assert_eq(js_own_keys(to_js(constant)), "_tag")
}

///|
suberror Reserved {
  Reserved(then~ : Int32)
}

///|
impl @Interop.TaggedError for Reserved with fn error_tag(_self) {
  @Interop.ErrorTag::new("Reserved", fields=["then"])
}

///|
suberror Positional {
  Positional(value~ : Int32)
}

///|
impl @Interop.TaggedError for Positional with fn error_tag(_self) {
  // "_0" as a getter on the prototype would make every later construction throw.
  @Interop.ErrorTag::new("Positional", fields=["_0"])
}

///|
test "tagged: reserved field names are a defect, and nothing is decorated" {
  let a : @Effect.Effect[Int32, Reserved, @Effect.NoEnv] = @Effect.fail(
    Reserved(then=1),
  )
  assert_true(@Interop.tagged(a).run_sync_exit() is Failure(Die(_)))
  assert_true(@Interop.tagged_plain(a).run_sync_exit() is Failure(Die(_)))
  let b : @Effect.Effect[Int32, Positional, @Effect.NoEnv] = @Effect.fail(
    Positional(value=1),
  )
  assert_true(@Interop.tagged(b).run_sync_exit() is Failure(Die(_)))
  // The constructor still works afterwards.
  assert_true(Positional(value=2) is Positional(value=2))
}

///|
test "tagged: Effect.catchTag of TypeScript recovers a MoonBit suberror" {
  let recovered : @Effect.Effect[
    String,
    @Interop.Tagged[UserError],
    @Effect.NoEnv,
  ] = from_js(
    js_catch_tag(to_js(@Interop.tagged(user(7))), "UserNotFound", fn(e) {
      to_js(
        (
          @Effect.succeed("nobody #" + js_read(e, "id")) :
          @Effect.Effect[String, UserError, @Effect.NoEnv]),
      )
    }),
  )
  assert_true(recovered.run_sync_exit() is Success("nobody #7"))
  // Another tag passes through untouched.
  let other : @Effect.Effect[String, @Interop.Tagged[UserError], @Effect.NoEnv] = from_js(
    js_catch_tag(to_js(@Interop.tagged(user(-1))), "UserNotFound", fn(_) {
      to_js(
        (@Effect.succeed("?") : @Effect.Effect[String, UserError, @Effect.NoEnv]),
      )
    }),
  )
  guard other.run_sync_exit() is Failure(Fail(e)) else {
    abort("expected a failure")
  }
  assert_true(e.inner() is UserInvalid(id=-1, ..))
}

///|
suberror Sloppy {
  Sloppy(code~ : Int32)
}

///|
impl @Interop.TaggedError for Sloppy with fn error_tag(_self) {
  // Two names for one field.
  @Interop.ErrorTag::new("Sloppy", fields=["code", "extra"])
}

///|
test "tagged: a field list that does not fit the constructor is a defect" {
  let e : @Effect.Effect[Int32, Sloppy, @Effect.NoEnv] = @Effect.fail(
    Sloppy(code=1),
  )
  assert_true(@Interop.tagged(e).run_sync_exit() is Failure(Die(_)))
}

///|
/// The failures of a TypeScript API: `RateLimited | RepoDown`, decoded once
/// on the failure path. `raw` keeps the original value.
suberror RepoError {
  RateLimited(retry_after~ : Int32, raw~ : @Interop.JsError)
  RepoDown(raw~ : @Interop.JsError)
}

///|
fn decode_repo_error(e : @Interop.JsError) -> RepoError? {
  match e.tag() {
    Some("RateLimited") =>
      Some(RateLimited(retry_after=e.unsafe_get("retryAfter"), raw=e))
    Some("RepoDown") => Some(RepoDown(raw=e))
    _ => None
  }
}

///|
fn RepoError::raw(self : RepoError) -> @Interop.JsError {
  match self {
    RateLimited(raw~, ..) => raw
    RepoDown(raw~) => raw
  }
}

///|
/// What a binding of a TypeScript method looks like.
fn repo_call(
  failure : JsAny,
) -> @Effect.Effect[Int32, RepoError, @Effect.NoEnv] {
  let raw : @Effect.Effect[Int32, @Interop.JsError, @Effect.NoEnv] = @Effect.unsafe_from_js(
    js_fail(failure),
  )
  raw |> @Interop.decode_error(decode_repo_error)
}

///|
test "decode_error: a TypeScript tagged union is matched exhaustively" {
  let program : @Effect.Effect[String, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let a = repo_call(js_object("RateLimited", 30)).bind_other(g) catch {
      RateLimited(retry_after~, ..) => retry_after
      RepoDown(..) => -1
    }
    let b = repo_call(js_object("RepoDown", 0)).bind_other(g) catch {
      RateLimited(retry_after~, ..) => retry_after
      RepoDown(..) => -1
    }
    // bind_map: adapt the foreign error to the error of the block.
    let c = repo_call(js_object("RateLimited", 5)).bind_map(g, e => {
      match e {
        RateLimited(retry_after~, ..) => Invalid(retry_after)
        RepoDown(..) => NotFound("repo")
      }
    })
    "\{a} \{b} \{c}"
  })
  assert_true(program.run_sync_exit() is Failure(Fail(Invalid(5))))
}

///|
test "decode_error: a value outside the declared union is a defect" {
  assert_true(
    repo_call(js_object("Surprise", 0)).run_sync_exit() is Failure(Die(_)),
  )
  assert_true(repo_call(js_error("boom")).run_sync_exit() is Failure(Die(_)))
}

///|
test "decode_error / encode_error: the original value survives the round trip" {
  let original = js_object("RateLimited", 9)
  let back : @Effect.Effect[Int32, @Interop.JsError, @Effect.NoEnv] = repo_call(
      original,
    )
    |> @Interop.encode_error(RepoError::raw)
  guard back.run_sync_exit() is Failure(Fail(e)) else {
    abort("expected a failure")
  }
  assert_true(e.is_same(from_js(original)))
  assert_eq(e.tag(), Some("RateLimited"))
  assert_eq(e.message(), "{\"_tag\":\"RateLimited\",\"retryAfter\":9}")
}

///|
test "catch_some: recover part of the failures, keep E" {
  fn recover(id : Int32) -> @Effect.Effect[String, UserError, @Effect.NoEnv] {
    user(id).catch_some(e => {
      match e {
        UserNotFound(..) => Some(@Effect.succeed("nobody"))
        _ => None
      }
    })
  }

  assert_eq(recover(1).run_sync(), "ada")
  assert_eq(recover(7).run_sync(), "nobody")
  assert_true(recover(503).run_sync_exit() is Failure(Fail(Unavailable)))
}

///|
extern "js" fn js_nested_reason(
  outer_tag : String,
  reason_tag : String,
  retry_after : Int32,
) -> JsAny =
  #| (outerTag, reasonTag, retryAfter) => ({ _tag: outerTag, reason: { _tag: reasonTag, retryAfter } })

///|
test "Phase 6: Effect::catch_tag, catch_tags, tap_error_tag, catch_reason, unwrap_reason" {
  let seen_tags : Array[String] = []
  let handled = @Interop.tagged(user(7))
    .tap_error_tag("UserNotFound", _ => {
      @Effect.sync(fn() { seen_tags.push("UserNotFound") })
    })
    .catch_tag("UserNotFound", e => {
      match e.inner() {
        UserNotFound(id~) => @Effect.succeed("recovered:\{id}")
        _ => @Effect.succeed("other")
      }
    })
    |> @Interop.untag
  assert_eq(handled.run_sync(), "recovered:7")
  assert_eq(seen_tags, ["UserNotFound"])

  let multi = @Interop.tagged(user(503)).catch_tags([
      ("UserNotFound", _ => @Effect.succeed("nf")),
      ("Unavailable", _ => @Effect.succeed("down")),
    ])
    |> @Interop.untag
  assert_eq(multi.run_sync(), "down")

  // catch_reason, unwrap_reason, JsError::reason_tag, @Effect.reason_tag_of
  let nested : @Interop.JsError = from_js(
    js_nested_reason("AiError", "RateLimit", 15),
  )
  assert_eq(nested.tag(), Some("AiError"))
  assert_eq(nested.reason_tag(), Some("RateLimit"))
  assert_eq(@Effect.reason_tag_of(nested), Some("RateLimit"))
  let nested_eff : @Effect.Effect[String, @Interop.JsError, @Effect.NoEnv] = @Effect.fail(
    nested,
  )
  let by_reason = nested_eff.catch_reason("AiError", "RateLimit", fn(
    r : @Interop.JsError,
  ) {
    let n : Int32 = r.unsafe_get("retryAfter")
    @Effect.succeed("wait:\{n}")
  })
  guard by_reason.run_sync_exit() is Success("wait:15") else {
    abort("expected catch_reason recovery")
  }
  let unwrapped : @Effect.Effect[String, @Interop.JsError, @Effect.NoEnv] = nested_eff.unwrap_reason(
    "AiError",
  )
  guard unwrapped.run_sync_exit() is Failure(Fail(inner_err)) else {
    abort("expected unwrapped reason failure")
  }
  assert_eq(inner_err.tag(), Some("RateLimit"))
  assert_eq(nested.get_string("_tag"), Some("AiError"))
  assert_eq(nested.get_string("retryAfter"), None)
  assert_eq(inner_err.get_int("retryAfter"), Some(15))
  assert_eq(nested.get_int("_tag"), None)
}

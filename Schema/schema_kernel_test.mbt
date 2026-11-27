// Comprehensive runtime tests for the upgraded typed Schema Kernel,
// typed Filter[T], Obj[T] zero-arity builder, HasSchema trait, SchemaWith
// service codecs, ParseOptions / structured issues, recursion, and derived codecs.

///|
fn[T] fails(f : () -> T raise @Schema.SchemaError) -> Bool {
  try {
    let _ = f()
    false
  } catch {
    _ => true
  }
}

///|
fn[T] fail_msg(f : () -> T raise @Schema.SchemaError) -> String {
  try {
    let _ = f()
    ""
  } catch {
    @Schema.SchemaError(message~) => message
  }
}

///|
#derive(Eq, Debug)
struct Email {
  value : String
}

///|
#derive(Eq, Debug)
struct Profile {
  id : Int32
  name : String
  nickname : String?
  bio : String?
  role : String
}

///|
impl @Schema.HasSchema for Profile with fn schema() {
  @Schema.object(fn(o) {
    o.tag("Profile")
    let id = o.req("id", @Schema.int32(), p => p.id)
    let name = o.req("name", @Schema.non_empty_string(), p => p.name)
    let nickname = o.opt("nickname", @Schema.string(), p => p.nickname)
    let bio = o.opt_nullable("bio", @Schema.string(), p => p.bio)
    let role = o.with_default("role", @Schema.string(), fn() { "member" }, p => {
      p.role
    })
    fn() {
      Profile::{
        id: id(),
        name: name(),
        nickname: nickname(),
        bio: bio(),
        role: role(),
      }
    }
  })
}

///|
#derive(Eq, Debug)
struct TreeNode {
  label : String
  children : Array[TreeNode]
}

///|
fn tree_schema() -> @Schema.Schema[TreeNode, @Schema.Wire] {
  @Schema.recursive(fn(self) {
    @Schema.object(identifier="TreeNode", fn(o) {
      let label = o.req("label", @Schema.string(), n => n.label)
      let children = o.with_default(
        "children",
        @Schema.array_of(self),
        fn() { [] },
        n => n.children,
      )
      fn() { TreeNode::{ label: label(), children: children(), } }
    })
  })
}

///|
struct PrefixSvc {
  prefix : String
}

///|
impl @Effect.ServiceTag for PrefixSvc with fn service_id() {
  "test/Schema/PrefixSvc"
}

///|
trait HasPrefixSvc {
  fn prefix_cap(Self) -> @Effect.Provided[PrefixSvc]
}

///|
impl HasPrefixSvc for @Effect.Provided[PrefixSvc] with fn prefix_cap(self) {
  self
}

///|
fn[R : HasPrefixSvc, E] get_prefix_svc() -> @Effect.Effect[PrefixSvc, E, R] {
  @Effect.service(HasPrefixSvc::prefix_cap)
}

///|
test "typed Filter[T]: built-in checks, combinators, custom filter, and for_int" {
  let uuid_s = @Schema.string().check(@Schema.is_uuid())
  assert_eq(
    uuid_s.decode_sync("550e8400-e29b-41d4-a716-446655440000"),
    "550e8400-e29b-41d4-a716-446655440000",
  )
  assert_true(fails(() => uuid_s.decode_sync("not-a-uuid")))

  let username_flt : @Schema.Filter[String] = @Schema.is_min_length(3)
    .and_(@Schema.is_max_length(8))
    .and_(@Schema.is_pattern("^[a-z]+$", message="lowercase letters only"))
  let username_s = @Schema.string().check(username_flt)
  assert_eq(username_s.decode_sync("alice"), "alice")
  assert_true(fails(() => username_s.decode_sync("ab")))
  assert_true(fails(() => username_s.decode_sync("toolongname")))
  assert_true(
    fail_msg(() => username_s.decode_sync("Alice")).contains(
      "lowercase letters only",
    ),
  )

  // Int32 checked via Filter[Double]::for_int() + make_filter_group
  let even_positive = @Schema.make_filter_group(
    [
      @Schema.is_greater_than(0.0).for_int(),
      @Schema.is_less_than(100.0).for_int(),
      @Schema.make_filter(fn(n : Int32) {
        if n % 2 == 0 {
          None
        } else {
          Some("must be even")
        }
      }),
    ],
    description="Positive even int below 100",
  )
  let even_s = @Schema.int32().check(even_positive)
  assert_eq(even_s.decode_sync(42), 42)
  assert_true(fails(() => even_s.decode_sync(0)))
  assert_true(fails(() => even_s.decode_sync(100)))
  assert_true(fail_msg(() => even_s.decode_sync(7)).contains("must be even"))

  // FixedArray[String] implements HasLength and passes JS `.length` check
  let fixed_len : @Schema.Filter[FixedArray[String]] = @Schema.is_min_length(2)
  let fixed_s = @Schema.array(@Schema.string()).check(fixed_len)
  assert_eq(fixed_s.decode_sync(["a", "b"]), ["a", "b"])
  assert_true(fails(() => fixed_s.decode_sync(["only_one"])))
}

///|
test "primitives and built-in transforms: int32 bounds, finite, natural, trim, base64/hex/uri" {
  // int32 enforces 32-bit signed integer bounds
  assert_eq(@Schema.int32().decode_sync(2147483647), 2147483647)
  assert_eq(@Schema.int32().decode_sync(-2147483648), -2147483648)
  let overflow : @Effect.Effect[Int32, @Schema.SchemaError, @Effect.NoEnv] = @Schema.int32().decode_unknown(
    3000000000.0,
  )
  assert_true(overflow.run_sync_exit() is Failure(Fail(_)))

  // finite rejects NaN / Infinity
  assert_eq(@Schema.finite().decode_sync(3.25), 3.25)
  assert_true(fails(() => @Schema.finite().decode_sync(0.0 / 0.0)))

  // natural rejects negatives
  assert_eq(@Schema.natural().decode_sync(0), 0)
  assert_eq(@Schema.natural().decode_sync(5), 5)
  assert_true(fails(() => @Schema.natural().decode_sync(-1)))

  // trim & trimmed_string
  assert_eq(@Schema.trim().decode_sync("  hi  "), "hi")
  assert_eq(@Schema.trimmed_string().decode_sync("clean"), "clean")
  assert_true(fails(() => @Schema.trimmed_string().decode_sync(" dirty ")))

  // string <-> number/int/bit
  assert_eq(@Schema.number_from_string().decode_sync("3.5"), 3.5)
  assert_eq(@Schema.number_from_string().encode_sync(3.5), "3.5")
  assert_eq(@Schema.finite_from_string().decode_sync("42.5"), 42.5)
  assert_true(fails(() => @Schema.finite_from_string().decode_sync("Infinity")))
  assert_eq(@Schema.int_from_string().decode_sync("-12"), -12)
  assert_eq(@Schema.int_from_string().encode_sync(-12), "-12")
  assert_true(fails(() => @Schema.int_from_string().decode_sync("3.14")))
  assert_eq(@Schema.boolean_from_bit().decode_sync(1), true)
  assert_eq(@Schema.boolean_from_bit().decode_sync(0), false)
  assert_eq(@Schema.boolean_from_bit().encode_sync(true), 1)
  assert_true(fails(() => @Schema.boolean_from_bit().decode_sync(2)))

  // base64 / base64url / hex / uri_component / bytes_base64_url
  let b64 = @Schema.string_from_base64()
  assert_eq(b64.decode_sync("aGVsbG8="), "hello")
  assert_eq(b64.encode_sync("hello"), "aGVsbG8=")

  let b64u = @Schema.string_from_base64_url()
  assert_eq(b64u.decode_sync("aGVsbG8"), "hello")

  let hex = @Schema.string_from_hex()
  assert_eq(hex.decode_sync("6869"), "hi")
  assert_eq(hex.encode_sync("hi"), "6869")

  let uri = @Schema.string_from_uri_component()
  assert_eq(uri.decode_sync("hello%20world"), "hello world")
  assert_eq(uri.encode_sync("hello world"), "hello%20world")

  let raw_bytes = Bytes::from_array([b'\xfb', b'\xff', b'\xfe'])
  let bu = @Schema.bytes_base64_url()
  let enc = bu.encode_sync(raw_bytes)
  assert_true(!enc.contains("+") && !enc.contains("/"))
  assert_eq(bu.decode_sync(enc), raw_bytes)

  // never_ rejects everything
  let nev : @Effect.Effect[@Schema.Unknown, @Schema.SchemaError, @Effect.NoEnv] = @Schema.never_().decode_unknown(
    "anything",
  )
  assert_true(nev.run_sync_exit() is Failure(Fail(_)))
}

///|
test "single-pass transform_try, decode_to, encode_to, flip, to_type, to_encoded" {
  let mut decode_calls = 0
  let email_s = @Schema.string().transform_decode_try(
    s => {
      decode_calls += 1
      if !s.contains("@") {
        raise @Schema.SchemaError(message="missing @")
      }
      Email::{ value: s.to_lower(), }
    },
    fn(e) { e.value },
  )
  let parsed = email_s.decode_sync("Ada@Example.COM")
  assert_eq(parsed, Email::{ value: "ada@example.com", })
  assert_eq(decode_calls, 1) // single-pass: never double-parsed!
  assert_eq(email_s.encode_sync(parsed), "ada@example.com")
  assert_true(
    fail_msg(() => email_s.decode_sync("invalid")).contains("missing @"),
  )

  // decode_to chains Enc -> Mid -> T
  let trimmed_int = @Schema.trim().decode_to(@Schema.int_from_string())
  assert_eq(trimmed_int.decode_sync("  42  "), 42)
  assert_eq(trimmed_int.encode_sync(42), "42")

  // flip reverses decode and encode directions
  let int_to_str = @Schema.int_from_string().flip()
  assert_eq(int_to_str.decode_sync(99), "99")
  assert_eq(int_to_str.encode_sync("99"), 99)

  // to_type & to_encoded project the two sides of a codec
  let type_side = @Schema.int_from_string().to_type()
  assert_eq(type_side.decode_sync(7), 7)
  let enc_side = @Schema.int_from_string().to_encoded()
  assert_eq(enc_side.decode_sync("not-even-int"), "not-even-int")

  // decode_to_with with custom fallible bridge
  let doubled = @Schema.int_from_string().decode_to_with(
    @Schema.int32(),
    n => {
      if n < 0 {
        raise @Schema.SchemaError(message="negative disallowed")
      }
      n * 2
    },
    n => {
      if n % 2 != 0 {
        raise @Schema.SchemaError(message="must be even")
      }
      n / 2
    },
  )
  assert_eq(doubled.decode_sync("21"), 42)
  assert_eq(doubled.encode_sync(42), "21")
  assert_true(fails(() => doubled.decode_sync("-1")))
  assert_true(fails(() => doubled.encode_sync(3)))
}

///|
test "SchemaWith: transform_effect, middleware_decoding service discharge, catch_decoding" {
  // Sync fallback
  let safe_int = @Schema.int_from_string().catch_decoding(fn(_) { 0 })
  assert_eq(safe_int.decode_sync("123"), 123)
  assert_eq(safe_int.decode_sync("oops"), 0)

  // Service-requiring transform_effect
  let prefixed : @Schema.SchemaWith[
    String,
    String,
    @Effect.Provided[PrefixSvc],
    @Effect.NoEnv,
  ] = @Schema.string().transform_effect(
    fn(s) {
      @Effect.gen(e => {
        let svc = e.bind(get_prefix_svc())
        svc.prefix + s
      })
    },
    fn(s) { @Effect.succeed(s) },
  )

  // Provide service at decode call-site
  let res = prefixed
    .decode_in("world")
    .provide_one(PrefixSvc::{ prefix: "hello-", })
    .run_sync()
  assert_eq(res, "hello-world")

  // Discharge the service inside the schema via middleware_decoding -> NoEnv!
  let discharged : @Schema.SchemaWith[
    String,
    String,
    @Effect.NoEnv,
    @Effect.NoEnv,
  ] = prefixed.middleware_decoding(fn(sr) {
    sr.provide_one(PrefixSvc::{ prefix: "mw-", })
  })
  assert_eq(discharged.decode_in("ok").run_sync(), "mw-ok")
}

///|
test "Obj[T] builder, HasSchema trait, clean optionalKey JSON Schema, and recursive suspend" {
  // Type-driven decode & encode via HasSchema
  let p1 : Profile = @Schema.decode_json_as_sync(
    "{\"_tag\":\"Profile\",\"id\":1,\"name\":\"Ada\"}",
  )
  assert_eq(p1, Profile::{
    id: 1,
    name: "Ada",
    nickname: None,
    bio: None,
    role: "member",
  })
  let enc1 = @Schema.encode_json_as_sync(p1)
  // `opt` truly omits None keys (no `"nickname"` key in output!)
  assert_true(!enc1.contains("nickname"))
  assert_true(!enc1.contains("bio"))
  assert_true(enc1.contains("\"_tag\":\"Profile\""))

  // `opt_nullable` accepts null as None
  let p2 : Profile = @Schema.decode_json_as_sync(
    "{\"_tag\":\"Profile\",\"id\":2,\"name\":\"Grace\",\"nickname\":\"Amazing\",\"bio\":null,\"role\":\"admin\"}",
  )
  assert_eq(p2.nickname, Some("Amazing"))
  assert_eq(p2.bio, None)
  assert_eq(p2.role, "admin")

  // JSON Schema for `opt` (`optionalKey`) does NOT pollute nickname with `"null"`
  let js = (@Schema.schema_of() : @Schema.Schema[Profile, @Schema.Wire]).to_json_schema()
  assert_true(js.contains("\"nickname\":{\"type\":\"string\"}"))

  // optional_key_field inside struct2 also omits None cleanly
  let pair_s = @Schema.struct2(
    fn(a, b) { (a, b) },
    @Schema.field("a", @Schema.int32(), p => p.0),
    @Schema.optional_key_field("b", @Schema.string(), p => p.1),
  )
  let enc_pair = pair_s.encode_json_sync((10, None))
  assert_eq(enc_pair, "{\"a\":10}")
  assert_eq(pair_s.decode_json_sync(enc_pair), (10, None))

  // Recursive suspend tree: re-entrant decode + encode + $defs in JSON Schema document
  let tree = TreeNode::{
    label: "root",
    children: [
      TreeNode::{
        label: "a",
        children: [TreeNode::{ label: "a1", children: [], }],
      },
      TreeNode::{ label: "b", children: [], },
    ],
  }
  let ts = tree_schema()
  let encoded_tree = ts.encode_json_sync(tree)
  let decoded_tree = ts.decode_json_sync(encoded_tree)
  assert_eq(decoded_tree, tree)
  let doc = ts.to_json_schema_document().stringify()
  assert_true(doc.contains("definitions") && doc.contains("TreeNode"))
}

///|
test "collections, unions, with_decoding_default_key, ParseOptions, decode_issues, Go JSON, equals & format" {
  // NonEmptyArray / UniqueArray / ArrayEnsure
  let nea = @Schema.non_empty_array(@Schema.int32())
  assert_eq(nea.decode_sync([1, 2]), [1, 2])
  assert_true(fails(() => nea.decode_sync([])))

  let ua = @Schema.unique_array(@Schema.string())
  assert_eq(ua.decode_sync(["a", "b"]), ["a", "b"])
  assert_true(fails(() => ua.decode_sync(["a", "a"])))

  let ae = @Schema.array_ensure(@Schema.int32())
  assert_eq(ae.decode_json_sync("7"), [7])
  assert_eq(ae.decode_json_sync("[7,8]"), [7, 8])

  // nullish_or accepts null or undefined
  let no = @Schema.nullish_or(@Schema.string())
  assert_eq(no.decode_json_sync("null"), None)
  assert_eq(no.decode_json_sync("\"ok\""), Some("ok"))

  // General encoding-safe union (`UnionMember` + `UnionMode::AnyOf`)
  let str_or_int = @Schema.union(
    [
      @Schema.union_member(
        @Schema.string().transform(fn(s) { "s:" + s }, fn(s) {
          s.replace(old="s:", new="")
        }),
        fn(s) { s.has_prefix("s:") },
      ),
      @Schema.union_member(
        @Schema.int32().transform(fn(n) { "n:" + n.to_string() }, fn(_) { 5 }),
        fn(s) { s.has_prefix("n:") },
      ),
    ],
    mode=AnyOf,
  )
  assert_eq(str_or_int.decode_json_sync("\"hi\""), "s:hi")
  assert_eq(str_or_int.encode_json_sync("s:hi"), "\"hi\"")
  assert_eq(str_or_int.decode_json_sync("5"), "n:5")
  assert_eq(str_or_int.encode_json_sync("n:5"), "5")

  // ParseOptions: errors=All + on_excess_property=Error + decode_issues
  let strict_s : @Schema.Schema[(Int32, String), @Schema.Wire] = @Schema.object(fn(
      o,
    ) {
      let a = o.req("a", @Schema.int32(), p => p.0)
      let b = o.req("b", @Schema.string(), p => p.1)
      fn() { (a(), b()) }
    },
  )
  let json_strict = @Schema.from_json_string(strict_s)
  let all_issues = json_strict.decode_issues(
    "{\"a\":\"bad\",\"b\":123,\"extra\":true}",
    errors=All,
    on_excess_property=Error,
  )
  assert_true(all_issues.length() >= 3)

  // with_decoding_default_key works on standalone optional-key schemas inside Obj
  let defaulted_s : @Schema.Schema[String, @Schema.Wire] = @Schema.object(fn(
    o,
  ) {
    let label = o.req(
      "label",
      @Schema.string().with_decoding_default_key(fn() { "default-label" }),
      p => p,
    )
    fn() { label() }
  })
  assert_eq(defaulted_s.decode_json_sync("{}"), "default-label")
  assert_eq(defaulted_s.decode_json_sync("{\"label\":\"custom\"}"), "custom")

  // disable_checks skips filter checks
  let checked_s = @Schema.string().check(@Schema.is_min_length(5))
  assert_true(fails(() => checked_s.decode_sync("hi")))
  assert_eq(checked_s.decode_sync("hi", disable_checks=true), "hi")

  // to_codec_go_json tolerates null slices as []
  let go_arr = @Schema.array_of(@Schema.string()).to_codec_go_json()
  assert_eq(go_arr.decode_json_sync("null"), [])

  // equals & format
  assert_true(@Schema.int32().equals(5, 5))
  assert_true(!@Schema.int32().equals(5, 6))
  assert_eq(@Schema.string().format("hello"), "\"hello\"")

  // annotate reflected in JSON Schema
  let annotated = @Schema.string().annotate(
    title="UserId",
    description="Opaque user identifier",
  )
  let ajs = annotated.to_json_schema()
  assert_true(ajs.contains("UserId") && ajs.contains("Opaque user identifier"))
}

///|
#derive(Eq, Debug)
enum FlexVal {
  FInt(Int32)
  FStr(String)
  FPair(Int32, String)
}

///|
#derive(Eq, Debug, ToJson, FromJson)
struct NativeJsonDto {
  code : Int32
  label : String
}

///|
#derive(Eq, Debug)
struct TaggedRecord {
  id : Int32
  tag_label : String
  note : String?
}

///|
test "Pillar 1: declare_type, WireOf[T], and encoding-safe union_guarded" {
  // WireOf[T] phantom-tagged wire round-trip
  let profile_typed = (
    @Schema.schema_of() : @Schema.Schema[Profile, @Schema.Wire]).typed_wire()
  let p = Profile::{
    id: 7,
    name: "Ada",
    nickname: Some("Countess"),
    bio: None,
    role: "admin",
  }
  let wire : @Schema.WireOf[Profile] = profile_typed.encode_sync(p)
  assert_true(wire.to_json().stringify().contains("Countess"))
  assert_eq(profile_typed.decode_sync(wire), p)

  // Encoding-safe non-tagged union_guarded dispatches ALL 3 branches accurately on BOTH decode AND encode!
  let int_branch = @Schema.int32().transform(fn(n) { FInt(n) }, fn(v) {
    match v {
      FInt(n) => n
      _ => abort("unreachable")
    }
  })
  let str_branch = @Schema.string().transform(fn(s) { FStr(s) }, fn(v) {
    match v {
      FStr(s) => s
      _ => abort("unreachable")
    }
  })
  let pair_obj : @Schema.Schema[(Int32, String), @Schema.Wire] = @Schema.object(fn(
      o,
    ) {
      let a = o.req("a", @Schema.int32(), p => p.0)
      let b = o.req("b", @Schema.string(), p => p.1)
      fn() { (a(), b()) }
    },
  )
  let pair_branch = pair_obj.transform(fn(p) { FPair(p.0, p.1) }, fn(v) {
    match v {
      FPair(a, b) => (a, b)
      _ => abort("unreachable")
    }
  })
  let flex_s = @Schema.union_guarded([
    @Schema.union_member(int_branch, fn(v) { v is FInt(_) }),
    @Schema.union_member(str_branch, fn(v) { v is FStr(_) }),
    @Schema.union_member(pair_branch, fn(v) { v is FPair(_, _) }),
  ])
  assert_eq(flex_s.decode_json_sync("42"), FInt(42))
  assert_eq(flex_s.encode_json_sync(FInt(42)), "42")
  assert_eq(flex_s.decode_json_sync("\"hi\""), FStr("hi"))
  assert_eq(flex_s.encode_json_sync(FStr("hi")), "\"hi\"")
  assert_eq(flex_s.decode_json_sync("{\"a\":1,\"b\":\"ok\"}"), FPair(1, "ok"))
  assert_eq(flex_s.encode_json_sync(FPair(1, "ok")), "{\"a\":1,\"b\":\"ok\"}")

  // declare_type root codec (zero-copy Bytes via uint8_array)
  let raw = Bytes::from_array([b'\x01', b'\x02', b'\x03'])
  let u8 = @Schema.uint8_array()
  assert_eq(u8.decode_sync(raw), raw)
  let bad_u8 : @Effect.Effect[Bytes, @Schema.SchemaError, @Effect.NoEnv] = u8.decode_unknown(
    "not-bytes",
  )
  assert_true(bad_u8.run_sync_exit() is Failure(Fail(_)))
}

///|
test "Pillar 2: first-class Getter and Transformation (compose, flip, transform_optional, apply_transformation)" {
  // Getter composition, with_default, omit, transform_optional
  let g1 : @Schema.Getter[String, String, @Effect.NoEnv] = @Schema.Getter::transform(fn(
      s : String,
    ) {
      s.trim().to_owned()
    },
  )
  let g2 : @Schema.Getter[Int32, String, @Effect.NoEnv] = @Schema.Getter::transform(fn(
      s : String,
    ) {
      s.length()
    },
  )
  let g12 = g1.compose(g2)
  assert_eq(g12.run(Some("  hello  ")).run_sync(), Some(5))
  assert_eq(g12.run(None).run_sync(), None)

  let gd : @Schema.Getter[String, String, @Effect.NoEnv] = @Schema.Getter::with_default(fn() {
      "fallback"
    },
  )
  assert_eq(gd.run(None).run_sync(), Some("fallback"))
  assert_eq(gd.run(Some("real")).run_sync(), Some("real"))

  let go : @Schema.Getter[String, String, @Effect.NoEnv] = @Schema.Getter::omit()
  assert_eq(go.run(Some("drop")).run_sync(), None)

  let gopt : @Schema.Getter[String, String, @Effect.NoEnv] = @Schema.Getter::transform_optional(fn(
      o,
    ) {
      match o {
        Some(v) => Some("has:" + v)
        None => Some("missing")
      }
    },
  )
  assert_eq(gopt.run(None).run_sync(), Some("missing"))
  assert_eq(gopt.run(Some("x")).run_sync(), Some("has:x"))

  // First-class Transformation::compose + apply_transformation + flip
  let norm_tr = @Schema.Transformation::trim().compose(
    @Schema.Transformation::to_lower_case(),
  )
  let norm_s = @Schema.string().apply_transformation(norm_tr)
  assert_eq(norm_s.decode_sync("  HeLLo  "), "hello")

  let camel_s = @Schema.string().apply_transformation(
    @Schema.Transformation::snake_to_camel(),
  )
  assert_eq(camel_s.decode_sync("depart_on"), "departOn")

  // Transformation::transform_try + decode_via + flip
  let mul10 : @Schema.Transformation[Int32, Int32, @Effect.NoEnv, @Effect.NoEnv] = @Schema.Transformation::transform_try(
    n => {
      if n < 0 {
        raise @Schema.SchemaError(message="negative")
      }
      n * 10
    },
    n => {
      if n % 10 != 0 {
        raise @Schema.SchemaError(message="not multiple of 10")
      }
      n / 10
    },
  )
  let s_mul = @Schema.int32().decode_via(@Schema.int32(), mul10)
  assert_eq(s_mul.decode_sync(4), 40)
  assert_eq(s_mul.encode_sync(40), 4)
  assert_true(fails(() => s_mul.decode_sync(-1)))
  let s_div = @Schema.int32().decode_via(@Schema.int32(), mul10.flip())
  assert_eq(s_div.decode_sync(40), 4)
  assert_eq(s_div.encode_sync(4), 40)

  // Transformation::transform_effect + decode_via_with (with PrefixSvc!)
  let eff_tr : @Schema.Transformation[
    String,
    String,
    @Effect.Provided[PrefixSvc],
    @Effect.NoEnv,
  ] = @Schema.Transformation::transform_effect(
    fn(s) {
      @Effect.gen(e => {
        let svc = e.bind(get_prefix_svc())
        svc.prefix + s
      })
    },
    fn(s) { @Effect.succeed(s) },
  )
  let eff_s = @Schema.string().decode_via_with(@Schema.string(), eff_tr)
  assert_eq(
    eff_s
    .decode_in("item")
    .provide_one(PrefixSvc::{ prefix: "tr-", })
    .run_sync(),
    "tr-item",
  )
}

///|
test "Pillar 3: ObjWith, SchemaWith containers, Obj metadata, and high-frequency Codecs" {
  // Service-requiring field inside ObjWith!
  let prefixed_field : @Schema.SchemaWith[
    String,
    String,
    @Effect.Provided[PrefixSvc],
    @Effect.NoEnv,
  ] = @Schema.string().transform_effect(
    fn(s) {
      @Effect.gen(e => {
        let svc = e.bind(get_prefix_svc())
        svc.prefix + s
      })
    },
    fn(s) { @Effect.succeed(s) },
  )
  let rec_s : @Schema.SchemaWith[
    TaggedRecord,
    @Schema.Wire,
    @Effect.Provided[PrefixSvc],
    @Effect.NoEnv,
  ] = @Schema.object_with(title="TaggedRecord", fn(o) {
    let id = o.req("id", @Schema.int32(), r => r.id, description="Record id")
    let tag_label = o.req_with("tagLabel", prefixed_field, r => r.tag_label)
    let note = o.opt_with("note", prefixed_field, r => r.note)
    fn() { TaggedRecord::{ id: id(), tag_label: tag_label(), note: note(), } }
  })
  let decoded = rec_s
    .decode_json_in("{\"id\":1,\"tagLabel\":\"alpha\",\"note\":\"beta\"}")
    .provide_one(PrefixSvc::{ prefix: "svc:", })
    .run_sync()
  assert_eq(decoded, TaggedRecord::{
    id: 1,
    tag_label: "svc:alpha",
    note: Some("svc:beta"),
  })

  // SchemaWith::array_of and SchemaWith::nullable
  let arr_decoded = prefixed_field
    .array_of()
    .decode_in(["a", "b"])
    .provide_one(PrefixSvc::{ prefix: "p-", })
    .run_sync()
  assert_eq(arr_decoded, ["p-a", "p-b"])
  let null_decoded = prefixed_field
    .nullable()
    .decode_json_in("null")
    .provide_one(PrefixSvc::{ prefix: "p-", })
    .run_sync()
  assert_eq(null_decoded, None)

  // Obj::req description? and message_missing_key?
  let meta_s : @Schema.Schema[String, @Schema.Wire] = @Schema.object(fn(o) {
    let code = o.req(
      "code",
      @Schema.string(),
      s => s,
      description="IATA airport code",
      message_missing_key="airport code is required",
    )
    fn() { code() }
  })
  assert_true(meta_s.to_json_schema().contains("IATA airport code"))
  assert_true(
    fail_msg(() => meta_s.decode_json_sync("{}")).contains(
      "airport code is required",
    ),
  )

  // High-frequency Codecs: date_from_string, date_from_millis, url_from_string, char, json_object, big_int_from_string, unknown_from_json_string
  let d_s = @Schema.date_from_string()
  let ms = d_s.decode_sync("2026-01-01T00:00:00.000Z")
  assert_eq(d_s.encode_sync(ms), "2026-01-01T00:00:00.000Z")
  assert_true(fails(() => d_s.decode_sync("not-a-date")))
  assert_eq(@Schema.date_from_millis().decode_sync(ms), ms)

  let url_s = @Schema.url_from_string()
  assert_eq(url_s.decode_sync("https://example.com/a"), "https://example.com/a")
  assert_true(fails(() => url_s.decode_sync("not a url")))

  let char_s = @Schema.char()
  assert_eq(char_s.decode_sync("a"), "a")
  assert_true(fails(() => char_s.decode_sync("")))
  assert_true(fails(() => char_s.decode_sync("ab")))

  let jo = @Schema.json_object().decode_json_sync("{\"k\":1}")
  assert_eq(jo.get("k"), Some(Json::number(1.0)))

  assert_eq(
    @Schema.big_int_from_string().decode_sync("9007199254740993"),
    9007199254740993L,
  )
  let unk = @Schema.unknown_from_json_string().decode_sync("{\"ok\":true}")
  assert_eq(
    @Schema.unknown_from_json_string().encode_sync(unk),
    "{\"ok\":true}",
  )

  // Bridge MoonBit native #derive(ToJson, FromJson) directly into Effect Schema!
  let dto_s : @Schema.Schema[NativeJsonDto, @Schema.Unknown] = @Schema.from_json_codec()
  let dto = dto_s.decode_json_sync("{\"code\":200,\"label\":\"ok\"}")
  assert_eq(dto, NativeJsonDto::{ code: 200, label: "ok", })
  assert_eq(dto_s.encode_json_sync(dto), "{\"code\":200,\"label\":\"ok\"}")
  assert_true(fails(() => dto_s.decode_json_sync("{\"code\":\"wrong\"}")))
}

///|
test "Pillar 4: Schema::ast, Schema::to_representation, from_representation, and from_json_schema_document" {
  // AST inspection & round-trip via from_ast
  let s = @Schema.string().annotate(title="Greeting")
  let ast = s.ast()
  assert_eq(ast.tag(), "String")
  assert_true(ast.annotations().stringify().contains("Greeting"))
  let rebuilt = @Schema.from_ast(ast)
  let ok_val : @Effect.Effect[
    @Schema.Unknown,
    @Schema.SchemaError,
    @Effect.NoEnv,
  ] = rebuilt.decode_unknown("hello")
  assert_true(ok_val.run_sync_exit() is Success(_))

  // Lower a struct schema into Representation JSON IR, inspect it, and revive it!
  let user_s : @Schema.Schema[(String, Int32), @Schema.Wire] = @Schema.object(fn(
    o,
  ) {
    let name = o.req("name", @Schema.string(), p => p.0)
    let age = o.req("age", @Schema.int32(), p => p.1)
    fn() { (name(), age()) }
  })
  let rep_json = user_s.to_representation()
  let rep_str = rep_json.stringify()
  assert_true(
    rep_str.contains("\"Objects\"") &&
    rep_str.contains("\"propertySignatures\"") &&
    rep_str.contains("\"age\""),
  )
  let revived = @Schema.from_representation(rep_json)
  assert_true(
    revived.decode_json("{\"name\":\"Ada\",\"age\":30}").run_sync_exit()
    is Success(_),
  )
  assert_true(
    revived.decode_json("{\"name\":\"Ada\",\"age\":3.5}").run_sync_exit()
    is Failure(Fail(_)),
  )

  // Import a raw JSON Schema Draft 2020-12 object directly into a live Effect Schema validator!
  let imported = @Schema.from_json_schema_document({
    "type": "object",
    "properties": { "age": { "type": "integer", "minimum": 18 } },
    "required": ["age"],
  })
  assert_true(
    imported.decode_json("{\"age\":21}").run_sync_exit() is Success(_),
  )
  assert_true(
    imported.decode_json("{\"age\":12}").run_sync_exit() is Failure(Fail(_)),
  )
  assert_true(imported.decode_json("{}").run_sync_exit() is Failure(Fail(_)))
}

///|
test "Review P0 regressions: null_/undefined_/void_, transform to Unit/Option, negative BigInt & Date filters" {
  // P0 #1: null_(), undefined_(), void_() bidirectional
  let n_s = @Schema.null_()
  assert_eq(n_s.decode_json_sync("null"), ())
  assert_eq(n_s.encode_json_sync(()), "null")
  assert_true(fails(() => n_s.decode_json_sync("123")))

  let u_s = @Schema.undefined_()
  assert_eq(u_s.decode_sync(()), ())
  assert_eq(u_s.encode_sync(()), ())
  let v_s = @Schema.void_()
  assert_eq(v_s.decode_sync(()), ())
  assert_eq(v_s.encode_sync(()), ())

  // P0 #1: transform into Option[String] (`None` is JS undefined) and `Unit`
  let opt_str = @Schema.string().transform(
    fn(s) { if s == "" { None } else { Some(s) } },
    fn(o) {
      match o {
        Some(s) => s
        None => ""
      }
    },
  )
  assert_eq(opt_str.decode_sync(""), None)
  assert_eq(opt_str.encode_sync(None), "")
  assert_eq(opt_str.decode_sync("ok"), Some("ok"))
  assert_eq(opt_str.encode_sync(Some("ok")), "ok")

  let to_unit = @Schema.string().transform(fn(_) { () }, fn(_) { "unit" })
  assert_eq(to_unit.decode_sync("anything"), ())
  assert_eq(to_unit.encode_sync(()), "unit")

  // P0 #1: from_json_codec[Int32?]() decodes JSON null -> None (and MoonBit Option JSON `[7]` -> Some(7))!
  let opt_int_codec : @Schema.Schema[Int32?, @Schema.Unknown] = @Schema.from_json_codec()
  assert_eq(opt_int_codec.decode_json_sync("null"), None)
  assert_eq(opt_int_codec.decode_json_sync("[7]"), Some(7))
  assert_eq(opt_int_codec.encode_json_sync(None), "null")

  // P0 #2: negative and positive Int64 with ALL 5 BigInt filters!
  let gt0 = @Schema.int64().check(@Schema.is_greater_than_big_int(0L))
  assert_eq(gt0.decode_sync("5"), 5L)
  assert_true(fails(() => gt0.decode_sync("-5")))
  assert_true(fails(() => gt0.decode_sync("0")))

  let gte0 = @Schema.int64().check(
    @Schema.is_greater_than_or_equal_to_big_int(0L),
  )
  assert_eq(gte0.decode_sync("0"), 0L)
  assert_true(fails(() => gte0.decode_sync("-1")))

  let lt0 = @Schema.int64().check(@Schema.is_less_than_big_int(0L))
  assert_eq(lt0.decode_sync("-5"), -5L)
  assert_true(fails(() => lt0.decode_sync("5")))
  assert_true(fails(() => lt0.decode_sync("0")))

  let lte_neg = @Schema.int64().check(
    @Schema.is_less_than_or_equal_to_big_int(-5L),
  )
  assert_eq(lte_neg.decode_sync("-5"), -5L)
  assert_eq(lte_neg.decode_sync("-100"), -100L)
  assert_true(fails(() => lte_neg.decode_sync("-4")))

  let btw_bi = @Schema.int64().check(
    @Schema.is_between_big_int(minimum=-10L, maximum=-1L),
  )
  assert_eq(btw_bi.decode_sync("-5"), -5L)
  assert_true(fails(() => btw_bi.decode_sync("0")))
  assert_true(fails(() => btw_bi.decode_sync("-11")))

  // P0 #3: Date filters on Double epoch ms (date_from_millis & date_from_string)
  let gt_epoch = @Schema.date_from_millis().check(
    @Schema.is_greater_than_date(0.0),
  )
  assert_eq(gt_epoch.decode_sync(1000.0), 1000.0)
  assert_true(fails(() => gt_epoch.decode_sync(-1000.0)))
  assert_true(fails(() => gt_epoch.decode_sync(0.0)))

  let lt_epoch = @Schema.date_from_millis().check(
    @Schema.is_less_than_date(0.0),
  )
  assert_eq(lt_epoch.decode_sync(-1000.0), -1000.0)
  assert_true(fails(() => lt_epoch.decode_sync(1000.0)))

  let btw_date = @Schema.date_from_string().check(
    @Schema.is_between_date(minimum=0.0, maximum=86400000.0),
  )
  assert_eq(btw_date.decode_sync("1970-01-01T12:00:00.000Z"), 43200000.0)
  assert_true(fails(() => btw_date.decode_sync("2026-01-01T00:00:00.000Z")))
}

///|
test "Review P1/P2 regressions: strict from_representation, middleware multi-path issues, int bounds, char emoji, base64 =, blindspots" {
  // P1 #4: from_representation preserves ALL checks (startingWith, between exclusive, char, length) & rejects unknown revivers!
  let s_prefix = @Schema.string().check(@Schema.is_starting_with("x"))
  let rev_prefix = @Schema.from_representation(s_prefix.to_representation())
  assert_true(rev_prefix.decode_json("\"xyz\"").run_sync_exit() is Success(_))
  assert_true(
    rev_prefix.decode_json("\"abc\"").run_sync_exit() is Failure(Fail(_)),
  )

  let s_ex = @Schema.number().check(
    @Schema.is_between(minimum=0.0, maximum=10.0, exclusive_minimum=true),
  )
  let rev_ex = @Schema.from_representation(s_ex.to_representation())
  assert_true(rev_ex.decode_json("10").run_sync_exit() is Success(_))
  assert_true(rev_ex.decode_json("0").run_sync_exit() is Failure(Fail(_)))

  let s_len = @Schema.string().check(@Schema.is_between_length(1, 2))
  let rev_len = @Schema.from_representation(s_len.to_representation())
  assert_true(rev_len.decode_json("\"ab\"").run_sync_exit() is Success(_))
  assert_true(
    rev_len.decode_json("\"abc\"").run_sync_exit() is Failure(Fail(_)),
  )

  // Unknown filter id raises SchemaError instead of silently dropping checks
  let bad_rep_doc : Json = {
    "representation": {
      "_tag": "String",
      "checks": [
        {
          "_tag": "Filter",
          "representation": { "id": "custom/unknownFilter", "payload": null },
          "aborted": false,
        },
      ],
    },
    "references": {},
  }
  assert_true(fails(() => @Schema.from_representation(bad_rep_doc)))

  // Round 2 P1: to_representation cleanly raises SchemaError on non-representable schemas
  // (custom make_filter / uint8_array), while date_from_millis() serializes & revives cleanly.
  let date_rep = @Schema.date_from_millis().to_representation()
  let rev_date = @Schema.from_representation(date_rep)
  assert_true(rev_date.decode_json("1000").run_sync_exit() is Success(_))
  assert_true(
    rev_date.decode_json("10000000000000000").run_sync_exit()
    is Failure(Fail(_)),
  )
  assert_true(fails(() => @Schema.uint8_array().to_representation()))
  let custom_flt_schema = @Schema.string().check(
    @Schema.make_filter(fn(s) {
      if s.length() > 0 {
        None
      } else {
        Some("empty")
      }
    }),
  )
  assert_true(fails(() => custom_flt_schema.to_representation()))

  // Round 2 P2: object() returning Option[String] (None === JS undefined) & union_member encoding None
  let opt_obj : @Schema.Schema[String?, @Schema.Wire] = @Schema.object(fn(o) {
    let v = o.opt("v", @Schema.string(), x => x)
    fn() { v() }
  })
  assert_eq(opt_obj.decode_json_sync("{}"), None)
  assert_eq(opt_obj.encode_json_sync(None), "{}")
  assert_eq(opt_obj.decode_json_sync("{\"v\":\"hi\"}"), Some("hi"))

  let opt_union : @Schema.Schema[String?, @Schema.Wire] = @Schema.union([
    @Schema.union_member(
      @Schema.null_().transform(fn(_) { (None : String?) }, fn(_) { () }),
      fn(x) { x is None },
    ),
    @Schema.union_member(
      @Schema.string().transform(fn(s) { Some(s) }, fn(o) { o.unwrap_or("") }),
      fn(x) { x is Some(_) },
    ),
  ])
  assert_eq(opt_union.decode_json_sync("null"), None)
  assert_eq(opt_union.encode_json_sync(None), "null")
  assert_eq(opt_union.decode_json_sync("\"ok\""), Some("ok"))
  assert_eq(opt_union.encode_json_sync(Some("ok")), "\"ok\"")

  // Round 3: record_map __proto__ key round-trip & deep nesting RangeError -> SchemaError
  let rm = @Schema.record_map(@Schema.string())
  let proto_map = rm.decode_json_sync("{\"__proto__\":\"x\",\"a\":\"b\"}")
  assert_eq(proto_map.length(), 2)
  assert_eq(proto_map.get("__proto__"), Some("x"))
  let re_enc = rm.encode_json_sync(proto_map)
  let proto_map2 = rm.decode_json_sync(re_enc)
  assert_eq(proto_map2.get("__proto__"), Some("x"))
  assert_eq(proto_map2.get("a"), Some("b"))

  let nested_rm = @Schema.record_map(@Schema.record_map(@Schema.string()))
  let nested_proto = nested_rm.decode_json_sync(
    "{\"__proto__\":{\"polluted\":\"y\"}}",
  )
  let nested_enc = nested_rm.encode_json_sync(nested_proto)
  let nested_back = nested_rm.decode_json_sync(nested_enc)
  assert_eq(
    nested_back.get("__proto__").bind(fn(m) { m.get("polluted") }),
    Some("y"),
  )

  let deep_buf = StringBuilder()
  for _ in 0..<5000 {
    deep_buf.write_char('[')
  }
  deep_buf.write_char('1')
  for _ in 0..<5000 {
    deep_buf.write_char(']')
  }
  assert_true(
    fails(() => @Schema.json().decode_json_sync(deep_buf.to_string())),
  )

  // P1 #7: identity middleware_decoding preserves multi-path structured decode_issues!
  let two_fields : @Schema.Schema[(Int32, String), @Schema.Wire] = @Schema.object(fn(
      o,
    ) {
      let a = o.req("a", @Schema.int32(), p => p.0)
      let b = o.req("b", @Schema.string(), p => p.1)
      fn() { (a(), b()) }
    },
  )
  let mw_schema = two_fields
    .with_services()
    .middleware_decoding(fn(sr) { sr })
    .plain()
  let mw_json = @Schema.from_json_string(mw_schema)
  let mw_issues = mw_json.decode_issues("{\"a\":\"bad\",\"b\":123}", errors=All)
  assert_eq(mw_issues.length(), 2)
  assert_eq(mw_issues[0].path(), ["a"])
  assert_eq(mw_issues[1].path(), ["b"])

  // P1 #8: int() rejects values outside signed 32-bit bounds
  let int_overflow : @Effect.Effect[Int32, @Schema.SchemaError, @Effect.NoEnv] = @Schema.int().decode_unknown(
    3000000000.0,
  )
  assert_true(int_overflow.run_sync_exit() is Failure(Fail(_)))

  // P2: char() matches upstream UTF-16 length 1 (rejects surrogate-pair emoji)
  assert_true(fails(() => @Schema.char().decode_sync("😀")))

  // P2: base64 / base64url reject mid-string `=`
  assert_true(fails(() => @Schema.bytes_base64().decode_sync("AA=A")))
  assert_true(fails(() => @Schema.bytes_base64_url().decode_sync("AA=A")))

  // Blindspots: transform_guarded, transform_try_guarded, catch_*_effect, decode_to_effect, Getter::transform_optional_effect, to_codec_json, annotate_encoded/key, EncodingStrategy::Omit
  let tg = @Schema.string().transform_guarded(
    fn(s) { s.length() },
    fn(n) { n.to_string() },
    fn(_) { true },
  )
  assert_eq(tg.decode_sync("abcd"), 4)

  let ttg = @Schema.string().transform_try_guarded(
    s => {
      if s == "" {
        raise @Schema.SchemaError(message="empty")
      }
      s.length()
    },
    n => n.to_string(),
    fn(_) { true },
  )
  assert_eq(ttg.decode_sync("abc"), 3)
  assert_true(fails(() => ttg.decode_sync("")))

  let catch_eff = @Schema.int_from_string().catch_decoding_effect(fn(_) {
    @Effect.gen(e => {
      let svc = e.bind(get_prefix_svc())
      svc.prefix.length()
    })
  })
  assert_eq(
    catch_eff
    .decode_in("nope")
    .provide_one(PrefixSvc::{ prefix: "12345", })
    .run_sync(),
    5,
  )

  let dec_to_eff : @Schema.SchemaWith[
    String,
    String,
    @Effect.Provided[PrefixSvc],
    @Effect.NoEnv,
  ] = @Schema.string().decode_to_effect(
    @Schema.string(),
    fn(s) {
      @Effect.gen(e => {
        let svc = e.bind(get_prefix_svc())
        svc.prefix + s
      })
    },
    fn(s) { @Effect.succeed(s) },
  )
  assert_eq(
    dec_to_eff
    .decode_in("x")
    .provide_one(PrefixSvc::{ prefix: "d-", })
    .run_sync(),
    "d-x",
  )

  let g_opt_eff : @Schema.Getter[String, String, @Effect.Provided[PrefixSvc]] = @Schema.Getter::transform_optional_effect(fn(
      o,
    ) {
      @Effect.gen(e => {
        let svc = e.bind(get_prefix_svc())
        match o {
          Some(v) => Some(svc.prefix + v)
          None => Some(svc.prefix + "none")
        }
      })
    },
  )
  assert_eq(
    g_opt_eff.run(None).provide_one(PrefixSvc::{ prefix: "g:", }).run_sync(),
    Some("g:none"),
  )

  let cj = @Schema.int32().to_codec_json()
  assert_eq(cj.decode_json_sync("42"), 42)

  let ann_enc = @Schema.int_from_string().annotate_encoded(
    description="Encoded numeric text",
  )
  assert_true(ann_enc.to_json_schema().contains("Encoded numeric text"))

  let omit_s : @Schema.Schema[String, @Schema.Wire] = @Schema.object(fn(o) {
    let k = o.req(
      "k",
      @Schema.string().with_decoding_default_key(
        fn() { "def" },
        encoding_strategy=Omit,
      ),
      x => x,
    )
    fn() { k() }
  })
  assert_eq(omit_s.decode_json_sync("{}"), "def")
  assert_eq(omit_s.encode_json_sync("def"), "{}")
}

///|
test "Schema: any, port, true/false/boolean literals, and duration_from_millis" {
  let a = @Schema.any()
  assert_eq(a.is_valid(@Schema.Unknown::from("anything")), true)
  let p = @Schema.port()
  assert_eq(p.decode_sync(8080), 8080)
  assert_eq(p.is_valid(0), false)
  assert_eq(p.is_valid(65536), false)

  assert_eq(@Schema.true_literals().decode_sync("yes"), "yes")
  assert_eq(@Schema.true_literals().is_valid("false"), false)
  assert_eq(@Schema.false_literals().decode_sync("off"), "off")
  assert_eq(@Schema.false_literals().is_valid("true"), false)

  let bl = @Schema.boolean_literals()
  assert_eq(bl.decode_sync("on"), true)
  assert_eq(bl.decode_sync("0"), false)
  assert_eq(bl.encode_sync(true), "true")
  assert_eq(bl.encode_sync(false), "false")

  let dur_s = @Schema.duration_from_millis()
  let d = dur_s.decode_sync(250.0)
  assert_eq(d.to_millis(), 250.0)
  assert_eq(dur_s.encode_sync(d), 250.0)
  assert_true(dur_s.decode_option(-1.0) is None)
}

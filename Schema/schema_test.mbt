///|
#derive(Eq, Debug)
struct User {
  id : Int32
  name : String
  score : Double?
}

///|
#derive(Eq, Debug)
enum Event {
  Joined(user~ : User)
  Renamed(id~ : Int32, name~ : String)
  Left(id~ : Int32)
  Ping
}

///|
/// Hand-written: `make` first, so the getters' parameter is inferred.
fn user_schema() -> @Schema.Schema[User, @Schema.Wire] {
  @Schema.struct3(
    fn(id, name, score) { User::{ id, name, score, } },
    @Schema.field("id", @Schema.int(), u => u.id),
    @Schema.field("name", @Schema.string(), u => u.name),
    @Schema.optional_field("score", @Schema.number(), u => u.score),
  )
}

///|
fn event_schema() -> @Schema.Schema[Event, @Schema.Wire] {
  @Schema.tagged_union([
    @Schema.variant1(
      "Joined",
      fn(user) { Joined(user~) },
      fn(e) { if e is Joined(user~) { Some(user) } else { None } },
      @Schema.slot("user", user_schema()),
    ),
    @Schema.variant2(
      "Renamed",
      fn(id, name) { Renamed(id~, name~) },
      fn(e) { if e is Renamed(id~, name~) { Some((id, name)) } else { None } },
      @Schema.slot("id", @Schema.int()),
      @Schema.slot("name", @Schema.string()),
    ),
    @Schema.variant1(
      "Left",
      fn(id) { Left(id~) },
      fn(e) { if e is Left(id~) { Some(id) } else { None } },
      @Schema.slot("id", @Schema.int()),
    ),
    @Schema.variant0("Ping", Ping, fn(e) { e is Ping }),
  ])
}

///|
fn[T, Enc] ok(
  e : @Effect.Effect[T, @Schema.SchemaError, @Effect.NoEnv],
  what : Enc,
) -> T {
  ignore(what)
  e.run_sync() catch {
    err => abort("schema: \{err}")
  }
}

///|
test "primitives are the Effect primitives; int is validated" {
  let n : @Effect.Effect[Int32, @Schema.SchemaError, @Effect.NoEnv] = @Schema.int().decode_unknown(
    3.0,
  )
  assert_eq(n.run_sync(), 3)
  let bad : @Effect.Effect[Int32, @Schema.SchemaError, @Effect.NoEnv] = @Schema.int().decode_unknown(
    3.5,
  )
  assert_true(
    bad.run_sync_exit() is Failure(Fail(SchemaError(message~))) &&
    message.contains("integer"),
  )
  let s : @Effect.Effect[String, @Schema.SchemaError, @Effect.NoEnv] = @Schema.string().decode_unknown(
    1,
  )
  assert_true(s.run_sync_exit() is Failure(Fail(_)))
  assert_eq(@Schema.int().to_json_schema().contains("\"integer\""), true)
  assert_eq(@Schema.string().to_json_schema(), "{\"type\":\"string\"}")
  let kind = @Schema.literals(["user", "admin"])
  let k : @Effect.Effect[String, @Schema.SchemaError, @Effect.NoEnv] = kind.decode(
    "guest",
  )
  assert_true(k.run_sync_exit() is Failure(Fail(_)))
}

///|
test "struct: JSON text <-> a MoonBit struct, with a boxed optional field" {
  let users = @Schema.from_json_string(@Schema.array(user_schema()))
  let list = ok(
    users.decode(
      "[{\"id\":1,\"name\":\"Ada\",\"score\":9.5},{\"id\":2,\"name\":\"Grace\"}]",
    ),
    "",
  )
  @debug.assert_eq(list[0], { id: 1, name: "Ada", score: Some(9.5), })
  @debug.assert_eq(list[1], { id: 2, name: "Grace", score: None, })
  // The absent key stays absent.
  assert_eq(
    ok(users.encode(list), ""),
    "[{\"id\":1,\"name\":\"Ada\",\"score\":9.5},{\"id\":2,\"name\":\"Grace\"}]",
  )
  let wrong : @Effect.Effect[
    FixedArray[User],
    @Schema.SchemaError,
    @Effect.NoEnv,
  ] = users.decode("[{\"id\":1.5,\"name\":\"x\"}]")
  assert_true(wrong.run_sync_exit() is Failure(Fail(_)))
  let not_json : @Effect.Effect[
    FixedArray[User],
    @Schema.SchemaError,
    @Effect.NoEnv,
  ] = users.decode("{")
  assert_true(not_json.run_sync_exit() is Failure(Fail(_)))
}

///|
test "enum: a tagged union on the wire, constructors in MoonBit" {
  let events = @Schema.from_json_string(@Schema.array_of(event_schema()))
  let text = "[{\"_tag\":\"Joined\",\"user\":{\"id\":3,\"name\":\"Lin\"}},{\"_tag\":\"Renamed\",\"id\":3,\"name\":\"Lin H.\"},{\"_tag\":\"Left\",\"id\":3},{\"_tag\":\"Ping\"}]"
  let list : Array[Event] = ok(events.decode(text), "")
  @debug.assert_eq(list, [
    Joined(user={ id: 3, name: "Lin", score: None, }),
    Renamed(id=3, name="Lin H."),
    Left(id=3),
    Ping,
  ])
  // Encoding picks the member by constructor, whatever the order of the values.
  list.rev_in_place()
  assert_eq(
    ok(events.encode(list), ""),
    "[{\"_tag\":\"Ping\"},{\"_tag\":\"Left\",\"id\":3},{\"_tag\":\"Renamed\",\"id\":3,\"name\":\"Lin H.\"},{\"_tag\":\"Joined\",\"user\":{\"id\":3,\"name\":\"Lin\"}}]",
  )
  let unknown_tag : @Effect.Effect[
    Array[Event],
    @Schema.SchemaError,
    @Effect.NoEnv,
  ] = events.decode("[{\"_tag\":\"Kicked\",\"id\":1}]")
  assert_true(unknown_tag.run_sync_exit() is Failure(Fail(_)))
}

///|
test "nullable: null on the wire, an option in MoonBit, also for a boxed Double?" {
  let maybe = @Schema.from_json_string(
    @Schema.array(@Schema.nullable(@Schema.number())),
  )
  let xs = ok(maybe.decode("[1.5,null]"), "")
  @debug.assert_eq(xs, [Some(1.5), None])
  assert_eq(ok(maybe.encode(xs), ""), "[1.5,null]")
}

///|
test "json schema: the encoded side of a record" {
  assert_eq(
    user_schema().to_json_schema(),
    "{\"type\":\"object\",\"properties\":{\"id\":{\"type\":\"integer\",\"minimum\":-9007199254740991,\"maximum\":9007199254740991},\"name\":{\"type\":\"string\"},\"score\":{\"anyOf\":[{\"type\":\"number\"},{\"type\":\"string\",\"enum\":[\"Infinity\",\"-Infinity\",\"NaN\"]},{\"type\":\"null\"}]}},\"required\":[\"id\",\"name\"],\"additionalProperties\":true}",
  )
}

///|
suberror AppError {
  Bad(String)
}

///|
test "decode inside a gen block: SchemaError adapted with bind_map" {
  let e : @Effect.Effect[String, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let user = @Schema.from_json_string(user_schema())
      .decode("{\"id\":7,\"name\":\"Mo\"}")
      .bind_map(g, e => Bad(e.to_string()))
    user.name
  })
  assert_eq(e.run_sync(), "Mo")
}

///|
test "refinements, filter, transform, tuple2/tuple3, and record_map" {
  let slug = @Schema.pattern(
    @Schema.max_length(
      @Schema.min_length(@Schema.non_empty(@Schema.string()), 2),
      8,
    ),
    "^[a-z]+$",
  )
  assert_eq(ok(slug.decode("holt"), ""), "holt")
  let bad_slug : @Effect.Effect[String, @Schema.SchemaError, @Effect.NoEnv] = slug.decode(
    "A",
  )
  assert_true(bad_slug.run_sync_exit() is Failure(Fail(_)))

  let pct = @Schema.between(@Schema.positive(@Schema.number()), 1.0, 100.0)
  assert_eq(ok(pct.decode(42.5), 0.0), 42.5)
  let bad_pct : @Effect.Effect[Double, @Schema.SchemaError, @Effect.NoEnv] = pct.decode(
    -1.0,
  )
  assert_true(bad_pct.run_sync_exit() is Failure(Fail(_)))

  let even = @Schema.int_between(@Schema.int(), 2, 20).filter(fn(n) {
    if n % 2 == 0 {
      None
    } else {
      Some("expected even")
    }
  })
  assert_eq(ok(even.decode(8), 0), 8)
  let odd : @Effect.Effect[Int32, @Schema.SchemaError, @Effect.NoEnv] = even.decode(
    7,
  )
  assert_true(odd.run_sync_exit() is Failure(Fail(_)))

  let cents = @Schema.int().transform(fn(n) { n * 100 }, fn(c) { c / 100 })
  assert_eq(ok(cents.decode(3), 0), 300)
  assert_eq(ok(cents.encode(300), 0), 3)

  let pair_json = @Schema.from_json_string(
    @Schema.tuple2(@Schema.string(), @Schema.int()),
  )
  assert_eq(ok(pair_json.decode("[\"port\",8080]"), ""), ("port", 8080))
  assert_eq(ok(pair_json.encode(("port", 8080)), ""), "[\"port\",8080]")

  let map_json = @Schema.from_json_string(@Schema.record_map(@Schema.int()))
  let decoded_map = ok(map_json.decode("{\"a\":1,\"b\":2}"), "")
  assert_eq(decoded_map.get("a"), Some(1))
  assert_eq(decoded_map.get("b"), Some(2))
}

///|
test "json, int64 bounds, bytes_base64, bytes_hex, tuple4, and sync/json helpers" {
  // 1. json(), parse_json, stringify_json
  let raw_json = try @Schema.parse_json("{\"k\":[1,true,null,\"v\"]}") catch {
    err => abort(err.to_string())
  } noraise {
    j => j
  }
  let j_schema = @Schema.json()
  let round_j = try j_schema.decode_json_value_sync(raw_json) catch {
    err => abort(err.to_string())
  } noraise {
    j => j
  }
  assert_eq(round_j, raw_json)
  assert_true(@Schema.stringify_json(round_j, indent=2).contains("\n  \"k\""))

  // 2. int64() including max and min signed 64-bit integers + overflow rejection
  let i64s = @Schema.int64()
  let max_i64 : Int64 = 9223372036854775807L
  let min_i64 : Int64 = -9223372036854775808L
  assert_eq(i64s.decode_sync("9223372036854775807"), max_i64)
  assert_eq(i64s.decode_sync("-9223372036854775808"), min_i64)
  assert_eq(i64s.encode_sync(max_i64), "9223372036854775807")
  assert_eq(i64s.encode_sync(min_i64), "-9223372036854775808")
  assert_eq(i64s.decode_option("9223372036854775808"), None)
  assert_eq(i64s.decode_option("-9223372036854775809"), None)
  assert_eq(i64s.decode_option("not-int64"), None)

  // 3. bytes_base64() & bytes_hex()
  let sample_bytes = b"holt\x00\xff"
  let b64 = @Schema.bytes_base64()
  let encoded_b64 = b64.encode_sync(sample_bytes)
  assert_eq(encoded_b64, "aG9sdAD/")
  assert_eq(b64.decode_sync(encoded_b64), sample_bytes)
  assert_eq(b64.decode_option("%%%invalid%%%"), None)

  let hex = @Schema.bytes_hex()
  let encoded_hex = hex.encode_sync(sample_bytes)
  assert_eq(encoded_hex, "686f6c7400ff")
  assert_eq(hex.decode_sync("686F6C7400FF"), sample_bytes)
  assert_eq(hex.decode_option("abc"), None)

  // 4. tuple4()
  let quad = @Schema.tuple4(
    @Schema.int(),
    @Schema.string(),
    @Schema.bool(),
    @Schema.number(),
  )
  let q_json = quad.encode_json_sync((7, "ok", true, 3.5))
  assert_eq(q_json, "[7,\"ok\",true,3.5]")
  assert_eq(quad.decode_json_sync(q_json), (7, "ok", true, 3.5))

  // 5. decode_json_sync / encode_json_sync / decode_json_value_sync / encode_json_value_sync / is_valid / decode_option
  let us = user_schema()
  let ada : User = { id: 10, name: "Ada", score: Some(4.5), }
  let ada_text = us.encode_json_sync(ada)
  @debug.assert_eq(us.decode_json_sync(ada_text), ada)
  let ada_jv = us.encode_json_value_sync(ada)
  @debug.assert_eq(us.decode_json_value_sync(ada_jv), ada)
  assert_eq(@Schema.int().is_valid(42), true)
  assert_eq(@Schema.int().is_valid(4.2), false)
  assert_eq(@Schema.int().decode_option(42), Some(42))
  assert_eq(@Schema.int().decode_option("nope"), None)

  // 6. tagged_struct0 & tagged_struct2
  let unit_tag = @Schema.tagged_struct0("Ping", Ping)
  assert_eq(unit_tag.encode_json_sync(Ping), "{\"_tag\":\"Ping\"}")
  assert_true(unit_tag.decode_json_sync("{\"_tag\":\"Ping\"}") is Ping)
  let point_tagged = @Schema.tagged_struct2(
    "UserTag",
    fn(id, name) { User::{ id, name, score: None, } },
    @Schema.field("id", @Schema.int(), u => u.id),
    @Schema.field("name", @Schema.string(), u => u.name),
  )
  let pt_json = point_tagged.encode_json_sync({
    id: 3,
    name: "Lin",
    score: None,
  })
  assert_eq(pt_json, "{\"_tag\":\"UserTag\",\"id\":3,\"name\":\"Lin\"}")
  assert_eq(point_tagged.decode_json_sync(pt_json).name, "Lin")
}

///|
enum SampleStage {
  Dev
  Prod
}

///|
struct OptionalComposite {
  tags : Array[String]?
  stage : SampleStage?
}

///|
test "optional_field around array_of and enum_string encodes None cleanly" {
  let stage_s = @Schema.enum_string([("dev", Dev), ("prod", Prod)], fn(s) {
    match s {
      Dev => "dev"
      Prod => "prod"
    }
  })
  let s = @Schema.struct2(
    fn(tags, stage) { OptionalComposite::{ tags, stage } },
    @Schema.optional_field("tags", @Schema.array_of(@Schema.string()), fn(x) {
      x.tags
    }),
    @Schema.optional_field("stage", stage_s, fn(x) { x.stage }),
  )
  let empty = OptionalComposite::{ tags: None, stage: None }
  let encoded_empty = s.encode_json_sync(empty)
  let decoded_empty = s.decode_json_sync(encoded_empty)
  assert_true(decoded_empty.tags is None && decoded_empty.stage is None)

  let full = OptionalComposite::{ tags: Some(["a", "b"]), stage: Some(Prod) }
  let encoded_full = s.encode_json_sync(full)
  let decoded_full = s.decode_json_sync(encoded_full)
  assert_eq(decoded_full.tags, Some(["a", "b"]))
  assert_true(decoded_full.stage is Some(Prod))
}

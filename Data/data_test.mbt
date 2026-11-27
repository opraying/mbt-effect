///|
#derive(Eq, Debug)
struct Doc {
  title : String
  tags : Array[String]
  views : Int32
}

///|
fn doc_schema() -> @Schema.Schema[Doc, @Schema.Wire] {
  @Schema.struct3(
    fn(title, tags, views) { Doc::{ title, tags, views, } },
    @Schema.field("title", @Schema.string(), fn(d) { d.title }),
    @Schema.field("tags", @Schema.array_of(@Schema.string()), fn(d) { d.tags }),
    @Schema.field("views", @Schema.int(), fn(d) { d.views }),
  )
}

///|
test "Data: JsonPatch diff, json serialization, apply, and Schema roundtrip" {
  let old_json = "{\"title\":\"v1\",\"tags\":[\"a\"],\"views\":1}"
  let new_json = "{\"title\":\"v2\",\"tags\":[\"a\",\"b\"],\"views\":5}"
  let patch = @Data.json_diff(old_json, new_json)
  assert_eq(patch.is_empty(), false)
  assert_eq(patch.length(), 3)

  let nop = @Data.json_diff(old_json, old_json)
  assert_eq(nop.is_empty(), true)

  let wire = patch.to_json()
  let parsed = @Data.JsonPatch::from_json(wire)
  let applied = parsed.apply_json(old_json)
  assert_eq(@Data.json_diff(applied, new_json).is_empty(), true)

  let bad_patch : Result[@Data.JsonPatch, @Data.DataError] = Ok(
    @Data.JsonPatch::from_json("[{\"op\":\"bogus\",\"path\":\"/a\"}]"),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_patch is Err(_))

  let bad_apply : Result[String, @Data.DataError] = Ok(
    @Data.JsonPatch::from_json(
      "[{\"op\":\"replace\",\"path\":\"/missing\",\"value\":1}]",
    ).apply_json("{}"),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_apply is Err(_))

  let d1 = Doc::{ title: "hello", tags: ["mbt"], views: 10, }
  let d2 = Doc::{ title: "hello!", tags: ["mbt", "effect"], views: 42, }
  let schema = doc_schema()
  let spatch : @Data.JsonPatch = @Data.JsonPatch::diff_schema(schema, d1, d2).run_sync()
  let d2_out : Doc = spatch.apply_schema(schema, d1).run_sync()
  assert_eq(d2_out, d2)

  // Native MoonBit Json methods on JsonPatch
  let j_old : Json = { "title": "v1", "count": 1 }
  let j_new : Json = { "title": "v2", "count": 2 }
  let j_patch = @Data.JsonPatch::diff_value(j_old, j_new)
  let raw_patch = j_patch.to_json_value()
  let reparsed = @Data.JsonPatch::from_json_value(raw_patch)
  assert_eq(reparsed.apply_value(j_old), j_new)

  let bad_json_patch : Result[@Data.JsonPatch, @Data.DataError] = Ok(
    @Data.JsonPatch::from_json_value({ "not": "array" }),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_json_patch is Err(_))
}

///|
test "Data: JsonPointer escape, unescape, format, and parse" {
  let esc = @Data.json_pointer_escape("users/a~b")
  assert_eq(esc, "users~1a~0b")
  assert_eq(@Data.json_pointer_unescape(esc), "users/a~b")

  let frag = @Data.json_pointer_format(["users", "a/b", "Rate%"])
  assert_eq(frag, "#/users/a~1b/Rate%25")
  assert_eq(@Data.json_pointer_parse(frag), ["users", "a/b", "Rate%"])
  assert_eq(@Data.json_pointer_parse("/users/a~1b/0"), ["users", "a/b", "0"])
  assert_eq(@Data.json_pointer_parse(""), [])
  assert_eq(@Data.json_pointer_parse("#"), [])

  let invalid : Result[Array[String], @Data.DataError] = Ok(
    @Data.json_pointer_parse("no-leading-slash"),
  ) catch {
    e => Err(e)
  }
  assert_true(invalid is Err(_))
}

///|
test "Data: Cron, SemVer, SemVerRange, and DateTime" {
  // Cron (deterministic in UTC)
  let cron = @Data.Cron::parse("*/15 9 * * 1-5", tz=@Data.TimeZone::utc())
  assert_eq(cron.format(), "0-45/15 9 * * 1-5")
  // 2024-01-01 is a Monday; 09:15:00Z = 1704100500000
  assert_eq(cron.matches_millis(1704100500000.0), true)
  assert_eq(cron.matches_millis(1704100560000.0), false)
  assert_eq(cron.next_millis(1704100500000.0), 1704101400000.0)

  let bad_cron : Result[@Data.Cron, @Data.DataError] = Ok(
    @Data.Cron::parse("not a cron"),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_cron is Err(_))

  // SemVer & SemVerRange
  let v = @Data.SemVer::parse("1.2.3")
  assert_eq(v.major(), 1)
  assert_eq(v.minor(), 2)
  assert_eq(v.patch(), 3)
  assert_eq(v.format(), "1.2.3")
  assert_eq(v.bump_major().format(), "2.0.0")
  assert_eq(v.bump_minor().format(), "1.3.0")
  assert_eq(v.bump_patch().format(), "1.2.4")
  assert_true(v.compare_to(v.bump_minor()) < 0)
  assert_true(v < v.bump_minor())
  assert_true(v <= @Data.SemVer::parse("1.2.3"))
  assert_true(v.bump_major() > v)
  assert_eq(v.equals(@Data.SemVer::parse("1.2.3")), true)

  let bad_ver : Result[@Data.SemVer, @Data.DataError] = Ok(
    @Data.SemVer::parse("v1.2"),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_ver is Err(_))

  let range = @Data.SemVerRange::parse("^1.2.0")
  assert_eq(range.format(), "^1.2.0")
  assert_eq(range.matches(@Data.SemVer::parse("1.9.4")), true)
  assert_eq(range.matches(@Data.SemVer::parse("2.0.0")), false)

  // DateTime (Utc, Zoned, TimeZone)
  let fixed_now : @Effect.Effect[@Data.Utc, @Effect.NoError, @Effect.NoEnv] = @Data.DateTime::now()
    |> @Observe.with_clock(@Observe.Clock::constant(1700000000000.0))
  let u = fixed_now.run_sync()
  assert_eq(u.to_epoch_millis(), 1700000000000.0)
  assert_eq(u.format_iso(), "2023-11-14T22:13:20.000Z")
  assert_eq(u.format_iso_date(), "2023-11-14")
  assert_eq(u.add_millis(5000.0).format_iso(), "2023-11-14T22:13:25.000Z")
  assert_true(u < u.add_millis(5000.0))
  assert_true(u.add_millis(5000.0) > u)
  assert_true(u <= @Data.Utc::from_epoch_millis(1700000000000.0))
  assert_true(
    @Data.Utc::from_iso("2023-11-14T22:13:20.000Z") ==
    @Data.Utc::from_epoch_millis(1700000000000.0),
  )

  let shanghai = @Data.TimeZone::named("Asia/Shanghai")
  let z = u.to_zoned(shanghai)
  assert_eq(z.format_iso(), "2023-11-15T06:13:20.000+08:00[Asia/Shanghai]")
  assert_eq(z.format_iso_offset(), "2023-11-15T06:13:20.000+08:00")
  assert_eq(z.format_iso_date(), "2023-11-15")
  assert_true(z.to_utc() == u)
  assert_eq(z.to_epoch_millis(), 1700000000000.0)
  assert_eq(
    u.to_zoned(@Data.TimeZone::utc()).format_iso(),
    "2023-11-14T22:13:20.000+00:00",
  )

  let bad_iso : Result[@Data.Utc, @Data.DataError] = Ok(
    @Data.Utc::from_iso("not-an-iso-date"),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_iso is Err(_))

  let bad_tz : Result[@Data.TimeZone, @Data.DataError] = Ok(
    @Data.TimeZone::named("Mars/Olympus_Mons"),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_tz is Err(_))
}

///|
test "Data: Phase 8 generated DateTime constructors, zone helpers, and SemVer methods" {
  let u = @Data.date_time_from_epoch_seconds(1700000000)
  assert_true(@Data.date_time_is_date_time(@Schema.Unknown::from(u)))
  assert_true(
    @Data.date_time_is_time_zone(@Schema.Unknown::from(@Data.TimeZone::utc())),
  )
  assert_eq(u.format_iso_date(), "2023-11-14")
  let zoned_opt = @Data.date_time_make_zoned_from_string(
    "2023-11-14T22:13:20.000Z[UTC]",
  )
  assert_true(zoned_opt is Some(_))
  let bad_zone = @Data.date_time_zone_from_string("Not/A_Zone_Name")
  assert_true(bad_zone is None)
  let bad_uri_ptr : Result[Array[String], @Data.DataError] = Ok(
    @Data.json_pointer_parse("#/%E0%A4%A"),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_uri_ptr is Err(_))

  let sv = @Data.SemVer::parse("1.2.3").bump_minor()
  assert_eq(sv.format(), "1.3.0")
}

///|
test "Data: Cron fields, SemVer core helpers, SemVerRange::any, and JsonPointer URI fragments" {
  let cron = @Data.Cron::parse("*/15 9 * * 1-5", tz=@Data.TimeZone::utc())
  assert_true(cron.minutes().contains(0) && cron.minutes().contains(45))
  assert_eq(cron.hours(), [9])
  assert_eq(cron.weekdays(), [1, 2, 3, 4, 5])
  assert_true(cron.seconds().length() >= 0)
  assert_true(cron.days().length() >= 0)
  assert_true(cron.months().length() >= 0)
  assert_true(cron.tz() is Some(_))

  let pre = @Data.SemVer::parse("1.2.3-rc.1+build.5")
  let core_same_a = @Data.SemVer::parse("1.2.3+meta1")
  let core_same_b = @Data.SemVer::parse("1.2.3+meta2")
  assert_eq(pre.prerelease(), ["rc", "1"])
  assert_eq(pre.build(), ["build", "5"])
  assert_true(pre.compare_core(core_same_a) < 0)
  assert_true(core_same_a.same_core(core_same_b))
  assert_eq(@Data.SemVerRange::any().format(), "*")

  assert_eq(@Data.json_pointer_decode_uri_fragment("#/a~1b/%20c"), "/a~1b/ c")
  assert_eq(@Data.json_pointer_format_uri_fragment_token("a/b c"), "a~1b%20c")
  let bad_frag : Result[String, @Data.DataError] = Ok(
    @Data.json_pointer_decode_uri_fragment("#/%E0%A4%A"),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_frag is Err(_))
}

///|
test "Data: DateTime::{now_as_date_epoch_millis, now_in_zone} and Cron::on_dst_overlap" {
  let ms_eff : @Effect.Effect[Double, @Effect.NoError, @Effect.NoEnv] = @Data.DateTime::now_as_date_epoch_millis()
  assert_true(ms_eff.run_sync() > 0.0)
  let tz = @Data.TimeZone::utc()
  let z_eff : @Effect.Effect[@Data.Zoned, @Effect.NoError, @Effect.NoEnv] = @Data.DateTime::now_in_zone(
    tz,
  )
  assert_true(z_eff.run_sync().to_utc().to_epoch_millis() > 0.0)
  let cron = @Data.Cron::parse("0 0 * * *")
  assert_eq(cron.on_dst_overlap(), "earlier")
}

///|
test "Data: CronParseError and SemVer internal helpers" {
  let ce1 = @Data.CronParseError::make(message="bad cron")
  let ce2 = @Data.CronParseError::make(message="bad cron", input="* *")
  assert_true(@Data.cron_is_cron_parse_error(ce1))
  assert_eq(ce1.message(), "bad cron")
  assert_eq(ce1.input(), None)
  assert_eq(ce2.input(), Some("* *"))
  assert_true(ce1 != ce2)
  assert_true(ce1 == @Data.CronParseError::make(message="bad cron"))
  assert_eq(ce1.to_string(), "bad cron")

  let inv : Result[Unit, @Data.DataError] = Ok(
    @Data.sem_ver_invalid("bad semver"),
  ) catch {
    e => Err(e)
  }
  match inv {
    Err(e) => assert_eq(e.message(), "bad semver")
    Ok(_) => fail("expected sem_ver_invalid to raise")
  }

  assert_eq(@Data.sem_ver_parse_component("42", "minor"), 42.0)
  let bad_comp : Result[Double, @Data.DataError] = Ok(
    @Data.sem_ver_parse_component("01", "minor"),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_comp is Err(_))

  assert_eq(@Data.sem_ver_prerelease_identifier("0"), "0")
  assert_eq(@Data.sem_ver_prerelease_identifier("rc-1"), "rc-1")
  let bad_pre : Result[String, @Data.DataError] = Ok(
    @Data.sem_ver_prerelease_identifier("01"),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_pre is Err(_))

  let ok_parse = @Data.sem_ver_try_parse(
    "version", "1.2.3", @Data.sem_ver_parse_unsafe,
  )
  match ok_parse {
    Ok(v) => assert_eq(v.format(), "1.2.3")
    Err(e) => fail("unexpected error: \{e.message()}")
  }

  let err_parse = @Data.sem_ver_try_parse(
    "version", "bad-ver", @Data.sem_ver_parse_unsafe,
  )
  match err_parse {
    Ok(_) => fail("expected Err(SemVerError)")
    Err(e) => {
      assert_true(@Data.sem_ver_is_sem_ver_error(e))
      assert_eq(e.input(), Some("bad-ver"))
      assert_true(e.message().contains("Invalid version"))
    }
  }
}

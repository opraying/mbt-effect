///|
#module("effect/DateTime")
extern "js" fn test_dt_make_unsafe(input : @Data.DateTimeInput) -> @Data.Utc = "makeUnsafe"

///|
test "ToDateTimeInput: Utc, Double, String, DateTimeParts all accepted by DateTime.makeUnsafe" {
  let from_ms = test_dt_make_unsafe(
    @Data.DateTimeInput::from(1736944200000.0),
  )
  let from_iso = test_dt_make_unsafe(
    @Data.DateTimeInput::from("2025-01-15T12:30:00.000Z"),
  )
  let from_parts = test_dt_make_unsafe(
    @Data.DateTimeInput::from(
      @Data.DateTimeParts::new(
        year=2025,
        month=1,
        day=15,
        hours=12,
        minutes=30,
        seconds=0,
        millis=0,
      ),
    ),
  )
  let from_utc = test_dt_make_unsafe(@Data.DateTimeInput::from(from_ms))
  let from_i64 = test_dt_make_unsafe(@Data.DateTimeInput::from(1736944200000L))
  let from_neg_i64 = test_dt_make_unsafe(@Data.DateTimeInput::from(-86400000L))
  assert_eq(from_ms.format_iso(), "2025-01-15T12:30:00.000Z")
  assert_eq(from_iso.format_iso(), "2025-01-15T12:30:00.000Z")
  assert_eq(from_parts.format_iso(), "2025-01-15T12:30:00.000Z")
  assert_eq(from_utc.format_iso(), "2025-01-15T12:30:00.000Z")
  assert_eq(from_i64.format_iso(), "2025-01-15T12:30:00.000Z")
  assert_eq(from_neg_i64.format_iso(), "1969-12-31T00:00:00.000Z")
}

///|
test "Utc and Zoned zero-cost upcasts to DateTime expose to_parts_utc" {
  let utc = @Data.date_time_from_epoch_seconds(1736944200.0)
  let p_utc = utc.to_date_time().to_parts_utc()
  assert_eq(p_utc.year(), 2025)
  assert_eq(p_utc.month(), 1)
  assert_eq(p_utc.day(), 15)
  assert_eq(p_utc.hour(), 12)
  assert_eq(p_utc.minute(), 30)

  let p_from_utc = @Data.DateTime::from_utc(utc).to_parts_utc()
  assert_eq(p_from_utc.year(), 2025)
  assert_eq(p_from_utc.month(), 1)
  assert_eq(p_from_utc.day(), 15)

  let zoned = @Data.date_time_make_zoned_unsafe(
    "2025-01-15T12:30:00.000Z",
    time_zone="UTC",
  )
  let p_zoned = zoned.to_date_time().to_parts_utc()
  assert_eq(p_zoned.year(), 2025)
  assert_eq(p_zoned.month(), 1)
  assert_eq(p_zoned.day(), 15)

  let p_from_zoned = @Data.DateTime::from_zoned(zoned).to_parts_utc()
  assert_eq(p_from_zoned.year(), 2025)
  assert_eq(p_from_zoned.month(), 1)
  assert_eq(p_from_zoned.day(), 15)
}

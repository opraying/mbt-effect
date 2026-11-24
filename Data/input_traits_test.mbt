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

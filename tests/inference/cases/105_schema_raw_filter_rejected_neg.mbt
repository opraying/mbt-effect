// expect: error 4014 Mismatch
// Object-only filters like `is_min_properties` return opaque `RawFilter`, NOT
// an unconstrained `Filter[T]`, so attaching them to `Schema[Int32, Int32]` is rejected.

///|
fn case_raw_filter_rejected() -> @Schema.Schema[Int32, Int32] {
  @Schema.int32().check(@Schema.is_min_properties(1))
}

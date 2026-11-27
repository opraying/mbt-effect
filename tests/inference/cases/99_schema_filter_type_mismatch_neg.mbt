// expect: error 4014 Mismatch
// A Filter[String] (is_uuid) cannot be attached to a Schema[Int32, Int32].

///|
fn case_filter_mismatch() -> @Schema.Schema[Int32, Int32] {
  @Schema.int32().check(@Schema.is_uuid())
}

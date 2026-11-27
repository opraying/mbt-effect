// expect: error 4018 HasLength
// MoonBit Array[T] compiles to { buf, len } without JS .length, so is_min_length MUST reject Array[String].

///|
fn case_array_no_has_length() -> @Schema.Schema[
  Array[String],
  FixedArray[String],
] {
  @Schema.array_of(@Schema.string()).check(@Schema.is_min_length(2))
}

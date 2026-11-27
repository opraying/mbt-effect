// Constant exports from `effect/schema/Model`.

///|
fn[T, Enc] model_schema_export(name : String) -> Schema[T, Enc] {
  make(ffi_module_prop("effect/schema/Model", name))
}

///|
fn model_field_export(name : String) -> FieldRaw {
  ffi_module_prop("effect/schema/Model", name).cast()
}

///|
/// Variant field for SQLite booleans represented as `0 | 1` in database variants
/// and `boolean` in JSON variants.
///
/// - **Upstream**: `effect/schema/Model.BooleanSqlite`
pub fn model_boolean_sqlite() -> FieldRaw {
  model_field_export("BooleanSqlite")
}

///|
/// Schema for a `DateTime.Utc` date-only value encoded as a `YYYY-MM-DD` string.
///
/// - **Upstream**: `effect/schema/Model.Date`
pub fn model_date() -> Schema[Unknown, String] {
  model_schema_export("Date")
}

///|
/// Overrideable UTC date-time field encoded as a JavaScript `Date` and defaulted
/// to the current `DateTime.Utc`.
///
/// - **Upstream**: `effect/schema/Model.DateTimeFromDateWithNow`
pub fn model_date_time_from_date_with_now() -> Schema[Unknown, Unknown] {
  model_schema_export("DateTimeFromDateWithNow")
}

///|
/// Overrideable UTC date-time field encoded as milliseconds and defaulted to the
/// current `DateTime.Utc`.
///
/// - **Upstream**: `effect/schema/Model.DateTimeFromNumberWithNow`
pub fn model_date_time_from_number_with_now() -> Schema[Unknown, Double] {
  model_schema_export("DateTimeFromNumberWithNow")
}

///|
/// Variant field for a UTC date-time stored as a string and defaulted to now on insert.
///
/// - **Upstream**: `effect/schema/Model.DateTimeInsert`
pub fn model_date_time_insert() -> FieldRaw {
  model_field_export("DateTimeInsert")
}

///|
/// Variant field for a UTC date-time stored as a JavaScript `Date` in database
/// variants, encoded as a string in JSON, and defaulted on insert.
///
/// - **Upstream**: `effect/schema/Model.DateTimeInsertFromDate`
pub fn model_date_time_insert_from_date() -> FieldRaw {
  model_field_export("DateTimeInsertFromDate")
}

///|
/// Variant field for a UTC date-time stored as epoch milliseconds in database
/// variants and defaulted on insert.
///
/// - **Upstream**: `effect/schema/Model.DateTimeInsertFromNumber`
pub fn model_date_time_insert_from_number() -> FieldRaw {
  model_field_export("DateTimeInsertFromNumber")
}

///|
/// Variant field for a UTC date-time stored as a string and defaulted to now on
/// both inserts and updates.
///
/// - **Upstream**: `effect/schema/Model.DateTimeUpdate`
pub fn model_date_time_update() -> FieldRaw {
  model_field_export("DateTimeUpdate")
}

///|
/// Variant field for a UTC date-time stored as a JavaScript `Date` in database
/// variants, encoded as a string in JSON, and defaulted on inserts and updates.
///
/// - **Upstream**: `effect/schema/Model.DateTimeUpdateFromDate`
pub fn model_date_time_update_from_date() -> FieldRaw {
  model_field_export("DateTimeUpdateFromDate")
}

///|
/// Variant field for a UTC date-time stored as epoch milliseconds in database
/// variants and defaulted on inserts and updates.
///
/// - **Upstream**: `effect/schema/Model.DateTimeUpdateFromNumber`
pub fn model_date_time_update_from_number() -> FieldRaw {
  model_field_export("DateTimeUpdateFromNumber")
}

///|
/// Overrideable UTC date-time field encoded as a string and defaulted to the
/// current `DateTime.Utc`.
///
/// - **Upstream**: `effect/schema/Model.DateTimeWithNow`
pub fn model_date_time_with_now() -> Schema[Unknown, String] {
  model_schema_export("DateTimeWithNow")
}

///|
/// Overrideable UTC date-only field defaulted to the current date.
///
/// - **Upstream**: `effect/schema/Model.DateWithNow`
pub fn model_date_with_now() -> Schema[Unknown, String] {
  model_schema_export("DateWithNow")
}

///|
/// Schema for a `Uint8Array` (`Bytes`) in `effect/schema/Model`.
///
/// - **Upstream**: `effect/schema/Model.Uint8Array`
pub fn model_uint8_array() -> Schema[Bytes, Bytes] {
  model_schema_export("Uint8Array")
}

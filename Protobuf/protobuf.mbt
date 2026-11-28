///|
/// Synchronous wire, descriptor, or message codec failure (`effect/protobuf/*`).
#derive(Eq, Debug)
pub(all) suberror ProtobufError {
  ProtobufError(message~ : String)
}

///|
pub extend ProtobufError with Eq::{equal, not_equal}

///|
pub extend ProtobufError with Debug::{to_repr}

///|
pub impl Show for ProtobufError with fn output(self, logger) {
  let ProtobufError(message~) = self
  logger.write_string(message)
}

///|
pub extend ProtobufError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn ProtobufError::message(self : ProtobufError) -> String {
  let ProtobufError(message~) = self
  message
}

///|
let sample_protobuf_error : ProtobufError = ProtobufError(message="")

///|
/// Full-fidelity decoder from a raw upstream `ProtobufError` into MoonBit
/// `ProtobufError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Protobuf`.
pub fn ProtobufError::from_raw(raw : @Effect.RawError) -> ProtobufError {
  let e = @ffi.js(raw)
  if @ffi.ffi_same_proto(e, @ffi.js(sample_protobuf_error)) {
    e.cast()
  } else {
    ProtobufError(message=@ffi.ffi_error_message(e))
  }
}

///|
/// Construct a `ProtobufError` representing a descriptor resolution error
/// (`effect/protobuf/ProtobufDescriptor.ProtobufDescriptorError`).
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.ProtobufDescriptorError`
pub fn ProtobufError::descriptor(message : String) -> ProtobufError {
  ProtobufError(message~)
}

///|
/// Construct a `ProtobufError` representing a message codec error
/// (`effect/protobuf/ProtobufMessage.ProtobufMessageError`).
///
/// - **Upstream**: `effect/protobuf/ProtobufMessage.ProtobufMessageError`
pub fn ProtobufError::message_error(message : String) -> ProtobufError {
  ProtobufError(message~)
}

///|
/// Construct a `ProtobufError` representing a wire reader error
/// (`effect/protobuf/ProtobufReader.ProtobufReaderError`).
///
/// - **Upstream**: `effect/protobuf/ProtobufReader.ProtobufReaderError`
pub fn ProtobufError::reader_error(message : String) -> ProtobufError {
  ProtobufError(message~)
}

///|
fn[T] unwrap_try(res : @ffi.Js) -> T raise ProtobufError {
  if ffi_pb_ok(res) {
    ffi_pb_val(res).cast()
  } else {
    raise ProtobufError(message=ffi_pb_err(res))
  }
}

///|
fn[T] unwrap_effect_result(res : @ffi.Js) -> T raise ProtobufError {
  if ffi_pb_result_ok(res) {
    ffi_pb_result_val(res).cast()
  } else {
    raise ProtobufError(message=ffi_pb_result_err(res))
  }
}

// ---- WireType -------------------------------------------------------------------

///|
/// Protobuf wire format tag type (`0..5`).
#derive(Eq, Debug)
pub(all) enum WireType {
  Varint
  I64
  Len
  StartGroup
  EndGroup
  I32
}

///|
pub extend WireType with Eq::{equal, not_equal}

///|
pub extend WireType with Debug::{to_repr}

///|
pub impl Show for WireType with fn output(self, logger) {
  let name = match self {
    Varint => "Varint"
    I64 => "I64"
    Len => "Len"
    StartGroup => "StartGroup"
    EndGroup => "EndGroup"
    I32 => "I32"
  }
  logger.write_string(name)
}

///|
pub extend WireType with Show::{to_string, output}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn WireType::to_int(self : WireType) -> Int32 {
  match self {
    Varint => 0
    I64 => 1
    Len => 2
    StartGroup => 3
    EndGroup => 4
    I32 => 5
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn WireType::from_int(code : Int32) -> WireType raise ProtobufError {
  match code {
    0 => Varint
    1 => I64
    2 => Len
    3 => StartGroup
    4 => EndGroup
    5 => I32
    _ => raise ProtobufError(message="Invalid protobuf wire type: \{code}")
  }
}

// ---- Low-Level Wire Writer (`ProtobufWriter`) -----------------------------------

///|
/// Streaming binary writer for the Protobuf wire format (`effect/protobuf/ProtobufWriter`).
#external
pub type ProtobufWriter

///|
/// - **Upstream**: `effect/protobuf/ProtobufWriter.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/protobuf/ProtobufWriter#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/protobuf/ProtobufWriter.ts#L495
pub fn ProtobufWriter::make() -> ProtobufWriter {
  ffi_pb_writer_make().cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::write_tag(
  self : ProtobufWriter,
  field_no : Int32,
  wire_type : WireType,
) -> Unit raise ProtobufError {
  let _ : Unit = unwrap_try(
    ffi_pb_try(fn() {
      ffi_writer_tag(@ffi.js(self), field_no, wire_type.to_int())
    }),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::uint32(self : ProtobufWriter, value : Int32) -> Unit {
  ffi_writer_uint32(@ffi.js(self), value)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::uint32_u(self : ProtobufWriter, value : UInt32) -> Unit {
  ffi_writer_uint32_u(@ffi.js(self), @ffi.ffi_u32_out(value))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::int32(self : ProtobufWriter, value : Int32) -> Unit {
  ffi_writer_int32(@ffi.js(self), value)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::sint32(self : ProtobufWriter, value : Int32) -> Unit {
  ffi_writer_sint32(@ffi.js(self), value)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::fixed32(self : ProtobufWriter, value : Int32) -> Unit {
  ffi_writer_fixed32(@ffi.js(self), value)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::fixed32_u(self : ProtobufWriter, value : UInt32) -> Unit {
  ffi_writer_fixed32_u(@ffi.js(self), @ffi.ffi_u32_out(value))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::sfixed32(self : ProtobufWriter, value : Int32) -> Unit {
  ffi_writer_sfixed32(@ffi.js(self), value)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::int64(self : ProtobufWriter, value : Int64) -> Unit {
  ffi_writer_int64(@ffi.js(self), @ffi.ffi_i64_out(value))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::uint64(self : ProtobufWriter, value : UInt64) -> Unit {
  ffi_writer_uint64(@ffi.js(self), @ffi.js(value))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::sint64(self : ProtobufWriter, value : Int64) -> Unit {
  ffi_writer_sint64(@ffi.js(self), @ffi.ffi_i64_out(value))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::fixed64(self : ProtobufWriter, value : UInt64) -> Unit {
  ffi_writer_fixed64(@ffi.js(self), @ffi.js(value))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::sfixed64(self : ProtobufWriter, value : Int64) -> Unit {
  ffi_writer_sfixed64(@ffi.js(self), @ffi.ffi_i64_out(value))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::int64_str(
  self : ProtobufWriter,
  decimal : String,
) -> Unit raise ProtobufError {
  let _ : Unit = unwrap_try(
    ffi_pb_try(fn() { ffi_writer_int64_str(@ffi.js(self), decimal) }),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::uint64_str(
  self : ProtobufWriter,
  decimal : String,
) -> Unit raise ProtobufError {
  let _ : Unit = unwrap_try(
    ffi_pb_try(fn() { ffi_writer_uint64_str(@ffi.js(self), decimal) }),
  )
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::bool(self : ProtobufWriter, value : Bool) -> Unit {
  ffi_writer_bool(@ffi.js(self), value)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::float(self : ProtobufWriter, value : Double) -> Unit {
  ffi_writer_float(@ffi.js(self), value)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::double(self : ProtobufWriter, value : Double) -> Unit {
  ffi_writer_double(@ffi.js(self), value)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::string(self : ProtobufWriter, value : String) -> Unit {
  ffi_writer_string(@ffi.js(self), value)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::bytes(self : ProtobufWriter, value : Bytes) -> Unit {
  ffi_writer_bytes(@ffi.js(self), value)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::raw(self : ProtobufWriter, value : Bytes) -> Unit {
  ffi_writer_raw(@ffi.js(self), value)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::fork(self : ProtobufWriter) -> Unit {
  ffi_writer_fork(@ffi.js(self))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::join(self : ProtobufWriter) -> Unit raise ProtobufError {
  let _ : Unit = unwrap_try(ffi_pb_try(fn() { ffi_writer_join(@ffi.js(self)) }))
}

///|
/// Return an owned `Bytes` copy of all written bytes and reset `self`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufWriter::finish(
  self : ProtobufWriter,
) -> Bytes raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_writer_finish(@ffi.js(self)) }))
}

// ---- Low-Level Wire Reader (`ProtobufReader`) -----------------------------------

///|
/// Positioned binary reader for the Protobuf wire format (`effect/protobuf/ProtobufReader`).
#external
pub type ProtobufReader

///|
/// - **Upstream**: `effect/protobuf/ProtobufReader.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/protobuf/ProtobufReader#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/protobuf/ProtobufReader.ts#L723
pub fn ProtobufReader::from_bytes(data : Bytes) -> ProtobufReader {
  ffi_pb_reader_make(data).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::pos(self : ProtobufReader) -> Int32 {
  ffi_reader_pos(@ffi.js(self))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::len(self : ProtobufReader) -> Int32 {
  ffi_reader_len(@ffi.js(self))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::is_done(self : ProtobufReader) -> Bool {
  ffi_reader_is_done(@ffi.js(self))
}

///|
/// Read the next `(field_no, wire_type)` tag from `self`.
///
/// - **Upstream**: `effect/protobuf/ProtobufReader.fieldNumber`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/protobuf/ProtobufReader#fieldNumber
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/protobuf/ProtobufReader.ts#L697
pub fn ProtobufReader::read_tag(
  self : ProtobufReader,
) -> (Int32, WireType) raise ProtobufError {
  let raw_tag : Int32 = unwrap_try(
    ffi_pb_try(fn() { ffi_reader_tag(@ffi.js(self)) }),
  )
  let field_no = ffi_pb_field_number(raw_tag)
  let wt = WireType::from_int(ffi_pb_wire_type(raw_tag))
  (field_no, wt)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::uint32(
  self : ProtobufReader,
) -> Int32 raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_uint32(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::uint32_u(
  self : ProtobufReader,
) -> UInt32 raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_uint32_u(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::int32(
  self : ProtobufReader,
) -> Int32 raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_int32(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::sint32(
  self : ProtobufReader,
) -> Int32 raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_sint32(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::fixed32(
  self : ProtobufReader,
) -> Int32 raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_fixed32(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::fixed32_u(
  self : ProtobufReader,
) -> UInt32 raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_fixed32_u(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::sfixed32(
  self : ProtobufReader,
) -> Int32 raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_sfixed32(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::int64(
  self : ProtobufReader,
) -> Int64 raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_int64(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::uint64(
  self : ProtobufReader,
) -> UInt64 raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_uint64(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::sint64(
  self : ProtobufReader,
) -> Int64 raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_sint64(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::fixed64(
  self : ProtobufReader,
) -> UInt64 raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_fixed64(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::sfixed64(
  self : ProtobufReader,
) -> Int64 raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_sfixed64(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::int64_str(
  self : ProtobufReader,
) -> String raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_int64_str(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::uint64_str(
  self : ProtobufReader,
) -> String raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_uint64_str(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::bool(self : ProtobufReader) -> Bool raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_bool(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::float(
  self : ProtobufReader,
) -> Double raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_float(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::double(
  self : ProtobufReader,
) -> Double raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_double(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::string(
  self : ProtobufReader,
) -> String raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_string(@ffi.js(self)) }))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::bytes(
  self : ProtobufReader,
) -> Bytes raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_bytes(@ffi.js(self)) }))
}

///|
/// Read a length-prefixed sub-slice into a bounded child `ProtobufReader`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::delimited(
  self : ProtobufReader,
) -> ProtobufReader raise ProtobufError {
  unwrap_try(ffi_pb_try(fn() { ffi_reader_delimited(@ffi.js(self)) }))
}

///|
/// Skip a field value matching `wire_type`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ProtobufReader::skip_type(
  self : ProtobufReader,
  wire_type : WireType,
) -> Unit raise ProtobufError {
  let _ : Unit = unwrap_try(
    ffi_pb_try(fn() { ffi_reader_skip_type(@ffi.js(self), wire_type.to_int()) }),
  )
}

// ---- Descriptors & High-Level `ProtobufMessage` Codec ---------------------------

///|
/// Protobuf field type codes (`FieldDescriptorProto.Type`).
#derive(Eq, Debug)
pub(all) enum FieldType {
  Double
  Float
  Int64
  UInt64
  Int32
  Fixed64
  Fixed32
  Bool
  String
  Bytes
  UInt32
  SFixed32
  SFixed64
  SInt32
  SInt64
  Message(String)
  Enum(String)
}

///|
pub extend FieldType with Eq::{equal, not_equal}

///|
pub extend FieldType with Debug::{to_repr}

///|
fn FieldType::proto_code_and_ref(self : FieldType) -> (Int32, String?) {
  match self {
    Double => (1, None)
    Float => (2, None)
    Int64 => (3, None)
    UInt64 => (4, None)
    Int32 => (5, None)
    Fixed64 => (6, None)
    Fixed32 => (7, None)
    Bool => (8, None)
    String => (9, None)
    Message(fqn) => (11, Some(fqn))
    Bytes => (12, None)
    UInt32 => (13, None)
    Enum(fqn) => (14, Some(fqn))
    SFixed32 => (15, None)
    SFixed64 => (16, None)
    SInt32 => (17, None)
    SInt64 => (18, None)
  }
}

///|
/// Protobuf field cardinality (`FieldDescriptorProto.Label`).
#derive(Eq, Debug)
pub(all) enum FieldLabel {
  Optional
  Repeated
  Required
}

///|
pub extend FieldLabel with Eq::{equal, not_equal}

///|
pub extend FieldLabel with Debug::{to_repr}

///|
fn FieldLabel::proto_code(self : FieldLabel) -> Int32 {
  match self {
    Optional => 1
    Required => 2
    Repeated => 3
  }
}

///|
/// Declarative field specification for `DescriptorRegistry::from_message_fields`.
#derive(Eq, Debug)
pub(all) struct FieldSpec {
  name : String
  number : Int32
  field_type : FieldType
  label : FieldLabel
}

///|
pub extend FieldSpec with Eq::{equal, not_equal}

///|
pub extend FieldSpec with Debug::{to_repr}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn FieldSpec::optional(
  name : String,
  number : Int32,
  field_type : FieldType,
) -> FieldSpec {
  { name, number, field_type, label: Optional, }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn FieldSpec::repeated(
  name : String,
  number : Int32,
  field_type : FieldType,
) -> FieldSpec {
  { name, number, field_type, label: Repeated, }
}

///|
/// Resolved `.proto` descriptor registry (`effect/protobuf/ProtobufDescriptor.Registry`).
#external
pub type DescriptorRegistry

///|
/// Resolved message descriptor (`effect/protobuf/ProtobufDescriptor.MessageDescriptor`).
#external
pub type MessageDescriptor

///|
/// Build a `DescriptorRegistry` containing a proto3 message with `fields`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/protobuf/ProtobufDescriptor#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/protobuf/ProtobufDescriptor.ts#L476
pub fn DescriptorRegistry::from_message_fields(
  message_name : String,
  fields : ArrayView[FieldSpec],
  package_name? : String,
) -> DescriptorRegistry raise ProtobufError {
  let raw_fields = FixedArray::makei(fields.length(), fn(i) {
    let f = fields[i]
    let (code, ref_name) = f.field_type.proto_code_and_ref()
    ffi_pb_field_proto(f.name, f.number, f.label.proto_code(), code, ref_name)
  })
  let file = ffi_pb_file_proto(
    "\{message_name}.proto",
    package_name,
    message_name,
    raw_fields,
  )
  let files : FixedArray[@ffi.Js] = [file]
  unwrap_effect_result(ffi_pb_desc_make(files))
}

///|
/// Build a `DescriptorRegistry` from JSON-serialized `FileDescriptorProto` or `FileDescriptorProto[]`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/protobuf/ProtobufDescriptor#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/protobuf/ProtobufDescriptor.ts#L476
pub fn DescriptorRegistry::from_file_json(
  files_json : String,
) -> DescriptorRegistry raise ProtobufError {
  let files : FixedArray[@ffi.Js] = unwrap_try(
    ffi_pb_try(fn() { ffi_pb_parse_files_json(files_json) }),
  )
  unwrap_effect_result(ffi_pb_desc_make(files))
}

///|
/// Decode a binary `FileDescriptorSet` (`protoc --descriptor_set_out`) into a `DescriptorRegistry`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.fromFileDescriptorSet`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/protobuf/ProtobufDescriptor#fromFileDescriptorSet
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/protobuf/ProtobufDescriptor.ts#L493
pub fn DescriptorRegistry::from_descriptor_set(
  bytes : Bytes,
) -> DescriptorRegistry raise ProtobufError {
  unwrap_effect_result(ffi_pb_desc_from_set(bytes))
}

///|
/// Look up a `MessageDescriptor` by full or simple name (e.g. `"acme.v1.User"` or `"User"`).
///
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn DescriptorRegistry::message(
  self : DescriptorRegistry,
  type_name : String,
) -> MessageDescriptor raise ProtobufError {
  let raw = ffi_pb_registry_get_message(@ffi.js(self), type_name)
  if @ffi.ffi_is_undefined(raw) {
    raise ProtobufError(
      message="Unknown protobuf message descriptor: \{type_name}",
    )
  }
  raw.cast()
}

///|
/// Opaque handle to a resolved protobuf `ExtensionDescriptor`
/// (`effect/protobuf/ProtobufDescriptor.ExtensionDescriptor`).
#external
pub type ExtensionDescriptor

///|
/// Look up an `ExtensionDescriptor` by full or simple name (e.g. `"acme.v1.priority"` or `"priority"`).
///
/// - **Extension**: MoonBit idiomatic extension descriptor lookup in `opraying/effect/Protobuf`.
pub fn DescriptorRegistry::extension(
  self : DescriptorRegistry,
  type_name : String,
) -> ExtensionDescriptor raise ProtobufError {
  let raw = ffi_pb_registry_get_extension(@ffi.js(self), type_name)
  if @ffi.ffi_is_undefined(raw) {
    raise ProtobufError(
      message="Unknown protobuf extension descriptor: \{type_name}",
    )
  }
  raw.cast()
}

///|
/// Look up an `ExtensionDescriptor` on `extendee` (full message type name) by field `number`.
///
/// - **Extension**: MoonBit idiomatic extension descriptor lookup in `opraying/effect/Protobuf`.
pub fn DescriptorRegistry::find_extension(
  self : DescriptorRegistry,
  extendee : String,
  number : Int32,
) -> ExtensionDescriptor raise ProtobufError {
  let raw = ffi_pb_registry_find_extension(@ffi.js(self), extendee, number)
  if @ffi.ffi_is_undefined(raw) {
    raise ProtobufError(
      message="Unknown protobuf extension #\{number} on \{extendee}",
    )
  }
  raw.cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ExtensionDescriptor::name(self : ExtensionDescriptor) -> String {
  @ffi.ffi_get(@ffi.js(self), "name").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ExtensionDescriptor::type_name(self : ExtensionDescriptor) -> String {
  @ffi.ffi_get(@ffi.js(self), "typeName").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn ExtensionDescriptor::number(self : ExtensionDescriptor) -> Int32 {
  @ffi.ffi_to_int32(ffi_pb_ext_number(@ffi.js(self)))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn MessageDescriptor::name(self : MessageDescriptor) -> String {
  @ffi.ffi_get(@ffi.js(self), "name").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn MessageDescriptor::type_name(self : MessageDescriptor) -> String {
  @ffi.ffi_get(@ffi.js(self), "typeName").cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Protobuf`.
pub fn MessageDescriptor::field_names(
  self : MessageDescriptor,
) -> Array[String] {
  Array::from_fixed_array(ffi_pb_desc_field_names(@ffi.js(self)))
}

///|
/// High-level descriptor-driven binary Protobuf codec (`effect/protobuf/ProtobufMessage`).
#external
pub type ProtobufMessage

///|
/// Synchronously encode a plain `@Schema.Unknown` object using `descriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufMessage.encode`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/protobuf/ProtobufMessage#encode
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/protobuf/ProtobufMessage.ts#L206
pub fn ProtobufMessage::encode_unknown(
  descriptor : MessageDescriptor,
  value : @Schema.Unknown,
  write_unknown_fields~ : Bool = true,
  max_depth? : Int32,
) -> Bytes raise ProtobufError {
  let enc = ffi_pb_msg_encode(
    @ffi.js(descriptor),
    ffi_pb_encode_opts(write_unknown_fields, max_depth),
  )
  unwrap_effect_result(enc(@ffi.js(value)))
}

///|
/// Synchronously decode binary `data` into a plain `@Schema.Unknown` object using `descriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufMessage.decode`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/protobuf/ProtobufMessage#decode
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/protobuf/ProtobufMessage.ts#L159
pub fn ProtobufMessage::decode_unknown(
  descriptor : MessageDescriptor,
  data : Bytes,
  read_unknown_fields~ : Bool = true,
  max_depth? : Int32,
) -> @Schema.Unknown raise ProtobufError {
  let dec = ffi_pb_msg_decode(
    @ffi.js(descriptor),
    ffi_pb_decode_opts(read_unknown_fields, max_depth),
  )
  unwrap_effect_result(dec(data))
}

///|
/// Synchronously read an extension from the unknown fields of a decoded message,
/// returning `None` when the extension is absent (`ProtobufMessage.getExtension`).
///
/// - **Upstream**: `effect/protobuf/ProtobufMessage.getExtension`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/protobuf/ProtobufMessage#getExtension
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/protobuf/ProtobufMessage.ts#L228
pub fn ProtobufMessage::get_extension(
  message : @Schema.Unknown,
  extension : ExtensionDescriptor,
) -> @Schema.Unknown? raise ProtobufError {
  let raw : @ffi.Js = unwrap_effect_result(
    ffi_pb_msg_get_extension(@ffi.js(message), @ffi.js(extension)),
  )
  if @ffi.ffi_is_undefined(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Return a copy of `message` with `extension` set in its unknown fields (or cleared
/// when `value` is `None`) (`ProtobufMessage.setExtension`).
///
/// - **Upstream**: `effect/protobuf/ProtobufMessage.setExtension`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/protobuf/ProtobufMessage#setExtension
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/protobuf/ProtobufMessage.ts#L269
pub fn ProtobufMessage::set_extension(
  message : @Schema.Unknown,
  extension : ExtensionDescriptor,
  value : @Schema.Unknown?,
) -> @Schema.Unknown raise ProtobufError {
  let val_js : @ffi.Js = match value {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  unwrap_effect_result(
    ffi_pb_msg_set_extension(@ffi.js(message), @ffi.js(extension), val_js),
  )
}

///|
/// Synchronously encode a JSON object string into binary Protobuf `Bytes` via `descriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufMessage.encode`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/protobuf/ProtobufMessage#encode
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/protobuf/ProtobufMessage.ts#L206
pub fn ProtobufMessage::encode_json(
  descriptor : MessageDescriptor,
  json_text : String,
  max_depth? : Int32,
) -> Bytes raise ProtobufError {
  let obj : @Schema.Unknown = unwrap_try(
    ffi_pb_try(fn() { ffi_pb_json_parse(json_text) }),
  )
  ProtobufMessage::encode_unknown(descriptor, obj, max_depth?)
}

///|
/// Synchronously decode binary Protobuf `Bytes` into a JSON string via `descriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufMessage.decode`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/protobuf/ProtobufMessage#decode
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/protobuf/ProtobufMessage.ts#L159
pub fn ProtobufMessage::decode_json(
  descriptor : MessageDescriptor,
  data : Bytes,
  max_depth? : Int32,
) -> String raise ProtobufError {
  let obj = ProtobufMessage::decode_unknown(descriptor, data, max_depth?)
  unwrap_try(ffi_pb_try(fn() { ffi_pb_json_stringify(@ffi.js(obj)) }))
}

///|
/// Encode a typed MoonBit value `T` through `schema` and `ProtobufMessage.encode`.
///
/// - **Upstream**: `effect/protobuf/ProtobufMessage.encode`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/protobuf/ProtobufMessage#encode
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/protobuf/ProtobufMessage.ts#L206
pub fn[T, Enc, R] ProtobufMessage::encode_schema(
  descriptor : MessageDescriptor,
  schema : @Schema.Schema[T, Enc],
  value : T,
  max_depth? : Int32,
) -> @Effect.Effect[Bytes, Error, R] {
  @Effect.gen(g => {
    let encoded = schema.encode(value).widen().bind(g)
    try
      ProtobufMessage::encode_unknown(
        descriptor,
        @Schema.Unknown::from(encoded),
        max_depth?,
      )
    catch {
      e => {
        let err : Error = e
        @Effect.fail(err).bind(g)
      }
    } noraise {
      bytes => bytes
    }
  })
}

///|
/// Decode binary Protobuf `Bytes` through `ProtobufMessage.decode` and validate into `T` via `schema`.
///
/// - **Upstream**: `effect/protobuf/ProtobufMessage.decode`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/protobuf/ProtobufMessage#decode
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/protobuf/ProtobufMessage.ts#L159
pub fn[T, Enc, R] ProtobufMessage::decode_schema(
  descriptor : MessageDescriptor,
  schema : @Schema.Schema[T, Enc],
  data : Bytes,
  max_depth? : Int32,
) -> @Effect.Effect[T, Error, R] {
  try ProtobufMessage::decode_unknown(descriptor, data, max_depth?) catch {
    e => {
      let err : Error = e
      @Effect.fail(err)
    }
  } noraise {
    raw => schema.decode_unknown(raw).widen()
  }
}

///|
/// Return the global `Symbol.for` registry key used by upstream Effect
/// to attach raw unknown protobuf bytes onto decoded messages (`ProtobufMessage.unknownFields`).
///
/// - **Upstream**: `effect/protobuf/ProtobufMessage.unknownFields`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/protobuf/ProtobufMessage#unknownFields
pub fn ProtobufMessage::unknown_fields_symbol_key() -> String {
  "effect/protobuf/ProtobufMessage/unknownFields"
}

///|
/// Resolved `.proto` file descriptor (`effect/protobuf/ProtobufDescriptor.FileDescriptor`).
#external
pub type FileDescriptor

///|
/// Return the file name of `self` (e.g. `"google/protobuf/descriptor.proto"`).
///
/// - **Extension**: Accessor on `FileDescriptor` in `opraying/effect/Protobuf`.
pub fn FileDescriptor::name(self : FileDescriptor) -> String {
  ffi_pb_file_desc_name(@ffi.js(self))
}

///|
/// Built-in `google/protobuf/descriptor.proto` `FileDescriptor` (`ProtobufDescriptor.descriptorFile`).
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.descriptorFile`
pub fn descriptor_file() -> FileDescriptor {
  ffi_pb_desc_const("descriptorFile").cast()
}

///|
/// Built-in `google.protobuf.FileDescriptorSet` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FileDescriptorSet`
pub fn file_descriptor_set_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("FileDescriptorSet").cast()
}

///|
/// Built-in `google.protobuf.FileDescriptorProto` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FileDescriptorProto`
pub fn file_descriptor_proto_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("FileDescriptorProto").cast()
}

///|
/// Built-in `google.protobuf.DescriptorProto` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.DescriptorProto`
pub fn descriptor_proto_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("DescriptorProto").cast()
}

///|
/// Built-in `google.protobuf.FieldDescriptorProto` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FieldDescriptorProto`
pub fn field_descriptor_proto_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("FieldDescriptorProto").cast()
}

///|
/// Built-in `google.protobuf.EnumDescriptorProto` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.EnumDescriptorProto`
pub fn enum_descriptor_proto_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("EnumDescriptorProto").cast()
}

///|
/// Built-in `google.protobuf.EnumValueDescriptorProto` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.EnumValueDescriptorProto`
pub fn enum_value_descriptor_proto_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("EnumValueDescriptorProto").cast()
}

///|
/// Built-in `google.protobuf.ServiceDescriptorProto` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.ServiceDescriptorProto`
pub fn service_descriptor_proto_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("ServiceDescriptorProto").cast()
}

///|
/// Built-in `google.protobuf.MethodDescriptorProto` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.MethodDescriptorProto`
pub fn method_descriptor_proto_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("MethodDescriptorProto").cast()
}

///|
/// Built-in `google.protobuf.OneofDescriptorProto` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.OneofDescriptorProto`
pub fn oneof_descriptor_proto_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("OneofDescriptorProto").cast()
}

///|
/// Built-in `google.protobuf.FileOptions` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FileOptions`
pub fn file_options_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("FileOptions").cast()
}

///|
/// Built-in `google.protobuf.MessageOptions` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.MessageOptions`
pub fn message_options_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("MessageOptions").cast()
}

///|
/// Built-in `google.protobuf.FieldOptions` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FieldOptions`
pub fn field_options_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("FieldOptions").cast()
}

///|
/// Built-in `google.protobuf.EnumOptions` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.EnumOptions`
pub fn enum_options_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("EnumOptions").cast()
}

///|
/// Built-in `google.protobuf.DescriptorProto.ExtensionRange` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.DescriptorProto_ExtensionRange`
pub fn descriptor_proto_extension_range_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("DescriptorProto_ExtensionRange").cast()
}

///|
/// Built-in `google.protobuf.DescriptorProto.ReservedRange` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.DescriptorProto_ReservedRange`
pub fn descriptor_proto_reserved_range_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("DescriptorProto_ReservedRange").cast()
}

///|
/// Built-in `google.protobuf.EnumDescriptorProto.EnumReservedRange` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.EnumDescriptorProto_EnumReservedRange`
pub fn enum_descriptor_proto_enum_reserved_range_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("EnumDescriptorProto_EnumReservedRange").cast()
}

///|
/// Built-in `google.protobuf.EnumValueOptions` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.EnumValueOptions`
pub fn enum_value_options_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("EnumValueOptions").cast()
}

///|
/// Built-in `google.protobuf.ExtensionRangeOptions` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.ExtensionRangeOptions`
pub fn extension_range_options_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("ExtensionRangeOptions").cast()
}

///|
/// Built-in `google.protobuf.ExtensionRangeOptions.Declaration` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.ExtensionRangeOptions_Declaration`
pub fn extension_range_options_declaration_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("ExtensionRangeOptions_Declaration").cast()
}

///|
/// Built-in `google.protobuf.FeatureSet` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FeatureSet`
pub fn feature_set_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("FeatureSet").cast()
}

///|
/// Built-in `google.protobuf.FeatureSetDefaults` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FeatureSetDefaults`
pub fn feature_set_defaults_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("FeatureSetDefaults").cast()
}

///|
/// Built-in `google.protobuf.FeatureSetDefaults.FeatureSetEditionDefault` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FeatureSetDefaults_FeatureSetEditionDefault`
pub fn feature_set_defaults_feature_set_edition_default_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("FeatureSetDefaults_FeatureSetEditionDefault").cast()
}

///|
/// Built-in `google.protobuf.FeatureSet.ProtoLimitsFeature` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FeatureSet_ProtoLimitsFeature`
pub fn feature_set_proto_limits_feature_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("FeatureSet_ProtoLimitsFeature").cast()
}

///|
/// Built-in `google.protobuf.FeatureSet.VisibilityFeature` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FeatureSet_VisibilityFeature`
pub fn feature_set_visibility_feature_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("FeatureSet_VisibilityFeature").cast()
}

///|
/// Built-in `google.protobuf.FieldOptions.EditionDefault` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FieldOptions_EditionDefault`
pub fn field_options_edition_default_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("FieldOptions_EditionDefault").cast()
}

///|
/// Built-in `google.protobuf.FieldOptions.FeatureSupport` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FieldOptions_FeatureSupport`
pub fn field_options_feature_support_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("FieldOptions_FeatureSupport").cast()
}

///|
/// Built-in `google.protobuf.GeneratedCodeInfo` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.GeneratedCodeInfo`
pub fn generated_code_info_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("GeneratedCodeInfo").cast()
}

///|
/// Built-in `google.protobuf.GeneratedCodeInfo.Annotation` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.GeneratedCodeInfo_Annotation`
pub fn generated_code_info_annotation_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("GeneratedCodeInfo_Annotation").cast()
}

///|
/// Built-in `google.protobuf.MethodOptions` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.MethodOptions`
pub fn method_options_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("MethodOptions").cast()
}

///|
/// Built-in `google.protobuf.OneofOptions` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.OneofOptions`
pub fn oneof_options_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("OneofOptions").cast()
}

///|
/// Built-in `google.protobuf.ServiceOptions` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.ServiceOptions`
pub fn service_options_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("ServiceOptions").cast()
}

///|
/// Built-in `google.protobuf.SourceCodeInfo` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.SourceCodeInfo`
pub fn source_code_info_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("SourceCodeInfo").cast()
}

///|
/// Built-in `google.protobuf.SourceCodeInfo.Location` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.SourceCodeInfo_Location`
pub fn source_code_info_location_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("SourceCodeInfo_Location").cast()
}

///|
/// Built-in `google.protobuf.UninterpretedOption` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.UninterpretedOption`
pub fn uninterpreted_option_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("UninterpretedOption").cast()
}

///|
/// Built-in `google.protobuf.UninterpretedOption.NamePart` `MessageDescriptor`.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.UninterpretedOption_NamePart`
pub fn uninterpreted_option_name_part_descriptor() -> MessageDescriptor {
  ffi_pb_desc_const("UninterpretedOption_NamePart").cast()
}

///|
fn enum_code_lookup(enum_name : String, key : String) -> Int32? {
  let raw = ffi_pb_enum_code(enum_name, key)
  if @ffi.ffi_is_undefined(raw) {
    None
  } else {
    Some(@ffi.ffi_to_int32(raw))
  }
}

///|
/// Look up a `google.protobuf.Edition` numeric enum code by name (e.g. `"EDITION_PROTO3"` -> `Some(999)`).
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.Edition`
pub fn edition_code(name : String) -> Int32? {
  enum_code_lookup("Edition", name)
}

///|
/// Look up a `FieldDescriptorProto_Label` numeric enum code by name (e.g. `"LABEL_REPEATED"` -> `Some(3)`).
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FieldDescriptorProto_Label`
pub fn field_label_code(name : String) -> Int32? {
  enum_code_lookup("FieldDescriptorProto_Label", name)
}

///|
/// Look up a `FieldDescriptorProto_Type` numeric enum code by name (e.g. `"TYPE_STRING"` -> `Some(9)`).
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FieldDescriptorProto_Type`
pub fn field_type_code(name : String) -> Int32? {
  enum_code_lookup("FieldDescriptorProto_Type", name)
}

///|
/// Look up an `ExtensionRangeOptions_VerificationState` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.ExtensionRangeOptions_VerificationState`
pub fn extension_range_options_verification_state_code(name : String) -> Int32? {
  enum_code_lookup("ExtensionRangeOptions_VerificationState", name)
}

///|
/// Look up a `FeatureSet_EnforceNamingStyle` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FeatureSet_EnforceNamingStyle`
pub fn feature_set_enforce_naming_style_code(name : String) -> Int32? {
  enum_code_lookup("FeatureSet_EnforceNamingStyle", name)
}

///|
/// Look up a `FeatureSet_EnumType` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FeatureSet_EnumType`
pub fn feature_set_enum_type_code(name : String) -> Int32? {
  enum_code_lookup("FeatureSet_EnumType", name)
}

///|
/// Look up a `FeatureSet_FieldPresence` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FeatureSet_FieldPresence`
pub fn feature_set_field_presence_code(name : String) -> Int32? {
  enum_code_lookup("FeatureSet_FieldPresence", name)
}

///|
/// Look up a `FeatureSet_JsonFormat` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FeatureSet_JsonFormat`
pub fn feature_set_json_format_code(name : String) -> Int32? {
  enum_code_lookup("FeatureSet_JsonFormat", name)
}

///|
/// Look up a `FeatureSet_MessageEncoding` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FeatureSet_MessageEncoding`
pub fn feature_set_message_encoding_code(name : String) -> Int32? {
  enum_code_lookup("FeatureSet_MessageEncoding", name)
}

///|
/// Look up a `FeatureSet_ProtoLimitsFeature_EnforceProtoLimits` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FeatureSet_ProtoLimitsFeature_EnforceProtoLimits`
pub fn feature_set_proto_limits_feature_enforce_proto_limits_code(
  name : String,
) -> Int32? {
  enum_code_lookup("FeatureSet_ProtoLimitsFeature_EnforceProtoLimits", name)
}

///|
/// Look up a `FeatureSet_RepeatedFieldEncoding` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FeatureSet_RepeatedFieldEncoding`
pub fn feature_set_repeated_field_encoding_code(name : String) -> Int32? {
  enum_code_lookup("FeatureSet_RepeatedFieldEncoding", name)
}

///|
/// Look up a `FeatureSet_Utf8Validation` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FeatureSet_Utf8Validation`
pub fn feature_set_utf8_validation_code(name : String) -> Int32? {
  enum_code_lookup("FeatureSet_Utf8Validation", name)
}

///|
/// Look up a `FeatureSet_VisibilityFeature_DefaultSymbolVisibility` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FeatureSet_VisibilityFeature_DefaultSymbolVisibility`
pub fn feature_set_visibility_feature_default_symbol_visibility_code(
  name : String,
) -> Int32? {
  enum_code_lookup("FeatureSet_VisibilityFeature_DefaultSymbolVisibility", name)
}

///|
/// Look up a `FieldOptions_CType` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FieldOptions_CType`
pub fn field_options_c_type_code(name : String) -> Int32? {
  enum_code_lookup("FieldOptions_CType", name)
}

///|
/// Look up a `FieldOptions_JSType` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FieldOptions_JSType`
pub fn field_options_js_type_code(name : String) -> Int32? {
  enum_code_lookup("FieldOptions_JSType", name)
}

///|
/// Look up a `FieldOptions_OptionRetention` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FieldOptions_OptionRetention`
pub fn field_options_option_retention_code(name : String) -> Int32? {
  enum_code_lookup("FieldOptions_OptionRetention", name)
}

///|
/// Look up a `FieldOptions_OptionTargetType` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FieldOptions_OptionTargetType`
pub fn field_options_option_target_type_code(name : String) -> Int32? {
  enum_code_lookup("FieldOptions_OptionTargetType", name)
}

///|
/// Look up a `FileOptions_OptimizeMode` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.FileOptions_OptimizeMode`
pub fn file_options_optimize_mode_code(name : String) -> Int32? {
  enum_code_lookup("FileOptions_OptimizeMode", name)
}

///|
/// Look up a `GeneratedCodeInfo_Annotation_Semantic` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.GeneratedCodeInfo_Annotation_Semantic`
pub fn generated_code_info_annotation_semantic_code(name : String) -> Int32? {
  enum_code_lookup("GeneratedCodeInfo_Annotation_Semantic", name)
}

///|
/// Look up a `MethodOptions_IdempotencyLevel` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.MethodOptions_IdempotencyLevel`
pub fn method_options_idempotency_level_code(name : String) -> Int32? {
  enum_code_lookup("MethodOptions_IdempotencyLevel", name)
}

///|
/// Look up a `SymbolVisibility` numeric enum code by name.
///
/// - **Upstream**: `effect/protobuf/ProtobufDescriptor.SymbolVisibility`
pub fn symbol_visibility_code(name : String) -> Int32? {
  enum_code_lookup("SymbolVisibility", name)
}

// ---- ProtobufWriter & ProtobufReader --------------------------------------------

///|
#module("effect/protobuf/ProtobufWriter")
extern "js" fn ffi_pb_writer_make() -> @ffi.Js = "make"

///|
#module("effect/protobuf/ProtobufReader")
extern "js" fn ffi_pb_reader_make(data : Bytes) -> @ffi.Js = "make"

///|
#module("effect/protobuf/ProtobufReader")
extern "js" fn ffi_pb_field_number(tag : Int32) -> Int32 = "fieldNumber"

///|
#module("effect/protobuf/ProtobufReader")
extern "js" fn ffi_pb_wire_type(tag : Int32) -> Int32 = "wireType"

///|
extern "js" fn ffi_pb_try(thunk : () -> @ffi.Js) -> @ffi.Js =
  #| (thunk) => {
  #|   try { return { ok: true, value: thunk() } }
  #|   catch (e) {
  #|     let msg;
  #|     if (e && typeof e.message === "string") msg = e.message;
  #|     else {
  #|       try { msg = String(e); }
  #|       catch { msg = Object.prototype.toString.call(e); }
  #|     }
  #|     return { ok: false, error: msg };
  #|   }
  #| }

///|
extern "js" fn ffi_pb_ok(res : @ffi.Js) -> Bool =
  #| (res) => res.ok === true

///|
extern "js" fn ffi_pb_val(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.value

///|
extern "js" fn ffi_pb_err(res : @ffi.Js) -> String =
  #| (res) => res.error

///|
extern "js" fn ffi_writer_tag(
  writer : @ffi.Js,
  field_no : Int32,
  wire_code : Int32,
) -> @ffi.Js =
  #| (writer, fieldNo, wireCode) => { writer.tag(fieldNo, wireCode); return undefined }

///|
extern "js" fn ffi_writer_uint32(writer : @ffi.Js, v : Int32) -> Unit =
  #| (writer, v) => { writer.uint32(v) }

///|
extern "js" fn ffi_writer_uint32_u(writer : @ffi.Js, v : @ffi.Js) -> Unit =
  #| (writer, v) => { writer.uint32(v) }

///|
extern "js" fn ffi_writer_int32(writer : @ffi.Js, v : Int32) -> Unit =
  #| (writer, v) => { writer.int32(v) }

///|
extern "js" fn ffi_writer_sint32(writer : @ffi.Js, v : Int32) -> Unit =
  #| (writer, v) => { writer.sint32(v) }

///|
extern "js" fn ffi_writer_fixed32(writer : @ffi.Js, v : Int32) -> Unit =
  #| (writer, v) => { writer.fixed32(v) }

///|
extern "js" fn ffi_writer_fixed32_u(writer : @ffi.Js, v : @ffi.Js) -> Unit =
  #| (writer, v) => { writer.fixed32(v) }

///|
extern "js" fn ffi_writer_sfixed32(writer : @ffi.Js, v : Int32) -> Unit =
  #| (writer, v) => { writer.sfixed32(v) }

///|
extern "js" fn ffi_writer_int64(writer : @ffi.Js, v : @ffi.Js) -> Unit =
  #| (writer, v) => { writer.int64(v) }

///|
extern "js" fn ffi_writer_uint64(writer : @ffi.Js, v : @ffi.Js) -> Unit =
  #| (writer, v) => { writer.uint64(BigInt.asUintN(64, v)) }

///|
extern "js" fn ffi_writer_sint64(writer : @ffi.Js, v : @ffi.Js) -> Unit =
  #| (writer, v) => { writer.sint64(v) }

///|
extern "js" fn ffi_writer_fixed64(writer : @ffi.Js, v : @ffi.Js) -> Unit =
  #| (writer, v) => { writer.fixed64(BigInt.asUintN(64, v)) }

///|
extern "js" fn ffi_writer_sfixed64(writer : @ffi.Js, v : @ffi.Js) -> Unit =
  #| (writer, v) => { writer.sfixed64(v) }

///|
extern "js" fn ffi_writer_int64_str(writer : @ffi.Js, dec : String) -> @ffi.Js =
  #| (writer, dec) => { writer.int64(dec); return undefined }

///|
extern "js" fn ffi_writer_uint64_str(writer : @ffi.Js, dec : String) -> @ffi.Js =
  #| (writer, dec) => { writer.uint64(dec); return undefined }

///|
extern "js" fn ffi_writer_bool(writer : @ffi.Js, v : Bool) -> Unit =
  #| (writer, v) => { writer.bool(v) }

///|
extern "js" fn ffi_writer_float(writer : @ffi.Js, v : Double) -> Unit =
  #| (writer, v) => { writer.float(v) }

///|
extern "js" fn ffi_writer_double(writer : @ffi.Js, v : Double) -> Unit =
  #| (writer, v) => { writer.double(v) }

///|
extern "js" fn ffi_writer_string(writer : @ffi.Js, v : String) -> Unit =
  #| (writer, v) => { writer.string(v) }

///|
extern "js" fn ffi_writer_bytes(writer : @ffi.Js, v : Bytes) -> Unit =
  #| (writer, v) => { writer.bytes(v) }

///|
extern "js" fn ffi_writer_raw(writer : @ffi.Js, v : Bytes) -> Unit =
  #| (writer, v) => { writer.raw(v) }

///|
extern "js" fn ffi_writer_fork(writer : @ffi.Js) -> Unit =
  #| (writer) => { writer.fork() }

///|
extern "js" fn ffi_writer_join(writer : @ffi.Js) -> @ffi.Js =
  #| (writer) => { writer.join(); return undefined }

///|
extern "js" fn ffi_writer_finish(writer : @ffi.Js) -> @ffi.Js =
  #| (writer) => writer.finish()

///|
extern "js" fn ffi_reader_pos(reader : @ffi.Js) -> Int32 =
  #| (reader) => reader.offset | 0

///|
extern "js" fn ffi_reader_len(reader : @ffi.Js) -> Int32 =
  #| (reader) => reader.limit | 0

///|
extern "js" fn ffi_reader_is_done(reader : @ffi.Js) -> Bool =
  #| (reader) => reader.isDone()

///|
extern "js" fn ffi_reader_tag(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => {
  #|   const t = reader.tag();
  #|   reader._lastTag = t;
  #|   return t | 0;
  #| }

///|
extern "js" fn ffi_reader_uint32(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => reader.uint32() | 0

///|
extern "js" fn ffi_reader_uint32_u(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => reader.uint32() | 0

///|
extern "js" fn ffi_reader_int32(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => reader.int32() | 0

///|
extern "js" fn ffi_reader_sint32(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => reader.sint32() | 0

///|
extern "js" fn ffi_reader_fixed32(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => reader.fixed32() | 0

///|
extern "js" fn ffi_reader_fixed32_u(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => reader.fixed32() | 0

///|
extern "js" fn ffi_reader_sfixed32(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => reader.sfixed32() | 0

///|
extern "js" fn ffi_reader_int64(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => BigInt.asUintN(64, reader.int64())

///|
extern "js" fn ffi_reader_uint64(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => BigInt.asUintN(64, reader.uint64())

///|
extern "js" fn ffi_reader_sint64(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => BigInt.asUintN(64, reader.sint64())

///|
extern "js" fn ffi_reader_fixed64(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => BigInt.asUintN(64, reader.fixed64())

///|
extern "js" fn ffi_reader_sfixed64(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => BigInt.asUintN(64, reader.sfixed64())

///|
extern "js" fn ffi_reader_int64_str(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => reader.int64().toString()

///|
extern "js" fn ffi_reader_uint64_str(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => reader.uint64().toString()

///|
extern "js" fn ffi_reader_bool(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => reader.bool()

///|
extern "js" fn ffi_reader_float(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => reader.float()

///|
extern "js" fn ffi_reader_double(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => reader.double()

///|
extern "js" fn ffi_reader_string(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => reader.string()

///|
extern "js" fn ffi_reader_bytes(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => reader.bytes()

///|
extern "js" fn ffi_reader_delimited(reader : @ffi.Js) -> @ffi.Js =
  #| (reader) => reader.delimited()

///|
extern "js" fn ffi_reader_skip_type(
  reader : @ffi.Js,
  wire_code : Int32,
) -> @ffi.Js =
  #| (reader, wireCode) => {
  #|   const tag = (wireCode === 3 && typeof reader._lastTag === "number" && (reader._lastTag & 7) === 3)
  #|     ? reader._lastTag
  #|     : ((1 << 3) | (wireCode & 7));
  #|   reader.skip(tag);
  #|   return undefined;
  #| }

// ---- ProtobufDescriptor & ProtobufMessage ---------------------------------------

///|
#module("effect/protobuf/ProtobufDescriptor")
extern "js" fn ffi_pb_desc_make(files : FixedArray[@ffi.Js]) -> @ffi.Js = "make"

///|
#module("effect/protobuf/ProtobufDescriptor")
extern "js" fn ffi_pb_desc_from_set(bytes : Bytes) -> @ffi.Js = "fromFileDescriptorSet"

///|
#module("effect/protobuf/ProtobufMessage")
extern "js" fn ffi_pb_msg_encode(
  descriptor : @ffi.Js,
  options : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "encode"

///|
#module("effect/protobuf/ProtobufMessage")
extern "js" fn ffi_pb_msg_decode(
  descriptor : @ffi.Js,
  options : @ffi.Js,
) -> (Bytes) -> @ffi.Js = "decode"

///|
#module("effect/protobuf/ProtobufMessage")
extern "js" fn ffi_pb_msg_get_extension(
  message : @ffi.Js,
  extension : @ffi.Js,
) -> @ffi.Js = "getExtension"

///|
#module("effect/protobuf/ProtobufMessage")
extern "js" fn ffi_pb_msg_set_extension(
  message : @ffi.Js,
  extension : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js = "setExtension"

///|
extern "js" fn ffi_pb_result_ok(res : @ffi.Js) -> Bool =
  #| (res) => res._tag === "Success"

///|
extern "js" fn ffi_pb_result_val(res : @ffi.Js) -> @ffi.Js =
  #| (res) => res.success

///|
extern "js" fn ffi_pb_result_err(res : @ffi.Js) -> String =
  #| (res) => {
  #|   if (res && res.failure && typeof res.failure.message === "string") return res.failure.message;
  #|   try { return String(res && res.failure); }
  #|   catch { return Object.prototype.toString.call(res && res.failure); }
  #| }

///|
extern "js" fn ffi_pb_field_proto(
  name : String,
  number : Int32,
  label : Int32,
  type_code : Int32,
  type_name : String?,
) -> @ffi.Js =
  #| (name, number, label, typeCode, typeName) =>
  #|   typeName === undefined
  #|     ? { name, number, label, type: typeCode }
  #|     : { name, number, label, type: typeCode, type_name: typeName }

///|
extern "js" fn ffi_pb_file_proto(
  file_name : String,
  pkg : String?,
  msg_name : String,
  fields : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (fileName, pkg, msgName, fields) => ({
  #|   name: fileName,
  #|   ...(pkg === undefined ? {} : { package: pkg }),
  #|   syntax: "proto3",
  #|   dependency: [],
  #|   message_type: [{ name: msgName, field: fields }],
  #| })

///|
extern "js" fn ffi_pb_parse_files_json(json_text : String) -> @ffi.Js =
  #| (jsonText) => {
  #|   const parsed = JSON.parse(jsonText);
  #|   return Array.isArray(parsed) ? parsed : [parsed];
  #| }

///|
extern "js" fn ffi_pb_registry_get_message(
  reg : @ffi.Js,
  type_name : String,
) -> @ffi.Js =
  #| (reg, typeName) => reg.getMessage(typeName)

///|
extern "js" fn ffi_pb_registry_get_extension(
  reg : @ffi.Js,
  type_name : String,
) -> @ffi.Js =
  #| (reg, typeName) => reg.getExtension(typeName)

///|
extern "js" fn ffi_pb_registry_find_extension(
  reg : @ffi.Js,
  extendee : String,
  number : Int32,
) -> @ffi.Js =
  #| (reg, extendee, number) => reg.findExtension(extendee, number)

///|
extern "js" fn ffi_pb_ext_number(ext : @ffi.Js) -> @ffi.Js =
  #| (ext) => ext.field.number

///|
extern "js" fn ffi_pb_desc_field_names(desc : @ffi.Js) -> FixedArray[String] =
  #| (desc) => desc.fields.map((f) => f.name)

///|
extern "js" fn ffi_pb_encode_opts(
  write_unknown : Bool,
  max_depth : Int32?,
) -> @ffi.Js =
  #| (writeUnknownFields, maxDepth) => maxDepth === undefined ? { writeUnknownFields } : { writeUnknownFields, maxDepth }

///|
extern "js" fn ffi_pb_decode_opts(
  read_unknown : Bool,
  max_depth : Int32?,
) -> @ffi.Js =
  #| (readUnknownFields, maxDepth) => maxDepth === undefined ? { readUnknownFields } : { readUnknownFields, maxDepth }

///|
extern "js" fn ffi_pb_json_parse(text : String) -> @ffi.Js =
  #| (text) => JSON.parse(text)

///|
extern "js" fn ffi_pb_json_stringify(val : @ffi.Js) -> @ffi.Js =
  #| (val) => JSON.stringify(val, (_k, v) => typeof v === "bigint" ? v.toString() : v) ?? "null"

///|
extern "js" fn ffi_pb_desc_const(name : String) -> @ffi.Js =
  #| (name) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   return req("effect/protobuf/ProtobufDescriptor")[name];
  #| }

///|
extern "js" fn ffi_pb_file_desc_name(fd : @ffi.Js) -> String =
  #| (fd) => String(fd.name ?? "")

///|
extern "js" fn ffi_pb_enum_code(enum_name : String, key : String) -> @ffi.Js =
  #| (enumName, key) => {
  #|   const req = typeof require === "function" ? require : process.getBuiltinModule("module").createRequire(process.cwd() + "/package.json");
  #|   const obj = req("effect/protobuf/ProtobufDescriptor")[enumName];
  #|   const v = obj && obj[key];
  #|   return typeof v === "number" ? (v | 0) : undefined;
  #| }

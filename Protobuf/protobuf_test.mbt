///|
#derive(Eq, Debug)
struct MetricSample {
  id : Int32
  label : String
  tags : Array[String]
}

///|
test "Protobuf: low-level ProtobufWriter & ProtobufReader wire roundtrip, skipping, and error paths" {
  let payload = Bytes::from_array([0xDE, 0xAD, 0xBE, 0xEF])
  let w = @Protobuf.ProtobufWriter::make()
  try {
    w.write_tag(1, @Protobuf.Varint)
    w.uint32(150)
    w.write_tag(2, @Protobuf.Varint)
    w.int32(-42)
    w.write_tag(3, @Protobuf.Len)
    w.string("moonbit-proto")
    w.write_tag(4, @Protobuf.Len)
    w.bytes(payload)
    w.write_tag(5, @Protobuf.Varint)
    w.bool(true)
    w.write_tag(6, @Protobuf.I64)
    w.double(3.125)
    // Unknown field 99 to test skip_type
    w.write_tag(99, @Protobuf.Len)
    w.string("skip-me")
    // Nested length-delimited submessage via fork/join on field 7
    w.write_tag(7, @Protobuf.Len)
    w.fork()
    w.write_tag(1, @Protobuf.Varint)
    w.sint32(-99)
    w.join()

    let encoded = w.finish()
    let r = @Protobuf.ProtobufReader::from_bytes(encoded)
    assert_eq(r.pos(), 0)
    assert_eq(r.len(), encoded.length())

    let mut f1 : Int32 = 0
    let mut f2 : Int32 = 0
    let mut f3 = ""
    let mut f4 = Bytes::from_array([])
    let mut f5 = false
    let mut f6 = 0.0
    let mut nested_val : Int32 = 0

    while !r.is_done() {
      let (field_no, wt) = r.read_tag()
      match field_no {
        1 => {
          assert_eq(wt, @Protobuf.Varint)
          f1 = r.uint32()
        }
        2 => {
          assert_eq(wt, @Protobuf.Varint)
          f2 = r.int32()
        }
        3 => {
          assert_eq(wt, @Protobuf.Len)
          f3 = r.string()
        }
        4 => {
          assert_eq(wt, @Protobuf.Len)
          f4 = r.bytes()
        }
        5 => {
          assert_eq(wt, @Protobuf.Varint)
          f5 = r.bool()
        }
        6 => {
          assert_eq(wt, @Protobuf.I64)
          f6 = r.double()
        }
        7 => {
          assert_eq(wt, @Protobuf.Len)
          let sub = r.delimited()
          let (sf, swt) = sub.read_tag()
          assert_eq((sf, swt), (1, @Protobuf.Varint))
          nested_val = sub.sint32()
          assert_eq(sub.is_done(), true)
        }
        _ => r.skip_type(wt)
      }
    }
    assert_eq(r.pos(), r.len())
    assert_eq(
      (f1, f2, f3, f4, f5, f6, nested_val),
      (150, -42, "moonbit-proto", payload, true, 3.125, -99),
    )
  } catch {
    e => fail("unexpected ProtobufError: \{e}")
  }

  // Malformed truncated varint raises ProtobufError
  let bad = @Protobuf.ProtobufReader::from_bytes(
    Bytes::from_array([0x08, 0x96]),
  )
  let mut caught = false
  try {
    let _ = bad.read_tag()
    let _ = bad.int32()
  } catch {
    @Protobuf.ProtobufError(message~) => caught = message.length() > 0
  }
  assert_eq(caught, true)

  // Invalid field number 0 raises ProtobufError on write_tag
  let mut bad_tag_caught = false
  w.write_tag(0, @Protobuf.Varint) catch {
    @Protobuf.ProtobufError(_) => bad_tag_caught = true
  }
  assert_eq(bad_tag_caught, true)
}

///|
async test "Protobuf: DescriptorRegistry and ProtobufMessage encode/decode JSON & Schema values" {
  let schema = @Schema.struct3(
    fn(id, label, tags) { MetricSample::{ id, label, tags, } },
    @Schema.field("id", @Schema.int(), fn(m : MetricSample) { m.id }),
    @Schema.field("label", @Schema.string(), fn(m : MetricSample) { m.label }),
    @Schema.field("tags", @Schema.array_of(@Schema.string()), fn(
      m : MetricSample,
    ) {
      m.tags
    }),
  )
  let reg = @Protobuf.DescriptorRegistry::from_message_fields(
    "MetricSample",
    [
      @Protobuf.FieldSpec::optional("id", 1, @Protobuf.Int32),
      @Protobuf.FieldSpec::optional("label", 2, @Protobuf.String),
      @Protobuf.FieldSpec::repeated("tags", 3, @Protobuf.String),
    ],
    package_name="acme.v1",
  )
  let desc = reg.message("acme.v1.MetricSample")
  assert_eq(desc.name(), "MetricSample")
  assert_eq(desc.field_names(), ["id", "label", "tags"])

  let sample = MetricSample::{
    id: 42,
    label: "cpu.load",
    tags: ["prod", "us-east"],
  }
  let roundtrip : @Effect.Effect[MetricSample, Error, @Effect.NoEnv] = @Effect.gen(g => {
      let wire = @Protobuf.ProtobufMessage::encode_schema(desc, schema, sample).bind(
        g,
      )
      @Protobuf.ProtobufMessage::decode_schema(desc, schema, wire).bind(g)
    },
  )
  assert_eq(roundtrip |> @Async.wait, sample)

  let json_wire = @Protobuf.ProtobufMessage::encode_json(
    desc, "{\"id\":7,\"label\":\"mem\",\"tags\":[\"ok\"]}",
  )
  assert_eq(
    @Protobuf.ProtobufMessage::decode_json(desc, json_wire),
    "{\"id\":7,\"label\":\"mem\",\"tags\":[\"ok\"]}",
  )
}

///|
suberror ForeignPbBoom {
  ForeignPbBoom(String)
}

///|
test "Protobuf: foreign suberror guard, 64-bit & unsigned wire extremes, extensions, and max_depth" {
  // 1. Foreign suberror guard in ProtobufError::from_raw
  let foreign_raw : @ffi.Js = @ffi.js(ForeignPbBoom("bad"))
  let dec_foreign = @Protobuf.ProtobufError::from_raw(foreign_raw.cast())
  assert_eq(dec_foreign.message().length() > 0, true)

  let genuine = @Protobuf.ProtobufError(message="real-pb-err")
  let dec_genuine = @Protobuf.ProtobufError::from_raw(@ffi.js(genuine).cast())
  assert_eq(dec_genuine, genuine)

  // 2. Native 64-bit & unsigned wire extremes (negative Int64, high-bit UInt64, fixed32_u)
  let min_i64 : Int64 = -9223372036854775808L
  let max_u64 : UInt64 = 18446744073709551615UL
  let neg_sint64 : Int64 = -1234567890123456789L
  let hi_fixed64 : UInt64 = 0xFEDCBA9876543210UL
  let neg_sfixed64 : Int64 = -42L
  let hi_fixed32 : UInt32 = 0xDEADBEEFU

  let w = @Protobuf.ProtobufWriter::make()
  w.write_tag(1, @Protobuf.Varint)
  w.int64(min_i64)
  w.write_tag(2, @Protobuf.Varint)
  w.uint64(max_u64)
  w.write_tag(3, @Protobuf.Varint)
  w.sint64(neg_sint64)
  w.write_tag(4, @Protobuf.I64)
  w.fixed64(hi_fixed64)
  w.write_tag(5, @Protobuf.I64)
  w.sfixed64(neg_sfixed64)
  w.write_tag(6, @Protobuf.I32)
  w.fixed32_u(hi_fixed32)
  let bytes = w.finish()

  let r = @Protobuf.ProtobufReader::from_bytes(bytes)
  assert_eq(r.read_tag(), (1, @Protobuf.Varint))
  assert_eq(r.int64(), min_i64)
  assert_eq(r.read_tag(), (2, @Protobuf.Varint))
  assert_eq(r.uint64(), max_u64)
  assert_eq(r.read_tag(), (3, @Protobuf.Varint))
  assert_eq(r.sint64(), neg_sint64)
  assert_eq(r.read_tag(), (4, @Protobuf.I64))
  assert_eq(r.fixed64(), hi_fixed64)
  assert_eq(r.read_tag(), (5, @Protobuf.I64))
  assert_eq(r.sfixed64(), neg_sfixed64)
  assert_eq(r.read_tag(), (6, @Protobuf.I32))
  assert_eq(r.fixed32_u(), hi_fixed32)
  assert_eq(r.is_done(), true)

  // 3. Extensions via from_file_json + max_depth enforcement
  let file_json =
    #|{
    #|  "name": "node.proto",
    #|  "syntax": "proto2",
    #|  "message_type": [{
    #|    "name": "Node",
    #|    "field": [
    #|      { "name": "val", "number": 1, "label": 1, "type": 5 },
    #|      { "name": "child", "number": 2, "label": 1, "type": 11, "type_name": ".Node" }
    #|    ],
    #|    "extension_range": [{ "start": 100, "end": 200 }]
    #|  }],
    #|  "extension": [
    #|    { "name": "tag", "number": 100, "label": 1, "type": 9, "extendee": ".Node" }
    #|  ]
    #|}
  let reg = @Protobuf.DescriptorRegistry::from_file_json(file_json)
  let node_desc = reg.message("Node")
  let ext_by_name = reg.extension("tag")
  let ext_by_num = reg.find_extension("Node", 100)
  assert_eq(ext_by_name.name(), "tag")
  assert_eq(ext_by_num.number(), 100)

  let base_wire = @Protobuf.ProtobufMessage::encode_json(
    node_desc, "{\"val\":1}",
  )
  let base_msg = @Protobuf.ProtobufMessage::decode_unknown(node_desc, base_wire)
  let base_ext_absent = match
    @Protobuf.ProtobufMessage::get_extension(base_msg, ext_by_name) {
    None => true
    Some(_) => false
  }
  assert_eq(base_ext_absent, true)
  let with_ext = @Protobuf.ProtobufMessage::set_extension(
    base_msg,
    ext_by_name,
    Some(@Schema.Unknown::from("vip")),
  )
  let ext_wire = @Protobuf.ProtobufMessage::encode_unknown(node_desc, with_ext)
  let roundtripped = @Protobuf.ProtobufMessage::decode_unknown(
    node_desc, ext_wire,
  )
  let got_ext = match
    @Protobuf.ProtobufMessage::get_extension(roundtripped, ext_by_num) {
    Some(u) => @Schema.string().decode_unknown_sync(u)
    None => ""
  }
  assert_eq(got_ext, "vip")

  // Clear extension with None
  let cleared = @Protobuf.ProtobufMessage::set_extension(
    roundtripped,
    ext_by_name,
    None,
  )
  let cleared_absent = match
    @Protobuf.ProtobufMessage::get_extension(cleared, ext_by_name) {
    None => true
    Some(_) => false
  }
  assert_eq(cleared_absent, true)

  // max_depth failure on nested message (depth 2 > max_depth 1)
  let deep_wire = @Protobuf.ProtobufMessage::encode_json(
    node_desc, "{\"val\":1,\"child\":{\"val\":2,\"child\":{\"val\":3}}}",
  )
  let mut depth_failed = false
  ignore(
    @Protobuf.ProtobufMessage::decode_json(node_desc, deep_wire, max_depth=1),
  ) catch {
    @Protobuf.ProtobufError(message~) =>
      depth_failed = message.contains("nested at most 1")
  }
  assert_eq(depth_failed, true)
}

///|
extern "js" fn ffi_test_pb_circular_null_proto() -> @Effect.RawError =
  #| () => {
  #|   const o = Object.create(null);
  #|   o.self = o;
  #|   return o;
  #| }

///|
test "Protobuf: decode_json handles 64-bit BigInt fields and ProtobufError::from_raw guards circular null-proto" {
  let big_reg = @Protobuf.DescriptorRegistry::from_message_fields(
    "BigNums",
    [
      @Protobuf.FieldSpec::optional("i64", 1, @Protobuf.Int64),
      @Protobuf.FieldSpec::optional("u64", 2, @Protobuf.UInt64),
    ],
    package_name="acme.v1",
  )
  let big_desc = big_reg.message("acme.v1.BigNums")
  let wire = @Protobuf.ProtobufMessage::encode_json(
    big_desc, "{\"i64\":\"9007199254740993\",\"u64\":\"18446744073709551615\"}",
  )
  let json_out = @Protobuf.ProtobufMessage::decode_json(big_desc, wire)
  assert_true(json_out.contains("9007199254740993"))
  assert_true(json_out.contains("18446744073709551615"))

  let err_dec = @Protobuf.ProtobufError::from_raw(
    ffi_test_pb_circular_null_proto(),
  )
  assert_true(err_dec.message().length() > 0)
}

///|
test "Protobuf: ProtobufMessage::unknown_fields_symbol_key matches upstream Symbol.for key" {
  assert_eq(
    @Protobuf.ProtobufMessage::unknown_fields_symbol_key(),
    "effect/protobuf/ProtobufMessage/unknownFields",
  )
}

///|
test "Protobuf: ProtobufDescriptor standard descriptorFile, descriptors, and enum codes" {
  assert_eq(
    @Protobuf.descriptor_file().name(),
    "google/protobuf/descriptor.proto",
  )
  assert_eq(
    @Protobuf.file_descriptor_set_descriptor().type_name(),
    "google.protobuf.FileDescriptorSet",
  )
  assert_eq(
    @Protobuf.descriptor_proto_descriptor().type_name(),
    "google.protobuf.DescriptorProto",
  )
  assert_eq(
    @Protobuf.field_descriptor_proto_descriptor().type_name(),
    "google.protobuf.FieldDescriptorProto",
  )
  assert_eq(@Protobuf.edition_code("EDITION_PROTO3"), Some(999))
  assert_eq(@Protobuf.field_label_code("LABEL_REPEATED"), Some(3))
  assert_eq(@Protobuf.field_type_code("TYPE_STRING"), Some(9))
}

///|
test "Protobuf: all 22 extra MessageDescriptors, 18 enum lookups, and typed error constructors" {
  assert_eq(
    @Protobuf.descriptor_proto_extension_range_descriptor().type_name(),
    "google.protobuf.DescriptorProto.ExtensionRange",
  )
  assert_eq(
    @Protobuf.descriptor_proto_reserved_range_descriptor().type_name(),
    "google.protobuf.DescriptorProto.ReservedRange",
  )
  assert_eq(
    @Protobuf.enum_descriptor_proto_enum_reserved_range_descriptor().type_name(),
    "google.protobuf.EnumDescriptorProto.EnumReservedRange",
  )
  assert_eq(
    @Protobuf.enum_value_options_descriptor().type_name(),
    "google.protobuf.EnumValueOptions",
  )
  assert_eq(
    @Protobuf.extension_range_options_descriptor().type_name(),
    "google.protobuf.ExtensionRangeOptions",
  )
  assert_eq(
    @Protobuf.extension_range_options_declaration_descriptor().type_name(),
    "google.protobuf.ExtensionRangeOptions.Declaration",
  )
  assert_eq(
    @Protobuf.feature_set_descriptor().type_name(),
    "google.protobuf.FeatureSet",
  )
  assert_eq(
    @Protobuf.feature_set_defaults_descriptor().type_name(),
    "google.protobuf.FeatureSetDefaults",
  )
  assert_eq(
    @Protobuf.feature_set_defaults_feature_set_edition_default_descriptor().type_name(),
    "google.protobuf.FeatureSetDefaults.FeatureSetEditionDefault",
  )
  assert_eq(
    @Protobuf.feature_set_proto_limits_feature_descriptor().type_name(),
    "google.protobuf.FeatureSet.ProtoLimitsFeature",
  )
  assert_eq(
    @Protobuf.feature_set_visibility_feature_descriptor().type_name(),
    "google.protobuf.FeatureSet.VisibilityFeature",
  )
  assert_eq(
    @Protobuf.field_options_edition_default_descriptor().type_name(),
    "google.protobuf.FieldOptions.EditionDefault",
  )
  assert_eq(
    @Protobuf.field_options_feature_support_descriptor().type_name(),
    "google.protobuf.FieldOptions.FeatureSupport",
  )
  assert_eq(
    @Protobuf.generated_code_info_descriptor().type_name(),
    "google.protobuf.GeneratedCodeInfo",
  )
  assert_eq(
    @Protobuf.generated_code_info_annotation_descriptor().type_name(),
    "google.protobuf.GeneratedCodeInfo.Annotation",
  )
  assert_eq(
    @Protobuf.method_options_descriptor().type_name(),
    "google.protobuf.MethodOptions",
  )
  assert_eq(
    @Protobuf.oneof_options_descriptor().type_name(),
    "google.protobuf.OneofOptions",
  )
  assert_eq(
    @Protobuf.service_options_descriptor().type_name(),
    "google.protobuf.ServiceOptions",
  )
  assert_eq(
    @Protobuf.source_code_info_descriptor().type_name(),
    "google.protobuf.SourceCodeInfo",
  )
  assert_eq(
    @Protobuf.source_code_info_location_descriptor().type_name(),
    "google.protobuf.SourceCodeInfo.Location",
  )
  assert_eq(
    @Protobuf.uninterpreted_option_descriptor().type_name(),
    "google.protobuf.UninterpretedOption",
  )
  assert_eq(
    @Protobuf.uninterpreted_option_name_part_descriptor().type_name(),
    "google.protobuf.UninterpretedOption.NamePart",
  )

  assert_eq(
    @Protobuf.extension_range_options_verification_state_code("DECLARATION"),
    Some(0),
  )
  assert_eq(
    @Protobuf.extension_range_options_verification_state_code("MISSING"),
    None,
  )
  assert_eq(
    @Protobuf.feature_set_enforce_naming_style_code("STYLE2024"),
    Some(1),
  )
  assert_eq(@Protobuf.feature_set_enum_type_code("CLOSED"), Some(2))
  assert_eq(@Protobuf.feature_set_field_presence_code("EXPLICIT"), Some(1))
  assert_eq(@Protobuf.feature_set_json_format_code("ALLOW"), Some(1))
  assert_eq(@Protobuf.feature_set_message_encoding_code("DELIMITED"), Some(2))
  assert_eq(
    @Protobuf.feature_set_proto_limits_feature_enforce_proto_limits_code(
      "PROTO_LIMITS2026",
    ),
    Some(2),
  )
  assert_eq(
    @Protobuf.feature_set_repeated_field_encoding_code("PACKED"),
    Some(1),
  )
  assert_eq(@Protobuf.feature_set_utf8_validation_code("VERIFY"), Some(2))
  assert_eq(
    @Protobuf.feature_set_visibility_feature_default_symbol_visibility_code(
      "STRICT",
    ),
    Some(4),
  )
  assert_eq(@Protobuf.field_options_c_type_code("CORD"), Some(1))
  assert_eq(@Protobuf.field_options_js_type_code("JS_STRING"), Some(1))
  assert_eq(
    @Protobuf.field_options_option_retention_code("RETENTION_RUNTIME"),
    Some(1),
  )
  assert_eq(
    @Protobuf.field_options_option_target_type_code("TARGET_TYPE_MESSAGE"),
    Some(3),
  )
  assert_eq(@Protobuf.file_options_optimize_mode_code("SPEED"), Some(1))
  assert_eq(
    @Protobuf.generated_code_info_annotation_semantic_code("ALIAS"),
    Some(2),
  )
  assert_eq(
    @Protobuf.method_options_idempotency_level_code("IDEMPOTENT"),
    Some(2),
  )
  assert_eq(@Protobuf.symbol_visibility_code("VISIBILITY_EXPORT"), Some(2))
  assert_eq(@Protobuf.symbol_visibility_code("NO_SUCH_KEY"), None)

  let de = @Protobuf.ProtobufError::descriptor("bad descriptor")
  let me = @Protobuf.ProtobufError::message_error("bad message")
  let re = @Protobuf.ProtobufError::reader_error("bad wire")
  assert_eq(de.message(), "bad descriptor")
  assert_eq(me.message(), "bad message")
  assert_eq(re.message(), "bad wire")
  assert_eq(
    de,
    @Protobuf.ProtobufError::ProtobufError(message="bad descriptor"),
  )
}

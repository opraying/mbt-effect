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

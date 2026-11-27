// expect: error 4014 Mismatch
// Encoding a User with typed_wire() produces WireOf[User]; passing it to
// Order's typed_wire() schema must fail at compile time.

///|
struct WireUser {
  name : String
}

///|
struct WireOrder {
  total : Int32
}

///|
fn case_wire_of_mismatch(
  user : WireUser,
) -> WireOrder raise @Schema.SchemaError {
  let user_s : @Schema.Schema[WireUser, @Schema.WireOf[WireUser]] = @Schema.object(fn(
      o,
    ) {
      let name = o.req("name", @Schema.string(), u => u.name)
      fn() { WireUser::{ name: name(), } }
    },
  ).typed_wire()
  let order_s : @Schema.Schema[WireOrder, @Schema.WireOf[WireOrder]] = @Schema.object(fn(
      o,
    ) {
      let total = o.req("total", @Schema.int32(), o => o.total)
      fn() { WireOrder::{ total: total(), } }
    },
  ).typed_wire()
  let encoded = user_s.encode_sync(user)
  order_s.decode_sync(encoded)
}

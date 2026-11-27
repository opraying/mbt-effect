// expect: ok
// Obj[T] zero-arity builder infers getter parameter types with zero annotations,
// HasSchema derives decode_json_as / schema_of() from target type, and typed Filter[T] chains cleanly.

///|
struct Account {
  id : String
  age : Int32
  nick : String?
}

///|
impl @Schema.HasSchema for Account with fn schema() {
  @Schema.object(fn(o) {
    let id = o.req("id", @Schema.string().check(@Schema.is_uuid()), a => a.id)
    let age = o.req(
      "age",
      @Schema.int32().check(@Schema.is_greater_than(0.0).for_int()),
      a => a.age,
    )
    let nick = o.opt("nick", @Schema.string().check(@Schema.is_min_length(2)), a => {
      a.nick
    })
    fn() { Account::{ id: id(), age: age(), nick: nick(), } }
  })
}

///|
fn decode_account(
  raw : String,
) -> @Effect.Effect[Account, @Schema.SchemaError, @Effect.NoEnv] {
  @Schema.decode_json_as(raw)
}

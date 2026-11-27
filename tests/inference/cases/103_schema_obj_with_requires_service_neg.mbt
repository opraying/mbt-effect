// expect: error 4018 HasLog
// An object_with struct containing a req_with field requiring HasLog cannot be
// decoded into NoEnv without providing Log.

///|
struct LoggedItem {
  id : Int32
  label : String
}

///|
fn[R : HasLog] logged_item_schema() -> @Schema.SchemaWith[
  LoggedItem,
  @Schema.Wire,
  R,
  @Effect.NoEnv,
] {
  let label_s : @Schema.SchemaWith[String, String, R, @Effect.NoEnv] = @Schema.string().transform_effect(
    fn(s) {
      @Effect.gen(e => {
        let _ = e.bind(log(s))
        s
      })
    },
    fn(s) { @Effect.succeed(s) },
  )
  @Schema.object_with(fn(o) {
    let id = o.req("id", @Schema.int32(), x => x.id)
    let label = o.req_with("label", label_s, x => x.label)
    fn() { LoggedItem::{ id: id(), label: label(), } }
  })
}

///|
fn case_obj_with_missing_log() -> @Effect.Effect[
  LoggedItem,
  @Schema.SchemaError,
  @Effect.NoEnv,
] {
  logged_item_schema().decode_json_in("{\"id\":1,\"label\":\"hi\"}")
}

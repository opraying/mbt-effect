// expect: ok
// Positive inference check for Pillar 1-4 primitives: object_with, WireOf[T],
// union_guarded, Transformation::compose, from_json_codec, and Schema::ast.

///|
#derive(ToJson, FromJson)
struct MiniDto {
  n : Int32
}

///|
struct ServiceItem {
  id : Int32
  text : String
}

///|
fn[R : HasLog] make_service_item_schema() -> @Schema.SchemaWith[
  ServiceItem,
  @Schema.Wire,
  R,
  @Effect.NoEnv,
] {
  let text_tr : @Schema.Transformation[String, String, R, @Effect.NoEnv] = @Schema.Transformation::transform_effect(
    fn(s) {
      @Effect.gen(e => {
        let _ = e.bind(log(s))
        s
      })
    },
    fn(s) { @Effect.succeed(s) },
  )
  let text_s = @Schema.string().decode_via_with(@Schema.string(), text_tr)
  @Schema.object_with(fn(o) {
    let id = o.req("id", @Schema.int32(), x => x.id)
    let text = o.req_with("text", text_s, x => x.text)
    fn() { ServiceItem::{ id: id(), text: text(), } }
  })
}

///|
fn case_primitives_infer() -> (
  @Schema.Schema[MiniDto, @Schema.Unknown],
  @Schema.Schema[String, String],
  @Schema.SchemaAst,
) {
  let dto_s : @Schema.Schema[MiniDto, @Schema.Unknown] = @Schema.from_json_codec()
  let norm_s = @Schema.string().apply_transformation(
    @Schema.Transformation::trim().compose(
      @Schema.Transformation::to_lower_case(),
    ),
  )
  let ast = norm_s.ast()
  (dto_s, norm_s, ast)
}

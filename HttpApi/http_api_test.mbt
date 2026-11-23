///|
struct ItemId {
  id : String
}

///|
struct CreateItem {
  title : String
}

///|
struct Item {
  id : String
  title : String
}

///|
struct ApiHttpEnv {
  http : @Effect.Provided[@Http.HttpClient]
}

///|
impl @Http.HasHttpClient for ApiHttpEnv with fn http_client_cap(self) {
  self.http
}

///|
async test "HttpApi: Schema-backed endpoints, OpenAPI 3.1 generation, and full Web client-server roundtrip" {
  let item_id_schema : @Schema.Schema[ItemId, @Schema.Wire] = @Schema.struct1(
    fn(id) -> ItemId { { id, } },
    @Schema.field("id", @Schema.string(), fn(x) { x.id }),
  )
  let create_schema : @Schema.Schema[CreateItem, @Schema.Wire] = @Schema.struct1(
    fn(title) -> CreateItem { { title, } },
    @Schema.field("title", @Schema.string(), fn(x) { x.title }),
  )
  let item_schema : @Schema.Schema[Item, @Schema.Wire] = @Schema.struct2(
    fn(id, title) -> Item { { id, title } },
    @Schema.field("id", @Schema.string(), fn(x) { x.id }),
    @Schema.field("title", @Schema.string(), fn(x) { x.title }),
  )

  let get_item = @HttpApi.Endpoint::get(
    "getItem",
    "/items/:id",
    success=item_schema,
  ).with_params(item_id_schema)
  let create_item = @HttpApi.Endpoint::post(
    "createItem",
    "/items",
    success=item_schema,
  ).with_payload(create_schema)

  let group = @HttpApi.ApiGroup::make("items").add(get_item).add(create_item)
  let api = @HttpApi.HttpApi::make("notesApi").add_group(group)

  // OpenAPI 3.1 spec reflects our MoonBit Schema endpoints
  let openapi = api.to_openapi_json()
  assert_true(openapi.contains("\"/items/{id}\""))
  assert_true(openapi.contains("createItem"))

  let grp_layer = api.group_layer("items", [
    get_item.handle(fn(req) {
      let p = req.params()
      @Effect.succeed(Item::{ id: p.id, title: "Found-" + p.id })
    }),
    create_item.handle(fn(req) {
      let body = req.payload()
      @Effect.succeed(Item::{ id: "new-1", title: body.title })
    }),
  ])

  let e2e : @Effect.Effect[(String, String), Error, @Effect.ScopeOnly] = @Effect.gen(g => {
      let web_client = g.bind(api.to_web_client(grp_layer))
      let call_both : @Effect.Effect[(String, String), Error, ApiHttpEnv] = @Effect.gen(g2 => {
          let client = g2.bind(
            @HttpApi.ApiClient::make(api, base_url="http://local.test"),
          )
          let a = g2.bind(
            client.call("items", get_item, params={ id: "42" }),
          )
          let b = g2.bind(
            client.call("items", create_item, payload={ title: "MoonBit" }),
          )
          (a.title, "\{b.id}:\{b.title}")
        },
      )
      g.bind(
        call_both
        .provide_service(web_client, fn(http) -> ApiHttpEnv { { http, } })
        .relax(),
      )
    },
  )
  assert_eq(e2e.scoped() |> @Async.wait, ("Found-42", "new-1:MoonBit"))
}

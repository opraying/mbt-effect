///|
struct ClientEnv {
  client : @Effect.Provided[@GraphQL.GraphQLClient]
}

///|
impl @GraphQL.HasGraphQLClient for ClientEnv with fn graphql_client_cap(self) {
  self.client
}

///|
struct ProtoEnv {
  proto : @Effect.Provided[@GraphQL.GraphQLProtocol]
}

///|
impl @GraphQL.HasGraphQLProtocol for ProtoEnv with fn graphql_protocol_cap(self) {
  self.proto
}

///|
async test "GraphQL: make_test and layer_test execute queries, mutations, and subscriptions" {
  let viewer = @GraphQL.query_no_vars(
    "Viewer",
    document="query Viewer{viewer}",
    result=@Schema.string(),
  )
  let get_user = @GraphQL.query(
    "GetUser",
    document="query GetUser($id:Int!){user(id:$id)}",
    variables=@Schema.int(),
    result=@Schema.string(),
  )
  let rename_user = @GraphQL.mutation(
    "RenameUser",
    document="mutation RenameUser($name:String!){rename(name:$name)}",
    variables=@Schema.string(),
    result=@Schema.bool(),
  )
  let ticks = @GraphQL.subscription(
    "Ticks",
    document="subscription Ticks($count:Int!){ticks(count:$count)}",
    variables=@Schema.int(),
    result=@Schema.int(),
  )
  let group = @GraphQL.GraphQLGroup::empty()
    .add(viewer)
    .add(get_user)
    .add(rename_user)
    .add_subscription(ticks)
  assert_eq(group.operation_names(), [
    "Viewer", "GetUser", "RenameUser", "Ticks",
  ])
  assert_eq(viewer.kind(), "query")
  assert_eq(rename_user.kind(), "mutation")

  let handlers = [
    viewer.handler(fn(_ : Unit) { @Effect.succeed("ada") }),
    get_user.handler(fn(id) {
      if id > 0 {
        @Effect.succeed("user-\{id}")
      } else {
        @Effect.fail(
          @GraphQL.GraphQLError::handler(
            operation="GetUser",
            message="invalid id \{id}",
          ),
        )
      }
    }),
    rename_user.handler(fn(name) { @Effect.succeed(name.length() >= 3) }),
    ticks.handler(fn(n) {
      let out : Array[Int32] = []
      for i in 1..<=n {
        out.push(i * 10)
      }
      @Stream.Stream::from_array(out)
    }),
  ]

  let direct = @GraphQL.GraphQLClient::make_test(group, handlers)
  let direct_prog : @Effect.Effect[
    (String, String, Bool, Array[Int32]),
    Error,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    let v = direct.execute(viewer, ()).bind_other(g)
    let u = direct.execute(get_user, 9).bind_other(g)
    let ok = direct.execute(rename_user, "grace").bind_other(g)
    let ts = direct.subscribe(ticks, 3).run_collect().bind_other(g)
    (v, u, ok, ts)
  })
  assert_eq(direct_prog |> @Async.wait, ("ada", "user-9", true, [10, 20, 30]))

  // Handler error preserves typed GraphQLError through layer_test
  let test_layer = @GraphQL.GraphQLClient::layer_test(group, handlers).prove(fn(
    client,
  ) {
    ClientEnv::{ client, }
  })
  let inner_call : @Effect.Effect[String, @GraphQL.GraphQLError, ClientEnv] = @Effect.gen(g => {
      let c = @GraphQL.graphql_client().bind(g)
      c.execute(get_user, -3).bind(g)
    },
  )
  let via_layer : @Effect.Effect[String, @Effect.NoError, ClientEnv] = inner_call.catch_all_succeed(err => {
      "\{err.kind()}|\{err.operation()}|\{err.message()}"
    },
  )
  assert_eq(
    via_layer.provide_layer(test_layer) |> @Async.wait,
    "HandlerError|GetUser|invalid id -3",
  )
}

///|
async test "GraphQL: scripted protocol validates Schema codecs, ResponseError, partial results, and Resolver batching" {
  let repo_by_id = @GraphQL.query(
    "RepoById",
    document="query RepoById($id:Int!){repo(id:$id)}",
    variables=@Schema.int() |> @Schema.int_between(1, 10_000),
    result=@Schema.struct1(
      fn(s) { s },
      @Schema.field("repo", @Schema.string(), fn(s : String) { s }),
    ),
  )
  let batch_nodes = @GraphQL.query(
    "BatchNodes",
    document="query BatchNodes($ids:[Int!]!){nodes(ids:$ids)}",
    variables=@Schema.struct1(
      fn(ids) { ids },
      @Schema.field("ids", @Schema.array_of(@Schema.int()), fn(
        xs : Array[Int32],
      ) {
        xs
      }),
    ),
    result=@Schema.struct1(
      fn(ns) { ns },
      @Schema.field("nodes", @Schema.array_of(@Schema.string()), fn(
        ns : Array[String],
      ) {
        ns
      }),
    ),
  )
  let group = @GraphQL.GraphQLGroup::empty().add(repo_by_id).add(batch_nodes)

  let mut batch_calls : Int32 = 0
  let proto_layer = @GraphQL.scripted_protocol_layer(fn(req) {
    if req.operation_name == "RepoById" {
      if req.variables_json == "404" {
        @Effect.succeed(
          "{\"data\":{\"repo\":\"partial-repo\"},\"errors\":[{\"message\":\"stale mirror\"}]}",
        )
      } else {
        @Effect.succeed("{\"data\":{\"repo\":\"repo-\{req.variables_json}\"}}")
      }
    } else {
      batch_calls = batch_calls + 1
      @Effect.succeed("{\"data\":{\"nodes\":[\"n-1\",\"n-2\"]}}")
    }
  }).prove(fn(proto) { ProtoEnv::{ proto, } })

  let prog : @Effect.Effect[_, @GraphQL.GraphQLError, ProtoEnv] = @Effect.gen(g => {
    let client = @GraphQL.GraphQLClient::make(group).bind(g)
    let ok = client.execute(repo_by_id, 7).bind(g)
    let resp_err = client.execute(repo_by_id, 404).bind(g) catch {
        @GraphQL.GraphQLError(kind~, operation~, message~) =>
          "\{kind}:\{operation}:\{message}"
      }
    let enc_err = client.execute(repo_by_id, -1).bind(g) catch {
        @GraphQL.GraphQLError(kind~, operation~, ..) => "\{kind}:\{operation}"
      }
    let partial = client.execute_partial(repo_by_id, 404).bind(g)
    let resolver : @GraphQL.Resolver[Int32, String] = @GraphQL.Resolver::ordered(
      client,
      batch_nodes,
      variables=fn(ids) { ids },
      extract=fn(ns) { ns },
    )
    let batched = @Effect.all(
      [resolver.request(1), resolver.request(2), resolver.request(1)],
      concurrency=0,
    ).bind(g)
    (
      [ok, partial.data].join(","),
      resp_err,
      enc_err,
      partial.errors,
      batched,
      batch_calls,
    )
  })
  assert_eq(
    prog.provide_layer(proto_layer) |> @Async.wait,
    (
      "repo-7,partial-repo",
      "ResponseError:RepoById:stale mirror",
      "EncodeError:RepoById",
      ["stale mirror"],
      ["n-1", "n-2", "n-1"],
      1,
    ),
  )
}

///|
suberror ForeignGqlBoom {
  ForeignGqlBoom(String)
}

///|
struct PrefixConfig {
  prefix : String
}

///|
impl @Effect.ServiceTag for PrefixConfig with fn service_id() {
  "test/graphql/PrefixConfig"
}

///|
trait HasPrefixConfig {
  fn prefix_config_cap(Self) -> @Effect.Provided[PrefixConfig]
}

///|
impl HasPrefixConfig for @Effect.Provided[PrefixConfig] with fn prefix_config_cap(
  self,
) {
  self
}

///|
fn[E] prefix_svc_layer() -> @Effect.Layer[
  @Effect.Provided[PrefixConfig],
  E,
  @Effect.NoEnv,
] {
  @Effect.Layer::succeed(PrefixConfig::{ prefix: "hi:", })
}

///|
#derive(Eq, Debug)
struct RepoNode {
  id : String
  name : String
}

///|
priv struct ListItemsVars {
  after : String?
}

///|
async test "GraphQL: foreign suberror guard, handler_in + layer_test_in, subscription_no_vars, pagination, and find_by_id" {
  // 1. Foreign suberror must NOT be miscast as GraphQLError
  let foreign_raw : @ffi.Js = @ffi.js(ForeignGqlBoom("oops"))
  let decoded_foreign = @GraphQL.GraphQLError::from_raw(foreign_raw.cast())
  assert_eq(decoded_foreign.kind(), @GraphQL.Transport)

  let genuine = @GraphQL.GraphQLError::response(
    operation="Ping",
    message="real-err",
  )
  let decoded_genuine = @GraphQL.GraphQLError::from_raw(@ffi.js(genuine).cast())
  assert_eq(decoded_genuine, genuine)

  // 2. Service-ful Operation::handler_in, Subscription::handler_in, subscription_no_vars, and layer_test_in
  let greet = @GraphQL.query(
    "Greet",
    document="query Greet($who:String!){greet(who:$who)}",
    variables=@Schema.string(),
    result=@Schema.string(),
  )
  let fail_foreign = @GraphQL.query_no_vars(
    "FailForeign",
    document="query FailForeign{fail}",
    result=@Schema.string(),
  )
  let heartbeat = @GraphQL.subscription_no_vars(
    "Heartbeat",
    document="subscription Heartbeat{beat}",
    result=@Schema.string(),
  )
  let group = @GraphQL.GraphQLGroup::empty()
    .add(greet)
    .add(fail_foreign)
    .add_subscription(heartbeat)

  let client_layer = @GraphQL.GraphQLClient::layer_test_in(group, [
      greet.handler_in(fn(
        who,
      ) -> @Effect.Effect[
        String,
        @Effect.NoError,
        @Effect.Provided[PrefixConfig],
      ] {
        @Effect.service(HasPrefixConfig::prefix_config_cap).map(fn(cfg) {
          "\{cfg.prefix}\{who}"
        })
      }),
      fail_foreign.handler_in(fn(_ : Unit) {
        @Effect.fail(ForeignGqlBoom("foreign-handler-fail"))
      }),
      heartbeat.handler_in(fn(
        _ : Unit,
      ) -> @Stream.Stream[
        String,
        @Effect.NoError,
        @Effect.Provided[PrefixConfig],
      ] {
        @Stream.Stream::from_effect(
          @Effect.service(HasPrefixConfig::prefix_config_cap).map(fn(cfg) {
            "\{cfg.prefix}beat"
          }),
        )
      }),
    ])
    .provide(prefix_svc_layer())
    .prove(fn(client) { ClientEnv::{ client, } })

  let in_prog : @Effect.Effect[
    (String, Array[String], @GraphQL.GraphQLErrorKind),
    @GraphQL.GraphQLError,
    ClientEnv,
  ] = @Effect.gen(g => {
    let c = @GraphQL.graphql_client().bind(g)
    let g_res = c.execute(greet, "moon").bind(g)
    let beats = c.subscribe(heartbeat, ()).run_collect().bind(g)
    let err_kind = c.execute(fail_foreign, ()).as_(@GraphQL.Response).bind(g) catch {
        e => e.kind()
      }
    (g_res, beats, err_kind)
  })
  assert_eq(
    in_prog.provide_layer(client_layer) |> @Async.wait,
    ("hi:moon", ["hi:beat"], @GraphQL.Handler),
  )

  // 3. Scripted protocol: subscription_no_vars, malformed JSON guard, cursor pagination, and Resolver::find_by_id
  let events_sub = @GraphQL.subscription_no_vars(
    "Events",
    document="subscription Events{event}",
    result=@Schema.struct1(
      fn(ev) { ev },
      @Schema.field("event", @Schema.string(), fn(s : String) { s }),
    ),
  )
  let bad_json_op = @GraphQL.query_no_vars(
    "BadJson",
    document="query BadJson{ok}",
    result=@Schema.string(),
  )
  let list_items = @GraphQL.query(
    "ListItems",
    document="query ListItems($after:String){items(after:$after)}",
    variables=@Schema.struct1(
      fn(after) { ListItemsVars::{ after, } },
      @Schema.field("after", @Schema.nullable(@Schema.string()), fn(
        v : ListItemsVars,
      ) {
        v.after
      }),
    ),
    result=@Schema.struct3(
      fn(has_next, end_cursor, nodes) {
        @GraphQL.Connection::{
          page_info: { has_next_page: has_next, end_cursor, },
          nodes,
        }
      },
      @Schema.field("hasNextPage", @Schema.bool(), fn(
        c : @GraphQL.Connection[String],
      ) {
        c.page_info.has_next_page
      }),
      @Schema.field("endCursor", @Schema.nullable(@Schema.string()), fn(
        c : @GraphQL.Connection[String],
      ) {
        c.page_info.end_cursor
      }),
      @Schema.field("nodes", @Schema.array_of(@Schema.string()), fn(
        c : @GraphQL.Connection[String],
      ) {
        c.nodes
      }),
    ),
  )
  let repo_schema = @Schema.struct2(
    fn(id, name) { RepoNode::{ id, name, } },
    @Schema.field("id", @Schema.string(), fn(r : RepoNode) { r.id }),
    @Schema.field("name", @Schema.string(), fn(r : RepoNode) { r.name }),
  )
  let search_repos = @GraphQL.query(
    "SearchRepos",
    document="query SearchRepos($ids:[String!]!){repos(ids:$ids){id name}}",
    variables=@Schema.array_of(@Schema.string()),
    result=@Schema.struct1(
      fn(rs) { rs },
      @Schema.field("repos", @Schema.array_of(repo_schema), fn(
        rs : Array[RepoNode],
      ) {
        rs
      }),
    ),
  )
  let scripted_group = @GraphQL.GraphQLGroup::empty()
    .add_subscription(events_sub)
    .add(bad_json_op)
    .add(list_items)
    .add(search_repos)

  let proto_layer = @GraphQL.scripted_protocol_layer_in(
      fn(req) {
        @Effect.service(HasPrefixConfig::prefix_config_cap).map(fn(cfg) {
          if req.operation_name == "BadJson" {
            "{not valid json"
          } else if req.operation_name == "ListItems" {
            if req.variables_json == "{\"after\":null}" {
              "{\"data\":{\"hasNextPage\":true,\"endCursor\":\"c1\",\"nodes\":[\"a\",\"b\"]}}"
            } else {
              "{\"data\":{\"hasNextPage\":false,\"endCursor\":null,\"nodes\":[\"\{cfg.prefix}c\"]}}"
            }
          } else {
            // Return out-of-order and omit "missing"
            "{\"data\":{\"repos\":[{\"id\":\"r2\",\"name\":\"two\"},{\"id\":\"r1\",\"name\":\"one\"}]}}"
          }
        })
      },
      subscribe=fn(_req) {
        @Stream.Stream::from_array([
          "{\"data\":{\"event\":\"e1\"}}", "{\"data\":{\"event\":\"e2\"}}",
        ])
      },
    )
    .provide(prefix_svc_layer())
    .prove(fn(proto) { ProtoEnv::{ proto, } })

  let scripted_prog : @Effect.Effect[
    (
      Array[String],
      @GraphQL.GraphQLErrorKind,
      Int32,
      Array[String],
      String,
      String,
      @GraphQL.GraphQLErrorKind,
    ),
    @GraphQL.GraphQLError,
    ProtoEnv,
  ] = @Effect.gen(g => {
    let client = @GraphQL.GraphQLClient::make(scripted_group).bind(g)
    let evs = client.subscribe(events_sub, ()).run_collect().bind(g)
    let bad_kind = client
      .execute(bad_json_op, ())
      .as_(@GraphQL.Response)
      .bind(g) catch {
        e => e.kind()
      }
    let pages = client
      .pages(list_items, variables=fn(after) { ListItemsVars::{ after, } }, connection=fn(
        c,
      ) {
        Some(c)
      })
      .run_collect()
      .bind(g)
    let flat_items = client
      .items(list_items, variables=fn(after) { ListItemsVars::{ after, } }, connection=fn(
        c,
      ) {
        Some(c)
      })
      .run_collect()
      .bind(g)
    let resolver : @GraphQL.Resolver[String, RepoNode] = @GraphQL.Resolver::find_by_id(
      client,
      search_repos,
      key=fn(r) { r.id },
      variables=fn(ids) { ids },
      extract=fn(rs) { rs },
    )
    let (r1, r2) = @Effect.all2(
      resolver.request("r1"),
      resolver.request("r2"),
      concurrency=0,
    ).bind(g)
    let missing_kind = resolver
      .request("missing")
      .as_(@GraphQL.Response)
      .bind(g) catch {
        e => e.kind()
      }
    (evs, bad_kind, pages.length(), flat_items, r1.name, r2.name, missing_kind)
  })
  assert_eq(
    scripted_prog.provide_layer(proto_layer) |> @Async.wait,
    (
      ["e1", "e2"],
      @GraphQL.Decode,
      2,
      ["a", "b", "hi:c"],
      "one",
      "two",
      @GraphQL.NotFound,
    ),
  )
}

///|
test "GraphQL: GraphQLGroup operation_names and middleware_keys" {
  let op = @GraphQL.query(
    "Ping",
    document="query Ping { ping }",
    variables=@Schema.unknown(),
    result=@Schema.unknown(),
  )
  let grp = @GraphQL.GraphQLGroup::empty().add(op)
  assert_eq(grp.operation_names(), ["Ping"])
  assert_eq(grp.middleware_keys(), [])
}

///|
test "GraphQL: GraphQLError constructors, execution_result_schema, and GraphQLClient/Resolver metadata" {
  assert_eq(
    @GraphQL.GraphQLError::transport(operation="Q", message="net").kind(),
    @GraphQL.Transport,
  )
  assert_eq(
    @GraphQL.GraphQLError::encode(operation="Q", message="enc").kind(),
    @GraphQL.Encode,
  )
  assert_eq(
    @GraphQL.GraphQLError::decode(operation="Q", message="dec").kind(),
    @GraphQL.Decode,
  )
  assert_eq(
    @GraphQL.GraphQLError::pagination(operation="Q", message="page").kind(),
    @GraphQL.Pagination,
  )
  let _es = @GraphQL.execution_result_schema()
  assert_true(@GraphQL.GraphQLClient::has_default_subscription_retry())
  assert_true(@GraphQL.Resolver::supports_aliased_batching())
}

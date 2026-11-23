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
    let v = g.bind(direct.execute(viewer, ()).widen())
    let u = g.bind(direct.execute(get_user, 9).widen())
    let ok = g.bind(direct.execute(rename_user, "grace").widen())
    let ts = g.bind(direct.subscribe(ticks, 3).run_collect().widen())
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
      let c = g.bind(@GraphQL.graphql_client())
      g.bind(c.execute(get_user, -3))
    },
  )
  let via_layer : @Effect.Effect[String, @Effect.NoError, ClientEnv] = inner_call.catch_(fn(
      err,
    ) {
      let @GraphQL.GraphQLError(kind~, operation~, message~) = err
      @Effect.succeed("\{kind}|\{operation}|\{message}")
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

  let prog : @Effect.Effect[
    (String, String, String, Array[String], Array[String], Int32),
    @GraphQL.GraphQLError,
    ProtoEnv,
  ] = @Effect.gen(g => {
    let client = g.bind(@GraphQL.GraphQLClient::make(group))
    let ok = g.bind(client.execute(repo_by_id, 7))
    let resp_err = g.bind(
      client
      .execute(repo_by_id, 404)
      .catch_(fn(e) {
        let @GraphQL.GraphQLError(kind~, operation~, message~) = e
        @Effect.succeed("\{kind}:\{operation}:\{message}")
      }),
    )
    let enc_err = g.bind(
      client
      .execute(repo_by_id, -1)
      .catch_(fn(e) {
        let @GraphQL.GraphQLError(kind~, operation~, ..) = e
        @Effect.succeed("\{kind}:\{operation}")
      }),
    )
    let partial = g.bind(client.execute_partial(repo_by_id, 404))
    let resolver : @GraphQL.Resolver[Int32, String] = @GraphQL.Resolver::ordered(
      client,
      batch_nodes,
      variables=fn(ids) { ids },
      extract=fn(ns) { ns },
    )
    let batched = g.bind(
      @Effect.all(
        [resolver.request(1), resolver.request(2), resolver.request(1)],
        concurrency=0,
      ),
    )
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

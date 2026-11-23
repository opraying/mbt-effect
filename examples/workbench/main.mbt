///|
let manifest_toml : String =
  #|name = "holt-local"
  #|gridDims = [2, 3]
  #|
  #|[labels]
  #|owner = "ada"
  #|tier = "offline-first"
  #|

///|
struct FsPathEnv {
  fs : @Effect.Provided[@FileSystem.FileSystem]
  path : @Effect.Provided[@Path.Path]
}

///|
impl @FileSystem.HasFileSystem for FsPathEnv with fn file_system_cap(self) {
  self.fs
}

///|
impl @Path.HasPath for FsPathEnv with fn path_cap(self) {
  self.path
}

///|
struct RpcSessionEnv {
  handlers : @Effect.Provided[@Rpc.RpcHandlers]
  scope : @Effect.Provided[@Effect.Scope]
}

///|
impl @Rpc.HasRpcHandlers for RpcSessionEnv with fn rpc_handlers_cap(self) {
  self.handlers
}

///|
impl @Effect.HasScope for RpcSessionEnv with fn scope_cap(self) {
  self.scope
}

///|
struct AiEnv {
  lm : @Effect.Provided[@Ai.LanguageModel]
  emb : @Effect.Provided[@Ai.EmbeddingModel]
  tools : @Effect.Provided[@Ai.ToolHandlers]
}

///|
impl @Ai.HasLanguageModel for AiEnv with fn language_model_cap(self) {
  self.lm
}

///|
impl @Ai.HasEmbeddingModel for AiEnv with fn embedding_model_cap(self) {
  self.emb
}

///|
impl @Ai.HasToolHandlers for AiEnv with fn tool_handlers_cap(self) {
  self.tools
}

///|
/// Stage 1: Config + FileSystem + Path + Encoding (TOML + Base64Url).
fn[R : @FileSystem.HasFileSystem + @Path.HasPath] stage_config_and_manifest() -> @Effect.Effect[
  (WorkspaceManifest, String),
  Error,
  R,
] {
  @Effect.gen(g => {
    let provider = @Config.ConfigProvider::from_map({
      "HOLT_WORKSPACE": "holt-local",
      "HOLT_CONCURRENCY": "4",
      "HOLT_OFFLINE": "true",
    })
    let cfg = @Config.zip3(
      @Config.non_empty_string(name="WORKSPACE"),
      @Config.int(name="CONCURRENCY"),
      @Config.bool(name="OFFLINE").with_default(false),
    ).nested("HOLT")
    let (ws_name, workers, offline) = cfg.parse(provider).bind_other(g)
    let path_svc = @Path.path().bind(g)
    let fs = @FileSystem.file_system().bind(g)
    let manifest_path = path_svc.join(["/holt", "holt.toml"])
    let file_name = path_svc.basename(manifest_path)
    let raw_toml = fs.read_file_string(manifest_path).bind_other(g)
    let manifest = @Encoding.decode_toml(raw_toml, workspace_manifest_schema()).bind(
      g,
    )
    let cursor = @Encoding.base64url_encode_string(
      "\{ws_name}:\{manifest.dims.0}x\{manifest.dims.1}:w\{workers}",
    )
    let decoded_cursor = g.try_widen(() => {
      @Encoding.base64url_decode_string(cursor)
    })
    let owner = manifest.labels.get("owner").unwrap_or("-")
    let tier = manifest.labels.get("tier").unwrap_or("-")
    println(
      "1. config+toml: ws=\{manifest.name} file=\{file_name} dims=\{manifest.dims.0}x\{manifest.dims.1} owner=\{owner} tier=\{tier} workers=\{workers} offline=\{offline}",
    )
    println("2. cursor: \{cursor} -> \{decoded_cursor}")
    (manifest, cursor)
  })
}

///|
/// Stage 2: FileSystem-backed KeyValueStore + SchemaStore + CircuitBreaker + Schedule::retry.
fn stage_persistence(
  fs_path_layer : @Effect.Layer[
    FsPathEnv,
    @FileSystem.PlatformError,
    @Effect.NoEnv,
  ],
  seed_tasks : Array[TaskItem],
) -> @Effect.Effect[Unit, Error, @Effect.NoEnv] {
  let fs_kvs_layer : @Effect.Layer[
    @Effect.Provided[@Persistence.KeyValueStore],
    Error,
    @Effect.NoEnv,
  ] = @Persistence.KeyValueStore::file_system_layer("/holt/kv")
    .provide(fs_path_layer)
    .widen()
  let store_prog : @Effect.Effect[
    Int32,
    Error,
    @Effect.Provided[@Persistence.KeyValueStore],
  ] = @Effect.gen(g => {
    let kvs = @Persistence.key_value_store().bind(g)
    let typed = kvs.to_schema_store(@Schema.array_of(task_item_schema()))
    typed.set("seed-tasks", seed_tasks).bind(g)
    let loaded = typed.get("seed-tasks").bind(g)
    loaded.unwrap_or([]).length()
  })

  let cb_layer : @Effect.Layer[
    @Effect.Provided[@Persistence.CircuitBreaker],
    Error,
    @Effect.NoEnv,
  ] = @Persistence.CircuitBreaker::memory_layer(
    trip_policy=@Persistence.TripPolicy::consecutive(2),
    open_millis=30_000,
  )

  let cb_prog : @Effect.Effect[
    (@Persistence.BreakerState, Bool, Int32),
    Error,
    @Effect.Provided[@Persistence.CircuitBreaker],
  ] = @Effect.gen(g => {
    let cb = @Persistence.circuit_breaker().bind(g)
    let down : @Effect.Effect[
      Int32,
      ConnectorFault,
      @Effect.Provided[@Persistence.CircuitBreaker],
    ] = @Effect.fail(UpstreamDown("503"))
    let _ = cb.execute_widen(down, key="cloud-index").exit().bind(g)
    let _ = cb.execute_widen(down, key="cloud-index").exit().bind(g)
    let st = cb.state("cloud-index").bind_other(g)
    let fast_fail = cb
      .execute(@Effect.succeed(1), key="cloud-index")
      .exit()
      .bind(g)
    let blocked = fast_fail is Failure(Fail(@Persistence.CircuitOpen(..)))

    let mut tries : Int32 = 0
    let local_sync : @Effect.Effect[
      Int32,
      ConnectorFault,
      @Effect.Provided[@Persistence.CircuitBreaker],
    ] = @Effect.gen(g2 => {
      tries += 1
      if tries < 3 {
        raise TransientBusy
      }
      @Effect.succeed(tries).bind(g2)
    })
    let synced_after = (local_sync
    |> @Schedule.retry(
      @Schedule.Schedule::recurs(3)
      .both(@Schedule.Schedule::spaced("2 millis"))
      .while_input(e => e is TransientBusy),
    )).bind_map(g, fn(_e) -> Error {
      @Schema.SchemaError(message="unreachable")
    })
    (st, blocked, synced_after)
  })

  @Effect.gen(g => {
    let saved_count = store_prog.provide_layer(fs_kvs_layer).bind(g)
    let (breaker_state, blocked, retries) = cb_prog
      .provide_layer(cb_layer)
      .bind(g)
    println(
      "3. persistence: fs_kvs=\{saved_count} breaker=\{breaker_state} fast_fail=\{blocked} local_tries=\{retries}",
    )
  })
}

///|
/// Stage 3: SqlClient mock + Migrator + SqlSchema (execute_schema + find_all) + transactions.
fn stage_sql(
  seed_tasks : Array[TaskItem],
) -> @Effect.Effect[Array[TaskItem], Error, @Effect.NoEnv] {
  let rows_store : Array[@Sql.Row] = []
  let sql_statements : Array[String] = []
  let sql_layer : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    Error,
    @Effect.NoEnv,
  ] = @Sql.SqlClient::mock_layer_async(fn(sql, params) {
    sql_statements.push(sql)
    if sql.has_prefix("INSERT INTO tasks") {
      let id = match params.get(0) {
        Some(@Sql.Int(n)) => n
        _ => 0
      }
      let title = match params.get(1) {
        Some(@Sql.Text(s)) => s
        _ => ""
      }
      let done = match params.get(2) {
        Some(@Sql.Bool(b)) => b
        _ => false
      }
      rows_store.push(
        @Sql.Row::from_map({
          "id": @Sql.Int(id),
          "title": @Sql.Text(title),
          "done": @Sql.Bool(done),
        }),
      )
      Ok([])
    } else if sql.has_prefix("SELECT id, title, done") {
      let want_done = match params.get(0) {
        Some(@Sql.Bool(b)) => b
        _ => false
      }
      let out : Array[@Sql.Row] = []
      for r in rows_store {
        if r.bool("done") == want_done {
          out.push(r)
        }
      }
      Ok(out)
    } else {
      Ok([])
    }
  })

  let prog : @Effect.Effect[
    Array[TaskItem],
    Error,
    @Effect.Provided[@Sql.SqlClient],
  ] = @Effect.gen(g => {
    let applied = @Sql.run_migrations({
      "0001_create_tasks": @Effect.gen(g2 => {
        let db = @Sql.sql_client().bind(g2)
        db
        .execute("CREATE TABLE tasks (id INT, title TEXT, done BOOL)")
        .bind(g2)
      }),
      "0002_add_span_idx": @Effect.gen(g2 => {
        let db = @Sql.sql_client().bind(g2)
        db.execute("CREATE INDEX idx_tasks_done ON tasks(done)").bind(g2)
      }),
    }).bind_other(g)
    let sql = @Sql.sql_client().bind(g)
    let insert_task = @Sql.execute_schema(request=task_row_schema(), execute=fn(
      enc_wire,
    ) {
      @Effect.gen(g2 => {
        let decoded = task_row_schema()
          .decode(enc_wire)
          .bind_map(g2, e => {
            @Sql.SqlError(kind=@Sql.Unknown, message=e.to_string())
          })
        sql
        .execute_with("INSERT INTO tasks VALUES (?, ?, ?)", [
          decoded.id,
          decoded.title,
          decoded.done,
        ])
        .bind(g2)
      })
    })
    let query_by_done = @Sql.find_all(
      request=@Schema.bool(),
      result=task_row_schema(),
      execute=fn(done_flag) {
        sql.query_with("SELECT id, title, done FROM tasks WHERE done = ?", [
          done_flag,
        ])
      },
    )
    let open_rows = sql
      .with_transaction_widen(
        @Effect.gen(g2 => {
          for t in seed_tasks {
            insert_task(TaskRow::{ id: t.id, title: t.title, done: t.done, }).bind(
              g2,
            )
          }
          query_by_done(false).bind(g2)
        }),
      )
      .bind(g)
    let open_ids = open_rows.map(r => r.id)
    let open_tasks = seed_tasks.filter(t => open_ids.contains(t.id))
    let mig_names = applied.map(p => "\{p.0}_\{p.1}").join(",")
    let open_titles = open_rows.map(r => "#\{r.id}:\{r.title}").join(", ")
    println(
      "4. sql: driver=\{sql.driver()} stmts=\{sql_statements.length()} migrations=[\{mig_names}] open=[\{open_titles}]",
    )
    open_tasks
  })
  prog.provide_layer(sql_layer)
}

///|
/// Stage 4: State (TxRef STM + Cache deduplication + PubSub broadcast) + RpcTest.
fn stage_state_and_rpc(
  tasks : Array[TaskItem],
) -> @Effect.Effect[Unit, Error, @Effect.NoEnv] {
  @Effect.gen(g => {
    let pool_budget = @State.TxRef::make(1000).bind(g)
    let pane_budget = @State.TxRef::make(0).bind(g)
    let remaining = @Effect.gen(g2 => {
        let cur = pool_budget.get().bind(g2)
        pool_budget.set(cur - 350).bind(g2)
        pane_budget.update(n => n + 350).bind(g2)
        pool_budget.get().bind(g2)
      })
      .tx()
      .bind(g)
    let allocated = pane_budget.get().tx().bind(g)

    let mut cache_loads : Int32 = 0
    let snippet_cache : @State.Cache[String, String, @Effect.NoError] = @State.Cache::make(
      capacity=16,
      fn(key) {
        @Effect.sync(fn() {
          cache_loads += 1
          "snippet(\{key})"
        })
      },
    ).bind(g)
    let hit1 = snippet_cache.get("model.mbt").from_infallible().bind(g)
    let _ = snippet_cache.get("model.mbt").from_infallible().bind(g)

    let bus : @State.PubSub[String] = @State.PubSub::unbounded().bind(g)
    let received = @Effect.scoped(
      @Effect.gen(g2 => {
        let sub = bus.subscribe().bind(g2)
        let _ = bus.publish_all(["indexed", "ready"]).bind(g2)
        let m1 = sub.take().bind(g2)
        let m2 = sub.take().bind(g2)
        [m1.unwrap_or(""), m2.unwrap_or("")].join("+")
      }),
    ).bind(g)

    let inspect_rpc = @Rpc.Rpc::infallible(
      "InspectTask",
      payload=@Schema.int(),
      success=task_item_schema(),
    )
    let stream_titles = @Rpc.RpcStream::make(
      "StreamTitles",
      payload=@Schema.int(),
      item=@Schema.string(),
      error=@Schema.string(),
    )
    let rpc_group = @Rpc.RpcGroup::empty()
      .add(inspect_rpc)
      .add_stream(stream_titles)
    let rpc_layer : @Effect.Layer[
      @Effect.Provided[@Rpc.RpcHandlers],
      Error,
      @Effect.NoEnv,
    ] = rpc_group.to_layer([
      inspect_rpc.handler(fn(id) {
        let found = tasks
          .filter(t => t.id == id)
          .get(0)
          .unwrap_or(TaskItem::{
            id,
            title: "none",
            span: (0, 0),
            meta: {},
            done: false,
          })
        @Effect.succeed(found)
      }),
      stream_titles.handler(fn(limit) {
        let names = tasks.filter(t => t.id <= limit).map(t => t.title)
        @Stream.Stream::from_array(names)
      }),
    ])

    let rpc_session : @Effect.Effect[
      (String, Array[String]),
      Error,
      RpcSessionEnv,
    ] = @Effect.gen(g2 => {
      let client = @Rpc.RpcClient::make_test(rpc_group).bind(g2)
      let res = client.call_result(inspect_rpc, 1).bind(g2)
      let inspected = match res {
        Ok(item) => "\{item.title}@\{item.span.0}-\{item.span.1}"
        Err(_) => "rpc-err"
      }
      let streamed = client.call_stream(stream_titles, 3).run_collect().bind(g2)
      (inspected, streamed)
    })
    let (inspected, streamed) = rpc_session
      .scoped_some(fn(
        handlers : @Effect.Provided[@Rpc.RpcHandlers],
        scope,
      ) -> RpcSessionEnv {
        { handlers, scope, }
      })
      .provide_layer(rpc_layer)
      .bind(g)
    let streamed_list = streamed.join(", ")
    println(
      "5. state+rpc: tx=\{allocated}/\{remaining} cache=\{hit1}(loads=\{cache_loads}) pubsub=\{received} rpc=\{inspected} stream=[\{streamed_list}]",
    )
  })
}

///|
/// Stage 5: Ai (Tool + Toolkit + LanguageModel + EmbeddingModel + Chat) + Mcp (JSON-RPC v2025-11-25).
fn stage_ai_and_mcp(
  tasks : Array[TaskItem],
) -> @Effect.Effect[Int32, Error, @Effect.NoEnv] {
  let mut tool_hits : Int32 = 0
  let search_tool = @Ai.Tool::make(
    "search_tasks",
    description="Search open workspace tasks",
    parameters=search_query_schema(),
    success=@Schema.string(),
  )
  let toolkit = @Ai.Toolkit::empty().add(search_tool)
  let handlers_layer : @Effect.Layer[
    @Effect.Provided[@Ai.ToolHandlers],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = toolkit.to_layer([
    search_tool.handler(fn(q) {
      @Effect.sync(fn() {
        tool_hits += 1
        let matched : Array[String] = []
        for t in tasks {
          if t.title.contains(q.query) && matched.length() < q.limit {
            matched.push("#\{t.id}:\{t.title}")
          }
        }
        matched.join(";")
      })
    }),
  ])

  let mut chat_turn : Int32 = 0
  let lm_layer : @Effect.Layer[
    @Effect.Provided[@Ai.LanguageModel],
    Error,
    @Effect.NoEnv,
  ] = @Ai.LanguageModel::mock_layer(fn(available_tools) {
    if available_tools.contains("search_tasks") {
      [
        @Ai.ToolCallJson(
          id="tc-1",
          name="search_tasks",
          params_json="{\"query\":\"Hermes\",\"limit\":2}",
        ),
        @Ai.Text("agent:plan=bundle-hermes"),
      ]
    } else {
      chat_turn += 1
      [@Ai.Text("turn#\{chat_turn}:ready")]
    }
  })
  let emb_layer : @Effect.Layer[
    @Effect.Provided[@Ai.EmbeddingModel],
    Error,
    @Effect.NoEnv,
  ] = @Ai.EmbeddingModel::mock_layer(
    fn(inputs) { inputs.map(fn(s) { [s.length().to_double(), 1.0] }) },
    tokens_per_input=4,
  )
  let ai_layer : @Effect.Layer[AiEnv, Error, @Effect.NoEnv] = @Effect.Layer::merge3(
    lm_layer,
    emb_layer,
    handlers_layer.widen(),
    fn(lm, emb, tools) { AiEnv::{ lm, emb, tools, } },
  )

  let ai_prog : @Effect.Effect[(String, String, String, Int32), Error, AiEnv] = @Effect.gen(g => {
      let prompt = @Ai.Prompt::system("Holt local agent").concat(
        @Ai.Prompt::user("Find Hermes tasks"),
      )
      let agent_res = @Ai.generate_text_with_tools(prompt, toolkit~).bind(g)
      let chat = @Ai.Chat::from_prompt(@Ai.Prompt::system("Holt chat")).bind(g)
      let t1 = chat.generate_text(@Ai.Prompt::user("status?")).bind_other(g)
      let exported = chat.export_json().bind(g)
      let resumed = @Ai.Chat::from_json(exported).bind(g)
      let t2 = resumed.generate_text(@Ai.Prompt::user("next?")).bind_other(g)
      let (vecs, tok_opt) = @Ai.embed_many(tasks.map(t => t.title)).bind_other(
        g,
      )
      (
        agent_res.text,
        "\{t1.text}->\{t2.text}",
        "\{vecs.length()}x\{vecs[0].length()}",
        tok_opt.unwrap_or(0),
      )
    },
  )

  let mcp_regs : @Effect.Layer[
    @Effect.NoEnv,
    @Effect.NoError,
    @Effect.Provided[@Mcp.McpServer],
  ] = @Effect.Layer::merge2(
    @Mcp.toolkit_layer(toolkit, handlers_layer),
    @Mcp.resource_layer(
      uri="holt://workspace/manifest",
      name="manifest",
      @Effect.succeed("holt-local@2x3"),
    ),
    fn(a, _b) { a },
  )

  let mcp_prog : @Effect.Effect[
    (String, String, String),
    Error,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let client = @Mcp.make_test_client(mcp_regs.widen(), fn(_scope, mcp) { mcp }).bind(
      g,
    )
    client.ping().bind_other(g)
    let tools = client.list_tool_names().bind_other(g)
    let args_json = search_query_schema()
      .encode_json(SearchQuery::{ query: "Schema", limit: 2, })
      .bind_other(g)
    let roundtripped_query = search_query_schema()
      .decode_json(args_json)
      .bind_other(g)
    let (texts, is_err) = client
      .call_tool_text(
        name="search_tasks",
        arguments_json=g.try_widen(() => {
          search_query_schema().encode_json_sync(roundtripped_query)
        }),
      )
      .bind_other(g)
    let res_body = client
      .read_resource_text("holt://workspace/manifest")
      .bind_other(g)
    let joined_texts = texts.join(",")
    (tools.join(","), "\{joined_texts} (err=\{is_err})", res_body.join(","))
  })

  @Effect.gen(g => {
    let (agent_txt, chat_txt, emb_dims, emb_toks) = ai_prog
      .provide_layer(ai_layer)
      .bind(g)
    let (mcp_tools, mcp_call, mcp_res) = (mcp_prog |> @Effect.scoped).bind(g)
    println(
      "6. ai: \{agent_txt} chat=\{chat_txt} embed=\{emb_dims} tokens=\{emb_toks}",
    )
    println("7. mcp: tools=[\{mcp_tools}] call=\{mcp_call} resource=\{mcp_res}")
    tool_hits
  })
}

///|
/// Stage 6: Atom (Registry + family with PaneKey struct + batch diamond + runtime action + kvs_atom).
fn stage_atoms(
  open_tasks : Array[TaskItem],
) -> @Effect.Effect[Unit, Error, @Effect.NoEnv] {
  let frames : Frames = { tasks: [], }
  let registry = @Atom.Registry::make(schedule_task=fn(task) {
    frames.tasks.push(task)
  })
  let pane_focus = @Atom.family(fn(key : PaneKey) {
    @Atom.state("\{key.workspace}:pane#\{key.pane}:idle").keep_alive()
  })
  let all_tasks = @Atom.state(([] : Array[TaskItem])).keep_alive()
  let open_only = @Atom.derived(get => get.get(all_tasks).filter(t => !t.done))
  let banner = @Atom.derived(get => {
    let total = get.get(all_tasks).length()
    let open_n = get.get(open_only).length()
    let p1 = get.get(pane_focus({ workspace: "holt-local", pane: 1, }))
    "\{open_n}/\{total} open @ \{p1}"
  })
  let kvs_layer : @Effect.Layer[
    @Effect.Provided[@Persistence.KeyValueStore],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Persistence.KeyValueStore::memory_layer()
  let rt = @Atom.runtime(kvs_layer)
  let prefs_atom = @Persistence.kvs_atom(
    rt,
    key="holt:prefs",
    schema=workspace_prefs_schema(),
    default_value=fn() {
      WorkspacePrefs::{ active_model: "holt-small", max_tokens: 2048, }
    },
  ).keep_alive()
  let save_snapshot = rt.action(fn(tag : String, _get) {
    @Effect.gen(g => {
      let kvs = @Persistence.key_value_store().bind(g)
      kvs.set("holt:snapshot", tag).or_else_succeed(fn() { () }).bind(g)
      "saved:" + tag
    })
  })

  let seen_banners : Array[String] = []
  let stops = [
    registry.mount(prefs_atom),
    registry.mount(save_snapshot),
    registry.subscribe(banner, s => seen_banners.push(s)),
  ]

  @Effect.gen(g => {
    for _ in 0..<10 {
      frames.flush()
      @Effect.sleep(1).bind(g)
    }
    @Atom.batch(fn() {
      registry.set(all_tasks, open_tasks)
      registry.set(
        pane_focus({ workspace: "holt-local", pane: 1, }),
        "holt-local:pane#1:active",
      )
    })
    // Lookup with a fresh PaneKey literal resolves to the exact same Atom:
    let memo_hit = registry.get(
      pane_focus({ workspace: "holt-local", pane: 1, }),
    )
    registry.set(prefs_atom, WorkspacePrefs::{
      active_model: "holt-coder-v4",
      max_tokens: 8192,
    })
    registry.set(save_snapshot, "rev-1")
    let mut action_out = "pending"
    for _ in 0..<50 {
      frames.flush()
      if registry.get(save_snapshot).value() is Some(done_val) {
        action_out = done_val
        break
      }
      @Effect.sleep(1).bind(g)
    }
    let final_prefs = registry.get(prefs_atom)
    println(
      "8. atom: batches=\{seen_banners.length()} banner=\"\{seen_banners[0]}\" family=\{memo_hit} prefs=\{final_prefs.active_model}@\{final_prefs.max_tokens} action=\{action_out}",
    )
    for stop in stops {
      stop()
    }
    registry.dispose()
    frames.flush()
    @Effect.sleep(@Effect.millis(2)).bind(g)
  })
}

///|
/// Stage 7: Encoding (NDJSON stream -> FileSystem -> NDJSON decode) + Observe (Clock, Logger, Tracer, Metric).
fn[R : @FileSystem.HasFileSystem] stage_ndjson_and_observe(
  manifest : WorkspaceManifest,
  tasks : Array[TaskItem],
  tool_hits : Int32,
  cursor : String,
) -> @Effect.Effect[Unit, Error, R] {
  let events : Array[WorkspaceEvent] = [
    Booted(workspace=manifest.name, panes=manifest.dims),
    TaskIndexed(task=tasks[0]),
    ToolInvoked(tool="search_tasks", hits=tool_hits),
    Checkpoint(cursor~),
  ]
  let logs : Array[String] = []
  let logger = @Observe.Logger::make(entry => {
    let sec = (entry.timestamp_ms / 1000.0).to_int()
    logs.push("\{entry.level}@\{sec}:\{entry.message}")
  })
  let (tracer, read_spans) = @Observe.Tracer::collector()
  let event_counter = @Observe.Counter::make("holt_events_total")

  let traced : @Effect.Effect[Array[WorkspaceEvent], Error, R] = @Effect.gen(g => {
    @Observe.annotate_current_span("workspace", manifest.name).bind(g)
    let fs = @FileSystem.file_system().bind(g)
    let src : @Stream.Stream[WorkspaceEvent, @Effect.NoError, R] = @Stream.Stream::from_array(
      events,
    )
    let encoded_chunks = @Encoding.ndjson_encode(src, workspace_event_schema())
      .run_collect()
      .bind(g)
    let ndjson_body = encoded_chunks.join("")
    fs.write_file_string("/holt/events.ndjson", ndjson_body).bind_other(g)
    let disk_text = fs.read_file_string("/holt/events.ndjson").bind_other(g)
    let raw_lines : @Stream.Stream[String, @Effect.NoError, R] = @Stream.Stream::from_array([
        disk_text,
      ],
    )
    let decoded = @Encoding.ndjson_decode(raw_lines, workspace_event_schema())
      .run_collect()
      .bind(g)
    event_counter.add(decoded.length().to_double()).bind(g)
    @Observe.log_info("ndjson-committed").bind(g)
    decoded
  })

  let log_layer : @Effect.Layer[@Effect.NoEnv, Error, R] = @Observe.Logger::layer([
      logger,
    ],
  )
  let instrumented : @Effect.Effect[Array[WorkspaceEvent], Error, R] = (traced
  |> @Observe.with_span("workbench.ndjson", kind=@Observe.Internal)
  |> @Observe.with_tracer(tracer)
  |> @Observe.with_clock(@Observe.Clock::constant(1_700_000_000_000.0))
  |> @Observe.with_minimum_log_level(@Observe.Info)).provide_layer_some(
    log_layer,
    fn(env : R, _no_env) { env },
  )

  @Observe.with_fresh_metrics(
    @Effect.gen(g => {
      let roundtripped = instrumented.bind(g)
      let count = event_counter.count().bind(g)
      let spans = read_spans()
      let span_desc = spans
        .map(s => {
          let ws = s.attributes.get("workspace").unwrap_or("-")
          "\{s.name}(\{s.kind},ws=\{ws})"
        })
        .join(",")
      let summaries = roundtripped.map(ev => ev.summary()).join(" | ")
      let log_list = logs.join(",")
      println("9. ndjson: " + summaries)
      println(
        "10. observe: metric=\{count.to_int()} spans=[\{span_desc}] logs=[\{log_list}]",
      )
    }),
  )
}

///|
fn main {
  let fs = @FileSystem.memory(files={ "/holt/holt.toml": manifest_toml })
  let fs_path_layer : @Effect.Layer[
    FsPathEnv,
    @FileSystem.PlatformError,
    @Effect.NoEnv,
  ] = @Effect.Layer::merge2(@FileSystem.layer(fs), @Path.posix_layer(), fn(
    fs,
    path,
  ) {
    FsPathEnv::{ fs, path, }
  })
  let seed_tasks : Array[TaskItem] = [
    {
      id: 1,
      title: "Derive Schema codecs",
      span: (1, 48),
      meta: { "priority": "high" },
      done: false,
    },
    {
      id: 2,
      title: "Bundle Hermes workbench",
      span: (50, 120),
      meta: { "priority": "critical" },
      done: false,
    },
    {
      id: 3,
      title: "Bootstrap workspace",
      span: (1, 12),
      meta: { "priority": "done" },
      done: true,
    },
  ]

  let program : @Effect.Effect[Unit, Error, @Effect.NoEnv] = @Effect.gen(g => {
    println("holt workbench: boot")
    let (manifest, cursor) = stage_config_and_manifest()
      .provide_layer(fs_path_layer.widen())
      .bind(g)
    stage_persistence(fs_path_layer, seed_tasks).bind(g)
    let open_tasks = stage_sql(seed_tasks).bind(g)
    stage_state_and_rpc(open_tasks).bind(g)
    let tool_hits = stage_ai_and_mcp(open_tasks).bind(g)
    stage_atoms(open_tasks).bind(g)
    stage_ndjson_and_observe(manifest, open_tasks, tool_hits, cursor)
    .provide_layer(fs_path_layer.widen())
    .bind(g)
  })

  let done : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = program
    .exit()
    .map(exit => {
      match exit {
        Success(_) => println("holt workbench: ok")
        Failure(Fail(e)) => println("holt workbench: failed: " + e.to_string())
        Failure(_) => println("holt workbench: died")
      }
    })
  ignore(done.run_fork())
}

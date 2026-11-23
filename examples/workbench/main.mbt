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
struct KvsOnly {
  kvs : @Effect.Provided[@Persistence.KeyValueStore]
}

///|
impl @Persistence.HasKeyValueStore for KvsOnly with fn key_value_store_cap(self) {
  self.kvs
}

///|
struct CbOnly {
  cb : @Effect.Provided[@Persistence.CircuitBreaker]
}

///|
impl @Persistence.HasCircuitBreaker for CbOnly with fn circuit_breaker_cap(self) {
  self.cb
}

///|
struct RpcHandlersOnly {
  handlers : @Effect.Provided[@Rpc.RpcHandlers]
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
struct McpOnly {
  mcp : @Effect.Provided[@Mcp.McpServer]
}

///|
impl @Mcp.HasMcpServer for McpOnly with fn mcp_server_cap(self) {
  self.mcp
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
    let (ws_name, workers, offline) = g.bind_map(cfg.parse(provider), fn(
      e,
    ) -> Error {
      e
    })
    let path_svc = g.bind(@Path.path())
    let fs = g.bind(@FileSystem.file_system())
    let manifest_path = path_svc.join(["/holt", "holt.toml"])
    let file_name = path_svc.basename(manifest_path)
    let raw_toml = g.bind_map(fs.read_file_string(manifest_path), fn(
      e,
    ) -> Error {
      e
    })
    let manifest = g.bind(
      @Encoding.decode_toml(raw_toml, workspace_manifest_schema()),
    )
    let cursor = @Encoding.base64url_encode_string(
      "\{ws_name}:\{manifest.dims.0}x\{manifest.dims.1}:w\{workers}",
    )
    let decoded_cursor = try @Encoding.base64url_decode_string(cursor) catch {
      e => {
        let err : Error = e
        raise err
      }
    } noraise {
      s => s
    }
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
  let fs_kvs_layer : @Effect.Layer[KvsOnly, Error, @Effect.NoEnv] = @Persistence.KeyValueStore::file_system_layer(
      "/holt/kv",
    )
    .provide(fs_path_layer)
    .prove(fn(kvs) { KvsOnly::{ kvs, } })
    .widen()
  let store_prog : @Effect.Effect[Int32, Error, KvsOnly] = @Effect.gen(g => {
    let kvs = g.bind(@Persistence.key_value_store())
    let typed = kvs.to_schema_store(@Schema.array_of(task_item_schema()))
    g.bind(typed.set("seed-tasks", seed_tasks))
    let loaded = g.bind(typed.get("seed-tasks"))
    loaded.unwrap_or([]).length()
  })

  let cb_layer : @Effect.Layer[CbOnly, Error, @Effect.NoEnv] = @Persistence.CircuitBreaker::memory_layer(
    trip_policy=@Persistence.TripPolicy::consecutive(2),
    open_millis=30_000,
  ).prove(fn(cb) { CbOnly::{ cb, } })

  let cb_prog : @Effect.Effect[
    (@Persistence.BreakerState, Bool, Int32),
    Error,
    CbOnly,
  ] = @Effect.gen(g => {
    let cb = g.bind(@Persistence.circuit_breaker())
    let down : @Effect.Effect[Int32, ConnectorFault, CbOnly] = @Effect.fail(
      UpstreamDown("503"),
    )
    let _ = g.bind(cb.execute_widen(down, key="cloud-index").exit())
    let _ = g.bind(cb.execute_widen(down, key="cloud-index").exit())
    let st = g.bind(cb.state("cloud-index").widen())
    let fast_fail = g.bind(
      cb.execute(@Effect.succeed(1), key="cloud-index").exit(),
    )
    let blocked = fast_fail is Failure(Fail(@Persistence.CircuitOpen(..)))

    let mut tries : Int32 = 0
    let local_sync : @Effect.Effect[Int32, ConnectorFault, CbOnly] = @Effect.gen(g2 => {
        tries += 1
        if tries < 3 {
          raise TransientBusy
        }
        g2.bind(@Effect.succeed(tries))
      },
    )
    let synced_after = g.bind_map(
      local_sync
      |> @Schedule.retry(
        @Schedule.Schedule::recurs(3)
        .both(@Schedule.Schedule::spaced(1))
        .while_input(e => e is TransientBusy),
      ),
      fn(_e) -> Error { @Schema.SchemaError(message="unreachable") },
    )
    (st, blocked, synced_after)
  })

  @Effect.gen(g => {
    let saved_count = g.bind(store_prog.provide_layer(fs_kvs_layer))
    let (breaker_state, blocked, retries) = g.bind(
      cb_prog.provide_layer(cb_layer),
    )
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
  let sql_layer : @Effect.Layer[@Sql.SqlClientEnv, Error, @Effect.NoEnv] = @Sql.SqlClient::mock_layer_async(fn(
      sql,
      params,
    ) {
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
    },
  ).prove(fn(sql) { @Sql.SqlClientEnv::{ sql, } })

  let prog : @Effect.Effect[Array[TaskItem], Error, @Sql.SqlClientEnv] = @Effect.gen(g => {
      let applied = g.bind_map(
        @Sql.run_migrations({
          "0001_create_tasks": @Effect.gen(g2 => {
            let db = g2.bind(@Sql.sql_client())
            g2.bind(
              db.execute("CREATE TABLE tasks (id INT, title TEXT, done BOOL)"),
            )
          }),
          "0002_add_span_idx": @Effect.gen(g2 => {
            let db = g2.bind(@Sql.sql_client())
            g2.bind(db.execute("CREATE INDEX idx_tasks_done ON tasks(done)"))
          }),
        }),
        fn(e) -> Error { e },
      )
      let sql = g.bind(@Sql.sql_client())
      let insert_task = @Sql.execute_schema(request=task_row_schema(), execute=fn(
        enc_wire,
      ) {
        @Effect.gen(g2 => {
          let decoded = g2.bind_map(task_row_schema().decode(enc_wire), e => {
            @Sql.SqlError(kind=@Sql.Unknown, message=e.to_string())
          })
          g2.bind(
            sql.execute("INSERT INTO tasks VALUES (?, ?, ?)", params=[
              @Sql.Int(decoded.id),
              @Sql.Text(decoded.title),
              @Sql.Bool(decoded.done),
            ]),
          )
        })
      })
      let query_by_done = @Sql.find_all(
        request=@Schema.bool(),
        result=task_row_schema(),
        execute=fn(done_flag) {
          sql.query("SELECT id, title, done FROM tasks WHERE done = ?", params=[
            @Sql.Bool(done_flag),
          ])
        },
      )
      let open_rows = g.bind(
        sql.with_transaction_widen(
          @Effect.gen(g2 => {
            for t in seed_tasks {
              g2.bind(
                insert_task(TaskRow::{ id: t.id, title: t.title, done: t.done, }),
              )
            }
            g2.bind(query_by_done(false))
          }),
        ),
      )
      let open_ids = open_rows.map(r => r.id)
      let open_tasks = seed_tasks.filter(t => open_ids.contains(t.id))
      let mig_names = applied.map(p => "\{p.0}_\{p.1}").join(",")
      let open_titles = open_rows.map(r => "#\{r.id}:\{r.title}").join(", ")
      println(
        "4. sql: driver=\{sql.driver()} stmts=\{sql_statements.length()} migrations=[\{mig_names}] open=[\{open_titles}]",
      )
      open_tasks
    },
  )
  prog.provide_layer(sql_layer)
}

///|
/// Stage 4: State (TxRef STM + Cache deduplication + PubSub broadcast) + RpcTest.
fn stage_state_and_rpc(
  tasks : Array[TaskItem],
) -> @Effect.Effect[Unit, Error, @Effect.NoEnv] {
  @Effect.gen(g => {
    let pool_budget = g.bind(@State.TxRef::make(1000))
    let pane_budget = g.bind(@State.TxRef::make(0))
    let remaining = g.bind(
      @Effect.gen(g2 => {
        let cur = g2.bind(pool_budget.get())
        g2.bind(pool_budget.set(cur - 350))
        g2.bind(pane_budget.update(n => n + 350))
        g2.bind(pool_budget.get())
      }).tx(),
    )
    let allocated = g.bind(pane_budget.get().tx())

    let mut cache_loads : Int32 = 0
    let snippet_cache : @State.Cache[String, String, @Effect.NoError] = g.bind(
      @State.Cache::make(capacity=16, fn(key) {
        @Effect.sync(fn() {
          cache_loads += 1
          "snippet(\{key})"
        })
      }),
    )
    let hit1 = g.bind(snippet_cache.get("model.mbt").from_infallible())
    let _ = g.bind(snippet_cache.get("model.mbt").from_infallible())

    let bus : @State.PubSub[String] = g.bind(@State.PubSub::unbounded())
    let received = g.bind(
      @Effect.scoped(
        @Effect.gen(g2 => {
          let sub = g2.bind(bus.subscribe())
          let _ = g2.bind(bus.publish_all(["indexed", "ready"]))
          let m1 = g2.bind(sub.take())
          let m2 = g2.bind(sub.take())
          [m1.unwrap_or(""), m2.unwrap_or("")].join("+")
        }),
      ),
    )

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
    let rpc_layer : @Effect.Layer[RpcHandlersOnly, Error, @Effect.NoEnv] = rpc_group
      .to_layer([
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
      .prove(fn(handlers) { RpcHandlersOnly::{ handlers, } })

    let rpc_session : @Effect.Effect[
      (String, Array[String]),
      Error,
      RpcSessionEnv,
    ] = @Effect.gen(g2 => {
      let client = g2.bind(@Rpc.RpcClient::make_test(rpc_group))
      let res = g2.bind(client.call_result(inspect_rpc, 1))
      let inspected = match res {
        Ok(item) => "\{item.title}@\{item.span.0}-\{item.span.1}"
        Err(_) => "rpc-err"
      }
      let streamed = g2.bind(client.call_stream(stream_titles, 3).run_collect())
      (inspected, streamed)
    })
    let (inspected, streamed) = g.bind(
      rpc_session
      .scoped_some(fn(rest : RpcHandlersOnly, scope) -> RpcSessionEnv {
        { handlers: rest.handlers, scope, }
      })
      .provide_layer(rpc_layer),
    )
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
      let agent_res = g.bind(@Ai.generate_text_with_tools(prompt, toolkit~))
      let chat = g.bind(@Ai.Chat::from_prompt(@Ai.Prompt::system("Holt chat")))
      let t1 = g.bind_map(chat.generate_text(@Ai.Prompt::user("status?")), fn(
        e,
      ) -> Error {
        e
      })
      let exported = g.bind(chat.export_json())
      let resumed = g.bind(@Ai.Chat::from_json(exported))
      let t2 = g.bind_map(resumed.generate_text(@Ai.Prompt::user("next?")), fn(
        e,
      ) -> Error {
        e
      })
      let (vecs, tok_opt) = g.bind_map(
        @Ai.embed_many(tasks.map(t => t.title)),
        fn(e) -> Error { e },
      )
      (
        agent_res.text,
        "\{t1.text}->\{t2.text}",
        "\{vecs.length()}x\{vecs[0].length()}",
        tok_opt.unwrap_or(0),
      )
    },
  )

  let mcp_regs : @Effect.Layer[@Effect.NoEnv, @Effect.NoError, McpOnly] = @Effect.Layer::merge2(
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
    let client = g.bind(
      @Mcp.make_test_client(mcp_regs.widen(), fn(_scope, mcp) {
        McpOnly::{ mcp, }
      }),
    )
    g.bind_map(client.ping(), fn(e) -> Error { e })
    let tools = g.bind_map(client.list_tool_names(), fn(e) -> Error { e })
    let (texts, is_err) = g.bind_map(
      client.call_tool_text(
        name="search_tasks",
        arguments_json="{\"query\":\"Schema\",\"limit\":2}",
      ),
      fn(e) -> Error { e },
    )
    let res_body = g.bind_map(
      client.read_resource_text("holt://workspace/manifest"),
      fn(e) -> Error { e },
    )
    let joined_texts = texts.join(",")
    (tools.join(","), "\{joined_texts} (err=\{is_err})", res_body.join(","))
  })

  @Effect.gen(g => {
    let (agent_txt, chat_txt, emb_dims, emb_toks) = g.bind(
      ai_prog.provide_layer(ai_layer),
    )
    let (mcp_tools, mcp_call, mcp_res) = g.bind(mcp_prog |> @Effect.scoped)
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
  let kvs_layer : @Effect.Layer[KvsOnly, @Effect.NoError, @Effect.NoEnv] = @Persistence.KeyValueStore::memory_layer().prove(fn(
      kvs,
    ) {
      KvsOnly::{ kvs, }
    },
  )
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
      let kvs = g.bind(@Persistence.key_value_store())
      g.bind(
        kvs.set("holt:snapshot", tag).catch_(fn(_) { @Effect.succeed(()) }),
      )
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
      g.bind(@Effect.sleep(1))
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
      g.bind(@Effect.sleep(1))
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
    g.bind(@Effect.sleep(2))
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
    g.bind(@Observe.annotate_current_span("workspace", manifest.name))
    let fs = g.bind(@FileSystem.file_system())
    let src : @Stream.Stream[WorkspaceEvent, @Effect.NoError, R] = @Stream.Stream::from_array(
      events,
    )
    let encoded_chunks = g.bind(
      @Encoding.ndjson_encode(src, workspace_event_schema()).run_collect(),
    )
    let ndjson_body = encoded_chunks.join("")
    g.bind_map(fs.write_file_string("/holt/events.ndjson", ndjson_body), fn(
      e,
    ) -> Error {
      e
    })
    let disk_text = g.bind_map(fs.read_file_string("/holt/events.ndjson"), fn(
      e,
    ) -> Error {
      e
    })
    let raw_lines : @Stream.Stream[String, @Effect.NoError, R] = @Stream.Stream::from_array([
        disk_text,
      ],
    )
    let decoded = g.bind(
      @Encoding.ndjson_decode(raw_lines, workspace_event_schema()).run_collect(),
    )
    g.bind(event_counter.add(decoded.length().to_double()))
    g.bind(@Observe.log_info("ndjson-committed"))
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
      let roundtripped = g.bind(instrumented)
      let count = g.bind(event_counter.count())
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
    let (manifest, cursor) = g.bind(
      stage_config_and_manifest().provide_layer(fs_path_layer.widen()),
    )
    g.bind(stage_persistence(fs_path_layer, seed_tasks))
    let open_tasks = g.bind(stage_sql(seed_tasks))
    g.bind(stage_state_and_rpc(open_tasks))
    let tool_hits = g.bind(stage_ai_and_mcp(open_tasks))
    g.bind(stage_atoms(open_tasks))
    g.bind(
      stage_ndjson_and_observe(manifest, open_tasks, tool_hits, cursor).provide_layer(
        fs_path_layer.widen(),
      ),
    )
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

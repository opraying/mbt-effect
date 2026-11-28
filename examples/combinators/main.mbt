///|
/// Stage 1: service tags and environment proofs, with local and FileSystem capabilities.
fn[R : HasAuditLog + HasUserDirectory + @FileSystem.HasFileSystem] stage_services_and_env() -> @Effect.Effect[
  Unit,
  Error,
  R,
] {
  @Effect.gen(g => {
    let u1 = UserDirectory::lookup_(1).bind_other(g)
    let miss = UserDirectory::lookup_(99).bind_other(g) catch {
      Missing(id) => "missing#\{id}"
      other => raise other
    }
    AuditLog::record_("loaded:\{u1}").from_infallible().bind(g)
    AuditLog::record_("miss:\{miss}").from_infallible().bind(g)
    let fs = @FileSystem.file_system().bind(g)
    let files = fs.read_directory("/demo").bind_other(g)
    let audit = AuditLog::entries_().from_infallible().bind(g)
    let dir = user_directory().bind(g)
    let files_s = files.join(",")
    let audit_s = audit.join(",")
    println(
      "1. services+env: prefix=\{dir.prefix} u1=\{u1} miss=\{miss} files=[\{files_s}] audit=[\{audit_s}]",
    )
  })
}

///|
/// Stage 2: Core `Effect` collection, racing, and interruption-masking combinators.
fn stage_effect_combinators() -> @Effect.Effect[Unit, Error, @Effect.NoEnv] {
  @Effect.gen(g => {
    let (passes, fails) = @Effect.partition([0, 1, 2, 3, 4], fn(n, _i) {
        if n % 2 == 0 {
          @Effect.fail(Invalid(n))
        } else {
          @Effect.succeed(n * 10)
        }
      })
      .from_infallible()
      .bind(g)
    let validated_exit : @Effect.Exit[Array[Int32], Array[DemoErr]] = @Effect.validate(
        [1, 2, 3, 4],
        fn(n, _i) {
          if n % 2 == 0 {
            @Effect.fail(Invalid(n))
          } else {
            @Effect.succeed(n)
          }
        },
      )
      .exit()
      .from_infallible()
      .bind(g)
    let validated_errs = match validated_exit {
      Failure(Fail(errs)) => errs.map(fn(e) { "\{e}" }).join(",")
      _ => "unexpected"
    }
    let sum = @Effect.reduce([10, 20, 30], 0, fn(acc, x, i) {
        @Effect.succeed(acc + x + i)
      })
      .from_infallible()
      .bind(g)
    let first_gt2 = @Effect.find_first([1, 2, 3, 4], fn(n, _i) {
        @Effect.succeed(n > 2)
      })
      .from_infallible()
      .bind(g)
    let filtered = @Effect.filter_map([1, 2, 3, 4], fn(n) {
        if n % 2 == 0 {
          @Effect.succeed(Some("v\{n}"))
        } else {
          @Effect.succeed(None)
        }
      })
      .from_infallible()
      .bind(g)
    let fallback_ok = @Effect.first_success_of([
      @Effect.fail(Missing(1)),
      @Effect.fail(Missing(2)),
      @Effect.succeed("primary-ok"),
    ]).bind_other(g)
    let raced = @Effect.race_all_first([
        @Effect.sleep(500).map(fn(_) { "slow" }),
        @Effect.succeed("fast"),
      ])
      .from_infallible()
      .bind(g)
    let masked_val = @Effect.interruptible_mask(fn(restore) {
        let a : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = restore.apply(
          @Effect.succeed(20),
        )
        let b : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = restore.apply(
          @Effect.succeed(22),
        )
        a.flat_map(fn(x) { b.map(fn(y) { x + y }) })
      })
      .uninterruptible()
      .from_infallible()
      .bind(g)
    let pass_str = passes.map(fn(n) { n.to_string() }).join(",")
    let fail_str = fails.map(fn(e) { "\{e}" }).join(",")
    let filtered_s = filtered.join(",")
    println(
      "2. effect: partition=([\{pass_str}],[\{fail_str}]) validate=[\{validated_errs}] reduce=\{sum} find=\{first_gt2.unwrap_or(-1)} filter_map=[\{filtered_s}] first_ok=\{fallback_ok} race=\{raced} mask=\{masked_val}",
    )
  })
}

///|
/// Stage 3: Request batching (`BatchRequest` + `BatchResolver::make_batched` + `Effect.request`).
fn stage_batching(
  users_layer : @Effect.Layer[
    @Effect.Provided[UserDirectory],
    Error,
    @Effect.NoEnv,
  ],
) -> @Effect.Effect[Unit, Error, @Effect.NoEnv] {
  let batch_sizes : Array[Int32] = []
  let resolver : @Effect.BatchResolver[
    Int32,
    String,
    DemoErr,
    @Effect.Provided[UserDirectory],
  ] = @Effect.BatchResolver::make_batched(fn(ids) {
      user_directory().map(fn(dir) {
        batch_sizes.push(ids.length())
        Array::makei(ids.length(), fn(i) { "\{dir.prefix}-\{ids[i]}" })
      })
    })
    .batch_n(2)
    .with_span("demo-user-batch")
  let prog : @Effect.Effect[
    Array[String],
    Error,
    @Effect.Provided[UserDirectory],
  ] = @Effect.gen(g => {
    let cached = resolver
      .with_cache(capacity=16, strategy=@Effect.CacheStrategy::Lru)
      .bind(g)
    let fetched = @Effect.all(
      [
        @Effect.request(@Effect.BatchRequest::make("User", 1, key="1"), cached),
        @Effect.request(@Effect.BatchRequest::make("User", 2, key="2"), cached),
        @Effect.request(@Effect.BatchRequest::make("User", 3, key="3"), cached),
      ],
      concurrency=0,
    ).bind_other(g)
    let repeat = @Effect.request(
      @Effect.BatchRequest::make("User", 1, key="1"),
      cached,
    ).bind_other(g)
    fetched.push(repeat)
    fetched
  })
  @Effect.gen(g => {
    let results = prog.provide_layer(users_layer).bind(g)
    let results_s = results.join(",")
    let sizes = batch_sizes.map(fn(n) { n.to_string() }).join(",")
    println("3. batching: results=[\{results_s}] batches=[\{sizes}]")
  })
}

///|
/// Stage 4: `Stream` pagination, unfolding, typed `CallbackQueue`, `switch_map`, lazy `Iter`, `buffer`, `flatten`.
fn stage_stream_combinators() -> @Effect.Effect[Unit, Error, @Effect.NoEnv] {
  @Effect.gen(g => {
    let paged = @Stream.Stream::paginate(1, fn(page) {
        let next : Int32? = if page < 3 { Some(page + 1) } else { None }
        @Effect.succeed(("p\{page}", next))
      })
      .run_collect()
      .from_infallible()
      .bind(g)
    let unfolded = @Stream.Stream::unfold_pure(1, fn(n) {
        if n <= 3 {
          Some((n * 10, n + 1))
        } else {
          None
        }
      })
      .run_collect()
      .from_infallible()
      .bind(g)
    let cb_ok : @Stream.Stream[Int32, DemoErr, @Effect.NoEnv] = @Stream.Stream::callback(
      fn(queue) {
        @Effect.gen(g2 => {
          ignore(queue.offer(10).bind(g2))
          ignore(queue.offer_all([20, 30]).bind(g2))
          queue.end().bind(g2)
        })
      },
      buffer_size=8,
      strategy=@Effect.BackpressureStrategy::Suspend,
    )
    let cb_vals = cb_ok.run_collect().bind_other(g)
    let cb_fail : @Stream.Stream[Int32, DemoErr, @Effect.NoEnv] = @Stream.Stream::callback(fn(
        queue,
      ) {
        @Effect.gen(g2 => {
          ignore(queue.offer(1).bind(g2))
          ignore(queue.fail(StreamAbort("halt")).bind(g2))
        })
      },
    )
    let cb_err = match cb_fail.run_collect().exit().from_infallible().bind(g) {
      Failure(Fail(e)) => "\{e}"
      _ => "unexpected"
    }
    let switched = @Stream.Stream::from_array([1, 2, 3])
      .switch_map(fn(n) {
        if n < 3 {
          @Stream.Stream::from_effect(@Effect.sleep(500).map(fn(_) { n }))
        } else {
          @Stream.Stream::from_array([n * 100])
        }
      })
      .run_collect()
      .from_infallible()
      .bind(g)
    let mut seq = 0
    let lazy_iter = Iter(fn() {
      seq += 1
      Some(seq)
    })
    let from_iter = @Stream.Stream::from_iterator_succeed(
        lazy_iter,
        max_chunk_size=1,
      )
      .take(4)
      .run_collect()
      .from_infallible()
      .bind(g)
    let nested : @Stream.Stream[
      @Stream.Stream[Int32, @Effect.NoError, @Effect.NoEnv],
      @Effect.NoError,
      @Effect.NoEnv,
    ] = @Stream.Stream::from_array([
      @Stream.Stream::from_array([1, 2]),
      @Stream.Stream::from_array([3, 4]),
    ])
    let flat_buf = nested
      .flatten(concurrency=@Effect.Concurrency::Bounded(1))
      .buffer(2, strategy=@Effect.BackpressureStrategy::Suspend)
      .run_collect()
      .from_infallible()
      .bind(g)
    let fmt_ints = fn(xs : Array[Int32]) {
      xs.map(fn(n) { n.to_string() }).join(",")
    }
    let paged_s = paged.join(",")
    println(
      "4. stream: paginate=[\{paged_s}] unfold=[\{fmt_ints(unfolded)}] callback=[\{fmt_ints(cb_vals)}] cb_err=\{cb_err} switch=[\{fmt_ints(switched)}] iter=[\{fmt_ints(from_iter)}] flat_buf=[\{fmt_ints(flat_buf)}]",
    )
  })
}

///|
/// Stage 5: `Schedule` retry fallback, metadata tapping, min/max, and typed pair combinators.
fn stage_schedule_combinators() -> @Effect.Effect[Unit, Error, @Effect.NoEnv] {
  @Effect.gen(g => {
    let mut tries = 0
    let failing : @Effect.Effect[String, DemoErr, @Effect.NoEnv] = @Effect.defer_(fn() {
        tries += 1
        @Effect.fail(Transient("try#\{tries}"))
      },
    )
    let recovered = (failing
      |> @Schedule.retry_or_else(@Schedule.Schedule::recurs(2), fn(err, count) {
        @Effect.succeed("fallback(\{err},retries=\{count})")
      }))
      .from_infallible()
      .bind(g)

    let tap_log : Array[String] = []
    let tapped = @Schedule.Schedule::recurs(2).tap(fn(meta) {
      @Effect.sync(fn() {
        tap_log.push("\{meta.attempt}:\{meta.input}->\{meta.output}")
      })
    })
    let mut seq = 0
    let tick : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.sync(fn() {
        seq += 1
        "v\{seq}"
      },
    )
    ignore((tick |> @Schedule.repeat(tapped)).from_infallible().bind(g))

    let mut min_runs = 0
    let mut max_runs = 0
    let count_min : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.sync(fn() {
        min_runs += 1
        min_runs
      },
    )
    let count_max : @Effect.Effect[Int32, @Effect.NoError, @Effect.NoEnv] = @Effect.sync(fn() {
        max_runs += 1
        max_runs
      },
    )
    ignore(
      (count_min
      |> @Schedule.repeat(
        @Schedule.Schedule::min([
          @Schedule.Schedule::recurs(1),
          @Schedule.Schedule::recurs(3),
        ]),
      ))
      .from_infallible()
      .bind(g),
    )
    ignore(
      (count_max
      |> @Schedule.repeat(
        @Schedule.Schedule::max([
          @Schedule.Schedule::recurs(1),
          @Schedule.Schedule::recurs(3),
        ]),
      ))
      .from_infallible()
      .bind(g),
    )

    let both_pairs : Array[String] = []
    let both_sched = @Schedule.Schedule::recurs(2)
      .both_pair(@Schedule.Schedule::recurs(4).map(fn(i) { "s\{i}" }))
      .tap_output(fn(p) {
        @Effect.sync(fn() { both_pairs.push("\{p.0}:\{p.1}") })
      })
    ignore(
      (@Effect.succeed(0) |> @Schedule.repeat(both_sched))
      .from_infallible()
      .bind(g),
    )

    let either_sched = @Schedule.Schedule::recurs(1).either_pair(
      @Schedule.Schedule::recurs(3).map(fn(i) { "r\{i}" }),
    )
    let (e_left, e_right) = (@Effect.succeed(0)
      |> @Schedule.repeat(either_sched))
      .from_infallible()
      .bind(g)
    let left_s = match e_left {
      Some(n) => n.to_string()
      None => "None"
    }
    let right_s = e_right.unwrap_or("None")
    let tap_s = tap_log.join(",")
    let both_s = both_pairs.join(",")
    println(
      "5. schedule: retry_or_else=\{recovered} tap=[\{tap_s}] min_runs=\{min_runs} max_runs=\{max_runs} both=[\{both_s}] either_final=(\{left_s},\{right_s})",
    )
  })
}

///|
/// Stage 6: Mock `HttpClient` middleware/retry + `Cli` command/subcommand dispatch.
fn stage_http_and_cli(
  audit_layer : @Effect.Layer[@Effect.Provided[AuditLog], Error, @Effect.NoEnv],
) -> @Effect.Effect[Unit, Error, @Effect.NoEnv] {
  @Effect.gen(g => {
    let mut http_attempts = 0
    let tapped_urls : Array[String] = []
    let client = @Http.HttpClient::make(fn(req) {
        http_attempts += 1
        let trace_hdr = req.headers().get("x-trace").unwrap_or("-")
        if http_attempts < 3 {
          Ok(@Http.HttpClientResponse::mock(req, status=503, body="retry"))
        } else {
          Ok(
            @Http.HttpClientResponse::mock(
              req,
              status=201,
              body="created:\{trace_hdr}",
            ),
          )
        }
      })
      .map_request_effect(fn(req) {
        @Effect.succeed(req.set_header("x-trace", "ai-docs"))
      })
      .tap_request(fn(req) {
        @Effect.sync(fn() { tapped_urls.push(req.url()) })
      })
      .filter_status(fn(code) { code == 201 })
      .retry_transient(
        schedule=@Schedule.Schedule::recurs(4).delays(),
        retry_on=@Http.RetryOn::ErrorsAndResponses,
      )
    let res = client.get("https://mock.local/items").bind_other(g)
    let body = res.text().bind_other(g)

    let cli_out : Array[String] = []
    let name_flag = @Cli.Flag::string("name").with_default("world")
    let times_flag = @Cli.Flag::int("times").with_default(1)
    let greet_cmd : @Cli.Command[@Effect.NoError, @Effect.Provided[AuditLog]] = @Cli.CommandSpec::make2(
        "greet",
        name_flag.param(),
        times_flag.param(),
      )
      .with_description("Greet a user")
      .with_alias("hi")
      .with_handler(fn(cfg) {
        let (name, times) = cfg
        AuditLog::record_("cli:greet:\{name}x\{times}").map(fn(_) {
          cli_out.push("greet:\{name}x\{times}")
        })
      })
    let status_cmd : @Cli.Command[@Effect.NoError, @Effect.Provided[AuditLog]] = @Cli.Command::make(
        "status",
      )
      .with_alias("st")
      .with_handler(fn() {
        AuditLog::record_("cli:status").map(fn(_) { cli_out.push("status:ok") })
      })
    let root : @Cli.Command[@Effect.NoError, @Effect.Provided[AuditLog]] = @Cli.Command::make(
        "demo",
      )
      .with_description("Effect combinators CLI")
      .with_subcommands_view([greet_cmd, status_cmd])
    root
    .run_with_args(version="1.0.0", ["hi", "--name", "Ada", "--times", "2"])
    .provide_layer(audit_layer)
    .bind(g)
    root
    .run_with_args(version="1.0.0", ["st"])
    .provide_layer(audit_layer)
    .bind(g)

    let cli_s = cli_out.join(",")
    println(
      "6. http+cli: status=\{res.status()} body=\{body} attempts=\{http_attempts} tapped=\{tapped_urls.length()} cli=[\{cli_s}]",
    )
  })
}

///|
/// Stage 7: `ToDateTimeInput` (`DateTimeParts` + `Int64`), `DateTime::to_parts_utc`, `Duration::parts`, `ToByteSize`, and `Layer::upstream_reference` (`LogLevel` & `Ai.PreliminaryBuffer`).
fn stage_data_fs_observe() -> @Effect.Effect[Unit, Error, @Effect.NoEnv] {
  @Effect.gen(g => {
    let dt_parts = @Data.date_time_make_zoned_unsafe(
      @Data.DateTimeParts::new(
        year=2025,
        month=1,
        day=15,
        hours=12,
        minutes=30,
        seconds=0,
        millis=0,
      ),
      time_zone="UTC",
    )
    let dt_i64 = @Data.date_time_make_zoned_unsafe(
      1736944200000L,
      time_zone="UTC",
    )
    let bs_str = @FileSystem.byte_size_from_input_unsafe("2 KiB")
    let bs_i64 = @FileSystem.byte_size_from_input_unsafe(4096L)

    let log_layer : @Effect.Layer[@Effect.NoEnv, Error, @Effect.NoEnv] = @Effect.Layer::upstream_reference(
      @Effect.MinimumLogLevel(@Effect.LogLevel::Warn),
    )
    let trace_layer : @Effect.Layer[@Effect.NoEnv, Error, @Effect.NoEnv] = @Effect.Layer::upstream_reference(
      @Observe.MinimumTraceLevel(@Effect.LogLevel::Debug),
    )
    let min_log_ov : @Effect.Effect[
      @Effect.MinimumLogLevel?,
      Error,
      @Effect.NoEnv,
    ] = @Effect.upstream_reference_override()
    let log_val = @Effect.minimum_log_level().provide_layer(log_layer).bind(g)
    let log_ov = min_log_ov
      .provide_layer(log_layer)
      .bind(g)
      .map(fn(x) { x.0.to_string() })
      .unwrap_or("None")
    let trace_val = @Observe.minimum_trace_level()
      .provide_layer(trace_layer)
      .bind(g)

    let ai_buf_layer : @Effect.Layer[@Effect.NoEnv, Error, @Effect.NoEnv] = @Effect.Layer::upstream_reference(
      @Ai.PreliminaryBuffer::Bounded(4),
    )
    let ai_buf_val = @Ai.preliminary_buffer()
      .provide_layer(ai_buf_layer)
      .bind(g)

    let utc_parts = dt_parts.to_date_time().to_parts_utc()
    let dur_parts = @Effect.Duration::millis(125_450).parts()
    let bs_fmt = bs_str.format(
      options=@FileSystem.FormatOptions::from_json(
        Json::object({ "system": Json::string("iec") }),
      ),
    )
    println(
      "7. data+fs+refs: dt_parts=\{dt_parts.format_iso()} dt_i64=\{dt_i64.format_iso()} utc=\{utc_parts.year()}-\{utc_parts.month()}-\{utc_parts.day()}(wd=\{utc_parts.week_day()}) dur=\{dur_parts.minutes()}m\{dur_parts.seconds()}s\{dur_parts.millis()}ms bytes=\{bs_fmt}/\{bs_i64.to_number_unsafe().to_int()} log=\{log_val.0}(ov=\{log_ov}) trace=\{trace_val.0} ai_buf=\{ai_buf_val}",
    )
  })
}

///|
/// Stage 8: `State` dynamic-TTL `Cache`/`Pool` + `Stats` getters & `PlatformNode` `File`/`DirectoryEntry`.
/// Exercises real Node `FileSystem` handles inside a scoped temp dir (auto-cleaned on scope exit,
/// printing only deterministic relative names/sizes so output never leaks host temp paths).
fn stage_state_and_file_handles() -> @Effect.Effect[Unit, Error, @Effect.NoEnv] {
  @Effect.gen(g => {
    let mut cache_loads = 0
    let cache : @State.Cache[String, String, DemoErr] = @State.cache_make_with_ttl(
        capacity=8,
        lookup=fn(k) {
          @Effect.sync(fn() {
            cache_loads += 1
            "cached:\{k}#\{cache_loads}"
          })
        },
        time_to_live=fn(exit, _k) {
          match exit {
            Success(_) => "5 minutes"
            Failure(_) => "100 millis"
          }
        },
      )
      .from_infallible()
      .bind(g)
    let c1 = cache.get("k1").bind_other(g)
    let c2 = cache.get("k1").bind_other(g)

    let mut conn_seq = 0
    let pool_work : @Effect.Effect[
      (String, Int32, Int32, Int32, Int32, Int32),
      Error,
      @Effect.ScopeOnly,
    ] = @Effect.gen(sg => {
      let pool : @State.Pool[String, @Effect.NoError] = @State.Pool::make_with_ttl(
          acquire=@Effect.sync(fn() {
            conn_seq += 1
            "conn#\{conn_seq}"
          }),
          min=1,
          max=3,
          time_to_live="1 minute",
        )
        .from_infallible()
        .bind(sg)
      pool
      .use_(fn(conn) {
        pool
        .stats()
        .map(fn(st) {
          (conn, st.idle(), st.used(), st.pending(), st.min(), st.max())
        })
      })
      .from_infallible()
      .bind(sg)
    })
    let (pool_conn, st_idle, st_used, st_pending, st_min, st_max) = pool_work
      .scoped()
      .bind(g)

    let node_fs_work : @Effect.Effect[
      (Int32, String, String),
      @FileSystem.PlatformError,
      @Effect.Provided[@FileSystem.FileSystem],
    ] = @Effect.gen(fg => {
      let fs = @FileSystem.file_system().bind(fg)
      let scoped_io : @Effect.Effect[
        (Int32, String, String),
        @FileSystem.PlatformError,
        @Effect.ScopeOnly,
      ] = @Effect.gen(sg => {
        let tmp_dir = fs
          .make_temp_directory_scoped(prefix="mbt-combinators-")
          .bind(sg)
        let file = fs
          .open_(tmp_dir + "/note.txt", flag=@FileSystem.OpenFlag::WPlus)
          .bind(sg)
        file.write_all(b"effect-v4").bind(sg)
        file.sync().bind(sg)
        let info = file.stat().bind(sg)
        ignore(file.seek(0L, @FileSystem.SeekMode::Start).bind(sg))
        let content = match file.read_alloc(32).bind(sg) {
          Some(bs) => @utf8.decode(bs) catch { _ => "<invalid-utf8>" }
          None => ""
        }
        let entries = fs.read_directory_entries(tmp_dir).bind(sg)
        let entry_list = entries
          .map(fn(e) { "\{e.name()}:\{e.kind()}:\{e.is_file()}" })
          .join(",")
        (info.size().to_int(), content, entry_list)
      })
      scoped_io.scoped().bind(fg)
    })
    let (file_size, file_content, dir_entries) = node_fs_work
      .provide_layer(@PlatformNode.file_system_layer())
      .bind_other(g)

    println(
      "8. state+file: cache=\{c1}/\{c2}(loads=\{cache_loads}) pool=\{pool_conn}(idle=\{st_idle},used=\{st_used},pending=\{st_pending},min=\{st_min},max=\{st_max}) file=note.txt(\{file_size}B:\{file_content}) entries=[\{dir_entries}]",
    )
  })
}

///|
fn main {
  let audit_buf : Array[String] = []
  let audit_layer : @Effect.Layer[
    @Effect.Provided[AuditLog],
    Error,
    @Effect.NoEnv,
  ] = AuditLog::layer_succeed(AuditLog::{
    record: fn(msg) { @Effect.sync(fn() { audit_buf.push(msg) }) },
    entries: fn() { @Effect.sync(fn() { audit_buf.copy() }) },
  })
  let users_layer : @Effect.Layer[
    @Effect.Provided[UserDirectory],
    Error,
    @Effect.NoEnv,
  ] = UserDirectory::layer_succeed(UserDirectory::{
    prefix: "usr",
    lookup: fn(id) {
      match id {
        1 => @Effect.succeed("Ada")
        2 => @Effect.succeed("Grace")
        _ => @Effect.fail(Missing(id))
      }
    },
  })
  let fs = @FileSystem.memory(files={ "/demo/readme.txt": "hello" })
  let fs_layer : @Effect.Layer[
    @Effect.Provided[@FileSystem.FileSystem],
    Error,
    @Effect.NoEnv,
  ] = @FileSystem.layer(fs)
  let showcase_layer : @Effect.Layer[ShowcaseEnv, Error, @Effect.NoEnv] = @Effect.Layer::merge3(
    audit_layer,
    users_layer,
    fs_layer,
    fn(audit, users, fs) { ShowcaseEnv::{ audit, users, fs, } },
  )

  let program : @Effect.Effect[Unit, Error, @Effect.NoEnv] = @Effect.gen(g => {
    println("combinators showcase: start")
    stage_services_and_env().provide_layer(showcase_layer).bind(g)
    stage_effect_combinators().bind(g)
    stage_batching(users_layer).bind(g)
    stage_stream_combinators().bind(g)
    stage_schedule_combinators().bind(g)
    stage_http_and_cli(audit_layer).bind(g)
    stage_data_fs_observe().bind(g)
    stage_state_and_file_handles().bind(g)
  })

  let done : @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] = program
    .exit()
    .map(fn(exit) {
      match exit {
        Success(_) => println("combinators showcase: ok")
        Failure(Fail(e)) =>
          println("combinators showcase: failed: " + e.to_string())
        Failure(_) => println("combinators showcase: died")
      }
    })
  ignore(done.run_fork())
}

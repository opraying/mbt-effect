///|
test "SqlClickhouse: typed layer_url and layer_url_timeout construct lazily and discharge HasSqlClient" {
  let pw = @Providers.Redacted::make("ch-secret")
  let l1 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlClickhouse.layer_url(
    "http://127.0.0.1:8123",
    database="default",
    username="default",
    password=pw,
    disable_initial_ping=true,
    max_open_connections=4,
  )
  let l2 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlClickhouse.layer_url_timeout(
    "http://127.0.0.1:8123",
    @Effect.seconds(10),
    disable_initial_ping=true,
  )
  let cfg = @SqlClickhouse.clickhouse_config("http://127.0.0.1:8123")
  let _l3 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    Error,
    @Effect.NoEnv,
  ] = @SqlClickhouse.clickhouse_client_layer(cfg)

  let prog : @Effect.Effect[
    Array[@Sql.Row],
    @Sql.SqlError,
    @Effect.Provided[@Sql.SqlClient],
  ] = @Effect.gen(g => {
    let sql = @Sql.sql_client().bind(g)
    sql.query("SELECT 1").bind(g)
  })
  let _d1 : @Effect.Effect[Array[@Sql.Row], @Sql.SqlError, @Effect.NoEnv] = prog.provide_layer(
    l1,
  )
  let _d2 : @Effect.Effect[Array[@Sql.Row], @Sql.SqlError, @Effect.NoEnv] = prog.provide_layer(
    l2,
  )
}

///|
async test "SqlClickhouse: ClickhouseMigrator make, from_glob, and MigrationError" {
  let err = @SqlClickhouse.clickhouse_migrator_migration_error(
    "import err",
    kind="ImportError",
  )
  assert_eq(err.tag(), "MigrationError")
  assert_eq(err.message(), "import err")

  let ran : Array[String] = []
  let mock_sql = @Sql.SqlClient::mock_layer_async(fn(sql, _params) {
    ran.push(sql)
    Ok([])
  })
  let loader : @Effect.Effect[
    Array[@Sql.ResolvedMigration],
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ] = @SqlClickhouse.clickhouse_migrator_from_glob({
    "0001_events.mts": fn() -> @Effect.Effect[
      Unit,
      @Sql.SqlError,
      @Effect.Provided[@Sql.SqlClient],
    ] {
      @Sql.sql_client().flat_map(fn(sql) {
        sql.execute("CREATE TABLE events (id Int32)")
      })
    },
  })
  let run = @SqlClickhouse.clickhouse_migrator_make()
  let applied = run(@SqlClickhouse.MigratorOptions::make(loader)).provide_layer(
      mock_sql,
    )
    |> @Async.wait
  assert_eq(applied, [(1.0, "events")])
  assert_true(ran.contains("CREATE TABLE events (id Int32)"))
}

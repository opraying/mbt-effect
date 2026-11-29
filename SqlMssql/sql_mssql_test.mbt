///|
test "SqlMssql: typed layer_server constructs lazily and discharges HasSqlClient" {
  let password = @Providers.Redacted::make("sa-secret")
  let layer : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlMssql.layer_server(
    "127.0.0.1",
    port=1433,
    database="master",
    username="sa",
    password~,
    encrypt=true,
    trust_server=false,
    connect_timeout=@Effect.seconds(5),
    max_connections=4,
  )
  let cfg = @SqlMssql.mssql_config("127.0.0.1", database="master")
  let _l2 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlMssql.mssql_client_layer(cfg)

  let prog : @Effect.Effect[
    Array[@Sql.Row],
    @Sql.SqlError,
    @Effect.Provided[@Sql.SqlClient],
  ] = @Effect.gen(g => {
    let sql = @Sql.sql_client().bind(g)
    sql.query("SELECT 1").bind(g)
  })
  let _discharged : @Effect.Effect[
    Array[@Sql.Row],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = prog.provide_layer(layer)
}

///|
async test "SqlMssql: defaultParameterTypes and MssqlMigrator make/from_glob/MigrationError" {
  let param_types = @SqlMssql.mssql_client_default_parameter_types()
  assert_true(param_types.contains("string"))
  assert_true(param_types.contains("number"))
  assert_true(param_types.contains("bigint"))
  assert_true(param_types.contains("boolean"))
  assert_true(param_types.contains("Date"))
  assert_true(param_types.contains("Uint8Array"))
  assert_true(param_types.contains("Int8Array"))
  assert_true(param_types.contains("null"))
  let str_dt = param_types["string"]
  let p = @SqlMssql.Parameter::make("username", str_dt)
  assert_eq(p.name(), "username")

  let err = @SqlMssql.mssql_migrator_migration_error("dup", kind="Duplicates")
  assert_eq(err.tag(), "MigrationError")
  assert_eq(err.message(), "dup")

  let ran : Array[String] = []
  let mock_sql = @Sql.SqlClient::mock_layer_async(fn(sql, _params) {
    ran.push(sql)
    Ok([])
  })
  let loader : @Effect.Effect[
    Array[@Sql.ResolvedMigration],
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ] = @SqlMssql.mssql_migrator_from_glob({
    "0001_init.ts": fn() -> @Effect.Effect[
      Unit,
      @Sql.SqlError,
      @Effect.Provided[@Sql.SqlClient],
    ] {
      @Sql.sql_client().flat_map(fn(sql) {
        sql.execute("CREATE TABLE accounts (id INT)")
      })
    },
  })
  let run = @SqlMssql.mssql_migrator_make()
  let applied = run(@SqlMssql.MigratorOptions::make(loader)).provide_layer(
      mock_sql,
    )
    |> @Async.wait
  assert_eq(applied, [(1.0, "init")])
  assert_true(ran.contains("CREATE TABLE accounts (id INT)"))
}

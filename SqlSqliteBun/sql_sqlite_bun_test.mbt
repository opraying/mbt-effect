///|
test "SqlSqliteBun: typed layer_filename and layer_memory construct lazily and discharge HasSqlClient" {
  let l1 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlSqliteBun.layer_filename(
    "/tmp/test-bun.sqlite",
    create=true,
    read_only=false,
    busy_timeout=@Effect.seconds(5),
  )
  let l2 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlSqliteBun.layer_memory(disable_wal=true)
  let _cfg = @SqlSqliteBun.sqlite_config(":memory:")
  let _l3 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlSqliteBun.sqlite_client_layer(filename=":memory:")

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
async test "SqlSqliteBun: SqliteMigrator make, from_glob, and MigrationError" {
  let err = @SqlSqliteBun.sqlite_migrator_migration_error(
    "failed",
    kind="Failed",
  )
  assert_eq(err.tag(), "MigrationError")
  assert_eq(err.message(), "failed")

  let ran : Array[String] = []
  let mock_sql = @Sql.SqlClient::mock_layer_async(fn(sql, _params) {
    ran.push(sql)
    Ok([])
  })
  let loader : @Effect.Effect[
    Array[@Sql.ResolvedMigration],
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ] = @SqlSqliteBun.sqlite_migrator_from_glob({
    "0001_notes.mjs": fn() -> @Effect.Effect[
      Unit,
      @Sql.SqlError,
      @Effect.Provided[@Sql.SqlClient],
    ] {
      @Sql.sql_client().flat_map(fn(sql) {
        sql.execute("CREATE TABLE notes (id INTEGER)")
      })
    },
  })
  let run = @SqlSqliteBun.sqlite_migrator_make()
  let applied = run(@SqlSqliteBun.MigratorOptions::make(loader)).provide_layer(
      mock_sql,
    )
    |> @Async.wait
  assert_eq(applied, [(1.0, "notes")])
  assert_true(ran.contains("CREATE TABLE notes (id INTEGER)"))
}

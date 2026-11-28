///|
test "SqlSqliteRn: typed layer_filename constructs lazily and discharges HasSqlClient" {
  let key = @Providers.Redacted::make("rn-enc-key")
  let layer : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlSqliteRn.layer_filename(
    "app.db",
    location="default",
    encryption_key=key,
  )
  let _cfg = @SqlSqliteRn.sqlite_config("app.db")
  let _l2 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlSqliteRn.sqlite_client_layer(filename="app.db")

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
async test "SqlSqliteRn: SqliteMigrator make, from_glob, and MigrationError" {
  let err = @SqlSqliteRn.sqlite_migrator_migration_error(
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
  ] = @SqlSqliteRn.sqlite_migrator_from_glob({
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
  let run = @SqlSqliteRn.sqlite_migrator_make()
  let applied = run(@SqlSqliteRn.MigratorOptions::make(loader)).provide_layer(
      mock_sql,
    )
    |> @Async.wait
  assert_eq(applied, [(1.0, "notes")])
  assert_true(ran.contains("CREATE TABLE notes (id INTEGER)"))
}

///|
extern "js" fn ffi_mock_sql_storage() -> @SqlSqliteDo.SqlStorage =
  #| () => ({
  #|   exec(sql, ..._params) {
  #|     const rows = [{ sql }];
  #|     return {
  #|       toArray: () => rows,
  #|       columnNames: ["sql"],
  #|       [Symbol.iterator]: () => rows[Symbol.iterator](),
  #|     };
  #|   },
  #| })

///|
test "SqlSqliteDo: typed layer_db constructs lazily and discharges HasSqlClient" {
  let db = ffi_mock_sql_storage()
  let layer : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlSqliteDo.layer_db(db)
  let _cfg = @SqlSqliteDo.sqlite_config_db(db)
  let _l2 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlSqliteDo.sqlite_client_layer(db~)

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
async test "SqlSqliteDo: SqliteMigrator make, from_glob, and MigrationError" {
  let err = @SqlSqliteDo.sqlite_migrator_migration_error(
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
  ] = @SqlSqliteDo.sqlite_migrator_from_glob({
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
  let run = @SqlSqliteDo.sqlite_migrator_make()
  let applied = run(@SqlSqliteDo.MigratorOptions::make(loader)).provide_layer(
      mock_sql,
    )
    |> @Async.wait
  assert_eq(applied, [(1.0, "notes")])
  assert_true(ran.contains("CREATE TABLE notes (id INTEGER)"))
}

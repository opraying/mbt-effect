///|
async test "SqlSqliteNode: real :memory: SQLite queries, transactions, and HasSqlClient discharge" {
  let layer : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlSqliteNode.layer_memory(busy_timeout=@Effect.seconds(2))

  let prog : @Effect.Effect[
    (String, Int32, Bool),
    @Sql.SqlError,
    @Effect.Provided[@Sql.SqlClient],
  ] = @Effect.gen(g => {
    let sql = @Sql.sql_client().bind(g)
    sql
    .execute("CREATE TABLE items (id INTEGER PRIMARY KEY, name TEXT NOT NULL)")
    .bind(g)
    sql
    .with_transaction(
      sql.execute_with("INSERT INTO items (id, name) VALUES (?, ?)", [
        1, "alpha",
      ]),
    )
    .bind(g)
    let rollback_exit : @Effect.Exit[Unit, @Sql.SqlError] = sql
      .with_transaction(
        @Effect.gen(tx => {
          sql
          .execute_with("INSERT INTO items (id, name) VALUES (?, ?)", [
            2, "beta",
          ])
          .bind(tx)
          @Effect.fail(@Sql.SqlError(kind=@Sql.Unknown, message="abort tx")).bind(
            tx,
          )
        }),
      )
      .exit()
      .bind(g)
    let rows = sql.query("SELECT id, name FROM items ORDER BY id").bind(g)
    (
      rows[0].string("name"),
      rows.length(),
      rollback_exit is Failure(Fail(@Sql.SqlError(..))),
    )
  })

  assert_eq(prog.provide_layer(layer) |> @Async.wait, ("alpha", 1, true))
}

///|
async test "SqlSqliteNode: SqliteMigrator make, from_glob, and MigrationError" {
  let err = @SqlSqliteNode.sqlite_migrator_migration_error(
    "failed",
    kind="Failed",
  )
  assert_eq(err.tag(), "MigrationError")
  assert_eq(err.message(), "failed")

  let layer : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlSqliteNode.layer_memory()
  let loader : @Effect.Effect[
    Array[@Sql.ResolvedMigration],
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ] = @SqlSqliteNode.sqlite_migrator_from_glob({
    "0001_notes.mjs": fn() -> @Effect.Effect[
      Unit,
      @Sql.SqlError,
      @Effect.Provided[@Sql.SqlClient],
    ] {
      @Sql.sql_client().flat_map(fn(sql) {
        sql.execute("CREATE TABLE notes (id INTEGER PRIMARY KEY, body TEXT)")
      })
    },
    "0002_seed.mjs": fn() -> @Effect.Effect[
      Unit,
      @Sql.SqlError,
      @Effect.Provided[@Sql.SqlClient],
    ] {
      @Sql.sql_client().flat_map(fn(sql) {
        sql.execute("INSERT INTO notes (body) VALUES ('ok')")
      })
    },
  })
  let run = @SqlSqliteNode.sqlite_migrator_make()
  let opts = @SqlSqliteNode.MigratorOptions::make(loader)
  let prog : @Effect.Effect[
    (Array[(Double, String)], Array[(Double, String)], Array[@Sql.Row]),
    Error,
    @Effect.Provided[@Sql.SqlClient],
  ] = @Effect.gen(g => {
    let first = run(opts).bind(g)
    let second = run(opts).bind(g)
    let sql = (
      @Sql.sql_client() :
      @Effect.Effect[@Sql.SqlClient, Error, @Effect.Provided[@Sql.SqlClient]]).bind(
      g,
    )
    let rows = (
        sql.query("SELECT id, body FROM notes ORDER BY id") :
        @Effect.Effect[
          Array[@Sql.Row],
          @Sql.SqlError,
          @Effect.Provided[@Sql.SqlClient],
        ])
      .map_error(fn(e) -> Error { e })
      .bind(g)
    (first, second, rows)
  })
  let (first, second, rows) = prog.provide_layer(
      layer.map_error(fn(e) -> Error { e }),
    )
    |> @Async.wait
  assert_eq(first, [(1.0, "notes"), (2.0, "seed")])
  assert_eq(second, [])
  assert_eq(rows.length(), 1)
  assert_eq(rows[0].string("body"), "ok")
}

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

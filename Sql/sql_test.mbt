///|
struct UserRow {
  id : Int32
  name : String
}

///|
async test "Sql: SqlClient parameterized queries, transactions + rollback, and SqlSchema" {
  let executed : Array[String] = []
  let layer = @Sql.SqlClient::mock_layer_async(fn(sql, params) {
    executed.push(sql)
    if sql.has_prefix("SELECT") {
      let min_id = match params.get(0) {
        Some(@Sql.Int(n)) => n
        _ => 0
      }
      let all = [
        @Sql.Row::from_map({ "id": @Sql.Int(1), "name": @Sql.Text("Ada") }),
        @Sql.Row::from_map({ "id": @Sql.Int(2), "name": @Sql.Text("Grace") }),
      ]
      let filtered : Array[@Sql.Row] = []
      for r in all {
        if r.int("id") >= min_id {
          filtered.push(r)
        }
      }
      Ok(filtered)
    } else if sql == "FAIL_ME" {
      Err("boom")
    } else {
      Ok([])
    }
  }).prove(fn(sql) { @Sql.SqlClientEnv::{ sql, } })

  let user_schema : @Schema.Schema[UserRow, @Schema.Wire] = @Schema.struct2(
    fn(id, name) -> UserRow { { id, name } },
    @Schema.field("id", @Schema.int(), fn(u) { u.id }),
    @Schema.field("name", @Schema.string(), fn(u) { u.name }),
  )

  let prog : @Effect.Effect[(String, Bool), Error, @Sql.SqlClientEnv] = @Effect.gen(g => {
      let sql = g.bind(@Sql.sql_client())
      let find_users = @Sql.find_all(
        request=@Schema.int(),
        result=user_schema,
        execute=fn(min_id) {
          sql.query(
            "SELECT id, name FROM users WHERE id >= ?",
            params=[@Sql.Int(min_id)],
          )
        },
      )
      let users = g.bind(sql.with_transaction_widen(find_users(2)))
      let tx_fail = g.bind(
        sql.with_transaction(sql.execute("FAIL_ME")).exit(),
      )
      let rolled_back = tx_fail is Failure(Fail(@Sql.SqlError(..)))
      (users[0].name, rolled_back)
    },
  )

  assert_eq(prog.provide_layer(layer) |> @Async.wait, ("Grace", true))
  assert_eq(executed, [
    "BEGIN", "SELECT id, name FROM users WHERE id >= ?", "COMMIT", "BEGIN", "FAIL_ME",
    "ROLLBACK",
  ])
}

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
    fn(id, name) -> UserRow { { id, name, } },
    @Schema.field("id", @Schema.int(), fn(u) { u.id }),
    @Schema.field("name", @Schema.string(), fn(u) { u.name }),
  )

  let prog : @Effect.Effect[(String, Bool), Error, @Sql.SqlClientEnv] = @Effect.gen(g => {
      let sql = g.bind(@Sql.sql_client())
      let find_users = @Sql.find_all(
        request=@Schema.int(),
        result=user_schema,
        execute=fn(min_id) {
          sql.query("SELECT id, name FROM users WHERE id >= ?", params=[
            @Sql.Int(min_id),
          ])
        },
      )
      let users = g.bind(sql.with_transaction_widen(find_users(2)))
      let tx_fail = g.bind(sql.with_transaction(sql.execute("FAIL_ME")).exit())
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

///|
async test "Sql: ToSqlParam query_with/execute_with/stream_with, Row indexing, and Provided[SqlClient]" {
  let captured_params : Array[Array[@Sql.SqlParam]] = []
  let raw_layer = @Sql.SqlClient::mock_layer_async(fn(_sql, params) {
    captured_params.push(params)
    Ok([
      @Sql.Row::from_map({
        "id": @Sql.Int(7),
        "title": @Sql.Text("moonbit"),
        "score": @Sql.Float(9.5),
        "active": @Sql.Bool(true),
        "payload": @Sql.Blob(b"\xca\xfe"),
        "big": @Sql.BigInt(9007199254740993L),
        "empty": @Sql.Null,
      }),
    ])
  })

  let opt_note : String? = Some("hello")
  let opt_missing : Int32? = None
  let prog : @Effect.Effect[
    Array[@Sql.Row],
    @Sql.SqlError,
    @Effect.Provided[@Sql.SqlClient],
  ] = @Effect.gen(g => {
    let sql = g.bind(@Sql.sql_client())
    g.bind(
      sql.execute_with("INSERT INTO items VALUES (?, ?, ?, ?, ?, ?, ?)", [
        7, 9007199254740993L, 9.5, true, "moonbit", b"\xca\xfe", opt_missing,
      ]),
    )
    let _streamed = g.bind(
      sql
      .stream_with("SELECT * FROM items WHERE note = ?", [opt_note])
      .run_collect(),
    )
    g.bind(
      sql.query_with("SELECT * FROM items WHERE id = ? AND note = ?", [
        7, opt_note,
      ]),
    )
  })

  let rows = prog.provide_layer(raw_layer) |> @Async.wait
  let row = rows[0]
  assert_eq(row["title"], @Sql.Text("moonbit"))
  assert_eq(row["big"], @Sql.BigInt(9007199254740993L))
  assert_eq(row["missing_col"], @Sql.Null)
  assert_eq(row.bytes("payload"), b"\xca\xfe")
  assert_eq(row.opt_bytes("payload"), Some(b"\xca\xfe"))
  assert_eq(row.opt_bytes("empty"), None)
  assert_eq(row.opt_double("score"), Some(9.5))
  assert_eq(row.opt_double("empty"), None)
  assert_eq(row.opt_bool("active"), Some(true))
  assert_eq(row.opt_bool("empty"), None)
  assert_eq(row.has("title"), true)
  assert_eq(row.has("missing_col"), false)
  assert_true(row.keys().contains("payload"))

  assert_eq(captured_params[0], [
    @Sql.Int(7),
    @Sql.BigInt(9007199254740993L),
    @Sql.Float(9.5),
    @Sql.Bool(true),
    @Sql.Text("moonbit"),
    @Sql.Blob(b"\xca\xfe"),
    @Sql.Null,
  ])
  assert_eq(@Sql.SqlParam::Int(42).to_string(), "Int(42)")
  assert_eq(
    @Sql.SqlError(kind=@Sql.Syntax, message="bad sql"),
    @Sql.SqlError(kind=@Sql.Syntax, message="bad sql"),
  )
}

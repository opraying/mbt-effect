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
      let sql = @Sql.sql_client().bind(g)
      let find_users = @Sql.find_all(
        request=@Schema.int(),
        result=user_schema,
        execute=fn(min_id) {
          sql.query("SELECT id, name FROM users WHERE id >= ?", params=[
            @Sql.Int(min_id),
          ])
        },
      )
      let users = sql.with_transaction_widen(find_users(2)).bind(g)
      let tx_fail = sql.with_transaction(sql.execute("FAIL_ME")).exit().bind(g)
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
    let sql = @Sql.sql_client().bind(g)
    sql
    .execute_with("INSERT INTO items VALUES (?, ?, ?, ?, ?, ?, ?)", [
      7, 9007199254740993L, 9.5, true, "moonbit", b"\xca\xfe", opt_missing,
    ])
    .bind(g)
    let _streamed = sql
      .stream_with("SELECT * FROM items WHERE note = ?", [opt_note])
      .run_collect()
      .bind(g)
    sql
    .query_with("SELECT * FROM items WHERE id = ? AND note = ?", [7, opt_note])
    .bind(g)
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

///|
priv struct SqlUserRow {
  id : Int32
  name : String
}

///|
async test "Sql: find_one and batched SqlResolver::find_by_id eliminate N+1 queries" {
  let batch_calls : Array[Array[Int32]] = []
  let mock_layer : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    Error,
    @Effect.NoEnv,
  ] = @Sql.SqlClient::mock_layer_async(fn(sql, params) {
    if sql == "FIND_ONE" {
      let id = match params[0] {
        @Sql.Int(n) => n
        _ => 0
      }
      if id == 1 {
        Ok([
          @Sql.Row::from_map({ "id": @Sql.Int(1), "name": @Sql.Text("alice") }),
        ])
      } else {
        Ok([])
      }
    } else {
      let ids : Array[Int32] = []
      for p in params {
        match p {
          @Sql.Int(n) => ids.push(n)
          _ => ()
        }
      }
      batch_calls.push(ids)
      let rows : Array[@Sql.Row] = []
      for id in ids {
        if id == 1 {
          rows.push(
            @Sql.Row::from_map({ "id": @Sql.Int(1), "name": @Sql.Text("alice") }),
          )
        } else if id == 2 {
          rows.push(
            @Sql.Row::from_map({ "id": @Sql.Int(2), "name": @Sql.Text("bob") }),
          )
        }
      }
      Ok(rows)
    }
  })

  let user_schema : @Schema.Schema[SqlUserRow, @Schema.Wire] = @Schema.object(fn(
    o,
  ) {
    let id = o.req("id", @Schema.int32(), u => u.id)
    let name = o.req("name", @Schema.string(), u => u.name)
    fn() { SqlUserRow::{ id: id(), name: name(), } }
  })

  let get_one = @Sql.find_one(request=@Schema.int32(), result=user_schema, execute=fn(
    id,
  ) {
    @Sql.sql_client().flat_map(fn(sql) { sql.query_with("FIND_ONE", [id]) })
  })

  let by_id = @Sql.SqlResolver::find_by_id(
    id=@Schema.int32(),
    result=user_schema,
    result_id=fn(u) { u.id },
    execute=fn(ids) {
      @Sql.sql_client().flat_map(fn(sql) {
        let params : Array[@Sql.SqlParam] = ids.map(fn(n) { @Sql.Int(n) })
        sql.query("BATCH_BY_ID", params~)
      })
    },
  )

  let prog : @Effect.Effect[
    (String, Bool, Array[String]),
    Error,
    @Effect.Provided[@Sql.SqlClient],
  ] = @Effect.gen(g => {
    let u1 = get_one(1).bind(g)
    let miss = get_one(999).exit().bind(g)
    let is_nse = miss is Failure(Fail(@Effect.NoSuchElementError))
    let loaded = @Effect.all(
      [by_id.execute(1), by_id.execute(2)],
      concurrency=4,
    ).bind(g)
    (u1.name, is_nse, loaded.map(fn(u) { u.name }))
  })
  assert_eq(
    prog.provide_layer(mock_layer) |> @Async.wait,
    ("alice", true, ["alice", "bob"]),
  )
  // Both concurrent lookups batched into a single SQL round-trip!
  assert_eq(batch_calls.length(), 1)
  assert_eq(batch_calls[0].length(), 2)

  // SqlResolver::ordered length mismatch decodes to SqlError(kind=ResultLengthMismatch)
  let mismatch_layer : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    Error,
    @Effect.NoEnv,
  ] = @Sql.SqlClient::mock_layer_async(fn(_sql, _params) {
    // Always returns 1 row regardless of batch size
    Ok([
      @Sql.Row::from_map({ "id": @Sql.Int(1), "name": @Sql.Text("only-one") }),
    ])
  })
  let ordered_resolver = @Sql.SqlResolver::ordered(
    request=@Schema.int32(),
    result=user_schema,
    execute=fn(ids) {
      @Sql.sql_client().flat_map(fn(sql) {
        sql.query("ORDERED", params=ids.map(fn(n) { @Sql.Int(n) }))
      })
    },
  )
  let mismatch_prog : @Effect.Effect[
    Bool,
    Error,
    @Effect.Provided[@Sql.SqlClient],
  ] = @Effect.all(
      [ordered_resolver.execute(1), ordered_resolver.execute(2)],
      concurrency=4,
    )
    .exit()
    .map(fn(ex) {
      ex is Failure(Fail(@Sql.SqlError(kind=ResultLengthMismatch, ..)))
    })
  assert_true(mismatch_prog.provide_layer(mismatch_layer) |> @Async.wait)
}

///|
async test "Sql: Statement compile, unprepared, without_transform, raw_json, and values" {
  let layer = @Sql.SqlClient::mock_layer_async(fn(sql, _params) {
    if sql == "PING" {
      Ok([@Sql.Row::from_map({ "v": @Sql.Int(7) })])
    } else {
      Ok([])
    }
  }).prove(fn(sql) { @Sql.SqlClientEnv::{ sql, } })

  let prog : @Effect.Effect[
    (String, Int32, Int32, Int32, Bool, Int32, Int32),
    @Sql.SqlError,
    @Sql.SqlClientEnv,
  ] = @Effect.gen(g => {
    let sql = @Sql.sql_client().bind(g)
    let (c_sql, c_params) = sql.compile("SELECT ? AS x", params=[@Sql.Int(9)])
    let r_unprep = sql.query_unprepared("PING").bind(g)
    let r_notx = sql.query_without_transform("PING").bind(g)
    let r_raw = sql.query_raw_json("PING").bind(g)
    let r_vals = sql.query_values("PING").bind(g)
    let r_vals_unprep = sql.query_values_unprepared("PING").bind(g)
    (
      c_sql,
      c_params.length(),
      r_unprep[0].int("v"),
      r_notx[0].int("v"),
      r_raw is Array(_),
      r_vals.length(),
      r_vals_unprep.length(),
    )
  })
  assert_eq(
    prog.provide_layer(layer) |> @Async.wait,
    ("SELECT ? AS x", 1, 7, 7, true, 0, 0),
  )
}

///|
async test "Sql: SqlError constructors, SqlClient::query_stream, and migrator_from_glob_empty" {
  assert_eq(@Sql.SqlError::connection("down").kind(), @Sql.Connection)
  assert_eq(@Sql.SqlError::syntax("bad sql").kind(), @Sql.Syntax)
  assert_eq(@Sql.SqlError::constraint("fk").kind(), @Sql.Constraint)
  assert_eq(@Sql.SqlError::unique_violation("dup").kind(), @Sql.UniqueViolation)
  assert_eq(@Sql.SqlError::deadlock("dl").kind(), @Sql.Deadlock)
  assert_eq(@Sql.SqlError::serialization("ser").kind(), @Sql.Serialization)
  assert_eq(@Sql.SqlError::lock_timeout("lt").kind(), @Sql.LockTimeout)
  assert_eq(
    @Sql.SqlError::statement_timeout("st").kind(),
    @Sql.StatementTimeout,
  )
  assert_eq(
    @Sql.SqlError::result_length_mismatch(expected=1, actual=0).kind(),
    @Sql.ResultLengthMismatch,
  )
  assert_eq(@Sql.SqlError::authentication("auth").message(), "auth")
  assert_eq(@Sql.SqlError::authorization("authz").message(), "authz")
  assert_eq(@Sql.SqlError::unknown("unk").kind(), @Sql.Unknown)
  assert_eq(@Sql.SqlError::migration("mig").kind(), @Sql.Migration)

  let empty_glob : Array[(Int32, String)] = (
      @Sql.migrator_from_glob_empty() :
      @Effect.Effect[Array[(Int32, String)], @Sql.SqlError, @Effect.NoEnv])
    |> @Async.wait
  assert_eq(empty_glob.length(), 0)

  let layer = @Sql.SqlClient::mock_layer_async(fn(_sql, _params) {
    Ok([@Sql.Row::from_map({ "v": @Sql.Int(42) })])
  }).prove(fn(sql) { @Sql.SqlClientEnv::{ sql, } })
  let prog : @Effect.Effect[Int32, @Sql.SqlError, @Sql.SqlClientEnv] = @Effect.gen(g => {
      let sql = @Sql.sql_client().bind(g)
      let rows = sql.query_stream("STREAM").run_collect().bind(g)
      rows.length()
    },
  )
  assert_eq(prog.provide_layer(layer) |> @Async.wait, 0)
}

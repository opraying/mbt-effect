///|
extern "js" fn ffi_mock_d1_db() -> @SqlD1.D1Database =
  #| () => ({
  #|   prepare(sql) {
  #|     return {
  #|       bind(...params) {
  #|         return {
  #|           all: async () => ({ results: [{ sql, count: params.length }], success: true, meta: {} }),
  #|           raw: async () => [[sql, params.length]],
  #|           run: async () => ({ results: [], success: true, meta: {} }),
  #|           first: async () => ({ sql, count: params.length }),
  #|         };
  #|       },
  #|     };
  #|   },
  #|   batch: async (stmts) => stmts.map(() => ({ results: [], success: true, meta: {} })),
  #| })

///|
async test "SqlD1: typed layer_db executes queries against mock D1Database and discharges HasSqlClient" {
  let db = ffi_mock_d1_db()
  let layer : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlD1.layer_db(
    db,
    prepare_cache_size=64,
    prepare_cache_ttl=@Effect.minutes(5),
  )

  let prog : @Effect.Effect[
    (String, Int32),
    @Sql.SqlError,
    @Effect.Provided[@Sql.SqlClient],
  ] = @Effect.gen(g => {
    let sql = g.bind(@Sql.sql_client())
    let rows = g.bind(sql.query_with("SELECT ? AS x", [42]))
    (rows[0].string("sql"), rows[0].int("count"))
  })
  assert_eq(prog.provide_layer(layer) |> @Async.wait, ("SELECT ? AS x", 1))
}

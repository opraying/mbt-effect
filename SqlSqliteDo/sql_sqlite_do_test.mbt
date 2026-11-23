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
  let cfg = @SqlSqliteDo.sqlite_config_db(db)
  let _l2 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlSqliteDo.sqlite_client_layer(cfg)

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

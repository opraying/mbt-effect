///|
test "SqlSqliteWasm: typed layer_memory constructs lazily and discharges HasSqlClient" {
  let layer : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlSqliteWasm.layer_memory(install_reactivity_hooks=true)
  let cfg = @SqlSqliteWasm.sqlite_memory_config(install_reactivity_hooks=false)
  let _l2 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlSqliteWasm.sqlite_client_layer_memory(cfg)

  let prog : @Effect.Effect[
    Array[@Sql.Row],
    @Sql.SqlError,
    @Effect.Provided[@Sql.SqlClient],
  ] = @Effect.gen(g => {
    let sql = g.bind(@Sql.sql_client())
    g.bind(sql.query("SELECT 1"))
  })
  let _discharged : @Effect.Effect[
    Array[@Sql.Row],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = prog.provide_layer(layer)
}

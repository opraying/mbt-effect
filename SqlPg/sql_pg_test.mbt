///|
test "SqlPg: typed layer_url and layer_host construct lazily and discharge HasSqlClient" {
  let url = @Providers.Redacted::make(
    "postgres://postgres:secret@127.0.0.1:5432/app",
  )
  let l1 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlPg.layer_url(
    url,
    ssl=false,
    application_name="mbt-effect-test",
    max_connections=4,
    connect_timeout=@Effect.seconds(5),
  )
  let l2 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlPg.layer_host(
    host="127.0.0.1",
    port=5432,
    database="app",
    username="postgres",
    password=@Providers.Redacted::make("secret"),
  )
  let cfg = @SqlPg.pg_config_url(url, prepare=true)
  let _l3 : @Effect.Layer[
    @Effect.Provided[@Sql.SqlClient],
    @Sql.SqlError,
    @Effect.NoEnv,
  ] = @SqlPg.pg_client_layer(cfg)

  let prog : @Effect.Effect[
    Array[@Sql.Row],
    @Sql.SqlError,
    @Effect.Provided[@Sql.SqlClient],
  ] = @Effect.gen(g => {
    let sql = @Sql.sql_client().bind(g)
    sql.query("SELECT 1").bind(g)
  })
  let _d1 : @Effect.Effect[Array[@Sql.Row], @Sql.SqlError, @Effect.NoEnv] = prog.provide_layer(
    l1,
  )
  let _d2 : @Effect.Effect[Array[@Sql.Row], @Sql.SqlError, @Effect.NoEnv] = prog.provide_layer(
    l2,
  )
}

///|
test "SqlPg: static #module PgTypes helpers execute synchronously without Effect" {
  let reg = @SqlPg.pg_types_make_registry()
  // PostgreSQL INT4 (OID 23) maps to INT4ARRAY (OID 1007)
  assert_eq(@SqlPg.pg_types_array_oid_for(23, registry=reg), Some(1007.0))
  // Unknown OID returns None synchronously
  assert_eq(@SqlPg.pg_types_array_oid_for(999999999, registry=reg), None)
}

///|
async test "SqlPg: PgAuth SCRAM constant, PgProtocol defaultMaxMessageSize, and PgMigrator make/from_glob/MigrationError" {
  assert_eq(@SqlPg.pg_auth_scram_sha_256(), "SCRAM-SHA-256")
  let max_msg_size = @SqlPg.pg_protocol_default_max_message_size()
  assert_eq(max_msg_size, 16777216.0)
  let _parser = @SqlPg.pg_protocol_make_parser(max_message_size=max_msg_size)

  let err = @SqlPg.pg_migrator_migration_error("lock held", kind="Locked")
  assert_eq(err.tag(), "MigrationError")
  assert_eq(err.message(), "lock held")

  let ran : Array[String] = []
  let mock_sql = @Sql.SqlClient::mock_layer_async(fn(sql, _params) {
    ran.push(sql)
    Ok([])
  })
  let loader : @Effect.Effect[
    Array[@Sql.ResolvedMigration],
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ] = @SqlPg.pg_migrator_from_glob({
    "./0002_posts.js": fn() -> @Effect.Effect[
      Unit,
      @Sql.SqlError,
      @Effect.Provided[@Sql.SqlClient],
    ] {
      @Effect.succeed(())
    },
    "./0001_users.js": fn() -> @Effect.Effect[
      Unit,
      @Sql.SqlError,
      @Effect.Provided[@Sql.SqlClient],
    ] {
      @Sql.sql_client().flat_map(fn(sql) {
        sql.execute("CREATE TABLE users (id INT)")
      })
    },
  })
  let opts = @SqlPg.MigratorOptions::make(loader, table="pg_migrations_test")
  let run = @SqlPg.pg_migrator_make()
  let applied = run(opts).provide_layer(mock_sql) |> @Async.wait
  assert_eq(applied, [(1.0, "users"), (2.0, "posts")])
  assert_true(ran.contains("CREATE TABLE users (id INT)"))
}

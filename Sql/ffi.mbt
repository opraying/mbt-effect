///|
#module("effect/sql/SqlClient")
extern "js" fn ffi_sql_client_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/sql/Statement")
extern "js" fn ffi_make_compiler_sqlite() -> @ffi.Js = "makeCompilerSqlite"

///|
#module("effect/sql/SqlSchema")
extern "js" fn ffi_sql_schema_find_all(
  options : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "findAll"

///|
#module("effect/sql/SqlSchema")
extern "js" fn ffi_sql_schema_find_one_opt(
  options : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "findOneOption"

///|
#module("effect/sql/SqlSchema")
extern "js" fn ffi_sql_schema_void(options : @ffi.Js) -> (@ffi.Js) -> @ffi.Js = "void"

///|
#module("effect/sql/Migrator")
extern "js" fn ffi_migrator_make(init_opts : @ffi.Js) -> (@ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/sql/Migrator")
extern "js" fn ffi_migrator_from_record(record : @ffi.Js) -> @ffi.Js = "fromRecord"

///|
extern "js" fn ffi_sql_err_reason_tag(e : @ffi.Js) -> String =
  #| (e) => (e && e.reason && typeof e.reason._tag === "string") ? e.reason._tag : (e && typeof e._tag === "string") ? e._tag : "Unknown"

///|
extern "js" fn ffi_sql_null() -> @ffi.Js =
  #| () => null

///|
extern "js" fn ffi_is_null_or_undef(v : @ffi.Js) -> Bool =
  #| (v) => v === null || v === undefined

///|
extern "js" fn ffi_param_kind(v : @ffi.Js) -> Int32 =
  #| (v) => {
  #|   if (v === null || v === undefined) return 0;
  #|   if (typeof v === "string") return 1;
  #|   if (typeof v === "boolean") return 4;
  #|   if (v instanceof Uint8Array) return 5;
  #|   if (typeof v === "bigint") return 6;
  #|   if (typeof v === "number") return Number.isInteger(v) ? 2 : 3;
  #|   return 1;
  #| }

///|
extern "js" fn ffi_str_to_bigint(s : String) -> @ffi.Js =
  #| (s) => BigInt(s)

///|
extern "js" fn ffi_bigint_to_str(v : @ffi.Js) -> String =
  #| (v) => String(v)

///|
extern "js" fn ffi_row_has(row : @ffi.Js, col : String) -> Bool =
  #| (row, col) => row !== null && row !== undefined && Object.hasOwn(row, col)

///|
extern "js" fn ffi_row_keys(row : @ffi.Js) -> FixedArray[String] =
  #| (row) => (row !== null && row !== undefined ? Object.keys(row) : [])

///|
extern "js" fn ffi_sql_unsafe(
  client : @ffi.Js,
  sql : String,
  params : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (client, sql, params) => client.unsafe(sql, params)

///|
extern "js" fn ffi_stmt_stream(stmt : @ffi.Js) -> @ffi.Js =
  #| (stmt) => stmt.stream

///|
extern "js" fn ffi_sql_with_tx(client : @ffi.Js, eff : @ffi.Js) -> @ffi.Js =
  #| (client, eff) => client.withTransaction(eff)

///|
extern "js" fn ffi_sql_schema_opts(
  req_schema : @ffi.Js,
  res_schema : @ffi.Js,
  execute : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (Request, Result, execute) => Result === undefined ? { Request, execute } : { Request, Result, execute }

///|
extern "js" fn ffi_migrator_opts(loader : @ffi.Js, table : String?) -> @ffi.Js =
  #| (loader, table) => table === undefined ? { loader } : { loader, table }

///|
extern "js" fn ffi_empty_obj() -> @ffi.Js =
  #| () => ({})

///|
extern "js" fn ffi_pairs_to_obj(pairs : FixedArray[@ffi.Js]) -> @ffi.Js =
  #| (pairs) => Object.fromEntries(pairs)

///|
extern "js" fn ffi_build_mock_sql_layer(
  make_client : (@ffi.Js) -> @ffi.Js,
  make_compiler : () -> @ffi.Js,
  scoped_eff : (@ffi.Js) -> @ffi.Js,
  succeed_eff : (@ffi.Js) -> @ffi.Js,
  fail_eff : (@ffi.Js) -> @ffi.Js,
  stream_from_arr : (FixedArray[@ffi.Js]) -> @ffi.Js,
  layer_effect : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  layer_provide : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  sql_key : @ffi.Js,
  exec_fn : (String, FixedArray[@ffi.Js], (String) -> @ffi.Js) -> @ffi.Js,
) -> () -> @ffi.Js =
  #| (makeClient, makeCompiler, scopedEff, succeedEff, failEff, streamFromArr, layerEffect, layerProvide, sqlKey, execFn) =>
  #|   () => Promise.all([import("effect/reactivity/Reactivity"), import("effect/sql/SqlError")]).then(([Reactivity, SqlErrMod]) => {
  #|     const makeErr = (message) => failEff(new SqlErrMod.SqlError({ reason: new SqlErrMod.UnknownError({ cause: new Error(message), message }) }));
  #|     const conn = {
  #|       execute: (sql, params) => execFn(sql, params ?? [], makeErr),
  #|       executeRaw: (sql, params) => execFn(sql, params ?? [], makeErr),
  #|       executeValues: () => succeedEff([]),
  #|       executeUnprepared: (sql) => execFn(sql, [], makeErr),
  #|       executeStream: () => streamFromArr([]),
  #|     };
  #|     const clientEff = scopedEff(makeClient({
  #|       acquirer: succeedEff(conn),
  #|       compiler: makeCompiler(),
  #|       driver: "mock-sqlite",
  #|       spanAttributes: [],
  #|     }));
  #|     return layerProvide(layerEffect(sqlKey, clientEff), Reactivity.layer);
  #|   })

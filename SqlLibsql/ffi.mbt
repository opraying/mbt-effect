// Hand-written JS FFI stubs for SqlLibsql curated bindings.

///|
fn ffi_libsql_module_prop(
  _keep : @ffi.Js,
  module_id : String,
  name : String,
) -> @ffi.Js {
  ignore(_keep)
  @ffi.ffi_module_export(module_id, name)
}

///|
extern "js" fn ffi_libsql_new_migration_error(
  cls : @ffi.Js,
  kind : String,
  message : String,
) -> @ffi.Js =
  #| (Cls, kind, message) => new Cls({ kind, message })

///|
#module("@effect/sql-libsql/LibsqlMigrator")
extern "js" fn ffi_libsql_migrator_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/sql-libsql/LibsqlMigrator")
extern "js" fn ffi_libsql_migrator_from_glob(migrations : @ffi.Js) -> @ffi.Js = "fromGlob"

///|
extern "js" fn ffi_libsql_migrator_init_opts(
  transform_writes : @ffi.Js,
  dump_schema : @ffi.Js,
) -> @ffi.Js =
  #| (transformWrites, dumpSchema) => {
  #|   const o = {};
  #|   if (transformWrites !== undefined) o.transformWrites = transformWrites;
  #|   if (dumpSchema !== undefined) o.dumpSchema = dumpSchema;
  #|   return o;
  #| }

///|
extern "js" fn ffi_libsql_migrator_call_runner(
  runner : @ffi.Js,
  options : MigratorOptions,
) -> @ffi.Js =
  #| (runner, options) => runner(options)

///|
extern "js" fn ffi_libsql_migrator_wrap_glob_loader(
  loader : () -> @ffi.Js,
) -> @ffi.Js =
  #| (loader) => () => Promise.resolve(loader())

///|
extern "js" fn ffi_libsql_migrator_options(
  loader : @ffi.Js,
  schema_directory : String?,
  table : String?,
) -> @ffi.Js =
  #| (loader, schemaDirectory, table) => {
  #|   const opts = { loader };
  #|   if (schemaDirectory !== undefined) opts.schemaDirectory = schemaDirectory;
  #|   if (table !== undefined) opts.table = table;
  #|   return opts;
  #| }

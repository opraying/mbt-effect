// Hand-written JS FFI stubs for SqlClickhouse curated bindings.

///|
extern "js" fn ffi_clickhouse_new_migration_error(
  kind : String,
  message : String,
) -> @ffi.Js =
  #| (kind, message) => {
  #|   const cacheKey = Symbol.for("opraying/effect/SqlClickhouse.moduleCache");
  #|   let cache = globalThis[cacheKey];
  #|   if (!cache) {
  #|     cache = Object.create(null);
  #|     globalThis[cacheKey] = cache;
  #|   }
  #|   let mod = cache["MigrationErrorMod"];
  #|   if (!mod) {
  #|     let req = typeof require === "function" ? require : null;
  #|     if (!req) {
  #|       const proc = globalThis.process;
  #|       const nodeMod = proc && typeof proc.getBuiltinModule === "function"
  #|         ? proc.getBuiltinModule("module")
  #|         : null;
  #|       if (!nodeMod || typeof nodeMod.createRequire !== "function") {
  #|         throw new Error("Cannot resolve module exports for ClickhouseMigrator");
  #|       }
  #|       const m = (new Error().stack || "").match(/file:\/\/[^\s)]+/);
  #|       const base = m ? m[0].replace(/:\d+:\d+$/, "") : (proc.cwd() + "/package.json");
  #|       req = nodeMod.createRequire(base);
  #|     }
  #|     try {
  #|       mod = req("@effect/sql-clickhouse/ClickhouseMigrator");
  #|     } catch {
  #|       mod = req("effect/sql/Migrator");
  #|     }
  #|     cache["MigrationErrorMod"] = mod;
  #|   }
  #|   const Cls = mod.MigrationError;
  #|   return new Cls({ kind, message });
  #| }

///|
extern "js" fn ffi_clickhouse_migrator_make_run(
  transform_writes : @ffi.Js,
  dump_schema : @ffi.Js,
  options : MigratorOptions,
) -> @ffi.Js =
  #| (transformWrites, dumpSchema, options) =>
  #|   import("@effect/sql-clickhouse/ClickhouseMigrator").then((m) => {
  #|     const init = {};
  #|     if (transformWrites !== undefined) init.transformWrites = transformWrites;
  #|     if (dumpSchema !== undefined) init.dumpSchema = dumpSchema;
  #|     return m.make(init)(options);
  #|   })

///|
extern "js" fn ffi_clickhouse_migrator_from_glob_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-clickhouse/ClickhouseMigrator").then((m) => m.fromGlob(migrations))

///|
extern "js" fn ffi_clickhouse_migrator_wrap_glob_loader(
  loader : () -> @ffi.Js,
) -> @ffi.Js =
  #| (loader) => () => Promise.resolve(loader())

///|
extern "js" fn ffi_clickhouse_migrator_options(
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

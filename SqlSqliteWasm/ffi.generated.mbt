// Generated FFI declarations by scripts/gen-effect.mjs for SqlSqliteWasm. Do not edit.

///|
extern "js" fn ffi_opfs_worker_run_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-sqlite-wasm/OpfsWorker").then((m) => m.run(options))

///|
extern "js" fn ffi_svc_sqlite_client_import_(
  self_ : @ffi.Js,
  data : @ffi.Js,
) -> @ffi.Js =
  #| (self_, data) => self_.import(data)

///|
extern "js" fn ffi_svc_sqlite_client_unsafe_(
  self_ : @ffi.Js,
  sql : @ffi.Js,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.unsafe(sql, params)

///|
extern "js" fn ffi_svc_sqlite_client_literal(
  self_ : @ffi.Js,
  sql : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql) => self_.literal(sql)

///|
extern "js" fn ffi_svc_sqlite_client_in_(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.in(value)

///|
extern "js" fn ffi_svc_sqlite_client_insert(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.insert(value)

///|
extern "js" fn ffi_svc_sqlite_client_update(
  self_ : @ffi.Js,
  value : @ffi.Js,
  omit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value, omit) => self_.update(value, omit)

///|
extern "js" fn ffi_svc_sqlite_client_and_(
  self_ : @ffi.Js,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.and(clauses)

///|
extern "js" fn ffi_svc_sqlite_client_or_(
  self_ : @ffi.Js,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.or(clauses)

///|
extern "js" fn ffi_svc_sqlite_client_csv(
  self_ : @ffi.Js,
  values : @ffi.Js,
) -> @ffi.Js =
  #| (self_, values) => self_.csv(values)

///|
extern "js" fn ffi_svc_sqlite_client_join(
  self_ : @ffi.Js,
  literal : @ffi.Js,
  add_parens : @ffi.Js,
  fallback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, literal, addParens, fallback) => self_.join(literal, addParens, fallback)

///|
extern "js" fn ffi_svc_sqlite_client_on_dialect(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialect(options)

///|
extern "js" fn ffi_svc_sqlite_client_on_dialect_or_else(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialectOrElse(options)

///|
extern "js" fn ffi_svc_sqlite_client_without_transforms(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.withoutTransforms()

///|
extern "js" fn ffi_svc_sqlite_client_with_transaction(
  self_ : @ffi.Js,
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_self) => self_.withTransaction(arg_self)

///|
extern "js" fn ffi_svc_sqlite_client_after_commit(
  self_ : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.afterCommit(effect)

///|
extern "js" fn ffi_svc_sqlite_client_reactive(
  self_ : @ffi.Js,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactive(keys, effect)

///|
extern "js" fn ffi_svc_sqlite_client_reactive_mailbox(
  self_ : @ffi.Js,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactiveMailbox(keys, effect)

///|
extern "js" fn ffi_sqlite_client_make_memory_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-sqlite-wasm/SqliteClient").then((m) => m.makeMemory(options))

///|
extern "js" fn ffi_sqlite_client_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-sqlite-wasm/SqliteClient").then((m) => m.make(options))

///|
extern "js" fn ffi_svc_transferables_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_transferables_to_locale_string(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toLocaleString()

///|
extern "js" fn ffi_svc_transferables_join(
  self_ : @ffi.Js,
  separator : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator) => self_.join(separator)

///|
extern "js" fn ffi_svc_transferables_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_transferables_index_of(
  self_ : @ffi.Js,
  search_element : @ffi.Js,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.indexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_transferables_last_index_of(
  self_ : @ffi.Js,
  search_element : @ffi.Js,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.lastIndexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_transferables_every(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.every(predicate, thisArg)

///|
extern "js" fn ffi_svc_transferables_some(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.some(predicate, thisArg)

///|
extern "js" fn ffi_svc_transferables_for_each(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_transferables_map(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.map(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_transferables_filter(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.filter(predicate, thisArg)

///|
extern "js" fn ffi_svc_transferables_reduce(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduce(callbackfn)

///|
extern "js" fn ffi_svc_transferables_reduce_right(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduceRight(callbackfn)

///|
extern "js" fn ffi_svc_transferables_find(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.find(predicate, thisArg)

///|
extern "js" fn ffi_svc_transferables_find_index(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_transferables_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_transferables_entries(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_transferables_keys(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_transferables_values(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_transferables_includes(
  self_ : @ffi.Js,
  search_element : @ffi.Js,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.includes(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_transferables_flat_map(
  self_ : @ffi.Js,
  callback : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback, thisArg) => self_.flatMap(callback, thisArg)

///|
extern "js" fn ffi_svc_transferables_flat(
  self_ : @ffi.Js,
  depth : @ffi.Js,
) -> @ffi.Js =
  #| (self_, depth) => self_.flat(depth)

///|
extern "js" fn ffi_svc_transferables_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_transferables_find_last(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLast(predicate, thisArg)

///|
extern "js" fn ffi_svc_transferables_find_last_index(
  self_ : @ffi.Js,
  predicate : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLastIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_transferables_to_reversed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toReversed()

///|
extern "js" fn ffi_svc_transferables_to_sorted(
  self_ : @ffi.Js,
  compare_fn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, compareFn) => self_.toSorted(compareFn)

///|
extern "js" fn ffi_svc_transferables_with_(
  self_ : @ffi.Js,
  index : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index, value) => self_.with(index, value)

///|
extern "js" fn ffi_sqlite_client_with_transferables_run(
  transferables : @ffi.Js,
) -> @ffi.Js =
  #| (transferables) => import("@effect/sql-sqlite-wasm/SqliteClient").then((m) => m.withTransferables(transferables))

///|
extern "js" fn ffi_sqlite_client_layer_memory_config_load(
  config : @ffi.Js,
) -> @ffi.Js =
  #| (config) => import("@effect/sql-sqlite-wasm/SqliteClient").then((m) => m.layerMemoryConfig(config))

///|
extern "js" fn ffi_sqlite_client_layer_memory_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/sql-sqlite-wasm/SqliteClient").then((m) => m.layerMemory(config))

///|
extern "js" fn ffi_sqlite_client_layer_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/sql-sqlite-wasm/SqliteClient").then((m) => m.layer(config))

///|
extern "js" fn ffi_sqlite_client_layer_config_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/sql-sqlite-wasm/SqliteClient").then((m) => m.layerConfig(config))

///|
extern "js" fn ffi_sqlite_migrator_run_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-sqlite-wasm/SqliteMigrator").then((m) => m.run(options))

///|
extern "js" fn ffi_sqlite_migrator_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-sqlite-wasm/SqliteMigrator").then((m) => m.layer(options))

///|
extern "js" fn ffi_sqlite_migrator_make_run(p_0 : @ffi.Js) -> @ffi.Js =
  #| (__0) => import("@effect/sql-sqlite-wasm/SqliteMigrator").then((m) => m.make(__0))

///|
extern "js" fn ffi_sqlite_migrator_from_glob_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-sqlite-wasm/SqliteMigrator").then((m) => m.fromGlob(migrations))

///|
extern "js" fn ffi_sqlite_migrator_from_babel_glob_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-sqlite-wasm/SqliteMigrator").then((m) => m.fromBabelGlob(migrations))

///|
extern "js" fn ffi_sqlite_migrator_from_record_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-sqlite-wasm/SqliteMigrator").then((m) => m.fromRecord(migrations))

///|
extern "js" fn ffi_sqlite_migrator_from_file_system_run(
  directory : @ffi.Js,
) -> @ffi.Js =
  #| (directory) => import("@effect/sql-sqlite-wasm/SqliteMigrator").then((m) => m.fromFileSystem(directory))

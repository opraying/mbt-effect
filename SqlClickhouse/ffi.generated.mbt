// Generated FFI declarations by scripts/gen-effect.mjs for SqlClickhouse. Do not edit.

///|
extern "js" fn ffi_svc_clickhouse_client_param(
  self_ : ClickhouseClient,
  data_type : String,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, dataType, value) => self_.param(dataType, value)

///|
extern "js" fn ffi_svc_clickhouse_client_as_command(
  self_ : ClickhouseClient,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.asCommand(effect)

///|
extern "js" fn ffi_svc_clickhouse_client_insert_query(
  self_ : ClickhouseClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.insertQuery(options)

///|
extern "js" fn ffi_svc_clickhouse_client_with_query_id(
  self_ : ClickhouseClient,
  effect : @ffi.Js,
  query_id : String,
) -> @ffi.Js =
  #| (self_, effect, queryId) => self_.withQueryId(effect, queryId)

///|
extern "js" fn ffi_svc_clickhouse_client_with_clickhouse_settings(
  self_ : ClickhouseClient,
  effect : @ffi.Js,
  settings : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect, settings) => self_.withClickhouseSettings(effect, settings)

///|
extern "js" fn ffi_svc_clickhouse_client_unsafe_(
  self_ : ClickhouseClient,
  sql : String,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.unsafe(sql, params)

///|
extern "js" fn ffi_svc_clickhouse_client_literal(
  self_ : ClickhouseClient,
  sql : String,
) -> @ffi.Js =
  #| (self_, sql) => self_.literal(sql)

///|
extern "js" fn ffi_svc_clickhouse_client_in_(
  self_ : ClickhouseClient,
  value : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, value) => self_.in(value)

///|
extern "js" fn ffi_svc_clickhouse_client_insert(
  self_ : ClickhouseClient,
  value : ClickhouseClientInsertValue,
) -> @ffi.Js =
  #| (self_, value) => self_.insert(value)

///|
extern "js" fn ffi_svc_clickhouse_client_update(
  self_ : ClickhouseClient,
  value : @ffi.Js,
  omit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value, omit) => self_.update(value, omit)

///|
extern "js" fn ffi_svc_clickhouse_client_update_values(
  self_ : ClickhouseClient,
  value : ClickhouseClientUpdateValuesValue,
  alias_ : String,
) -> @ffi.Js =
  #| (self_, value, arg_alias) => self_.updateValues(value, arg_alias)

///|
extern "js" fn ffi_svc_clickhouse_client_and_(
  self_ : ClickhouseClient,
  clauses : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, clauses) => self_.and(clauses)

///|
extern "js" fn ffi_svc_clickhouse_client_or_(
  self_ : ClickhouseClient,
  clauses : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, clauses) => self_.or(clauses)

///|
extern "js" fn ffi_svc_clickhouse_client_csv(
  self_ : ClickhouseClient,
  values : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (self_, values) => self_.csv(values)

///|
extern "js" fn ffi_svc_clickhouse_client_join(
  self_ : ClickhouseClient,
  literal : String,
  add_parens : @ffi.Js,
  fallback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, literal, addParens, fallback) => self_.join(literal, addParens, fallback)

///|
extern "js" fn ffi_svc_clickhouse_client_on_dialect(
  self_ : ClickhouseClient,
  options : ClickhouseClientOnDialectOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialect(options)

///|
extern "js" fn ffi_svc_clickhouse_client_on_dialect_or_else(
  self_ : ClickhouseClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialectOrElse(options)

///|
extern "js" fn ffi_svc_clickhouse_client_without_transforms(
  self_ : ClickhouseClient,
) -> @ffi.Js =
  #| (self_) => self_.withoutTransforms()

///|
extern "js" fn ffi_svc_clickhouse_client_with_transaction(
  self_ : ClickhouseClient,
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_self) => self_.withTransaction(arg_self)

///|
extern "js" fn ffi_svc_clickhouse_client_after_commit(
  self_ : ClickhouseClient,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.afterCommit(effect)

///|
extern "js" fn ffi_svc_clickhouse_client_reactive(
  self_ : ClickhouseClient,
  keys : ClickhouseClientReactiveKeys,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactive(keys, effect)

///|
extern "js" fn ffi_svc_clickhouse_client_reactive_mailbox(
  self_ : ClickhouseClient,
  keys : ClickhouseClientReactiveMailboxKeys,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactiveMailbox(keys, effect)

///|
extern "js" fn ffi_clickhouse_client_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-clickhouse/ClickhouseClient").then((m) => m.make(options))

///|
extern "js" fn ffi_svc_client_method_to_string(self_ : ClientMethod) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_client_method_char_at(
  self_ : ClientMethod,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_client_method_char_code_at(
  self_ : ClientMethod,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_client_method_index_of(
  self_ : ClientMethod,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_client_method_last_index_of(
  self_ : ClientMethod,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_client_method_locale_compare(
  self_ : ClientMethod,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_client_method_match_(
  self_ : ClientMethod,
  regexp : ClientMethodMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_client_method_replace(
  self_ : ClientMethod,
  search_value : ClientMethodReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_client_method_search(
  self_ : ClientMethod,
  regexp : ClientMethodSearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_client_method_slice(
  self_ : ClientMethod,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_client_method_split(
  self_ : ClientMethod,
  separator : ClientMethodSplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_client_method_substring(
  self_ : ClientMethod,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_client_method_to_lower_case(
  self_ : ClientMethod,
) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_client_method_to_locale_lower_case(
  self_ : ClientMethod,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_client_method_to_upper_case(
  self_ : ClientMethod,
) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_client_method_to_locale_upper_case(
  self_ : ClientMethod,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_client_method_trim(self_ : ClientMethod) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_client_method_substr(
  self_ : ClientMethod,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_client_method_value_of(self_ : ClientMethod) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_client_method_code_point_at(
  self_ : ClientMethod,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_client_method_includes(
  self_ : ClientMethod,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_client_method_ends_with(
  self_ : ClientMethod,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_client_method_normalize(
  self_ : ClientMethod,
  form : String,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_client_method_repeat(
  self_ : ClientMethod,
  count : Int32,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_client_method_starts_with(
  self_ : ClientMethod,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_client_method_anchor(
  self_ : ClientMethod,
  name : String,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_client_method_big(self_ : ClientMethod) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_client_method_blink(self_ : ClientMethod) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_client_method_bold(self_ : ClientMethod) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_client_method_fixed(self_ : ClientMethod) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_client_method_fontcolor(
  self_ : ClientMethod,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_client_method_fontsize(
  self_ : ClientMethod,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_client_method_italics(self_ : ClientMethod) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_client_method_link(
  self_ : ClientMethod,
  url : String,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_client_method_small(self_ : ClientMethod) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_client_method_strike(self_ : ClientMethod) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_client_method_sub(self_ : ClientMethod) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_client_method_sup(self_ : ClientMethod) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_client_method_iterator_281474976710661(
  self_ : ClientMethod,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_client_method_pad_start(
  self_ : ClientMethod,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_client_method_pad_end(
  self_ : ClientMethod,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_client_method_trim_end(self_ : ClientMethod) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_client_method_trim_start(
  self_ : ClientMethod,
) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_client_method_trim_left(self_ : ClientMethod) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_client_method_trim_right(
  self_ : ClientMethod,
) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_client_method_match_all(
  self_ : ClientMethod,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_client_method_replace_all(
  self_ : ClientMethod,
  search_value : ClientMethodReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_client_method_at(
  self_ : ClientMethod,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_client_method_is_well_formed(
  self_ : ClientMethod,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_client_method_to_well_formed(
  self_ : ClientMethod,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_clickhouse_client_layer_config_load(
  config : @ffi.Js,
) -> @ffi.Js =
  #| (config) => import("@effect/sql-clickhouse/ClickhouseClient").then((m) => m.layerConfig(config))

///|
extern "js" fn ffi_clickhouse_client_layer_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/sql-clickhouse/ClickhouseClient").then((m) => m.layer(config))

///|
extern "js" fn ffi_clickhouse_client_make_compiler_run(
  transform : @ffi.Js,
) -> @ffi.Js =
  #| (transform) => import("@effect/sql-clickhouse/ClickhouseClient").then((m) => m.makeCompiler(transform))

///|
extern "js" fn ffi_clickhouse_migrator_run_run(p_0 : @ffi.Js) -> @ffi.Js =
  #| (__0) => import("@effect/sql-clickhouse/ClickhouseMigrator").then((m) => m.run(__0))

///|
extern "js" fn ffi_clickhouse_migrator_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/sql-clickhouse/ClickhouseMigrator").then((m) => m.layer(options))

///|
extern "js" fn ffi_clickhouse_migrator_make_run(p_0 : @ffi.Js) -> @ffi.Js =
  #| (__0) => import("@effect/sql-clickhouse/ClickhouseMigrator").then((m) => m.make(__0))

///|
extern "js" fn ffi_clickhouse_migrator_from_glob_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-clickhouse/ClickhouseMigrator").then((m) => m.fromGlob(migrations))

///|
extern "js" fn ffi_clickhouse_migrator_from_babel_glob_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-clickhouse/ClickhouseMigrator").then((m) => m.fromBabelGlob(migrations))

///|
extern "js" fn ffi_clickhouse_migrator_from_record_run(
  migrations : @ffi.Js,
) -> @ffi.Js =
  #| (migrations) => import("@effect/sql-clickhouse/ClickhouseMigrator").then((m) => m.fromRecord(migrations))

///|
extern "js" fn ffi_clickhouse_migrator_from_file_system_run(
  directory : @ffi.Js,
) -> @ffi.Js =
  #| (directory) => import("@effect/sql-clickhouse/ClickhouseMigrator").then((m) => m.fromFileSystem(directory))

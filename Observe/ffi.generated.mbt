// Generated FFI declarations by scripts/gen-effect.mjs for Observe. Do not edit.

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_order(self_ : @ffi.Js, that : @ffi.Js) -> Ordering = "Order"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_equivalence(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> Bool = "Equivalence"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_get_ordinal(self_ : @ffi.Js) -> Double = "getOrdinal"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_greater_than(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> Bool = "isGreaterThan"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_greater_than_or_equal_to(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> Bool = "isGreaterThanOrEqualTo"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_less_than(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> Bool = "isLessThan"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_less_than_or_equal_to(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> Bool = "isLessThanOrEqualTo"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_enabled(self_ : @ffi.Js) -> @ffi.Js = "isEnabled"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_is_logger(u : @ffi.Js) -> Bool = "isLogger"

///|
extern "js" fn ffi_svc_current_loggers_for_each(
  self_ : CurrentLoggers,
  callbackfn : CurrentLoggersForEachCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_current_loggers_has(
  self_ : CurrentLoggers,
  value : Logger,
) -> @ffi.Js =
  #| (self_, value) => self_.has(value)

///|
extern "js" fn ffi_svc_current_loggers_iterator_281474976710661(
  self_ : CurrentLoggers,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_current_loggers_entries(
  self_ : CurrentLoggers,
) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_current_loggers_keys(self_ : CurrentLoggers) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_current_loggers_values(
  self_ : CurrentLoggers,
) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_current_loggers_union(
  self_ : CurrentLoggers,
  other : ReadonlySetLike,
) -> @ffi.Js =
  #| (self_, other) => self_.union(other)

///|
extern "js" fn ffi_svc_current_loggers_intersection(
  self_ : CurrentLoggers,
  other : ReadonlySetLike,
) -> @ffi.Js =
  #| (self_, other) => self_.intersection(other)

///|
extern "js" fn ffi_svc_current_loggers_difference(
  self_ : CurrentLoggers,
  other : ReadonlySetLike,
) -> @ffi.Js =
  #| (self_, other) => self_.difference(other)

///|
extern "js" fn ffi_svc_current_loggers_symmetric_difference(
  self_ : CurrentLoggers,
  other : ReadonlySetLike,
) -> @ffi.Js =
  #| (self_, other) => self_.symmetricDifference(other)

///|
extern "js" fn ffi_svc_current_loggers_is_subset_of(
  self_ : CurrentLoggers,
  other : ReadonlySetLike,
) -> @ffi.Js =
  #| (self_, other) => self_.isSubsetOf(other)

///|
extern "js" fn ffi_svc_current_loggers_is_superset_of(
  self_ : CurrentLoggers,
  other : ReadonlySetLike,
) -> @ffi.Js =
  #| (self_, other) => self_.isSupersetOf(other)

///|
extern "js" fn ffi_svc_current_loggers_is_disjoint_from(
  self_ : CurrentLoggers,
  other : ReadonlySetLike,
) -> @ffi.Js =
  #| (self_, other) => self_.isDisjointFrom(other)

///|
extern "js" fn ffi_svc_log_to_stderr_value_of(self_ : LogToStderr) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
#module("effect/Logger")
extern "js" fn ffi_logger_map(self_ : Logger, f : LoggerF) -> Logger = "map"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_with_console_log(self_ : Logger) -> Logger = "withConsoleLog"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_with_console_error(self_ : Logger) -> Logger = "withConsoleError"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_with_leveled_console(self_ : Logger) -> Logger = "withLeveledConsole"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_batched(
  self_ : Logger,
  options : LoggerOptions,
) -> @ffi.Js = "batched"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_console_pretty(options : @ffi.Js) -> Logger = "consolePretty"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_console_pretty_browser(options : @ffi.Js) -> Logger = "consolePrettyBrowser"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_console_pretty_tty(options : @ffi.Js) -> Logger = "consolePrettyTty"

///|
extern "js" fn ffi_opts_logger_options(
  mode : @ffi.Js,
  batch_window : @ffi.Js,
) -> @ffi.Js =
  #| (mode, batchWindow) => {
  #|   const _o = {};
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   if (batchWindow !== undefined) _o["batchWindow"] = batchWindow;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Logger")
extern "js" fn ffi_logger_to_file(
  self_ : Logger,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js = "toFile"

///|
extern "js" fn ffi_svc_metric_registry_clear(self_ : MetricRegistry) -> @ffi.Js =
  #| (self_) => self_.clear()

///|
extern "js" fn ffi_svc_metric_registry_delete_(
  self_ : MetricRegistry,
  key : String,
) -> @ffi.Js =
  #| (self_, key) => self_.delete(key)

///|
extern "js" fn ffi_svc_metric_registry_for_each(
  self_ : MetricRegistry,
  callbackfn : MetricRegistryForEachCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_metric_registry_get(
  self_ : MetricRegistry,
  key : String,
) -> @ffi.Js =
  #| (self_, key) => self_.get(key)

///|
extern "js" fn ffi_svc_metric_registry_has(
  self_ : MetricRegistry,
  key : String,
) -> @ffi.Js =
  #| (self_, key) => self_.has(key)

///|
extern "js" fn ffi_svc_metric_registry_set(
  self_ : MetricRegistry,
  key : String,
  value : Metadata,
) -> @ffi.Js =
  #| (self_, key, value) => self_.set(key, value)

///|
extern "js" fn ffi_svc_metric_registry_iterator_281474976710661(
  self_ : MetricRegistry,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_metric_registry_entries(
  self_ : MetricRegistry,
) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_metric_registry_keys(self_ : MetricRegistry) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_metric_registry_values(
  self_ : MetricRegistry,
) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_metric_registry_get_or_insert(
  self_ : MetricRegistry,
  key : String,
  default_value : Metadata,
) -> @ffi.Js =
  #| (self_, key, defaultValue) => self_.getOrInsert(key, defaultValue)

///|
extern "js" fn ffi_svc_metric_registry_get_or_insert_computed(
  self_ : MetricRegistry,
  key : String,
  callback : MetricRegistryGetOrInsertComputedCallback,
) -> @ffi.Js =
  #| (self_, key, callback) => self_.getOrInsertComputed(key, callback)

///|
#module("effect/Metric")
extern "js" fn ffi_metric_is_metric(u : @ffi.Js) -> Bool = "isMetric"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_summary(name : String, options : @ffi.Js) -> Summary = "summary"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_summary_with_timestamp(
  name : String,
  options : @ffi.Js,
) -> Summary = "summaryWithTimestamp"

///|
extern "js" fn ffi_opts_metric_options(
  description : @ffi.Js,
  boundaries : @ffi.Js,
) -> @ffi.Js =
  #| (description, boundaries) => {
  #|   const _o = {};
  #|   if (description !== undefined) _o["description"] = description;
  #|   if (boundaries !== undefined) _o["boundaries"] = boundaries;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Metric")
extern "js" fn ffi_metric_timer(name : String, options : @ffi.Js) -> Histogram = "timer"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_remove(self_ : Metric) -> @ffi.Js = "remove"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_remove_unsafe(
  self_ : Metric,
  context : Context,
) -> Unit = "removeUnsafe"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_register_unsafe(
  self_ : Metric,
  context : Context,
  hooks : Hooks,
) -> Registration = "registerUnsafe"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_map_input(self_ : Metric, f : MetricF) -> Metric = "mapInput"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_with_constant_input(
  self_ : Metric,
  input : @ffi.Js,
) -> Metric = "withConstantInput"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_with_attributes(
  self_ : Metric,
  attributes : Attributes,
) -> Metric = "withAttributes"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_snapshot_unsafe(context : Context) -> @ffi.Js = "snapshotUnsafe"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_boundaries_from_iterable(
  iterable : FixedArray[@ffi.Js],
) -> @ffi.Js = "boundariesFromIterable"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_linear_boundaries(options : MetricOptions) -> @ffi.Js = "linearBoundaries"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_exponential_boundaries(
  options : MetricOptions,
) -> @ffi.Js = "exponentialBoundaries"

///|
extern "js" fn ffi_metric_enable_runtime_metrics_layer() -> @ffi.Js =
  #| () => import("effect/Metric").then((m) => m.enableRuntimeMetricsLayer)

///|
extern "js" fn ffi_metric_disable_runtime_metrics_layer() -> @ffi.Js =
  #| () => import("effect/Metric").then((m) => m.disableRuntimeMetricsLayer)

///|
#module("effect/Metric")
extern "js" fn ffi_metric_enable_runtime_metrics(self_ : @ffi.Js) -> @ffi.Js = "enableRuntimeMetrics"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_disable_runtime_metrics(self_ : @ffi.Js) -> @ffi.Js = "disableRuntimeMetrics"

///|
#module("effect/Tracer")
extern "js" fn ffi_tracer_external_span(options : @ffi.Js) -> ExternalSpan = "externalSpan"

///|
extern "js" fn ffi_svc_disable_propagation_value_of(
  self_ : DisablePropagation,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_current_trace_level_to_string(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_current_trace_level_char_at(
  self_ : CurrentTraceLevel,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_current_trace_level_char_code_at(
  self_ : CurrentTraceLevel,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_current_trace_level_index_of(
  self_ : CurrentTraceLevel,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_current_trace_level_last_index_of(
  self_ : CurrentTraceLevel,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_current_trace_level_locale_compare(
  self_ : CurrentTraceLevel,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_current_trace_level_match_(
  self_ : CurrentTraceLevel,
  regexp : CurrentTraceLevelMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_current_trace_level_replace(
  self_ : CurrentTraceLevel,
  search_value : CurrentTraceLevelReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_current_trace_level_search(
  self_ : CurrentTraceLevel,
  regexp : CurrentTraceLevelSearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_current_trace_level_slice(
  self_ : CurrentTraceLevel,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_current_trace_level_split(
  self_ : CurrentTraceLevel,
  separator : CurrentTraceLevelSplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_current_trace_level_substring(
  self_ : CurrentTraceLevel,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_current_trace_level_to_lower_case(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_current_trace_level_to_locale_lower_case(
  self_ : CurrentTraceLevel,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_current_trace_level_to_upper_case(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_current_trace_level_to_locale_upper_case(
  self_ : CurrentTraceLevel,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_current_trace_level_trim(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_current_trace_level_substr(
  self_ : CurrentTraceLevel,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_current_trace_level_value_of(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_current_trace_level_code_point_at(
  self_ : CurrentTraceLevel,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_current_trace_level_includes(
  self_ : CurrentTraceLevel,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_current_trace_level_ends_with(
  self_ : CurrentTraceLevel,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_current_trace_level_normalize(
  self_ : CurrentTraceLevel,
  form : String,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_current_trace_level_repeat(
  self_ : CurrentTraceLevel,
  count : Int32,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_current_trace_level_starts_with(
  self_ : CurrentTraceLevel,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_current_trace_level_anchor(
  self_ : CurrentTraceLevel,
  name : String,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_current_trace_level_big(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_current_trace_level_blink(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_current_trace_level_bold(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_current_trace_level_fixed(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_current_trace_level_fontcolor(
  self_ : CurrentTraceLevel,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_current_trace_level_fontsize(
  self_ : CurrentTraceLevel,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_current_trace_level_italics(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_current_trace_level_link(
  self_ : CurrentTraceLevel,
  url : String,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_current_trace_level_small(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_current_trace_level_strike(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_current_trace_level_sub(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_current_trace_level_sup(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_current_trace_level_iterator_281474976710661(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_current_trace_level_pad_start(
  self_ : CurrentTraceLevel,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_current_trace_level_pad_end(
  self_ : CurrentTraceLevel,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_current_trace_level_trim_end(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_current_trace_level_trim_start(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_current_trace_level_trim_left(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_current_trace_level_trim_right(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_current_trace_level_match_all(
  self_ : CurrentTraceLevel,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_current_trace_level_replace_all(
  self_ : CurrentTraceLevel,
  search_value : CurrentTraceLevelReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_current_trace_level_at(
  self_ : CurrentTraceLevel,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_current_trace_level_is_well_formed(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_current_trace_level_to_well_formed(
  self_ : CurrentTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_minimum_trace_level_to_string(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_minimum_trace_level_char_at(
  self_ : MinimumTraceLevel,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_minimum_trace_level_char_code_at(
  self_ : MinimumTraceLevel,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_minimum_trace_level_index_of(
  self_ : MinimumTraceLevel,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_minimum_trace_level_last_index_of(
  self_ : MinimumTraceLevel,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_minimum_trace_level_locale_compare(
  self_ : MinimumTraceLevel,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_minimum_trace_level_match_(
  self_ : MinimumTraceLevel,
  regexp : MinimumTraceLevelMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_minimum_trace_level_replace(
  self_ : MinimumTraceLevel,
  search_value : MinimumTraceLevelReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_minimum_trace_level_search(
  self_ : MinimumTraceLevel,
  regexp : MinimumTraceLevelSearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_minimum_trace_level_slice(
  self_ : MinimumTraceLevel,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_minimum_trace_level_split(
  self_ : MinimumTraceLevel,
  separator : MinimumTraceLevelSplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_minimum_trace_level_substring(
  self_ : MinimumTraceLevel,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_minimum_trace_level_to_lower_case(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_minimum_trace_level_to_locale_lower_case(
  self_ : MinimumTraceLevel,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_minimum_trace_level_to_upper_case(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_minimum_trace_level_to_locale_upper_case(
  self_ : MinimumTraceLevel,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_minimum_trace_level_trim(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_minimum_trace_level_substr(
  self_ : MinimumTraceLevel,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_minimum_trace_level_value_of(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_minimum_trace_level_code_point_at(
  self_ : MinimumTraceLevel,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_minimum_trace_level_includes(
  self_ : MinimumTraceLevel,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_minimum_trace_level_ends_with(
  self_ : MinimumTraceLevel,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_minimum_trace_level_normalize(
  self_ : MinimumTraceLevel,
  form : String,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_minimum_trace_level_repeat(
  self_ : MinimumTraceLevel,
  count : Int32,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_minimum_trace_level_starts_with(
  self_ : MinimumTraceLevel,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_minimum_trace_level_anchor(
  self_ : MinimumTraceLevel,
  name : String,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_minimum_trace_level_big(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_minimum_trace_level_blink(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_minimum_trace_level_bold(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_minimum_trace_level_fixed(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_minimum_trace_level_fontcolor(
  self_ : MinimumTraceLevel,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_minimum_trace_level_fontsize(
  self_ : MinimumTraceLevel,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_minimum_trace_level_italics(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_minimum_trace_level_link(
  self_ : MinimumTraceLevel,
  url : String,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_minimum_trace_level_small(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_minimum_trace_level_strike(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_minimum_trace_level_sub(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_minimum_trace_level_sup(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_minimum_trace_level_iterator_281474976710661(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_minimum_trace_level_pad_start(
  self_ : MinimumTraceLevel,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_minimum_trace_level_pad_end(
  self_ : MinimumTraceLevel,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_minimum_trace_level_trim_end(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_minimum_trace_level_trim_start(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_minimum_trace_level_trim_left(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_minimum_trace_level_trim_right(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_minimum_trace_level_match_all(
  self_ : MinimumTraceLevel,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_minimum_trace_level_replace_all(
  self_ : MinimumTraceLevel,
  search_value : MinimumTraceLevelReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_minimum_trace_level_at(
  self_ : MinimumTraceLevel,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_minimum_trace_level_is_well_formed(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_minimum_trace_level_to_well_formed(
  self_ : MinimumTraceLevel,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
#module("effect/observability/Otlp")
extern "js" fn ffi_otlp_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_otlp_options(
  headers : @ffi.Js,
  logger_exclude_log_spans : @ffi.Js,
  logger_merge_with_existing : @ffi.Js,
) -> @ffi.Js =
  #| (headers, loggerExcludeLogSpans, loggerMergeWithExisting) => {
  #|   const _o = {};
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (loggerExcludeLogSpans !== undefined) _o["loggerExcludeLogSpans"] = loggerExcludeLogSpans;
  #|   if (loggerMergeWithExisting !== undefined) _o["loggerMergeWithExisting"] = loggerMergeWithExisting;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/Otlp")
extern "js" fn ffi_otlp_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
#module("effect/observability/Otlp")
extern "js" fn ffi_otlp_layer_protobuf(options : @ffi.Js) -> @ffi.Js = "layerProtobuf"

///|
extern "js" fn ffi_svc_flusher_register(
  self_ : Flusher,
  run : @ffi.Js,
) -> @ffi.Js =
  #| (self_, run) => self_.register(run)

///|
extern "js" fn ffi_otlp_exporter_layer_flusher() -> @ffi.Js =
  #| () => import("effect/observability/OtlpExporter").then((m) => m.layerFlusher)

///|
#module("effect/observability/OtlpExporter")
extern "js" fn ffi_otlp_exporter_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/observability/OtlpLogger")
extern "js" fn ffi_otlp_logger_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/observability/OtlpLogger")
extern "js" fn ffi_otlp_logger_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_otlp_logger_options(
  headers : @ffi.Js,
  exclude_log_spans : @ffi.Js,
  merge_with_existing : @ffi.Js,
) -> @ffi.Js =
  #| (headers, excludeLogSpans, mergeWithExisting) => {
  #|   const _o = {};
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (excludeLogSpans !== undefined) _o["excludeLogSpans"] = excludeLogSpans;
  #|   if (mergeWithExisting !== undefined) _o["mergeWithExisting"] = mergeWithExisting;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/OtlpLogger")
extern "js" fn ffi_otlp_logger_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
#module("effect/observability/OtlpMetrics")
extern "js" fn ffi_otlp_metrics_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/observability/OtlpMetrics")
extern "js" fn ffi_otlp_metrics_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_otlp_metrics_options(headers : @ffi.Js) -> @ffi.Js =
  #| (headers) => {
  #|   const _o = {};
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/OtlpMetrics")
extern "js" fn ffi_otlp_metrics_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
#module("effect/observability/OtlpProxy")
extern "js" fn ffi_otlp_proxy_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/observability/OtlpProxy")
extern "js" fn ffi_otlp_proxy_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_otlp_proxy_options(
  headers : @ffi.Js,
  max_body_size : @ffi.Js,
  timeout : @ffi.Js,
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (headers, maxBodySize, timeout, prefix) => {
  #|   const _o = {};
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (maxBodySize !== undefined) _o["maxBodySize"] = maxBodySize;
  #|   if (timeout !== undefined) _o["timeout"] = timeout;
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/OtlpProxy")
extern "js" fn ffi_otlp_proxy_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
extern "js" fn ffi_opts_otlp_resource_options(
  service_name : @ffi.Js,
  service_version : @ffi.Js,
  attributes : @ffi.Js,
) -> @ffi.Js =
  #| (serviceName, serviceVersion, attributes) => {
  #|   const _o = {};
  #|   if (serviceName !== undefined) _o["serviceName"] = serviceName;
  #|   if (serviceVersion !== undefined) _o["serviceVersion"] = serviceVersion;
  #|   if (attributes !== undefined) _o["attributes"] = attributes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_make(options : @ffi.Js) -> Resource = "make"

///|
extern "js" fn ffi_opts_otlp_resource_options_2(
  service_name : @ffi.Js,
  service_version : @ffi.Js,
  attributes : @ffi.Js,
) -> @ffi.Js =
  #| (serviceName, serviceVersion, attributes) => {
  #|   const _o = {};
  #|   if (serviceName !== undefined) _o["serviceName"] = serviceName;
  #|   if (serviceVersion !== undefined) _o["serviceVersion"] = serviceVersion;
  #|   if (attributes !== undefined) _o["attributes"] = attributes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_from_config(options : @ffi.Js) -> @ffi.Js = "fromConfig"

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_service_name_unsafe(
  resource : Resource,
) -> String = "serviceNameUnsafe"

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_entries_to_attributes(
  entries : FixedArray[@ffi.Js],
) -> @ffi.Js = "entriesToAttributes"

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_unknown_to_attribute_value(
  value : @ffi.Js,
) -> AnyValue = "unknownToAttributeValue"

///|
extern "js" fn ffi_svc_otlp_serialization_traces(
  self_ : OtlpSerialization,
  data : TraceData,
) -> @ffi.Js =
  #| (self_, data) => self_.traces(data)

///|
extern "js" fn ffi_svc_otlp_serialization_metrics(
  self_ : OtlpSerialization,
  data : MetricsData,
) -> @ffi.Js =
  #| (self_, data) => self_.metrics(data)

///|
extern "js" fn ffi_svc_otlp_serialization_logs(
  self_ : OtlpSerialization,
  data : LogsData,
) -> @ffi.Js =
  #| (self_, data) => self_.logs(data)

///|
extern "js" fn ffi_otlp_serialization_layer_json() -> @ffi.Js =
  #| () => import("effect/observability/OtlpSerialization").then((m) => m.layerJson)

///|
extern "js" fn ffi_otlp_serialization_layer_protobuf() -> @ffi.Js =
  #| () => import("effect/observability/OtlpSerialization").then((m) => m.layerProtobuf)

///|
#module("effect/observability/OtlpTracer")
extern "js" fn ffi_otlp_tracer_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/observability/OtlpTracer")
extern "js" fn ffi_otlp_tracer_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_otlp_tracer_options(headers : @ffi.Js) -> @ffi.Js =
  #| (headers) => {
  #|   const _o = {};
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/OtlpTracer")
extern "js" fn ffi_otlp_tracer_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
extern "js" fn ffi_opts_prometheus_metrics_options(prefix : @ffi.Js) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/PrometheusMetrics")
extern "js" fn ffi_prometheus_metrics_format_unsafe(
  context : Context,
  options : @ffi.Js,
) -> String = "formatUnsafe"

///|
extern "js" fn ffi_opts_prometheus_metrics_options_2(
  prefix : @ffi.Js,
) -> @ffi.Js =
  #| (prefix) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/PrometheusMetrics")
extern "js" fn ffi_prometheus_metrics_layer_http(options : @ffi.Js) -> @ffi.Js = "layerHttp"

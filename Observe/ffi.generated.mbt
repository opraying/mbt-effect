// Generated FFI declarations by scripts/gen-effect.mjs for Observe. Do not edit.

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_order(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "Order"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_equivalence(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "Equivalence"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_get_ordinal(self_ : @ffi.Js) -> @ffi.Js = "getOrdinal"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_greater_than(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "isGreaterThan"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_greater_than_or_equal_to(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "isGreaterThanOrEqualTo"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_less_than(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "isLessThan"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_less_than_or_equal_to(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "isLessThanOrEqualTo"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_enabled(self_ : @ffi.Js) -> @ffi.Js = "isEnabled"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_is_logger(u : @ffi.Js) -> @ffi.Js = "isLogger"

///|
extern "js" fn ffi_svc_current_loggers_for_each(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_current_loggers_has(
  self_ : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.has(value)

///|
extern "js" fn ffi_svc_current_loggers_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_current_loggers_entries(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_current_loggers_keys(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_current_loggers_values(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_current_loggers_union(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js =
  #| (self_, other) => self_.union(other)

///|
extern "js" fn ffi_svc_current_loggers_intersection(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js =
  #| (self_, other) => self_.intersection(other)

///|
extern "js" fn ffi_svc_current_loggers_difference(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js =
  #| (self_, other) => self_.difference(other)

///|
extern "js" fn ffi_svc_current_loggers_symmetric_difference(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js =
  #| (self_, other) => self_.symmetricDifference(other)

///|
extern "js" fn ffi_svc_current_loggers_is_subset_of(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js =
  #| (self_, other) => self_.isSubsetOf(other)

///|
extern "js" fn ffi_svc_current_loggers_is_superset_of(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js =
  #| (self_, other) => self_.isSupersetOf(other)

///|
extern "js" fn ffi_svc_current_loggers_is_disjoint_from(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js =
  #| (self_, other) => self_.isDisjointFrom(other)

///|
extern "js" fn ffi_svc_log_to_stderr_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
#module("effect/Logger")
extern "js" fn ffi_logger_map(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "map"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_with_console_log(self_ : @ffi.Js) -> @ffi.Js = "withConsoleLog"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_with_console_error(self_ : @ffi.Js) -> @ffi.Js = "withConsoleError"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_with_leveled_console(self_ : @ffi.Js) -> @ffi.Js = "withLeveledConsole"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_batched(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "batched"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_console_pretty(options : @ffi.Js) -> @ffi.Js = "consolePretty"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_console_pretty_browser(options : @ffi.Js) -> @ffi.Js = "consolePrettyBrowser"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_console_pretty_tty(options : @ffi.Js) -> @ffi.Js = "consolePrettyTty"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_to_file(
  self_ : @ffi.Js,
  path : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toFile"

///|
extern "js" fn ffi_svc_metric_registry_clear(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.clear()

///|
extern "js" fn ffi_svc_metric_registry_delete_(
  self_ : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key) => self_.delete(key)

///|
extern "js" fn ffi_svc_metric_registry_for_each(
  self_ : @ffi.Js,
  callbackfn : @ffi.Js,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_metric_registry_get(
  self_ : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key) => self_.get(key)

///|
extern "js" fn ffi_svc_metric_registry_has(
  self_ : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key) => self_.has(key)

///|
extern "js" fn ffi_svc_metric_registry_set(
  self_ : @ffi.Js,
  key : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key, value) => self_.set(key, value)

///|
extern "js" fn ffi_svc_metric_registry_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_metric_registry_entries(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_metric_registry_keys(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_metric_registry_values(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_metric_registry_get_or_insert(
  self_ : @ffi.Js,
  key : @ffi.Js,
  default_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key, defaultValue) => self_.getOrInsert(key, defaultValue)

///|
extern "js" fn ffi_svc_metric_registry_get_or_insert_computed(
  self_ : @ffi.Js,
  key : @ffi.Js,
  callback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key, callback) => self_.getOrInsertComputed(key, callback)

///|
#module("effect/Metric")
extern "js" fn ffi_metric_is_metric(u : @ffi.Js) -> @ffi.Js = "isMetric"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_summary(name : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "summary"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_summary_with_timestamp(
  name : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "summaryWithTimestamp"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_timer(name : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "timer"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_remove(self_ : @ffi.Js) -> @ffi.Js = "remove"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_remove_unsafe(
  self_ : @ffi.Js,
  context : @ffi.Js,
) -> @ffi.Js = "removeUnsafe"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_register_unsafe(
  self_ : @ffi.Js,
  context : @ffi.Js,
  hooks : @ffi.Js,
) -> @ffi.Js = "registerUnsafe"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_map_input(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "mapInput"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_with_constant_input(
  self_ : @ffi.Js,
  input : @ffi.Js,
) -> @ffi.Js = "withConstantInput"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_with_attributes(
  self_ : @ffi.Js,
  attributes : @ffi.Js,
) -> @ffi.Js = "withAttributes"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_snapshot_unsafe(context : @ffi.Js) -> @ffi.Js = "snapshotUnsafe"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_boundaries_from_iterable(
  iterable : @ffi.Js,
) -> @ffi.Js = "boundariesFromIterable"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_linear_boundaries(options : @ffi.Js) -> @ffi.Js = "linearBoundaries"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_exponential_boundaries(options : @ffi.Js) -> @ffi.Js = "exponentialBoundaries"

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
extern "js" fn ffi_tracer_external_span(options : @ffi.Js) -> @ffi.Js = "externalSpan"

///|
extern "js" fn ffi_svc_disable_propagation_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_current_trace_level_to_string(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_current_trace_level_char_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_current_trace_level_char_code_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_current_trace_level_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_current_trace_level_last_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_current_trace_level_locale_compare(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_current_trace_level_match_(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_current_trace_level_replace(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_current_trace_level_search(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_current_trace_level_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_current_trace_level_split(
  self_ : @ffi.Js,
  separator : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_current_trace_level_substring(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_current_trace_level_to_lower_case(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_current_trace_level_to_locale_lower_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_current_trace_level_to_upper_case(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_current_trace_level_to_locale_upper_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_current_trace_level_trim(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_current_trace_level_substr(
  self_ : @ffi.Js,
  from : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_current_trace_level_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_current_trace_level_code_point_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_current_trace_level_includes(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_current_trace_level_ends_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_current_trace_level_normalize(
  self_ : @ffi.Js,
  form : @ffi.Js,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_current_trace_level_repeat(
  self_ : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_current_trace_level_starts_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_current_trace_level_anchor(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_current_trace_level_big(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_current_trace_level_blink(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_current_trace_level_bold(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_current_trace_level_fixed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_current_trace_level_fontcolor(
  self_ : @ffi.Js,
  color : @ffi.Js,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_current_trace_level_fontsize(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_current_trace_level_italics(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_current_trace_level_link(
  self_ : @ffi.Js,
  url : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_current_trace_level_small(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_current_trace_level_strike(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_current_trace_level_sub(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_current_trace_level_sup(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_current_trace_level_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_current_trace_level_pad_start(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_current_trace_level_pad_end(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_current_trace_level_trim_end(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_current_trace_level_trim_start(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_current_trace_level_trim_left(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_current_trace_level_trim_right(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_current_trace_level_match_all(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_current_trace_level_replace_all(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_current_trace_level_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_current_trace_level_is_well_formed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_current_trace_level_to_well_formed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_minimum_trace_level_to_string(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_minimum_trace_level_char_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_minimum_trace_level_char_code_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_minimum_trace_level_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_minimum_trace_level_last_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_minimum_trace_level_locale_compare(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_minimum_trace_level_match_(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_minimum_trace_level_replace(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_minimum_trace_level_search(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_minimum_trace_level_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_minimum_trace_level_split(
  self_ : @ffi.Js,
  separator : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_minimum_trace_level_substring(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_minimum_trace_level_to_lower_case(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_minimum_trace_level_to_locale_lower_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_minimum_trace_level_to_upper_case(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_minimum_trace_level_to_locale_upper_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_minimum_trace_level_trim(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_minimum_trace_level_substr(
  self_ : @ffi.Js,
  from : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_minimum_trace_level_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_minimum_trace_level_code_point_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_minimum_trace_level_includes(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_minimum_trace_level_ends_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_minimum_trace_level_normalize(
  self_ : @ffi.Js,
  form : @ffi.Js,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_minimum_trace_level_repeat(
  self_ : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_minimum_trace_level_starts_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_minimum_trace_level_anchor(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_minimum_trace_level_big(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_minimum_trace_level_blink(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_minimum_trace_level_bold(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_minimum_trace_level_fixed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_minimum_trace_level_fontcolor(
  self_ : @ffi.Js,
  color : @ffi.Js,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_minimum_trace_level_fontsize(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_minimum_trace_level_italics(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_minimum_trace_level_link(
  self_ : @ffi.Js,
  url : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_minimum_trace_level_small(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_minimum_trace_level_strike(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_minimum_trace_level_sub(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_minimum_trace_level_sup(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_minimum_trace_level_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_minimum_trace_level_pad_start(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_minimum_trace_level_pad_end(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_minimum_trace_level_trim_end(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_minimum_trace_level_trim_start(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_minimum_trace_level_trim_left(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_minimum_trace_level_trim_right(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_minimum_trace_level_match_all(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_minimum_trace_level_replace_all(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_minimum_trace_level_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_minimum_trace_level_is_well_formed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_minimum_trace_level_to_well_formed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
#module("effect/observability/Otlp")
extern "js" fn ffi_otlp_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/observability/Otlp")
extern "js" fn ffi_otlp_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
#module("effect/observability/Otlp")
extern "js" fn ffi_otlp_layer_protobuf(options : @ffi.Js) -> @ffi.Js = "layerProtobuf"

///|
extern "js" fn ffi_svc_flusher_register(
  self_ : @ffi.Js,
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
#module("effect/observability/OtlpLogger")
extern "js" fn ffi_otlp_logger_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
#module("effect/observability/OtlpMetrics")
extern "js" fn ffi_otlp_metrics_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/observability/OtlpMetrics")
extern "js" fn ffi_otlp_metrics_layer(options : @ffi.Js) -> @ffi.Js = "layer"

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
#module("effect/observability/OtlpProxy")
extern "js" fn ffi_otlp_proxy_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_from_config(options : @ffi.Js) -> @ffi.Js = "fromConfig"

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_service_name_unsafe(
  resource : @ffi.Js,
) -> @ffi.Js = "serviceNameUnsafe"

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_entries_to_attributes(
  entries : @ffi.Js,
) -> @ffi.Js = "entriesToAttributes"

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_unknown_to_attribute_value(
  value : @ffi.Js,
) -> @ffi.Js = "unknownToAttributeValue"

///|
extern "js" fn ffi_svc_otlp_serialization_traces(
  self_ : @ffi.Js,
  data : @ffi.Js,
) -> @ffi.Js =
  #| (self_, data) => self_.traces(data)

///|
extern "js" fn ffi_svc_otlp_serialization_metrics(
  self_ : @ffi.Js,
  data : @ffi.Js,
) -> @ffi.Js =
  #| (self_, data) => self_.metrics(data)

///|
extern "js" fn ffi_svc_otlp_serialization_logs(
  self_ : @ffi.Js,
  data : @ffi.Js,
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
#module("effect/observability/OtlpTracer")
extern "js" fn ffi_otlp_tracer_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
#module("effect/observability/PrometheusMetrics")
extern "js" fn ffi_prometheus_metrics_format_unsafe(
  context : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "formatUnsafe"

///|
#module("effect/observability/PrometheusMetrics")
extern "js" fn ffi_prometheus_metrics_layer_http(options : @ffi.Js) -> @ffi.Js = "layerHttp"

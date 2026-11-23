// Generated FFI declarations by scripts/gen-effect.mjs for Data. Do not edit.

///|
#module("effect/Cron")
extern "js" fn ffi_cron_is_cron(u : @ffi.Js) -> Bool = "isCron"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_make(values : @ffi.Js) -> Cron = "make"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_is_cron_parse_error(u : @ffi.Js) -> Bool = "isCronParseError"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_parse_unsafe(
  cron : String,
  tz : @ffi.Js,
  options : @ffi.Js,
) -> Cron = "parseUnsafe"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_prev(cron : Cron, now : @ffi.Js) -> Utc = "prev"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_sequence(
  cron : Cron,
  now : @ffi.Js,
) -> IterableIterator = "sequence"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_equivalence(self_ : Cron, that : Cron) -> Bool = "Equivalence"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_date_time(u : @ffi.Js) -> Bool = "isDateTime"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_time_zone(u : @ffi.Js) -> Bool = "isTimeZone"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_time_zone_offset(u : @ffi.Js) -> Bool = "isTimeZoneOffset"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_time_zone_named(u : @ffi.Js) -> Bool = "isTimeZoneNamed"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_utc(self_ : DateTime) -> Bool = "isUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_zoned(self_ : DateTime) -> Bool = "isZoned"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_equivalence(
  self_ : DateTime,
  that : DateTime,
) -> Bool = "Equivalence"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_order(
  self_ : DateTime,
  that : DateTime,
) -> Ordering = "Order"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_clamp(
  self_ : @ffi.Js,
  options : DateTimeOptions,
) -> DateTimeClampOut = "clamp"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_from_date_unsafe(date : Utc) -> Utc = "fromDateUnsafe"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_from_epoch_seconds(seconds : Int32) -> Utc = "fromEpochSeconds"

///|
extern "js" fn ffi_opts_date_time_options(
  adjust_for_time_zone : @ffi.Js,
) -> @ffi.Js =
  #| (adjustForTimeZone) => {
  #|   const _o = {};
  #|   if (adjustForTimeZone !== undefined) _o["adjustForTimeZone"] = adjustForTimeZone;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_make_zoned_unsafe(
  input : @ffi.Js,
  options : @ffi.Js,
) -> Zoned = "makeZonedUnsafe"

///|
extern "js" fn ffi_opts_date_time_options_2(
  adjust_for_time_zone : @ffi.Js,
) -> @ffi.Js =
  #| (adjustForTimeZone) => {
  #|   const _o = {};
  #|   if (adjustForTimeZone !== undefined) _o["adjustForTimeZone"] = adjustForTimeZone;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_make_zoned(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeZoned"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_make_zoned_from_string(input : String) -> @ffi.Js = "makeZonedFromString"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_now_unsafe() -> Utc = "nowUnsafe"

///|
extern "js" fn ffi_opts_date_time_options_3(
  adjust_for_time_zone : @ffi.Js,
) -> @ffi.Js =
  #| (adjustForTimeZone) => {
  #|   const _o = {};
  #|   if (adjustForTimeZone !== undefined) _o["adjustForTimeZone"] = adjustForTimeZone;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_set_zone_offset(
  self_ : DateTime,
  offset : Int32,
  options : @ffi.Js,
) -> Zoned = "setZoneOffset"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_zone_make_named_unsafe(zone_id : String) -> Named = "zoneMakeNamedUnsafe"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_zone_make_named_effect(
  zone_id : String,
) -> @ffi.Js = "zoneMakeNamedEffect"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_zone_make_local() -> Named = "zoneMakeLocal"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_zone_from_string(zone : String) -> @ffi.Js = "zoneFromString"

///|
extern "js" fn ffi_opts_date_time_options_4(
  adjust_for_time_zone : @ffi.Js,
) -> @ffi.Js =
  #| (adjustForTimeZone) => {
  #|   const _o = {};
  #|   if (adjustForTimeZone !== undefined) _o["adjustForTimeZone"] = adjustForTimeZone;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_set_zone_named(
  self_ : DateTime,
  zone_id : String,
  options : @ffi.Js,
) -> @ffi.Js = "setZoneNamed"

///|
extern "js" fn ffi_opts_date_time_options_5(
  adjust_for_time_zone : @ffi.Js,
) -> @ffi.Js =
  #| (adjustForTimeZone) => {
  #|   const _o = {};
  #|   if (adjustForTimeZone !== undefined) _o["adjustForTimeZone"] = adjustForTimeZone;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_set_zone_named_unsafe(
  self_ : DateTime,
  zone_id : String,
  options : @ffi.Js,
) -> Zoned = "setZoneNamedUnsafe"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_distance(
  self_ : DateTime,
  other : DateTime,
) -> @ffi.Js = "distance"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_min(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> DateTimeMinOut = "min"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_max(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> DateTimeMaxOut = "max"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_greater_than(
  self_ : DateTime,
  that : DateTime,
) -> Bool = "isGreaterThan"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_greater_than_or_equal_to(
  self_ : DateTime,
  that : DateTime,
) -> Bool = "isGreaterThanOrEqualTo"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_less_than(
  self_ : DateTime,
  that : DateTime,
) -> Bool = "isLessThan"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_less_than_or_equal_to(
  self_ : DateTime,
  that : DateTime,
) -> Bool = "isLessThanOrEqualTo"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_between(
  self_ : DateTime,
  options : DateTimeOptions,
) -> Bool = "between"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_future(self_ : DateTime) -> @ffi.Js = "isFuture"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_future_unsafe(self_ : DateTime) -> Bool = "isFutureUnsafe"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_past(self_ : DateTime) -> @ffi.Js = "isPast"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_past_unsafe(self_ : DateTime) -> Bool = "isPastUnsafe"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_to_date_utc(self_ : DateTime) -> Utc = "toDateUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_to_date(self_ : DateTime) -> Utc = "toDate"

///|
#module("effect/DateTime")
extern "js" fn ffi_zoned_zoned_offset(self_ : Zoned) -> Double = "zonedOffset"

///|
#module("effect/DateTime")
extern "js" fn ffi_zoned_zoned_offset_iso(self_ : Zoned) -> String = "zonedOffsetIso"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_to_epoch_seconds(self_ : DateTime) -> Double = "toEpochSeconds"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_remove_time(self_ : DateTime) -> Utc = "removeTime"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_to_parts(self_ : DateTime) -> PartsWithWeekday = "toParts"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_to_parts_utc(self_ : DateTime) -> PartsWithWeekday = "toPartsUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_get_part_utc(
  self_ : DateTime,
  part : DateTimePart,
) -> Double = "getPartUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_get_part(
  self_ : DateTime,
  part : DateTimePart,
) -> Double = "getPart"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_set_parts(
  self_ : @ffi.Js,
  parts : DateTimeParts,
) -> @ffi.Js = "setParts"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_set_parts_utc(
  self_ : @ffi.Js,
  parts : DateTimeParts,
) -> @ffi.Js = "setPartsUtc"

///|
extern "js" fn ffi_svc_current_time_zone_to_string(
  self_ : CurrentTimeZone,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_current_time_zone_to_json(
  self_ : CurrentTimeZone,
) -> @ffi.Js =
  #| (self_) => self_.toJSON()

///|
extern "js" fn ffi_svc_current_time_zone_node_inspect_symbol_281474976710706(
  self_ : CurrentTimeZone,
) -> @ffi.Js =
  #| (self_) => self_.__@NodeInspectSymbol@281474976710706()

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_set_zone_current(self_ : DateTime) -> @ffi.Js = "setZoneCurrent"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_with_current_zone(
  self_ : @ffi.Js,
  value : TimeZone,
) -> @ffi.Js = "withCurrentZone"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_with_current_zone_local(
  effect : @ffi.Js,
) -> @ffi.Js = "withCurrentZoneLocal"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_with_current_zone_offset(
  effect : @ffi.Js,
  offset : Int32,
) -> @ffi.Js = "withCurrentZoneOffset"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_with_current_zone_named(
  effect : @ffi.Js,
  zone : String,
) -> @ffi.Js = "withCurrentZoneNamed"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_mutate(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "mutate"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_mutate_utc(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mutateUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_map_epoch_millis(
  self_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapEpochMillis"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_with_date(
  self_ : DateTime,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "withDate"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_with_date_utc(
  self_ : DateTime,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "withDateUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_match_(
  self_ : DateTime,
  options : DateTimeOptions,
) -> DateTimeMatchOut = "match"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_add_duration(
  self_ : @ffi.Js,
  duration : @ffi.Js,
) -> @ffi.Js = "addDuration"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_subtract_duration(
  self_ : @ffi.Js,
  duration : @ffi.Js,
) -> @ffi.Js = "subtractDuration"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_subtract(
  self_ : @ffi.Js,
  parts : DateTimeParts,
) -> @ffi.Js = "subtract"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_start_of(
  self_ : @ffi.Js,
  part : UnitSingular,
  options : @ffi.Js,
) -> @ffi.Js = "startOf"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_end_of(
  self_ : @ffi.Js,
  part : UnitSingular,
  options : @ffi.Js,
) -> @ffi.Js = "endOf"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_nearest(
  self_ : @ffi.Js,
  part : UnitSingular,
  options : @ffi.Js,
) -> @ffi.Js = "nearest"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_format(
  self_ : DateTime,
  options : @ffi.Js,
) -> String = "format"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_format_local(
  self_ : DateTime,
  options : @ffi.Js,
) -> String = "formatLocal"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_format_utc(
  self_ : DateTime,
  options : @ffi.Js,
) -> String = "formatUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_format_intl(
  self_ : DateTime,
  format : DateTimeFormat,
) -> String = "formatIntl"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_layer_current_zone(resource : NoInfer) -> @ffi.Js = "layerCurrentZone"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_layer_current_zone_offset(
  offset : Int32,
) -> @ffi.Js = "layerCurrentZoneOffset"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_layer_current_zone_named(
  zone_id : String,
) -> @ffi.Js = "layerCurrentZoneNamed"

///|
extern "js" fn ffi_date_time_layer_current_zone_local() -> @ffi.Js =
  #| () => import("effect/DateTime").then((m) => m.layerCurrentZoneLocal)

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_is_sem_ver_error(u : @ffi.Js) -> Bool = "isSemVerError"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_is_sem_ver(u : @ffi.Js) -> Bool = "isSemVer"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_make(components : Components) -> SemVer = "make"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_parse_unsafe(input : String) -> SemVer = "parseUnsafe"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_from_input(input : @ffi.Js) -> @ffi.Js = "fromInput"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_from_input_unsafe(input : @ffi.Js) -> SemVer = "fromInputUnsafe"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_is_prerelease(self_ : SemVer) -> Bool = "isPrerelease"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_has_build(self_ : SemVer) -> Bool = "hasBuild"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_is_initial_development(self_ : SemVer) -> Bool = "isInitialDevelopment"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_equivalence(self_ : SemVer, that : SemVer) -> Bool = "Equivalence"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_is_less_than(self_ : SemVer, that : SemVer) -> Bool = "isLessThan"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_is_less_than_or_equal_to(
  self_ : SemVer,
  that : SemVer,
) -> Bool = "isLessThanOrEqualTo"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_is_greater_than(
  self_ : SemVer,
  that : SemVer,
) -> Bool = "isGreaterThan"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_is_greater_than_or_equal_to(
  self_ : SemVer,
  that : SemVer,
) -> Bool = "isGreaterThanOrEqualTo"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_between(
  self_ : SemVer,
  options : SemVerOptions,
) -> Bool = "between"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_min(self_ : SemVer, that : SemVer) -> SemVer = "min"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_max(self_ : SemVer, that : SemVer) -> SemVer = "max"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_clamp(
  self_ : SemVer,
  options : SemVerOptions,
) -> SemVer = "clamp"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_with_prerelease(
  self_ : SemVer,
  prerelease : FixedArray[@ffi.Js],
) -> SemVer = "withPrerelease"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_with_build(
  self_ : SemVer,
  build : FixedArray[@ffi.Js],
) -> SemVer = "withBuild"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_release(self_ : SemVer) -> SemVer = "release"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_bump_premajor(
  self_ : SemVer,
  identifier : @ffi.Js,
) -> SemVer = "bumpPremajor"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_bump_preminor(
  self_ : SemVer,
  identifier : @ffi.Js,
) -> SemVer = "bumpPreminor"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_bump_prepatch(
  self_ : SemVer,
  identifier : @ffi.Js,
) -> SemVer = "bumpPrepatch"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_bump_prerelease(
  self_ : SemVer,
  identifier : @ffi.Js,
) -> SemVer = "bumpPrerelease"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_bump(
  self_ : SemVer,
  release_type : ReleaseType,
  identifier : @ffi.Js,
) -> SemVer = "bump"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_difference(self_ : SemVer, that : SemVer) -> @ffi.Js = "difference"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_is_sem_ver_range(u : @ffi.Js) -> Bool = "isSemVerRange"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_parse_unsafe(input : String) -> SemVerRange = "parseUnsafe"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_from_input(input : @ffi.Js) -> @ffi.Js = "fromInput"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_from_input_unsafe(
  input : @ffi.Js,
) -> SemVerRange = "fromInputUnsafe"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_exact(version : @ffi.Js) -> SemVerRange = "exact"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_greater_than(version : @ffi.Js) -> SemVerRange = "greaterThan"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_greater_than_or_equal_to(
  version : @ffi.Js,
) -> SemVerRange = "greaterThanOrEqualTo"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_less_than(version : @ffi.Js) -> SemVerRange = "lessThan"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_less_than_or_equal_to(
  version : @ffi.Js,
) -> SemVerRange = "lessThanOrEqualTo"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_caret(version : @ffi.Js) -> SemVerRange = "caret"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_tilde(version : @ffi.Js) -> SemVerRange = "tilde"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_between(
  options : SemVerRangeOptions,
) -> SemVerRange = "between"

///|
extern "js" fn ffi_opts_sem_ver_range_options(
  include_prerelease : @ffi.Js,
) -> @ffi.Js =
  #| (includePrerelease) => {
  #|   const _o = {};
  #|   if (includePrerelease !== undefined) _o["includePrerelease"] = includePrerelease;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_max_satisfying(
  self_ : SemVerRange,
  versions : FixedArray[@ffi.Js],
  options : @ffi.Js,
) -> @ffi.Js = "maxSatisfying"

///|
extern "js" fn ffi_opts_sem_ver_range_options_2(
  include_prerelease : @ffi.Js,
) -> @ffi.Js =
  #| (includePrerelease) => {
  #|   const _o = {};
  #|   if (includePrerelease !== undefined) _o["includePrerelease"] = includePrerelease;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_min_satisfying(
  self_ : SemVerRange,
  versions : FixedArray[@ffi.Js],
  options : @ffi.Js,
) -> @ffi.Js = "minSatisfying"

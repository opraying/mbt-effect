// Generated FFI declarations by scripts/gen-effect.mjs for Data. Do not edit.

///|
#module("effect/Cron")
extern "js" fn ffi_cron_is_cron(u : @ffi.Js) -> @ffi.Js = "isCron"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_make(values : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_is_cron_parse_error(u : @ffi.Js) -> @ffi.Js = "isCronParseError"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_parse_unsafe(
  cron : @ffi.Js,
  tz : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "parseUnsafe"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_prev(cron : @ffi.Js, now : @ffi.Js) -> @ffi.Js = "prev"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_sequence(cron : @ffi.Js, now : @ffi.Js) -> @ffi.Js = "sequence"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_equivalence(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "Equivalence"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_date_time(u : @ffi.Js) -> @ffi.Js = "isDateTime"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_time_zone(u : @ffi.Js) -> @ffi.Js = "isTimeZone"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_time_zone_offset(u : @ffi.Js) -> @ffi.Js = "isTimeZoneOffset"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_time_zone_named(u : @ffi.Js) -> @ffi.Js = "isTimeZoneNamed"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_utc(self_ : @ffi.Js) -> @ffi.Js = "isUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_zoned(self_ : @ffi.Js) -> @ffi.Js = "isZoned"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_equivalence(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "Equivalence"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_order(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "Order"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_clamp(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "clamp"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_from_date_unsafe(date : @ffi.Js) -> @ffi.Js = "fromDateUnsafe"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_from_epoch_seconds(seconds : @ffi.Js) -> @ffi.Js = "fromEpochSeconds"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_make_zoned_unsafe(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeZonedUnsafe"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_make_zoned(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeZoned"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_make_zoned_from_string(input : @ffi.Js) -> @ffi.Js = "makeZonedFromString"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_now_unsafe() -> @ffi.Js = "nowUnsafe"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_set_zone_offset(
  self_ : @ffi.Js,
  offset : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "setZoneOffset"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_zone_make_named_unsafe(
  zone_id : @ffi.Js,
) -> @ffi.Js = "zoneMakeNamedUnsafe"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_zone_make_named_effect(
  zone_id : @ffi.Js,
) -> @ffi.Js = "zoneMakeNamedEffect"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_zone_make_local() -> @ffi.Js = "zoneMakeLocal"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_zone_from_string(zone : @ffi.Js) -> @ffi.Js = "zoneFromString"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_set_zone_named(
  self_ : @ffi.Js,
  zone_id : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "setZoneNamed"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_set_zone_named_unsafe(
  self_ : @ffi.Js,
  zone_id : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "setZoneNamedUnsafe"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_distance(
  self_ : @ffi.Js,
  other : @ffi.Js,
) -> @ffi.Js = "distance"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_min(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "min"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_max(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "max"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_greater_than(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "isGreaterThan"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_greater_than_or_equal_to(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "isGreaterThanOrEqualTo"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_less_than(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "isLessThan"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_less_than_or_equal_to(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "isLessThanOrEqualTo"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_between(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "between"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_future(self_ : @ffi.Js) -> @ffi.Js = "isFuture"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_future_unsafe(self_ : @ffi.Js) -> @ffi.Js = "isFutureUnsafe"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_past(self_ : @ffi.Js) -> @ffi.Js = "isPast"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_is_past_unsafe(self_ : @ffi.Js) -> @ffi.Js = "isPastUnsafe"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_to_date_utc(self_ : @ffi.Js) -> @ffi.Js = "toDateUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_to_date(self_ : @ffi.Js) -> @ffi.Js = "toDate"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_zoned_offset(self_ : @ffi.Js) -> @ffi.Js = "zonedOffset"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_zoned_offset_iso(self_ : @ffi.Js) -> @ffi.Js = "zonedOffsetIso"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_to_epoch_seconds(self_ : @ffi.Js) -> @ffi.Js = "toEpochSeconds"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_remove_time(self_ : @ffi.Js) -> @ffi.Js = "removeTime"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_to_parts(self_ : @ffi.Js) -> @ffi.Js = "toParts"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_to_parts_utc(self_ : @ffi.Js) -> @ffi.Js = "toPartsUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_get_part_utc(
  self_ : @ffi.Js,
  part : @ffi.Js,
) -> @ffi.Js = "getPartUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_get_part(
  self_ : @ffi.Js,
  part : @ffi.Js,
) -> @ffi.Js = "getPart"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_set_parts(
  self_ : @ffi.Js,
  parts : @ffi.Js,
) -> @ffi.Js = "setParts"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_set_parts_utc(
  self_ : @ffi.Js,
  parts : @ffi.Js,
) -> @ffi.Js = "setPartsUtc"

///|
extern "js" fn ffi_svc_current_time_zone_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_current_time_zone_to_json(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toJSON()

///|
extern "js" fn ffi_svc_current_time_zone_node_inspect_symbol_281474976710704(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@NodeInspectSymbol@281474976710704()

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_set_zone_current(self_ : @ffi.Js) -> @ffi.Js = "setZoneCurrent"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_with_current_zone(
  self_ : @ffi.Js,
  value : @ffi.Js,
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
  offset : @ffi.Js,
) -> @ffi.Js = "withCurrentZoneOffset"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_with_current_zone_named(
  effect : @ffi.Js,
  zone : @ffi.Js,
) -> @ffi.Js = "withCurrentZoneNamed"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_mutate(
  self_ : @ffi.Js,
  f : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "mutate"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_mutate_utc(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "mutateUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_map_epoch_millis(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "mapEpochMillis"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_with_date(self_ : @ffi.Js, f : @ffi.Js) -> @ffi.Js = "withDate"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_with_date_utc(
  self_ : @ffi.Js,
  f : @ffi.Js,
) -> @ffi.Js = "withDateUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_match_(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "match"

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
  parts : @ffi.Js,
) -> @ffi.Js = "subtract"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_start_of(
  self_ : @ffi.Js,
  part : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "startOf"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_end_of(
  self_ : @ffi.Js,
  part : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "endOf"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_nearest(
  self_ : @ffi.Js,
  part : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "nearest"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_format(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "format"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_format_local(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "formatLocal"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_format_utc(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "formatUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_format_intl(
  self_ : @ffi.Js,
  format : @ffi.Js,
) -> @ffi.Js = "formatIntl"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_layer_current_zone(resource : @ffi.Js) -> @ffi.Js = "layerCurrentZone"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_layer_current_zone_offset(
  offset : @ffi.Js,
) -> @ffi.Js = "layerCurrentZoneOffset"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_layer_current_zone_named(
  zone_id : @ffi.Js,
) -> @ffi.Js = "layerCurrentZoneNamed"

///|
extern "js" fn ffi_date_time_layer_current_zone_local() -> @ffi.Js =
  #| () => import("effect/DateTime").then((m) => m.layerCurrentZoneLocal)

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_is_sem_ver_error(u : @ffi.Js) -> @ffi.Js = "isSemVerError"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_is_sem_ver(u : @ffi.Js) -> @ffi.Js = "isSemVer"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_make(components : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_parse_unsafe(input : @ffi.Js) -> @ffi.Js = "parseUnsafe"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_from_input(input : @ffi.Js) -> @ffi.Js = "fromInput"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_from_input_unsafe(input : @ffi.Js) -> @ffi.Js = "fromInputUnsafe"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_is_prerelease(self_ : @ffi.Js) -> @ffi.Js = "isPrerelease"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_has_build(self_ : @ffi.Js) -> @ffi.Js = "hasBuild"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_is_initial_development(self_ : @ffi.Js) -> @ffi.Js = "isInitialDevelopment"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_equivalence(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "Equivalence"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_is_less_than(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "isLessThan"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_is_less_than_or_equal_to(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "isLessThanOrEqualTo"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_is_greater_than(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "isGreaterThan"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_is_greater_than_or_equal_to(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "isGreaterThanOrEqualTo"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_between(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "between"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_min(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "min"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_max(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "max"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_clamp(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "clamp"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_with_prerelease(
  self_ : @ffi.Js,
  prerelease : @ffi.Js,
) -> @ffi.Js = "withPrerelease"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_with_build(
  self_ : @ffi.Js,
  build : @ffi.Js,
) -> @ffi.Js = "withBuild"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_release(self_ : @ffi.Js) -> @ffi.Js = "release"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_bump_premajor(
  self_ : @ffi.Js,
  identifier : @ffi.Js,
) -> @ffi.Js = "bumpPremajor"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_bump_preminor(
  self_ : @ffi.Js,
  identifier : @ffi.Js,
) -> @ffi.Js = "bumpPreminor"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_bump_prepatch(
  self_ : @ffi.Js,
  identifier : @ffi.Js,
) -> @ffi.Js = "bumpPrepatch"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_bump_prerelease(
  self_ : @ffi.Js,
  identifier : @ffi.Js,
) -> @ffi.Js = "bumpPrerelease"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_bump(
  self_ : @ffi.Js,
  release_type : @ffi.Js,
  identifier : @ffi.Js,
) -> @ffi.Js = "bump"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_difference(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "difference"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_is_sem_ver_range(u : @ffi.Js) -> @ffi.Js = "isSemVerRange"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_parse_unsafe(input : @ffi.Js) -> @ffi.Js = "parseUnsafe"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_from_input(input : @ffi.Js) -> @ffi.Js = "fromInput"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_from_input_unsafe(input : @ffi.Js) -> @ffi.Js = "fromInputUnsafe"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_exact(version : @ffi.Js) -> @ffi.Js = "exact"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_greater_than(version : @ffi.Js) -> @ffi.Js = "greaterThan"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_greater_than_or_equal_to(
  version : @ffi.Js,
) -> @ffi.Js = "greaterThanOrEqualTo"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_less_than(version : @ffi.Js) -> @ffi.Js = "lessThan"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_less_than_or_equal_to(
  version : @ffi.Js,
) -> @ffi.Js = "lessThanOrEqualTo"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_caret(version : @ffi.Js) -> @ffi.Js = "caret"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_tilde(version : @ffi.Js) -> @ffi.Js = "tilde"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_between(options : @ffi.Js) -> @ffi.Js = "between"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_max_satisfying(
  self_ : @ffi.Js,
  versions : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "maxSatisfying"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_min_satisfying(
  self_ : @ffi.Js,
  versions : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "minSatisfying"

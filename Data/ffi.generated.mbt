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
extern "js" fn ffi_opts_cron_options(on_dst_overlap : @ffi.Js) -> @ffi.Js =
  #| (onDstOverlap) => {
  #|   const _o = {};
  #|   if (onDstOverlap !== undefined) _o["onDstOverlap"] = onDstOverlap;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Cron")
extern "js" fn ffi_cron_parse_unsafe(
  cron : String,
  tz : @ffi.Js,
  options : @ffi.Js,
) -> Cron = "parseUnsafe"

///|
#module("effect/Cron")
extern "js" fn ffi_cron_prev(cron : Cron, now : @ffi.Js) -> @ffi.Js = "prev"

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
extern "js" fn ffi_opts_date_time_options(
  minimum : @ffi.Js,
  maximum : @ffi.Js,
) -> @ffi.Js =
  #| (minimum, maximum) => {
  #|   const _o = {};
  #|   if (minimum !== undefined) _o["minimum"] = minimum;
  #|   if (maximum !== undefined) _o["maximum"] = maximum;
  #|   return _o;
  #| }

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_clamp(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> DateTimeClampOut = "clamp"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_from_date_unsafe(date : @ffi.Js) -> Utc = "fromDateUnsafe"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_from_epoch_seconds(seconds : Double) -> Utc = "fromEpochSeconds"

///|
extern "js" fn ffi_opts_date_time_options_2(
  time_zone : @ffi.Js,
  adjust_for_time_zone : @ffi.Js,
  disambiguation : @ffi.Js,
) -> @ffi.Js =
  #| (timeZone, adjustForTimeZone, disambiguation) => {
  #|   const _o = {};
  #|   if (timeZone !== undefined) _o["timeZone"] = timeZone;
  #|   if (adjustForTimeZone !== undefined) _o["adjustForTimeZone"] = adjustForTimeZone;
  #|   if (disambiguation !== undefined) _o["disambiguation"] = disambiguation;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_make_zoned_unsafe(
  input : @ffi.Js,
  options : @ffi.Js,
) -> Zoned = "makeZonedUnsafe"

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
  disambiguation : @ffi.Js,
) -> @ffi.Js =
  #| (adjustForTimeZone, disambiguation) => {
  #|   const _o = {};
  #|   if (adjustForTimeZone !== undefined) _o["adjustForTimeZone"] = adjustForTimeZone;
  #|   if (disambiguation !== undefined) _o["disambiguation"] = disambiguation;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_set_zone_offset(
  self_ : DateTime,
  offset : Double,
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
#module("effect/DateTime")
extern "js" fn ffi_date_time_set_zone_named(
  self_ : DateTime,
  zone_id : String,
  options : @ffi.Js,
) -> @ffi.Js = "setZoneNamed"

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
  options : @ffi.Js,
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
extern "js" fn ffi_date_time_to_date_utc(self_ : DateTime) -> @ffi.Js = "toDateUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_to_date(self_ : DateTime) -> @ffi.Js = "toDate"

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
  part : String,
) -> Double = "getPartUtc"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_get_part(
  self_ : DateTime,
  part : String,
) -> Double = "getPart"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_set_parts(
  self_ : @ffi.Js,
  parts : DateTimePartsRaw,
) -> @ffi.Js = "setParts"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_set_parts_utc(
  self_ : @ffi.Js,
  parts : DateTimePartsRaw,
) -> @ffi.Js = "setPartsUtc"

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
  offset : Double,
) -> @ffi.Js = "withCurrentZoneOffset"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_with_current_zone_named(
  effect : @ffi.Js,
  zone : String,
) -> @ffi.Js = "withCurrentZoneNamed"

///|
fn _gen_try_decode_union_none(_raw : @Effect.RawError) -> Error? {
  None
}

///|
extern "js" fn ffi_opts_date_time_options_4(
  disambiguation : @ffi.Js,
) -> @ffi.Js =
  #| (disambiguation) => {
  #|   const _o = {};
  #|   if (disambiguation !== undefined) _o["disambiguation"] = disambiguation;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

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
extern "js" fn ffi_opts_date_time_options_5(
  on_utc : (@ffi.Js) -> @ffi.Js,
  on_zoned : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (onUtc, onZoned) => {
  #|   const _o = {};
  #|   if (onUtc !== undefined) _o["onUtc"] = onUtc;
  #|   if (onZoned !== undefined) _o["onZoned"] = onZoned;
  #|   return _o;
  #| }

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_match_(
  self_ : DateTime,
  options : @ffi.Js,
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
  parts : DateTimePartsRaw,
) -> @ffi.Js = "subtract"

///|
extern "js" fn ffi_opts_date_time_options_6(
  week_starts_on : @ffi.Js,
) -> @ffi.Js =
  #| (weekStartsOn) => {
  #|   const _o = {};
  #|   if (weekStartsOn !== undefined) _o["weekStartsOn"] = weekStartsOn;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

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
extern "js" fn ffi_opts_date_time_options_7(
  locale_matcher : @ffi.Js,
  weekday : @ffi.Js,
  era : @ffi.Js,
  year : @ffi.Js,
  month : @ffi.Js,
  day : @ffi.Js,
  hour : @ffi.Js,
  minute : @ffi.Js,
  second : @ffi.Js,
  time_zone_name : @ffi.Js,
  format_matcher : @ffi.Js,
  hour12 : @ffi.Js,
  time_zone : @ffi.Js,
  calendar : @ffi.Js,
  day_period : @ffi.Js,
  numbering_system : @ffi.Js,
  date_style : @ffi.Js,
  time_style : @ffi.Js,
  hour_cycle : @ffi.Js,
  fractional_second_digits : @ffi.Js,
  locale : @ffi.Js,
) -> @ffi.Js =
  #| (localeMatcher, weekday, era, year, month, day, hour, minute, second, timeZoneName, formatMatcher, hour12, timeZone, calendar, dayPeriod, numberingSystem, dateStyle, timeStyle, hourCycle, fractionalSecondDigits, locale) => {
  #|   const _o = {};
  #|   if (localeMatcher !== undefined) _o["localeMatcher"] = localeMatcher;
  #|   if (weekday !== undefined) _o["weekday"] = weekday;
  #|   if (era !== undefined) _o["era"] = era;
  #|   if (year !== undefined) _o["year"] = year;
  #|   if (month !== undefined) _o["month"] = month;
  #|   if (day !== undefined) _o["day"] = day;
  #|   if (hour !== undefined) _o["hour"] = hour;
  #|   if (minute !== undefined) _o["minute"] = minute;
  #|   if (second !== undefined) _o["second"] = second;
  #|   if (timeZoneName !== undefined) _o["timeZoneName"] = timeZoneName;
  #|   if (formatMatcher !== undefined) _o["formatMatcher"] = formatMatcher;
  #|   if (hour12 !== undefined) _o["hour12"] = hour12;
  #|   if (timeZone !== undefined) _o["timeZone"] = timeZone;
  #|   if (calendar !== undefined) _o["calendar"] = calendar;
  #|   if (dayPeriod !== undefined) _o["dayPeriod"] = dayPeriod;
  #|   if (numberingSystem !== undefined) _o["numberingSystem"] = numberingSystem;
  #|   if (dateStyle !== undefined) _o["dateStyle"] = dateStyle;
  #|   if (timeStyle !== undefined) _o["timeStyle"] = timeStyle;
  #|   if (hourCycle !== undefined) _o["hourCycle"] = hourCycle;
  #|   if (fractionalSecondDigits !== undefined) _o["fractionalSecondDigits"] = fractionalSecondDigits;
  #|   if (locale !== undefined) _o["locale"] = locale;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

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
extern "js" fn ffi_date_time_layer_current_zone(resource : TimeZone) -> @ffi.Js = "layerCurrentZone"

///|
#module("effect/DateTime")
extern "js" fn ffi_date_time_layer_current_zone_offset(
  offset : Double,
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
extern "js" fn ffi_sem_ver_from_input(input : String) -> @ffi.Js = "fromInput"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_from_input_unsafe(input : String) -> SemVer = "fromInputUnsafe"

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
extern "js" fn ffi_sem_ver_between(self_ : SemVer, options : @ffi.Js) -> Bool = "between"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_min(self_ : SemVer, that : SemVer) -> SemVer = "min"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_max(self_ : SemVer, that : SemVer) -> SemVer = "max"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_clamp(self_ : SemVer, options : @ffi.Js) -> SemVer = "clamp"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_with_prerelease(
  self_ : SemVer,
  prerelease : @ffi.Js,
) -> SemVer = "withPrerelease"

///|
#module("effect/SemVer")
extern "js" fn ffi_sem_ver_with_build(
  self_ : SemVer,
  build : @ffi.Js,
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
  release_type : @ffi.Js,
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
extern "js" fn ffi_sem_ver_range_from_input(input : String) -> @ffi.Js = "fromInput"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_from_input_unsafe(
  input : String,
) -> SemVerRange = "fromInputUnsafe"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_exact(version : String) -> SemVerRange = "exact"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_greater_than(version : String) -> SemVerRange = "greaterThan"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_greater_than_or_equal_to(
  version : String,
) -> SemVerRange = "greaterThanOrEqualTo"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_less_than(version : String) -> SemVerRange = "lessThan"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_less_than_or_equal_to(
  version : String,
) -> SemVerRange = "lessThanOrEqualTo"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_caret(version : String) -> SemVerRange = "caret"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_tilde(version : String) -> SemVerRange = "tilde"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_between(options : @ffi.Js) -> SemVerRange = "between"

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
  versions : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "maxSatisfying"

///|
#module("effect/SemVerRange")
extern "js" fn ffi_sem_ver_range_min_satisfying(
  self_ : SemVerRange,
  versions : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "minSatisfying"

///|
extern "js" fn ffi_get_named_tag(self_ : Named) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_named_id(self_ : Named) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_parts_with_weekday_millisecond(
  self_ : PartsWithWeekday,
) -> @ffi.Js =
  #| (self_) => self_.millisecond

///|
extern "js" fn ffi_get_parts_with_weekday_second(
  self_ : PartsWithWeekday,
) -> @ffi.Js =
  #| (self_) => self_.second

///|
extern "js" fn ffi_get_parts_with_weekday_minute(
  self_ : PartsWithWeekday,
) -> @ffi.Js =
  #| (self_) => self_.minute

///|
extern "js" fn ffi_get_parts_with_weekday_hour(
  self_ : PartsWithWeekday,
) -> @ffi.Js =
  #| (self_) => self_.hour

///|
extern "js" fn ffi_get_parts_with_weekday_day(
  self_ : PartsWithWeekday,
) -> @ffi.Js =
  #| (self_) => self_.day

///|
extern "js" fn ffi_get_parts_with_weekday_week_day(
  self_ : PartsWithWeekday,
) -> @ffi.Js =
  #| (self_) => self_.weekDay

///|
extern "js" fn ffi_get_parts_with_weekday_month(
  self_ : PartsWithWeekday,
) -> @ffi.Js =
  #| (self_) => self_.month

///|
extern "js" fn ffi_get_parts_with_weekday_year(
  self_ : PartsWithWeekday,
) -> @ffi.Js =
  #| (self_) => self_.year

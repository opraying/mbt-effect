// Generated FFI declarations by scripts/gen-effect.mjs for Rpc. Do not edit.

///|
extern "js" fn ffi_svc_summary_to_string(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_summary_char_at(self_ : Summary, pos : Int32) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_summary_char_code_at(
  self_ : Summary,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_summary_index_of(
  self_ : Summary,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_summary_last_index_of(
  self_ : Summary,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_summary_locale_compare(
  self_ : Summary,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_summary_match_(
  self_ : Summary,
  regexp : SummaryMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_summary_replace(
  self_ : Summary,
  search_value : SummaryReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_summary_search(
  self_ : Summary,
  regexp : SummarySearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_summary_slice(
  self_ : Summary,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_summary_split(
  self_ : Summary,
  separator : SummarySplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_summary_substring(
  self_ : Summary,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_summary_to_lower_case(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_summary_to_locale_lower_case(
  self_ : Summary,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_summary_to_upper_case(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_summary_to_locale_upper_case(
  self_ : Summary,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_summary_trim(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_summary_substr(
  self_ : Summary,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_summary_value_of(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_summary_code_point_at(
  self_ : Summary,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_summary_includes(
  self_ : Summary,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_summary_ends_with(
  self_ : Summary,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_summary_normalize(
  self_ : Summary,
  form : String,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_summary_repeat(
  self_ : Summary,
  count : Int32,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_summary_starts_with(
  self_ : Summary,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_summary_anchor(
  self_ : Summary,
  name : String,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_summary_big(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_summary_blink(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_summary_bold(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_summary_fixed(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_summary_fontcolor(
  self_ : Summary,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_summary_fontsize(
  self_ : Summary,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_summary_italics(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_summary_link(self_ : Summary, url : String) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_summary_small(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_summary_strike(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_summary_sub(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_summary_sup(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_summary_iterator_281474976710661(
  self_ : Summary,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_summary_pad_start(
  self_ : Summary,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_summary_pad_end(
  self_ : Summary,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_summary_trim_end(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_summary_trim_start(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_summary_trim_left(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_summary_trim_right(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_summary_match_all(
  self_ : Summary,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_summary_replace_all(
  self_ : Summary,
  search_value : SummaryReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_summary_at(self_ : Summary, index : Int32) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_summary_is_well_formed(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_summary_to_well_formed(self_ : Summary) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_description_to_string(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_description_char_at(
  self_ : Description,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_description_char_code_at(
  self_ : Description,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_description_index_of(
  self_ : Description,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_description_last_index_of(
  self_ : Description,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_description_locale_compare(
  self_ : Description,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_description_match_(
  self_ : Description,
  regexp : DescriptionMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_description_replace(
  self_ : Description,
  search_value : DescriptionReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_description_search(
  self_ : Description,
  regexp : DescriptionSearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_description_slice(
  self_ : Description,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_description_split(
  self_ : Description,
  separator : DescriptionSplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_description_substring(
  self_ : Description,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_description_to_lower_case(
  self_ : Description,
) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_description_to_locale_lower_case(
  self_ : Description,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_description_to_upper_case(
  self_ : Description,
) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_description_to_locale_upper_case(
  self_ : Description,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_description_trim(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_description_substr(
  self_ : Description,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_description_value_of(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_description_code_point_at(
  self_ : Description,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_description_includes(
  self_ : Description,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_description_ends_with(
  self_ : Description,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_description_normalize(
  self_ : Description,
  form : String,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_description_repeat(
  self_ : Description,
  count : Int32,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_description_starts_with(
  self_ : Description,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_description_anchor(
  self_ : Description,
  name : String,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_description_big(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_description_blink(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_description_bold(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_description_fixed(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_description_fontcolor(
  self_ : Description,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_description_fontsize(
  self_ : Description,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_description_italics(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_description_link(
  self_ : Description,
  url : String,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_description_small(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_description_strike(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_description_sub(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_description_sup(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_description_iterator_281474976710661(
  self_ : Description,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_description_pad_start(
  self_ : Description,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_description_pad_end(
  self_ : Description,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_description_trim_end(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_description_trim_start(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_description_trim_left(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_description_trim_right(self_ : Description) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_description_match_all(
  self_ : Description,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_description_replace_all(
  self_ : Description,
  search_value : DescriptionReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_description_at(
  self_ : Description,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_description_is_well_formed(
  self_ : Description,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_description_to_well_formed(
  self_ : Description,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_tags_to_string(self_ : Tags) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_tags_to_locale_string(self_ : Tags) -> @ffi.Js =
  #| (self_) => self_.toLocaleString()

///|
extern "js" fn ffi_svc_tags_join(self_ : Tags, separator : @ffi.Js) -> @ffi.Js =
  #| (self_, separator) => self_.join(separator)

///|
extern "js" fn ffi_svc_tags_slice(
  self_ : Tags,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_tags_index_of(
  self_ : Tags,
  search_element : OpenRPCTag,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.indexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_tags_last_index_of(
  self_ : Tags,
  search_element : OpenRPCTag,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.lastIndexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_tags_every(
  self_ : Tags,
  predicate : TagsEveryPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.every(predicate, thisArg)

///|
extern "js" fn ffi_svc_tags_some(
  self_ : Tags,
  predicate : TagsSomePredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.some(predicate, thisArg)

///|
extern "js" fn ffi_svc_tags_for_each(
  self_ : Tags,
  callbackfn : TagsForEachCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_tags_map(
  self_ : Tags,
  callbackfn : TagsMapCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.map(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_tags_filter(
  self_ : Tags,
  predicate : TagsFilterPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.filter(predicate, thisArg)

///|
extern "js" fn ffi_svc_tags_reduce(
  self_ : Tags,
  callbackfn : TagsReduceCallbackfn,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduce(callbackfn)

///|
extern "js" fn ffi_svc_tags_reduce_right(
  self_ : Tags,
  callbackfn : TagsReduceRightCallbackfn,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduceRight(callbackfn)

///|
extern "js" fn ffi_svc_tags_find(
  self_ : Tags,
  predicate : TagsFindPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.find(predicate, thisArg)

///|
extern "js" fn ffi_svc_tags_find_index(
  self_ : Tags,
  predicate : TagsFindIndexPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_tags_iterator_281474976710661(self_ : Tags) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_tags_entries(self_ : Tags) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_tags_keys(self_ : Tags) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_tags_values(self_ : Tags) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_tags_includes(
  self_ : Tags,
  search_element : OpenRPCTag,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.includes(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_tags_flat_map(
  self_ : Tags,
  callback : TagsFlatMapCallback,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback, thisArg) => self_.flatMap(callback, thisArg)

///|
extern "js" fn ffi_svc_tags_flat(self_ : Tags, depth : @ffi.Js) -> @ffi.Js =
  #| (self_, depth) => self_.flat(depth)

///|
extern "js" fn ffi_svc_tags_at(self_ : Tags, index : Int32) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_tags_find_last(
  self_ : Tags,
  predicate : TagsFindLastPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLast(predicate, thisArg)

///|
extern "js" fn ffi_svc_tags_find_last_index(
  self_ : Tags,
  predicate : TagsFindLastIndexPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLastIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_tags_to_reversed(self_ : Tags) -> @ffi.Js =
  #| (self_) => self_.toReversed()

///|
extern "js" fn ffi_svc_tags_to_sorted(
  self_ : Tags,
  compare_fn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, compareFn) => self_.toSorted(compareFn)

///|
extern "js" fn ffi_svc_tags_with_(
  self_ : Tags,
  index : Int32,
  value : OpenRPCTag,
) -> @ffi.Js =
  #| (self_, index, value) => self_.with(index, value)

///|
extern "js" fn ffi_svc_examples_to_string(self_ : Examples) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_examples_to_locale_string(self_ : Examples) -> @ffi.Js =
  #| (self_) => self_.toLocaleString()

///|
extern "js" fn ffi_svc_examples_join(
  self_ : Examples,
  separator : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator) => self_.join(separator)

///|
extern "js" fn ffi_svc_examples_slice(
  self_ : Examples,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_examples_index_of(
  self_ : Examples,
  search_element : OpenRPCExamplePairing,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.indexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_examples_last_index_of(
  self_ : Examples,
  search_element : OpenRPCExamplePairing,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.lastIndexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_examples_every(
  self_ : Examples,
  predicate : ExamplesEveryPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.every(predicate, thisArg)

///|
extern "js" fn ffi_svc_examples_some(
  self_ : Examples,
  predicate : ExamplesSomePredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.some(predicate, thisArg)

///|
extern "js" fn ffi_svc_examples_for_each(
  self_ : Examples,
  callbackfn : ExamplesForEachCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_examples_map(
  self_ : Examples,
  callbackfn : ExamplesMapCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.map(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_examples_filter(
  self_ : Examples,
  predicate : ExamplesFilterPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.filter(predicate, thisArg)

///|
extern "js" fn ffi_svc_examples_reduce(
  self_ : Examples,
  callbackfn : ExamplesReduceCallbackfn,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduce(callbackfn)

///|
extern "js" fn ffi_svc_examples_reduce_right(
  self_ : Examples,
  callbackfn : ExamplesReduceRightCallbackfn,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduceRight(callbackfn)

///|
extern "js" fn ffi_svc_examples_find(
  self_ : Examples,
  predicate : ExamplesFindPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.find(predicate, thisArg)

///|
extern "js" fn ffi_svc_examples_find_index(
  self_ : Examples,
  predicate : ExamplesFindIndexPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_examples_iterator_281474976710661(
  self_ : Examples,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_examples_entries(self_ : Examples) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_examples_keys(self_ : Examples) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_examples_values(self_ : Examples) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_examples_includes(
  self_ : Examples,
  search_element : OpenRPCExamplePairing,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.includes(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_examples_flat_map(
  self_ : Examples,
  callback : ExamplesFlatMapCallback,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback, thisArg) => self_.flatMap(callback, thisArg)

///|
extern "js" fn ffi_svc_examples_flat(
  self_ : Examples,
  depth : @ffi.Js,
) -> @ffi.Js =
  #| (self_, depth) => self_.flat(depth)

///|
extern "js" fn ffi_svc_examples_at(self_ : Examples, index : Int32) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_examples_find_last(
  self_ : Examples,
  predicate : ExamplesFindLastPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLast(predicate, thisArg)

///|
extern "js" fn ffi_svc_examples_find_last_index(
  self_ : Examples,
  predicate : ExamplesFindLastIndexPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLastIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_examples_to_reversed(self_ : Examples) -> @ffi.Js =
  #| (self_) => self_.toReversed()

///|
extern "js" fn ffi_svc_examples_to_sorted(
  self_ : Examples,
  compare_fn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, compareFn) => self_.toSorted(compareFn)

///|
extern "js" fn ffi_svc_examples_with_(
  self_ : Examples,
  index : Int32,
  value : OpenRPCExamplePairing,
) -> @ffi.Js =
  #| (self_, index, value) => self_.with(index, value)

///|
extern "js" fn ffi_svc_deprecated_value_of(self_ : Deprecated) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_errors_to_string(self_ : Errors) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_errors_to_locale_string(self_ : Errors) -> @ffi.Js =
  #| (self_) => self_.toLocaleString()

///|
extern "js" fn ffi_svc_errors_join(
  self_ : Errors,
  separator : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator) => self_.join(separator)

///|
extern "js" fn ffi_svc_errors_slice(
  self_ : Errors,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_errors_index_of(
  self_ : Errors,
  search_element : OpenRPCError,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.indexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_errors_last_index_of(
  self_ : Errors,
  search_element : OpenRPCError,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.lastIndexOf(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_errors_every(
  self_ : Errors,
  predicate : ErrorsEveryPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.every(predicate, thisArg)

///|
extern "js" fn ffi_svc_errors_some(
  self_ : Errors,
  predicate : ErrorsSomePredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.some(predicate, thisArg)

///|
extern "js" fn ffi_svc_errors_for_each(
  self_ : Errors,
  callbackfn : ErrorsForEachCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.forEach(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_errors_map(
  self_ : Errors,
  callbackfn : ErrorsMapCallbackfn,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callbackfn, thisArg) => self_.map(callbackfn, thisArg)

///|
extern "js" fn ffi_svc_errors_filter(
  self_ : Errors,
  predicate : ErrorsFilterPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.filter(predicate, thisArg)

///|
extern "js" fn ffi_svc_errors_reduce(
  self_ : Errors,
  callbackfn : ErrorsReduceCallbackfn,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduce(callbackfn)

///|
extern "js" fn ffi_svc_errors_reduce_right(
  self_ : Errors,
  callbackfn : ErrorsReduceRightCallbackfn,
) -> @ffi.Js =
  #| (self_, callbackfn) => self_.reduceRight(callbackfn)

///|
extern "js" fn ffi_svc_errors_find(
  self_ : Errors,
  predicate : ErrorsFindPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.find(predicate, thisArg)

///|
extern "js" fn ffi_svc_errors_find_index(
  self_ : Errors,
  predicate : ErrorsFindIndexPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_errors_iterator_281474976710661(
  self_ : Errors,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_errors_entries(self_ : Errors) -> @ffi.Js =
  #| (self_) => self_.entries()

///|
extern "js" fn ffi_svc_errors_keys(self_ : Errors) -> @ffi.Js =
  #| (self_) => self_.keys()

///|
extern "js" fn ffi_svc_errors_values(self_ : Errors) -> @ffi.Js =
  #| (self_) => self_.values()

///|
extern "js" fn ffi_svc_errors_includes(
  self_ : Errors,
  search_element : OpenRPCError,
  from_index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchElement, fromIndex) => self_.includes(searchElement, fromIndex)

///|
extern "js" fn ffi_svc_errors_flat_map(
  self_ : Errors,
  callback : ErrorsFlatMapCallback,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, callback, thisArg) => self_.flatMap(callback, thisArg)

///|
extern "js" fn ffi_svc_errors_flat(self_ : Errors, depth : @ffi.Js) -> @ffi.Js =
  #| (self_, depth) => self_.flat(depth)

///|
extern "js" fn ffi_svc_errors_at(self_ : Errors, index : Int32) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_errors_find_last(
  self_ : Errors,
  predicate : ErrorsFindLastPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLast(predicate, thisArg)

///|
extern "js" fn ffi_svc_errors_find_last_index(
  self_ : Errors,
  predicate : ErrorsFindLastIndexPredicate,
  this_arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, predicate, thisArg) => self_.findLastIndex(predicate, thisArg)

///|
extern "js" fn ffi_svc_errors_to_reversed(self_ : Errors) -> @ffi.Js =
  #| (self_) => self_.toReversed()

///|
extern "js" fn ffi_svc_errors_to_sorted(
  self_ : Errors,
  compare_fn : @ffi.Js,
) -> @ffi.Js =
  #| (self_, compareFn) => self_.toSorted(compareFn)

///|
extern "js" fn ffi_svc_errors_with_(
  self_ : Errors,
  index : Int32,
  value : OpenRPCError,
) -> @ffi.Js =
  #| (self_, index, value) => self_.with(index, value)

///|
#module("effect/rpc/OpenRpc")
extern "js" fn ffi_open_rpc_annotations(options : OpenRpcOptions) -> Context = "annotations"

///|
#module("effect/rpc/OpenRpc")
extern "js" fn ffi_open_rpc_from_rpc_group(
  group : RpcGroup,
  options : @ffi.Js,
) -> OpenRPCSpec = "fromRpcGroup"

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_is_rpc(u : @ffi.Js) -> Bool = "isRpc"

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_custom(f : RpcF) -> RpcCustomOut = "custom"

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_exit_schema(self_ : @ffi.Js) -> Exit = "exitSchema"

///|
extern "js" fn ffi_svc_tracing_enabled_to_string(
  self_ : TracingEnabled,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_tracing_enabled_char_at(
  self_ : TracingEnabled,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_tracing_enabled_char_code_at(
  self_ : TracingEnabled,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_tracing_enabled_index_of(
  self_ : TracingEnabled,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_tracing_enabled_last_index_of(
  self_ : TracingEnabled,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_tracing_enabled_locale_compare(
  self_ : TracingEnabled,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_tracing_enabled_match_(
  self_ : TracingEnabled,
  regexp : TracingEnabledMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_tracing_enabled_replace(
  self_ : TracingEnabled,
  search_value : TracingEnabledReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_tracing_enabled_search(
  self_ : TracingEnabled,
  regexp : TracingEnabledSearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_tracing_enabled_slice(
  self_ : TracingEnabled,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_tracing_enabled_split(
  self_ : TracingEnabled,
  separator : TracingEnabledSplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_tracing_enabled_substring(
  self_ : TracingEnabled,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_tracing_enabled_to_lower_case(
  self_ : TracingEnabled,
) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_tracing_enabled_to_locale_lower_case(
  self_ : TracingEnabled,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_tracing_enabled_to_upper_case(
  self_ : TracingEnabled,
) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_tracing_enabled_to_locale_upper_case(
  self_ : TracingEnabled,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_tracing_enabled_trim(self_ : TracingEnabled) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_tracing_enabled_substr(
  self_ : TracingEnabled,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_tracing_enabled_value_of(
  self_ : TracingEnabled,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_tracing_enabled_code_point_at(
  self_ : TracingEnabled,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_tracing_enabled_includes(
  self_ : TracingEnabled,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_tracing_enabled_ends_with(
  self_ : TracingEnabled,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_tracing_enabled_normalize(
  self_ : TracingEnabled,
  form : String,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_tracing_enabled_repeat(
  self_ : TracingEnabled,
  count : Int32,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_tracing_enabled_starts_with(
  self_ : TracingEnabled,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_tracing_enabled_anchor(
  self_ : TracingEnabled,
  name : String,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_tracing_enabled_big(self_ : TracingEnabled) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_tracing_enabled_blink(self_ : TracingEnabled) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_tracing_enabled_bold(self_ : TracingEnabled) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_tracing_enabled_fixed(self_ : TracingEnabled) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_tracing_enabled_fontcolor(
  self_ : TracingEnabled,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_tracing_enabled_fontsize(
  self_ : TracingEnabled,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_tracing_enabled_italics(
  self_ : TracingEnabled,
) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_tracing_enabled_link(
  self_ : TracingEnabled,
  url : String,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_tracing_enabled_small(self_ : TracingEnabled) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_tracing_enabled_strike(
  self_ : TracingEnabled,
) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_tracing_enabled_sub(self_ : TracingEnabled) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_tracing_enabled_sup(self_ : TracingEnabled) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_tracing_enabled_iterator_281474976710661(
  self_ : TracingEnabled,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_tracing_enabled_pad_start(
  self_ : TracingEnabled,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_tracing_enabled_pad_end(
  self_ : TracingEnabled,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_tracing_enabled_trim_end(
  self_ : TracingEnabled,
) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_tracing_enabled_trim_start(
  self_ : TracingEnabled,
) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_tracing_enabled_trim_left(
  self_ : TracingEnabled,
) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_tracing_enabled_trim_right(
  self_ : TracingEnabled,
) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_tracing_enabled_match_all(
  self_ : TracingEnabled,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_tracing_enabled_replace_all(
  self_ : TracingEnabled,
  search_value : TracingEnabledReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_tracing_enabled_at(
  self_ : TracingEnabled,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_tracing_enabled_is_well_formed(
  self_ : TracingEnabled,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_tracing_enabled_to_well_formed(
  self_ : TracingEnabled,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_is_wrapper(u : RpcObject) -> Bool = "isWrapper"

///|
extern "js" fn ffi_opts_rpc_options(
  fork : @ffi.Js,
  uninterruptible : @ffi.Js,
) -> @ffi.Js =
  #| (fork, uninterruptible) => {
  #|   const _o = {};
  #|   if (fork !== undefined) _o["fork"] = fork;
  #|   if (uninterruptible !== undefined) _o["uninterruptible"] = uninterruptible;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_wrap(options : @ffi.Js) -> RpcWrapOut = "wrap"

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_unwrap(value : WrapperOr) -> @ffi.Js = "unwrap"

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_wrapper_or_wrap_map(
  self_ : WrapperOr,
  f : (@ffi.Js) -> @ffi.Js,
) -> WrapperOr = "wrapMap"

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_fork(value : @ffi.Js) -> Wrapper = "fork"

///|
#module("effect/rpc/Rpc")
extern "js" fn ffi_uninterruptible(value : @ffi.Js) -> Wrapper = "uninterruptible"

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_client_make_no_serialization(
  group : RpcGroup,
  options : @ffi.Js,
) -> @ffi.Js = "makeNoSerialization"

///|
extern "js" fn ffi_svc_current_headers_symbol_redactable_76091(
  self_ : CurrentHeaders,
  context : Context,
) -> @ffi.Js =
  #| (self_, context) => self_.__@symbolRedactable@76091(context)

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_client_with_headers(
  effect : @ffi.Js,
  headers : @ffi.Js,
) -> @ffi.Js = "withHeaders"

///|
extern "js" fn ffi_svc_protocol_run(
  self_ : Protocol,
  client_id : Int32,
  f : ProtocolRunF,
) -> @ffi.Js =
  #| (self_, clientId, f) => self_.run(clientId, f)

///|
extern "js" fn ffi_svc_protocol_send(
  self_ : Protocol,
  client_id : Int32,
  request : FromClientEncoded,
  transferables : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clientId, request, transferables) => self_.send(clientId, request, transferables)

///|
extern "js" fn ffi_svc_protocol_codec_for(
  self_ : Protocol,
  schema : @ffi.Js,
) -> @ffi.Js =
  #| (self_, schema) => self_.codecFor(schema)

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_client_make_protocol_http(
  client : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeProtocolHttp"

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_client_make_protocol_socket(options : @ffi.Js) -> @ffi.Js = "makeProtocolSocket"

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_client_layer_protocol_socket(options : @ffi.Js) -> @ffi.Js = "layerProtocolSocket"

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_client_make_protocol_worker(options : @ffi.Js) -> @ffi.Js = "makeProtocolWorker"

///|
#module("effect/rpc/RpcClient")
extern "js" fn ffi_client_layer_protocol_worker(options : @ffi.Js) -> @ffi.Js = "layerProtocolWorker"

///|
#module("effect/rpc/RpcMiddleware")
extern "js" fn ffi_middleware_service() -> RpcMiddlewareServiceOut = "Service"

///|
#module("effect/rpc/RpcMiddleware")
extern "js" fn ffi_middleware_layer_client(
  tag : Key,
  service : @ffi.Js,
) -> @ffi.Js = "layerClient"

///|
#module("effect/rpc/RpcSchema")
extern "js" fn ffi_schema_is_stream_schema(schema : Constraint) -> Bool = "isStreamSchema"

///|
extern "js" fn ffi_svc_client_abort_value_of(self_ : ClientAbort) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_rpc_serialization_make_unsafe(
  self_ : RpcSerialization,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.makeUnsafe(options)

///|
extern "js" fn ffi_svc_rpc_serialization_codec_for(
  self_ : RpcSerialization,
  schema : @ffi.Js,
) -> @ffi.Js =
  #| (self_, schema) => self_.codecFor(schema)

///|
#module("effect/rpc/RpcSerialization")
extern "js" fn ffi_serialization_make_ndjson(
  options : @ffi.Js,
) -> RpcSerializationMakeNdjsonOut = "makeNdjson"

///|
extern "js" fn ffi_opts_rpc_serialization_options(
  content_type : @ffi.Js,
  control_messages : @ffi.Js,
) -> @ffi.Js =
  #| (contentType, controlMessages) => {
  #|   const _o = {};
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   if (controlMessages !== undefined) _o["controlMessages"] = controlMessages;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/rpc/RpcSerialization")
extern "js" fn ffi_serialization_json_rpc(
  options : @ffi.Js,
) -> RpcSerializationJsonRpcOut = "jsonRpc"

///|
extern "js" fn ffi_opts_rpc_serialization_options_2(
  content_type : @ffi.Js,
  control_messages : @ffi.Js,
) -> @ffi.Js =
  #| (contentType, controlMessages) => {
  #|   const _o = {};
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   if (controlMessages !== undefined) _o["controlMessages"] = controlMessages;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/rpc/RpcSerialization")
extern "js" fn ffi_serialization_nd_json_rpc(
  options : @ffi.Js,
) -> RpcSerializationNdJsonRpcOut = "ndJsonRpc"

///|
extern "js" fn ffi_serialization_layer_json() -> @ffi.Js =
  #| () => import("effect/rpc/RpcSerialization").then((m) => m.layerJson)

///|
extern "js" fn ffi_serialization_layer_ndjson() -> @ffi.Js =
  #| () => import("effect/rpc/RpcSerialization").then((m) => m.layerNdjson)

///|
#module("effect/rpc/RpcSerialization")
extern "js" fn ffi_serialization_layer_ndjson_with(
  options : @ffi.Js,
) -> @ffi.Js = "layerNdjsonWith"

///|
extern "js" fn ffi_opts_rpc_serialization_options_3(
  content_type : @ffi.Js,
  control_messages : @ffi.Js,
) -> @ffi.Js =
  #| (contentType, controlMessages) => {
  #|   const _o = {};
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   if (controlMessages !== undefined) _o["controlMessages"] = controlMessages;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/rpc/RpcSerialization")
extern "js" fn ffi_serialization_layer_json_rpc(options : @ffi.Js) -> @ffi.Js = "layerJsonRpc"

///|
extern "js" fn ffi_opts_rpc_serialization_options_4(
  content_type : @ffi.Js,
  control_messages : @ffi.Js,
) -> @ffi.Js =
  #| (contentType, controlMessages) => {
  #|   const _o = {};
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   if (controlMessages !== undefined) _o["controlMessages"] = controlMessages;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/rpc/RpcSerialization")
extern "js" fn ffi_serialization_layer_nd_json_rpc(
  options : @ffi.Js,
) -> @ffi.Js = "layerNdJsonRpc"

///|
extern "js" fn ffi_opts_rpc_serialization_options_5(
  fingerprint_payloads : @ffi.Js,
) -> @ffi.Js =
  #| (fingerprintPayloads) => {
  #|   const _o = {};
  #|   if (fingerprintPayloads !== undefined) _o["fingerprintPayloads"] = fingerprintPayloads;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/rpc/RpcSerialization")
extern "js" fn ffi_serialization_layer_schema_binary(
  options : @ffi.Js,
) -> @ffi.Js = "layerSchemaBinary"

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_make_no_serialization(
  group : RpcGroup,
  options : @ffi.Js,
) -> @ffi.Js = "makeNoSerialization"

///|
extern "js" fn ffi_opts_rpc_server_options(
  disable_tracing : @ffi.Js,
  span_prefix : @ffi.Js,
  span_attributes : @ffi.Js,
  disable_fatal_defects : @ffi.Js,
) -> @ffi.Js =
  #| (disableTracing, spanPrefix, spanAttributes, disableFatalDefects) => {
  #|   const _o = {};
  #|   if (disableTracing !== undefined) _o["disableTracing"] = disableTracing;
  #|   if (spanPrefix !== undefined) _o["spanPrefix"] = spanPrefix;
  #|   if (spanAttributes !== undefined) _o["spanAttributes"] = spanAttributes;
  #|   if (disableFatalDefects !== undefined) _o["disableFatalDefects"] = disableFatalDefects;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_make(group : RpcGroup, options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_rpc_server_options_2(
  disable_tracing : @ffi.Js,
  span_prefix : @ffi.Js,
  span_attributes : @ffi.Js,
  disable_fatal_defects : @ffi.Js,
) -> @ffi.Js =
  #| (disableTracing, spanPrefix, spanAttributes, disableFatalDefects) => {
  #|   const _o = {};
  #|   if (disableTracing !== undefined) _o["disableTracing"] = disableTracing;
  #|   if (spanPrefix !== undefined) _o["spanPrefix"] = spanPrefix;
  #|   if (spanAttributes !== undefined) _o["spanAttributes"] = spanAttributes;
  #|   if (disableFatalDefects !== undefined) _o["disableFatalDefects"] = disableFatalDefects;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_layer(group : RpcGroup, options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_layer_http(options : @ffi.Js) -> @ffi.Js = "layerHttp"

///|
extern "js" fn ffi_server_layer_protocol_socket_server() -> @ffi.Js =
  #| () => import("effect/rpc/RpcServer").then((m) => m.layerProtocolSocketServer)

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_make_protocol_websocket(
  options : RpcServerOptions,
) -> @ffi.Js = "makeProtocolWebsocket"

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_layer_protocol_websocket(
  options : RpcServerOptions,
) -> @ffi.Js = "layerProtocolWebsocket"

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_make_protocol_with_http_effect(
  options : @ffi.Js,
) -> @ffi.Js = "makeProtocolWithHttpEffect"

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_make_protocol_http(options : @ffi.Js) -> @ffi.Js = "makeProtocolHttp"

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_layer_protocol_http(options : @ffi.Js) -> @ffi.Js = "layerProtocolHttp"

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_to_http_effect(
  group : RpcGroup,
  options : @ffi.Js,
) -> @ffi.Js = "toHttpEffect"

///|
extern "js" fn ffi_opts_rpc_server_options_3(
  disable_tracing : @ffi.Js,
  span_prefix : @ffi.Js,
  span_attributes : @ffi.Js,
  disable_fatal_defects : @ffi.Js,
) -> @ffi.Js =
  #| (disableTracing, spanPrefix, spanAttributes, disableFatalDefects) => {
  #|   const _o = {};
  #|   if (disableTracing !== undefined) _o["disableTracing"] = disableTracing;
  #|   if (spanPrefix !== undefined) _o["spanPrefix"] = spanPrefix;
  #|   if (spanAttributes !== undefined) _o["spanAttributes"] = spanAttributes;
  #|   if (disableFatalDefects !== undefined) _o["disableFatalDefects"] = disableFatalDefects;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/rpc/RpcServer")
extern "js" fn ffi_server_to_http_effect_websocket(
  group : RpcGroup,
  options : @ffi.Js,
) -> @ffi.Js = "toHttpEffectWebsocket"

///|
extern "js" fn ffi_server_layer_protocol_stdio() -> @ffi.Js =
  #| () => import("effect/rpc/RpcServer").then((m) => m.layerProtocolStdio)

///|
extern "js" fn ffi_server_layer_protocol_worker_runner() -> @ffi.Js =
  #| () => import("effect/rpc/RpcServer").then((m) => m.layerProtocolWorkerRunner)

///|
extern "js" fn ffi_svc_initial_message_iterator_281474976710661(
  self_ : InitialMessage,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_initial_message_to_string(
  self_ : InitialMessage,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_initial_message_to_json(
  self_ : InitialMessage,
) -> @ffi.Js =
  #| (self_) => self_.toJSON()

///|
extern "js" fn ffi_svc_initial_message_node_inspect_symbol_281474976710706(
  self_ : InitialMessage,
) -> @ffi.Js =
  #| (self_) => self_.__@NodeInspectSymbol@281474976710706()

///|
extern "js" fn ffi_svc_initial_message_pipe(self_ : InitialMessage) -> @ffi.Js =
  #| (self_) => self_.pipe()

///|
#module("effect/rpc/RpcWorker")
extern "js" fn ffi_worker_make_initial_message(
  schema : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js = "makeInitialMessage"

///|
#module("effect/rpc/RpcWorker")
extern "js" fn ffi_worker_layer_initial_message(
  schema : @ffi.Js,
  build : @ffi.Js,
) -> @ffi.Js = "layerInitialMessage"

///|
#module("effect/rpc/RpcWorker")
extern "js" fn ffi_worker_initial_message(schema : @ffi.Js) -> @ffi.Js = "initialMessage"

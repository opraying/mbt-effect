// Generated FFI declarations by scripts/gen-effect.mjs for Ai. Do not edit.

///|
#module("effect/ai/AgUi")
extern "js" fn ffi_ag_ui_to_prompt(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "toPrompt"

///|
#module("effect/ai/AgUi")
extern "js" fn ffi_ag_ui_from_stream_parts(self_ : @ffi.Js) -> @ffi.Js = "fromStreamParts"

///|
#module("effect/ai/AgUi")
extern "js" fn ffi_ag_ui_with_run_lifecycle(run : @ffi.Js) -> @ffi.Js = "withRunLifecycle"

///|
#module("effect/ai/AgUiServer")
extern "js" fn ffi_ag_ui_server_endpoint(
  name : @ffi.Js,
  path : @ffi.Js,
) -> @ffi.Js = "endpoint"

///|
#module("effect/ai/AgUiServer")
extern "js" fn ffi_ag_ui_server_handler(run : @ffi.Js) -> @ffi.Js = "handler"

///|
#module("effect/ai/AgUiServer")
extern "js" fn ffi_ag_ui_server_layer_http(options : @ffi.Js) -> @ffi.Js = "layerHttp"

///|
#module("effect/ai/AgUiServer")
extern "js" fn ffi_ag_ui_server_agent_handler(agent : @ffi.Js) -> @ffi.Js = "agentHandler"

///|
#module("effect/ai/AgUiServer")
extern "js" fn ffi_ag_ui_server_agent(options : @ffi.Js) -> @ffi.Js = "agent"

///|
#module("effect/ai/Chat")
extern "js" fn ffi_chat_from_export(data : @ffi.Js) -> @ffi.Js = "fromExport"

///|
extern "js" fn ffi_svc_ai_persistence_get(
  self_ : @ffi.Js,
  chat_id : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, chatId, options) => self_.get(chatId, options)

///|
extern "js" fn ffi_svc_ai_persistence_get_or_create(
  self_ : @ffi.Js,
  chat_id : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, chatId, options) => self_.getOrCreate(chatId, options)

///|
#module("effect/ai/Chat")
extern "js" fn ffi_chat_make_persisted(options : @ffi.Js) -> @ffi.Js = "makePersisted"

///|
#module("effect/ai/Chat")
extern "js" fn ffi_chat_layer_persisted(options : @ffi.Js) -> @ffi.Js = "layerPersisted"

///|
extern "js" fn ffi_svc_dimensions_to_string(
  self_ : @ffi.Js,
  radix : @ffi.Js,
) -> @ffi.Js =
  #| (self_, radix) => self_.toString(radix)

///|
extern "js" fn ffi_svc_dimensions_to_fixed(
  self_ : @ffi.Js,
  fraction_digits : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fractionDigits) => self_.toFixed(fractionDigits)

///|
extern "js" fn ffi_svc_dimensions_to_exponential(
  self_ : @ffi.Js,
  fraction_digits : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fractionDigits) => self_.toExponential(fractionDigits)

///|
extern "js" fn ffi_svc_dimensions_to_precision(
  self_ : @ffi.Js,
  precision : @ffi.Js,
) -> @ffi.Js =
  #| (self_, precision) => self_.toPrecision(precision)

///|
extern "js" fn ffi_svc_dimensions_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_dimensions_to_locale_string(
  self_ : @ffi.Js,
  locales : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales, options) => self_.toLocaleString(locales, options)

///|
extern "js" fn ffi_svc_id_generator_generate_id(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.generateId()

///|
#module("effect/ai/IdGenerator")
extern "js" fn ffi_id_generator_make(args_0 : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/ai/IdGenerator")
extern "js" fn ffi_id_generator_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/ai/LanguageModel")
extern "js" fn ffi_language_model_default_codec_transformer(
  schema : @ffi.Js,
) -> @ffi.Js = "defaultCodecTransformer"

///|
extern "js" fn ffi_svc_provider_name_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_provider_name_char_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_provider_name_char_code_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_provider_name_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_provider_name_last_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_provider_name_locale_compare(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_provider_name_match_(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_provider_name_replace(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_provider_name_search(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_provider_name_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_provider_name_split(
  self_ : @ffi.Js,
  separator : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_provider_name_substring(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_provider_name_to_lower_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_provider_name_to_locale_lower_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_provider_name_to_upper_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_provider_name_to_locale_upper_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_provider_name_trim(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_provider_name_substr(
  self_ : @ffi.Js,
  from : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_provider_name_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_provider_name_code_point_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_provider_name_includes(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_provider_name_ends_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_provider_name_normalize(
  self_ : @ffi.Js,
  form : @ffi.Js,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_provider_name_repeat(
  self_ : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_provider_name_starts_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_provider_name_anchor(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_provider_name_big(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_provider_name_blink(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_provider_name_bold(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_provider_name_fixed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_provider_name_fontcolor(
  self_ : @ffi.Js,
  color : @ffi.Js,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_provider_name_fontsize(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_provider_name_italics(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_provider_name_link(
  self_ : @ffi.Js,
  url : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_provider_name_small(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_provider_name_strike(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_provider_name_sub(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_provider_name_sup(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_provider_name_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_provider_name_pad_start(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_provider_name_pad_end(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_provider_name_trim_end(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_provider_name_trim_start(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_provider_name_trim_left(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_provider_name_trim_right(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_provider_name_match_all(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_provider_name_replace_all(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_provider_name_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_provider_name_is_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_provider_name_to_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_model_name_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_model_name_char_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_model_name_char_code_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_model_name_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_model_name_last_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_model_name_locale_compare(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_model_name_match_(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_model_name_replace(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_model_name_search(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_model_name_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_model_name_split(
  self_ : @ffi.Js,
  separator : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_model_name_substring(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_model_name_to_lower_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_model_name_to_locale_lower_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_model_name_to_upper_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_model_name_to_locale_upper_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_model_name_trim(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_model_name_substr(
  self_ : @ffi.Js,
  from : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_model_name_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_model_name_code_point_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_model_name_includes(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_model_name_ends_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_model_name_normalize(
  self_ : @ffi.Js,
  form : @ffi.Js,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_model_name_repeat(
  self_ : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_model_name_starts_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_model_name_anchor(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_model_name_big(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_model_name_blink(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_model_name_bold(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_model_name_fixed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_model_name_fontcolor(
  self_ : @ffi.Js,
  color : @ffi.Js,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_model_name_fontsize(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_model_name_italics(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_model_name_link(
  self_ : @ffi.Js,
  url : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_model_name_small(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_model_name_strike(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_model_name_sub(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_model_name_sup(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_model_name_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_model_name_pad_start(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_model_name_pad_end(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_model_name_trim_end(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_model_name_trim_start(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_model_name_trim_left(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_model_name_trim_right(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_model_name_match_all(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_model_name_replace_all(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_model_name_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_model_name_is_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_model_name_to_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
#module("effect/ai/Model")
extern "js" fn ffi_model_make(
  provider : @ffi.Js,
  model_name : @ffi.Js,
  layer : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_is_part(u : @ffi.Js) -> @ffi.Js = "isPart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_make_part(
  type_ : @ffi.Js,
  params : @ffi.Js,
) -> @ffi.Js = "makePart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_reasoning_part(params : @ffi.Js) -> @ffi.Js = "reasoningPart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_file_part(params : @ffi.Js) -> @ffi.Js = "filePart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_tool_call_part(params : @ffi.Js) -> @ffi.Js = "toolCallPart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_tool_model_output_to_text(parts : @ffi.Js) -> @ffi.Js = "toolModelOutputToText"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_tool_result_part(params : @ffi.Js) -> @ffi.Js = "toolResultPart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_tool_approval_response_part(
  params : @ffi.Js,
) -> @ffi.Js = "toolApprovalResponsePart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_tool_approval_request_part(
  params : @ffi.Js,
) -> @ffi.Js = "toolApprovalRequestPart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_is_message(u : @ffi.Js) -> @ffi.Js = "isMessage"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_make_message(
  role : @ffi.Js,
  params : @ffi.Js,
) -> @ffi.Js = "makeMessage"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_tool_message(params : @ffi.Js) -> @ffi.Js = "toolMessage"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_is_prompt(u : @ffi.Js) -> @ffi.Js = "isPrompt"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_from_messages(messages : @ffi.Js) -> @ffi.Js = "fromMessages"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_from_response_parts(parts : @ffi.Js) -> @ffi.Js = "fromResponseParts"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_prepend_system(
  self_ : @ffi.Js,
  content : @ffi.Js,
) -> @ffi.Js = "prependSystem"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_append_system(
  self_ : @ffi.Js,
  content : @ffi.Js,
) -> @ffi.Js = "appendSystem"

///|
#module("effect/ai/Telemetry")
extern "js" fn ffi_telemetry_add_span_attributes(
  key_prefix : @ffi.Js,
  transform_key : @ffi.Js,
) -> @ffi.Js = "addSpanAttributes"

///|
#module("effect/ai/Telemetry")
extern "js" fn ffi_telemetry_add_gen_ai_annotations(
  span : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "addGenAIAnnotations"

///|
extern "js" fn ffi_svc_tokenizer_tokenize(
  self_ : @ffi.Js,
  input : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input) => self_.tokenize(input)

///|
extern "js" fn ffi_svc_tokenizer_truncate(
  self_ : @ffi.Js,
  input : @ffi.Js,
  tokens : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input, tokens) => self_.truncate(input, tokens)

///|
#module("effect/ai/Tokenizer")
extern "js" fn ffi_tokenizer_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_is_user_defined(u : @ffi.Js) -> @ffi.Js = "isUserDefined"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_is_provider_defined(u : @ffi.Js) -> @ffi.Js = "isProviderDefined"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_is_dynamic(u : @ffi.Js) -> @ffi.Js = "isDynamic"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_is_client_executed(tool : @ffi.Js) -> @ffi.Js = "isClientExecuted"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_dynamic(name : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "dynamic"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_provider_defined(options : @ffi.Js) -> @ffi.Js = "providerDefined"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_get_description(tool : @ffi.Js) -> @ffi.Js = "getDescription"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_get_json_schema(
  tool : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "getJsonSchema"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_get_json_schema_from_schema(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "getJsonSchemaFromSchema"

///|
extern "js" fn ffi_svc_title_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_title_char_at(self_ : @ffi.Js, pos : @ffi.Js) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_title_char_code_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_title_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_title_last_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_title_locale_compare(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_title_match_(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_title_replace(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_title_search(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_title_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_title_split(
  self_ : @ffi.Js,
  separator : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_title_substring(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_title_to_lower_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_title_to_locale_lower_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_title_to_upper_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_title_to_locale_upper_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_title_trim(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_title_substr(
  self_ : @ffi.Js,
  from : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_title_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_title_code_point_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_title_includes(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_title_ends_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_title_normalize(
  self_ : @ffi.Js,
  form : @ffi.Js,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_title_repeat(
  self_ : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_title_starts_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_title_anchor(self_ : @ffi.Js, name : @ffi.Js) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_title_big(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_title_blink(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_title_bold(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_title_fixed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_title_fontcolor(
  self_ : @ffi.Js,
  color : @ffi.Js,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_title_fontsize(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_title_italics(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_title_link(self_ : @ffi.Js, url : @ffi.Js) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_title_small(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_title_strike(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_title_sub(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_title_sup(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_title_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_title_pad_start(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_title_pad_end(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_title_trim_end(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_title_trim_start(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_title_trim_left(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_title_trim_right(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_title_match_all(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_title_replace_all(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_title_at(self_ : @ffi.Js, index : @ffi.Js) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_title_is_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_title_to_well_formed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_readonly_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_destructive_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_idempotent_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_open_world_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_get_strict_mode(tool : @ffi.Js) -> @ffi.Js = "getStrictMode"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_unsafe_secure_json_parse(text : @ffi.Js) -> @ffi.Js = "unsafeSecureJsonParse"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_failure_result_schema(tool : @ffi.Js) -> @ffi.Js = "failureResultSchema"

///|
extern "js" fn ffi_svc_failure_origin_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_failure_origin_char_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_failure_origin_char_code_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_failure_origin_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_failure_origin_last_index_of(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_failure_origin_locale_compare(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_failure_origin_match_(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_failure_origin_replace(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_failure_origin_search(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_failure_origin_slice(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_failure_origin_split(
  self_ : @ffi.Js,
  separator : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_failure_origin_substring(
  self_ : @ffi.Js,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_failure_origin_to_lower_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_failure_origin_to_locale_lower_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_failure_origin_to_upper_case(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_failure_origin_to_locale_upper_case(
  self_ : @ffi.Js,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_failure_origin_trim(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_failure_origin_substr(
  self_ : @ffi.Js,
  from : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_failure_origin_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_failure_origin_code_point_at(
  self_ : @ffi.Js,
  pos : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_failure_origin_includes(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_failure_origin_ends_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_failure_origin_normalize(
  self_ : @ffi.Js,
  form : @ffi.Js,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_failure_origin_repeat(
  self_ : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_failure_origin_starts_with(
  self_ : @ffi.Js,
  search_string : @ffi.Js,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_failure_origin_anchor(
  self_ : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_failure_origin_big(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_failure_origin_blink(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_failure_origin_bold(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_failure_origin_fixed(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_failure_origin_fontcolor(
  self_ : @ffi.Js,
  color : @ffi.Js,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_failure_origin_fontsize(
  self_ : @ffi.Js,
  size : @ffi.Js,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_failure_origin_italics(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_failure_origin_link(
  self_ : @ffi.Js,
  url : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_failure_origin_small(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_failure_origin_strike(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_failure_origin_sub(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_failure_origin_sup(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_failure_origin_iterator_281474976710661(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_failure_origin_pad_start(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_failure_origin_pad_end(
  self_ : @ffi.Js,
  target_length : @ffi.Js,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_failure_origin_trim_end(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_failure_origin_trim_start(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_failure_origin_trim_left(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_failure_origin_trim_right(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_failure_origin_match_all(
  self_ : @ffi.Js,
  regexp : @ffi.Js,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_failure_origin_replace_all(
  self_ : @ffi.Js,
  search_value : @ffi.Js,
  replace_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_failure_origin_at(
  self_ : @ffi.Js,
  index : @ffi.Js,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_failure_origin_is_well_formed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_failure_origin_to_well_formed(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_preliminary_buffer_to_string(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_preliminary_buffer_value_of(self_ : @ffi.Js) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_preliminary_buffer_to_locale_string(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.toLocaleString()

///|
extern "js" fn ffi_svc_record_tool_arguments_value_of(
  self_ : @ffi.Js,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
#module("effect/ai/WorkloadIdentity")
extern "js" fn ffi_workload_identity_make(options : @ffi.Js) -> @ffi.Js = "make"

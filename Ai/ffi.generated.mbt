// Generated FFI declarations by scripts/gen-effect.mjs for Ai. Do not edit.

///|
extern "js" fn ffi_opts_ag_ui_options(
  trust_client_instructions : @ffi.Js,
) -> @ffi.Js =
  #| (trustClientInstructions) => {
  #|   const _o = {};
  #|   if (trustClientInstructions !== undefined) _o["trustClientInstructions"] = trustClientInstructions;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ai/AgUi")
extern "js" fn ffi_ag_ui_to_prompt(
  input : @ffi.Js,
  options : @ffi.Js,
) -> Prompt = "toPrompt"

///|
#module("effect/ai/AgUi")
extern "js" fn ffi_ag_ui_from_stream_parts(self_ : @ffi.Js) -> @ffi.Js = "fromStreamParts"

///|
#module("effect/ai/AgUi")
extern "js" fn ffi_ag_ui_with_run_lifecycle(
  run : AgUiRun,
) -> AgUiWithRunLifecycleOut = "withRunLifecycle"

///|
#module("effect/ai/AgUiServer")
extern "js" fn ffi_ag_ui_server_endpoint(
  name : @ffi.Js,
  path : @ffi.Js,
) -> HttpApiEndpoint = "endpoint"

///|
#module("effect/ai/AgUiServer")
extern "js" fn ffi_ag_ui_server_handler(run : @ffi.Js) -> AgUiServerHandlerOut = "handler"

///|
#module("effect/ai/AgUiServer")
extern "js" fn ffi_ag_ui_server_layer_http(
  options : AgUiServerOptions,
) -> @ffi.Js = "layerHttp"

///|
#module("effect/ai/AgUiServer")
extern "js" fn ffi_ag_ui_server_agent_handler(agent : Agent) -> @ffi.Js = "agentHandler"

///|
#module("effect/ai/AgUiServer")
extern "js" fn ffi_ag_ui_server_agent(options : @ffi.Js) -> Agent = "agent"

///|
#module("effect/ai/Chat")
extern "js" fn ffi_chat_from_export(data : @ffi.Js) -> @ffi.Js = "fromExport"

///|
extern "js" fn ffi_opts_ai_persistence_get_options(
  time_to_live : @ffi.Js,
) -> @ffi.Js =
  #| (timeToLive) => {
  #|   const _o = {};
  #|   if (timeToLive !== undefined) _o["timeToLive"] = timeToLive;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_ai_persistence_get(
  self_ : AiPersistence,
  chat_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, chatId, options) => self_.get(chatId, options)

///|
extern "js" fn ffi_opts_ai_persistence_get_or_create_options(
  time_to_live : @ffi.Js,
) -> @ffi.Js =
  #| (timeToLive) => {
  #|   const _o = {};
  #|   if (timeToLive !== undefined) _o["timeToLive"] = timeToLive;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_ai_persistence_get_or_create(
  self_ : AiPersistence,
  chat_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, chatId, options) => self_.getOrCreate(chatId, options)

///|
#module("effect/ai/Chat")
extern "js" fn ffi_chat_make_persisted(options : ChatOptions) -> @ffi.Js = "makePersisted"

///|
#module("effect/ai/Chat")
extern "js" fn ffi_chat_layer_persisted(options : ChatOptions) -> @ffi.Js = "layerPersisted"

///|
extern "js" fn ffi_svc_dimensions_to_string(
  self_ : Dimensions,
  radix : @ffi.Js,
) -> @ffi.Js =
  #| (self_, radix) => self_.toString(radix)

///|
extern "js" fn ffi_svc_dimensions_to_fixed(
  self_ : Dimensions,
  fraction_digits : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fractionDigits) => self_.toFixed(fractionDigits)

///|
extern "js" fn ffi_svc_dimensions_to_exponential(
  self_ : Dimensions,
  fraction_digits : @ffi.Js,
) -> @ffi.Js =
  #| (self_, fractionDigits) => self_.toExponential(fractionDigits)

///|
extern "js" fn ffi_svc_dimensions_to_precision(
  self_ : Dimensions,
  precision : @ffi.Js,
) -> @ffi.Js =
  #| (self_, precision) => self_.toPrecision(precision)

///|
extern "js" fn ffi_svc_dimensions_value_of(self_ : Dimensions) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_dimensions_to_locale_string(
  self_ : Dimensions,
  locales : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales, options) => self_.toLocaleString(locales, options)

///|
extern "js" fn ffi_svc_id_generator_generate_id(self_ : IdGenerator) -> @ffi.Js =
  #| (self_) => self_.generateId()

///|
#module("effect/ai/IdGenerator")
extern "js" fn ffi_id_generator_make(args_0 : MakeOptions) -> @ffi.Js = "make"

///|
#module("effect/ai/IdGenerator")
extern "js" fn ffi_id_generator_layer(options : MakeOptions) -> @ffi.Js = "layer"

///|
#module("effect/ai/LanguageModel")
extern "js" fn ffi_language_model_default_codec_transformer(
  schema : ConstraintCodec,
) -> LanguageModelDefaultCodecTransformerOut = "defaultCodecTransformer"

///|
extern "js" fn ffi_svc_provider_name_to_string(self_ : ProviderName) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_provider_name_char_at(
  self_ : ProviderName,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_provider_name_char_code_at(
  self_ : ProviderName,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_provider_name_index_of(
  self_ : ProviderName,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_provider_name_last_index_of(
  self_ : ProviderName,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_provider_name_locale_compare(
  self_ : ProviderName,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_provider_name_match_(
  self_ : ProviderName,
  regexp : ProviderNameMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_provider_name_replace(
  self_ : ProviderName,
  search_value : ProviderNameReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_provider_name_search(
  self_ : ProviderName,
  regexp : ProviderNameSearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_provider_name_slice(
  self_ : ProviderName,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_provider_name_split(
  self_ : ProviderName,
  separator : ProviderNameSplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_provider_name_substring(
  self_ : ProviderName,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_provider_name_to_lower_case(
  self_ : ProviderName,
) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_provider_name_to_locale_lower_case(
  self_ : ProviderName,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_provider_name_to_upper_case(
  self_ : ProviderName,
) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_provider_name_to_locale_upper_case(
  self_ : ProviderName,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_provider_name_trim(self_ : ProviderName) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_provider_name_substr(
  self_ : ProviderName,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_provider_name_value_of(self_ : ProviderName) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_provider_name_code_point_at(
  self_ : ProviderName,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_provider_name_includes(
  self_ : ProviderName,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_provider_name_ends_with(
  self_ : ProviderName,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_provider_name_normalize(
  self_ : ProviderName,
  form : String,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_provider_name_repeat(
  self_ : ProviderName,
  count : Int32,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_provider_name_starts_with(
  self_ : ProviderName,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_provider_name_anchor(
  self_ : ProviderName,
  name : String,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_provider_name_big(self_ : ProviderName) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_provider_name_blink(self_ : ProviderName) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_provider_name_bold(self_ : ProviderName) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_provider_name_fixed(self_ : ProviderName) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_provider_name_fontcolor(
  self_ : ProviderName,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_provider_name_fontsize(
  self_ : ProviderName,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_provider_name_italics(self_ : ProviderName) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_provider_name_link(
  self_ : ProviderName,
  url : String,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_provider_name_small(self_ : ProviderName) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_provider_name_strike(self_ : ProviderName) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_provider_name_sub(self_ : ProviderName) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_provider_name_sup(self_ : ProviderName) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_provider_name_iterator_281474976710661(
  self_ : ProviderName,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_provider_name_pad_start(
  self_ : ProviderName,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_provider_name_pad_end(
  self_ : ProviderName,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_provider_name_trim_end(self_ : ProviderName) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_provider_name_trim_start(
  self_ : ProviderName,
) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_provider_name_trim_left(self_ : ProviderName) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_provider_name_trim_right(
  self_ : ProviderName,
) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_provider_name_match_all(
  self_ : ProviderName,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_provider_name_replace_all(
  self_ : ProviderName,
  search_value : ProviderNameReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_provider_name_at(
  self_ : ProviderName,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_provider_name_is_well_formed(
  self_ : ProviderName,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_provider_name_to_well_formed(
  self_ : ProviderName,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_model_name_to_string(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_model_name_char_at(
  self_ : ModelName,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_model_name_char_code_at(
  self_ : ModelName,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_model_name_index_of(
  self_ : ModelName,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_model_name_last_index_of(
  self_ : ModelName,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_model_name_locale_compare(
  self_ : ModelName,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_model_name_match_(
  self_ : ModelName,
  regexp : ModelNameMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_model_name_replace(
  self_ : ModelName,
  search_value : ModelNameReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_model_name_search(
  self_ : ModelName,
  regexp : ModelNameSearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_model_name_slice(
  self_ : ModelName,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_model_name_split(
  self_ : ModelName,
  separator : ModelNameSplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_model_name_substring(
  self_ : ModelName,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_model_name_to_lower_case(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_model_name_to_locale_lower_case(
  self_ : ModelName,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_model_name_to_upper_case(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_model_name_to_locale_upper_case(
  self_ : ModelName,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_model_name_trim(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_model_name_substr(
  self_ : ModelName,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_model_name_value_of(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_model_name_code_point_at(
  self_ : ModelName,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_model_name_includes(
  self_ : ModelName,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_model_name_ends_with(
  self_ : ModelName,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_model_name_normalize(
  self_ : ModelName,
  form : String,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_model_name_repeat(
  self_ : ModelName,
  count : Int32,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_model_name_starts_with(
  self_ : ModelName,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_model_name_anchor(
  self_ : ModelName,
  name : String,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_model_name_big(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_model_name_blink(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_model_name_bold(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_model_name_fixed(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_model_name_fontcolor(
  self_ : ModelName,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_model_name_fontsize(
  self_ : ModelName,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_model_name_italics(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_model_name_link(
  self_ : ModelName,
  url : String,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_model_name_small(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_model_name_strike(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_model_name_sub(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_model_name_sup(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_model_name_iterator_281474976710661(
  self_ : ModelName,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_model_name_pad_start(
  self_ : ModelName,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_model_name_pad_end(
  self_ : ModelName,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_model_name_trim_end(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_model_name_trim_start(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_model_name_trim_left(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_model_name_trim_right(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_model_name_match_all(
  self_ : ModelName,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_model_name_replace_all(
  self_ : ModelName,
  search_value : ModelNameReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_model_name_at(
  self_ : ModelName,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_model_name_is_well_formed(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_model_name_to_well_formed(self_ : ModelName) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
#module("effect/ai/Model")
extern "js" fn ffi_model_make(
  provider : Provider,
  model_name : @ffi.Js,
  layer : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_is_part(u : @ffi.Js) -> Bool = "isPart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_make_part(
  type_ : @ffi.Js,
  params : PromptParams,
) -> PromptMakePartOut = "makePart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_reasoning_part(
  params : PartConstructorParams,
) -> ReasoningPart = "reasoningPart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_file_part(params : PartConstructorParams) -> FilePart = "filePart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_tool_call_part(
  params : PartConstructorParams,
) -> ToolCallPart = "toolCallPart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_tool_model_output_to_text(
  parts : FixedArray[@ffi.Js],
) -> String = "toolModelOutputToText"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_tool_result_part(
  params : PartConstructorParams,
) -> ToolResultPart = "toolResultPart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_tool_approval_response_part(
  params : PartConstructorParams,
) -> ToolApprovalResponsePart = "toolApprovalResponsePart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_tool_approval_request_part(
  params : PartConstructorParams,
) -> ToolApprovalRequestPart = "toolApprovalRequestPart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_is_message(u : @ffi.Js) -> Bool = "isMessage"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_make_message(
  role : @ffi.Js,
  params : PromptParams,
) -> PromptMakeMessageOut = "makeMessage"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_tool_message(
  params : MessageConstructorParams,
) -> ToolMessage = "toolMessage"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_is_prompt(u : @ffi.Js) -> Bool = "isPrompt"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_from_messages(
  messages : FixedArray[@ffi.Js],
) -> Prompt = "fromMessages"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_from_response_parts(
  parts : FixedArray[@ffi.Js],
) -> Prompt = "fromResponseParts"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_prepend_system(
  self_ : Prompt,
  content : String,
) -> Prompt = "prependSystem"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_append_system(
  self_ : Prompt,
  content : String,
) -> Prompt = "appendSystem"

///|
#module("effect/ai/Telemetry")
extern "js" fn ffi_telemetry_add_span_attributes(
  key_prefix : String,
  transform_key : (@ffi.Js) -> @ffi.Js,
) -> TelemetryAddSpanAttributesOut = "addSpanAttributes"

///|
#module("effect/ai/Telemetry")
extern "js" fn ffi_telemetry_add_gen_ai_annotations(
  span : Span,
  options : GenAITelemetryAttributeOptions,
) -> Unit = "addGenAIAnnotations"

///|
extern "js" fn ffi_svc_tokenizer_tokenize(
  self_ : Tokenizer,
  input : RawInput,
) -> @ffi.Js =
  #| (self_, input) => self_.tokenize(input)

///|
extern "js" fn ffi_svc_tokenizer_truncate(
  self_ : Tokenizer,
  input : RawInput,
  tokens : Int32,
) -> @ffi.Js =
  #| (self_, input, tokens) => self_.truncate(input, tokens)

///|
#module("effect/ai/Tokenizer")
extern "js" fn ffi_tokenizer_make(options : TokenizerOptions) -> Service = "make"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_is_user_defined(u : @ffi.Js) -> Bool = "isUserDefined"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_is_provider_defined(u : @ffi.Js) -> Bool = "isProviderDefined"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_is_dynamic(u : @ffi.Js) -> Bool = "isDynamic"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_is_client_executed(tool : @ffi.Js) -> Bool = "isClientExecuted"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_dynamic(name : @ffi.Js, options : Options) -> Dynamic = "dynamic"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_provider_defined(
  options : @ffi.Js,
) -> ToolProviderDefinedOut = "providerDefined"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_get_description(tool : @ffi.Js) -> @ffi.Js = "getDescription"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_get_json_schema(
  tool : @ffi.Js,
  options : @ffi.Js,
) -> JsonSchema = "getJsonSchema"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_get_json_schema_from_schema(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> JsonSchema = "getJsonSchemaFromSchema"

///|
extern "js" fn ffi_svc_title_to_string(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_title_char_at(self_ : Title, pos : Int32) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_title_char_code_at(
  self_ : Title,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_title_index_of(
  self_ : Title,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_title_last_index_of(
  self_ : Title,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_title_locale_compare(
  self_ : Title,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_title_match_(
  self_ : Title,
  regexp : TitleMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_title_replace(
  self_ : Title,
  search_value : TitleReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_title_search(
  self_ : Title,
  regexp : TitleSearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_title_slice(
  self_ : Title,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_title_split(
  self_ : Title,
  separator : TitleSplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_title_substring(
  self_ : Title,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_title_to_lower_case(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_title_to_locale_lower_case(
  self_ : Title,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_title_to_upper_case(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_title_to_locale_upper_case(
  self_ : Title,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_title_trim(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_title_substr(
  self_ : Title,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_title_value_of(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_title_code_point_at(
  self_ : Title,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_title_includes(
  self_ : Title,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_title_ends_with(
  self_ : Title,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_title_normalize(self_ : Title, form : String) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_title_repeat(self_ : Title, count : Int32) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_title_starts_with(
  self_ : Title,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_title_anchor(self_ : Title, name : String) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_title_big(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_title_blink(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_title_bold(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_title_fixed(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_title_fontcolor(
  self_ : Title,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_title_fontsize(self_ : Title, size : Int32) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_title_italics(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_title_link(self_ : Title, url : String) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_title_small(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_title_strike(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_title_sub(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_title_sup(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_title_iterator_281474976710661(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_title_pad_start(
  self_ : Title,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_title_pad_end(
  self_ : Title,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_title_trim_end(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_title_trim_start(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_title_trim_left(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_title_trim_right(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_title_match_all(
  self_ : Title,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_title_replace_all(
  self_ : Title,
  search_value : TitleReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_title_at(self_ : Title, index : Int32) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_title_is_well_formed(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_title_to_well_formed(self_ : Title) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_readonly_value_of(self_ : Readonly) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_destructive_value_of(self_ : Destructive) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_idempotent_value_of(self_ : Idempotent) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_open_world_value_of(self_ : OpenWorld) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_get_strict_mode(tool : @ffi.Js) -> @ffi.Js = "getStrictMode"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_unsafe_secure_json_parse(text : String) -> @ffi.Js = "unsafeSecureJsonParse"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_failure_result_schema(tool : @ffi.Js) -> Union = "failureResultSchema"

///|
extern "js" fn ffi_svc_failure_origin_to_string(
  self_ : FailureOrigin,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_failure_origin_char_at(
  self_ : FailureOrigin,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.charAt(pos)

///|
extern "js" fn ffi_svc_failure_origin_char_code_at(
  self_ : FailureOrigin,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.charCodeAt(index)

///|
extern "js" fn ffi_svc_failure_origin_index_of(
  self_ : FailureOrigin,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.indexOf(searchString, position)

///|
extern "js" fn ffi_svc_failure_origin_last_index_of(
  self_ : FailureOrigin,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.lastIndexOf(searchString, position)

///|
extern "js" fn ffi_svc_failure_origin_locale_compare(
  self_ : FailureOrigin,
  that : String,
) -> @ffi.Js =
  #| (self_, that) => self_.localeCompare(that)

///|
extern "js" fn ffi_svc_failure_origin_match_(
  self_ : FailureOrigin,
  regexp : FailureOriginMatchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.match(regexp)

///|
extern "js" fn ffi_svc_failure_origin_replace(
  self_ : FailureOrigin,
  search_value : FailureOriginReplaceSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replace(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_failure_origin_search(
  self_ : FailureOrigin,
  regexp : FailureOriginSearchRegexp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.search(regexp)

///|
extern "js" fn ffi_svc_failure_origin_slice(
  self_ : FailureOrigin,
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.slice(start, end)

///|
extern "js" fn ffi_svc_failure_origin_split(
  self_ : FailureOrigin,
  separator : FailureOriginSplitSeparator,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, separator, limit) => self_.split(separator, limit)

///|
extern "js" fn ffi_svc_failure_origin_substring(
  self_ : FailureOrigin,
  start : Int32,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (self_, start, end) => self_.substring(start, end)

///|
extern "js" fn ffi_svc_failure_origin_to_lower_case(
  self_ : FailureOrigin,
) -> @ffi.Js =
  #| (self_) => self_.toLowerCase()

///|
extern "js" fn ffi_svc_failure_origin_to_locale_lower_case(
  self_ : FailureOrigin,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleLowerCase(locales)

///|
extern "js" fn ffi_svc_failure_origin_to_upper_case(
  self_ : FailureOrigin,
) -> @ffi.Js =
  #| (self_) => self_.toUpperCase()

///|
extern "js" fn ffi_svc_failure_origin_to_locale_upper_case(
  self_ : FailureOrigin,
  locales : @ffi.Js,
) -> @ffi.Js =
  #| (self_, locales) => self_.toLocaleUpperCase(locales)

///|
extern "js" fn ffi_svc_failure_origin_trim(self_ : FailureOrigin) -> @ffi.Js =
  #| (self_) => self_.trim()

///|
extern "js" fn ffi_svc_failure_origin_substr(
  self_ : FailureOrigin,
  from : Int32,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (self_, from, length) => self_.substr(from, length)

///|
extern "js" fn ffi_svc_failure_origin_value_of(
  self_ : FailureOrigin,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_failure_origin_code_point_at(
  self_ : FailureOrigin,
  pos : Int32,
) -> @ffi.Js =
  #| (self_, pos) => self_.codePointAt(pos)

///|
extern "js" fn ffi_svc_failure_origin_includes(
  self_ : FailureOrigin,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.includes(searchString, position)

///|
extern "js" fn ffi_svc_failure_origin_ends_with(
  self_ : FailureOrigin,
  search_string : String,
  end_position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, endPosition) => self_.endsWith(searchString, endPosition)

///|
extern "js" fn ffi_svc_failure_origin_normalize(
  self_ : FailureOrigin,
  form : String,
) -> @ffi.Js =
  #| (self_, form) => self_.normalize(form)

///|
extern "js" fn ffi_svc_failure_origin_repeat(
  self_ : FailureOrigin,
  count : Int32,
) -> @ffi.Js =
  #| (self_, count) => self_.repeat(count)

///|
extern "js" fn ffi_svc_failure_origin_starts_with(
  self_ : FailureOrigin,
  search_string : String,
  position : @ffi.Js,
) -> @ffi.Js =
  #| (self_, searchString, position) => self_.startsWith(searchString, position)

///|
extern "js" fn ffi_svc_failure_origin_anchor(
  self_ : FailureOrigin,
  name : String,
) -> @ffi.Js =
  #| (self_, name) => self_.anchor(name)

///|
extern "js" fn ffi_svc_failure_origin_big(self_ : FailureOrigin) -> @ffi.Js =
  #| (self_) => self_.big()

///|
extern "js" fn ffi_svc_failure_origin_blink(self_ : FailureOrigin) -> @ffi.Js =
  #| (self_) => self_.blink()

///|
extern "js" fn ffi_svc_failure_origin_bold(self_ : FailureOrigin) -> @ffi.Js =
  #| (self_) => self_.bold()

///|
extern "js" fn ffi_svc_failure_origin_fixed(self_ : FailureOrigin) -> @ffi.Js =
  #| (self_) => self_.fixed()

///|
extern "js" fn ffi_svc_failure_origin_fontcolor(
  self_ : FailureOrigin,
  color : String,
) -> @ffi.Js =
  #| (self_, color) => self_.fontcolor(color)

///|
extern "js" fn ffi_svc_failure_origin_fontsize(
  self_ : FailureOrigin,
  size : Int32,
) -> @ffi.Js =
  #| (self_, size) => self_.fontsize(size)

///|
extern "js" fn ffi_svc_failure_origin_italics(self_ : FailureOrigin) -> @ffi.Js =
  #| (self_) => self_.italics()

///|
extern "js" fn ffi_svc_failure_origin_link(
  self_ : FailureOrigin,
  url : String,
) -> @ffi.Js =
  #| (self_, url) => self_.link(url)

///|
extern "js" fn ffi_svc_failure_origin_small(self_ : FailureOrigin) -> @ffi.Js =
  #| (self_) => self_.small()

///|
extern "js" fn ffi_svc_failure_origin_strike(self_ : FailureOrigin) -> @ffi.Js =
  #| (self_) => self_.strike()

///|
extern "js" fn ffi_svc_failure_origin_sub(self_ : FailureOrigin) -> @ffi.Js =
  #| (self_) => self_.sub()

///|
extern "js" fn ffi_svc_failure_origin_sup(self_ : FailureOrigin) -> @ffi.Js =
  #| (self_) => self_.sup()

///|
extern "js" fn ffi_svc_failure_origin_iterator_281474976710661(
  self_ : FailureOrigin,
) -> @ffi.Js =
  #| (self_) => self_.__@iterator@281474976710661()

///|
extern "js" fn ffi_svc_failure_origin_pad_start(
  self_ : FailureOrigin,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padStart(targetLength, padString)

///|
extern "js" fn ffi_svc_failure_origin_pad_end(
  self_ : FailureOrigin,
  target_length : Int32,
  pad_string : @ffi.Js,
) -> @ffi.Js =
  #| (self_, targetLength, padString) => self_.padEnd(targetLength, padString)

///|
extern "js" fn ffi_svc_failure_origin_trim_end(
  self_ : FailureOrigin,
) -> @ffi.Js =
  #| (self_) => self_.trimEnd()

///|
extern "js" fn ffi_svc_failure_origin_trim_start(
  self_ : FailureOrigin,
) -> @ffi.Js =
  #| (self_) => self_.trimStart()

///|
extern "js" fn ffi_svc_failure_origin_trim_left(
  self_ : FailureOrigin,
) -> @ffi.Js =
  #| (self_) => self_.trimLeft()

///|
extern "js" fn ffi_svc_failure_origin_trim_right(
  self_ : FailureOrigin,
) -> @ffi.Js =
  #| (self_) => self_.trimRight()

///|
extern "js" fn ffi_svc_failure_origin_match_all(
  self_ : FailureOrigin,
  regexp : RegExp,
) -> @ffi.Js =
  #| (self_, regexp) => self_.matchAll(regexp)

///|
extern "js" fn ffi_svc_failure_origin_replace_all(
  self_ : FailureOrigin,
  search_value : FailureOriginReplaceAllSearchValue,
  replace_value : String,
) -> @ffi.Js =
  #| (self_, searchValue, replaceValue) => self_.replaceAll(searchValue, replaceValue)

///|
extern "js" fn ffi_svc_failure_origin_at(
  self_ : FailureOrigin,
  index : Int32,
) -> @ffi.Js =
  #| (self_, index) => self_.at(index)

///|
extern "js" fn ffi_svc_failure_origin_is_well_formed(
  self_ : FailureOrigin,
) -> @ffi.Js =
  #| (self_) => self_.isWellFormed()

///|
extern "js" fn ffi_svc_failure_origin_to_well_formed(
  self_ : FailureOrigin,
) -> @ffi.Js =
  #| (self_) => self_.toWellFormed()

///|
extern "js" fn ffi_svc_preliminary_buffer_to_string(
  self_ : PreliminaryBuffer,
) -> @ffi.Js =
  #| (self_) => self_.toString()

///|
extern "js" fn ffi_svc_preliminary_buffer_value_of(
  self_ : PreliminaryBuffer,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
extern "js" fn ffi_svc_preliminary_buffer_to_locale_string(
  self_ : PreliminaryBuffer,
) -> @ffi.Js =
  #| (self_) => self_.toLocaleString()

///|
extern "js" fn ffi_svc_record_tool_arguments_value_of(
  self_ : RecordToolArguments,
) -> @ffi.Js =
  #| (self_) => self_.valueOf()

///|
#module("effect/ai/WorkloadIdentity")
extern "js" fn ffi_workload_identity_make(options : @ffi.Js) -> @ffi.Js = "make"

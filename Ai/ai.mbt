// ---- AiError --------------------------------------------------------------------

///|
#derive(Eq, Debug)
pub(all) enum AiErrorKind {
  RateLimit
  QuotaExhausted
  Authentication
  ContentPolicy
  InvalidRequest
  InvalidOutput
  StructuredOutput
  ToolNotFound
  ToolParameterValidation
  Network
  Unknown
}

///|
pub extend AiErrorKind with Eq::{equal, not_equal}

///|
pub extend AiErrorKind with Debug::{to_repr}

///|
pub impl Show for AiErrorKind with fn output(self, logger) {
  let s = match self {
    RateLimit => "RateLimitError"
    QuotaExhausted => "QuotaExhaustedError"
    Authentication => "AuthenticationError"
    ContentPolicy => "ContentPolicyError"
    InvalidRequest => "InvalidRequestError"
    InvalidOutput => "InvalidOutputError"
    StructuredOutput => "StructuredOutputError"
    ToolNotFound => "ToolNotFoundError"
    ToolParameterValidation => "ToolParameterValidationError"
    Network => "NetworkError"
    Unknown => "UnknownError"
  }
  logger.write_string(s)
}

///|
pub extend AiErrorKind with Show::{to_string, output}

///|
pub(all) suberror AiError {
  AiError(kind~ : AiErrorKind, message~ : String)
}

///|
pub impl Show for AiError with fn output(self, logger) {
  let AiError(message~, ..) = self
  logger.write_string(message)
}

///|
pub extend AiError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn AiError::kind(self : AiError) -> AiErrorKind {
  let AiError(kind~, ..) = self
  kind
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn AiError::message(self : AiError) -> String {
  let AiError(message~, ..) = self
  message
}

///|
fn decode_ai_error_val(e : @ffi.Js) -> AiError {
  if @ffi.ffi_is_mbt_error(e) {
    return e.cast()
  }
  let kind = match ffi_ai_err_reason_tag(e) {
    "RateLimitError" => RateLimit
    "QuotaExhaustedError" => QuotaExhausted
    "AuthenticationError" => Authentication
    "ContentPolicyError" => ContentPolicy
    "InvalidRequestError" => InvalidRequest
    "InvalidOutputError" => InvalidOutput
    "StructuredOutputError" => StructuredOutput
    "ToolNotFoundError" => ToolNotFound
    "ToolParameterValidationError" => ToolParameterValidation
    "NetworkError" => Network
    _ => Unknown
  }
  AiError(kind~, message=@ffi.ffi_error_message(e))
}

///|
/// Full-fidelity decoder from a raw upstream `AiError` into MoonBit `AiError`
/// (preserving `AiErrorKind` and `message`).
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Ai`.
pub fn AiError::from_raw(raw : @Effect.RawError) -> AiError {
  decode_ai_error_val(@ffi.js(raw))
}

///|
fn decode_ai_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(decode_ai_error_val(e))
  }
}

///|
fn decode_ai_or_other_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    return e
  }
  let err : Error = match @ffi.ffi_error_tag(e) {
    Some("SchemaError") =>
      @Schema.SchemaError(message=@ffi.ffi_error_message(e))
    _ => decode_ai_error_val(e)
  }
  @ffi.js(err)
}

// ---- Prompt ---------------------------------------------------------------------

///|
#external
pub type Prompt

///|
/// - **Upstream**: `effect/ai/Prompt.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L2148
pub fn Prompt::from_text(text : String) -> Prompt {
  ffi_prompt_make(@ffi.js(text)).cast()
}

///|
/// - **Upstream**: `effect/ai/Prompt.systemMessage`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#systemMessage
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L1391
pub fn Prompt::system(content : String) -> Prompt {
  let msg = ffi_prompt_system_msg(ffi_sys_msg_opts(content))
  ffi_prompt_make(ffi_single_msg_arr(msg)).cast()
}

///|
/// - **Upstream**: `effect/ai/Prompt.textPart`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#textPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L310
pub fn Prompt::user(text : String) -> Prompt {
  let part = ffi_prompt_text_part(ffi_text_part_opts(text))
  let msg = ffi_prompt_user_msg(ffi_parts_msg_opts(part))
  ffi_prompt_make(ffi_single_msg_arr(msg)).cast()
}

///|
/// - **Upstream**: `effect/ai/Prompt.textPart`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#textPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L310
pub fn Prompt::assistant(text : String) -> Prompt {
  let part = ffi_prompt_text_part(ffi_text_part_opts(text))
  let msg = ffi_prompt_assistant_msg(ffi_parts_msg_opts(part))
  ffi_prompt_make(ffi_single_msg_arr(msg)).cast()
}

///|
/// - **Upstream**: `effect/ai/Prompt.concat`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#concat
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L2424
pub fn Prompt::concat(self : Prompt, next : Prompt) -> Prompt {
  ffi_prompt_concat(@ffi.js(self), @ffi.js(next)).cast()
}

///|
/// - **Upstream**: `effect/ai/Prompt.setSystem`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#setSystem
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L2536
pub fn Prompt::set_system(self : Prompt, system_text : String) -> Prompt {
  ffi_prompt_set_system(@ffi.js(self), system_text).cast()
}

// ---- Tool & Toolkit -------------------------------------------------------------

///|
/// A Schema-backed AI tool definition (`effect/ai/Tool`).
#external
pub type Tool[Params, Out, Err]

///|
/// - **Upstream**: `effect/ai/Tool.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Tool#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Tool.ts#L1581
pub fn[Params, PEnc, Out, SEnc] Tool::make(
  name : String,
  description~ : String,
  parameters~ : @Schema.Schema[Params, PEnc],
  success~ : @Schema.Schema[Out, SEnc],
) -> Tool[Params, Out, @Effect.NoError] {
  ffi_tool_make(
    name,
    ffi_tool_opts(
      description,
      @ffi.js(parameters),
      @ffi.js(success),
      @ffi.ffi_undefined(),
    ),
  ).cast()
}

///|
/// - **Upstream**: `effect/ai/Tool.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Tool#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Tool.ts#L1581
pub fn[Params, PEnc, Out, SEnc, Err : Error, EEnc] Tool::make_fallible(
  name : String,
  description~ : String,
  parameters~ : @Schema.Schema[Params, PEnc],
  success~ : @Schema.Schema[Out, SEnc],
  failure~ : @Schema.Schema[Err, EEnc],
) -> Tool[Params, Out, Err] {
  let _err_witness : (@Effect.Effect[Unit, Err, @Effect.NoEnv]) -> @Effect.Effect[
    Unit,
    Error,
    @Effect.NoEnv,
  ] = @Effect.Effect::widen
  ignore(_err_witness)
  ffi_tool_make(
    name,
    ffi_tool_opts(
      description,
      @ffi.js(parameters),
      @ffi.js(success),
      @ffi.js(failure),
    ),
  ).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Ai`.
pub fn[P, O, E] Tool::name(self : Tool[P, O, E]) -> String {
  @ffi.ffi_get(@ffi.js(self), "name").cast()
}

///|
pub struct ToolHandler {
  priv tool_name : String
  priv fn_js : @ffi.Js
}

///|
/// Bind a typed MoonBit implementation to `self`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Ai`.
pub fn[Params, Out, Err] Tool::handler(
  self : Tool[Params, Out, Err],
  f : (Params) -> @Effect.Effect[Out, Err, @Effect.NoEnv],
) -> ToolHandler {
  {
    tool_name: self.name(),
    fn_js: @ffi.js(fn(raw_params : @ffi.Js) -> @ffi.Js {
      @ffi.js(f(raw_params.cast()))
    }),
  }
}

///|
/// Service-ful tool handler whose execution requires Effect environment `R`.
pub struct ToolHandlerIn[R] {
  priv tool_name : String
  priv fn_js : @ffi.Js
  priv _phantom : R?
}

///|
/// Bind a service-ful MoonBit implementation requiring `R` (e.g. `HasSqlClient`,
/// `HasHttpClient`, `HasFileSystem`) to `self`.
///
/// - **Extension**: Service-ful AI tool handler constructor in `opraying/effect/Ai`.
pub fn[Params, Out, Err, R] Tool::handler_in(
  self : Tool[Params, Out, Err],
  f : (Params) -> @Effect.Effect[Out, Err, R],
) -> ToolHandlerIn[R] {
  {
    tool_name: self.name(),
    fn_js: @ffi.js(fn(raw_params : @ffi.Js) -> @ffi.Js {
      @ffi.js(f(raw_params.cast()))
    }),
    _phantom: None,
  }
}

///|
/// Lift a `NoEnv` `ToolHandler` into any service environment `R`.
///
/// - **Extension**: AI tool handler lifting combinator in `opraying/effect/Ai`.
pub fn[R] ToolHandler::lift(self : ToolHandler) -> ToolHandlerIn[R] {
  { tool_name: self.tool_name, fn_js: self.fn_js, _phantom: None, }
}

///|
#external
pub type Toolkit

///|
/// - **Upstream**: `effect/ai/Toolkit.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Toolkit#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Toolkit.ts#L708
pub fn Toolkit::empty() -> Toolkit {
  ffi_toolkit_make_empty().cast()
}

///|
/// - **Upstream**: `effect/ai/Toolkit.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Toolkit#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Toolkit.ts#L708
pub fn[P, O, E] Toolkit::add(self : Toolkit, tool : Tool[P, O, E]) -> Toolkit {
  let one = ffi_toolkit_make(@ffi.js(tool))
  ffi_toolkit_merge(@ffi.js(self), one).cast()
}

///|
/// Merge two `Toolkit`s into one (`Toolkit.merge`).
///
/// - **Upstream**: `effect/ai/Toolkit.merge`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Toolkit#merge
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Toolkit.ts
pub fn Toolkit::merge(self : Toolkit, other : Toolkit) -> Toolkit {
  ffi_toolkit_merge(@ffi.js(self), @ffi.js(other)).cast()
}

///|
/// Service token representing the handlers registered for a `Toolkit`.
#external
pub type ToolHandlers

///|
pub(open) trait HasToolHandlers {
  fn tool_handlers_cap(Self) -> @Effect.Provided[ToolHandlers]
}

///|
pub impl HasToolHandlers for @Effect.Provided[ToolHandlers] with fn tool_handlers_cap(
  self,
) {
  self
}

///|
fn validate_toolkit_handlers(
  toolkit : Toolkit,
  provided_names : Array[String],
) -> Unit {
  let seen : Array[String] = []
  for name in provided_names {
    if seen.contains(name) {
      abort("Toolkit::to_layer: duplicate handler for tool: " + name)
    }
    seen.push(name)
  }
  let expected = ffi_toolkit_tool_names(@ffi.js(toolkit))
  let missing : Array[String] = []
  for i in 0..<expected.length() {
    let name = expected[i]
    if !provided_names.contains(name) {
      missing.push(name)
    }
  }
  if missing.length() > 0 {
    abort(
      "Toolkit::to_layer: missing handler(s) for tool(s): " + missing.join(", "),
    )
  }
}

///|
/// Build a `Layer` implementing the tools in `self` (`toolkit.toLayer`).
/// Fails fast if any tool registered in `self` is missing from `handlers`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Ai`.
pub fn[E, RIn] Toolkit::to_layer(
  self : Toolkit,
  handlers : ArrayView[ToolHandler],
) -> @Effect.Layer[@Effect.Provided[ToolHandlers], E, RIn] {
  validate_toolkit_handlers(self, handlers.map(fn(h) { h.tool_name }))
  let pairs = handlers.map(fn(h) {
    @ffi.ffi_pair(@ffi.js(h.tool_name), h.fn_js)
  })
  @Effect.unsafe_layer_from_js(
    ffi_toolkit_to_layer(@ffi.js(self), FixedArray::from_array(pairs)),
  )
}

///|
/// Build a service-ful `Layer` implementing the tools in `self`, tracking
/// every service required by `handlers` in `RIn` (`toolkit.toLayer`).
/// Fails fast if any tool registered in `self` is missing from `handlers`.
///
/// - **Extension**: Service-ful AI toolkit layer builder in `opraying/effect/Ai`.
pub fn[E, RIn] Toolkit::to_layer_in(
  self : Toolkit,
  handlers : ArrayView[ToolHandlerIn[RIn]],
) -> @Effect.Layer[@Effect.Provided[ToolHandlers], E, RIn] {
  let names : Array[String] = Array::makei(handlers.length(), fn(i) {
    handlers[i].tool_name
  })
  validate_toolkit_handlers(self, names)
  let pairs : FixedArray[@ffi.Js] = FixedArray::makei(handlers.length(), fn(i) {
    @ffi.ffi_pair(@ffi.js(handlers[i].tool_name), handlers[i].fn_js)
  })
  @Effect.unsafe_layer_from_js(ffi_toolkit_to_layer(@ffi.js(self), pairs))
}

// ---- LanguageModel Service ------------------------------------------------------

///|
#external
pub type LanguageModel

///|
pub impl @Effect.ServiceTag for LanguageModel with fn service_id() {
  "effect/ai/LanguageModel"
}

///|
pub extend LanguageModel with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasLanguageModel {
  fn language_model_cap(Self) -> @Effect.Provided[LanguageModel]
}

///|
pub impl HasLanguageModel for @Effect.Provided[LanguageModel] with fn language_model_cap(
  self,
) {
  self
}

///|
/// - **Upstream**: `effect/ai/LanguageModel.LanguageModel`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/LanguageModel#LanguageModel
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/LanguageModel.ts#L78
pub fn[E, R : HasLanguageModel] language_model() -> @Effect.Effect[
  LanguageModel,
  E,
  R,
] {
  @Effect.service(HasLanguageModel::language_model_cap)
}

///|
pub(all) struct TextResponse {
  text : String
  /// `(tool_call_id, tool_name)` pairs requested by the model.
  tool_calls : Array[(String, String)]
  finish_reason : String
}

///|
#derive(Eq, Debug)
pub(all) enum StreamChunk {
  TextDelta(String)
  ToolCall(id~ : String, name~ : String)
  Finish(String)
  Other(String)
}

///|
pub extend StreamChunk with Eq::{equal, not_equal}

///|
pub extend StreamChunk with Debug::{to_repr}

///|
fn decode_text_response(res : @ffi.Js) -> TextResponse {
  let calls = Array::from_fixed_array(ffi_res_tool_calls(res)).map(fn(pair) {
    (pair[0], pair[1])
  })
  {
    text: @ffi.ffi_get(res, "text").cast(),
    tool_calls: calls,
    finish_reason: ffi_res_finish_reason(res),
  }
}

///|
/// Generate text from the active `LanguageModel`.
///
/// - **Upstream**: `effect/ai/LanguageModel.generateText`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/LanguageModel#generateText
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/LanguageModel.ts#L1902
pub fn[R : HasLanguageModel] generate_text(
  prompt : Prompt,
  tool_choice? : String,
) -> @Effect.Effect[TextResponse, AiError, R] {
  let _lm : (R) -> @Effect.Provided[LanguageModel] = HasLanguageModel::language_model_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_lm_generate_text(
          ffi_gen_text_opts(@ffi.js(prompt), @ffi.ffi_undefined(), tool_choice),
        ),
        decode_ai_error,
      ),
      fn(res) { @ffi.js(decode_text_response(res)) },
    ),
  )
}

///|
/// Generate text with automatic tool execution through `toolkit` (`R` must
/// provide both `LanguageModel` and `ToolHandlers`).
///
/// - **Upstream**: `effect/ai/LanguageModel.generateText`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/LanguageModel#generateText
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/LanguageModel.ts#L1902
pub fn[R : HasLanguageModel + HasToolHandlers] generate_text_with_tools(
  prompt : Prompt,
  toolkit~ : Toolkit,
  tool_choice? : String,
) -> @Effect.Effect[TextResponse, Error, R] {
  let _lm : (R) -> @Effect.Provided[LanguageModel] = HasLanguageModel::language_model_cap
  let _th : (R) -> @Effect.Provided[ToolHandlers] = HasToolHandlers::tool_handlers_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_lm_generate_text(
          ffi_gen_text_opts(@ffi.js(prompt), @ffi.js(toolkit), tool_choice),
        ),
        decode_ai_or_other_error,
      ),
      fn(res) { @ffi.js(decode_text_response(res)) },
    ),
  )
}

///|
/// Token usage summary returned by `LanguageModel` detailed responses.
#derive(Eq, Debug)
pub(all) struct Usage {
  input_tokens : Int32?
  output_tokens : Int32?
  reasoning_tokens : Int32?
  total_tokens : Int32?
}

///|
pub extend Usage with Eq::{equal, not_equal}

///|
pub extend Usage with Debug::{to_repr}

///|
/// Detailed tool call emitted by a `LanguageModel` including JSON-encoded params.
#derive(Eq, Debug)
pub(all) struct ToolCallDetail {
  id : String
  name : String
  params_json : String
}

///|
pub extend ToolCallDetail with Eq::{equal, not_equal}

///|
pub extend ToolCallDetail with Debug::{to_repr}

///|
/// Detailed tool execution result captured in a `LanguageModel` response.
#derive(Eq, Debug)
pub(all) struct ToolResultDetail {
  id : String
  name : String
  result_json : String
  is_failure : Bool
}

///|
pub extend ToolResultDetail with Eq::{equal, not_equal}

///|
pub extend ToolResultDetail with Debug::{to_repr}

///|
/// Rich response from `generate_text_detailed` / `generate_text_with_tools_detailed`
/// preserving reasoning text, token usage, tool call arguments, and tool results.
pub(all) struct DetailedTextResponse {
  text : String
  reasoning_text : String?
  finish_reason : String
  usage : Usage
  tool_calls : Array[ToolCallDetail]
  tool_results : Array[ToolResultDetail]
}

///|
fn opt_int32_from_js(v : @ffi.Js) -> Int32? {
  if @ffi.ffi_is_nullish(v) {
    None
  } else {
    Some(@ffi.ffi_to_int32(v))
  }
}

///|
fn decode_detailed_text_response(res : @ffi.Js) -> DetailedTextResponse {
  let calls = Array::from_fixed_array(ffi_res_tool_call_details(res)).map(fn(
    triple,
  ) {
    ToolCallDetail::{ id: triple[0], name: triple[1], params_json: triple[2], }
  })
  let results = Array::from_fixed_array(ffi_res_tool_result_details(res)).map(fn(
    entry,
  ) {
    ToolResultDetail::{
      id: ffi_tr_id(entry),
      name: ffi_tr_name(entry),
      result_json: ffi_tr_json(entry),
      is_failure: ffi_tr_is_failure(entry),
    }
  })
  let usage = Usage::{
    input_tokens: opt_int32_from_js(ffi_res_usage_input(res)),
    output_tokens: opt_int32_from_js(ffi_res_usage_output(res)),
    reasoning_tokens: opt_int32_from_js(ffi_res_usage_reasoning(res)),
    total_tokens: opt_int32_from_js(ffi_res_usage_total(res)),
  }
  DetailedTextResponse::{
    text: @ffi.ffi_get(res, "text").cast(),
    reasoning_text: ffi_res_reasoning_text(res),
    finish_reason: ffi_res_finish_reason(res),
    usage,
    tool_calls: calls,
    tool_results: results,
  }
}

///|
/// Generate text with full response metadata (`reasoning_text`, `usage`,
/// `tool_calls` params, and `tool_results`).
///
/// - **Upstream**: `effect/ai/LanguageModel.generateText`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/LanguageModel#generateText
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/LanguageModel.ts#L1902
pub fn[R : HasLanguageModel] generate_text_detailed(
  prompt : Prompt,
  tool_choice? : String,
) -> @Effect.Effect[DetailedTextResponse, AiError, R] {
  let _lm : (R) -> @Effect.Provided[LanguageModel] = HasLanguageModel::language_model_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_lm_generate_text(
          ffi_gen_text_opts(@ffi.js(prompt), @ffi.ffi_undefined(), tool_choice),
        ),
        decode_ai_error,
      ),
      fn(res) { @ffi.js(decode_detailed_text_response(res)) },
    ),
  )
}

///|
/// Generate text with automatic tool execution and full response metadata
/// (`reasoning_text`, `usage`, `tool_calls` params, and `tool_results`).
///
/// - **Upstream**: `effect/ai/LanguageModel.generateText`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/LanguageModel#generateText
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/LanguageModel.ts#L1902
pub fn[R : HasLanguageModel + HasToolHandlers] generate_text_with_tools_detailed(
  prompt : Prompt,
  toolkit~ : Toolkit,
  tool_choice? : String,
) -> @Effect.Effect[DetailedTextResponse, Error, R] {
  let _lm : (R) -> @Effect.Provided[LanguageModel] = HasLanguageModel::language_model_cap
  let _th : (R) -> @Effect.Provided[ToolHandlers] = HasToolHandlers::tool_handlers_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_lm_generate_text(
          ffi_gen_text_opts(@ffi.js(prompt), @ffi.js(toolkit), tool_choice),
        ),
        decode_ai_or_other_error,
      ),
      fn(res) { @ffi.js(decode_detailed_text_response(res)) },
    ),
  )
}

///|
/// Generate a Schema-validated structured MoonBit value (`LanguageModel.generateObject`).
///
/// - **Upstream**: `effect/ai/LanguageModel.generateObject`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/LanguageModel#generateObject
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/LanguageModel.ts#L1989
pub fn[T, Enc, R : HasLanguageModel] generate_object(
  prompt : Prompt,
  schema~ : @Schema.Schema[T, Enc],
  object_name? : String,
) -> @Effect.Effect[T, Error, R] {
  let _lm : (R) -> @Effect.Provided[LanguageModel] = HasLanguageModel::language_model_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_lm_generate_object(
          ffi_gen_obj_opts(@ffi.js(prompt), @ffi.js(schema), object_name),
        ),
        decode_ai_or_other_error,
      ),
      fn(res) { @ffi.ffi_get(res, "value") },
    ),
  )
}

///|
fn decode_stream_chunk(part : @ffi.Js) -> StreamChunk {
  let kind : String = @ffi.ffi_get(part, "type").cast()
  match kind {
    "text-delta" => TextDelta(@ffi.ffi_get(part, "delta").cast())
    "tool-call" =>
      ToolCall(
        id=@ffi.ffi_get(part, "id").cast(),
        name=@ffi.ffi_get(part, "name").cast(),
      )
    "finish" => Finish(@ffi.ffi_get(part, "reason").cast())
    other => Other(other)
  }
}

///|
/// Stream incremental `StreamChunk` events from the active `LanguageModel`.
///
/// - **Upstream**: `effect/ai/LanguageModel.streamText`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/LanguageModel#streamText
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/LanguageModel.ts#L2058
pub fn[R : HasLanguageModel] stream_text(
  prompt : Prompt,
) -> @Stream.Stream[StreamChunk, AiError, R] {
  let _lm : (R) -> @Effect.Provided[LanguageModel] = HasLanguageModel::language_model_cap
  let raw = ffi_lm_stream_text(
    ffi_gen_text_opts(@ffi.js(prompt), @ffi.ffi_undefined(), None),
  )
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map(@ffi.ffi_stream_map_error(raw, decode_ai_error), fn(
      part,
    ) {
      @ffi.js(decode_stream_chunk(part))
    }),
  )
}

///|
/// Stream incremental `StreamChunk` events with automatic tool execution
/// through `toolkit` (`LanguageModel.streamText`).
///
/// - **Upstream**: `effect/ai/LanguageModel.streamText`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/LanguageModel#streamText
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/LanguageModel.ts#L2058
pub fn[R : HasLanguageModel + HasToolHandlers] stream_text_with_tools(
  prompt : Prompt,
  toolkit~ : Toolkit,
  tool_choice? : String,
) -> @Stream.Stream[StreamChunk, Error, R] {
  let _lm : (R) -> @Effect.Provided[LanguageModel] = HasLanguageModel::language_model_cap
  let _th : (R) -> @Effect.Provided[ToolHandlers] = HasToolHandlers::tool_handlers_cap
  let raw = ffi_lm_stream_text(
    ffi_gen_text_opts(@ffi.js(prompt), @ffi.js(toolkit), tool_choice),
  )
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map(
      @ffi.ffi_stream_map_error(raw, decode_ai_or_other_error),
      fn(part) { @ffi.js(decode_stream_chunk(part)) },
    ),
  )
}

// ---- Deterministic Mock LanguageModel Layer -------------------------------------

///|
pub(all) enum MockPart {
  Text(String)
  ToolCallJson(id~ : String, name~ : String, params_json~ : String)
}

///|
/// Build a deterministic `LanguageModel` layer (`LanguageModel.make`) for tests
/// and offline agent workflows. `on_generate` receives the list of tool names
/// available on that request.
///
/// - **Upstream**: `effect/ai/LanguageModel.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/LanguageModel#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/LanguageModel.ts#L890
pub fn[E, RIn] LanguageModel::mock_layer(
  on_generate : (Array[String]) -> Array[MockPart],
  on_stream~ : () -> Array[String] = fn() { [] },
) -> @Effect.Layer[@Effect.Provided[LanguageModel], E, RIn] {
  let build : @Effect.Effect[LanguageModel, E, RIn] = @Effect.unsafe_from_js(
    ffi_lm_make(
      ffi_mock_lm_params(
        fn(opts) {
          @ffi.ffi_suspend(fn() {
            let tools = Array::from_fixed_array(ffi_opts_tool_names(opts))
            let parts = on_generate(tools).map(fn(p) {
              match p {
                Text(t) => ffi_mock_part_text(t)
                ToolCallJson(id~, name~, params_json~) =>
                  ffi_mock_part_tool_call(id, name, params_json)
              }
            })
            @ffi.ffi_succeed(@ffi.js(FixedArray::from_array(parts)))
          })
        },
        fn(_opts) {
          let chunks = on_stream().mapi(fn(i, delta) {
            ffi_mock_stream_delta("s-\{i}", delta)
          })
          chunks.push(ffi_mock_stream_finish("stop"))
          @ffi.ffi_stream_from_array(FixedArray::from_array(chunks))
        },
      ),
    ),
  )
  @Effect.Layer::effect(build)
}

// ---- Stateful Multi-Turn Chat ---------------------------------------------------

///|
/// Stateful multi-turn conversation session (`effect/ai/Chat`).
#external
pub type Chat

///|
/// - **Upstream**: `effect/ai/Prompt.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L2148
pub fn[E, R] Chat::empty() -> @Effect.Effect[Chat, E, R] {
  let empty_prompt = ffi_prompt_make(ffi_prompt_empty_arr())
  @Effect.unsafe_from_js(ffi_chat_from_prompt(empty_prompt))
}

///|
/// - **Upstream**: `effect/ai/Chat.fromPrompt`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Chat#fromPrompt
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Chat.ts#L677
pub fn[E, R] Chat::from_prompt(prompt : Prompt) -> @Effect.Effect[Chat, E, R] {
  @Effect.unsafe_from_js(ffi_chat_from_prompt(@ffi.js(prompt)))
}

///|
/// - **Upstream**: `effect/ai/Chat.fromJson`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Chat#fromJson
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Chat.ts#L766
pub fn[R] Chat::from_json(json : String) -> @Effect.Effect[Chat, Error, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(ffi_chat_from_json(json), decode_ai_or_other_error),
  )
}

///|
/// - **Upstream**: `effect/ai/Chat.Chat.exportJson`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Chat#Chat
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Chat.ts#L201
pub fn[R] Chat::export_json(self : Chat) -> @Effect.Effect[String, Error, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_chat_export_json(@ffi.js(self)),
      decode_ai_or_other_error,
    ),
  )
}

///|
/// - **Upstream**: `effect/ai/Chat.Chat.generateText`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Chat#Chat
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Chat.ts#L247
pub fn[R : HasLanguageModel] Chat::generate_text(
  self : Chat,
  prompt : Prompt,
  tool_choice? : String,
) -> @Effect.Effect[TextResponse, AiError, R] {
  let _lm : (R) -> @Effect.Provided[LanguageModel] = HasLanguageModel::language_model_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_chat_generate_text(
          @ffi.js(self),
          ffi_gen_text_opts(@ffi.js(prompt), @ffi.ffi_undefined(), tool_choice),
        ),
        decode_ai_error,
      ),
      fn(r) { @ffi.js(decode_text_response(r)) },
    ),
  )
}

///|
/// - **Upstream**: `effect/ai/Chat.Chat.generateObject`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Chat#Chat
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Chat.ts#L423
pub fn[T, Enc, R : HasLanguageModel] Chat::generate_object(
  self : Chat,
  prompt : Prompt,
  schema~ : @Schema.Schema[T, Enc],
  object_name? : String,
) -> @Effect.Effect[T, Error, R] {
  let _lm : (R) -> @Effect.Provided[LanguageModel] = HasLanguageModel::language_model_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_chat_generate_object(
          @ffi.js(self),
          ffi_gen_obj_opts(@ffi.js(prompt), @ffi.js(schema), object_name),
        ),
        decode_ai_or_other_error,
      ),
      fn(r) { @ffi.ffi_get(r, "value") },
    ),
  )
}

///|
/// Multi-turn `Chat.generateText` with automatic tool execution through `toolkit`.
///
/// - **Upstream**: `effect/ai/Chat.Chat.generateText`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Chat#Chat
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Chat.ts#L247
pub fn[R : HasLanguageModel + HasToolHandlers] Chat::generate_text_with_tools(
  self : Chat,
  prompt : Prompt,
  toolkit~ : Toolkit,
  tool_choice? : String,
) -> @Effect.Effect[TextResponse, Error, R] {
  let _lm : (R) -> @Effect.Provided[LanguageModel] = HasLanguageModel::language_model_cap
  let _th : (R) -> @Effect.Provided[ToolHandlers] = HasToolHandlers::tool_handlers_cap
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_chat_generate_text(
          @ffi.js(self),
          ffi_gen_text_opts(@ffi.js(prompt), @ffi.js(toolkit), tool_choice),
        ),
        decode_ai_or_other_error,
      ),
      fn(r) { @ffi.js(decode_text_response(r)) },
    ),
  )
}

///|
/// - **Upstream**: `effect/ai/Chat.Chat.streamText`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Chat#Chat
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Chat.ts#L337
pub fn[R : HasLanguageModel] Chat::stream_text(
  self : Chat,
  prompt : Prompt,
) -> @Stream.Stream[StreamChunk, AiError, R] {
  let _lm : (R) -> @Effect.Provided[LanguageModel] = HasLanguageModel::language_model_cap
  let raw = ffi_chat_stream_text(
    @ffi.js(self),
    ffi_gen_text_opts(@ffi.js(prompt), @ffi.ffi_undefined(), None),
  )
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map(@ffi.ffi_stream_map_error(raw, decode_ai_error), fn(
      part,
    ) {
      @ffi.js(decode_stream_chunk(part))
    }),
  )
}

///|
/// Multi-turn `Chat.streamText` with automatic tool execution through `toolkit`.
///
/// - **Upstream**: `effect/ai/Chat.Chat.streamText`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Chat#Chat
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Chat.ts#L337
pub fn[R : HasLanguageModel + HasToolHandlers] Chat::stream_text_with_tools(
  self : Chat,
  prompt : Prompt,
  toolkit~ : Toolkit,
  tool_choice? : String,
) -> @Stream.Stream[StreamChunk, Error, R] {
  let _lm : (R) -> @Effect.Provided[LanguageModel] = HasLanguageModel::language_model_cap
  let _th : (R) -> @Effect.Provided[ToolHandlers] = HasToolHandlers::tool_handlers_cap
  let raw = ffi_chat_stream_text(
    @ffi.js(self),
    ffi_gen_text_opts(@ffi.js(prompt), @ffi.js(toolkit), tool_choice),
  )
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map(
      @ffi.ffi_stream_map_error(raw, decode_ai_or_other_error),
      fn(part) { @ffi.js(decode_stream_chunk(part)) },
    ),
  )
}

// ---- EmbeddingModel Service -----------------------------------------------------

///|
/// Provider-neutral text embedding service (`effect/ai/EmbeddingModel`).
#external
pub type EmbeddingModel

///|
pub impl @Effect.ServiceTag for EmbeddingModel with fn service_id() {
  "effect/ai/EmbeddingModel"
}

///|
pub extend EmbeddingModel with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasEmbeddingModel {
  fn embedding_model_cap(Self) -> @Effect.Provided[EmbeddingModel]
}

///|
pub impl HasEmbeddingModel for @Effect.Provided[EmbeddingModel] with fn embedding_model_cap(
  self,
) {
  self
}

///|
/// - **Upstream**: `effect/ai/EmbeddingModel.EmbeddingModel`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/EmbeddingModel#EmbeddingModel
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/EmbeddingModel.ts#L32
pub fn[E, R : HasEmbeddingModel] embedding_model() -> @Effect.Effect[
  EmbeddingModel,
  E,
  R,
] {
  @Effect.service(HasEmbeddingModel::embedding_model_cap)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Ai`.
pub fn[R : HasEmbeddingModel] embed(
  text : String,
) -> @Effect.Effect[Array[Double], AiError, R] {
  @Effect.gen(g => {
    let m = embedding_model().bind(g)
    let vec : FixedArray[Double] = @Effect.unsafe_from_js(
      @ffi.ffi_map(
        @ffi.ffi_map_error(ffi_emb_embed(@ffi.js(m), text), decode_ai_error),
        fn(res) { @ffi.js(ffi_emb_res_vector(res)) },
      ),
    ).bind(g)
    Array::from_fixed_array(vec)
  })
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Ai`.
pub fn[R : HasEmbeddingModel] embed_many(
  texts : ArrayView[String],
) -> @Effect.Effect[(Array[Array[Double]], Int32?), AiError, R] {
  @Effect.gen(g => {
    let m = embedding_model().bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        @ffi.ffi_map_error(
          ffi_emb_embed_many(
            @ffi.js(m),
            FixedArray::makei(texts.length(), fn(i) { texts[i] }),
          ),
          decode_ai_error,
        ),
        fn(res) {
          let raw = ffi_emb_many_vectors(res)
          let vecs = Array::makei(raw.length(), fn(i) {
            Array::from_fixed_array(raw[i])
          })
          let toks = ffi_emb_many_tokens(res)
          @ffi.js((vecs, toks))
        },
      ),
    ).bind(g)
  })
}

///|
/// - **Upstream**: `effect/ai/EmbeddingModel.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/EmbeddingModel#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/EmbeddingModel.ts#L235
pub fn[E, RIn] EmbeddingModel::mock_layer(
  on_embed_many : (Array[String]) -> Array[Array[Double]],
  tokens_per_input~ : Int32 = 1,
) -> @Effect.Layer[@Effect.Provided[EmbeddingModel], E, RIn] {
  let build : @Effect.Effect[EmbeddingModel, E, RIn] = @Effect.unsafe_from_js(
    ffi_emb_make(
      ffi_emb_params(fn(inputs) {
        @ffi.ffi_suspend(fn() {
          let rows = on_embed_many(Array::from_fixed_array(inputs))
          let fixed_rows = FixedArray::makei(rows.length(), fn(i) {
            FixedArray::from_array(rows[i])
          })
          let toks : Int32? = Some(inputs.length() * tokens_per_input)
          @ffi.ffi_succeed(ffi_emb_provider_res(fixed_rows, toks))
        })
      }),
    ),
  )
  @Effect.Layer::effect(build)
}

///|
/// Return an empty `Prompt`.
///
/// - **Upstream**: `effect/ai/Prompt.empty`
pub fn Prompt::empty() -> Prompt {
  ffi_prompt_make(ffi_prompt_empty_arr()).cast()
}

///|
/// Convert a `Prompt` value into `Json` for inspection.
///
/// - **Extension**: JSON inspection helper for `Prompt` in `opraying/effect/Ai`.
pub fn Prompt::to_json(self : Prompt) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
/// Return the tool identifier string (`tool.id` / `tool.name`).
///
/// - **Upstream**: `effect/ai/Tool.Tool.id`
pub fn[P, O, E] Tool::id(self : Tool[P, O, E]) -> String {
  ffi_tool_id(@ffi.js(self))
}

///|
/// Return the optional description string attached to this tool.
///
/// - **Upstream**: `effect/ai/Tool.Tool.description`
pub fn[P, O, E] Tool::description(self : Tool[P, O, E]) -> String? {
  let raw = ffi_tool_description(@ffi.js(self))
  if @ffi.ffi_is_undefined(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Return the failure mode (`"error"` or `"return"`) configured for this tool.
///
/// - **Upstream**: `effect/ai/Tool.Tool.failureMode`
pub fn[P, O, E] Tool::failure_mode(self : Tool[P, O, E]) -> String {
  ffi_tool_failure_mode(@ffi.js(self))
}

///|
/// Return `true` if this tool requires caller approval before execution.
///
/// - **Upstream**: `effect/ai/Tool.Tool.needsApproval`
pub fn[P, O, E] Tool::needs_approval(self : Tool[P, O, E]) -> Bool {
  ffi_tool_needs_approval(@ffi.js(self))
}

///|
/// Return the tool's parameters schema.
///
/// - **Upstream**: `effect/ai/Tool.Tool.parametersSchema`
pub fn[Params, Out, Err] Tool::parameters_schema(
  self : Tool[Params, Out, Err],
) -> @Schema.Schema[Params, @Schema.Wire] {
  ffi_tool_parameters_schema(@ffi.js(self)).cast()
}

///|
/// Return the tool's success result schema.
///
/// - **Upstream**: `effect/ai/Tool.Tool.successSchema`
pub fn[Params, Out, Err] Tool::success_schema(
  self : Tool[Params, Out, Err],
) -> @Schema.Schema[Out, @Schema.Wire] {
  ffi_tool_success_schema(@ffi.js(self)).cast()
}

///|
/// Return the tool's typed failure schema.
///
/// - **Upstream**: `effect/ai/Tool.Tool.failureSchema`
pub fn[Params, Out, Err] Tool::failure_schema(
  self : Tool[Params, Out, Err],
) -> @Schema.Schema[Err, @Schema.Wire] {
  ffi_tool_failure_schema(@ffi.js(self)).cast()
}

///|
/// Read the current `Prompt` history held by this `Chat` session.
///
/// - **Upstream**: `effect/ai/Chat.Chat.history`
pub fn[E, R] Chat::history_prompt(self : Chat) -> @Effect.Effect[Prompt, E, R] {
  @Effect.unsafe_from_js(ffi_chat_ref_get(ffi_chat_history_ref(@ffi.js(self))))
}

///|
/// Export the conversation state of this `Chat` session as `Json`.
///
/// - **Upstream**: `effect/ai/Chat.Chat.export`
pub fn[R] Chat::export_value(self : Chat) -> @Effect.Effect[Json, AiError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(ffi_chat_export(@ffi.js(self)), decode_ai_error),
      fn(raw) { @ffi.js(@ffi.ffi_js_to_json(raw)) },
    ),
  )
}

// ---- AgUiServer RunInput Accessors ----------------------------------------------

///|
/// Context entry supplied in an AG-UI `RunInput`.
#derive(Eq, Debug)
pub(all) struct AgUiContextEntry {
  description : String
  value : String
}

///|
pub extend AgUiContextEntry with Eq::{equal, not_equal}

///|
pub extend AgUiContextEntry with Debug::{to_repr}

///|
/// Client-declared tool metadata carried on an AG-UI `RunInput`.
#derive(Eq, Debug)
pub(all) struct AgUiTool {
  name : String
  description : String
  parameters : Json?
  metadata : Json?
}

///|
pub extend AgUiTool with Eq::{equal, not_equal}

///|
pub extend AgUiTool with Debug::{to_repr}

///|
/// Interrupt resume entry carried on an AG-UI `RunInput`.
#derive(Eq, Debug)
pub(all) struct AgUiResumeEntry {
  interrupt_id : String
  status : String
  payload : Json?
  metadata : Json?
}

///|
pub extend AgUiResumeEntry with Eq::{equal, not_equal}

///|
pub extend AgUiResumeEntry with Debug::{to_repr}

///|
fn opt_string_field(obj : @ffi.Js, key : String) -> String? {
  let raw = @ffi.ffi_get(obj, key)
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
fn opt_json_field(obj : @ffi.Js, key : String) -> Json? {
  let raw = @ffi.ffi_get(obj, key)
  if @ffi.ffi_is_undefined(raw) {
    None
  } else {
    Some(@ffi.ffi_js_to_json(raw))
  }
}

///|
/// Decode a `RunInput` handle from JSON using `AgUiSchema.RunAgentInput`.
///
/// - **Extension**: JSON decoder for `RunInput` in `opraying/effect/Ai`.
pub fn RunInput::from_json(json : Json) -> RunInput raise @Schema.SchemaError {
  let u = ag_ui_schema_run_agent_input().decode_json_value_sync(json)
  @ffi.js(u).cast()
}

///|
/// Convert this `RunInput` into `Json` for inspection.
///
/// - **Extension**: JSON inspection helper for `RunInput` in `opraying/effect/Ai`.
pub fn RunInput::to_json(self : RunInput) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
/// Return the `threadId` of this `RunInput`.
///
/// - **Upstream**: `effect/ai/AgUiServer.RunInput.threadId`
pub fn RunInput::thread_id(self : RunInput) -> String {
  @ffi.ffi_get(@ffi.js(self), "threadId").cast()
}

///|
/// Return the `runId` of this `RunInput`.
///
/// - **Upstream**: `effect/ai/AgUiServer.RunInput.runId`
pub fn RunInput::run_id(self : RunInput) -> String {
  @ffi.ffi_get(@ffi.js(self), "runId").cast()
}

///|
/// Return the optional `protocolVersion` of this `RunInput`.
///
/// - **Upstream**: `effect/ai/AgUiServer.RunInput.protocolVersion`
pub fn RunInput::protocol_version(self : RunInput) -> String? {
  opt_string_field(@ffi.js(self), "protocolVersion")
}

///|
/// Return the optional `parentRunId` of this `RunInput`.
///
/// - **Upstream**: `effect/ai/AgUiServer.RunInput.parentRunId`
pub fn RunInput::parent_run_id(self : RunInput) -> String? {
  opt_string_field(@ffi.js(self), "parentRunId")
}

///|
/// Return the optional `state` payload of this `RunInput`.
///
/// - **Upstream**: `effect/ai/AgUiServer.RunInput.state`
pub fn RunInput::state(self : RunInput) -> Json? {
  opt_json_field(@ffi.js(self), "state")
}

///|
/// Return the `messages` array of this `RunInput` as `Json` values.
///
/// - **Upstream**: `effect/ai/AgUiServer.RunInput.messages`
pub fn RunInput::messages(self : RunInput) -> Array[Json] {
  Array::from_fixed_array(ffi_run_input_arr_field(self, "messages")).map(
    @ffi.ffi_js_to_json,
  )
}

///|
/// Return the client-declared `tools` on this `RunInput`.
///
/// - **Upstream**: `effect/ai/AgUiServer.RunInput.tools`
pub fn RunInput::tools(self : RunInput) -> Array[AgUiTool] {
  Array::from_fixed_array(ffi_run_input_arr_field(self, "tools")).map(fn(t) {
    AgUiTool::{
      name: @ffi.ffi_get(t, "name").cast(),
      description: @ffi.ffi_get(t, "description").cast(),
      parameters: opt_json_field(t, "parameters"),
      metadata: opt_json_field(t, "metadata"),
    }
  })
}

///|
/// Return the `context` entries on this `RunInput`.
///
/// - **Upstream**: `effect/ai/AgUiServer.RunInput.context`
pub fn RunInput::context(self : RunInput) -> Array[AgUiContextEntry] {
  Array::from_fixed_array(ffi_run_input_arr_field(self, "context")).map(fn(c) {
    AgUiContextEntry::{
      description: @ffi.ffi_get(c, "description").cast(),
      value: @ffi.ffi_get(c, "value").cast(),
    }
  })
}

///|
/// Return the optional `forwardedProps` payload of this `RunInput`.
///
/// - **Upstream**: `effect/ai/AgUiServer.RunInput.forwardedProps`
pub fn RunInput::forwarded_props(self : RunInput) -> Json? {
  opt_json_field(@ffi.js(self), "forwardedProps")
}

///|
/// Return the optional `resume` entries on this `RunInput`.
///
/// - **Upstream**: `effect/ai/AgUiServer.RunInput.resume`
pub fn RunInput::resume_(self : RunInput) -> Array[AgUiResumeEntry]? {
  let raw = ffi_run_input_opt_arr_field(self, "resume")
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    let entries = Array::from_fixed_array(ffi_js_to_fixed_array(raw)).map(fn(
      e,
    ) {
      AgUiResumeEntry::{
        interrupt_id: @ffi.ffi_get(e, "interruptId").cast(),
        status: @ffi.ffi_get(e, "status").cast(),
        payload: opt_json_field(e, "payload"),
        metadata: opt_json_field(e, "metadata"),
      }
    })
    Some(entries)
  }
}

// ---- ChatNotFoundError (`effect/ai/Chat.ChatNotFoundError`) ---------------------

///|
/// Error raised when a persisted chat session cannot be found (`effect/ai/Chat.ChatNotFoundError`).
#derive(Eq, Debug)
pub(all) suberror ChatNotFoundError {
  ChatNotFoundError(chat_id~ : String)
}

///|
pub extend ChatNotFoundError with Eq::{equal, not_equal}

///|
pub extend ChatNotFoundError with Debug::{to_repr}

///|
pub impl Show for ChatNotFoundError with fn output(self, logger) {
  let ChatNotFoundError(chat_id~) = self
  logger.write_string("ChatNotFoundError(chat_id=" + chat_id + ")")
}

///|
pub extend ChatNotFoundError with Show::{to_string, output}

///|
/// Construct a `ChatNotFoundError` for `chat_id`.
///
/// - **Upstream**: `effect/ai/Chat.ChatNotFoundError`
pub fn ChatNotFoundError::make(chat_id : String) -> ChatNotFoundError {
  ChatNotFoundError(chat_id~)
}

///|
/// Return the missing chat identifier carried by this error.
///
/// - **Extension**: MoonBit accessor for `ChatNotFoundError`.
pub fn ChatNotFoundError::chat_id(self : ChatNotFoundError) -> String {
  let ChatNotFoundError(chat_id~) = self
  chat_id
}

///|
/// Decode a raw upstream `ChatNotFoundError` into MoonBit `ChatNotFoundError`.
///
/// - **Extension**: Raw error decoder for `ChatNotFoundError`.
pub fn ChatNotFoundError::from_raw(
  raw : @Effect.RawError,
) -> ChatNotFoundError? {
  if raw.tag() != "ChatNotFoundError" {
    return None
  }
  match raw.get("chatId") {
    Some(String(chat_id)) => Some(ChatNotFoundError(chat_id~))
    _ => None
  }
}

///|
/// Construct an upstream JS `ChatNotFoundError` wrapped as `@Effect.RawError`.
///
/// - **Extension**: Upstream JS error constructor for `ChatNotFoundError`.
pub fn ChatNotFoundError::to_raw_error(
  self : ChatNotFoundError,
) -> @Effect.RawError {
  let cls = ffi_ai_module_prop(
    @ffi.js(fn(p : @ffi.Js) { ffi_chat_from_prompt(p) }),
    "effect/ai/Chat",
    "ChatNotFoundError",
  )
  ffi_chat_not_found_error_new(cls, self.chat_id()).cast()
}

///|
/// Return the Effect `Schema` for `ChatNotFoundError`.
///
/// - **Upstream**: `effect/ai/Chat.ChatNotFoundError`
pub fn ChatNotFoundError::schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  @Schema.unsafe_from_js(
    ffi_ai_module_prop(
      @ffi.js(fn(p : @ffi.Js) { ffi_chat_from_prompt(p) }),
      "effect/ai/Chat",
      "ChatNotFoundError",
    ),
  )
}

// ---- DecisionUsage (`effect/ai/DecisionModel.DecisionUsage`) --------------------

///|
/// Token usage metadata returned by a `DecisionModel` call (`effect/ai/DecisionModel.DecisionUsage`).
#derive(Eq, Debug)
pub(all) struct DecisionUsage {
  input_tokens : Double?
  output_tokens : Double?
}

///|
pub extend DecisionUsage with Eq::{equal, not_equal}

///|
pub extend DecisionUsage with Debug::{to_repr}

///|
fn opt_double_field(obj : @ffi.Js, key : String) -> Double? {
  let raw = @ffi.ffi_get(obj, key)
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
fn opt_double_to_js(v : Double?) -> @ffi.Js {
  match v {
    Some(n) => @ffi.js(n)
    None => @ffi.ffi_undefined()
  }
}

///|
/// Construct a `DecisionUsage` value.
///
/// - **Upstream**: `effect/ai/DecisionModel.DecisionUsage`
pub fn DecisionUsage::make(
  input_tokens? : Double,
  output_tokens? : Double,
) -> DecisionUsage {
  { input_tokens, output_tokens, }
}

///|
/// Return the `Schema` for `DecisionUsage`.
///
/// - **Upstream**: `effect/ai/DecisionModel.DecisionUsage`
pub fn DecisionUsage::schema() -> @Schema.Schema[DecisionUsage, @Schema.Wire] {
  let cls = ffi_ai_module_prop(
    @ffi.js(fn(p : DecisionModelParams) { ffi_decision_model_make(p) }),
    "effect/ai/DecisionModel",
    "DecisionUsage",
  )
  let base : @Schema.Schema[@Schema.Unknown, @Schema.Wire] = @Schema.unsafe_from_js(
    cls,
  )
  base.transform(
    fn(u) {
      let obj = @ffi.js(u)
      DecisionUsage::{
        input_tokens: opt_double_field(obj, "inputTokens"),
        output_tokens: opt_double_field(obj, "outputTokens"),
      }
    },
    fn(d) {
      ffi_decision_usage_new(
        cls,
        opt_double_to_js(d.input_tokens),
        opt_double_to_js(d.output_tokens),
      ).cast()
    },
  )
}

// ---- EmbeddingModel Classes & Resolver ------------------------------------------

///|
/// Token usage metadata returned by `EmbeddingModel` operations.
#derive(Eq, Debug)
pub(all) struct EmbeddingUsage {
  input_tokens : Double?
}

///|
pub extend EmbeddingUsage with Eq::{equal, not_equal}

///|
pub extend EmbeddingUsage with Debug::{to_repr}

///|
/// Construct an `EmbeddingUsage` value.
///
/// - **Upstream**: `effect/ai/EmbeddingModel.EmbeddingUsage`
pub fn EmbeddingUsage::make(input_tokens? : Double) -> EmbeddingUsage {
  { input_tokens, }
}

///|
/// Return the `Schema` for `EmbeddingUsage`.
///
/// - **Upstream**: `effect/ai/EmbeddingModel.EmbeddingUsage`
pub fn EmbeddingUsage::schema() -> @Schema.Schema[EmbeddingUsage, @Schema.Wire] {
  let cls = ffi_ai_module_prop(
    @ffi.js(fn(p : @ffi.Js) { ffi_emb_make(p) }),
    "effect/ai/EmbeddingModel",
    "EmbeddingUsage",
  )
  let base : @Schema.Schema[@Schema.Unknown, @Schema.Wire] = @Schema.unsafe_from_js(
    cls,
  )
  base.transform(
    fn(u) {
      EmbeddingUsage::{
        input_tokens: opt_double_field(@ffi.js(u), "inputTokens"),
      }
    },
    fn(e) { ffi_emb_usage_new(cls, opt_double_to_js(e.input_tokens)).cast() },
  )
}

///|
/// Single embedding vector response (`effect/ai/EmbeddingModel.EmbedResponse`).
#derive(Eq, Debug)
pub(all) struct EmbedResponse {
  vector : Array[Double]
}

///|
pub extend EmbedResponse with Eq::{equal, not_equal}

///|
pub extend EmbedResponse with Debug::{to_repr}

///|
/// Construct an `EmbedResponse` from an embedding vector.
///
/// - **Upstream**: `effect/ai/EmbeddingModel.EmbedResponse`
pub fn EmbedResponse::make(vector : ArrayView[Double]) -> EmbedResponse {
  { vector: vector.to_owned(), }
}

///|
fn decode_embed_response_js(obj : @ffi.Js) -> EmbedResponse {
  let arr : FixedArray[Double] = @ffi.ffi_get(obj, "vector").cast()
  EmbedResponse::{ vector: Array::from_fixed_array(arr), }
}

///|
/// Return the `Schema` for `EmbedResponse`.
///
/// - **Upstream**: `effect/ai/EmbeddingModel.EmbedResponse`
pub fn EmbedResponse::schema() -> @Schema.Schema[EmbedResponse, @Schema.Wire] {
  let cls = ffi_ai_module_prop(
    @ffi.js(fn(p : @ffi.Js) { ffi_emb_make(p) }),
    "effect/ai/EmbeddingModel",
    "EmbedResponse",
  )
  let base : @Schema.Schema[@Schema.Unknown, @Schema.Wire] = @Schema.unsafe_from_js(
    cls,
  )
  base.transform(fn(u) { decode_embed_response_js(@ffi.js(u)) }, fn(r) {
    ffi_emb_response_new(cls, FixedArray::from_array(r.vector)).cast()
  })
}

///|
/// Batch embedding response (`effect/ai/EmbeddingModel.EmbedManyResponse`).
#derive(Eq, Debug)
pub(all) struct EmbedManyResponse {
  embeddings : Array[EmbedResponse]
  usage : EmbeddingUsage
}

///|
pub extend EmbedManyResponse with Eq::{equal, not_equal}

///|
pub extend EmbedManyResponse with Debug::{to_repr}

///|
/// Construct an `EmbedManyResponse`.
///
/// - **Upstream**: `effect/ai/EmbeddingModel.EmbedManyResponse`
pub fn EmbedManyResponse::make(
  embeddings : ArrayView[EmbedResponse],
  usage : EmbeddingUsage,
) -> EmbedManyResponse {
  { embeddings: embeddings.to_owned(), usage, }
}

///|
/// Return the `Schema` for `EmbedManyResponse`.
///
/// - **Upstream**: `effect/ai/EmbeddingModel.EmbedManyResponse`
pub fn EmbedManyResponse::schema() -> @Schema.Schema[
  EmbedManyResponse,
  @Schema.Wire,
] {
  let keep = @ffi.js(fn(p : @ffi.Js) { ffi_emb_make(p) })
  let emb_cls = ffi_ai_module_prop(
    keep, "effect/ai/EmbeddingModel", "EmbedResponse",
  )
  let usage_cls = ffi_ai_module_prop(
    keep, "effect/ai/EmbeddingModel", "EmbeddingUsage",
  )
  let cls = ffi_ai_module_prop(
    keep, "effect/ai/EmbeddingModel", "EmbedManyResponse",
  )
  let base : @Schema.Schema[@Schema.Unknown, @Schema.Wire] = @Schema.unsafe_from_js(
    cls,
  )
  base.transform(
    fn(u) {
      let obj = @ffi.js(u)
      let items = Array::from_fixed_array(
        ffi_js_to_fixed_array(@ffi.ffi_get(obj, "embeddings")),
      ).map(decode_embed_response_js)
      let usage_obj = @ffi.ffi_get(obj, "usage")
      let usage = EmbeddingUsage::{
        input_tokens: opt_double_field(usage_obj, "inputTokens"),
      }
      EmbedManyResponse::{ embeddings: items, usage, }
    },
    fn(r) {
      let js_items = FixedArray::makei(r.embeddings.length(), fn(i) {
        ffi_emb_response_new(
          emb_cls,
          FixedArray::from_array(r.embeddings[i].vector),
        )
      })
      let js_usage = ffi_emb_usage_new(
        usage_cls,
        opt_double_to_js(r.usage.input_tokens),
      )
      ffi_emb_many_response_new(cls, js_items, js_usage).cast()
    },
  )
}

///|
/// Tagged request for single-input embedding (`effect/ai/EmbeddingModel.EmbeddingRequest`).
#external
pub type EmbeddingRequest

///|
/// Construct an `EmbeddingRequest` for `input`.
///
/// - **Upstream**: `effect/ai/EmbeddingModel.EmbeddingRequest`
pub fn EmbeddingRequest::make(input : String) -> EmbeddingRequest {
  let cls = ffi_ai_module_prop(
    @ffi.js(fn(p : @ffi.Js) { ffi_emb_make(p) }),
    "effect/ai/EmbeddingModel",
    "EmbeddingRequest",
  )
  ffi_emb_request_new(cls, input)
}

///|
/// Return the input string of this `EmbeddingRequest`.
///
/// - **Extension**: MoonBit accessor for `EmbeddingRequest.input`.
pub fn EmbeddingRequest::input(self : EmbeddingRequest) -> String {
  @ffi.ffi_get(@ffi.js(self), "input").cast()
}

///|
/// Return the request tag (`"EmbeddingRequest"`).
///
/// - **Extension**: MoonBit accessor for `EmbeddingRequest._tag`.
pub fn EmbeddingRequest::tag(self : EmbeddingRequest) -> String {
  @ffi.ffi_get(@ffi.js(self), "_tag").cast()
}

///|
/// View this `EmbeddingRequest` as `@Effect.RequestRaw`.
///
/// - **Extension**: Zero-cost cast helper exposing `EmbeddingRequest` as `@Effect.RequestRaw`.
pub fn EmbeddingRequest::as_raw(self : EmbeddingRequest) -> @Effect.RequestRaw {
  @ffi.js(self).cast()
}

///|
/// Return the underlying batched `RequestResolver` for this `EmbeddingModel`.
///
/// - **Upstream**: `effect/ai/EmbeddingModel.EmbeddingModel.resolver`
pub fn EmbeddingModel::resolver(
  self : EmbeddingModel,
) -> @Effect.RequestResolver {
  ffi_emb_resolver(self)
}

// ---- IdGenerator ----------------------------------------------------------------

///|
/// Return Effect's default `IdGenerator` service (`effect/ai/IdGenerator.defaultIdGenerator`).
///
/// - **Upstream**: `effect/ai/IdGenerator.defaultIdGenerator`
pub fn default_id_generator() -> IdGenerator {
  ffi_ai_module_prop(
    @ffi.js(fn(opts : @ffi.Js) { ffi_id_generator_make(opts) }),
    "effect/ai/IdGenerator",
    "defaultIdGenerator",
  ).cast()
}

// ---- LanguageModel Additions ----------------------------------------------------

///|
/// Response object returned by `LanguageModel.generateText` (`effect/ai/LanguageModel.GenerateTextResponse`).
#external
pub type GenerateTextResponse

///|
/// Construct a `GenerateTextResponse` from response `content` parts.
///
/// - **Upstream**: `effect/ai/LanguageModel.GenerateTextResponse`
pub fn GenerateTextResponse::make(
  content : ArrayView[AnyPart],
) -> GenerateTextResponse {
  let cls = ffi_ai_module_prop(
    @ffi.js(fn(p : @ffi.Js) { ffi_lm_make(p) }),
    "effect/ai/LanguageModel",
    "GenerateTextResponse",
  )
  ffi_lm_make_gen_text_response(cls, FixedArray::from_array(content))
}

///|
/// Return the raw response `content` parts array.
///
/// - **Extension**: MoonBit accessor for `GenerateTextResponse.content`.
pub fn GenerateTextResponse::content(
  self : GenerateTextResponse,
) -> Array[AnyPart] {
  Array::from_fixed_array(ffi_lm_resp_content(@ffi.js(self)))
}

///|
/// Return the concatenated text parts from this `GenerateTextResponse`.
///
/// - **Extension**: MoonBit accessor for `GenerateTextResponse.text`.
pub fn GenerateTextResponse::text(self : GenerateTextResponse) -> String {
  ffi_lm_resp_text(@ffi.js(self))
}

///|
/// Return the concatenated reasoning text, or `None` if absent.
///
/// - **Extension**: MoonBit accessor for `GenerateTextResponse.reasoningText`.
pub fn GenerateTextResponse::reasoning_text(
  self : GenerateTextResponse,
) -> String? {
  ffi_res_reasoning_text(@ffi.js(self))
}

///|
/// Return the finish reason string (defaulting to `"unknown"`).
///
/// - **Extension**: MoonBit accessor for `GenerateTextResponse.finishReason`.
pub fn GenerateTextResponse::finish_reason(
  self : GenerateTextResponse,
) -> String {
  ffi_res_finish_reason(@ffi.js(self))
}

///|
/// Decode this `GenerateTextResponse` into a MoonBit `TextResponse`.
///
/// - **Extension**: MoonBit projection helper for `GenerateTextResponse`.
pub fn GenerateTextResponse::to_text_response(
  self : GenerateTextResponse,
) -> TextResponse {
  decode_text_response(@ffi.js(self))
}

///|
/// Decode this `GenerateTextResponse` into a MoonBit `DetailedTextResponse`.
///
/// - **Extension**: MoonBit projection helper for `GenerateTextResponse`.
pub fn GenerateTextResponse::to_detailed_text_response(
  self : GenerateTextResponse,
) -> DetailedTextResponse {
  decode_detailed_text_response(@ffi.js(self))
}

///|
/// Response object returned by `LanguageModel.generateObject` (`effect/ai/LanguageModel.GenerateObjectResponse`).
#external
pub type GenerateObjectResponse[T]

///|
/// Construct a `GenerateObjectResponse` from a decoded `value` and response `content` parts.
///
/// - **Upstream**: `effect/ai/LanguageModel.GenerateObjectResponse`
pub fn[T] GenerateObjectResponse::make(
  value : T,
  content : ArrayView[AnyPart],
) -> GenerateObjectResponse[T] {
  let cls = ffi_ai_module_prop(
    @ffi.js(fn(p : @ffi.Js) { ffi_lm_make(p) }),
    "effect/ai/LanguageModel",
    "GenerateObjectResponse",
  )
  ffi_lm_make_gen_object_response(
    cls,
    @ffi.js(value),
    FixedArray::from_array(content),
  ).cast()
}

///|
/// Return the decoded structured value carried by this `GenerateObjectResponse`.
///
/// - **Extension**: MoonBit accessor for `GenerateObjectResponse.value`.
pub fn[T] GenerateObjectResponse::value(self : GenerateObjectResponse[T]) -> T {
  ffi_lm_resp_value(@ffi.js(self)).cast()
}

///|
/// Return the concatenated text parts from this `GenerateObjectResponse`.
///
/// - **Extension**: MoonBit accessor for `GenerateObjectResponse.text`.
pub fn[T] GenerateObjectResponse::text(
  self : GenerateObjectResponse[T],
) -> String {
  ffi_lm_resp_text(@ffi.js(self))
}

///|
/// View this `GenerateObjectResponse` as a `GenerateTextResponse`.
///
/// - **Extension**: Upcast helper for `GenerateObjectResponse`.
pub fn[T] GenerateObjectResponse::as_text_response(
  self : GenerateObjectResponse[T],
) -> GenerateTextResponse {
  @ffi.js(self).cast()
}

///|
/// Resolve the structured output object name from an optional override or schema identifier.
///
/// - **Upstream**: `effect/ai/LanguageModel.getObjectName`
pub fn[T, Enc] get_object_name(
  schema : @Schema.Schema[T, Enc],
  object_name? : String,
) -> String {
  let name_js = match object_name {
    Some(n) => @ffi.js(n)
    None => @ffi.ffi_undefined()
  }
  ffi_lm_get_object_name(name_js, @ffi.js(schema))
}

///|
/// Return the optional capability effect indicating whether this `LanguageModel`
/// supports system messages inside conversation history.
///
/// - **Upstream**: `effect/ai/LanguageModel.LanguageModel.supportsSystemMessagesInHistory`
pub fn[E, R] LanguageModel::supports_system_messages_in_history(
  self : LanguageModel,
) -> @Effect.Effect[Bool, E, R]? {
  let raw = ffi_lm_supports_sys_msgs_in_history(self)
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(@Effect.unsafe_from_js(raw))
  }
}

///|
/// Build a deterministic `LanguageModel` layer with optional `supports_system_messages_in_history`.
///
/// - **Extension**: Extended deterministic `LanguageModel` mock layer builder.
pub fn[E, RIn] LanguageModel::mock_layer_with_options(
  on_generate : (Array[String]) -> Array[MockPart],
  on_stream~ : () -> Array[String] = fn() { [] },
  supports_system_messages_in_history? : Bool,
) -> @Effect.Layer[@Effect.Provided[LanguageModel], E, RIn] {
  let sup_js = match supports_system_messages_in_history {
    Some(b) => @ffi.ffi_succeed(@ffi.js(b))
    None => @ffi.ffi_undefined()
  }
  let build : @Effect.Effect[LanguageModel, E, RIn] = @Effect.unsafe_from_js(
    ffi_lm_make(
      ffi_lm_params_with_sys_support(
        fn(opts) {
          @ffi.ffi_suspend(fn() {
            let tools = Array::from_fixed_array(ffi_opts_tool_names(opts))
            let parts = on_generate(tools).map(fn(p) {
              match p {
                Text(t) => ffi_mock_part_text(t)
                ToolCallJson(id~, name~, params_json~) =>
                  ffi_mock_part_tool_call(id, name, params_json)
              }
            })
            @ffi.ffi_succeed(@ffi.js(FixedArray::from_array(parts)))
          })
        },
        fn(_opts) {
          let chunks = on_stream().mapi(fn(i, delta) {
            ffi_mock_stream_delta("s-\{i}", delta)
          })
          chunks.push(ffi_mock_stream_finish("stop"))
          @ffi.ffi_stream_from_array(FixedArray::from_array(chunks))
        },
        sup_js,
      ),
    ),
  )
  @Effect.Layer::effect(build)
}

///|
/// Construct an `AnyPart` response part from `Json` (e.g. for `GenerateTextResponse::make`).
///
/// - **Extension**: JSON constructor for `AnyPart` in `opraying/effect/Ai`.
pub fn AnyPart::from_json(json : Json) -> AnyPart {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// Convert an `AnyPart` response part into `Json`.
///
/// - **Extension**: JSON inspection helper for `AnyPart` in `opraying/effect/Ai`.
pub fn AnyPart::to_json(self : AnyPart) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

// ---- Model (`effect/ai/Model`) --------------------------------------------------

///|
/// A provider-wrapped AI `Layer` carrying `provider` metadata and `capture_requirements`.
#external
pub type Model[Provides, Requires]

///|
/// Wrap `layer` with `provider` and `model_name` metadata (`Model.make`).
///
/// - **Extension**: Typed `Model[Provides, Requires]` constructor wrapping `effect/ai/Model.make` in `opraying/effect/Ai`.
pub fn[Provides, Requires] Model::make(
  provider : String,
  model_name : String,
  layer : @Effect.Layer[Provides, @Effect.NoError, Requires],
) -> Model[Provides, Requires] {
  ffi_ai_model_make(@ffi.js(provider).cast(), model_name, @ffi.js(layer)).cast()
}

///|
/// Return the provider identifier attached to this `Model`.
///
/// - **Upstream**: `effect/ai/Model.Model.provider`
pub fn[Provides, Requires] Model::provider(
  self : Model[Provides, Requires],
) -> String {
  ffi_model_provider(@ffi.js(self))
}

///|
/// Capture `Requires` from the current Effect context and return a self-contained `Layer`.
///
/// - **Upstream**: `effect/ai/Model.Model.captureRequirements`
pub fn[Provides, Requires, E] Model::capture_requirements(
  self : Model[Provides, Requires],
) -> @Effect.Effect[
  @Effect.Layer[Provides, @Effect.NoError, @Effect.NoEnv],
  E,
  Requires,
] {
  @Effect.unsafe_from_js(ffi_model_capture_requirements(@ffi.js(self)))
}

///|
/// View this `Model` as a `@Effect.Layer`.
///
/// - **Extension**: Zero-cost cast helper exposing `Model` as a `Layer`.
pub fn[Provides, Requires] Model::as_layer(
  self : Model[Provides, Requires],
) -> @Effect.Layer[Provides, @Effect.NoError, Requires] {
  @ffi.js(self).cast()
}

///|
/// Construct a `Provider` handle from its string identifier.
///
/// - **Extension**: String constructor for opaque `Provider` handle.
pub fn Provider::from_string(name : String) -> Provider {
  @ffi.js(name).cast()
}

// ---- Prompt Additions & Schemas -------------------------------------------------

///|
/// Return the `Message` array held by this `Prompt`.
///
/// - **Upstream**: `effect/ai/Prompt.Prompt.content`
pub fn Prompt::content(self : Prompt) -> Array[Message] {
  Array::from_fixed_array(ffi_prompt_content(self))
}

///|
/// Return the role string (`"system"`, `"user"`, `"assistant"`, `"tool"`) of this `Message`.
///
/// - **Extension**: MoonBit accessor for `Prompt.Message.role`.
pub fn Message::role(self : Message) -> String {
  @ffi.ffi_get(@ffi.js(self), "role").cast()
}

///|
/// Convert a `Message` into `Json` for inspection.
///
/// - **Extension**: JSON inspection helper for `Message` in `opraying/effect/Ai`.
pub fn Message::to_json(self : Message) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
fn prompt_schema_export(
  name : String,
) -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  @Schema.unsafe_from_js(
    ffi_ai_module_prop(
      @ffi.js(fn(i : @ffi.Js) { ffi_prompt_make(i) }),
      "effect/ai/Prompt",
      name,
    ),
  )
}

///|
/// Return the `TextPart` schema (`effect/ai/Prompt.TextPart`).
///
/// - **Upstream**: `effect/ai/Prompt.TextPart`
pub fn prompt_text_part_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  prompt_schema_export("TextPart")
}

///|
/// Return the `UserMessagePart` union schema (`effect/ai/Prompt.UserMessagePart`).
///
/// - **Upstream**: `effect/ai/Prompt.UserMessagePart`
pub fn prompt_user_message_part_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  prompt_schema_export("UserMessagePart")
}

///|
/// Return the `AssistantMessagePart` union schema (`effect/ai/Prompt.AssistantMessagePart`).
///
/// - **Upstream**: `effect/ai/Prompt.AssistantMessagePart`
pub fn prompt_assistant_message_part_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  prompt_schema_export("AssistantMessagePart")
}

///|
/// Return the `ToolMessagePart` union schema (`effect/ai/Prompt.ToolMessagePart`).
///
/// - **Upstream**: `effect/ai/Prompt.ToolMessagePart`
pub fn prompt_tool_message_part_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  prompt_schema_export("ToolMessagePart")
}

///|
/// Return the `Part` union schema (`effect/ai/Prompt.Part`).
///
/// - **Upstream**: `effect/ai/Prompt.Part`
pub fn prompt_part_schema() -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  prompt_schema_export("Part")
}

///|
/// Return the `SystemMessage` schema (`effect/ai/Prompt.SystemMessage`).
///
/// - **Upstream**: `effect/ai/Prompt.SystemMessage`
pub fn prompt_system_message_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  prompt_schema_export("SystemMessage")
}

///|
/// Return the `UserMessage` schema (`effect/ai/Prompt.UserMessage`).
///
/// - **Upstream**: `effect/ai/Prompt.UserMessage`
pub fn prompt_user_message_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  prompt_schema_export("UserMessage")
}

///|
/// Return the `AssistantMessage` schema (`effect/ai/Prompt.AssistantMessage`).
///
/// - **Upstream**: `effect/ai/Prompt.AssistantMessage`
pub fn prompt_assistant_message_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  prompt_schema_export("AssistantMessage")
}

///|
/// Return the `ContentFromString` schema (`effect/ai/Prompt.ContentFromString`).
///
/// - **Upstream**: `effect/ai/Prompt.ContentFromString`
pub fn prompt_content_from_string_schema() -> @Schema.Schema[
  @Schema.Unknown,
  String,
] {
  @Schema.unsafe_from_js(
    ffi_ai_module_prop(
      @ffi.js(fn(i : @ffi.Js) { ffi_prompt_make(i) }),
      "effect/ai/Prompt",
      "ContentFromString",
    ),
  )
}

///|
/// Return the `ProviderOptions` record schema (`effect/ai/Prompt.ProviderOptions`).
///
/// - **Upstream**: `effect/ai/Prompt.ProviderOptions`
pub fn prompt_provider_options_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  prompt_schema_export("ProviderOptions")
}

// ---- Tool & Toolkit Additions ---------------------------------------------------

///|
/// Type-erased handle for any `Tool` (user-defined, dynamic, or provider-defined).
#external
pub type AnyTool

///|
/// Upcast a typed `Tool` to `AnyTool`.
///
/// - **Extension**: Zero-cost upcast helper for heterogeneous tool collections.
pub fn[P, O, E] Tool::as_any(self : Tool[P, O, E]) -> AnyTool {
  @ffi.js(self).cast()
}

///|
/// Upcast a `Dynamic` tool to `AnyTool`.
///
/// - **Extension**: Zero-cost upcast helper for dynamic tools.
pub fn Dynamic::as_any(self : Dynamic) -> AnyTool {
  @ffi.js(self).cast()
}

///|
/// Return the name of this `AnyTool`.
///
/// - **Extension**: MoonBit accessor for `AnyTool.name`.
pub fn AnyTool::name(self : AnyTool) -> String {
  @ffi.ffi_get(@ffi.js(self), "name").cast()
}

///|
/// Return the identifier of this `AnyTool`.
///
/// - **Extension**: MoonBit accessor for `AnyTool.id`.
pub fn AnyTool::id(self : AnyTool) -> String {
  ffi_tool_id(@ffi.js(self))
}

///|
/// Construct a `ToolOptionsHandle` from `Json`.
///
/// - **Extension**: JSON constructor for opaque `ToolOptionsHandle`.
pub fn ToolOptionsHandle::from_json(json : Json) -> ToolOptionsHandle {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// Instantiate a provider-defined tool from a `ToolProviderDefinedOut` factory
/// with JSON-encoded provider arguments.
///
/// - **Extension**: Invoker helper for `tool_provider_defined` factories.
pub fn ToolProviderDefinedOut::call_with_json(
  self : ToolProviderDefinedOut,
  args : Json,
) -> AnyTool {
  ffi_call_provider_defined_factory(self, @ffi.ffi_json_to_js(args))
}

///|
/// Construct a `ToolModelOutputPart` from `Json`.
///
/// - **Extension**: JSON constructor for `ToolModelOutputPart`.
pub fn ToolModelOutputPart::from_json(json : Json) -> ToolModelOutputPart {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// Convert a `ToolModelOutputPart` to `Json`.
///
/// - **Extension**: JSON inspection helper for `ToolModelOutputPart`.
pub fn ToolModelOutputPart::to_json(self : ToolModelOutputPart) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
/// Return the `EmptyParams` schema used for parameterless tools (`effect/ai/Tool.EmptyParams`).
///
/// - **Upstream**: `effect/ai/Tool.EmptyParams`
pub fn tool_empty_params() -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  @Schema.unsafe_from_js(
    ffi_ai_module_prop(
      @ffi.js(fn(n : String, o : @ffi.Js) { ffi_tool_make(n, o) }),
      "effect/ai/Tool",
      "EmptyParams",
    ),
  )
}

///|
/// Return the `ExecutionFailure` schema (`effect/ai/Tool.ExecutionFailure`).
///
/// - **Upstream**: `effect/ai/Tool.ExecutionFailure`
pub fn tool_execution_failure_schema() -> @Schema.Schema[
  @Schema.Unknown,
  @Schema.Unknown,
] {
  @Schema.unsafe_from_js(
    ffi_ai_module_prop(
      @ffi.js(fn(n : String, o : @ffi.Js) { ffi_tool_make(n, o) }),
      "effect/ai/Tool",
      "ExecutionFailure",
    ),
  )
}

///|
/// Bidirectional mapper between user-facing and provider-facing tool names (`effect/ai/Tool.NameMapper`).
#external
pub type NameMapper

///|
/// Construct a `NameMapper` over `tools`.
///
/// - **Upstream**: `effect/ai/Tool.NameMapper`
pub fn NameMapper::make(tools : ArrayView[AnyTool]) -> NameMapper {
  let cls = ffi_ai_module_prop(
    @ffi.js(fn(n : String, o : @ffi.Js) { ffi_tool_make(n, o) }),
    "effect/ai/Tool",
    "NameMapper",
  )
  ffi_tool_name_mapper_new(cls, FixedArray::from_array(tools))
}

///|
/// Return the user-specified tool names registered in this `NameMapper`.
///
/// - **Extension**: MoonBit accessor for `NameMapper.customNames`.
pub fn NameMapper::custom_names(self : NameMapper) -> Array[String] {
  Array::from_fixed_array(ffi_name_mapper_custom_names(self))
}

///|
/// Return the provider-specified tool names registered in this `NameMapper`.
///
/// - **Extension**: MoonBit accessor for `NameMapper.providerNames`.
pub fn NameMapper::provider_names(self : NameMapper) -> Array[String] {
  Array::from_fixed_array(ffi_name_mapper_provider_names(self))
}

///|
/// Map a provider tool name back to its user-specified tool name.
///
/// - **Extension**: MoonBit accessor for `NameMapper.getCustomName`.
pub fn NameMapper::get_custom_name(
  self : NameMapper,
  provider_name : String,
) -> String {
  ffi_name_mapper_get_custom_name(self, provider_name)
}

///|
/// Map a user-specified tool name to its provider tool name.
///
/// - **Extension**: MoonBit accessor for `NameMapper.getProviderName`.
pub fn NameMapper::get_provider_name(
  self : NameMapper,
  custom_name : String,
) -> String {
  ffi_name_mapper_get_provider_name(self, custom_name)
}

///|
/// Return the `Context` of annotations attached to this `Tool`.
///
/// - **Upstream**: `effect/ai/Tool.Tool.annotations`
pub fn[P, O, E] Tool::annotations(self : Tool[P, O, E]) -> @Effect.Context {
  ffi_tool_annotations(@ffi.js(self))
}

///|
/// Return the optional execution mode (`"server"` or `"client"`) of this `Tool`.
///
/// - **Upstream**: `effect/ai/Tool.Tool.execution`
pub fn[P, O, E] Tool::execution(self : Tool[P, O, E]) -> String? {
  let raw = ffi_tool_execution(@ffi.js(self))
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
/// Return the optional `toModelOutput` mapper attached to this `Tool`.
///
/// - **Upstream**: `effect/ai/Tool.Tool.toModelOutput`
pub fn[P, O, E] Tool::to_model_output(
  self : Tool[P, O, E],
) -> ((O) -> Array[ToolModelOutputPart])? {
  let raw = ffi_tool_to_model_output(@ffi.js(self))
  if @ffi.ffi_is_nullish(raw) {
    None
  } else {
    Some(fn(result : O) {
      Array::from_fixed_array(ffi_call_to_model_output(raw, @ffi.js(result)))
    })
  }
}

///|
/// Construct a `Tool` with a custom `to_model_output` formatter.
///
/// - **Extension**: Extended `Tool::make` constructor supporting `toModelOutput`.
pub fn[Params, PEnc, Out, SEnc] Tool::make_with_model_output(
  name : String,
  description~ : String,
  parameters~ : @Schema.Schema[Params, PEnc],
  success~ : @Schema.Schema[Out, SEnc],
  to_model_output~ : (Out) -> Array[ToolModelOutputPart],
) -> Tool[Params, Out, @Effect.NoError] {
  ffi_tool_make(
    name,
    ffi_tool_opts_with_model_output(
      description,
      @ffi.js(parameters),
      @ffi.js(success),
      fn(raw) { FixedArray::from_array(to_model_output(raw.cast())) },
    ),
  ).cast()
}

///|
/// Add a request-level dependency key to this `Tool`.
///
/// - **Upstream**: `effect/ai/Tool.Tool.addDependency`
pub fn[P, O, E] Tool::add_dependency(
  self : Tool[P, O, E],
  tag : @Effect.Key,
) -> Tool[P, O, E] {
  ffi_tool_add_dependency(@ffi.js(self), tag).cast()
}

///|
/// Attach an annotation keyed by `tag` with `value` to a clone of this `Tool`.
///
/// - **Upstream**: `effect/ai/Tool.Tool.annotate`
pub fn[P, O, E, S] Tool::annotate(
  self : Tool[P, O, E],
  tag : @Effect.Key,
  value : S,
) -> Tool[P, O, E] {
  ffi_tool_annotate(@ffi.js(self), tag, @ffi.js(value)).cast()
}

///|
/// Merge a `Context` of annotations onto a clone of this `Tool`.
///
/// - **Upstream**: `effect/ai/Tool.Tool.annotateMerge`
pub fn[P, O, E] Tool::annotate_merge(
  self : Tool[P, O, E],
  context : @Effect.Context,
) -> Tool[P, O, E] {
  ffi_tool_annotate_merge(@ffi.js(self), context).cast()
}

///|
/// Replace the parameters `Schema` on a clone of this `Tool`.
///
/// - **Upstream**: `effect/ai/Tool.Tool.setParameters`
pub fn[P, O, E, P2, P2Enc] Tool::set_parameters(
  self : Tool[P, O, E],
  schema : @Schema.Schema[P2, P2Enc],
) -> Tool[P2, O, E] {
  ffi_tool_set_parameters(@ffi.js(self), @ffi.js(schema)).cast()
}

///|
/// Replace the success `Schema` on a clone of this `Tool` (clearing `toModelOutput`).
///
/// - **Upstream**: `effect/ai/Tool.Tool.setSuccess`
pub fn[P, O, E, O2, O2Enc] Tool::set_success(
  self : Tool[P, O, E],
  schema : @Schema.Schema[O2, O2Enc],
) -> Tool[P, O2, E] {
  ffi_tool_set_success(@ffi.js(self), @ffi.js(schema)).cast()
}

///|
/// Replace the failure `Schema` on a clone of this `Tool`.
///
/// - **Upstream**: `effect/ai/Tool.Tool.setFailure`
pub fn[P, O, E, E2 : Error, E2Enc] Tool::set_failure(
  self : Tool[P, O, E],
  schema : @Schema.Schema[E2, E2Enc],
) -> Tool[P, O, E2] {
  let _err_witness : (@Effect.Effect[Unit, E2, @Effect.NoEnv]) -> @Effect.Effect[
    Unit,
    Error,
    @Effect.NoEnv,
  ] = @Effect.Effect::widen
  ignore(_err_witness)
  ffi_tool_set_failure(@ffi.js(self), @ffi.js(schema)).cast()
}

///|
/// Set whether this `Tool` requires caller approval before execution.
///
/// - **Upstream**: `effect/ai/Tool.Tool.setNeedsApproval`
pub fn[P, O, E] Tool::set_needs_approval(
  self : Tool[P, O, E],
  needs_approval : Bool,
) -> Tool[P, O, E] {
  ffi_tool_set_needs_approval(@ffi.js(self), @ffi.js(needs_approval)).cast()
}

///|
/// Set a dynamic approval predicate `(Params) -> Bool` on a clone of this `Tool`.
///
/// - **Extension**: Functional overload of `Tool.setNeedsApproval`.
pub fn[P, O, E] Tool::set_needs_approval_fn(
  self : Tool[P, O, E],
  pred : (P) -> Bool,
) -> Tool[P, O, E] {
  ffi_tool_set_needs_approval_fn(@ffi.js(self), fn(raw) { pred(raw.cast()) }).cast()
}

///|
/// Stringify JSON tool call arguments safely (`Toolkit.stringifyToolArguments`).
///
/// - **Upstream**: `effect/ai/Toolkit.stringifyToolArguments`
pub fn toolkit_stringify_tool_arguments(params : Json) -> String {
  ffi_toolkit_stringify_tool_arguments(@ffi.ffi_json_to_js(params))
}

///|
/// Stringify a raw JS `Unknown` tool call arguments value safely (`Toolkit.stringifyToolArguments`).
///
/// - **Extension**: Raw JS value variant of `Toolkit.stringifyToolArguments`.
pub fn toolkit_stringify_tool_arguments_unknown(
  params : @Schema.Unknown,
) -> String {
  ffi_toolkit_stringify_tool_arguments(@ffi.js(params))
}

///|
/// Return a `Map` from tool name to `AnyTool` for all tools registered in this `Toolkit`.
///
/// - **Upstream**: `effect/ai/Toolkit.Toolkit.tools`
pub fn Toolkit::tools(self : Toolkit) -> Map[String, AnyTool] {
  @ffi.ffi_record_to_map(ffi_toolkit_tools(self), fn(v) { v.cast() })
}

///|
/// Validate/pass through tool handlers for this `Toolkit` (`toolkit.of`).
///
/// - **Upstream**: `effect/ai/Toolkit.Toolkit.of`
pub fn Toolkit::of(
  self : Toolkit,
  handlers : ArrayView[ToolHandler],
) -> Array[ToolHandler] {
  let pairs = FixedArray::makei(handlers.length(), fn(i) {
    @ffi.ffi_pair(@ffi.js(handlers[i].tool_name), handlers[i].fn_js)
  })
  ignore(ffi_toolkit_of(self, pairs))
  handlers.to_owned()
}

///|
/// Build an `Effect` producing a `Context` containing handlers for every tool in `self`
/// (`toolkit.toHandlers`). Fails fast if any tool in `self` is missing from `handlers`.
///
/// - **Upstream**: `effect/ai/Toolkit.Toolkit.toHandlers`
pub fn[E, R] Toolkit::to_handlers(
  self : Toolkit,
  handlers : ArrayView[ToolHandler],
) -> @Effect.Effect[@Effect.Context, E, R] {
  let names = Array::makei(handlers.length(), fn(i) { handlers[i].tool_name })
  validate_toolkit_handlers(self, names)
  let pairs = FixedArray::makei(handlers.length(), fn(i) {
    @ffi.ffi_pair(@ffi.js(handlers[i].tool_name), handlers[i].fn_js)
  })
  @Effect.unsafe_from_js(ffi_toolkit_to_handlers(self, pairs))
}

///|
/// Build a service-ful `Effect` producing a `Context` containing handlers for `self`
/// (`toolkit.toHandlers`), capturing required services from `R`.
///
/// - **Extension**: Service-ful variant of `Toolkit::to_handlers`.
pub fn[E, R] Toolkit::to_handlers_in(
  self : Toolkit,
  handlers : ArrayView[ToolHandlerIn[R]],
) -> @Effect.Effect[@Effect.Context, E, R] {
  let names = Array::makei(handlers.length(), fn(i) { handlers[i].tool_name })
  validate_toolkit_handlers(self, names)
  let pairs = FixedArray::makei(handlers.length(), fn(i) {
    @ffi.ffi_pair(@ffi.js(handlers[i].tool_name), handlers[i].fn_js)
  })
  @Effect.unsafe_from_js(ffi_toolkit_to_handlers(self, pairs))
}

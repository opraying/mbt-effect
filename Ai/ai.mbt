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
pub fn[Params, PEnc, Out, SEnc, Err, EEnc] Tool::make_fallible(
  name : String,
  description~ : String,
  parameters~ : @Schema.Schema[Params, PEnc],
  success~ : @Schema.Schema[Out, SEnc],
  failure~ : @Schema.Schema[Err, EEnc],
) -> Tool[Params, Out, Err] {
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
/// Build a `Layer` implementing the tools in `self` (`toolkit.toLayer`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Ai`.
pub fn[E, RIn] Toolkit::to_layer(
  self : Toolkit,
  handlers : Array[ToolHandler],
) -> @Effect.Layer[@Effect.Provided[ToolHandlers], E, RIn] {
  let pairs = handlers.map(fn(h) {
    @ffi.ffi_pair(@ffi.js(h.tool_name), h.fn_js)
  })
  @Effect.unsafe_layer_from_js(
    ffi_toolkit_to_layer(@ffi.js(self), FixedArray::from_array(pairs)),
  )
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
      let kind : String = @ffi.ffi_get(part, "type").cast()
      let chunk : StreamChunk = match kind {
        "text-delta" => TextDelta(@ffi.ffi_get(part, "delta").cast())
        "tool-call" =>
          ToolCall(
            id=@ffi.ffi_get(part, "id").cast(),
            name=@ffi.ffi_get(part, "name").cast(),
          )
        "finish" => Finish(@ffi.ffi_get(part, "reason").cast())
        other => Other(other)
      }
      @ffi.js(chunk)
    }),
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
      let kind : String = @ffi.ffi_get(part, "type").cast()
      let chunk : StreamChunk = match kind {
        "text-delta" => TextDelta(@ffi.ffi_get(part, "delta").cast())
        "tool-call" =>
          ToolCall(
            id=@ffi.ffi_get(part, "id").cast(),
            name=@ffi.ffi_get(part, "name").cast(),
          )
        "finish" => Finish(@ffi.ffi_get(part, "reason").cast())
        other => Other(other)
      }
      @ffi.js(chunk)
    }),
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
  texts : Array[String],
) -> @Effect.Effect[(Array[Array[Double]], Int32?), AiError, R] {
  @Effect.gen(g => {
    let m = embedding_model().bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        @ffi.ffi_map_error(
          ffi_emb_embed_many(@ffi.js(m), FixedArray::from_array(texts)),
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

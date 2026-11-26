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
extern "js" fn ffi_opts_ag_ui_run(
  thread_id : @ffi.Js,
  run_id : @ffi.Js,
) -> @ffi.Js =
  #| (threadId, runId) => {
  #|   const _o = {};
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   if (runId !== undefined) _o["runId"] = runId;
  #|   return _o;
  #| }

///|
#module("effect/ai/AgUi")
extern "js" fn ffi_ag_ui_with_run_lifecycle(
  run : @ffi.Js,
) -> AgUiWithRunLifecycleOut = "withRunLifecycle"

///|
#module("effect/ai/AgUiServer")
extern "js" fn ffi_ag_ui_server_endpoint(
  name : String,
  path : @ffi.Js,
) -> HttpApiEndpoint = "endpoint"

///|
#module("effect/ai/AgUiServer")
extern "js" fn ffi_ag_ui_server_handler(run : @ffi.Js) -> AgUiServerHandlerOut = "handler"

///|
#module("effect/ai/AgUiServer")
extern "js" fn ffi_ag_ui_server_layer_http(
  options : AgUiServerOptionsHandle,
) -> @ffi.Js = "layerHttp"

///|
#module("effect/ai/AgUiServer")
extern "js" fn ffi_ag_ui_server_agent_handler(agent : Agent) -> @ffi.Js = "agentHandler"

///|
extern "js" fn ffi_opts_ag_ui_server_options(
  toolkit : @ffi.Js,
  system : @ffi.Js,
  max_steps : @ffi.Js,
) -> @ffi.Js =
  #| (toolkit, system, maxSteps) => {
  #|   const _o = {};
  #|   if (toolkit !== undefined) _o["toolkit"] = toolkit;
  #|   if (system !== undefined) _o["system"] = system;
  #|   if (maxSteps !== undefined) _o["maxSteps"] = maxSteps;
  #|   return _o;
  #| }

///|
#module("effect/ai/AgUiServer")
extern "js" fn ffi_ag_ui_server_agent(options : @ffi.Js) -> Agent = "agent"

///|
#module("effect/ai/Chat")
extern "js" fn ffi_chat_from_export(data : @ffi.Js) -> @ffi.Js = "fromExport"

///|
extern "js" fn ffi_opts_ai_persistence_options(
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
fn _gen_try_decode_union_none(_raw : @Effect.RawError) -> Error? {
  None
}

///|
extern "js" fn ffi_svc_ai_persistence_get_or_create(
  self_ : AiPersistence,
  chat_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, chatId, options) => self_.getOrCreate(chatId, options)

///|
fn _gen_try_decode_union_86aa20c5(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "AiError" => {
      let _e : Error = AiError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_chat_options(store_id : @ffi.Js) -> @ffi.Js =
  #| (storeId) => {
  #|   const _o = {};
  #|   if (storeId !== undefined) _o["storeId"] = storeId;
  #|   return _o;
  #| }

///|
#module("effect/ai/Chat")
extern "js" fn ffi_chat_make_persisted(options : @ffi.Js) -> @ffi.Js = "makePersisted"

///|
#module("effect/ai/Chat")
extern "js" fn ffi_chat_layer_persisted(options : @ffi.Js) -> @ffi.Js = "layerPersisted"

///|
extern "js" fn ffi_svc_decision_model_decide(
  self_ : DecisionModel,
  definition : Definition,
  options : DecideOptions,
) -> @ffi.Js =
  #| (self_, definition, options) => self_.decide(definition, options)

///|
extern "js" fn ffi_svc_decision_model_decide_settled(
  self_ : DecisionModel,
  definition : Definition,
  options : DecideOptions,
) -> @ffi.Js =
  #| (self_, definition, options) => self_.decideSettled(definition, options)

///|
#module("effect/ai/DecisionModel")
extern "js" fn ffi_decision_model_make(params : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/ai/DecisionModel")
extern "js" fn ffi_decision_model_decide(
  definition : Definition,
  options : DecideOptions,
) -> @ffi.Js = "decide"

///|
#module("effect/ai/DecisionModel")
extern "js" fn ffi_decision_model_decide_settled(
  definition : Definition,
  options : DecideOptions,
) -> @ffi.Js = "decideSettled"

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
  schema : @ffi.Js,
) -> LanguageModelDefaultCodecTransformerOut = "defaultCodecTransformer"

///|
#module("effect/ai/Model")
extern "js" fn ffi_model_make(
  provider : Provider,
  model_name : String,
  layer : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_is_part(u : @ffi.Js) -> Bool = "isPart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_make_part(
  type_ : String,
  params : @ffi.Js,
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
extern "js" fn ffi_prompt_tool_model_output_to_text(parts : @ffi.Js) -> String = "toolModelOutputToText"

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
  role : String,
  params : @ffi.Js,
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
extern "js" fn ffi_prompt_from_messages(messages : @ffi.Js) -> Prompt = "fromMessages"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_from_response_parts(parts : @ffi.Js) -> Prompt = "fromResponseParts"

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
  span : @ffi.Js,
  options : GenAITelemetryAttributeOptions,
) -> Unit = "addGenAIAnnotations"

///|
extern "js" fn ffi_svc_tokenizer_tokenize(
  self_ : Tokenizer,
  input : Prompt,
) -> @ffi.Js =
  #| (self_, input) => self_.tokenize(input)

///|
extern "js" fn ffi_svc_tokenizer_truncate(
  self_ : Tokenizer,
  input : Prompt,
  tokens : Double,
) -> @ffi.Js =
  #| (self_, input, tokens) => self_.truncate(input, tokens)

///|
extern "js" fn ffi_opts_tokenizer_options(
  tokenize : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (tokenize) => {
  #|   const _o = {};
  #|   if (tokenize !== undefined) _o["tokenize"] = tokenize;
  #|   return _o;
  #| }

///|
#module("effect/ai/Tokenizer")
extern "js" fn ffi_tokenizer_make(options : @ffi.Js) -> Service = "make"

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
extern "js" fn ffi_tool_dynamic(
  name : String,
  options : ToolOptionsHandle,
) -> Dynamic = "dynamic"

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
#module("effect/ai/Tool")
extern "js" fn ffi_tool_get_strict_mode(tool : @ffi.Js) -> @ffi.Js = "getStrictMode"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_unsafe_secure_json_parse(text : String) -> @ffi.Js = "unsafeSecureJsonParse"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_failure_result_schema(tool : @ffi.Js) -> Union = "failureResultSchema"

///|
#module("effect/ai/WorkloadIdentity")
extern "js" fn ffi_workload_identity_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_get_decide_response_id(self_ : DecideResponse) -> @ffi.Js =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_decide_response_model_id(
  self_ : DecideResponse,
) -> @ffi.Js =
  #| (self_) => self_.modelId

///|
extern "js" fn ffi_get_decide_settled_response_id(
  self_ : DecideSettledResponse,
) -> @ffi.Js =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_decide_settled_response_model_id(
  self_ : DecideSettledResponse,
) -> @ffi.Js =
  #| (self_) => self_.modelId

///|
extern "js" fn ffi_get_file_part_media_type(self_ : FilePart) -> String =
  #| (self_) => self_.mediaType

///|
extern "js" fn ffi_get_file_part_file_name(self_ : FilePart) -> @ffi.Js =
  #| (self_) => self_.fileName

///|
extern "js" fn ffi_get_file_part_type_(self_ : FilePart) -> String =
  #| (self_) => self_.type

///|
extern "js" fn ffi_get_language_model_default_codec_transformer_out_codec(
  self_ : LanguageModelDefaultCodecTransformerOut,
) -> @ffi.Js =
  #| (self_) => self_.codec

///|
extern "js" fn ffi_get_language_model_default_codec_transformer_out_json_schema(
  self_ : LanguageModelDefaultCodecTransformerOut,
) -> JsonSchema =
  #| (self_) => self_.jsonSchema

///|
extern "js" fn ffi_get_reasoning_part_text(self_ : ReasoningPart) -> String =
  #| (self_) => self_.text

///|
extern "js" fn ffi_get_reasoning_part_type_(self_ : ReasoningPart) -> String =
  #| (self_) => self_.type

///|
extern "js" fn ffi_get_tool_approval_request_part_approval_id(
  self_ : ToolApprovalRequestPart,
) -> String =
  #| (self_) => self_.approvalId

///|
extern "js" fn ffi_get_tool_approval_request_part_tool_call_id(
  self_ : ToolApprovalRequestPart,
) -> String =
  #| (self_) => self_.toolCallId

///|
extern "js" fn ffi_get_tool_approval_request_part_type_(
  self_ : ToolApprovalRequestPart,
) -> String =
  #| (self_) => self_.type

///|
extern "js" fn ffi_get_tool_approval_response_part_approval_id(
  self_ : ToolApprovalResponsePart,
) -> String =
  #| (self_) => self_.approvalId

///|
extern "js" fn ffi_get_tool_approval_response_part_approved(
  self_ : ToolApprovalResponsePart,
) -> @ffi.Js =
  #| (self_) => self_.approved

///|
extern "js" fn ffi_get_tool_approval_response_part_reason(
  self_ : ToolApprovalResponsePart,
) -> @ffi.Js =
  #| (self_) => self_.reason

///|
extern "js" fn ffi_get_tool_approval_response_part_type_(
  self_ : ToolApprovalResponsePart,
) -> String =
  #| (self_) => self_.type

///|
extern "js" fn ffi_get_tool_call_part_id(self_ : ToolCallPart) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_tool_call_part_name(self_ : ToolCallPart) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_tool_call_part_provider_executed(
  self_ : ToolCallPart,
) -> @ffi.Js =
  #| (self_) => self_.providerExecuted

///|
extern "js" fn ffi_get_tool_call_part_type_(self_ : ToolCallPart) -> String =
  #| (self_) => self_.type

///|
extern "js" fn ffi_get_tool_message_role(self_ : ToolMessage) -> String =
  #| (self_) => self_.role

///|
extern "js" fn ffi_get_tool_result_part_id(self_ : ToolResultPart) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_tool_result_part_name(self_ : ToolResultPart) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_tool_result_part_is_failure(
  self_ : ToolResultPart,
) -> @ffi.Js =
  #| (self_) => self_.isFailure

///|
extern "js" fn ffi_get_tool_result_part_model_output(
  self_ : ToolResultPart,
) -> @ffi.Js =
  #| (self_) => self_.modelOutput

///|
extern "js" fn ffi_get_tool_result_part_provider_executed(
  self_ : ToolResultPart,
) -> @ffi.Js =
  #| (self_) => self_.providerExecuted

///|
extern "js" fn ffi_get_tool_result_part_type_(self_ : ToolResultPart) -> String =
  #| (self_) => self_.type

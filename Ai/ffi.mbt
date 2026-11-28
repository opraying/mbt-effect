///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_make(input : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_system_msg(options : @ffi.Js) -> @ffi.Js = "systemMessage"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_user_msg(options : @ffi.Js) -> @ffi.Js = "userMessage"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_assistant_msg(options : @ffi.Js) -> @ffi.Js = "assistantMessage"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_text_part(options : @ffi.Js) -> @ffi.Js = "textPart"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_concat(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "concat"

///|
#module("effect/ai/Prompt")
extern "js" fn ffi_prompt_set_system(
  self_ : @ffi.Js,
  content : String,
) -> @ffi.Js = "setSystem"

///|
#module("effect/ai/Tool")
extern "js" fn ffi_tool_make(name : String, options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/ai/Toolkit")
extern "js" fn ffi_toolkit_make_empty() -> @ffi.Js = "make"

///|
#module("effect/ai/Toolkit")
extern "js" fn ffi_toolkit_make(tool : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/ai/Toolkit")
extern "js" fn ffi_toolkit_merge(a : @ffi.Js, b : @ffi.Js) -> @ffi.Js = "merge"

///|
#module("effect/ai/LanguageModel")
extern "js" fn ffi_lm_make(params : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/ai/LanguageModel")
extern "js" fn ffi_lm_generate_text(options : @ffi.Js) -> @ffi.Js = "generateText"

///|
#module("effect/ai/LanguageModel")
extern "js" fn ffi_lm_generate_object(options : @ffi.Js) -> @ffi.Js = "generateObject"

///|
#module("effect/ai/LanguageModel")
extern "js" fn ffi_lm_stream_text(options : @ffi.Js) -> @ffi.Js = "streamText"

///|
extern "js" fn ffi_sys_msg_opts(content : String) -> @ffi.Js =
  #| (content) => ({ content })

///|
extern "js" fn ffi_parts_msg_opts(part : @ffi.Js) -> @ffi.Js =
  #| (part) => ({ content: [part] })

///|
extern "js" fn ffi_text_part_opts(text : String) -> @ffi.Js =
  #| (text) => ({ text })

///|
extern "js" fn ffi_single_msg_arr(msg : @ffi.Js) -> @ffi.Js =
  #| (msg) => [msg]

///|
extern "js" fn ffi_tool_opts(
  description : String,
  parameters : @ffi.Js,
  success : @ffi.Js,
  failure : @ffi.Js,
) -> @ffi.Js =
  #| (description, parameters, success, failure) => {
  #|   const opts = { description, parameters, success };
  #|   if (failure !== undefined) opts.failure = failure;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_toolkit_to_layer(
  toolkit : @ffi.Js,
  pairs : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (toolkit, pairs) => toolkit.toLayer(Object.fromEntries(pairs))

///|
extern "js" fn ffi_toolkit_tool_names(toolkit : @ffi.Js) -> FixedArray[String] =
  #| (toolkit) => Object.keys((toolkit && toolkit.tools) || {})

///|
extern "js" fn ffi_gen_text_opts(
  prompt : @ffi.Js,
  toolkit : @ffi.Js,
  tool_choice : String?,
) -> @ffi.Js =
  #| (prompt, toolkit, toolChoice) => {
  #|   const opts = { prompt };
  #|   if (toolkit !== undefined) opts.toolkit = toolkit;
  #|   if (toolChoice !== undefined) opts.toolChoice = toolChoice;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_gen_obj_opts(
  prompt : @ffi.Js,
  schema : @ffi.Js,
  object_name : String?,
) -> @ffi.Js =
  #| (prompt, schema, objectName) => {
  #|   const opts = { prompt, schema };
  #|   if (objectName !== undefined) opts.objectName = objectName;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_ai_err_reason_tag(e : @ffi.Js) -> String =
  #| (e) => (e && e.reason && typeof e.reason._tag === "string") ? e.reason._tag : (e && typeof e._tag === "string") ? e._tag : "Unknown"

///|
extern "js" fn ffi_res_tool_calls(
  res : @ffi.Js,
) -> FixedArray[FixedArray[String]] =
  #| (res) => (res.toolCalls ?? []).map((c) => [String(c.id), String(c.name)])

///|
extern "js" fn ffi_res_finish_reason(res : @ffi.Js) -> String =
  #| (res) => typeof res.finishReason === "string" ? res.finishReason : "unknown"

///|
extern "js" fn ffi_mock_lm_params(
  on_gen : (@ffi.Js) -> @ffi.Js,
  on_stream : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (generateText, streamText) => ({ generateText, streamText })

///|
extern "js" fn ffi_mock_part_text(text : String) -> @ffi.Js =
  #| (text) => ({ type: "text", text })

///|
extern "js" fn ffi_mock_part_tool_call(
  id : String,
  name : String,
  params_json : String,
) -> @ffi.Js =
  #| (id, name, paramsJson) => ({ type: "tool-call", id, name, params: JSON.parse(paramsJson), providerExecuted: false })

///|
extern "js" fn ffi_mock_stream_delta(id : String, delta : String) -> @ffi.Js =
  #| (id, delta) => ({ type: "text-delta", id, delta })

///|
extern "js" fn ffi_mock_stream_finish(reason : String) -> @ffi.Js =
  #| (reason) => ({
  #|   type: "finish",
  #|   reason,
  #|   usage: {
  #|     inputTokens: { uncached: 0, total: 0, cacheRead: 0, cacheWrite: 0 },
  #|     outputTokens: { total: 0, text: 0, reasoning: 0 }
  #|   }
  #| })

///|
extern "js" fn ffi_opts_tool_names(opts : @ffi.Js) -> FixedArray[String] =
  #| (opts) => (opts.tools ?? []).map((t) => String(t.name))

///|
extern "js" fn ffi_prompt_empty_arr() -> @ffi.Js =
  #| () => []

// ---- Chat FFI -------------------------------------------------------------------

///|
#module("effect/ai/Chat")
extern "js" fn ffi_chat_from_prompt(prompt : @ffi.Js) -> @ffi.Js = "fromPrompt"

///|
#module("effect/ai/Chat")
extern "js" fn ffi_chat_from_json(json : String) -> @ffi.Js = "fromJson"

///|
extern "js" fn ffi_chat_export_json(chat : @ffi.Js) -> @ffi.Js =
  #| (chat) => chat.exportJson

///|
extern "js" fn ffi_chat_generate_text(
  chat : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (chat, options) => chat.generateText(options)

///|
extern "js" fn ffi_chat_generate_object(
  chat : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (chat, options) => chat.generateObject(options)

///|
extern "js" fn ffi_chat_stream_text(
  chat : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (chat, options) => chat.streamText(options)

// ---- EmbeddingModel FFI ---------------------------------------------------------

///|
#module("effect/ai/EmbeddingModel")
extern "js" fn ffi_emb_make(params : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_emb_params(
  embed_many : (FixedArray[String]) -> @ffi.Js,
) -> @ffi.Js =
  #| (embedMany) => ({ embedMany: ({ inputs }) => embedMany(inputs) })

///|
extern "js" fn ffi_emb_provider_res(
  results : FixedArray[FixedArray[Double]],
  input_tokens : Int32?,
) -> @ffi.Js =
  #| (results, inputTokens) => ({ results, usage: { inputTokens } })

///|
extern "js" fn ffi_emb_embed(model : @ffi.Js, input : String) -> @ffi.Js =
  #| (model, input) => model.embed(input)

///|
extern "js" fn ffi_emb_embed_many(
  model : @ffi.Js,
  inputs : FixedArray[String],
) -> @ffi.Js =
  #| (model, inputs) => model.embedMany(inputs)

///|
extern "js" fn ffi_emb_res_vector(res : @ffi.Js) -> FixedArray[Double] =
  #| (res) => res.vector

///|
extern "js" fn ffi_res_reasoning_text(res : @ffi.Js) -> String? =
  #| (res) => typeof res.reasoningText === "string" ? res.reasoningText : undefined

///|
extern "js" fn ffi_res_tool_call_details(
  res : @ffi.Js,
) -> FixedArray[FixedArray[String]] =
  #| (res) => (res.toolCalls ?? []).map((c) => [String(c.id), String(c.name), JSON.stringify(c.params ?? null) ?? "null"])

///|
extern "js" fn ffi_res_tool_result_details(
  res : @ffi.Js,
) -> FixedArray[@ffi.Js] =
  #| (res) => (res.toolResults ?? []).map((r) => [String(r.id), String(r.name), JSON.stringify(r.encodedResult ?? null) ?? "null", Boolean(r.isFailure)])

///|
extern "js" fn ffi_tr_id(entry : @ffi.Js) -> String =
  #| (e) => String(e[0])

///|
extern "js" fn ffi_tr_name(entry : @ffi.Js) -> String =
  #| (e) => String(e[1])

///|
extern "js" fn ffi_tr_json(entry : @ffi.Js) -> String =
  #| (e) => String(e[2])

///|
extern "js" fn ffi_tr_is_failure(entry : @ffi.Js) -> Bool =
  #| (e) => Boolean(e[3])

///|
extern "js" fn ffi_res_usage_input(res : @ffi.Js) -> @ffi.Js =
  #| (res) => {
  #|   const n = res.usage && res.usage.inputTokens ? res.usage.inputTokens.total : undefined;
  #|   return typeof n === "number" && Number.isFinite(n) && n >= -2147483648 && n <= 2147483647 ? n : undefined;
  #| }

///|
extern "js" fn ffi_res_usage_output(res : @ffi.Js) -> @ffi.Js =
  #| (res) => {
  #|   const n = res.usage && res.usage.outputTokens ? res.usage.outputTokens.total : undefined;
  #|   return typeof n === "number" && Number.isFinite(n) && n >= -2147483648 && n <= 2147483647 ? n : undefined;
  #| }

///|
extern "js" fn ffi_res_usage_reasoning(res : @ffi.Js) -> @ffi.Js =
  #| (res) => {
  #|   const n = res.usage && res.usage.outputTokens ? res.usage.outputTokens.reasoning : undefined;
  #|   return typeof n === "number" && Number.isFinite(n) && n >= -2147483648 && n <= 2147483647 ? n : undefined;
  #| }

///|
extern "js" fn ffi_res_usage_total(res : @ffi.Js) -> @ffi.Js =
  #| (res) => {
  #|   const u = res.usage;
  #|   if (!u) return undefined;
  #|   const i = u.inputTokens && typeof u.inputTokens.total === "number" ? u.inputTokens.total : undefined;
  #|   const o = u.outputTokens && typeof u.outputTokens.total === "number" ? u.outputTokens.total : undefined;
  #|   if (i === undefined || o === undefined) return undefined;
  #|   const sum = i + o;
  #|   return Number.isFinite(sum) && sum >= -2147483648 && sum <= 2147483647 ? sum : undefined;
  #| }

///|
extern "js" fn ffi_emb_many_vectors(
  res : @ffi.Js,
) -> FixedArray[FixedArray[Double]] =
  #| (res) => res.embeddings.map((e) => e.vector)

///|
extern "js" fn ffi_emb_many_tokens(res : @ffi.Js) -> Int32? =
  #| (res) => {
  #|   const n = res.usage?.inputTokens;
  #|   return typeof n === "number" && Number.isFinite(n) && n >= -2147483648 && n <= 2147483647 ? (n | 0) : undefined;
  #| }

///|
extern "js" fn ffi_tool_id(tool : @ffi.Js) -> String =
  #| (t) => String(t.id ?? t.name ?? "")

///|
extern "js" fn ffi_tool_description(tool : @ffi.Js) -> @ffi.Js =
  #| (t) => typeof t.description === "string" ? t.description : undefined

///|
extern "js" fn ffi_tool_failure_mode(tool : @ffi.Js) -> String =
  #| (t) => String(t.failureMode ?? "error")

///|
extern "js" fn ffi_tool_needs_approval(tool : @ffi.Js) -> Bool =
  #| (t) => Boolean(t.needsApproval)

///|
extern "js" fn ffi_tool_parameters_schema(tool : @ffi.Js) -> @ffi.Js =
  #| (t) => t.parametersSchema

///|
extern "js" fn ffi_tool_success_schema(tool : @ffi.Js) -> @ffi.Js =
  #| (t) => t.successSchema

///|
extern "js" fn ffi_tool_failure_schema(tool : @ffi.Js) -> @ffi.Js =
  #| (t) => t.failureSchema

///|
#module("effect/Ref")
extern "js" fn ffi_chat_ref_get(r : @ffi.Js) -> @ffi.Js = "get"

///|
extern "js" fn ffi_chat_history_ref(chat : @ffi.Js) -> @ffi.Js =
  #| (c) => c.history

///|
extern "js" fn ffi_chat_export(chat : @ffi.Js) -> @ffi.Js =
  #| (c) => c.export

// ---- Module Constant & Class Accessor FFI ---------------------------------------

///|
extern "js" fn ffi_ai_module_prop(
  _keep : @ffi.Js,
  module_id : String,
  name : String,
) -> @ffi.Js =
  #| (_keep, moduleId, name) => {
  #|   const cacheKey = Symbol.for("opraying/effect/Ai.moduleCache");
  #|   let cache = globalThis[cacheKey];
  #|   if (!cache) {
  #|     cache = Object.create(null);
  #|     globalThis[cacheKey] = cache;
  #|   }
  #|   let mod = cache[moduleId];
  #|   if (!mod) {
  #|     let req = typeof require === "function" ? require : null;
  #|     if (!req) {
  #|       const proc = globalThis.process;
  #|       const nodeMod = proc && typeof proc.getBuiltinModule === "function"
  #|         ? proc.getBuiltinModule("module")
  #|         : null;
  #|       if (!nodeMod || typeof nodeMod.createRequire !== "function") {
  #|         throw new Error("Cannot resolve module exports for " + moduleId);
  #|       }
  #|       const m = (new Error().stack || "").match(/file:\/\/[^\s)]+/);
  #|       const base = m ? m[0].replace(/:\d+:\d+$/, "") : (proc.cwd() + "/package.json");
  #|       req = nodeMod.createRequire(base);
  #|     }
  #|     mod = req(moduleId);
  #|     cache[moduleId] = mod;
  #|   }
  #|   const val = mod[name];
  #|   if (val === undefined) {
  #|     throw new Error("Missing export " + moduleId + "." + name);
  #|   }
  #|   return val;
  #| }

// ---- AgUiServer RunInput FFI ----------------------------------------------------

///|
extern "js" fn ffi_run_input_arr_field(
  input : RunInput,
  field : String,
) -> FixedArray[@ffi.Js] =
  #| (input, field) => {
  #|   const v = input && input[field];
  #|   return Array.isArray(v) ? v : [];
  #| }

///|
extern "js" fn ffi_run_input_opt_arr_field(
  input : RunInput,
  field : String,
) -> @ffi.Js =
  #| (input, field) => {
  #|   const v = input && input[field];
  #|   return Array.isArray(v) ? v : undefined;
  #| }

///|
extern "js" fn ffi_js_to_fixed_array(v : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (v) => Array.isArray(v) ? v : []

// ---- Chat & DecisionModel & EmbeddingModel Class FFI ----------------------------

///|
extern "js" fn ffi_chat_not_found_error_new(
  cls : @ffi.Js,
  chat_id : String,
) -> @ffi.Js =
  #| (Cls, chatId) => new Cls({ chatId })

///|
extern "js" fn ffi_decision_usage_new(
  cls : @ffi.Js,
  input_tokens : @ffi.Js,
  output_tokens : @ffi.Js,
) -> @ffi.Js =
  #| (Cls, inputTokens, outputTokens) => {
  #|   const opts = {};
  #|   if (inputTokens !== undefined) opts.inputTokens = inputTokens;
  #|   if (outputTokens !== undefined) opts.outputTokens = outputTokens;
  #|   return new Cls(opts);
  #| }

///|
extern "js" fn ffi_emb_usage_new(
  cls : @ffi.Js,
  input_tokens : @ffi.Js,
) -> @ffi.Js =
  #| (Cls, inputTokens) => {
  #|   const opts = {};
  #|   if (inputTokens !== undefined) opts.inputTokens = inputTokens;
  #|   return new Cls(opts);
  #| }

///|
extern "js" fn ffi_emb_response_new(
  cls : @ffi.Js,
  vector : FixedArray[Double],
) -> @ffi.Js =
  #| (Cls, vector) => new Cls({ vector: Array.from(vector) })

///|
extern "js" fn ffi_emb_many_response_new(
  cls : @ffi.Js,
  embeddings : FixedArray[@ffi.Js],
  usage : @ffi.Js,
) -> @ffi.Js =
  #| (Cls, embeddings, usage) => new Cls({ embeddings: Array.from(embeddings), usage })

///|
extern "js" fn ffi_emb_request_new(
  cls : @ffi.Js,
  input : String,
) -> EmbeddingRequest =
  #| (Cls, input) => new Cls({ input })

///|
extern "js" fn ffi_emb_resolver(
  model : EmbeddingModel,
) -> @Effect.RequestResolver =
  #| (m) => m.resolver

// ---- LanguageModel & Model FFI --------------------------------------------------

///|
extern "js" fn ffi_lm_make_gen_text_response(
  cls : @ffi.Js,
  content : FixedArray[AnyPart],
) -> GenerateTextResponse =
  #| (Cls, content) => new Cls(Array.from(content))

///|
extern "js" fn ffi_lm_make_gen_object_response(
  cls : @ffi.Js,
  value : @ffi.Js,
  content : FixedArray[AnyPart],
) -> @ffi.Js =
  #| (Cls, value, content) => new Cls(value, Array.from(content))

///|
extern "js" fn ffi_lm_resp_content(resp : @ffi.Js) -> FixedArray[AnyPart] =
  #| (r) => Array.from(r.content ?? [])

///|
extern "js" fn ffi_lm_resp_text(resp : @ffi.Js) -> String =
  #| (r) => String(r.text ?? "")

///|
extern "js" fn ffi_lm_resp_value(resp : @ffi.Js) -> @ffi.Js =
  #| (r) => r.value

///|
#module("effect/ai/LanguageModel")
extern "js" fn ffi_lm_get_object_name(
  object_name : @ffi.Js,
  schema : @ffi.Js,
) -> String = "getObjectName"

///|
extern "js" fn ffi_lm_supports_sys_msgs_in_history(
  lm : LanguageModel,
) -> @ffi.Js =
  #| (lm) => lm.supportsSystemMessagesInHistory

///|
extern "js" fn ffi_lm_params_with_sys_support(
  on_gen : (@ffi.Js) -> @ffi.Js,
  on_stream : (@ffi.Js) -> @ffi.Js,
  supports_sys : @ffi.Js,
) -> @ffi.Js =
  #| (generateText, streamText, supportsSys) => {
  #|   const opts = { generateText, streamText };
  #|   if (supportsSys !== undefined) opts.supportsSystemMessagesInHistory = supportsSys;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_model_provider(m : @ffi.Js) -> String =
  #| (m) => String(m.provider ?? "")

///|
extern "js" fn ffi_model_capture_requirements(m : @ffi.Js) -> @ffi.Js =
  #| (m) => m.captureRequirements

// ---- Prompt & Tool & Toolkit FFI ------------------------------------------------

///|
extern "js" fn ffi_prompt_content(p : Prompt) -> FixedArray[Message] =
  #| (p) => Array.from(p.content ?? [])

///|
extern "js" fn ffi_tool_name_mapper_new(
  cls : @ffi.Js,
  tools : FixedArray[AnyTool],
) -> NameMapper =
  #| (Cls, tools) => new Cls(Array.from(tools))

///|
extern "js" fn ffi_name_mapper_custom_names(
  nm : NameMapper,
) -> FixedArray[String] =
  #| (nm) => Array.from(nm.customNames ?? [])

///|
extern "js" fn ffi_name_mapper_provider_names(
  nm : NameMapper,
) -> FixedArray[String] =
  #| (nm) => Array.from(nm.providerNames ?? [])

///|
extern "js" fn ffi_name_mapper_get_custom_name(
  nm : NameMapper,
  provider_name : String,
) -> String =
  #| (nm, p) => nm.getCustomName(p)

///|
extern "js" fn ffi_name_mapper_get_provider_name(
  nm : NameMapper,
  custom_name : String,
) -> String =
  #| (nm, c) => nm.getProviderName(c)

///|
extern "js" fn ffi_tool_annotations(tool : @ffi.Js) -> @Effect.Context =
  #| (t) => t.annotations

///|
extern "js" fn ffi_tool_execution(tool : @ffi.Js) -> @ffi.Js =
  #| (t) => typeof t.execution === "string" ? t.execution : undefined

///|
extern "js" fn ffi_tool_to_model_output(tool : @ffi.Js) -> @ffi.Js =
  #| (t) => t.toModelOutput

///|
extern "js" fn ffi_call_to_model_output(
  f : @ffi.Js,
  result : @ffi.Js,
) -> FixedArray[ToolModelOutputPart] =
  #| (f, r) => Array.from(f(r) ?? [])

///|
extern "js" fn ffi_tool_add_dependency(
  tool : @ffi.Js,
  tag : @Effect.Key,
) -> @ffi.Js =
  #| (t, tag) => t.addDependency(tag)

///|
extern "js" fn ffi_tool_annotate(
  tool : @ffi.Js,
  tag : @Effect.Key,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (t, tag, value) => t.annotate(tag, value)

///|
extern "js" fn ffi_tool_annotate_merge(
  tool : @ffi.Js,
  ctx : @Effect.Context,
) -> @ffi.Js =
  #| (t, ctx) => t.annotateMerge(ctx)

///|
extern "js" fn ffi_tool_set_parameters(
  tool : @ffi.Js,
  schema : @ffi.Js,
) -> @ffi.Js =
  #| (t, s) => t.setParameters(s)

///|
extern "js" fn ffi_tool_set_success(
  tool : @ffi.Js,
  schema : @ffi.Js,
) -> @ffi.Js =
  #| (t, s) => t.setSuccess(s)

///|
extern "js" fn ffi_tool_set_failure(
  tool : @ffi.Js,
  schema : @ffi.Js,
) -> @ffi.Js =
  #| (t, s) => t.setFailure(s)

///|
extern "js" fn ffi_tool_set_needs_approval(
  tool : @ffi.Js,
  needs_approval : @ffi.Js,
) -> @ffi.Js =
  #| (t, v) => t.setNeedsApproval(v)

///|
extern "js" fn ffi_tool_set_needs_approval_fn(
  tool : @ffi.Js,
  pred : (@ffi.Js) -> Bool,
) -> @ffi.Js =
  #| (t, pred) => t.setNeedsApproval((p) => pred(p))

///|
extern "js" fn ffi_tool_opts_with_model_output(
  description : String,
  parameters : @ffi.Js,
  success : @ffi.Js,
  to_model_output : (@ffi.Js) -> FixedArray[ToolModelOutputPart],
) -> @ffi.Js =
  #| (description, parameters, success, toModelOutput) => ({
  #|   description,
  #|   parameters,
  #|   success,
  #|   toModelOutput: (r) => Array.from(toModelOutput(r))
  #| })

///|
extern "js" fn ffi_call_provider_defined_factory(
  factory : ToolProviderDefinedOut,
  args : @ffi.Js,
) -> AnyTool =
  #| (factory, args) => factory(args)

///|
#module("effect/ai/Toolkit")
extern "js" fn ffi_toolkit_stringify_tool_arguments(params : @ffi.Js) -> String = "stringifyToolArguments"

///|
extern "js" fn ffi_toolkit_tools(toolkit : Toolkit) -> @ffi.Js =
  #| (tk) => tk.tools ?? {}

///|
extern "js" fn ffi_toolkit_of(
  toolkit : Toolkit,
  pairs : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (tk, pairs) => tk.of(Object.fromEntries(pairs))

///|
extern "js" fn ffi_toolkit_to_handlers(
  toolkit : Toolkit,
  pairs : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (tk, pairs) => tk.toHandlers(Object.fromEntries(pairs))

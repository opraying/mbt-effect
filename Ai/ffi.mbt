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
extern "js" fn ffi_emb_many_vectors(
  res : @ffi.Js,
) -> FixedArray[FixedArray[Double]] =
  #| (res) => res.embeddings.map((e) => e.vector)

///|
extern "js" fn ffi_emb_many_tokens(res : @ffi.Js) -> Int32? =
  #| (res) => (typeof res.usage?.inputTokens === "number" ? (res.usage.inputTokens | 0) : undefined)

// Generated FFI declarations by scripts/gen-effect.mjs for AiOpenrouter. Do not edit.

///|
#module("@effect/ai-openrouter/Generated")
extern "js" fn ffi_generated_make(
  http_client : @ffi.Js,
  options : @ffi.Js,
) -> OpenRouterClient = "make"

///|
#module("@effect/ai-openrouter/Generated")
extern "js" fn ffi_generated_open_router_client_error(
  tag : String,
  cause : @ffi.Js,
  response : @ffi.Js,
) -> OpenRouterClientError = "OpenRouterClientError"

///|
#module("@effect/ai-openrouter/OpenRouterClient")
extern "js" fn ffi_open_router_client_make(
  options : OpenRouterClientOptions,
) -> @ffi.Js = "make"

///|
#module("@effect/ai-openrouter/OpenRouterClient")
extern "js" fn ffi_open_router_client_layer(
  options : OpenRouterClientOptions,
) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_open_router_client_options(
  api_key : @ffi.Js,
  api_url : @ffi.Js,
  site_referrer : @ffi.Js,
  site_title : @ffi.Js,
) -> @ffi.Js =
  #| (apiKey, apiUrl, siteReferrer, siteTitle) => {
  #|   const _o = {};
  #|   if (apiKey !== undefined) _o["apiKey"] = apiKey;
  #|   if (apiUrl !== undefined) _o["apiUrl"] = apiUrl;
  #|   if (siteReferrer !== undefined) _o["siteReferrer"] = siteReferrer;
  #|   if (siteTitle !== undefined) _o["siteTitle"] = siteTitle;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-openrouter/OpenRouterClient")
extern "js" fn ffi_open_router_client_layer_config(
  options : @ffi.Js,
) -> @ffi.Js = "layerConfig"

///|
#module("@effect/ai-openrouter/OpenRouterConfig")
extern "js" fn ffi_open_router_config_with_client_transform(
  self_ : @ffi.Js,
  transform : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "withClientTransform"

///|
extern "js" fn ffi_opts_open_router_decision_model_config(
  session_id : @ffi.Js,
  user : @ffi.Js,
) -> @ffi.Js =
  #| (session_id, user) => {
  #|   const _o = {};
  #|   if (session_id !== undefined) _o["session_id"] = session_id;
  #|   if (user !== undefined) _o["user"] = user;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-openrouter/OpenRouterDecisionModel")
extern "js" fn ffi_open_router_decision_model_model(
  model : String,
  config : @ffi.Js,
) -> @ffi.Js = "model"

///|
#module("@effect/ai-openrouter/OpenRouterDecisionModel")
extern "js" fn ffi_open_router_decision_model_make(
  options : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("@effect/ai-openrouter/OpenRouterDecisionModel")
extern "js" fn ffi_open_router_decision_model_layer(
  options : @ffi.Js,
) -> @ffi.Js = "layer"

///|
#module("@effect/ai-openrouter/OpenRouterLanguageModel")
extern "js" fn ffi_open_router_language_model_model(
  model : String,
  config : @ffi.Js,
) -> @ffi.Js = "model"

///|
#module("@effect/ai-openrouter/OpenRouterLanguageModel")
extern "js" fn ffi_open_router_language_model_make(args_0 : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/ai-openrouter/OpenRouterLanguageModel")
extern "js" fn ffi_open_router_language_model_layer(
  options : @ffi.Js,
) -> @ffi.Js = "layer"

///|
#module("@effect/ai-openrouter/OpenRouterLanguageModel")
extern "js" fn ffi_open_router_language_model_with_config_override(
  self_ : @ffi.Js,
  overrides : @ffi.Js,
) -> @ffi.Js = "withConfigOverride"

///|
#module("@effect/ai-openrouter/OpenRouterWorkloadIdentity")
extern "js" fn ffi_open_router_workload_identity_make(
  options : OpenRouterWorkloadIdentityOptionsHandle,
) -> @ffi.Js = "make"

///|
#module("@effect/ai-openrouter/OpenRouterWorkloadIdentity")
extern "js" fn ffi_open_router_workload_identity_layer(
  options : OpenRouterWorkloadIdentityOptionsHandle,
) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_get_open_router_client_error_request(
  self_ : OpenRouterClientError,
) -> @ffi.Js =
  #| (self_) => self_.request

///|
extern "js" fn ffi_get_open_router_client_error_response(
  self_ : OpenRouterClientError,
) -> @ffi.Js =
  #| (self_) => self_.response

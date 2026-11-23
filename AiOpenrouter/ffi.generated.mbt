// Generated FFI declarations by scripts/gen-effect.mjs for AiOpenrouter. Do not edit.

///|
extern "js" fn ffi_generated_make_run(
  http_client : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (httpClient, options) => import("@effect/ai-openrouter/Generated").then((m) => m.make(httpClient, options))

///|
extern "js" fn ffi_generated_open_router_client_error_run(
  tag : @ffi.Js,
  cause : @ffi.Js,
  response : @ffi.Js,
) -> @ffi.Js =
  #| (tag, cause, response) => import("@effect/ai-openrouter/Generated").then((m) => m.OpenRouterClientError(tag, cause, response))

///|
extern "js" fn ffi_open_router_client_make_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/ai-openrouter/OpenRouterClient").then((m) => m.make(options))

///|
extern "js" fn ffi_open_router_client_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/ai-openrouter/OpenRouterClient").then((m) => m.layer(options))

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
extern "js" fn ffi_open_router_client_layer_config_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/ai-openrouter/OpenRouterClient").then((m) => m.layerConfig(options))

///|
extern "js" fn ffi_open_router_config_with_client_transform_run(
  self_ : @ffi.Js,
  transform : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (arg_self, transform) => import("@effect/ai-openrouter/OpenRouterConfig").then((m) => m.withClientTransform(arg_self, transform))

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
extern "js" fn ffi_open_router_decision_model_model_load(
  model : @ffi.Js,
  config : @ffi.Js,
) -> @ffi.Js =
  #| (model, config) => import("@effect/ai-openrouter/OpenRouterDecisionModel").then((m) => m.model(model, config))

///|
extern "js" fn ffi_open_router_decision_model_make_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/ai-openrouter/OpenRouterDecisionModel").then((m) => m.make(options))

///|
extern "js" fn ffi_open_router_decision_model_layer_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/ai-openrouter/OpenRouterDecisionModel").then((m) => m.layer(options))

///|
extern "js" fn ffi_open_router_language_model_model_load(
  model : @ffi.Js,
  config : @ffi.Js,
) -> @ffi.Js =
  #| (model, config) => import("@effect/ai-openrouter/OpenRouterLanguageModel").then((m) => m.model(model, config))

///|
extern "js" fn ffi_open_router_language_model_make_run(
  args_0 : @ffi.Js,
) -> @ffi.Js =
  #| (args_0) => import("@effect/ai-openrouter/OpenRouterLanguageModel").then((m) => m.make(args_0))

///|
extern "js" fn ffi_open_router_language_model_layer_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/ai-openrouter/OpenRouterLanguageModel").then((m) => m.layer(options))

///|
extern "js" fn ffi_open_router_language_model_with_config_override_run(
  self_ : @ffi.Js,
  overrides : @ffi.Js,
) -> @ffi.Js =
  #| (arg_self, overrides) => import("@effect/ai-openrouter/OpenRouterLanguageModel").then((m) => m.withConfigOverride(arg_self, overrides))

///|
extern "js" fn ffi_open_router_workload_identity_make_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/ai-openrouter/OpenRouterWorkloadIdentity").then((m) => m.make(options))

///|
extern "js" fn ffi_open_router_workload_identity_layer_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@effect/ai-openrouter/OpenRouterWorkloadIdentity").then((m) => m.layer(options))

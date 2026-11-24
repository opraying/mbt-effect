// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for HttpApi. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type AnyService

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type ApiKey

///|
/// Read the `_tag` field of `ApiKey`.
///
/// - **Upstream**: `effect/http-api/HttpApiSecurity.ApiKey._tag`
/// - **TS Signature**: `_tag: "ApiKey"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSecurity#ApiKey
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiSecurity.ts#L68
pub fn ApiKey::tag(self : ApiKey) -> String {
  ffi_get_api_key_tag(self)
}

///|
/// Read the `in` field of `ApiKey`.
///
/// - **Upstream**: `effect/http-api/HttpApiSecurity.ApiKey.in`
/// - **TS Signature**: `in: "cookie" | "header" | "query"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSecurity#ApiKey
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiSecurity.ts#L85
pub fn ApiKey::in_(self : ApiKey) -> String {
  ffi_get_api_key_in_(self)
}

///|
/// Read the `key` field of `ApiKey`.
///
/// - **Upstream**: `effect/http-api/HttpApiSecurity.ApiKey.key`
/// - **TS Signature**: `key: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSecurity#ApiKey
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiSecurity.ts#L86
pub fn ApiKey::key(self : ApiKey) -> String {
  ffi_get_api_key_key(self)
}

///|
/// Read the `annotations` field of `ApiKey`.
///
/// - **Upstream**: `effect/http-api/HttpApiSecurity.ApiKey.annotations`
/// - **TS Signature**: `annotations: Context<never>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSecurity#ApiKey
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiSecurity.ts
pub fn ApiKey::annotations(self : ApiKey) -> @Effect.Context {
  ffi_get_api_key_annotations(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type AST

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Constraint

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type DecodeResponse

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type GroupByEndpoint

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HandlerWithIdentifier

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiClientOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiEndpoint

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiEndpointMakeOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiHttp

///|
/// Read the `_tag` field of `HttpApiHttp`.
///
/// - **Upstream**: `effect/http-api/HttpApiSecurity.Http._tag`
/// - **TS Signature**: `_tag: "Http"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSecurity#Http
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiSecurity.ts#L68
pub fn HttpApiHttp::tag(self : HttpApiHttp) -> String {
  ffi_get_http_api_http_tag(self)
}

///|
/// Read the `scheme` field of `HttpApiHttp`.
///
/// - **Upstream**: `effect/http-api/HttpApiSecurity.Http.scheme`
/// - **TS Signature**: `scheme: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSecurity#Http
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiSecurity.ts#L69
pub fn HttpApiHttp::scheme(self : HttpApiHttp) -> String {
  ffi_get_http_api_http_scheme(self)
}

///|
/// Read the `annotations` field of `HttpApiHttp`.
///
/// - **Upstream**: `effect/http-api/HttpApiSecurity.Http.annotations`
/// - **TS Signature**: `annotations: Context<never>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/http-api/HttpApiSecurity#Http
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/http-api/HttpApiSecurity.ts
pub fn HttpApiHttp::annotations(self : HttpApiHttp) -> @Effect.Context {
  ffi_get_http_api_http_annotations(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiMiddlewareServiceOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiMiddlewareTransform

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiScalarOptions

///|
/// Construct a `HttpApiScalarOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn HttpApiScalarOptions::from_json(json : Json) -> HttpApiScalarOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaAsFormUrlEncodedOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaAsJsonOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaAsMultipartOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaAsMultipartStreamOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaAsNoContentOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaAsProblemOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaAsTextOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaAsUint8ArrayOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaEncodeToWithHeadersOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaError

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaGetEncodeToWithHeadersPartsOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaOptions

///|
/// Construct a `HttpApiSchemaOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn HttpApiSchemaOptions::from_json(json : Json) -> HttpApiSchemaOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaStatusOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaTransformation

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSwaggerOptions

///|
/// Construct a `HttpApiSwaggerOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn HttpApiSwaggerOptions::from_json(json : Json) -> HttpApiSwaggerOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpRouterHandler

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpRouterMiddleware

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpRouterMiddlewareOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpRouterProvideRequestOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpRouterRoutes

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpServerMakeOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpServerOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Key

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Method

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Only

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type OpenApiOptions

///|
/// Construct a `OpenApiOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OpenApiOptions::from_json(json : Json) -> OpenApiOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type ResponseEncoding

///|
/// Read the `_tag` field of `ResponseEncoding`.
///
/// - **Extension**: Generated data-record field getter for `effect/http-api/HttpApiSchema.getResponseEncodingSchema` (`_tag: "FormUrlEncoded" | "Json" | "Text" | "Uint8Array"`).
pub fn ResponseEncoding::tag(self : ResponseEncoding) -> String {
  ffi_get_response_encoding_tag(self)
}

///|
/// Read the `contentType` field of `ResponseEncoding`.
///
/// - **Extension**: Generated data-record field getter for `effect/http-api/HttpApiSchema.getResponseEncodingSchema` (`contentType: string`).
pub fn ResponseEncoding::content_type(self : ResponseEncoding) -> String {
  ffi_get_response_encoding_content_type(self)
}

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Route

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Security

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Service

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Simplify

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type SocketAddress

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type StreamNdjson

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type StreamSse

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type StreamUint8Array

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Type

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Upgrade

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type UrlBuilder

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Void

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type WithHeaders

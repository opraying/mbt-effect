// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Mcp. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Mcp`.
#external
pub type Check

///|
/// - **Extension**: Generated opaque handle for `Mcp`.
#external
pub type Client

///|
/// - **Extension**: Generated opaque handle for `Mcp`.
#external
pub type Fn

///|
/// - **Extension**: Generated opaque handle for `Mcp`.
#external
pub type JsonRpcNotification

///|
/// Construct a `JsonRpcNotification` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn JsonRpcNotification::from_json(json : Json) -> JsonRpcNotification {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Mcp`.
#external
pub type JsonRpcResponse

///|
/// - **Extension**: Generated opaque handle for `Mcp`.
#external
pub type Made

///|
/// - **Extension**: Generated opaque handle for `Mcp`.
#external
pub type McpClientOptions

///|
/// Construct a `McpClientOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn McpClientOptions::from_json(json : Json) -> McpClientOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Mcp`.
#external
pub type McpClientOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Mcp`.
#external
pub type McpServerElicitResult

///|
/// - **Extension**: Generated opaque handle for `Mcp`.
#external
pub type McpServerOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Mcp`.
#external
pub type McpTestOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Mcp`.
#external
pub type SkillOptions

///|
/// - **Extension**: Generated opaque handle for `Mcp`.
#external
pub type Tool

///|
/// - **Extension**: Generated opaque handle for `Mcp`.
#external
pub type ToolkitOptions

///|
/// - **Extension**: Generated opaque handle for `Mcp`.
#external
pub type TransportMessage

///|
/// Construct a `TransportMessage` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn TransportMessage::from_json(json : Json) -> TransportMessage {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Mcp`.
#external
pub type WithHandler

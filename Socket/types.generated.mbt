// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Socket. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Socket`.
#external
pub type BackingEvents

///|
/// - **Extension**: Generated opaque handle for `Socket`.
#external
pub type BackingSocket

///|
/// - **Extension**: Generated opaque handle for `Socket`.
#external
pub type Channel

///|
/// - **Extension**: Generated opaque handle for `Socket`.
#external
pub type DatagramSocketError

///|
/// - **Extension**: Generated opaque handle for `Socket`.
#external
pub type DatagramSocketOptions

///|
/// Construct a `DatagramSocketOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn DatagramSocketOptions::from_json(json : Json) -> DatagramSocketOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Socket`.
#external
pub type DatagramSocketOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Socket`.
#external
pub type SocketOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Socket`.
#external
pub type SocketStream

///|
/// - **Extension**: Generated opaque handle for `Socket`.
#external
pub type SocketToChannelWithOut

///|
/// - **Extension**: Generated opaque handle for `Socket`.
#external
pub type WebSocketEvent

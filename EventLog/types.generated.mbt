// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for EventLog. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type CompactionConfig

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type Dequeue

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EncryptedBatch

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EncryptedRemoteBatch

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type Entry

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EntryId

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventGroupRaw

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventJournalMakeIndexedDbResult

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogCrypto

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogDecodeIdentityStringOut

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogEffect

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogEncryptionIdentity

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogEncryptionMakeEncryptionSubtleResult

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogIdentity

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogMakeClientResult

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogMakeReplayFromRemoteOut

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogRemoteClientEventLogAuthenticateResult

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogRemoteClientEventLogChangesOut

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogRemoteClientEventLogHelloResult

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogRemoteClientEventLogWriteChunkedResultItem

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogRemoteClientEventLogWriteSingleResultItem

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogRemoteMakeEncryptedWithResult

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogRemoteMakeWithResult

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogRemoteOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogRemoteWriteResult

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogSchema

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogServerAuthorizationOptions

///|
/// Construct a `EventLogServerAuthorizationOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn EventLogServerAuthorizationOptions::from_json(
  json : Json,
) -> EventLogServerAuthorizationOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogServerAuthorizationOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogServerEncryptedMakeStorageMemoryWithResult

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogServerEncryptedOptions

///|
/// Construct a `EventLogServerEncryptedOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn EventLogServerEncryptedOptions::from_json(
  json : Json,
) -> EventLogServerEncryptedOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogServerOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogServerUnencryptedMakeWriteOut

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogServerUnencryptedMakeWriteResult

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogServerUnencryptedOptions

///|
/// Construct a `EventLogServerUnencryptedOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn EventLogServerUnencryptedOptions::from_json(
  json : Json,
) -> EventLogServerUnencryptedOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogServerUnencryptedOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogSessionAuthIdentity

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EventLogSessionAuthOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type Handlers

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type Ordering

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type RegistryHandler

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type RegistryOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type RegistryRemote

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type RemoteEntry

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type RemoteId

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type SessionAuthPayload

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type SqlEventJournalMakeResult

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type SqlEventLogServerEncryptedMakeStorageResult

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type SqlEventLogServerUnencryptedMakeStorageResult

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type StorageEntrySequencesResultItem

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type StoreId

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type StoreMappingOptions

///|
/// Construct a `StoreMappingOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn StoreMappingOptions::from_json(json : Json) -> StoreMappingOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type ToService

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type ValidateReturn

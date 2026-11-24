// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for EventLog. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type CompactionConfig

///|
/// Read the `grace` field of `CompactionConfig`.
///
/// - **Upstream**: `effect/eventlog/EventLogServerEncrypted.CompactionConfig.grace`
/// - **TS Signature**: `grace: Duration`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventLogServerEncrypted#CompactionConfig
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventLogServerEncrypted.ts#L766
pub fn CompactionConfig::grace(self : CompactionConfig) -> @Effect.Duration {
  ffi_get_compaction_config_grace(self).cast()
}

///|
/// Read the `lag` field of `CompactionConfig`.
///
/// - **Upstream**: `effect/eventlog/EventLogServerEncrypted.CompactionConfig.lag`
/// - **TS Signature**: `lag: Duration`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventLogServerEncrypted#CompactionConfig
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventLogServerEncrypted.ts#L767
pub fn CompactionConfig::lag(self : CompactionConfig) -> @Effect.Duration {
  ffi_get_compaction_config_lag(self).cast()
}

///|
/// Read the `stageTtl` field of `CompactionConfig`.
///
/// - **Upstream**: `effect/eventlog/EventLogServerEncrypted.CompactionConfig.stageTtl`
/// - **TS Signature**: `stageTtl: Duration`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventLogServerEncrypted#CompactionConfig
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventLogServerEncrypted.ts#L768
pub fn CompactionConfig::stage_ttl(self : CompactionConfig) -> @Effect.Duration {
  ffi_get_compaction_config_stage_ttl(self).cast()
}

///|
/// Read the `thresholdFloor` field of `CompactionConfig`.
///
/// - **Upstream**: `effect/eventlog/EventLogServerEncrypted.CompactionConfig.thresholdFloor`
/// - **TS Signature**: `thresholdFloor: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventLogServerEncrypted#CompactionConfig
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventLogServerEncrypted.ts#L769
pub fn CompactionConfig::threshold_floor(self : CompactionConfig) -> Double {
  ffi_get_compaction_config_threshold_floor(self)
}

///|
/// Read the `sweepInterval` field of `CompactionConfig`.
///
/// - **Upstream**: `effect/eventlog/EventLogServerEncrypted.CompactionConfig.sweepInterval`
/// - **TS Signature**: `sweepInterval: Duration`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventLogServerEncrypted#CompactionConfig
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventLogServerEncrypted.ts#L770
pub fn CompactionConfig::sweep_interval(
  self : CompactionConfig,
) -> @Effect.Duration {
  ffi_get_compaction_config_sweep_interval(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type Dequeue

///|
/// Read the `strategy` field of `Dequeue`.
///
/// - **Upstream**: `effect/Queue.Dequeue.strategy`
/// - **TS Signature**: `strategy: "dropping" | "sliding" | "suspend"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#Dequeue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L179
pub fn Dequeue::strategy(self : Dequeue) -> @Effect.BackpressureStrategy {
  @Effect.BackpressureStrategy::from_string(
    ffi_get_dequeue_strategy(self).cast(),
  ).unwrap_or(@Effect.BackpressureStrategy::Suspend)
}

///|
/// Read the `capacity` field of `Dequeue`.
///
/// - **Upstream**: `effect/Queue.Dequeue.capacity`
/// - **TS Signature**: `capacity: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#Dequeue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L181
pub fn Dequeue::capacity(self : Dequeue) -> Double {
  ffi_get_dequeue_capacity(self)
}

///|
/// Read the `scheduleRunning` field of `Dequeue`.
///
/// - **Upstream**: `effect/Queue.Dequeue.scheduleRunning`
/// - **TS Signature**: `scheduleRunning: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Queue#Dequeue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Queue.ts#L184
pub fn Dequeue::schedule_running(self : Dequeue) -> Bool {
  @ffi.ffi_to_bool(ffi_get_dequeue_schedule_running(self))
}

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EncryptedBatch

///|
/// Read the `iv` field of `EncryptedBatch`.
///
/// - **Upstream**: `effect/eventlog/EventLogEncryption.EncryptedBatch.iv`
/// - **TS Signature**: `iv: Uint8Array<ArrayBuffer>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventLogEncryption#EncryptedBatch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventLogEncryption.ts
pub fn EncryptedBatch::iv(self : EncryptedBatch) -> Bytes {
  ffi_get_encrypted_batch_iv(self)
}

///|
/// Read the `encryptedBatch` field of `EncryptedBatch`.
///
/// - **Upstream**: `effect/eventlog/EventLogEncryption.EncryptedBatch.encryptedBatch`
/// - **TS Signature**: `encryptedBatch: Uint8Array<ArrayBuffer>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventLogEncryption#EncryptedBatch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventLogEncryption.ts
pub fn EncryptedBatch::encrypted_batch(self : EncryptedBatch) -> Bytes {
  ffi_get_encrypted_batch_encrypted_batch(self)
}

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type EncryptedRemoteBatch

///|
/// Read the `iv` field of `EncryptedRemoteBatch`.
///
/// - **Upstream**: `effect/eventlog/EventLogEncryption.EncryptedRemoteBatch.iv`
/// - **TS Signature**: `iv: Uint8Array<ArrayBuffer>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventLogEncryption#EncryptedRemoteBatch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventLogEncryption.ts
pub fn EncryptedRemoteBatch::iv(self : EncryptedRemoteBatch) -> Bytes {
  ffi_get_encrypted_remote_batch_iv(self)
}

///|
/// Read the `encryptedBatch` field of `EncryptedRemoteBatch`.
///
/// - **Upstream**: `effect/eventlog/EventLogEncryption.EncryptedRemoteBatch.encryptedBatch`
/// - **TS Signature**: `encryptedBatch: Uint8Array<ArrayBuffer>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventLogEncryption#EncryptedRemoteBatch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventLogEncryption.ts
pub fn EncryptedRemoteBatch::encrypted_batch(
  self : EncryptedRemoteBatch,
) -> Bytes {
  ffi_get_encrypted_remote_batch_encrypted_batch(self)
}

///|
/// Read the `sequence` field of `EncryptedRemoteBatch`.
///
/// - **Upstream**: `effect/eventlog/EventLogEncryption.EncryptedRemoteBatch.sequence`
/// - **TS Signature**: `sequence: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventLogEncryption#EncryptedRemoteBatch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventLogEncryption.ts
pub fn EncryptedRemoteBatch::sequence(self : EncryptedRemoteBatch) -> Double {
  ffi_get_encrypted_remote_batch_sequence(self)
}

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
/// Read the `publicKey` field of `EventLogDecodeIdentityStringOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/eventlog/EventLog.decodeIdentityString` (`publicKey: string`).
pub fn EventLogDecodeIdentityStringOut::public_key(
  self : EventLogDecodeIdentityStringOut,
) -> String {
  ffi_get_event_log_decode_identity_string_out_public_key(self)
}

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
/// Read the `remoteSequence` field of `RemoteEntry`.
///
/// - **Extension**: Generated data-record field getter for `effect/eventlog/EventLogEncryption.EventLogEncryption.decrypt` (`remoteSequence: number`).
pub fn RemoteEntry::remote_sequence(self : RemoteEntry) -> Double {
  ffi_get_remote_entry_remote_sequence(self)
}

///|
/// Read the `entry` field of `RemoteEntry`.
///
/// - **Extension**: Generated data-record field getter for `effect/eventlog/EventLogEncryption.EventLogEncryption.decrypt` (`entry: Entry`).
pub fn RemoteEntry::entry(self : RemoteEntry) -> Entry {
  ffi_get_remote_entry_entry(self)
}

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type RemoteId

///|
/// - **Extension**: Generated opaque handle for `EventLog`.
#external
pub type SessionAuthPayload

///|
/// Read the `challenge` field of `SessionAuthPayload`.
///
/// - **Upstream**: `effect/eventlog/EventLogSessionAuth.SessionAuthPayload.challenge`
/// - **TS Signature**: `challenge: Uint8Array<ArrayBufferLike>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventLogSessionAuth#SessionAuthPayload
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventLogSessionAuth.ts#L110
pub fn SessionAuthPayload::challenge(self : SessionAuthPayload) -> Bytes {
  ffi_get_session_auth_payload_challenge(self)
}

///|
/// Read the `publicKey` field of `SessionAuthPayload`.
///
/// - **Upstream**: `effect/eventlog/EventLogSessionAuth.SessionAuthPayload.publicKey`
/// - **TS Signature**: `publicKey: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventLogSessionAuth#SessionAuthPayload
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventLogSessionAuth.ts#L111
pub fn SessionAuthPayload::public_key(self : SessionAuthPayload) -> String {
  ffi_get_session_auth_payload_public_key(self)
}

///|
/// Read the `signingPublicKey` field of `SessionAuthPayload`.
///
/// - **Upstream**: `effect/eventlog/EventLogSessionAuth.SessionAuthPayload.signingPublicKey`
/// - **TS Signature**: `signingPublicKey: Uint8Array<ArrayBufferLike>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventLogSessionAuth#SessionAuthPayload
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventLogSessionAuth.ts#L112
pub fn SessionAuthPayload::signing_public_key(
  self : SessionAuthPayload,
) -> Bytes {
  ffi_get_session_auth_payload_signing_public_key(self)
}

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
/// Read the `sequence` field of `StorageEntrySequencesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `effect/eventlog/EventLogServerEncrypted.Storage.entrySequences` (`sequence: number`).
pub fn StorageEntrySequencesResultItem::sequence(
  self : StorageEntrySequencesResultItem,
) -> Double {
  ffi_get_storage_entry_sequences_result_item_sequence(self)
}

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

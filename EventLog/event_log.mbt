///|
/// `EventLog` service (`effect/eventlog/EventLog`).
#external
pub type EventLog

///|
pub impl @Effect.ServiceTag for EventLog with fn service_id() {
  "effect/eventlog/EventLog"
}

///|
pub extend EventLog with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasEventLog {
  fn event_log_cap(Self) -> @Effect.Provided[EventLog]
}

///|
pub impl HasEventLog for @Effect.Provided[EventLog] with fn event_log_cap(self) {
  self
}

///|
/// - **Upstream**: `effect/eventlog/EventLog.EventLog`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventLog#EventLog
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventLog.ts#L110
pub fn[E, R : HasEventLog] event_log() -> @Effect.Effect[EventLog, E, R] {
  @Effect.service(HasEventLog::event_log_cap)
}

///|
/// `EventJournal` service (`effect/eventlog/EventJournal`).
#external
pub type EventJournal

///|
pub impl @Effect.ServiceTag for EventJournal with fn service_id() {
  "effect/eventlog/EventJournal"
}

///|
pub extend EventJournal with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasEventJournal {
  fn event_journal_cap(Self) -> @Effect.Provided[EventJournal]
}

///|
pub impl HasEventJournal for @Effect.Provided[EventJournal] with fn event_journal_cap(
  self,
) {
  self
}

///|
/// - **Upstream**: `effect/eventlog/EventJournal.EventJournal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventJournal#EventJournal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventJournal.ts#L52
pub fn[E, R : HasEventJournal] event_journal() -> @Effect.Effect[
  EventJournal,
  E,
  R,
] {
  @Effect.service(HasEventJournal::event_journal_cap)
}

// ---- Event definitions, groups & handlers ---------------------------------------

///|
/// Typed event definition (`effect/eventlog/Event`).
#external
pub type EventDef[Payload, Ok, Err]

///|
priv struct EventDefRepr {
  tag : String
  spec_js : @ffi.Js
}

///|
fn[Payload, Ok, Err] to_event_def(
  r : EventDefRepr,
) -> EventDef[Payload, Ok, Err] = "%identity"

///|
fn[Payload, Ok, Err] from_event_def(
  d : EventDef[Payload, Ok, Err],
) -> EventDefRepr = "%identity"

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/EventLog`.
pub fn[Payload, PEnc, Ok, SEnc, Err, EEnc] EventDef::make(
  tag : String,
  payload~ : @Schema.Schema[Payload, PEnc],
  success~ : @Schema.Schema[Ok, SEnc],
  error~ : @Schema.Schema[Err, EEnc],
  primary_key~ : (Payload) -> String,
) -> EventDef[Payload, Ok, Err] {
  to_event_def({
    tag,
    spec_js: ffi_event_spec(
      tag,
      fn(p) { primary_key(p.cast()) },
      @ffi.js(payload),
      @ffi.js(success),
      @ffi.js(error),
    ),
  })
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/EventLog`.
pub fn[Payload, PEnc, Ok, SEnc] EventDef::infallible(
  tag : String,
  payload~ : @Schema.Schema[Payload, PEnc],
  success~ : @Schema.Schema[Ok, SEnc],
  primary_key~ : (Payload) -> String,
) -> EventDef[Payload, Ok, @Effect.NoError] {
  to_event_def({
    tag,
    spec_js: ffi_event_spec(
      tag,
      fn(p) { primary_key(p.cast()) },
      @ffi.js(payload),
      @ffi.js(success),
      @ffi.ffi_undefined(),
    ),
  })
}

///|
pub struct EventHandler {
  priv tag : String
  priv fn_js : @ffi.Js
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/EventLog`.
pub fn[Payload, Ok, Err] EventDef::handler(
  self : EventDef[Payload, Ok, Err],
  f : (Payload) -> @Effect.Effect[Ok, Err, @Effect.NoEnv],
) -> EventHandler {
  let repr = from_event_def(self)
  {
    tag: repr.tag,
    fn_js: @ffi.js(fn(raw_payload : @ffi.Js) -> @ffi.Js {
      @ffi.js(f(raw_payload.cast()))
    }),
  }
}

///|
/// Service-ful `EventLog` projection handler requiring service environment `R`.
pub struct EventHandlerIn[R] {
  priv tag : String
  priv fn_js : @ffi.Js
  priv _phantom : R?
}

///|
/// Implement `self` with a service-ful event projection handler requiring `R`
/// (e.g. `HasSqlClient`, `HasHttpClient`, or custom state services).
///
/// - **Extension**: Service-ful EventLog handler constructor in `opraying/effect/EventLog`.
pub fn[Payload, Ok, Err, R] EventDef::handler_in(
  self : EventDef[Payload, Ok, Err],
  f : (Payload) -> @Effect.Effect[Ok, Err, R],
) -> EventHandlerIn[R] {
  let repr = from_event_def(self)
  {
    tag: repr.tag,
    fn_js: @ffi.js(fn(raw_payload : @ffi.Js) -> @ffi.Js {
      @ffi.js(f(raw_payload.cast()))
    }),
    _phantom: None,
  }
}

///|
/// Lift a `NoEnv` `EventHandler` into any service environment `R`.
///
/// - **Extension**: EventLog handler lifting combinator in `opraying/effect/EventLog`.
pub fn[R] EventHandler::lift(self : EventHandler) -> EventHandlerIn[R] {
  { tag: self.tag, fn_js: self.fn_js, _phantom: None, }
}

///|
/// Schema-bound `EventLog` group holding event specs and runtime schema slot.
pub struct EventGroup {
  priv specs : Array[@ffi.Js]
  priv schema_box : @ffi.Js
}

///|
/// - **Upstream**: `effect/eventlog/EventGroup.empty`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventGroup#empty
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventGroup.ts#L205
pub fn EventGroup::empty() -> EventGroup {
  { specs: [], schema_box: ffi_make_schema_box(), }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/EventLog`.
pub fn[Payload, Ok, Err] EventGroup::add(
  self : EventGroup,
  event : EventDef[Payload, Ok, Err],
) -> EventGroup {
  let repr = from_event_def(event)
  let next = self.specs.copy()
  next.push(repr.spec_js)
  { specs: next, schema_box: self.schema_box, }
}

///|
/// Build an in-memory `EventLog` + `EventJournal` layer running `handlers`
/// whenever events in `self` are written.
///
/// - **Upstream**: `effect/reactivity/Reactivity.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/reactivity/Reactivity#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/reactivity/Reactivity.ts#L469
pub fn[E, RIn] EventGroup::memory_layer_async(
  self : EventGroup,
  handlers : ArrayView[EventHandler],
) -> @Effect.Layer[@Effect.Provided[EventLog], E, RIn] {
  let specs = FixedArray::from_array(self.specs)
  let tags = FixedArray::makei(handlers.length(), fn(i) { handlers[i].tag })
  let fns = FixedArray::makei(handlers.length(), fn(i) { handlers[i].fn_js })
  let box_ = self.schema_box
  @Effect.Layer::unsafe_from_promise(fn() {
    ffi_event_log_import_memory_layer(box_, specs, tags, fns)
  })
}

///|
/// Build a service-ful in-memory `EventLog` + `EventJournal` layer whose
/// projection handlers require `RIn`, tracked in the returned `Layer`'s `RIn`.
///
/// - **Extension**: Service-ful in-memory EventLog layer builder in `opraying/effect/EventLog`.
pub fn[E, RIn] EventGroup::memory_layer_in_async(
  self : EventGroup,
  handlers : ArrayView[EventHandlerIn[RIn]],
) -> @Effect.Layer[@Effect.Provided[EventLog], E, RIn] {
  let specs = FixedArray::from_array(self.specs)
  let tags = FixedArray::makei(handlers.length(), fn(i) { handlers[i].tag })
  let fns = FixedArray::makei(handlers.length(), fn(i) { handlers[i].fn_js })
  let box_ = self.schema_box
  @Effect.Layer::unsafe_from_promise(fn() {
    ffi_event_log_import_memory_layer(box_, specs, tags, fns)
  })
}

///|
/// Outcome of `EventGroup::write_result` for events whose domain error `E` is
/// an arbitrary schema-decoded value (not necessarily a MoonBit `suberror`).
pub(all) enum EventLogFailure[E] {
  Domain(E)
  Journal(String)
  Unexpected(String)
}

///|
fn[Payload, Ok, Err, R : HasEventLog] EventGroup::write_raw(
  self : EventGroup,
  event : EventDef[Payload, Ok, Err],
  payload : Payload,
) -> @Effect.Effect[Ok, Error, R] {
  let repr = from_event_def(event)
  @Effect.gen(g => {
    let log = event_log().bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map_error(
        ffi_event_log_write(
          @ffi.js(log),
          self.schema_box,
          repr.tag,
          @ffi.js(payload),
        ),
        fn(e) {
          let err = @Effect.error_or_upstream_from_js(e, fn(_, _, _) { None })
          @ffi.js(err)
        },
      ),
    ).bind(g)
  })
}

///|
/// Append and project a typed event into the ambient `EventLog` when
/// `Err : Error` (a MoonBit `suberror`), preserving `Err` losslessly and
/// decoding journal/schema failures into `UpstreamError`.
/// For arbitrary non-`Error` domain errors, use `EventGroup::write_result`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/EventLog`.
pub fn[Payload, Ok, Err : Error, R : HasEventLog] EventGroup::write(
  self : EventGroup,
  event : EventDef[Payload, Ok, Err],
  payload : Payload,
) -> @Effect.Effect[Ok, Error, R] {
  let _err_witness : (@Effect.Effect[Unit, Err, @Effect.NoEnv]) -> @Effect.Effect[
    Unit,
    Error,
    @Effect.NoEnv,
  ] = @Effect.Effect::widen
  ignore(_err_witness)
  self.write_raw(event, payload)
}

///|
/// Append and project a typed event into the ambient `EventLog`, reifying
/// arbitrary schema-decoded domain errors (`Domain(Err)`) separately from
/// journal/schema errors (`Journal(String)`) and schema-mismatched errors
/// (`Unexpected(String)`).
///
/// - **Extension**: Typed domain-error-preserving event write in `opraying/effect/EventLog`.
pub fn[Payload, Ok, Err, E2, R : HasEventLog] EventGroup::write_result(
  self : EventGroup,
  event : EventDef[Payload, Ok, Err],
  payload : Payload,
) -> @Effect.Effect[Result[Ok, EventLogFailure[Err]], E2, R] {
  let repr = from_event_def(event)
  event_log().flat_map(fn(log) {
    let raw = ffi_event_log_write(
      @ffi.js(log),
      self.schema_box,
      repr.tag,
      @ffi.js(payload),
    )
    @Effect.unsafe_from_js(
      @ffi.ffi_match_effect(
        raw,
        @ffi.ffi_match_handlers(
          fn(e) {
            let fail_val : Result[Ok, EventLogFailure[Err]] = if ffi_is_event_journal_error(
                e,
              ) {
              Err(Journal(@ffi.ffi_error_message(e)))
            } else if ffi_el_matches_error(
                repr.spec_js,
                e,
                @ffi.ffi_schema_matches_value,
              ) {
              Err(Domain(e.cast()))
            } else {
              Err(Unexpected(@ffi.ffi_error_message(e)))
            }
            @ffi.ffi_succeed(@ffi.js(fail_val))
          },
          fn(a) {
            let ok_val : Result[Ok, EventLogFailure[Err]] = Ok(a.cast())
            @ffi.ffi_succeed(@ffi.js(ok_val))
          },
        ),
      ),
    )
  })
}

///|
/// Append and project an infallible (`NoError`) event. Because the contract
/// cannot fail with a domain error, any runtime failure is wrapped into
/// `UpstreamError` without passing raw values through `ffi_is_mbt_error`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/EventLog`.
pub fn[Payload, Ok, R : HasEventLog] EventGroup::write_infallible(
  self : EventGroup,
  event : EventDef[Payload, Ok, @Effect.NoError],
  payload : Payload,
) -> @Effect.Effect[Ok, Error, R] {
  let repr = from_event_def(event)
  @Effect.gen(g => {
    let log = event_log().bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map_error(
        ffi_event_log_write(
          @ffi.js(log),
          self.schema_box,
          repr.tag,
          @ffi.js(payload),
        ),
        fn(e) {
          let err : Error = @Effect.UpstreamError(
            tag=@ffi.ffi_error_tag(e).unwrap_or("EventLogError"),
            reason=@ffi.ffi_reason_tag(e),
            message=@ffi.ffi_error_message(e),
            raw=e.cast(),
          )
          @ffi.js(err)
        },
      ),
    ).bind(g)
  })
}

///|
#derive(Eq, Debug)
pub(all) struct JournalEntry {
  event : String
  primary_key : String
}

///|
pub extend JournalEntry with Eq::{equal, not_equal}

///|
pub extend JournalEntry with Debug::{to_repr}

///|
fn decode_journal_entries(raw : @ffi.Js) -> @ffi.Js {
  let arr : FixedArray[@ffi.Js] = raw.cast()
  let out = Array::makei(arr.length(), fn(i) {
    JournalEntry::{
      event: ffi_entry_event(arr[i]),
      primary_key: ffi_entry_primary_key(arr[i]),
    }
  })
  @ffi.js(out)
}

///|
fn map_event_log_error(eff : @ffi.Js) -> @ffi.Js {
  @ffi.ffi_map_error(eff, fn(e) {
    let err : Error = @Effect.UpstreamError(
      tag=@ffi.ffi_error_tag(e).unwrap_or("EventLogError"),
      reason=@ffi.ffi_reason_tag(e),
      message=@ffi.ffi_error_message(e),
      raw=e.cast(),
    )
    @ffi.js(err)
  })
}

///|
/// Read all committed journal entries from `self`.
///
/// - **Upstream**: `effect/eventlog/EventLog.EventLog.entries`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventLog#EventLog
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventLog.ts#L110
pub fn[R] EventLog::entries(
  self : EventLog,
) -> @Effect.Effect[Array[JournalEntry], Error, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      map_event_log_error(ffi_event_log_entries(@ffi.js(self))),
      decode_journal_entries,
    ),
  )
}

///|
/// Destroy all entries stored by this `EventLog` instance.
///
/// - **Upstream**: `effect/eventlog/EventLog.EventLog.destroy`
pub fn[R] EventLog::destroy(self : EventLog) -> @Effect.Effect[Unit, Error, R] {
  @Effect.unsafe_from_js(
    map_event_log_error(ffi_event_log_destroy(@ffi.js(self))),
  )
}

///|
/// Read all entries currently stored in this `EventJournal`.
///
/// - **Upstream**: `effect/eventlog/EventJournal.EventJournal.entries`
pub fn[R] EventJournal::entries(
  self : EventJournal,
) -> @Effect.Effect[Array[JournalEntry], Error, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      map_event_log_error(ffi_event_journal_entries(@ffi.js(self))),
      decode_journal_entries,
    ),
  )
}

///|
/// Destroy all entries in this `EventJournal`.
///
/// - **Upstream**: `effect/eventlog/EventJournal.EventJournal.destroy`
pub fn[R] EventJournal::destroy(
  self : EventJournal,
) -> @Effect.Effect[Unit, Error, R] {
  @Effect.unsafe_from_js(
    map_event_log_error(ffi_event_journal_destroy(@ffi.js(self))),
  )
}

///|
/// Encryption identity handle (`EventLogEncryptionIdentity`).
///
/// - **Extension**: Handle alias for `EventLogEncryption.generateIdentity`.
#external
pub type EventLogEncryptionIdentity

///|
/// EventLog identity handle (`EventLogIdentity`).
///
/// - **Extension**: Handle alias for `EventLog` identity helpers.
#external
pub type EventLogIdentity

///|
/// Session-auth identity handle (`EventLogSessionAuthIdentity`).
///
/// - **Extension**: Handle alias for `EventLogSessionAuth` identity helpers.
#external
pub type EventLogSessionAuthIdentity

///|
/// Generate a fresh encryption identity (`publicKey` + `privateKey`).
///
/// - **Upstream**: `effect/eventlog/EventLogEncryption.EventLogEncryption.generateIdentity`
pub fn[E, R] EventLogEncryption::generate_identity(
  self : EventLogEncryption,
) -> @Effect.Effect[EventLogEncryptionIdentity, E, R] {
  @Effect.unsafe_from_js(ffi_encryption_generate_identity(@ffi.js(self)))
}

// ---- Shared internal helpers ------------------------------------------------

///|
fn try_decode_union_none(_raw : @Effect.RawError) -> Error? {
  None
}

///|
fn import_effect(thunk : () -> @ffi.Js) -> @ffi.Js {
  ffi_effect_flatten(ffi_effect_promise(thunk))
}

///|
fn[T] decode_js_array(raw : @ffi.Js) -> Array[T] {
  let arr : FixedArray[T] = raw.cast()
  Array::from_fixed_array(arr)
}

///|
fn[T] opt_from_js(raw : @ffi.Js) -> T? {
  if ffi_is_nullish(raw) {
    None
  } else {
    Some(raw.cast())
  }
}

///|
fn new_tagged_error(tag : String, fields : Array[(String, @ffi.Js)]) -> @ffi.Js {
  let ctor = ffi_data_tagged_error(tag)
  let obj = ffi_empty_obj()
  for kv in fields {
    ffi_obj_set(obj, kv.0, kv.1)
  }
  ffi_construct_tagged_error(ctor, obj)
}

///|
fn[Err] error_from_upstream(err : @Effect.UpstreamError, tag : String) -> Err? {
  match err {
    @Effect.UpstreamError(raw~, ..) =>
      if ffi_predicate_is_tagged(@ffi.js(raw), tag) {
        Some(@ffi.js(raw).cast())
      } else {
        None
      }
  }
}

// ---- Identity / Entry / Branded Id extensions -------------------------------

///|
/// Redacted byte slice (`effect/Redacted.Redacted<Uint8Array>`).
///
/// - **Extension**: Redacted `Bytes` wrapper for `EventLog.Identity.privateKey`.
#external
pub type RedactedBytes

///|
/// Wrap `bytes` in a `RedactedBytes` handle.
///
/// - **Extension**: Constructor for `RedactedBytes`.
pub fn RedactedBytes::make(bytes : Bytes) -> RedactedBytes {
  ffi_redacted_make(bytes)
}

///|
/// Extract the underlying `Bytes` from a `RedactedBytes` handle.
///
/// - **Extension**: Value accessor for `RedactedBytes`.
pub fn RedactedBytes::value(self : RedactedBytes) -> Bytes {
  ffi_redacted_value(self)
}

///|
/// Construct an `Identity` from a `publicKey` and redacted `privateKey`.
///
/// - **Extension**: Constructor for `Identity`.
pub fn Identity::make(
  public_key~ : String,
  private_key~ : RedactedBytes,
) -> Identity {
  ffi_identity_make(public_key, private_key)
}

///|
/// Read the `publicKey` of this `Identity`.
///
/// - **Upstream**: `effect/eventlog/EventLog.Identity.publicKey`
pub fn Identity::public_key(self : Identity) -> String {
  ffi_identity_public_key(self)
}

///|
/// Read the redacted `privateKey` of this `Identity`.
///
/// - **Upstream**: `effect/eventlog/EventLog.Identity.privateKey`
pub fn Identity::private_key(self : Identity) -> RedactedBytes {
  ffi_identity_private_key(self)
}

///|
/// Convert an `EventLogEncryptionIdentity` to an `Identity`.
///
/// - **Extension**: Identity view conversion in `opraying/effect/EventLog`.
pub fn EventLogEncryptionIdentity::to_identity(
  self : EventLogEncryptionIdentity,
) -> Identity {
  @ffi.js(self).cast()
}

///|
/// View an `Identity` as an `EventLogIdentity`.
///
/// - **Extension**: Identity view conversion in `opraying/effect/EventLog`.
pub fn Identity::to_log_identity(self : Identity) -> EventLogIdentity {
  @ffi.js(self).cast()
}

///|
/// View an `Identity` as an `EventLogEncryptionIdentity`.
///
/// - **Extension**: Identity view conversion in `opraying/effect/EventLog`.
pub fn Identity::to_encryption_identity(
  self : Identity,
) -> EventLogEncryptionIdentity {
  @ffi.js(self).cast()
}

///|
/// View an `Identity` as an `EventLogSessionAuthIdentity`.
///
/// - **Extension**: Identity view conversion in `opraying/effect/EventLog`.
pub fn Identity::to_session_auth_identity(
  self : Identity,
) -> EventLogSessionAuthIdentity {
  @ffi.js(self).cast()
}

///|
/// View a `EventLogDecodeIdentityStringOut` as an `Identity`.
///
/// - **Extension**: Identity view conversion in `opraying/effect/EventLog`.
pub fn EventLogDecodeIdentityStringOut::to_identity(
  self : EventLogDecodeIdentityStringOut,
) -> Identity {
  @ffi.js(self).cast()
}

///|
/// Construct a `StoreId` from a string identifier.
///
/// - **Extension**: Constructor for `StoreId`.
pub fn StoreId::make(id : String) -> StoreId {
  @ffi.js(id).cast()
}

///|
/// Read the raw string value of a `StoreId`.
///
/// - **Extension**: Accessor for `StoreId`.
pub fn StoreId::value(self : StoreId) -> String {
  @ffi.js(self).cast()
}

///|
/// Construct a `RemoteId` from raw UUID bytes.
///
/// - **Extension**: Constructor for `RemoteId`.
pub fn RemoteId::from_bytes(bytes : Bytes) -> RemoteId {
  @ffi.js(bytes).cast()
}

///|
/// Read the raw UUID bytes of a `RemoteId`.
///
/// - **Extension**: Accessor for `RemoteId`.
pub fn RemoteId::bytes(self : RemoteId) -> Bytes {
  @ffi.js(self).cast()
}

///|
/// Read the raw UUID bytes of an `EntryId`.
///
/// - **Extension**: Accessor for `EntryId`.
pub fn EntryId::bytes(self : EntryId) -> Bytes {
  @ffi.js(self).cast()
}

///|
/// Read the `id` of an `Entry`.
///
/// - **Extension**: Field getter for `Entry.id`.
pub fn Entry::id(self : Entry) -> EntryId {
  ffi_entry_id(self)
}

///|
/// Read the `event` tag of an `Entry`.
///
/// - **Extension**: Field getter for `Entry.event`.
pub fn Entry::event(self : Entry) -> String {
  ffi_entry_event(@ffi.js(self))
}

///|
/// Read the `primaryKey` of an `Entry`.
///
/// - **Extension**: Field getter for `Entry.primaryKey`.
pub fn Entry::primary_key(self : Entry) -> String {
  ffi_entry_primary_key(@ffi.js(self))
}

///|
/// Read the encoded binary `payload` of an `Entry`.
///
/// - **Extension**: Field getter for `Entry.payload`.
pub fn Entry::payload(self : Entry) -> Bytes {
  ffi_entry_payload(self)
}

///|
/// Read the string UUID of an `Entry`.
///
/// - **Extension**: Getter for `Entry.idString`.
pub fn Entry::id_string(self : Entry) -> String {
  ffi_entry_id_string(self)
}

///|
/// Read the creation epoch milliseconds encoded in `Entry.id`.
///
/// - **Extension**: Getter for `Entry.createdAtMillis`.
pub fn Entry::created_at_millis(self : Entry) -> Double {
  ffi_entry_created_at_millis(self)
}

///|
/// Construct a `RemoteEntry` pairing `remote_sequence` and `entry`.
///
/// - **Extension**: Constructor for `RemoteEntry`.
pub fn RemoteEntry::make(
  remote_sequence : Double,
  entry : Entry,
) -> RemoteEntry {
  ffi_make_remote_entry(remote_sequence, entry)
}

// ---- EventGroup additions ---------------------------------------------------

///|
/// Type-erased event specification stored inside an `EventGroup`.
///
/// - **Extension**: Type-erased `Event.Any` handle returned by `EventGroup::events`.
#external
pub type EventSpec

///|
/// Read the event tag of an `EventSpec`.
///
/// - **Extension**: Tag accessor for `EventSpec`.
pub fn EventSpec::tag(self : EventSpec) -> String {
  ffi_spec_tag(@ffi.js(self))
}

///|
/// Add an error schema to every event currently in `self`.
///
/// - **Upstream**: `effect/eventlog/EventGroup.EventGroup.addError`
pub fn[Err, EEnc] EventGroup::add_error(
  self : EventGroup,
  error : @Schema.Schema[Err, EEnc],
) -> EventGroup {
  let err_js = @ffi.js(error)
  let next = self.specs.map(fn(s) {
    ffi_spec_with_error(s, err_js, ffi_schema_union)
  })
  { specs: next, schema_box: self.schema_box, }
}

///|
/// Return all event definitions registered in `self`, keyed by event tag.
///
/// - **Upstream**: `effect/eventlog/EventGroup.EventGroup.events`
pub fn EventGroup::events(self : EventGroup) -> Map[String, EventSpec] {
  let out : Map[String, EventSpec] = Map([])
  for s in self.specs {
    let ev : EventSpec = s.cast()
    out[ev.tag()] = ev
  }
  out
}

///|
/// Convert this `EventGroup` into a raw JS `EventGroupRaw` handle.
///
/// - **Extension**: Builder converting `EventGroup` to `EventGroupRaw`.
pub fn EventGroup::to_raw(self : EventGroup) -> EventGroupRaw {
  ffi_make_event_group_raw(FixedArray::from_array(self.specs), ffi_event_make)
}

///|
/// Build an `EventLogSchema` from this `EventGroup`.
///
/// - **Extension**: Synchronous `EventLogSchema` builder from `EventGroup`.
pub fn EventGroup::to_schema(self : EventGroup) -> EventLogSchema {
  ffi_event_log_schema_from_group(self.to_raw())
}

// ---- EventJournal additions -------------------------------------------------

///|
/// Error raised by `EventJournal` operations (`effect/eventlog/EventJournal.EventJournalError`).
///
/// - **Upstream**: `effect/eventlog/EventJournal.EventJournalError`
#external
pub type EventJournalError

///|
/// Construct an `EventJournalError` instance.
///
/// - **Upstream**: `effect/eventlog/EventJournal.EventJournalError`
pub fn EventJournalError::make(
  method_name~ : String,
  cause? : String,
) -> EventJournalError {
  let fields : Array[(String, @ffi.Js)] = [("method", @ffi.js(method_name))]
  if cause is Some(c) {
    fields.push(("cause", @ffi.js(c)))
  }
  ffi_mark_event_journal_error(new_tagged_error("EventJournalError", fields)).cast()
}

///|
/// Extract an `EventJournalError` from an `@Effect.UpstreamError` if its tag matches.
///
/// - **Extension**: Narrow `@Effect.UpstreamError` to `EventJournalError`.
pub fn EventJournalError::from_upstream(
  err : @Effect.UpstreamError,
) -> EventJournalError? {
  error_from_upstream(err, "EventJournalError")
}

///|
/// Return `true` when `u` is an `EventJournalError`.
///
/// - **Extension**: Runtime type guard for `EventJournalError`.
pub fn[A] EventJournalError::is_instance(u : A) -> Bool {
  ffi_is_event_journal_error(@ffi.js(u))
}

///|
/// Read the `method` name recorded on this `EventJournalError`.
///
/// - **Extension**: Field getter for `EventJournalError.method`.
pub fn EventJournalError::method_name(self : EventJournalError) -> String {
  ffi_get_prop_str_or(@ffi.js(self), "method", "")
}

///|
/// Read the error `message` of this `EventJournalError`.
///
/// - **Extension**: Message getter for `EventJournalError`.
pub fn EventJournalError::message(self : EventJournalError) -> String {
  @ffi.ffi_error_message(@ffi.js(self))
}

///|
/// Unboxed `Entry` field record used by `event_journal_entry_fields` and `event_journal_entry_from_fields`.
///
/// - **Extension**: Raw `Entry` fields handle in `opraying/effect/EventLog`.
#external
pub type EntryFieldsValue

///|
/// Construct an `EntryFieldsValue`.
///
/// - **Extension**: Constructor for `EntryFieldsValue`.
pub fn EntryFieldsValue::make(
  id~ : EntryId,
  event~ : String,
  primary_key~ : String,
  payload~ : Bytes,
) -> EntryFieldsValue {
  ffi_make_entry_fields_value(id, event, primary_key, payload)
}

///|
/// Read `id` from `EntryFieldsValue`.
///
/// - **Extension**: Field getter for `EntryFieldsValue.id`.
pub fn EntryFieldsValue::id(self : EntryFieldsValue) -> EntryId {
  ffi_entry_fields_id(self)
}

///|
/// Read `event` from `EntryFieldsValue`.
///
/// - **Extension**: Field getter for `EntryFieldsValue.event`.
pub fn EntryFieldsValue::event(self : EntryFieldsValue) -> String {
  ffi_entry_fields_event(self)
}

///|
/// Read `primaryKey` from `EntryFieldsValue`.
///
/// - **Extension**: Field getter for `EntryFieldsValue.primaryKey`.
pub fn EntryFieldsValue::primary_key(self : EntryFieldsValue) -> String {
  ffi_entry_fields_primary_key(self)
}

///|
/// Read `payload` from `EntryFieldsValue`.
///
/// - **Extension**: Field getter for `EntryFieldsValue.payload`.
pub fn EntryFieldsValue::payload(self : EntryFieldsValue) -> Bytes {
  ffi_entry_fields_payload(self)
}

///|
/// Schema for raw `Entry` fields (`id`, `event`, `primaryKey`, `payload`).
///
/// - **Upstream**: `effect/eventlog/EventJournal.EntryFields`
pub fn event_journal_entry_fields() -> @Schema.Schema[
  EntryFieldsValue,
  @Schema.Wire,
] {
  let u8 = ffi_schema_instance_of(ffi_uint8_array_ctor())
  let eid = ffi_schema_brand("effect/eventlog/EventJournal/EntryId")(u8)
  let fields = ffi_empty_obj()
  ffi_obj_set(fields, "id", eid)
  ffi_obj_set(fields, "event", @ffi.js(@Schema.string()))
  ffi_obj_set(fields, "primaryKey", @ffi.js(@Schema.string()))
  ffi_obj_set(fields, "payload", u8)
  ffi_schema_struct(fields).cast()
}

///|
/// Construct a trusted `Entry` from validated `EntryFieldsValue`.
///
/// - **Upstream**: `effect/eventlog/EventJournal.entryFromFields`
pub fn event_journal_entry_from_fields(fields : EntryFieldsValue) -> Entry {
  ffi_event_journal_entry_from_fields(fields)
}

///|
/// Remote upload acknowledgement pairing an `EntryId` and assigned remote sequence.
///
/// - **Extension**: `RemoteAck` record for `EventJournal.writeRemoteAcks` and `advanceSequence`.
pub(all) struct RemoteAck {
  entry_id : EntryId
  sequence : Double
}

///|
/// Input entry specification for `EventJournal::write_many` and `event_journal_make_entries`.
///
/// - **Extension**: Uncommitted entry descriptor for `EventJournal`.
pub(all) struct EntryInput {
  event : String
  primary_key : String
  payload : Bytes
}

///|
/// Conflict pair delivered to `EventJournal::write_from_remote`'s `effect` callback.
///
/// - **Extension**: Entry + conflict entries record for `EventJournal.writeFromRemote`.
pub(all) struct ConflictEntry {
  entry : Entry
  conflicts : Array[Entry]
}

///|
/// Result returned by `EventJournal::write_from_remote`.
///
/// - **Extension**: Result record for `EventJournal.writeFromRemote`.
pub(all) struct WriteFromRemoteResult {
  duplicate_entries : Array[Entry]
}

///|
/// Advance a remote cursor across contiguous acknowledgements without skipping gaps.
///
/// - **Upstream**: `effect/eventlog/EventJournal.advanceSequence`
pub fn event_journal_advance_sequence(
  next : Double,
  acks : ArrayView[RemoteAck],
  first_sequence? : Double,
) -> Double {
  let ack_js = FixedArray::makei(acks.length(), fn(i) {
    ffi_make_remote_ack(acks[i].entry_id, acks[i].sequence)
  })
  ffi_event_journal_advance_sequence(
    next,
    ack_js,
    match first_sequence {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    },
  )
}

///|
/// Create ascending `Entry` values after every id in `after`.
///
/// - **Upstream**: `effect/eventlog/EventJournal.makeEntries`
pub fn[R] event_journal_make_entries(
  entries : ArrayView[EntryInput],
  after : ArrayView[EntryId],
) -> @Effect.Effect[Array[Entry], @Effect.UpstreamError, R] {
  let entry_js = FixedArray::makei(entries.length(), fn(i) {
    let e = entries[i]
    ffi_make_entry_input(e.event, e.primary_key, e.payload)
  })
  let after_js = FixedArray::from_array(after)
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(ffi_event_journal_make_entries(entry_js, after_js), fn(raw) {
        let out : Array[Entry] = decode_js_array(raw)
        @ffi.js(out)
      }),
    ),
  )
}

///|
/// Compute the next remote sequence number after `entries`.
///
/// - **Upstream**: `effect/eventlog/EventJournal.nextSequenceAfter`
pub fn event_journal_next_sequence_after(
  entries : ArrayView[RemoteEntry],
  next? : Double,
) -> Double {
  ffi_event_journal_next_sequence_after(
    FixedArray::from_array(entries),
    match next {
      Some(v) => @ffi.js(v)
      None => @ffi.ffi_undefined()
    },
  )
}

///|
/// Clock service handle accepted by `event_journal_warn_if_ahead`.
///
/// - **Extension**: Clock wrapper for `EventJournal.warnIfAhead`.
#external
pub type JournalClock

///|
/// Construct a `JournalClock` from a millisecond time callback.
///
/// - **Extension**: Constructor for `JournalClock`.
pub fn JournalClock::make(now_millis : () -> Double) -> JournalClock {
  ffi_make_journal_clock(now_millis)
}

///|
/// Log a warning if any imported `EntryId` timestamp is significantly ahead of `clock`.
///
/// - **Upstream**: `effect/eventlog/EventJournal.warnIfAhead`
pub fn[E, R] event_journal_warn_if_ahead(
  clock : JournalClock,
  ids : ArrayView[EntryId],
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    ffi_event_journal_warn_if_ahead(clock, FixedArray::from_array(ids)),
  )
}

///|
/// Create an in-memory `EventJournal` service.
///
/// - **Upstream**: `effect/eventlog/EventJournal.makeMemory`
pub fn[E, R] event_journal_make_memory() -> @Effect.Effect[EventJournal, E, R] {
  @Effect.unsafe_from_js(import_effect(ffi_import_event_journal_make_memory))
}

///|
/// Subscription to local `Entry` changes produced by `EventJournal::changes`.
///
/// - **Extension**: PubSub subscription handle for `Entry`.
#external
pub type EntrySubscription

///|
/// Take the next committed `Entry` from `self`.
///
/// - **Extension**: `PubSub.take` wrapper for `EntrySubscription`.
pub fn[E, R] EntrySubscription::take(
  self : EntrySubscription,
) -> @Effect.Effect[Entry, E, R] {
  @Effect.unsafe_from_js(ffi_pubsub_take(self))
}

///|
/// Take all currently queued `Entry` values from `self`.
///
/// - **Extension**: `PubSub.takeAll` wrapper for `EntrySubscription`.
pub fn[E, R] EntrySubscription::take_all(
  self : EntrySubscription,
) -> @Effect.Effect[Array[Entry], E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_pubsub_take_all(self), fn(raw) {
      let arr : FixedArray[Entry] = raw.cast()
      @ffi.js(Array::from_fixed_array(arr))
    }),
  )
}

///|
/// Subscribe to local `Entry` commits on this `EventJournal`.
///
/// - **Upstream**: `effect/eventlog/EventJournal.EventJournal.changes`
pub fn[E, R : @Effect.HasScope] EventJournal::changes(
  self : EventJournal,
) -> @Effect.Effect[EntrySubscription, E, R] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  @Effect.unsafe_from_js(ffi_event_journal_changes(self))
}

///|
/// Look up entries by their `EntryId`s, preserving input order (`None` when absent).
///
/// - **Upstream**: `effect/eventlog/EventJournal.EventJournal.entriesById`
pub fn[R] EventJournal::entries_by_id(
  self : EventJournal,
  ids : ArrayView[EntryId],
) -> @Effect.Effect[Array[Entry?], @Effect.UpstreamError, R] {
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        ffi_event_journal_entries_by_id(self, FixedArray::from_array(ids)),
        fn(raw) {
          let arr : FixedArray[@ffi.Js] = raw.cast()
          let out = Array::makei(arr.length(), fn(i) {
            if ffi_is_nullish(arr[i]) {
              None
            } else {
              Some((arr[i].cast() : Entry))
            }
          })
          @ffi.js(out)
        },
      ),
    ),
  )
}

///|
/// Read the next unused sequence number for `remote_id`.
///
/// - **Upstream**: `effect/eventlog/EventJournal.EventJournal.nextRemoteSequence`
pub fn[R] EventJournal::next_remote_sequence(
  self : EventJournal,
  remote_id : RemoteId,
) -> @Effect.Effect[Double, @Effect.UpstreamError, R] {
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      ffi_event_journal_next_remote_sequence(self, remote_id),
    ),
  )
}

///|
/// Run `effect` while holding the per-`store_id` journal lock.
///
/// - **Upstream**: `effect/eventlog/EventJournal.EventJournal.withLock`
pub fn[A, E, R] EventJournal::with_lock(
  self : EventJournal,
  store_id : StoreId,
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(
    ffi_event_journal_with_lock(self, store_id, @ffi.js(effect)),
  )
}

///|
/// Run `f` with uncommitted entries for `remote_id`, returning `None` if none exist.
///
/// - **Upstream**: `effect/eventlog/EventJournal.EventJournal.withRemoteUncommited`
pub fn[A, R] EventJournal::with_remote_uncommited(
  self : EventJournal,
  remote_id : RemoteId,
  f : (Array[Entry]) -> @Effect.Effect[A, Error, R],
) -> @Effect.Effect[A?, Error, R] {
  @Effect.Effect::decode_error_or_upstream_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        ffi_event_journal_with_remote_uncommited(self, remote_id, fn(arr) {
          @ffi.js(f(Array::from_fixed_array(arr)))
        }),
        fn(opt_js) {
          let res : A? = if ffi_option_is_some(opt_js) {
            Some(ffi_option_value(opt_js).cast())
          } else {
            None
          }
          @ffi.js(res)
        },
      ),
    ),
    try_decode_union_none,
  )
}

///|
/// Write one entry to the journal, committing only if `effect` succeeds.
///
/// - **Upstream**: `effect/eventlog/EventJournal.EventJournal.write`
pub fn[A, R] EventJournal::write(
  self : EventJournal,
  event~ : String,
  primary_key~ : String,
  payload~ : Bytes,
  effect : (Entry) -> @Effect.Effect[A, Error, R],
) -> @Effect.Effect[A, Error, R] {
  @Effect.Effect::decode_error_or_upstream_raw(
    @Effect.unsafe_from_js(
      ffi_event_journal_write(self, event, primary_key, payload, fn(entry) {
        @ffi.js(effect(entry))
      }),
    ),
    try_decode_union_none,
  )
}

///|
/// Write multiple entries atomically, committing only if `effect` succeeds.
///
/// - **Upstream**: `effect/eventlog/EventJournal.EventJournal.writeMany`
pub fn[A, R] EventJournal::write_many(
  self : EventJournal,
  entries : ArrayView[EntryInput],
  effect : (Array[Entry]) -> @Effect.Effect[A, Error, R],
) -> @Effect.Effect[A, Error, R] {
  let entry_js = FixedArray::makei(entries.length(), fn(i) {
    let e = entries[i]
    ffi_make_entry_input(e.event, e.primary_key, e.payload)
  })
  @Effect.Effect::decode_error_or_upstream_raw(
    @Effect.unsafe_from_js(
      ffi_event_journal_write_many(self, entry_js, fn(written) {
        @ffi.js(effect(Array::from_fixed_array(written)))
      }),
    ),
    try_decode_union_none,
  )
}

///|
/// Import and commit entries from a remote source, optionally compacting uncommitted entries.
///
/// - **Upstream**: `effect/eventlog/EventJournal.EventJournal.writeFromRemote`
pub fn[R] EventJournal::write_from_remote(
  self : EventJournal,
  remote_id~ : RemoteId,
  entries~ : ArrayView[RemoteEntry],
  compact? : (Array[RemoteEntry]) -> @Effect.Effect[
    Array[Entry],
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ],
  effect~ : (Array[ConflictEntry]) -> @Effect.Effect[
    Unit,
    @Effect.UpstreamError,
    @Effect.NoEnv,
  ],
) -> @Effect.Effect[WriteFromRemoteResult, @Effect.UpstreamError, R] {
  let compact_js = match compact {
    Some(cf) =>
      @ffi.js(fn(uncommitted : FixedArray[RemoteEntry]) -> @ffi.Js {
        @ffi.ffi_map(@ffi.js(cf(Array::from_fixed_array(uncommitted))), fn(
          arr_js,
        ) {
          let arr : Array[Entry] = arr_js.cast()
          @ffi.js(FixedArray::from_array(arr))
        })
      })
    None => @ffi.ffi_undefined()
  }
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        ffi_event_journal_write_from_remote(
          self,
          remote_id,
          FixedArray::from_array(entries),
          compact_js,
          fn(raw_conflicts) {
            let items = Array::makei(raw_conflicts.length(), fn(i) {
              let item = raw_conflicts[i]
              ConflictEntry::{
                entry: ffi_conflict_entry(item),
                conflicts: Array::from_fixed_array(ffi_conflict_conflicts(item)),
              }
            })
            @ffi.js(effect(items))
          },
        ),
        fn(raw) {
          @ffi.js(WriteFromRemoteResult::{
            duplicate_entries: Array::from_fixed_array(
              ffi_write_from_remote_duplicates(raw),
            ),
          })
        },
      ),
    ),
  )
}

///|
/// Record remote upload acknowledgements for `remote_id`.
///
/// - **Upstream**: `effect/eventlog/EventJournal.EventJournal.writeRemoteAcks`
pub fn[R] EventJournal::write_remote_acks(
  self : EventJournal,
  remote_id~ : RemoteId,
  acks~ : ArrayView[RemoteAck],
  first_sequence? : Double,
) -> @Effect.Effect[Unit, @Effect.UpstreamError, R] {
  let ack_js = FixedArray::makei(acks.length(), fn(i) {
    ffi_make_remote_ack(acks[i].entry_id, acks[i].sequence)
  })
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      ffi_event_journal_write_remote_acks(
        self,
        remote_id,
        ack_js,
        match first_sequence {
          Some(v) => @ffi.js(v)
          None => @ffi.ffi_undefined()
        },
      ),
    ),
  )
}

// ---- EventLog & Registry additions ------------------------------------------

///|
/// Schema for an event-log identity (`publicKey` + base64-encoded redacted `privateKey`).
///
/// - **Upstream**: `effect/eventlog/EventLog.IdentitySchema`
pub fn event_log_identity_schema() -> @Schema.Schema[
  EventLogIdentity,
  @Schema.Wire,
] {
  let u8 = ffi_schema_instance_of(ffi_uint8_array_ctor())
  let b64_to_u8 = ffi_schema_decode_to(
    u8,
    ffi_make_decode_to_opts(
      ffi_schema_getter_transform(ffi_decode_base64_to_bytes),
      ffi_schema_getter_transform(ffi_encode_bytes_to_base64),
    ),
  )(@ffi.js(@Schema.string()))
  let redacted_u8 = ffi_schema_decode_to(
    ffi_schema_redacted(u8),
    ffi_make_decode_to_opts(
      ffi_schema_getter_transform(fn(v) { @ffi.js(ffi_redacted_make(v.cast())) }),
      ffi_schema_getter_transform(fn(v) {
        @ffi.js(ffi_redacted_value(v.cast()))
      }),
    ),
  )(b64_to_u8)
  let fields = ffi_empty_obj()
  ffi_obj_set(fields, "publicKey", @ffi.js(@Schema.string()))
  ffi_obj_set(fields, "privateKey", redacted_u8)
  ffi_schema_struct(fields).cast()
}

///|
/// Outcome of running `EventLog::compact` for one remote replica.
///
/// - **Extension**: Compaction summary record for `EventLog.compact`.
pub(all) struct CompactResult {
  remote_id : RemoteId
  result : String
}

///|
/// Run one remote compaction pass across registered remotes (or only `remote_id`).
///
/// - **Upstream**: `effect/eventlog/EventLog.EventLog.compact`
pub fn[R] EventLog::compact(
  self : EventLog,
  remote_id? : RemoteId,
) -> @Effect.Effect[Array[CompactResult], Error, R] {
  let rid = match remote_id {
    Some(r) => @ffi.js(r)
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_from_js(
    @ffi.ffi_map(map_event_log_error(ffi_event_log_compact(self, rid)), fn(
      raw,
    ) {
      let arr : FixedArray[@ffi.Js] = raw.cast()
      let out = Array::makei(arr.length(), fn(i) {
        CompactResult::{
          remote_id: ffi_compact_result_remote_id(arr[i]),
          result: ffi_compact_result_status(arr[i]),
        }
      })
      @ffi.js(out)
    }),
  )
}

///|
/// Opaque item passed to `EventLog::write_many`.
///
/// - **Extension**: Tagged write item for `EventLog.writeMany`.
#external
pub type EventWriteItem

///|
/// Construct an `EventWriteItem` for `self` and `payload`.
///
/// - **Extension**: Constructor for `EventWriteItem`.
pub fn[Payload, Ok, Err] EventDef::write_item(
  self : EventDef[Payload, Ok, Err],
  payload : Payload,
) -> EventWriteItem {
  let repr = from_event_def(self)
  ffi_make_write_item(repr.tag, @ffi.js(payload))
}

///|
/// Untyped result item returned by `EventLog::write_many`.
///
/// - **Extension**: Result element wrapper for `EventLog.writeMany`.
#external
pub type EventWriteResult

///|
/// Decode this `EventWriteResult` as a `Json` value.
///
/// - **Extension**: `Json` converter for `EventWriteResult`.
pub fn EventWriteResult::to_json(self : EventWriteResult) -> Json {
  @ffi.ffi_js_to_json(@ffi.js(self))
}

///|
/// Decode this `EventWriteResult` as a `String` when the handler returned a string.
///
/// - **Extension**: Typed accessor for `EventWriteResult`.
pub fn EventWriteResult::as_string(self : EventWriteResult) -> String? {
  if self.to_json() is String(s) {
    Some(s)
  } else {
    None
  }
}

///|
/// Decode this `EventWriteResult` as a `Double` when the handler returned a number.
///
/// - **Extension**: Typed accessor for `EventWriteResult`.
pub fn EventWriteResult::as_number(self : EventWriteResult) -> Double? {
  if self.to_json() is Number(n, ..) {
    Some(n)
  } else {
    None
  }
}

///|
/// Write multiple events atomically under one journal lock and handler transaction.
///
/// - **Upstream**: `effect/eventlog/EventLog.EventLog.writeMany`
pub fn[R] EventLog::write_many(
  self : EventLog,
  schema : EventLogSchema,
  events : ArrayView[EventWriteItem],
) -> @Effect.Effect[Array[EventWriteResult], Error, R] {
  @Effect.Effect::decode_error_or_upstream_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        ffi_event_log_write_many(self, schema, FixedArray::from_array(events)),
        fn(raw) {
          let arr : FixedArray[EventWriteResult] = raw.cast()
          @ffi.js(Array::from_fixed_array(arr))
        },
      ),
    ),
    try_decode_union_none,
  )
}

///|
/// Write multiple payloads for `event` atomically into the ambient `EventLog`.
///
/// - **Extension**: Typed homogeneous batch write helper on `EventGroup`.
pub fn[Payload, Ok, R : HasEventLog] EventGroup::write_many_infallible(
  self : EventGroup,
  event : EventDef[Payload, Ok, @Effect.NoError],
  payloads : ArrayView[Payload],
) -> @Effect.Effect[Array[Ok], Error, R] {
  let repr = from_event_def(event)
  let items = FixedArray::makei(payloads.length(), fn(i) {
    ffi_make_write_item(repr.tag, @ffi.js(payloads[i]))
  })
  @Effect.gen(g => {
    let log = event_log().bind(g)
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        map_event_log_error(
          ffi_event_log_write_many_box(log, self.schema_box, items),
        ),
        fn(raw) {
          let arr : FixedArray[Ok] = raw.cast()
          @ffi.js(Array::from_fixed_array(arr))
        },
      ),
    ).bind(g)
  })
}

///|
/// EventLog `Registry` service (`effect/eventlog/EventLog.Registry`).
///
/// - **Upstream**: `effect/eventlog/EventLog.Registry`
#external
pub type Registry

///|
pub impl @Effect.ServiceTag for Registry with fn service_id() {
  "effect/eventlog/EventLog/Registry"
}

///|
pub extend Registry with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasRegistry {
  fn registry_cap(Self) -> @Effect.Provided[Registry]
}

///|
pub impl HasRegistry for @Effect.Provided[Registry] with fn registry_cap(self) {
  self
}

///|
/// Retrieve `Registry` from the Effect environment.
///
/// - **Upstream**: `effect/eventlog/EventLog.Registry`
pub fn[E, R : HasRegistry] registry() -> @Effect.Effect[Registry, E, R] {
  let _cap : (R) -> @Effect.Provided[Registry] = HasRegistry::registry_cap
  ignore(_cap)
  @Effect.service(HasRegistry::registry_cap)
}

///|
/// Build a `Layer` providing `Registry` (`effect/eventlog/EventLog.layerRegistry`).
///
/// - **Extension**: Typed `Provided[Registry]` layer constructor in `opraying/effect/EventLog`.
pub fn[E, RIn] registry_layer() -> @Effect.Layer[
  @Effect.Provided[Registry],
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_layer_registry)
}

///|
/// Registered handler entry inside `Registry` (`Handlers.Item<any>`).
///
/// - **Extension**: Handler entry handle for `Registry::register_handler_unsafe` and `Registry::handlers`.
#external
pub type RegistryHandlerItem

///|
/// Construct a `RegistryHandlerItem` for an `EventDef` and handler callback.
///
/// - **Extension**: Constructor for `RegistryHandlerItem`.
pub fn[Payload, Ok, Err] RegistryHandlerItem::make(
  event : EventDef[Payload, Ok, Err],
  handler : (Payload) -> @Effect.Effect[Ok, Err, @Effect.NoEnv],
) -> RegistryHandlerItem {
  let repr = from_event_def(event)
  ffi_make_registry_handler_item(
    repr.spec_js,
    ffi_event_make,
    ffi_context_empty(),
    fn(raw_payload) { @ffi.js(handler(raw_payload.cast())) },
  )
}

///|
/// Read the event tag of this `RegistryHandlerItem`.
///
/// - **Extension**: Tag accessor for `RegistryHandlerItem`.
pub fn RegistryHandlerItem::event_tag(self : RegistryHandlerItem) -> String {
  ffi_registry_handler_item_event_tag(self)
}

///|
/// Register a handler item directly in `Registry`.
///
/// - **Upstream**: `effect/eventlog/EventLog.Registry.registerHandlerUnsafe`
pub fn Registry::register_handler_unsafe(
  self : Registry,
  event~ : String,
  handler~ : RegistryHandlerItem,
) -> Unit {
  ffi_registry_register_handler_unsafe(self, event, handler)
}

///|
/// Return the map of registered event handlers keyed by event tag.
///
/// - **Upstream**: `effect/eventlog/EventLog.Registry.handlers`
pub fn Registry::handlers(self : Registry) -> Map[String, RegistryHandlerItem] {
  let m = ffi_registry_handlers(self)
  let keys = ffi_js_map_keys(m)
  let vals = ffi_js_map_values(m)
  let out : Map[String, RegistryHandlerItem] = Map([])
  for i = 0; i < keys.length(); i = i + 1 {
    out[keys[i].cast()] = vals[i].cast()
  }
  out
}

///|
/// Registered compactor entry stored in `Registry.compactors`.
///
/// - **Extension**: Handle for a registered compactor entry.
#external
pub type RegisteredCompactor

///|
/// Read the set of event tags handled by this `RegisteredCompactor`.
///
/// - **Extension**: Event tags accessor for `RegisteredCompactor`.
pub fn RegisteredCompactor::events(self : RegisteredCompactor) -> Array[String] {
  Array::from_fixed_array(ffi_set_values(ffi_compactor_events(self)))
}

///|
/// Return whether this compactor opts into remote compaction snapshots.
///
/// - **Extension**: Remote flag accessor for `RegisteredCompactor`.
pub fn RegisteredCompactor::remote(self : RegisteredCompactor) -> Bool {
  ffi_compactor_remote(self)
}

///|
/// Register a compaction handler for `events` in `Registry`.
///
/// - **Upstream**: `effect/eventlog/EventLog.Registry.registerCompaction`
pub fn[E, R : @Effect.HasScope] Registry::register_compaction(
  self : Registry,
  events : ArrayView[String],
  effect : (
    Array[Entry],
    Bool,
    (Entry, Entry?) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv],
  ) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv],
  remote? : Bool,
) -> @Effect.Effect[Unit, E, R] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  let remote_js = match remote {
    Some(v) => @ffi.js(v)
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_from_js(
    ffi_registry_register_compaction(
      self,
      FixedArray::from_array(events),
      remote_js,
      fn(entries, is_remote, write_js) {
        let write_fn = fn(
          entry : Entry,
          source : Entry?,
        ) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv] {
          let src_js = match source {
            Some(s) => @ffi.js(s)
            None => @ffi.ffi_undefined()
          }
          @Effect.unsafe_from_js(
            ffi_call_compaction_write(write_js, entry, src_js),
          )
        }
        @ffi.js(effect(Array::from_fixed_array(entries), is_remote, write_fn))
      },
    ),
  )
}

///|
/// Return the map of registered compactors keyed by event tag.
///
/// - **Upstream**: `effect/eventlog/EventLog.Registry.compactors`
pub fn Registry::compactors(
  self : Registry,
) -> Map[String, RegisteredCompactor] {
  let m = ffi_registry_compactors(self)
  let keys = ffi_js_map_keys(m)
  let vals = ffi_js_map_values(m)
  let out : Map[String, RegisteredCompactor] = Map([])
  for i = 0; i < keys.length(); i = i + 1 {
    out[keys[i].cast()] = vals[i].cast()
  }
  out
}

///|
/// Register a remote replica in `Registry` for the current `Scope`.
///
/// - **Upstream**: `effect/eventlog/EventLog.Registry.registerRemote`
pub fn[E, R : @Effect.HasScope] Registry::register_remote(
  self : Registry,
  remote : EventLogRemote,
) -> @Effect.Effect[Unit, E, R] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  @Effect.unsafe_from_js(ffi_registry_register_remote(self, remote))
}

///|
/// Return all registered `(RemoteId, EventLogRemote)` pairs.
///
/// - **Upstream**: `effect/eventlog/EventLog.Registry.remotes`
pub fn Registry::remotes(self : Registry) -> Array[(RemoteId, EventLogRemote)] {
  let m = ffi_registry_remotes(self)
  let keys = ffi_js_map_keys(m)
  let vals = ffi_js_map_values(m)
  Array::makei(keys.length(), fn(i) { (keys[i].cast(), vals[i].cast()) })
}

///|
/// Install a callback executed for every registered `EventLogRemote`.
///
/// - **Upstream**: `effect/eventlog/EventLog.Registry.handleRemote`
pub fn[E, R] Registry::handle_remote(
  self : Registry,
  handler : (EventLogRemote) -> @Effect.Effect[
    Unit,
    @Effect.NoError,
    @Effect.NoEnv,
  ],
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    ffi_registry_handle_remote(self, fn(remote) { @ffi.js(handler(remote)) }),
  )
}

///|
/// Register reactivity invalidation keys for event tags within the current `Scope`.
///
/// - **Upstream**: `effect/eventlog/EventLog.Registry.registerReactivity`
pub fn[E, R : @Effect.HasScope] Registry::register_reactivity(
  self : Registry,
  keys : Map[String, Array[String]],
) -> @Effect.Effect[Unit, E, R] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  let obj = ffi_empty_obj()
  keys.each(fn(k, v) { ffi_obj_set(obj, k, @ffi.js(FixedArray::from_array(v))) })
  @Effect.unsafe_from_js(ffi_registry_register_reactivity(self, obj))
}

///|
/// Return the reactivity invalidation keys registered by event tag.
///
/// - **Upstream**: `effect/eventlog/EventLog.Registry.reactivityKeys`
pub fn Registry::reactivity_keys(self : Registry) -> Map[String, Array[String]] {
  let obj = ffi_registry_reactivity_keys(self)
  let keys = ffi_obj_keys(obj)
  let out : Map[String, Array[String]] = Map([])
  for k in keys {
    let arr : FixedArray[String] = ffi_obj_get(obj, k).cast()
    out[k] = Array::from_fixed_array(arr)
  }
  out
}

// ---- EventLogEncryption additions -------------------------------------------

///|
/// Construct an `EventLogEncryption` service from `Aead`, `Digest`, and `SecureRandom`.
///
/// - **Upstream**: `effect/eventlog/EventLogEncryption.make`
pub fn[E, R] EventLogEncryption::make() -> @Effect.Effect[
  EventLogEncryption,
  E,
  R,
] {
  @Effect.unsafe_from_js(import_effect(ffi_import_event_log_encryption_make))
}

///|
/// Provide `EventLogEncryption` using Web Crypto (`effect/eventlog/EventLogEncryption.layerSubtle`).
///
/// - **Extension**: Typed `Provided[EventLogEncryption]` layer constructor in `opraying/effect/EventLog`.
pub fn[E, RIn] encryption_subtle_layer() -> @Effect.Layer[
  @Effect.Provided[EventLogEncryption],
  E,
  RIn,
] {
  @Effect.Layer::unsafe_from_promise(ffi_encryption_layer_subtle)
}

// ---- EventLogRemote additions -----------------------------------------------

///|
/// Error raised by `EventLogRemote` operations (`effect/eventlog/EventLogRemote.EventLogRemoteError`).
///
/// - **Upstream**: `effect/eventlog/EventLogRemote.EventLogRemoteError`
#external
pub type EventLogRemoteError

///|
/// Construct an `EventLogRemoteError`.
///
/// - **Upstream**: `effect/eventlog/EventLogRemote.EventLogRemoteError`
pub fn EventLogRemoteError::make(
  method_name~ : String,
  cause? : String,
) -> EventLogRemoteError {
  let fields : Array[(String, @ffi.Js)] = [("method", @ffi.js(method_name))]
  if cause is Some(c) {
    fields.push(("cause", @ffi.js(c)))
  }
  new_tagged_error("EventLogRemoteError", fields).cast()
}

///|
/// Narrow an `@Effect.UpstreamError` to `EventLogRemoteError` if its tag matches.
///
/// - **Extension**: Narrow `@Effect.UpstreamError` to `EventLogRemoteError`.
pub fn EventLogRemoteError::from_upstream(
  err : @Effect.UpstreamError,
) -> EventLogRemoteError? {
  error_from_upstream(err, "EventLogRemoteError")
}

///|
/// Return `true` when `u` is an `EventLogRemoteError`.
///
/// - **Extension**: Runtime type guard for `EventLogRemoteError`.
pub fn[A] EventLogRemoteError::is_instance(u : A) -> Bool {
  ffi_predicate_is_tagged(@ffi.js(u), "EventLogRemoteError")
}

///|
/// Read the `method` name recorded on `EventLogRemoteError`.
///
/// - **Extension**: Field getter for `EventLogRemoteError.method`.
pub fn EventLogRemoteError::method_name(self : EventLogRemoteError) -> String {
  ffi_get_prop_str_or(@ffi.js(self), "method", "")
}

///|
/// Read the error `message` of `EventLogRemoteError`.
///
/// - **Extension**: Message getter for `EventLogRemoteError`.
pub fn EventLogRemoteError::message(self : EventLogRemoteError) -> String {
  @ffi.ffi_error_message(@ffi.js(self))
}

///|
/// Client-side compaction interface exposed by encrypted remotes (`EventLogRemoteCompaction`).
///
/// - **Extension**: Handle for `EventLogRemote.compaction`.
#external
pub type EventLogRemoteCompaction

///|
/// Abort an open remote compaction stage.
///
/// - **Extension**: `EventLogRemoteCompaction.abort` wrapper.
pub fn[E, R] EventLogRemoteCompaction::abort(
  self : EventLogRemoteCompaction,
  identity~ : EventLogIdentity,
  store_id~ : StoreId,
  stage_id~ : String,
) -> @Effect.Effect[Unit, E, R] {
  @Effect.unsafe_from_js(
    ffi_remote_compaction_abort(self, identity, store_id, stage_id),
  )
}

///|
/// Read the `RemoteId` of this `EventLogRemote`.
///
/// - **Upstream**: `effect/eventlog/EventLogRemote.EventLogRemote.id`
pub fn EventLogRemote::id(self : EventLogRemote) -> RemoteId {
  ffi_event_log_remote_id(self)
}

///|
/// Read the optional lowest sequence number assigned by this `EventLogRemote`.
///
/// - **Upstream**: `effect/eventlog/EventLogRemote.EventLogRemote.firstSequence`
pub fn EventLogRemote::first_sequence(self : EventLogRemote) -> Double? {
  opt_from_js(ffi_event_log_remote_first_sequence(self))
}

///|
/// Return the remote compaction interface when supported by this remote.
///
/// - **Upstream**: `effect/eventlog/EventLogRemote.EventLogRemote.compaction`
pub fn EventLogRemote::compaction(
  self : EventLogRemote,
) -> EventLogRemoteCompaction? {
  opt_from_js(ffi_event_log_remote_compaction(self))
}

///|
/// Construct an encrypted `EventLogRemote` from `EventLogEncryption`, `EventLogRemoteClient`, and `Registry`.
///
/// - **Upstream**: `effect/eventlog/EventLogRemote.makeEncrypted`
pub fn[R : @Effect.HasScope] remote_make_encrypted() -> @Effect.Effect[
  EventLogRemote,
  @Effect.UpstreamError,
  R,
] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(ffi_remote_make_encrypted_with(ffi_empty_obj())),
  )
}

///|
/// Construct an unencrypted `EventLogRemote` from `EventLogRemoteClient` and `Registry`.
///
/// - **Upstream**: `effect/eventlog/EventLogRemote.makeUnencrypted`
pub fn[R : @Effect.HasScope] remote_make_unencrypted() -> @Effect.Effect[
  EventLogRemote,
  @Effect.UpstreamError,
  R,
] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      import_effect(ffi_import_event_log_remote_make_unencrypted),
    ),
  )
}

// ---- EventLogServer additions -----------------------------------------------

///|
/// Tracks per-connection writes to suppress write echoes on change streams (`effect/eventlog/EventLogServer.ConnectionWrites`).
///
/// - **Upstream**: `effect/eventlog/EventLogServer.ConnectionWrites`
#external
pub type ConnectionWrites

///|
/// Construct a fresh `ConnectionWrites` tracker.
///
/// - **Extension**: Constructor Effect for `ConnectionWrites`.
pub fn[E, R] ConnectionWrites::make() -> @Effect.Effect[ConnectionWrites, E, R] {
  @Effect.unsafe_from_js(ffi_effect_promise(ffi_import_connection_writes_make))
}

///|
/// Run a storage write while suppressing its entries on this connection's change streams.
///
/// - **Extension**: `ConnectionWrites.track` wrapper.
pub fn[E, R] ConnectionWrites::track(
  self : ConnectionWrites,
  public_key~ : String,
  store_id~ : StoreId,
  entry_ids~ : ArrayView[EntryId],
  write : @Effect.Effect[Array[RemoteAck], E, R],
) -> @Effect.Effect[Array[RemoteAck], E, R] {
  let mapped = @ffi.ffi_map(@ffi.js(write), fn(raw) {
    let arr : Array[RemoteAck] = raw.cast()
    @ffi.js(
      FixedArray::makei(arr.length(), fn(i) {
        ffi_make_remote_ack(arr[i].entry_id, arr[i].sequence)
      }),
    )
  })
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      ffi_connection_writes_track(
        self,
        public_key,
        store_id,
        FixedArray::from_array(entry_ids),
        mapped,
      ),
      fn(raw) {
        let arr : FixedArray[@ffi.Js] = raw.cast()
        let out = Array::makei(arr.length(), fn(i) {
          RemoteAck::{
            entry_id: ffi_get_prop(arr[i], "entryId").cast(),
            sequence: ffi_get_prop(arr[i], "sequence").cast(),
          }
        })
        @ffi.js(out)
      },
    ),
  )
}

///|
/// Filter this connection's own writes from a store's change stream.
///
/// - **Extension**: `ConnectionWrites.filter` wrapper.
pub fn[A, E, R] ConnectionWrites::filter(
  self : ConnectionWrites,
  public_key~ : String,
  store_id~ : StoreId,
  entry_ids~ : (A) -> Array[EntryId],
  sequence~ : (A) -> Double,
  stream : @Stream.Stream[A, E, R],
) -> @Stream.Stream[A, E, R] {
  @Stream.unsafe_from_js(
    ffi_connection_writes_filter(
      self,
      public_key,
      store_id,
      fn(item) { FixedArray::from_array(entry_ids(item.cast())) },
      fn(item) { sequence(item.cast()) },
      @ffi.js(stream),
    ),
  )
}

///|
/// Framed RPC message emitted by `server_make_framer()` (`SingleMessage | ChunkedMessage`).
///
/// - **Extension**: Framed payload wrapper returned by `EventLogServer.makeFramer`.
#external
pub type FramedMessage

///|
/// Read the `_tag` (`"Single"` or `"Chunked"`) of this `FramedMessage`.
///
/// - **Extension**: Tag accessor for `FramedMessage`.
pub fn FramedMessage::tag(self : FramedMessage) -> String {
  ffi_framed_message_tag(self)
}

///|
/// Read the binary `data` slice of this `FramedMessage`.
///
/// - **Extension**: Payload accessor for `FramedMessage`.
pub fn FramedMessage::data(self : FramedMessage) -> Bytes {
  ffi_framed_message_data(self)
}

///|
/// Create a stateful payload framer splitting large payloads into `SingleMessage` or `ChunkedMessage` frames.
///
/// - **Upstream**: `effect/eventlog/EventLogServer.makeFramer`
pub fn server_make_framer() -> (Bytes) -> Array[FramedMessage] {
  let raw_framer = ffi_server_make_framer()
  fn(data : Bytes) { Array::from_fixed_array(raw_framer(data)) }
}

// ---- EventLogServerEncrypted additions --------------------------------------

///|
/// Error raised when a compaction part fails validation (`CompactionInvalidRequest`).
///
/// - **Upstream**: `effect/eventlog/EventLogServerEncrypted.CompactionInvalidRequest`
#external
pub type CompactionInvalidRequest

///|
/// Construct a `CompactionInvalidRequest` error.
///
/// - **Upstream**: `effect/eventlog/EventLogServerEncrypted.CompactionInvalidRequest`
pub fn CompactionInvalidRequest::make(
  stage_id~ : String,
  message~ : String,
) -> CompactionInvalidRequest {
  new_tagged_error("CompactionInvalidRequest", [
    ("stageId", @ffi.js(stage_id)),
    ("message", @ffi.js(message)),
  ]).cast()
}

///|
/// Narrow an `@Effect.UpstreamError` to `CompactionInvalidRequest` if its tag matches.
///
/// - **Extension**: Narrow `@Effect.UpstreamError` to `CompactionInvalidRequest`.
pub fn CompactionInvalidRequest::from_upstream(
  err : @Effect.UpstreamError,
) -> CompactionInvalidRequest? {
  error_from_upstream(err, "CompactionInvalidRequest")
}

///|
/// Return `true` when `u` is a `CompactionInvalidRequest`.
///
/// - **Extension**: Runtime type guard for `CompactionInvalidRequest`.
pub fn[A] CompactionInvalidRequest::is_instance(u : A) -> Bool {
  ffi_predicate_is_tagged(@ffi.js(u), "CompactionInvalidRequest")
}

///|
/// Read the `stageId` recorded on `CompactionInvalidRequest`.
///
/// - **Extension**: Field getter for `CompactionInvalidRequest.stageId`.
pub fn CompactionInvalidRequest::stage_id(
  self : CompactionInvalidRequest,
) -> String {
  ffi_get_prop_str_or(@ffi.js(self), "stageId", "")
}

///|
/// Read the `message` recorded on `CompactionInvalidRequest`.
///
/// - **Extension**: Field getter for `CompactionInvalidRequest.message`.
pub fn CompactionInvalidRequest::message(
  self : CompactionInvalidRequest,
) -> String {
  ffi_get_prop_str_or(@ffi.js(self), "message", "")
}

///|
/// Error raised when a compaction stage is unknown, expired, aborted, or committed (`CompactionNotFound`).
///
/// - **Upstream**: `effect/eventlog/EventLogServerEncrypted.CompactionNotFound`
#external
pub type CompactionNotFound

///|
/// Construct a `CompactionNotFound` error.
///
/// - **Upstream**: `effect/eventlog/EventLogServerEncrypted.CompactionNotFound`
pub fn CompactionNotFound::make(stage_id~ : String) -> CompactionNotFound {
  new_tagged_error("CompactionNotFound", [("stageId", @ffi.js(stage_id))]).cast()
}

///|
/// Narrow an `@Effect.UpstreamError` to `CompactionNotFound` if its tag matches.
///
/// - **Extension**: Narrow `@Effect.UpstreamError` to `CompactionNotFound`.
pub fn CompactionNotFound::from_upstream(
  err : @Effect.UpstreamError,
) -> CompactionNotFound? {
  error_from_upstream(err, "CompactionNotFound")
}

///|
/// Return `true` when `u` is a `CompactionNotFound`.
///
/// - **Extension**: Runtime type guard for `CompactionNotFound`.
pub fn[A] CompactionNotFound::is_instance(u : A) -> Bool {
  ffi_predicate_is_tagged(@ffi.js(u), "CompactionNotFound")
}

///|
/// Read the `stageId` recorded on `CompactionNotFound`.
///
/// - **Extension**: Field getter for `CompactionNotFound.stageId`.
pub fn CompactionNotFound::stage_id(self : CompactionNotFound) -> String {
  ffi_get_prop_str_or(@ffi.js(self), "stageId", "")
}

///|
/// Error raised when a compaction rollback is refused (`CompactionRollbackError`).
///
/// - **Upstream**: `effect/eventlog/EventLogServerEncrypted.CompactionRollbackError`
#external
pub type CompactionRollbackError

///|
/// Construct a `CompactionRollbackError` (`reason`: `"NotActive"`, `"NoPrevious"`, or `"PruneStarted"`).
///
/// - **Upstream**: `effect/eventlog/EventLogServerEncrypted.CompactionRollbackError`
pub fn CompactionRollbackError::make(
  reason~ : String,
) -> CompactionRollbackError {
  new_tagged_error("CompactionRollbackError", [("reason", @ffi.js(reason))]).cast()
}

///|
/// Narrow an `@Effect.UpstreamError` to `CompactionRollbackError` if its tag matches.
///
/// - **Extension**: Narrow `@Effect.UpstreamError` to `CompactionRollbackError`.
pub fn CompactionRollbackError::from_upstream(
  err : @Effect.UpstreamError,
) -> CompactionRollbackError? {
  error_from_upstream(err, "CompactionRollbackError")
}

///|
/// Return `true` when `u` is a `CompactionRollbackError`.
///
/// - **Extension**: Runtime type guard for `CompactionRollbackError`.
pub fn[A] CompactionRollbackError::is_instance(u : A) -> Bool {
  ffi_predicate_is_tagged(@ffi.js(u), "CompactionRollbackError")
}

///|
/// Read the `reason` recorded on `CompactionRollbackError`.
///
/// - **Extension**: Field getter for `CompactionRollbackError.reason`.
pub fn CompactionRollbackError::reason(
  self : CompactionRollbackError,
) -> String {
  ffi_get_prop_str_or(@ffi.js(self), "reason", "")
}

///|
/// Storage compaction interface exposed by encrypted server `Storage` (`StorageCompaction`).
///
/// - **Extension**: Handle for `EventLogServerEncrypted.Storage.compaction`.
#external
pub type StorageCompaction

///|
/// Read the resolved `CompactionConfig` for this `StorageCompaction`.
///
/// - **Extension**: Config accessor for `StorageCompaction`.
pub fn StorageCompaction::config(self : StorageCompaction) -> CompactionConfig {
  ffi_storage_compaction_config(self)
}

///|
/// Read the activation history for `public_key` and `store_id`.
///
/// - **Extension**: History query on `StorageCompaction`.
pub fn[E, R] StorageCompaction::history(
  self : StorageCompaction,
  public_key : String,
  store_id : StoreId,
) -> @Effect.Effect[Array[Json], E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_storage_compaction_history(self, public_key, store_id), fn(
      raw,
    ) {
      let arr : FixedArray[@ffi.Js] = raw.cast()
      let out = Array::makei(arr.length(), fn(i) { @ffi.ffi_js_to_json(arr[i]) })
      @ffi.js(out)
    }),
  )
}

///|
/// Retrieve the server's `RemoteId` from encrypted `Storage`.
///
/// - **Upstream**: `effect/eventlog/EventLogServerEncrypted.Storage.getId`
pub fn[E, R] Storage::get_id(self : Storage) -> @Effect.Effect[RemoteId, E, R] {
  @Effect.unsafe_from_js(ffi_storage_get_id(self))
}

///|
/// Read the optional lowest assigned sequence number of encrypted `Storage`.
///
/// - **Upstream**: `effect/eventlog/EventLogServerEncrypted.Storage.firstSequence`
pub fn Storage::first_sequence(self : Storage) -> Double? {
  opt_from_js(ffi_storage_first_sequence(self))
}

///|
/// Return the `StorageCompaction` interface when supported by encrypted `Storage`.
///
/// - **Upstream**: `effect/eventlog/EventLogServerEncrypted.Storage.compaction`
pub fn Storage::compaction(self : Storage) -> StorageCompaction? {
  opt_from_js(ffi_storage_compaction(self))
}

///|
/// Create an in-memory encrypted server `Storage` with default compaction tuning.
///
/// - **Upstream**: `effect/eventlog/EventLogServerEncrypted.makeStorageMemory`
pub fn[E, R : @Effect.HasScope] server_encrypted_make_storage_memory() -> @Effect.Effect[
  Storage,
  E,
  R,
] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  @Effect.unsafe_from_js(
    ffi_server_encrypted_make_storage_memory_with(ffi_empty_obj().cast()),
  )
}

// ---- EventLogServerUnencrypted additions ------------------------------------

///|
/// Error raised when unencrypted server authorization rejects a request (`EventLogServerAuthError`).
///
/// - **Upstream**: `effect/eventlog/EventLogServerUnencrypted.EventLogServerAuthError`
#external
pub type EventLogServerAuthError

///|
/// Construct an `EventLogServerAuthError` (`reason`: `"Unauthorized"` or `"Forbidden"`).
///
/// - **Upstream**: `effect/eventlog/EventLogServerUnencrypted.EventLogServerAuthError`
pub fn EventLogServerAuthError::make(
  reason~ : String,
  public_key~ : String,
  store_id? : StoreId,
  message? : String,
) -> EventLogServerAuthError {
  let fields : Array[(String, @ffi.Js)] = [
    ("reason", @ffi.js(reason)),
    ("publicKey", @ffi.js(public_key)),
  ]
  if store_id is Some(s) {
    fields.push(("storeId", @ffi.js(s)))
  }
  if message is Some(m) {
    fields.push(("message", @ffi.js(m)))
  }
  new_tagged_error("EventLogServerAuthError", fields).cast()
}

///|
/// Narrow an `@Effect.UpstreamError` to `EventLogServerAuthError` if its tag matches.
///
/// - **Extension**: Narrow `@Effect.UpstreamError` to `EventLogServerAuthError`.
pub fn EventLogServerAuthError::from_upstream(
  err : @Effect.UpstreamError,
) -> EventLogServerAuthError? {
  error_from_upstream(err, "EventLogServerAuthError")
}

///|
/// Return `true` when `u` is an `EventLogServerAuthError`.
///
/// - **Extension**: Runtime type guard for `EventLogServerAuthError`.
pub fn[A] EventLogServerAuthError::is_instance(u : A) -> Bool {
  ffi_predicate_is_tagged(@ffi.js(u), "EventLogServerAuthError")
}

///|
/// Read `reason` from `EventLogServerAuthError`.
///
/// - **Extension**: Field getter for `EventLogServerAuthError.reason`.
pub fn EventLogServerAuthError::reason(
  self : EventLogServerAuthError,
) -> String {
  ffi_get_prop_str_or(@ffi.js(self), "reason", "")
}

///|
/// Read `publicKey` from `EventLogServerAuthError`.
///
/// - **Extension**: Field getter for `EventLogServerAuthError.publicKey`.
pub fn EventLogServerAuthError::public_key(
  self : EventLogServerAuthError,
) -> String {
  ffi_get_prop_str_or(@ffi.js(self), "publicKey", "")
}

///|
/// Read optional `storeId` from `EventLogServerAuthError`.
///
/// - **Extension**: Field getter for `EventLogServerAuthError.storeId`.
pub fn EventLogServerAuthError::store_id(
  self : EventLogServerAuthError,
) -> StoreId? {
  opt_from_js(ffi_get_prop(@ffi.js(self), "storeId"))
}

///|
/// Read optional `message` from `EventLogServerAuthError`.
///
/// - **Extension**: Field getter for `EventLogServerAuthError.message`.
pub fn EventLogServerAuthError::message(
  self : EventLogServerAuthError,
) -> String? {
  opt_from_js(ffi_get_prop(@ffi.js(self), "message"))
}

///|
/// Error raised by unencrypted server storage and store mapping operations (`EventLogServerStoreError`).
///
/// - **Upstream**: `effect/eventlog/EventLogServerUnencrypted.EventLogServerStoreError`
#external
pub type EventLogServerStoreError

///|
/// Construct an `EventLogServerStoreError` (`reason`: `"NotFound"` or `"PersistenceFailure"`).
///
/// - **Upstream**: `effect/eventlog/EventLogServerUnencrypted.EventLogServerStoreError`
pub fn EventLogServerStoreError::make(
  reason~ : String,
  public_key? : String,
  store_id? : StoreId,
  message? : String,
) -> EventLogServerStoreError {
  let fields : Array[(String, @ffi.Js)] = [("reason", @ffi.js(reason))]
  if public_key is Some(pk) {
    fields.push(("publicKey", @ffi.js(pk)))
  }
  if store_id is Some(s) {
    fields.push(("storeId", @ffi.js(s)))
  }
  if message is Some(m) {
    fields.push(("message", @ffi.js(m)))
  }
  new_tagged_error("EventLogServerStoreError", fields).cast()
}

///|
/// Narrow an `@Effect.UpstreamError` to `EventLogServerStoreError` if its tag matches.
///
/// - **Extension**: Narrow `@Effect.UpstreamError` to `EventLogServerStoreError`.
pub fn EventLogServerStoreError::from_upstream(
  err : @Effect.UpstreamError,
) -> EventLogServerStoreError? {
  error_from_upstream(err, "EventLogServerStoreError")
}

///|
/// Return `true` when `u` is an `EventLogServerStoreError`.
///
/// - **Extension**: Runtime type guard for `EventLogServerStoreError`.
pub fn[A] EventLogServerStoreError::is_instance(u : A) -> Bool {
  ffi_predicate_is_tagged(@ffi.js(u), "EventLogServerStoreError")
}

///|
/// Read `reason` from `EventLogServerStoreError`.
///
/// - **Extension**: Field getter for `EventLogServerStoreError.reason`.
pub fn EventLogServerStoreError::reason(
  self : EventLogServerStoreError,
) -> String {
  ffi_get_prop_str_or(@ffi.js(self), "reason", "")
}

///|
/// Read optional `publicKey` from `EventLogServerStoreError`.
///
/// - **Extension**: Field getter for `EventLogServerStoreError.publicKey`.
pub fn EventLogServerStoreError::public_key(
  self : EventLogServerStoreError,
) -> String? {
  opt_from_js(ffi_get_prop(@ffi.js(self), "publicKey"))
}

///|
/// Read optional `storeId` from `EventLogServerStoreError`.
///
/// - **Extension**: Field getter for `EventLogServerStoreError.storeId`.
pub fn EventLogServerStoreError::store_id(
  self : EventLogServerStoreError,
) -> StoreId? {
  opt_from_js(ffi_get_prop(@ffi.js(self), "storeId"))
}

///|
/// Read optional `message` from `EventLogServerStoreError`.
///
/// - **Extension**: Field getter for `EventLogServerStoreError.message`.
pub fn EventLogServerStoreError::message(
  self : EventLogServerStoreError,
) -> String? {
  opt_from_js(ffi_get_prop(@ffi.js(self), "message"))
}

///|
/// Unencrypted event-log server storage service (`effect/eventlog/EventLogServerUnencrypted.Storage`).
///
/// - **Extension**: Service handle for `EventLogServerUnencrypted.Storage` (distinct from encrypted `Storage`).
#external
pub type UnencryptedStorage

///|
pub impl @Effect.ServiceTag for UnencryptedStorage with fn service_id() {
  "effect/eventlog/EventLogServerUnencrypted/Storage"
}

///|
pub extend UnencryptedStorage with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasUnencryptedStorage {
  fn unencrypted_storage_cap(Self) -> @Effect.Provided[UnencryptedStorage]
}

///|
pub impl HasUnencryptedStorage for @Effect.Provided[UnencryptedStorage] with fn unencrypted_storage_cap(
  self,
) {
  self
}

///|
/// Retrieve `UnencryptedStorage` from the Effect environment.
///
/// - **Extension**: Service accessor for `UnencryptedStorage`.
pub fn[E, R : HasUnencryptedStorage] unencrypted_storage() -> @Effect.Effect[
  UnencryptedStorage,
  E,
  R,
] {
  let _cap : (R) -> @Effect.Provided[UnencryptedStorage] = HasUnencryptedStorage::unencrypted_storage_cap
  ignore(_cap)
  @Effect.service(HasUnencryptedStorage::unencrypted_storage_cap)
}

///|
/// Retrieve the server's `RemoteId` from unencrypted storage.
///
/// - **Upstream**: `effect/eventlog/EventLogServerUnencrypted.Storage.getId`
pub fn[E, R] UnencryptedStorage::get_id(
  self : UnencryptedStorage,
) -> @Effect.Effect[RemoteId, E, R] {
  @Effect.unsafe_from_js(ffi_unencrypted_storage_get_id(self))
}

///|
/// Read the optional lowest assigned sequence number of unencrypted storage.
///
/// - **Upstream**: `effect/eventlog/EventLogServerUnencrypted.Storage.firstSequence`
pub fn UnencryptedStorage::first_sequence(self : UnencryptedStorage) -> Double? {
  opt_from_js(ffi_unencrypted_storage_first_sequence(self))
}

///|
/// Get or bind the session auth signing key for `public_key`.
///
/// - **Upstream**: `effect/eventlog/EventLogServerUnencrypted.Storage.getOrCreateSessionAuthBinding`
pub fn[E, R] UnencryptedStorage::get_or_create_session_auth_binding(
  self : UnencryptedStorage,
  public_key : String,
  signing_public_key : Bytes,
) -> @Effect.Effect[Bytes, E, R] {
  @Effect.unsafe_from_js(
    ffi_unencrypted_storage_get_or_create_session_auth_binding(
      self, public_key, signing_public_key,
    ),
  )
}

///|
/// Return stored entries at or after `entry` in sequence order.
///
/// - **Upstream**: `effect/eventlog/EventLogServerUnencrypted.Storage.entriesAfter`
pub fn[E, R] UnencryptedStorage::entries_after(
  self : UnencryptedStorage,
  store_id : StoreId,
  entry : Entry,
  batch? : ArrayView[Entry],
) -> @Effect.Effect[Array[RemoteEntry], E, R] {
  let batch_js = match batch {
    Some(b) =>
      if b.length() > 0 {
        @ffi.js(FixedArray::from_array(b))
      } else {
        @ffi.ffi_undefined()
      }
    None => @ffi.ffi_undefined()
  }
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      ffi_unencrypted_storage_entries_after(self, store_id, entry, batch_js),
      fn(raw) {
        let out : Array[RemoteEntry] = decode_js_array(raw)
        @ffi.js(out)
      },
    ),
  )
}

///|
/// Persist plaintext `entries` into `store_id` and return their `RemoteEntry` records.
///
/// - **Upstream**: `effect/eventlog/EventLogServerUnencrypted.Storage.write`
pub fn[E, R] UnencryptedStorage::write(
  self : UnencryptedStorage,
  store_id : StoreId,
  entries : ArrayView[Entry],
) -> @Effect.Effect[Array[RemoteEntry], E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      ffi_unencrypted_storage_write(
        self,
        store_id,
        FixedArray::from_array(entries),
      ),
      fn(raw) {
        let out : Array[RemoteEntry] = decode_js_array(raw)
        @ffi.js(out)
      },
    ),
  )
}

///|
/// Stream remote entries for `store_id` starting at `start_sequence`, applying `compactors`.
///
/// - **Upstream**: `effect/eventlog/EventLogServerUnencrypted.Storage.changes`
pub fn[E, R] UnencryptedStorage::changes(
  self : UnencryptedStorage,
  store_id~ : StoreId,
  start_sequence~ : Double,
  compactors? : Map[String, RegisteredCompactor],
) -> @Stream.Stream[RemoteEntry, E, R] {
  let js_map = ffi_new_js_map()
  if compactors is Some(cs) {
    cs.each(fn(k, v) { ffi_js_map_set(js_map, @ffi.js(k), @ffi.js(v)) })
  }
  @Stream.unsafe_from_js(
    ffi_unencrypted_storage_changes(self, store_id, start_sequence, js_map),
  )
}

///|
/// Run `effect` inside a storage transaction boundary.
///
/// - **Upstream**: `effect/eventlog/EventLogServerUnencrypted.Storage.withTransaction`
pub fn[A, E, R] UnencryptedStorage::with_transaction(
  self : UnencryptedStorage,
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(
    ffi_unencrypted_storage_with_transaction(self, @ffi.js(effect)),
  )
}

///|
/// Construct `EventLogServerUnencrypted` from `UnencryptedStorage` and `Registry`.
///
/// - **Upstream**: `effect/eventlog/EventLogServerUnencrypted.make`
pub fn[E, R] EventLogServerUnencrypted::make() -> @Effect.Effect[
  EventLogServerUnencrypted,
  E,
  R,
] {
  @Effect.unsafe_from_js(import_effect(ffi_import_server_unencrypted_make))
}

///|
/// Create an in-memory unencrypted server `UnencryptedStorage`.
///
/// - **Upstream**: `effect/eventlog/EventLogServerUnencrypted.makeStorageMemory`
pub fn[E, R : @Effect.HasScope] server_unencrypted_make_storage_memory() -> @Effect.Effect[
  UnencryptedStorage,
  E,
  R,
] {
  let _cap_scope : (R) -> @Effect.Provided[@Effect.Scope] = @Effect.HasScope::scope_cap
  ignore(_cap_scope)
  @Effect.unsafe_from_js(
    import_effect(ffi_import_server_unencrypted_make_storage_memory),
  )
}

///|
/// Invoke a typed server-side write function returned by `EventLogServerUnencrypted::make_write`.
///
/// - **Extension**: Invocation helper for `EventLogServerUnencryptedMakeWriteOut`.
pub fn[Payload, Ok, Err, R] EventLogServerUnencryptedMakeWriteOut::write(
  self : EventLogServerUnencryptedMakeWriteOut,
  event : EventDef[Payload, Ok, Err],
  store_id~ : StoreId,
  payload~ : Payload,
) -> @Effect.Effect[Ok, Error, R] {
  let repr = from_event_def(event)
  @Effect.Effect::decode_error_or_upstream_raw(
    @Effect.unsafe_from_js(
      ffi_call_server_unencrypted_write(
        self,
        store_id,
        repr.tag,
        @ffi.js(payload),
      ),
    ),
    try_decode_union_none,
  )
}

// ---- EventLogSessionAuth additions ------------------------------------------

///|
/// Domain-separation context string embedded in canonical session authentication payloads.
///
/// - **Upstream**: `effect/eventlog/EventLogSessionAuth.AuthPayloadContext`
pub fn session_auth_payload_context() -> String {
  "eventlog-auth-v1"
}

///|
/// Required byte length for raw Ed25519 public keys in session authentication (`32`).
///
/// - **Upstream**: `effect/eventlog/EventLogSessionAuth.Ed25519PublicKeyLength`
pub fn session_auth_ed25519_public_key_length() -> Int32 {
  32
}

///|
/// Required byte length for Ed25519 signatures in session authentication (`64`).
///
/// - **Upstream**: `effect/eventlog/EventLogSessionAuth.Ed25519SignatureLength`
pub fn session_auth_ed25519_signature_length() -> Int32 {
  64
}

///|
/// Random byte length generated for session authentication challenges (`32`).
///
/// - **Upstream**: `effect/eventlog/EventLogSessionAuth.SessionAuthChallengeLength`
pub fn session_auth_challenge_length() -> Int32 {
  32
}

///|
/// Time-to-live in milliseconds for a pending session authentication challenge (`30000`).
///
/// - **Upstream**: `effect/eventlog/EventLogSessionAuth.SessionAuthChallengeTimeToLiveMillis`
pub fn session_auth_challenge_ttl_millis() -> Int32 {
  30000
}

///|
/// Error raised during session authentication encoding, signing, verification, or challenge creation.
///
/// - **Upstream**: `effect/eventlog/EventLogSessionAuth.EventLogSessionAuthError`
#external
pub type EventLogSessionAuthError

///|
/// Construct an `EventLogSessionAuthError`.
///
/// - **Upstream**: `effect/eventlog/EventLogSessionAuth.EventLogSessionAuthError`
pub fn EventLogSessionAuthError::make(
  reason~ : String,
  message~ : String,
  cause? : String,
) -> EventLogSessionAuthError {
  let fields : Array[(String, @ffi.Js)] = [
    ("reason", @ffi.js(reason)),
    ("message", @ffi.js(message)),
  ]
  if cause is Some(c) {
    fields.push(("cause", @ffi.js(c)))
  }
  new_tagged_error("EventLogSessionAuthError", fields).cast()
}

///|
/// Narrow an `@Effect.UpstreamError` to `EventLogSessionAuthError` if its tag matches.
///
/// - **Extension**: Narrow `@Effect.UpstreamError` to `EventLogSessionAuthError`.
pub fn EventLogSessionAuthError::from_upstream(
  err : @Effect.UpstreamError,
) -> EventLogSessionAuthError? {
  error_from_upstream(err, "EventLogSessionAuthError")
}

///|
/// Return `true` when `u` is an `EventLogSessionAuthError`.
///
/// - **Extension**: Runtime type guard for `EventLogSessionAuthError`.
pub fn[A] EventLogSessionAuthError::is_instance(u : A) -> Bool {
  ffi_predicate_is_tagged(@ffi.js(u), "EventLogSessionAuthError")
}

///|
/// Read `reason` from `EventLogSessionAuthError`.
///
/// - **Extension**: Field getter for `EventLogSessionAuthError.reason`.
pub fn EventLogSessionAuthError::reason(
  self : EventLogSessionAuthError,
) -> String {
  ffi_get_prop_str_or(@ffi.js(self), "reason", "")
}

///|
/// Read `message` from `EventLogSessionAuthError`.
///
/// - **Extension**: Field getter for `EventLogSessionAuthError.message`.
pub fn EventLogSessionAuthError::message(
  self : EventLogSessionAuthError,
) -> String {
  ffi_get_prop_str_or(@ffi.js(self), "message", "")
}

///|
/// Generate a random session authentication challenge using Web Crypto `SecureRandom`.
///
/// - **Upstream**: `effect/eventlog/EventLogSessionAuth.makeSessionAuthChallenge`
pub fn[R] session_auth_make_session_auth_challenge() -> @Effect.Effect[
  Bytes,
  @Effect.UpstreamError,
  R,
] {
  @Effect.Effect::decode_upstream(
    @Effect.unsafe_from_js(
      import_effect(ffi_import_session_auth_make_challenge),
    ),
  )
}

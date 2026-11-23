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
  handlers : Array[EventHandler],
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
/// Append and project a typed event into the ambient `EventLog`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/EventLog`.
pub fn[Payload, Ok, Err, R : HasEventLog] EventGroup::write(
  self : EventGroup,
  event : EventDef[Payload, Ok, Err],
  payload : Payload,
) -> @Effect.Effect[Ok, Error, R] {
  let repr = from_event_def(event)
  @Effect.gen(g => {
    let log = event_log().bind(g)
    @Effect.unsafe_from_js(
      ffi_event_log_write(
        @ffi.js(log),
        self.schema_box,
        repr.tag,
        @ffi.js(payload),
      ),
    ).bind(g)
  })
}

///|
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
      ffi_event_log_write(
        @ffi.js(log),
        self.schema_box,
        repr.tag,
        @ffi.js(payload),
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
/// Read all committed journal entries from `self`.
///
/// - **Upstream**: `effect/eventlog/EventLog.EventLog.entries`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/eventlog/EventLog#EventLog
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/eventlog/EventLog.ts#L110
pub fn[R] EventLog::entries(
  self : EventLog,
) -> @Effect.Effect[Array[JournalEntry], Error, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(ffi_event_log_entries(@ffi.js(self)), fn(raw) {
      let arr : FixedArray[@ffi.Js] = raw.cast()
      let out = Array::makei(arr.length(), fn(i) {
        JournalEntry::{
          event: ffi_entry_event(arr[i]),
          primary_key: ffi_entry_primary_key(arr[i]),
        }
      })
      @ffi.js(out)
    }),
  )
}

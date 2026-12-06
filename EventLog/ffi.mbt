///|
extern "js" fn ffi_event_spec(
  tag : String,
  primary_key : (@ffi.Js) -> String,
  payload : @ffi.Js,
  success : @ffi.Js,
  error : @ffi.Js,
) -> @ffi.Js =
  #| (tag, primaryKey, payload, success, error) => (error === undefined ? { tag, primaryKey, payload, success } : { tag, primaryKey, payload, success, error })

///|
extern "js" fn ffi_event_log_write(
  log : @ffi.Js,
  schema_box : @ffi.Js,
  tag : String,
  payload : @ffi.Js,
) -> @ffi.Js =
  #| (log, schemaBox, event, payload) => log.write({ schema: schemaBox.schema, event, payload })

///|
extern "js" fn ffi_event_log_entries(log : @ffi.Js) -> @ffi.Js =
  #| (log) => log.entries

///|
extern "js" fn ffi_entry_event(entry : @ffi.Js) -> String =
  #| (entry) => entry.event

///|
extern "js" fn ffi_entry_primary_key(entry : @ffi.Js) -> String =
  #| (entry) => entry.primaryKey

///|
extern "js" fn ffi_make_schema_box() -> @ffi.Js =
  #| () => ({ schema: null })

///|
extern "js" fn ffi_is_event_journal_error(e : @ffi.Js) -> Bool =
  #| (e) => Boolean(e && typeof e === "object" && ("effect/eventlog/EventJournal/EventJournalError" in e || e._tag === "EventJournalError" || e._tag === "SchemaError"))

///|
extern "js" fn ffi_el_matches_error(
  spec_js : @ffi.Js,
  e : @ffi.Js,
  check_schema : (@ffi.Js, @ffi.Js) -> Bool,
) -> Bool =
  #| (spec, e, checkSchema) => Boolean(spec && spec.error !== undefined && checkSchema(spec.error, e))

///|
#module("effect/Layer")
extern "js" fn ffi_event_log_layer_provide(
  layer : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "provide"

///|
#module("effect/Layer")
extern "js" fn ffi_event_log_layer_effect(
  tag : @ffi.Js,
  eff : @ffi.Js,
) -> @ffi.Js = "effect"

///|
#module("effect/Layer")
extern "js" fn ffi_event_log_layer_provide_merge(
  layer : @ffi.Js,
  that : @ffi.Js,
) -> @ffi.Js = "provideMerge"

///|
#module("effect/Layer")
extern "js" fn ffi_event_log_layer_merge_all_3(
  a : @ffi.Js,
  b : @ffi.Js,
  c : @ffi.Js,
) -> @ffi.Js = "mergeAll"

///|
extern "js" fn ffi_event_log_import_memory_layer_raw(
  schema_box : @ffi.Js,
  specs : FixedArray[@ffi.Js],
  handler_tags : FixedArray[String],
  handler_fns : FixedArray[@ffi.Js],
  layer_provide : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  layer_effect : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  layer_provide_merge : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  layer_merge_all_3 : (@ffi.Js, @ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (schemaBox, specs, handlerTags, handlerFns, layerProvide, layerEffect, layerProvideMerge, layerMergeAll3) => Promise.all([
  #|   import("effect/reactivity/Reactivity"),
  #|   import("effect/eventlog/EventGroup"),
  #|   import("effect/eventlog/EventJournal"),
  #|   import("effect/eventlog/EventLog"),
  #|   import("effect/eventlog/EventLogEncryption"),
  #| ]).then(([R, EG, EJ, EL, ELE]) => {
  #|   let grp = EG.empty
  #|   for (const s of specs) grp = grp.add(s)
  #|   const schema = EL.schema(grp)
  #|   schemaBox.schema = schema
  #|   const handlersLayer = EL.group(grp, (h) => {
  #|     let cur = h
  #|     for (let i = 0; i < handlerTags.length; i++) {
  #|       const fn = handlerFns[i]
  #|       cur = cur.handle(handlerTags[i], ({ payload }) => fn(payload))
  #|     }
  #|     return cur
  #|   })
  #|   const identityLayer = layerProvide(
  #|     layerEffect(EL.Identity, EL.makeIdentity),
  #|     ELE.layerSubtle,
  #|   )
  #|   return layerProvideMerge(
  #|     EL.layer(schema, handlersLayer),
  #|     layerMergeAll3(EJ.layerMemory, identityLayer, R.layer),
  #|   )
  #| })

///|
fn ffi_event_log_import_memory_layer(
  schema_box : @ffi.Js,
  specs : FixedArray[@ffi.Js],
  handler_tags : FixedArray[String],
  handler_fns : FixedArray[@ffi.Js],
) -> @ffi.Js {
  ffi_event_log_import_memory_layer_raw(
    schema_box,
    specs,
    handler_tags,
    handler_fns,
    fn(a, b) { ffi_event_log_layer_provide(a, b) },
    fn(a, b) { ffi_event_log_layer_effect(a, b) },
    fn(a, b) { ffi_event_log_layer_provide_merge(a, b) },
    fn(a, b, c) { ffi_event_log_layer_merge_all_3(a, b, c) },
  )
}

///|
extern "js" fn ffi_event_log_destroy(log : @ffi.Js) -> @ffi.Js =
  #| (log) => log.destroy

///|
extern "js" fn ffi_event_journal_entries(journal : @ffi.Js) -> @ffi.Js =
  #| (journal) => journal.entries

///|
extern "js" fn ffi_event_journal_destroy(journal : @ffi.Js) -> @ffi.Js =
  #| (journal) => journal.destroy

///|
extern "js" fn ffi_encryption_generate_identity(enc : @ffi.Js) -> @ffi.Js =
  #| (enc) => enc.generateIdentity

// ---- Shared JS / Effect / Schema primitives --------------------------------

///|
#module("effect/Effect")
extern "js" fn ffi_effect_promise(thunk : () -> @ffi.Js) -> @ffi.Js = "promise"

///|
#module("effect/Effect")
extern "js" fn ffi_effect_flatten(eff : @ffi.Js) -> @ffi.Js = "flatten"

///|
#module("effect/Schema")
extern "js" fn ffi_schema_union(schemas : FixedArray[@ffi.Js]) -> @ffi.Js = "Union"

///|
#module("effect/Schema")
extern "js" fn ffi_schema_struct(fields : @ffi.Js) -> @ffi.Js = "Struct"

///|
#module("effect/Schema")
extern "js" fn ffi_schema_instance_of(ctor : @ffi.Js) -> @ffi.Js = "instanceOf"

///|
#module("effect/Schema")
extern "js" fn ffi_schema_brand(id : String) -> (@ffi.Js) -> @ffi.Js = "brand"

///|
#module("effect/Schema")
extern "js" fn ffi_schema_redacted(inner : @ffi.Js) -> @ffi.Js = "Redacted"

///|
#module("effect/Schema")
extern "js" fn ffi_schema_decode_to(
  to : @ffi.Js,
  opts : @ffi.Js,
) -> (@ffi.Js) -> @ffi.Js = "decodeTo"

///|
#module("effect/SchemaGetter")
extern "js" fn ffi_schema_getter_transform(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "transform"

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_make(value : Bytes) -> RedactedBytes = "make"

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_value_raw(redacted : RedactedBytes) -> @ffi.Js = "value"

///|
extern "js" fn ffi_clone_bytes(b : @ffi.Js) -> Bytes =
  #| (b) => b instanceof Uint8Array ? b.slice() : new Uint8Array(b)

///|
fn ffi_redacted_value(redacted : RedactedBytes) -> Bytes {
  ffi_clone_bytes(ffi_redacted_value_raw(redacted))
}

///|
#module("effect/Data")
extern "js" fn ffi_data_tagged_error(tag : String) -> @ffi.Js = "TaggedError"

///|
#module("effect/Predicate")
extern "js" fn ffi_predicate_is_tagged(u : @ffi.Js, tag : String) -> Bool = "isTagged"

///|
#module("effect/PubSub")
extern "js" fn ffi_pubsub_take(sub : EntrySubscription) -> @ffi.Js = "take"

///|
#module("effect/PubSub")
extern "js" fn ffi_pubsub_take_all(sub : EntrySubscription) -> @ffi.Js = "takeAll"

///|
#module("effect/eventlog/Event")
extern "js" fn ffi_event_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/eventlog/EventLog")
extern "js" fn ffi_event_log_schema_from_group(
  group : EventGroupRaw,
) -> EventLogSchema = "schema"

///|
extern "js" fn ffi_is_nullish(v : @ffi.Js) -> Bool =
  #| (v) => v === undefined || v === null

///|
extern "js" fn ffi_empty_obj() -> @ffi.Js =
  #| () => ({})

///|
extern "js" fn ffi_obj_set(obj : @ffi.Js, key : String, val : @ffi.Js) -> Unit =
  #| (obj, key, val) => { obj[key] = val; }

///|
extern "js" fn ffi_obj_keys(obj : @ffi.Js) -> FixedArray[String] =
  #| (obj) => Object.keys(obj || {})

///|
extern "js" fn ffi_obj_get(obj : @ffi.Js, key : String) -> @ffi.Js =
  #| (obj, key) => obj[key]

///|
extern "js" fn ffi_new_js_map() -> @ffi.Js =
  #| () => new Map()

///|
extern "js" fn ffi_js_map_set(m : @ffi.Js, k : @ffi.Js, v : @ffi.Js) -> Unit =
  #| (m, k, v) => { m.set(k, v); }

///|
extern "js" fn ffi_js_map_keys(m : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (m) => Array.from(m.keys())

///|
extern "js" fn ffi_js_map_values(m : @ffi.Js) -> FixedArray[@ffi.Js] =
  #| (m) => Array.from(m.values())

///|
extern "js" fn ffi_set_values(s : @ffi.Js) -> FixedArray[String] =
  #| (s) => Array.from(s.values())

///|
extern "js" fn ffi_option_is_some(opt : @ffi.Js) -> Bool =
  #| (opt) => Boolean(opt && opt._tag === "Some")

///|
extern "js" fn ffi_option_value(opt : @ffi.Js) -> @ffi.Js =
  #| (opt) => opt.value

///|
extern "js" fn ffi_construct_tagged_error(
  ctor : @ffi.Js,
  fields : @ffi.Js,
) -> @ffi.Js =
  #| (Ctor, fields) => new Ctor(fields)

///|
extern "js" fn ffi_mark_event_journal_error(err : @ffi.Js) -> @ffi.Js =
  #| (err) => { err["effect/eventlog/EventJournal/EventJournalError"] = "effect/eventlog/EventJournal/EventJournalError"; return err; }

///|
extern "js" fn ffi_get_prop(obj : @ffi.Js, key : String) -> @ffi.Js =
  #| (obj, key) => obj[key]

///|
extern "js" fn ffi_get_prop_str_or(
  obj : @ffi.Js,
  key : String,
  fallback : String,
) -> String =
  #| (obj, key, fallback) => (obj && typeof obj[key] === "string" ? obj[key] : fallback)

///|
extern "js" fn ffi_uint8_array_ctor() -> @ffi.Js =
  #| () => globalThis.Uint8Array

///|
extern "js" fn ffi_decode_base64_to_bytes(b64 : @ffi.Js) -> @ffi.Js =
  #| (b64) => {
  #|   const bin = atob(b64);
  #|   const out = new Uint8Array(bin.length);
  #|   for (let i = 0; i < bin.length; i++) out[i] = bin.charCodeAt(i);
  #|   return out;
  #| }

///|
extern "js" fn ffi_encode_bytes_to_base64(bytes : @ffi.Js) -> @ffi.Js =
  #| (bytes) => {
  #|   let bin = "";
  #|   for (let i = 0; i < bytes.length; i++) bin += String.fromCharCode(bytes[i]);
  #|   return btoa(bin);
  #| }

///|
extern "js" fn ffi_make_decode_to_opts(
  decode : @ffi.Js,
  encode : @ffi.Js,
) -> @ffi.Js =
  #| (decode, encode) => ({ decode, encode })

// ---- EventGroup FFI ---------------------------------------------------------

///|
extern "js" fn ffi_spec_tag(spec : @ffi.Js) -> String =
  #| (spec) => spec.tag

///|
extern "js" fn ffi_spec_with_error(
  spec : @ffi.Js,
  error : @ffi.Js,
  union_fn : (FixedArray[@ffi.Js]) -> @ffi.Js,
) -> @ffi.Js =
  #| (spec, error, unionFn) => ({
  #|   ...spec,
  #|   error: spec.error === undefined ? error : unionFn([spec.error, error]),
  #| })

///|
extern "js" fn ffi_make_event_group_raw(
  specs : FixedArray[@ffi.Js],
  make_event : (@ffi.Js) -> @ffi.Js,
) -> EventGroupRaw =
  #| (specs, makeEvent) => {
  #|   const events = {};
  #|   for (const s of specs) {
  #|     events[s.tag] = makeEvent(s);
  #|   }
  #|   const fn = () => {};
  #|   return Object.assign(fn, { "~effect/eventlog/EventGroup": "~effect/eventlog/EventGroup", events });
  #| }

// ---- EventJournal FFI -------------------------------------------------------

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_advance_sequence(
  next : Double,
  acks : FixedArray[@ffi.Js],
  first_sequence : @ffi.Js,
) -> Double = "advanceSequence"

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_entry_from_fields(
  fields : EntryFieldsValue,
) -> Entry = "entryFromFields"

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_make_entries(
  entries : FixedArray[@ffi.Js],
  after : FixedArray[EntryId],
) -> @ffi.Js = "makeEntries"

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_next_sequence_after(
  entries : FixedArray[RemoteEntry],
  next : @ffi.Js,
) -> Double = "nextSequenceAfter"

///|
#module("effect/eventlog/EventJournal")
extern "js" fn ffi_event_journal_warn_if_ahead(
  clock : JournalClock,
  ids : FixedArray[EntryId],
) -> @ffi.Js = "warnIfAhead"

///|
extern "js" fn ffi_import_event_journal_make_memory() -> @ffi.Js =
  #| () => import("effect/eventlog/EventJournal").then((m) => m.makeMemory)

///|
extern "js" fn ffi_make_remote_ack(
  entry_id : EntryId,
  sequence : Double,
) -> @ffi.Js =
  #| (entryId, sequence) => ({ entryId, sequence })

///|
extern "js" fn ffi_make_entry_input(
  event : String,
  primary_key : String,
  payload : Bytes,
) -> @ffi.Js =
  #| (event, primaryKey, payload) => ({ event, primaryKey, payload })

///|
extern "js" fn ffi_make_entry_fields_value(
  id : EntryId,
  event : String,
  primary_key : String,
  payload : Bytes,
) -> EntryFieldsValue =
  #| (id, event, primaryKey, payload) => ({ id, event, primaryKey, payload })

///|
extern "js" fn ffi_entry_fields_id(v : EntryFieldsValue) -> EntryId =
  #| (v) => v.id

///|
extern "js" fn ffi_entry_fields_event(v : EntryFieldsValue) -> String =
  #| (v) => v.event

///|
extern "js" fn ffi_entry_fields_primary_key(v : EntryFieldsValue) -> String =
  #| (v) => v.primaryKey

///|
extern "js" fn ffi_entry_fields_payload(v : EntryFieldsValue) -> Bytes =
  #| (v) => v.payload.slice()

///|
extern "js" fn ffi_entry_id(entry : Entry) -> EntryId =
  #| (entry) => entry.id

///|
extern "js" fn ffi_entry_payload(entry : Entry) -> Bytes =
  #| (entry) => entry.payload.slice()

///|
extern "js" fn ffi_entry_id_string(entry : Entry) -> String =
  #| (entry) => entry.idString

///|
extern "js" fn ffi_entry_created_at_millis(entry : Entry) -> Double =
  #| (entry) => entry.createdAtMillis

///|
extern "js" fn ffi_make_remote_entry(
  remote_sequence : Double,
  entry : Entry,
) -> RemoteEntry =
  #| (remoteSequence, entry) => ({ remoteSequence, entry })

///|
extern "js" fn ffi_make_journal_clock(
  now_millis : () -> Double,
) -> JournalClock =
  #| (nowMillis) => ({ currentTimeMillisUnsafe: nowMillis })

///|
extern "js" fn ffi_event_journal_changes(journal : EventJournal) -> @ffi.Js =
  #| (journal) => journal.changes

///|
extern "js" fn ffi_event_journal_entries_by_id(
  journal : EventJournal,
  ids : FixedArray[EntryId],
) -> @ffi.Js =
  #| (journal, ids) => journal.entriesById(ids)

///|
extern "js" fn ffi_event_journal_next_remote_sequence(
  journal : EventJournal,
  remote_id : RemoteId,
) -> @ffi.Js =
  #| (journal, remoteId) => journal.nextRemoteSequence(remoteId)

///|
extern "js" fn ffi_event_journal_with_lock(
  journal : EventJournal,
  store_id : StoreId,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (journal, storeId, effect) => journal.withLock(storeId)(effect)

///|
extern "js" fn ffi_event_journal_with_remote_uncommited(
  journal : EventJournal,
  remote_id : RemoteId,
  f : (FixedArray[Entry]) -> @ffi.Js,
) -> @ffi.Js =
  #| (journal, remoteId, f) => journal.withRemoteUncommited(remoteId, f)

///|
extern "js" fn ffi_event_journal_write(
  journal : EventJournal,
  event : String,
  primary_key : String,
  payload : Bytes,
  effect : (Entry) -> @ffi.Js,
) -> @ffi.Js =
  #| (journal, event, primaryKey, payload, effect) => journal.write({ event, primaryKey, payload, effect })

///|
extern "js" fn ffi_event_journal_write_many(
  journal : EventJournal,
  entries : FixedArray[@ffi.Js],
  effect : (FixedArray[Entry]) -> @ffi.Js,
) -> @ffi.Js =
  #| (journal, entries, effect) => journal.writeMany({ entries, effect })

///|
extern "js" fn ffi_event_journal_write_from_remote(
  journal : EventJournal,
  remote_id : RemoteId,
  entries : FixedArray[RemoteEntry],
  compact : @ffi.Js,
  effect : (FixedArray[@ffi.Js]) -> @ffi.Js,
) -> @ffi.Js =
  #| (journal, remoteId, entries, compact, effect) => journal.writeFromRemote(compact === undefined ? { remoteId, entries, effect } : { remoteId, entries, compact, effect })

///|
extern "js" fn ffi_conflict_entry(raw : @ffi.Js) -> Entry =
  #| (raw) => raw.entry

///|
extern "js" fn ffi_conflict_conflicts(raw : @ffi.Js) -> FixedArray[Entry] =
  #| (raw) => raw.conflicts

///|
extern "js" fn ffi_write_from_remote_duplicates(
  raw : @ffi.Js,
) -> FixedArray[Entry] =
  #| (raw) => raw.duplicateEntries

///|
extern "js" fn ffi_event_journal_write_remote_acks(
  journal : EventJournal,
  remote_id : RemoteId,
  acks : FixedArray[@ffi.Js],
  first_sequence : @ffi.Js,
) -> @ffi.Js =
  #| (journal, remoteId, acks, firstSequence) => journal.writeRemoteAcks(firstSequence === undefined ? { remoteId, acks } : { remoteId, acks, firstSequence })

// ---- EventLog & Registry & Identity FFI -------------------------------------

///|
extern "js" fn ffi_event_log_compact(
  log : EventLog,
  remote_id : @ffi.Js,
) -> @ffi.Js =
  #| (log, remoteId) => log.compact(remoteId === undefined ? undefined : { remoteId })

///|
extern "js" fn ffi_compact_result_remote_id(raw : @ffi.Js) -> RemoteId =
  #| (raw) => raw.remoteId

///|
extern "js" fn ffi_compact_result_status(raw : @ffi.Js) -> String =
  #| (raw) => raw.result

///|
extern "js" fn ffi_make_write_item(
  event : String,
  payload : @ffi.Js,
) -> EventWriteItem =
  #| (event, payload) => ({ event, payload })

///|
extern "js" fn ffi_event_log_write_many(
  log : EventLog,
  schema : EventLogSchema,
  events : FixedArray[EventWriteItem],
) -> @ffi.Js =
  #| (log, schema, events) => log.writeMany({ schema, events })

///|
extern "js" fn ffi_event_log_write_many_box(
  log : EventLog,
  schema_box : @ffi.Js,
  events : FixedArray[EventWriteItem],
) -> @ffi.Js =
  #| (log, schemaBox, events) => log.writeMany({ schema: schemaBox.schema, events })

///|
extern "js" fn ffi_identity_public_key(id : Identity) -> String =
  #| (id) => id.publicKey

///|
extern "js" fn ffi_identity_private_key(id : Identity) -> RedactedBytes =
  #| (id) => id.privateKey

///|
extern "js" fn ffi_identity_make(
  public_key : String,
  private_key : RedactedBytes,
) -> Identity =
  #| (publicKey, privateKey) => ({ publicKey, privateKey })

///|
extern "js" fn ffi_registry_register_handler_unsafe(
  reg : Registry,
  event : String,
  handler : RegistryHandlerItem,
) -> Unit =
  #| (reg, event, handler) => reg.registerHandlerUnsafe({ event, handler })

///|
extern "js" fn ffi_registry_handlers(reg : Registry) -> @ffi.Js =
  #| (reg) => reg.handlers

///|
#module("effect/Context")
extern "js" fn ffi_context_empty() -> @ffi.Js = "empty"

///|
extern "js" fn ffi_make_registry_handler_item(
  spec : @ffi.Js,
  make_event : (@ffi.Js) -> @ffi.Js,
  empty_ctx : @ffi.Js,
  handler : (@ffi.Js) -> @ffi.Js,
) -> RegistryHandlerItem =
  #| (spec, makeEvent, emptyCtx, handler) => ({
  #|   event: makeEvent(spec),
  #|   context: emptyCtx,
  #|   handler: ({ payload }) => handler(payload),
  #| })

///|
extern "js" fn ffi_registry_handler_item_event_tag(
  item : RegistryHandlerItem,
) -> String =
  #| (item) => item.event.tag

///|
extern "js" fn ffi_registry_register_compaction(
  reg : Registry,
  events : FixedArray[String],
  remote : @ffi.Js,
  effect : (FixedArray[Entry], Bool, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (reg, events, remote, effect) => reg.registerCompaction({
  #|   events,
  #|   ...(remote === undefined ? {} : { remote }),
  #|   effect: (opts) => effect(opts.entries, Boolean(opts.remote), opts.write),
  #| })

///|
extern "js" fn ffi_call_compaction_write(
  write_fn : @ffi.Js,
  entry : Entry,
  source : @ffi.Js,
) -> @ffi.Js =
  #| (writeFn, entry, source) => source === undefined ? writeFn(entry) : writeFn(entry, source)

///|
extern "js" fn ffi_registry_compactors(reg : Registry) -> @ffi.Js =
  #| (reg) => reg.compactors

///|
extern "js" fn ffi_compactor_events(c : RegisteredCompactor) -> @ffi.Js =
  #| (c) => c.events

///|
extern "js" fn ffi_compactor_remote(c : RegisteredCompactor) -> Bool =
  #| (c) => Boolean(c.remote)

///|
extern "js" fn ffi_registry_register_remote(
  reg : Registry,
  remote : EventLogRemote,
) -> @ffi.Js =
  #| (reg, remote) => reg.registerRemote(remote)

///|
extern "js" fn ffi_registry_remotes(reg : Registry) -> @ffi.Js =
  #| (reg) => reg.remotes

///|
extern "js" fn ffi_registry_handle_remote(
  reg : Registry,
  handler : (EventLogRemote) -> @ffi.Js,
) -> @ffi.Js =
  #| (reg, handler) => reg.handleRemote(handler)

///|
extern "js" fn ffi_registry_register_reactivity(
  reg : Registry,
  keys : @ffi.Js,
) -> @ffi.Js =
  #| (reg, keys) => reg.registerReactivity(keys)

///|
extern "js" fn ffi_registry_reactivity_keys(reg : Registry) -> @ffi.Js =
  #| (reg) => reg.reactivityKeys

// ---- EventLogEncryption / EventLogRemote / EventLogServer FFI ---------------

///|
extern "js" fn ffi_import_event_log_encryption_make() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogEncryption").then((m) => m.make)

///|
extern "js" fn ffi_event_log_remote_id(remote : EventLogRemote) -> RemoteId =
  #| (remote) => remote.id

///|
extern "js" fn ffi_event_log_remote_first_sequence(
  remote : EventLogRemote,
) -> @ffi.Js =
  #| (remote) => remote.firstSequence

///|
extern "js" fn ffi_event_log_remote_compaction(
  remote : EventLogRemote,
) -> @ffi.Js =
  #| (remote) => remote.compaction

///|
extern "js" fn ffi_remote_compaction_abort(
  comp : EventLogRemoteCompaction,
  identity : EventLogIdentity,
  store_id : StoreId,
  stage_id : String,
) -> @ffi.Js =
  #| (comp, identity, storeId, stageId) => comp.abort({ identity, storeId, stageId })

///|
extern "js" fn ffi_import_event_log_remote_make_unencrypted() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogRemote").then((m) => m.makeUnencrypted)

///|
extern "js" fn ffi_import_connection_writes_make() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogServer").then((m) => new m.ConnectionWrites())

///|
extern "js" fn ffi_connection_writes_track(
  cw : ConnectionWrites,
  public_key : String,
  store_id : StoreId,
  entry_ids : FixedArray[EntryId],
  write : @ffi.Js,
) -> @ffi.Js =
  #| (cw, publicKey, storeId, entryIds, write) => cw.track({ publicKey, storeId, entryIds }, write)

///|
extern "js" fn ffi_connection_writes_filter(
  cw : ConnectionWrites,
  public_key : String,
  store_id : StoreId,
  entry_ids : (@ffi.Js) -> FixedArray[EntryId],
  sequence : (@ffi.Js) -> Double,
  stream : @ffi.Js,
) -> @ffi.Js =
  #| (cw, publicKey, storeId, entryIds, sequence, stream) => cw.filter({ publicKey, storeId, entryIds, sequence }, stream)

///|
#module("effect/eventlog/EventLogServer")
extern "js" fn ffi_server_make_framer() -> (Bytes) -> FixedArray[FramedMessage] = "makeFramer"

///|
extern "js" fn ffi_framed_message_tag(msg : FramedMessage) -> String =
  #| (msg) => msg._tag

///|
extern "js" fn ffi_framed_message_data(msg : FramedMessage) -> Bytes =
  #| (msg) => msg.data.slice()

// ---- EventLogServerEncrypted & Unencrypted FFI ------------------------------

///|
extern "js" fn ffi_storage_get_id(s : Storage) -> @ffi.Js =
  #| (s) => s.getId

///|
extern "js" fn ffi_storage_first_sequence(s : Storage) -> @ffi.Js =
  #| (s) => s.firstSequence

///|
extern "js" fn ffi_storage_compaction(s : Storage) -> @ffi.Js =
  #| (s) => s.compaction

///|
extern "js" fn ffi_storage_compaction_config(
  sc : StorageCompaction,
) -> CompactionConfig =
  #| (sc) => sc.config

///|
extern "js" fn ffi_storage_compaction_history(
  sc : StorageCompaction,
  public_key : String,
  store_id : StoreId,
) -> @ffi.Js =
  #| (sc, publicKey, storeId) => sc.history(publicKey, storeId)

///|
extern "js" fn ffi_unencrypted_storage_get_id(
  s : UnencryptedStorage,
) -> @ffi.Js =
  #| (s) => s.getId

///|
extern "js" fn ffi_unencrypted_storage_first_sequence(
  s : UnencryptedStorage,
) -> @ffi.Js =
  #| (s) => s.firstSequence

///|
extern "js" fn ffi_unencrypted_storage_get_or_create_session_auth_binding(
  s : UnencryptedStorage,
  public_key : String,
  signing_public_key : Bytes,
) -> @ffi.Js =
  #| (s, publicKey, signingPublicKey) => s.getOrCreateSessionAuthBinding(publicKey, signingPublicKey)

///|
extern "js" fn ffi_unencrypted_storage_entries_after(
  s : UnencryptedStorage,
  store_id : StoreId,
  entry : Entry,
  batch : @ffi.Js,
) -> @ffi.Js =
  #| (s, storeId, entry, batch) => batch === undefined ? s.entriesAfter(storeId, entry) : s.entriesAfter(storeId, entry, batch)

///|
extern "js" fn ffi_unencrypted_storage_write(
  s : UnencryptedStorage,
  store_id : StoreId,
  entries : FixedArray[Entry],
) -> @ffi.Js =
  #| (s, storeId, entries) => s.write(storeId, entries)

///|
extern "js" fn ffi_unencrypted_storage_changes(
  s : UnencryptedStorage,
  store_id : StoreId,
  start_sequence : Double,
  compactors : @ffi.Js,
) -> @ffi.Js =
  #| (s, storeId, startSequence, compactors) => s.changes({ storeId, startSequence, compactors })

///|
extern "js" fn ffi_unencrypted_storage_with_transaction(
  s : UnencryptedStorage,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (s, effect) => s.withTransaction(effect)

///|
extern "js" fn ffi_import_server_unencrypted_make() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogServerUnencrypted").then((m) => m.make)

///|
extern "js" fn ffi_import_server_unencrypted_make_storage_memory() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogServerUnencrypted").then((m) => m.makeStorageMemory)

///|
extern "js" fn ffi_call_server_unencrypted_write(
  write_fn : EventLogServerUnencryptedMakeWriteOut,
  store_id : StoreId,
  event : String,
  payload : @ffi.Js,
) -> @ffi.Js =
  #| (writeFn, storeId, event, payload) => writeFn({ storeId, event, payload })

///|
extern "js" fn ffi_import_session_auth_make_challenge() -> @ffi.Js =
  #| () => import("effect/eventlog/EventLogSessionAuth").then((m) => m.makeSessionAuthChallenge)

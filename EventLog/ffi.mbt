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
extern "js" fn ffi_event_log_import_memory_layer(
  schema_box : @ffi.Js,
  specs : FixedArray[@ffi.Js],
  handler_tags : FixedArray[String],
  handler_fns : FixedArray[@ffi.Js],
) -> @ffi.Js =
  #| (schemaBox, specs, handlerTags, handlerFns) => Promise.all([
  #|   import("effect/Layer"),
  #|   import("effect/Effect"),
  #|   import("effect/reactivity/Reactivity"),
  #|   import("effect/eventlog/EventGroup"),
  #|   import("effect/eventlog/EventJournal"),
  #|   import("effect/eventlog/EventLog"),
  #|   import("effect/eventlog/EventLogEncryption"),
  #| ]).then(([L, E, R, EG, EJ, EL, ELE]) => {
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
  #|   const identityLayer = L.provide(
  #|     L.effect(EL.Identity, EL.makeIdentity),
  #|     ELE.layerSubtle,
  #|   )
  #|   return L.provideMerge(
  #|     EL.layer(schema, handlersLayer),
  #|     L.mergeAll(EJ.layerMemory, identityLayer, R.layer),
  #|   )
  #| })

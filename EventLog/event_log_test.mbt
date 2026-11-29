///|
#derive(Eq, Debug)
struct NoteAdded {
  id : String
  title : String
}

///|
fn note_added_schema() -> @Schema.Schema[NoteAdded, @Schema.Wire] {
  @Schema.struct2(
    fn(id, title) { NoteAdded::{ id, title, } },
    @Schema.field("id", @Schema.string(), fn(n) { n.id }),
    @Schema.field("title", @Schema.string(), fn(n) { n.title }),
  )
}

///|
struct LogOnly {
  log : @Effect.Provided[@EventLog.EventLog]
}

///|
impl @EventLog.HasEventLog for LogOnly with fn event_log_cap(self) {
  self.log
}

///|
async test "EventGroup + EventLog writes, projects handlers, and records journal entries" {
  let seen : Array[String] = []
  let note_added = @EventLog.EventDef::infallible(
    "NoteAdded",
    payload=note_added_schema(),
    success=@Schema.int(),
    primary_key=fn(n) { n.id },
  )
  let group = @EventLog.EventGroup::empty().add(note_added)
  let log_layer : @Effect.Layer[LogOnly, Error, @Effect.NoEnv] = group
    .memory_layer_async([
      note_added.handler(fn(n) {
        @Effect.sync(fn() {
          seen.push("\{n.id}:\{n.title}")
          seen.length()
        })
      }),
    ])
    .prove(fn(log) { LogOnly::{ log, } })
  let prog : @Effect.Effect[
    (Int32, Int32, Array[@EventLog.JournalEntry]),
    Error,
    LogOnly,
  ] = @Effect.gen(g => {
    let c1 = group
      .write_infallible(note_added, NoteAdded::{ id: "n1", title: "First", })
      .bind(g)
    let c2 = group
      .write_infallible(note_added, NoteAdded::{ id: "n2", title: "Second", })
      .bind(g)
    let log = @EventLog.event_log().bind(g)
    let entries = log.entries().bind(g)
    (c1, c2, entries)
  })
  assert_eq(
    prog.provide_layer(log_layer) |> @Async.wait,
    (
      1,
      2,
      [
        @EventLog.JournalEntry::{ event: "NoteAdded", primary_key: "n1", },
        @EventLog.JournalEntry::{ event: "NoteAdded", primary_key: "n2", },
      ],
    ),
  )
  assert_eq(seen, ["n1:First", "n2:Second"])
}

///|
priv struct ProjectionStore {
  tag : String
}

///|
impl @Effect.ServiceTag for ProjectionStore with fn service_id() {
  "test/EventLogProjectionStore"
}

///|
async test "EventLog: service-ful handler_in receives ambient ProjectionStore service and write_result preserves domain errors" {
  let note_added = @EventLog.EventDef::make(
    "NoteAdded",
    payload=note_added_schema(),
    success=@Schema.string(),
    error=@Schema.string(),
    primary_key=fn(n) { n.id },
  )
  let group = @EventLog.EventGroup::empty().add(note_added)
  let log_in : @Effect.Layer[
    @Effect.Provided[@EventLog.EventLog],
    Error,
    @Effect.Provided[ProjectionStore],
  ] = group.memory_layer_in_async([
    note_added.handler_in(fn(n) {
      if n.title.length() == 0 {
        @Effect.fail("empty-title")
      } else {
        @Effect.service(fn(s : @Effect.Provided[ProjectionStore]) { s }).map(fn(
          st,
        ) {
          st.tag + ":" + n.id + ":" + n.title
        })
      }
    }),
  ])
  let store_layer : @Effect.Layer[
    @Effect.Provided[ProjectionStore],
    Error,
    @Effect.NoEnv,
  ] = @Effect.Layer::succeed(ProjectionStore::{ tag: "proj", })
  let log_layer = log_in
    .provide(store_layer)
    .prove(fn(log) { LogOnly::{ log, } })
  let prog : @Effect.Effect[(String, String), Error, LogOnly] = @Effect.gen(g => {
    let ok_s = match
      group
      .write_result(note_added, NoteAdded::{ id: "k1", title: "Hello", })
      .bind(g) {
      Ok(s) => s
      Err(_) => "err"
    }
    let err_s = match
      group
      .write_result(note_added, NoteAdded::{ id: "k2", title: "", })
      .bind(g) {
      Err(@EventLog.Domain(m)) => m
      _ => "unexpected"
    }
    (ok_s, err_s)
  })
  assert_eq(
    prog.provide_layer(log_layer) |> @Async.wait,
    ("proj:k1:Hello", "empty-title"),
  )
}

///|
priv struct EvObjErrA {
  code : String
  detail : String
}

///|
priv struct EvObjErrB {
  num : Int32
}

///|
async test "EventLog: write_result encodeUnknownSync matches Schema.object errors and rejects mismatched shapes as Unexpected" {
  let err_a_schema : @Schema.Schema[EvObjErrA, @Schema.Wire] = @Schema.object(fn(
    o,
  ) {
    let code = o.req("code", @Schema.string(), fn(e) { e.code })
    let detail = o.req("detail", @Schema.string(), fn(e) { e.detail })
    fn() { EvObjErrA::{ code: code(), detail: detail(), } }
  })
  let err_b_schema : @Schema.Schema[EvObjErrB, @Schema.Wire] = @Schema.object(fn(
    o,
  ) {
    let num = o.req("num", @Schema.int32(), fn(e) { e.num })
    fn() { EvObjErrB::{ num: num(), } }
  })

  let ev_a = @EventLog.EventDef::make(
    "EvA",
    payload=note_added_schema(),
    success=@Schema.string(),
    error=err_a_schema,
    primary_key=fn(n) { n.id },
  )
  let ev_b_server = @EventLog.EventDef::make(
    "EvB",
    payload=note_added_schema(),
    success=@Schema.string(),
    error=err_b_schema,
    primary_key=fn(n) { n.id },
  )
  let ev_b_mismatch = @EventLog.EventDef::make(
    "EvB",
    payload=note_added_schema(),
    success=@Schema.string(),
    error=err_a_schema,
    primary_key=fn(n) { n.id },
  )

  let group = @EventLog.EventGroup::empty().add(ev_a).add(ev_b_server)
  let log_layer : @Effect.Layer[LogOnly, Error, @Effect.NoEnv] = group
    .memory_layer_async([
      ev_a.handler(fn(n) {
        if n.title == "fail" {
          @Effect.fail(EvObjErrA::{ code: "EV1", detail: n.id, })
        } else {
          @Effect.succeed("ok:" + n.title)
        }
      }),
      ev_b_server.handler(fn(_) { @Effect.fail(EvObjErrB::{ num: 77, }) }),
    ])
    .prove(fn(log) { LogOnly::{ log, } })

  let prog : @Effect.Effect[(String, String, String), Error, LogOnly] = @Effect.gen(g => {
      let ok_s = match
        group.write_result(ev_a, NoteAdded::{ id: "1", title: "good", }).bind(g) {
        Ok(s) => s
        Err(_) => "err"
      }
      let dom_s = match
        group.write_result(ev_a, NoteAdded::{ id: "2", title: "fail", }).bind(g) {
        Err(@EventLog.Domain(e)) => e.code + ":" + e.detail
        _ => "wrong"
      }
      let mismatch_s = match
        group
        .write_result(ev_b_mismatch, NoteAdded::{ id: "3", title: "any", })
        .bind(g) {
        Err(@EventLog.Unexpected(_)) => "unexpected-ok"
        Err(@EventLog.Domain(_)) => "mis-cast-domain"
        Err(@EventLog.Journal(_)) => "wrong-journal"
        Ok(_) => "wrong-ok"
      }
      (ok_s, dom_s, mismatch_s)
    },
  )
  assert_eq(
    prog.provide_layer(log_layer) |> @Async.wait,
    ("ok:good", "EV1:2", "unexpected-ok"),
  )
}

///|
async test "EventLog: entries and destroy round-trip" {
  let ev = @EventLog.EventDef::infallible(
    "NoteAdded",
    payload=note_added_schema(),
    success=@Schema.string(),
    primary_key=fn(n) { n.id },
  )
  let group = @EventLog.EventGroup::empty().add(ev)
  let log_layer : @Effect.Layer[LogOnly, Error, @Effect.NoEnv] = group
    .memory_layer_async([
      ev.handler(fn(n) { @Effect.succeed("saved:" + n.title) }),
    ])
    .prove(fn(log) { LogOnly::{ log, } })

  let prog : @Effect.Effect[(Int32, Int32), Error, LogOnly] = @Effect.gen(g => {
    let _res = group
      .write_infallible(ev, NoteAdded::{ id: "n1", title: "hello", })
      .bind(g)
    let log = @EventLog.event_log().bind(g)
    let before = log.entries().bind(g)
    log.destroy().bind(g)
    let after = log.entries().bind(g)
    (before.length(), after.length())
  })
  assert_eq(prog.provide_layer(log_layer) |> @Async.wait, (1, 0))
}

///|
priv suberror JournalAbortError {
  Aborted(String)
}

///|
priv struct ExtraDomainErr {
  tag_err : String
}

///|
async test "EventGroup: events, add_error, to_raw, to_schema, and write_many" {
  let ev1 = @EventLog.EventDef::infallible(
    "NoteAdded",
    payload=note_added_schema(),
    success=@Schema.string(),
    primary_key=fn(n) { n.id },
  )
  let err_schema : @Schema.Schema[ExtraDomainErr, @Schema.Wire] = @Schema.object(fn(
      o,
    ) {
      let tag_err = o.req("tag_err", @Schema.string(), fn(e) { e.tag_err })
      fn() { ExtraDomainErr::{ tag_err: tag_err(), } }
    },
  )
  let group = @EventLog.EventGroup::empty().add(ev1)
  let events_map = group.events()
  assert_eq(events_map.length(), 1)
  assert_eq(
    events_map.get("NoteAdded").map(fn(s) { s.tag() }),
    Some("NoteAdded"),
  )
  assert_true(@EventLog.event_group_is_event_group(group.to_raw()))
  assert_true(@EventLog.is_event_log_schema(group.to_schema()))

  let group_with_err = group.add_error(err_schema)
  assert_eq(group_with_err.events().length(), 1)

  let ev_fallible : @EventLog.EventDef[NoteAdded, String, ExtraDomainErr] = @EventLog.EventDef::make(
    "NoteFail",
    payload=note_added_schema(),
    success=@Schema.string(),
    error=err_schema,
    primary_key=fn(n) { n.id },
  )
  let group2 = @EventLog.EventGroup::empty().add(ev1).add(ev_fallible)
  let log_layer : @Effect.Layer[LogOnly, Error, @Effect.NoEnv] = group2
    .memory_layer_async([
      ev1.handler(fn(n) { @Effect.succeed("ok:" + n.title) }),
      ev_fallible.handler(fn(n) {
        if n.title == "bad" {
          @Effect.fail(ExtraDomainErr::{ tag_err: "bad-note", })
        } else {
          @Effect.succeed("good:" + n.title)
        }
      }),
    ])
    .prove(fn(log) { LogOnly::{ log, } })

  let schema2 = group2.to_schema()
  let prog : @Effect.Effect[
    (Array[String], Array[String], Int32),
    Error,
    LogOnly,
  ] = @Effect.gen(g => {
    let batch1 = group2
      .write_many_infallible(ev1, [
        NoteAdded::{ id: "a", title: "one", },
        NoteAdded::{ id: "b", title: "two", },
      ])
      .bind(g)
    let log = @EventLog.event_log().bind(g)
    let batch2 = log
      .write_many(schema2, [
        ev1.write_item(NoteAdded::{ id: "c", title: "three", }),
        ev_fallible.write_item(NoteAdded::{ id: "d", title: "four", }),
      ])
      .bind(g)
    let strs = batch2.map(fn(r) { r.as_string().unwrap_or("") })
    let compact_res = log.compact().bind(g)
    (batch1, strs, compact_res.length())
  })
  assert_eq(
    prog.provide_layer(log_layer) |> @Async.wait,
    (["ok:one", "ok:two"], ["ok:three", "good:four"], 0),
  )
}

///|
async test "EventJournal: make_memory, write/write_many, entries_by_id, changes, lock, remote acks & helpers" {
  let rid = @EventLog.event_journal_make_remote_id_unsafe()
  let eid1 = @EventLog.event_journal_make_entry_id_unsafe(msecs=1000.0)
  let eid2 = @EventLog.event_journal_make_entry_id_unsafe(msecs=2000.0)
  assert_eq(@EventLog.event_journal_entry_id_millis(eid1), 1000.0)
  assert_eq(@EventLog.RemoteId::from_bytes(rid.bytes()).bytes(), rid.bytes())
  assert_eq(@EventLog.StoreId::make("store-a").value(), "store-a")

  let fields = @EventLog.EntryFieldsValue::make(
    id=eid1,
    event="Ev1",
    primary_key="pk1",
    payload=b"abc",
  )
  let _ef_schema = @EventLog.event_journal_entry_fields()
  let built_entry = @EventLog.event_journal_entry_from_fields(fields)
  assert_eq(built_entry.event(), "Ev1")
  assert_eq(built_entry.primary_key(), "pk1")
  assert_eq(built_entry.payload(), b"abc")
  assert_eq(built_entry.created_at_millis(), 1000.0)
  assert_eq(fields.id().bytes(), eid1.bytes())
  assert_eq(fields.event(), "Ev1")
  assert_eq(fields.primary_key(), "pk1")
  assert_eq(fields.payload(), b"abc")

  let remote_e1 = @EventLog.RemoteEntry::make(1.0, built_entry)
  assert_eq(@EventLog.event_journal_next_sequence_after([remote_e1]), 2.0)
  assert_eq(
    @EventLog.event_journal_advance_sequence(0.0, [
      @EventLog.RemoteAck::{ entry_id: eid1, sequence: 0.0, },
      @EventLog.RemoteAck::{ entry_id: eid2, sequence: 2.0, },
    ]),
    1.0,
  )

  let prog : @Effect.Effect[
    (Int32, Int32, String, Double, Int32, Int32, Int32, @EventLog.EventJournal),
    Error,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    let made = @EventLog.event_journal_make_entries(
        [
          @EventLog.EntryInput::{
            event: "E1",
            primary_key: "k1",
            payload: b"x",
          },
          @EventLog.EntryInput::{
            event: "E2",
            primary_key: "k2",
            payload: b"y",
          },
        ],
        [eid1],
      )
      .widen()
      .bind(g)
    assert_eq(made.length(), 2)

    let clock = @EventLog.JournalClock::make(fn() { 1000.0 })
    @EventLog.event_journal_warn_if_ahead(clock, [eid1]).bind(g)

    let journal : @EventLog.EventJournal = @EventLog.event_journal_make_memory().bind(
      g,
    )
    let store = @EventLog.StoreId::make("s1")

    let mut sub_count = 0
    let sub_prog : @Effect.Effect[Unit, Error, @Effect.ScopeOnly] = @Effect.gen(sg => {
        let sub = journal.changes().bind(sg)
        let _ = journal
          .with_lock(
            store,
            journal.write(event="SubEv", primary_key="sub1", payload=b"s", fn(
              e,
            ) {
              @Effect.succeed(e.id_string())
            }),
          )
          .bind(sg)
        let taken = sub.take().bind(sg)
        assert_eq(taken.event(), "SubEv")
        sub_count = sub_count + 1
      },
    )
    @Effect.scoped(sub_prog).bind(g)

    let res_write = journal
      .with_lock(
        store,
        journal.write(event="Created", primary_key="id1", payload=b"p1", fn(e) {
          @Effect.succeed(e.id_string())
        }),
      )
      .bind(g)

    let written_ids = journal
      .write_many(
        [
          @EventLog.EntryInput::{
            event: "Updated",
            primary_key: "id1",
            payload: b"p2",
          },
        ],
        fn(es) { @Effect.succeed(es.map(fn(e) { e.id() })) },
      )
      .bind(g)

    let by_id = journal.entries_by_id([written_ids[0], eid2]).widen().bind(g)
    let found_count = by_id.filter(fn(x) { x is Some(_) }).length()

    let re_remote = @EventLog.RemoteEntry::make(
      0.0,
      @EventLog.event_journal_entry_from_fields(
        @EventLog.EntryFieldsValue::make(
          id=eid2,
          event="RemoteEv",
          primary_key="r1",
          payload=b"r",
        ),
      ),
    )
    let mut seen_conflicts = 0
    let wfr = journal
      .write_from_remote(remote_id=rid, entries=[re_remote], effect=fn(cs) {
        seen_conflicts = cs.length()
        @Effect.succeed(())
      })
      .widen()
      .bind(g)
    assert_eq(seen_conflicts, 1)

    journal
    .write_remote_acks(remote_id=rid, acks=[
      @EventLog.RemoteAck::{ entry_id: written_ids[0], sequence: 0.0, },
    ])
    .widen()
    .bind(g)
    let next_seq = journal.next_remote_sequence(rid).widen().bind(g)

    let uncommited = journal
      .with_remote_uncommited(rid, fn(es) { @Effect.succeed(es.length()) })
      .bind(g)

    let all_entries = journal.entries().bind(g)
    (
      all_entries.length(),
      found_count,
      res_write,
      next_seq,
      wfr.duplicate_entries.length(),
      uncommited.unwrap_or(0),
      sub_count,
      journal,
    )
  })
  let (
    n_entries,
    n_found,
    _id_s,
    next_seq,
    dup_len,
    uncommited_n,
    sub_count,
    journal,
  ) = prog |> @Async.wait
  assert_eq(n_entries, 4)
  assert_eq(n_found, 1)
  assert_eq(next_seq, 1.0)
  assert_eq(dup_len, 0)
  assert_true(uncommited_n >= 1)
  assert_eq(sub_count, 1)

  let fail_eff : @Effect.Effect[Unit, Error, @Effect.NoEnv] = journal.write(
    event="FailEv",
    primary_key="id-bad",
    payload=b"bad",
    fn(_) {
      (
        @Effect.fail(Aborted("nope")).widen() :
        @Effect.Effect[Unit, Error, @Effect.NoEnv])
    },
  )
  let mut aborted_caught = false
  try {
    let _ = fail_eff |> @Async.wait
    fail("expected Aborted error")
  } catch {
    Aborted(m) => if m == "nope" { aborted_caught = true }
    _ => fail("unexpected error")
  }
  assert_true(aborted_caught)
  let after_abort = journal.entries() |> @Async.wait
  assert_eq(after_abort.length(), 4)
}

///|
async test "EventLog Registry, Identity, EventLogSessionAuth constants & errors, and Server Storage" {
  assert_eq(@EventLog.session_auth_payload_context(), "eventlog-auth-v1")
  assert_eq(@EventLog.session_auth_ed25519_public_key_length(), 32)
  assert_eq(@EventLog.session_auth_ed25519_signature_length(), 64)
  assert_eq(@EventLog.session_auth_challenge_length(), 32)
  assert_eq(@EventLog.session_auth_challenge_ttl_millis(), 30000)

  let je = @EventLog.EventJournalError::make(method_name="write", cause="disk")
  assert_true(@EventLog.EventJournalError::is_instance(je))
  assert_eq(je.method_name(), "write")
  assert_true(je.message().length() >= 0)

  let re = @EventLog.EventLogRemoteError::make(
    method_name="changes",
    cause="net",
  )
  assert_true(@EventLog.EventLogRemoteError::is_instance(re))
  assert_eq(re.method_name(), "changes")

  let cir = @EventLog.CompactionInvalidRequest::make(
    stage_id="st1",
    message="bad",
  )
  assert_true(@EventLog.CompactionInvalidRequest::is_instance(cir))
  assert_eq(cir.stage_id(), "st1")
  assert_eq(cir.message(), "bad")

  let cnf = @EventLog.CompactionNotFound::make(stage_id="st2")
  assert_true(@EventLog.CompactionNotFound::is_instance(cnf))
  assert_eq(cnf.stage_id(), "st2")

  let crb = @EventLog.CompactionRollbackError::make(reason="NotActive")
  assert_true(@EventLog.CompactionRollbackError::is_instance(crb))
  assert_eq(crb.reason(), "NotActive")

  let store = @EventLog.StoreId::make("store-1")
  let sae = @EventLog.EventLogServerAuthError::make(
    reason="Forbidden",
    public_key="pk1",
    store_id=store,
    message="denied",
  )
  assert_true(@EventLog.EventLogServerAuthError::is_instance(sae))
  assert_eq(sae.reason(), "Forbidden")
  assert_eq(sae.public_key(), "pk1")
  assert_eq(sae.store_id().map(fn(s) { s.value() }), Some("store-1"))
  assert_eq(sae.message(), Some("denied"))

  let sse = @EventLog.EventLogServerStoreError::make(
    reason="NotFound",
    public_key="pk2",
    store_id=store,
    message="missing",
  )
  assert_true(@EventLog.EventLogServerStoreError::is_instance(sse))
  assert_eq(sse.reason(), "NotFound")
  assert_eq(sse.public_key(), Some("pk2"))
  assert_eq(sse.store_id().map(fn(s) { s.value() }), Some("store-1"))
  assert_eq(sse.message(), Some("missing"))

  let auth_err = @EventLog.EventLogSessionAuthError::make(
    reason="InvalidPayload",
    message="short",
  )
  assert_true(@EventLog.EventLogSessionAuthError::is_instance(auth_err))
  assert_eq(auth_err.reason(), "InvalidPayload")
  assert_eq(auth_err.message(), "short")

  let challenge = (
      @EventLog.session_auth_make_session_auth_challenge().widen() :
      @Effect.Effect[Bytes, Error, @Effect.NoEnv])
    |> @Async.wait
  assert_eq(challenge.length(), @EventLog.session_auth_challenge_length())

  let bad_auth_eff : @Effect.Effect[
    @EventLog.SessionAuthPayload,
    Error,
    @Effect.NoEnv,
  ] = @EventLog.session_auth_decode_session_auth_payload(b"bad").widen()
  let mut bad_reason = ""
  try {
    let _ = bad_auth_eff |> @Async.wait
    fail("expected InvalidPayload EventLogSessionAuthError")
  } catch {
    @Effect.UpstreamError(..) as ue =>
      match @EventLog.EventLogSessionAuthError::from_upstream(ue) {
        Some(e) => bad_reason = e.reason()
        None => fail("expected EventLogSessionAuthError")
      }
    _ => fail("unexpected error variant")
  }
  assert_eq(bad_reason, "InvalidPayload")

  let framer = @EventLog.server_make_framer()
  let single = framer(b"hello")
  assert_eq(single.length(), 1)
  assert_eq(single[0].tag(), "Single")
  assert_eq(single[0].data(), b"hello")

  let _id_schema = @EventLog.event_log_identity_schema()
  let _enc_eff : @Effect.Effect[
    @EventLog.EventLogEncryption,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @EventLog.EventLogEncryption::make()

  let enc_layer = @EventLog.encryption_subtle_layer()
  let id_prog : @Effect.Effect[
    (String, Int32),
    Error,
    @Effect.Provided[@EventLog.EventLogEncryption],
  ] = @Effect.gen(g => {
    let enc = @EventLog.event_log_encryption().bind(g)
    let gen_id = enc.generate_identity().bind(g)
    let id = gen_id.to_identity()
    let encoded = @EventLog.encode_identity_string(
      public_key=id.public_key(),
      private_key=@Providers.Redacted::make(id.private_key().value()),
    )
    let decoded = @EventLog.decode_identity_string(encoded).to_identity()
    assert_eq(decoded.public_key(), id.public_key())
    assert_eq(decoded.private_key().value(), id.private_key().value())
    let raw_id = @EventLog.Identity::make(
      public_key="pk-raw",
      private_key=@EventLog.RedactedBytes::make(b"secret"),
    )
    assert_eq(raw_id.public_key(), "pk-raw")
    assert_eq(raw_id.private_key().value(), b"secret")
    let _sa_id = raw_id.to_session_auth_identity()
    let _enc_id = raw_id.to_encryption_identity()
    let signing_pub = @EventLog.session_auth_derive_signing_public_key(
      public_key=id.public_key(),
      private_key=@Providers.Redacted::make(id.private_key().value()),
    ).bind(g)
    (id.public_key(), signing_pub.length())
  })
  let (_pk, signing_len) = id_prog.provide_layer(enc_layer) |> @Async.wait
  assert_eq(signing_len, @EventLog.session_auth_ed25519_public_key_length())

  let reg_layer : @Effect.Layer[
    @Effect.Provided[@EventLog.Registry],
    Error,
    @Effect.NoEnv,
  ] = @EventLog.registry_layer()
  let ev_def = @EventLog.EventDef::infallible(
    "Ping",
    payload=@Schema.string(),
    success=@Schema.string(),
    primary_key=fn(s) { s },
  )
  let reg_prog : @Effect.Effect[
    (Int32, Int32, Int32),
    Error,
    @Effect.Provided[@EventLog.Registry],
  ] = @Effect.gen(g => {
    let reg = @EventLog.registry().bind(g)
    let item = @EventLog.RegistryHandlerItem::make(ev_def, fn(s) {
      @Effect.succeed("pong:" + s)
    })
    assert_eq(item.event_tag(), "Ping")
    reg.register_handler_unsafe(event="Ping", handler=item)
    reg.handle_remote(fn(_) { @Effect.succeed(()) }).bind(g)
    let rkeys : Map[String, Array[String]] = Map([])
    rkeys["Ping"] = ["pings"]
    let scoped_eff : @Effect.Effect[Unit, Error, @Effect.ScopeOnly] = @Effect.gen(sg => {
        reg.register_reactivity(rkeys).bind(sg)
        reg
        .register_compaction(
          ["Ping"],
          fn(entries, _is_remote, write_fn) {
            if entries.length() > 0 {
              write_fn(entries[0], None)
            } else {
              @Effect.succeed(())
            }
          },
          remote=true,
        )
        .bind(sg)
      },
    )
    @Effect.scoped(scoped_eff).bind(g)
    let _rems = reg.remotes()
    (
      reg.handlers().length(),
      reg.compactors().length(),
      reg.reactivity_keys().length(),
    )
  })
  let (h_len, c_len, rk_len) = reg_prog.provide_layer(reg_layer) |> @Async.wait
  assert_eq(h_len, 1)
  assert_eq(c_len, 1)
  assert_eq(rk_len, 1)

  let cw_eff : @Effect.Effect[@EventLog.ConnectionWrites, Error, @Effect.NoEnv] = @EventLog.ConnectionWrites::make()
  let cw = cw_eff |> @Async.wait
  let tracked_eff : @Effect.Effect[
    Array[@EventLog.RemoteAck],
    Error,
    @Effect.NoEnv,
  ] = cw.track(
    public_key="pk",
    store_id=store,
    entry_ids=[@EventLog.event_journal_make_entry_id_unsafe()],
    @Effect.succeed([]),
  )
  let tracked = tracked_eff |> @Async.wait
  assert_eq(tracked.length(), 0)

  let storage_prog : @Effect.Effect[
    (Int32, Int32, Int32),
    Error,
    @Effect.ScopeOnly,
  ] = @Effect.gen(g => {
    let enc_s = @EventLog.server_encrypted_make_storage_memory().bind(g)
    let enc_rid = enc_s.get_id().bind(g)
    assert_eq(enc_rid.bytes().length(), 16)
    assert_true(enc_s.first_sequence() is None)
    let comp = enc_s.compaction().unwrap()
    let _cfg = comp.config()
    let hist = comp.history("pk", store).bind(g)

    let unenc_s = @EventLog.server_unencrypted_make_storage_memory().bind(g)
    let unenc_rid = unenc_s.get_id().bind(g)
    assert_eq(unenc_rid.bytes().length(), 16)
    assert_eq(unenc_s.first_sequence(), Some(1.0))
    let bound_key = unenc_s
      .get_or_create_session_auth_binding("pk", b"key-bytes")
      .bind(g)
    assert_eq(bound_key, b"key-bytes")
    let e_a = @EventLog.event_journal_entry_from_fields(
      @EventLog.EntryFieldsValue::make(
        id=@EventLog.event_journal_make_entry_id_unsafe(msecs=3000.0),
        event="Ping",
        primary_key="p1",
        payload=b"1",
      ),
    )
    let written = unenc_s.with_transaction(unenc_s.write(store, [e_a])).bind(g)
    let after = unenc_s.entries_after(store, e_a, batch=[e_a]).bind(g)
    let _filtered_stream : @Stream.Stream[
      @EventLog.RemoteEntry,
      Error,
      @Effect.NoEnv,
    ] = cw.filter(
      public_key="pk",
      store_id=store,
      entry_ids=fn(re : @EventLog.RemoteEntry) { [re.entry().id()] },
      sequence=fn(re : @EventLog.RemoteEntry) { re.remote_sequence() },
      unenc_s.changes(store_id=store, start_sequence=0.0),
    )
    (hist.length(), written.length(), after.length())
  })
  let (hist_len, written_len, after_len) = @Effect.scoped(storage_prog)
    |> @Async.wait
  assert_eq(hist_len, 1)
  assert_eq(written_len, 1)
  assert_eq(after_len, 1)
}

///|
async test "EventGroup::add_error runtime domain decoding & ServerUnencrypted::make end-to-end" {
  let ev_inf = @EventLog.EventDef::infallible(
    "Ping",
    payload=@Schema.string(),
    success=@Schema.string(),
    primary_key=fn(s) { s },
  )
  let err_schema : @Schema.Schema[ExtraDomainErr, @Schema.Wire] = @Schema.object(fn(
      o,
    ) {
      let tag_err = o.req("tag_err", @Schema.string(), fn(e) { e.tag_err })
      fn() { ExtraDomainErr::{ tag_err: tag_err(), } }
    },
  )
  let ev_typed : @EventLog.EventDef[String, String, ExtraDomainErr] = @EventLog.EventDef::make(
    "Ping",
    payload=@Schema.string(),
    success=@Schema.string(),
    error=err_schema,
    primary_key=fn(s) { s },
  )
  let group = @EventLog.EventGroup::empty().add(ev_inf).add_error(err_schema)
  let log_layer : @Effect.Layer[LogOnly, Error, @Effect.NoEnv] = group
    .memory_layer_async([
      ev_typed.handler(fn(s) {
        if s == "boom" {
          @Effect.fail(ExtraDomainErr::{ tag_err: "added-err", })
        } else {
          @Effect.succeed("ok:" + s)
        }
      }),
    ])
    .prove(fn(log) { LogOnly::{ log, } })

  let err_prog : @Effect.Effect[(String, String), Error, LogOnly] = @Effect.gen(g => {
      let ok_v = match group.write_result(ev_typed, "hi").bind(g) {
        Ok(v) => v
        Err(_) => "bad"
      }
      let dom_v = match group.write_result(ev_typed, "boom").bind(g) {
        Err(@EventLog.Domain(e)) => e.tag_err
        _ => "bad"
      }
      (ok_v, dom_v)
    },
  )
  assert_eq(
    err_prog.provide_layer(log_layer) |> @Async.wait,
    ("ok:hi", "added-err"),
  )

  let store = @EventLog.StoreId::make("srv-store")
  let reg_eff : @Effect.Effect[
    @EventLog.Registry,
    Error,
    @Effect.Provided[@EventLog.Registry],
  ] = @EventLog.registry()
  let reg = reg_eff.provide_layer(@EventLog.registry_layer()) |> @Async.wait
  let item = @EventLog.RegistryHandlerItem::make(ev_inf, fn(s) {
    @Effect.succeed("srv:" + s)
  })
  reg.register_handler_unsafe(event="Ping", handler=item)

  let srv_prog : @Effect.Effect[(String, Int32), Error, @Effect.ScopeOnly] = @Effect.gen(g => {
      let unenc_s = @EventLog.server_unencrypted_make_storage_memory().bind(g)
      let srv_step1 : @Effect.Effect[
        @EventLog.EventLogServerUnencrypted,
        Error,
        @Effect.Provided[@EventLog.Registry],
      ] = (
        @EventLog.EventLogServerUnencrypted::make() :
        @Effect.Effect[
          @EventLog.EventLogServerUnencrypted,
          Error,
          @Effect.Provided[@EventLog.UnencryptedStorage],
        ]).provide_service(unenc_s, fn(s) { s })
      let srv_step2 : @Effect.Effect[
        @EventLog.EventLogServerUnencrypted,
        Error,
        @Effect.ScopeOnly,
      ] = srv_step1.provide_service(reg, fn(r) { r })
      let srv = srv_step2.bind(g)
      let write_fn = srv.make_write(group.to_schema())
      let out = write_fn.write(ev_inf, store_id=store, payload="ping1").bind(g)
      let after = unenc_s
        .entries_after(
          store,
          @EventLog.event_journal_entry_from_fields(
            @EventLog.EntryFieldsValue::make(
              id=@EventLog.event_journal_make_entry_id_unsafe(msecs=0.0),
              event="Ping",
              primary_key="ping1",
              payload=b"",
            ),
          ),
        )
        .bind(g)
      (out, after.length())
    },
  )
  assert_eq(@Effect.scoped(srv_prog) |> @Async.wait, ("srv:ping1", 1))
}

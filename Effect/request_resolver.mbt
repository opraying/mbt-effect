// Hand-written typed Request & RequestResolver batching API (Phase 10 WS-2 #21).

///|
/// A typed batchable request carrying payload `Req` that resolves to `Res` or
/// fails with `Err` (`effect/Request.Request`).
#external
pub type BatchRequest[Req, Res, Err]

///|
/// Construct a typed `BatchRequest` tagged with `tag` (`Request.tagged`).
///
/// Requests with equal `key` values are deduplicated by Effect (and hit
/// `BatchResolver::with_cache`), with the first request's payload winning.
/// Without an explicit `key`, MoonBit compound structs/enums are compared by JS
/// reference identity, so only primitive payloads (`Int32`, `String`, `Bool`)
/// deduplicate or cache automatically.
///
/// - **Upstream**: `effect/Request.tagged`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Request#tagged
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Request.ts
pub fn[Req, Res, Err] BatchRequest::make(
  tag : String,
  payload : Req,
  key? : String,
) -> BatchRequest[Req, Res, Err] {
  let ctor = ffi_rr_tagged_ctor(tag)
  let key_js = match key {
    Some(k) => @ffi.js(k)
    None => @ffi.ffi_undefined()
  }
  ffi_rr_make_request(ctor, key_js, @ffi.js(payload)).cast()
}

///|
/// A pending entry delivered to a `BatchResolver` callback (`Request.Entry`).
#external
pub type RequestEntry[Req, Res, Err]

///|
/// Extract the typed request payload from this entry (`entry.request`).
///
/// - **Extension**: MoonBit typed accessor for `effect/Request.Entry`.
pub fn[Req, Res, Err] RequestEntry::request(
  self : RequestEntry[Req, Res, Err],
) -> Req {
  ffi_rr_entry_payload(@ffi.js(self)).cast()
}

///|
/// Complete this entry synchronously with a success value (`entry.completeUnsafe(Exit.succeed(value))`).
///
/// - **Upstream**: `effect/Request.succeed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Request#succeed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Request.ts
pub fn[Req, Res, Err] RequestEntry::succeed(
  self : RequestEntry[Req, Res, Err],
  value : Res,
) -> Unit {
  ffi_rr_entry_complete_unsafe(@ffi.js(self), ffi_rr_exit_succeed(@ffi.js(value)))
}

///|
/// Complete this entry synchronously with a typed failure (`entry.completeUnsafe(Exit.fail(error))`).
///
/// - **Upstream**: `effect/Request.fail`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Request#fail
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Request.ts
pub fn[Req, Res, Err] RequestEntry::fail(
  self : RequestEntry[Req, Res, Err],
  error : Err,
) -> Unit {
  ffi_rr_entry_complete_unsafe(@ffi.js(self), ffi_rr_exit_fail(@ffi.js(error)))
}

///|
/// Complete this entry synchronously with an `Exit[Res, Err]` (`entry.completeUnsafe(exit)`).
///
/// - **Upstream**: `effect/Request.complete`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Request#complete
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Request.ts
pub fn[Req, Res, Err] RequestEntry::complete(
  self : RequestEntry[Req, Res, Err],
  exit : Exit[Res, Err],
) -> Unit {
  let raw_exit = match exit {
    Success(a) => ffi_rr_exit_succeed(@ffi.js(a))
    Failure(cause) => ffi_rr_exit_fail_cause(encode_cause(cause))
  }
  ffi_rr_entry_complete_unsafe(@ffi.js(self), raw_exit)
}

///|
/// Cache eviction strategy for `BatchResolver::with_cache`.
#derive(Eq, @debug.Debug)
pub(all) enum CacheStrategy {
  Lru
  Fifo
}

///|
pub extend CacheStrategy with Eq::{equal, not_equal}

///|
pub extend CacheStrategy with @debug.Debug::{to_repr}

///|
/// A typed batching resolver (`effect/RequestResolver.RequestResolver`)
/// executing `BatchRequest[Req, Res, Err]` batches with environment `R`.
#external
pub type BatchResolver[Req, Res, Err, R]

///|
/// Construct a `BatchResolver` whose `run_all` callback receives all batched
/// `RequestEntry` values and completes each one (`RequestResolver.make`).
///
/// **Context semantics**: Effect executes each batch using the context of the
/// fiber that created the batch. If two concurrent fibers supply different
/// instances of a service in `R`, the entire batch sees the creator fiber's
/// instance (use `BatchResolver::from_effect` when each entry must run in its
/// own caller context).
///
/// - **Upstream**: `effect/RequestResolver.make`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/RequestResolver#make
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/RequestResolver.ts
pub fn[Req, Res, Err, R] BatchResolver::make(
  run_all : (Array[RequestEntry[Req, Res, Err]]) -> Effect[Unit, Err, R],
) -> BatchResolver[Req, Res, Err, R] {
  ffi_rr_make(fn(raw_entries) {
    let entries : Array[RequestEntry[Req, Res, Err]] = Array::makei(
      raw_entries.length(),
      fn(i) { raw_entries[i].cast() },
    )
    @ffi.js(run_all(entries))
  }).cast()
}

///|
/// Construct a `BatchResolver` from an effectful batch function returning one
/// result per request in matching order.
///
/// If `run_batch` fails with `Err` (or dies/interrupts), every pending entry in
/// the batch is completed with that failure `Cause`.
///
/// **Context semantics**: As with `BatchResolver::make`, each batch runs with
/// the context of the fiber that created the batch; concurrent callers supplying
/// different instances of a service in `R` share the creator fiber's instance.
///
/// - **Extension**: MoonBit idiomatic 1:1 batching constructor over `effect/RequestResolver.make`.
pub fn[Req, Res, Err, R] BatchResolver::make_batched(
  run_batch : (Array[Req]) -> Effect[Array[Res], Err, R],
) -> BatchResolver[Req, Res, Err, R] {
  BatchResolver::make(fn(entries) {
    let reqs = Array::makei(entries.length(), fn(i) { entries[i].request() })
    run_batch(reqs)
    .exit()
    .map(fn(exit) {
      match exit {
        Success(results) =>
          for i = 0; i < entries.length(); i = i + 1 {
            if i < results.length() {
              entries[i].succeed(results[i])
            } else {
              entries[i].complete(
                Failure(
                  Die(
                    Defect::from_string(
                      "opraying/effect: BatchResolver::make_batched returned fewer results than requests",
                    ),
                  ),
                ),
              )
            }
          }
        Failure(cause) =>
          for entry in entries {
            entry.complete(Failure(cause))
          }
      }
    })
  })
}

///|
/// Construct a `BatchResolver` from a pure per-request function
/// (`RequestResolver.fromFunction`).
///
/// - **Upstream**: `effect/RequestResolver.fromFunction`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/RequestResolver#fromFunction
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/RequestResolver.ts
pub fn[Req, Res, Err, R] BatchResolver::from_function(
  f : (Req) -> Res,
) -> BatchResolver[Req, Res, Err, R] {
  ffi_rr_from_function(fn(entry) {
    let req : Req = ffi_rr_entry_payload(entry).cast()
    @ffi.js(f(req))
  }).cast()
}

///|
/// Construct a `BatchResolver` from a pure batched function returning one result
/// per request in matching order (`RequestResolver.fromFunctionBatched`).
///
/// - **Upstream**: `effect/RequestResolver.fromFunctionBatched`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/RequestResolver#fromFunctionBatched
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/RequestResolver.ts
pub fn[Req, Res, Err, R] BatchResolver::from_function_batched(
  f : (Array[Req]) -> Array[Res],
) -> BatchResolver[Req, Res, Err, R] {
  ffi_rr_from_function_batched(fn(raw_entries) {
    let reqs : Array[Req] = Array::makei(raw_entries.length(), fn(i) {
      ffi_rr_entry_payload(raw_entries[i]).cast()
    })
    let res = f(reqs)
    FixedArray::makei(res.length(), fn(i) { @ffi.js(res[i]) })
  }).cast()
}

///|
/// Construct a `BatchResolver` from an effectful per-request function
/// (`RequestResolver.fromEffect`).
///
/// - **Upstream**: `effect/RequestResolver.fromEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/RequestResolver#fromEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/RequestResolver.ts
pub fn[Req, Res, Err, R] BatchResolver::from_effect(
  f : (Req) -> Effect[Res, Err, R],
) -> BatchResolver[Req, Res, Err, R] {
  ffi_rr_from_effect(fn(entry) {
    let req : Req = ffi_rr_entry_payload(entry).cast()
    @ffi.js(f(req))
  }).cast()
}

///|
/// Set the batch collection delay window (`RequestResolver.setDelay`).
///
/// - **Upstream**: `effect/RequestResolver.setDelay`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/RequestResolver#setDelay
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/RequestResolver.ts
pub fn[Req, Res, Err, R, D : ToDuration] BatchResolver::set_delay(
  self : BatchResolver[Req, Res, Err, R],
  duration : D,
) -> BatchResolver[Req, Res, Err, R] {
  let d = duration.to_duration()
  ffi_rr_set_delay(@ffi.js(self), @ffi.js(d)).cast()
}

///|
/// Limit the maximum batch size to `n` requests (`RequestResolver.batchN`).
///
/// - **Upstream**: `effect/RequestResolver.batchN`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/RequestResolver#batchN
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/RequestResolver.ts
pub fn[Req, Res, Err, R] BatchResolver::batch_n(
  self : BatchResolver[Req, Res, Err, R],
  n : Int32,
) -> BatchResolver[Req, Res, Err, R] {
  ffi_rr_batch_n(@ffi.js(self), n).cast()
}

///|
/// Attach a tracing span to each batch execution (`RequestResolver.withSpan`).
///
/// - **Upstream**: `effect/RequestResolver.withSpan`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/RequestResolver#withSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/RequestResolver.ts
pub fn[Req, Res, Err, R] BatchResolver::with_span(
  self : BatchResolver[Req, Res, Err, R],
  name : String,
) -> BatchResolver[Req, Res, Err, R] {
  ffi_rr_with_span(@ffi.js(self), name).cast()
}

///|
/// Wrap `self` with a bounded in-memory request cache (`RequestResolver.withCache`).
///
/// - **Upstream**: `effect/RequestResolver.withCache`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/RequestResolver#withCache
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/RequestResolver.ts
pub fn[Req, Res, Err, R, E2, R2] BatchResolver::with_cache(
  self : BatchResolver[Req, Res, Err, R],
  capacity~ : Int32,
  strategy? : CacheStrategy,
) -> Effect[BatchResolver[Req, Res, Err, R], E2, R2] {
  let strat_js = match strategy {
    Some(CacheStrategy::Lru) => @ffi.js("lru")
    Some(CacheStrategy::Fifo) => @ffi.js("fifo")
    None => @ffi.ffi_undefined()
  }
  ffi_rr_with_cache(@ffi.js(self), ffi_rr_cache_opts(capacity, strat_js)).cast()
}

///|
/// Execute a typed `BatchRequest` using `resolver`, automatically batching
/// concurrent requests (`Effect.request`).
///
/// - **Upstream**: `effect/Effect.request`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#request
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[Req, Res, Err, R] request(
  req : BatchRequest[Req, Res, Err],
  resolver : BatchResolver[Req, Res, Err, R],
) -> Effect[Res, Err, R] {
  ffi_rr_request(@ffi.js(req), @ffi.js(resolver)).cast()
}

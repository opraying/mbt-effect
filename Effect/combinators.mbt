// Hand-written typed Effect combinators (Phase 10 WS-2).

///|
fn comb_concurrency_to_js(concurrency : Concurrency?) -> @ffi.Js {
  match concurrency {
    Some(Concurrency::Bounded(n)) => @ffi.js(n)
    Some(Concurrency::Unbounded) => @ffi.js("unbounded")
    Some(Concurrency::Inherit) => @ffi.js("inherit")
    None => @ffi.ffi_undefined()
  }
}

///|
/// Apply `f` to every element of `xs` and partition outcomes into `(passes, fails)`
/// (`Effect.partition`).
///
/// Matches Effect v4's `[passes, fails]` tuple order: the first array collects
/// successes and the second array collects typed failures. Every element is
/// evaluated and the returned effect never fails in its typed error channel.
///
/// - **Upstream**: `effect/Effect.partition`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#partition
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[A, B, E2, E, R] partition(
  xs : ArrayView[A],
  f : (A, Int32) -> Effect[B, E2, R],
  concurrency? : Concurrency,
) -> Effect[(Array[B], Array[E2]), E, R] {
  let items = FixedArray::makei(xs.length(), fn(i) { @ffi.js(xs[i]) })
  let opts = ffi_comb_concurrency_opts(comb_concurrency_to_js(concurrency))
  let raw = ffi_comb_partition(
    items,
    fn(a, i) { @ffi.js(f(a.cast(), @ffi.ffi_to_int32(i))) },
    opts,
  )
  @ffi.ffi_map(raw, fn(tup) {
    let passes_raw : FixedArray[B] = @ffi.ffi_tuple_at(tup, 0).cast()
    let fails_raw : FixedArray[E2] = @ffi.ffi_tuple_at(tup, 1).cast()
    let pair : (Array[B], Array[E2]) = (
      Array::from_fixed_array(passes_raw),
      Array::from_fixed_array(fails_raw),
    )
    @ffi.js(pair)
  }).cast()
}

///|
/// Apply `f` to every element of `xs` and accumulate all failures (`Effect.validate`).
///
/// Evaluates every element even when earlier elements fail. If all elements
/// succeed, returns all successes as `Array[B]`; if any fail, fails in the typed
/// error channel with all accumulated failures as `Array[E]`.
///
/// - **Upstream**: `effect/Effect.validate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#validate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[A, B, E, R] validate(
  xs : ArrayView[A],
  f : (A, Int32) -> Effect[B, E, R],
  concurrency? : Concurrency,
) -> Effect[Array[B], Array[E], R] {
  let items = FixedArray::makei(xs.length(), fn(i) { @ffi.js(xs[i]) })
  let opts = ffi_comb_validate_opts(comb_concurrency_to_js(concurrency), false)
  let raw = ffi_comb_validate(
    items,
    fn(a, i) { @ffi.js(f(a.cast(), @ffi.ffi_to_int32(i))) },
    opts,
  )
  let mapped_ok = @ffi.ffi_map(raw, fn(out) {
    let arr : FixedArray[B] = out.cast()
    @ffi.js(Array::from_fixed_array(arr))
  })
  @ffi.ffi_map_error(mapped_ok, fn(errs) {
    let arr : FixedArray[E] = errs.cast()
    @ffi.js(Array::from_fixed_array(arr))
  }).cast()
}

///|
/// Apply `f` to every element of `xs`, discarding successes and accumulating all
/// failures into `Array[E]` (`Effect.validate(..., { discard: true })`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, B, E, R] validate_discard(
  xs : ArrayView[A],
  f : (A, Int32) -> Effect[B, E, R],
  concurrency? : Concurrency,
) -> Effect[Unit, Array[E], R] {
  let items = FixedArray::makei(xs.length(), fn(i) { @ffi.js(xs[i]) })
  let opts = ffi_comb_validate_opts(comb_concurrency_to_js(concurrency), true)
  let raw = ffi_comb_validate(
    items,
    fn(a, i) { @ffi.js(f(a.cast(), @ffi.ffi_to_int32(i))) },
    opts,
  )
  let mapped_ok = @ffi.ffi_map(raw, fn(_) { @ffi.js(()) })
  @ffi.ffi_map_error(mapped_ok, fn(errs) {
    let arr : FixedArray[E] = errs.cast()
    @ffi.js(Array::from_fixed_array(arr))
  }).cast()
}

///|
/// Reduce elements of `xs` from left to right with an effectful accumulator
/// `f(acc, elem, index)` (`Effect.reduce`).
///
/// Short-circuits on the first failure; returns `zero` for an empty slice.
///
/// - **Upstream**: `effect/Effect.reduce`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#reduce
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[A, Z, E, R] reduce(
  xs : ArrayView[A],
  zero : Z,
  f : (Z, A, Int32) -> Effect[Z, E, R],
) -> Effect[Z, E, R] {
  let items = FixedArray::makei(xs.length(), fn(i) { @ffi.js(xs[i]) })
  ffi_comb_reduce(items, fn() { @ffi.js(zero) }, fn(acc, a, i) {
    @ffi.js(f(acc.cast(), a.cast(), @ffi.ffi_to_int32(i)))
  }).cast()
}

///|
/// Return the first element of `xs` for which `predicate(elem, index)` succeeds
/// with `true`, or `None` if no element matches (`Effect.findFirst`).
///
/// Evaluation is sequential and short-circuits on the first match or failure.
///
/// - **Upstream**: `effect/Effect.findFirst`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#findFirst
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[A, E, R] find_first(
  xs : ArrayView[A],
  predicate : (A, Int32) -> Effect[Bool, E, R],
) -> Effect[A?, E, R] {
  let items = FixedArray::makei(xs.length(), fn(i) { @ffi.js(xs[i]) })
  let raw = ffi_comb_find_first(items, fn(a, i) {
    @ffi.js(predicate(a.cast(), @ffi.ffi_to_int32(i)))
  })
  @ffi.ffi_map(raw, fn(opt) {
    let res : A? = if @ffi.ffi_option_is_some(opt) {
      Some(@ffi.ffi_option_value(opt).cast())
    } else {
      None
    }
    @ffi.js(res)
  }).cast()
}

///|
/// Filter elements of `xs` with an effectful predicate `predicate(elem, index)`
/// (`Effect.filter`).
///
/// - **Upstream**: `effect/Effect.filter`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#filter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[A, E, R] filter(
  xs : ArrayView[A],
  predicate : (A, Int32) -> Effect[Bool, E, R],
  concurrency? : Concurrency,
) -> Effect[Array[A], E, R] {
  let items = FixedArray::makei(xs.length(), fn(i) { @ffi.js(xs[i]) })
  let opts = ffi_comb_concurrency_opts(comb_concurrency_to_js(concurrency))
  let raw = ffi_comb_filter(
    items,
    fn(a, i) { @ffi.js(predicate(a.cast(), @ffi.ffi_to_int32(i))) },
    opts,
  )
  @ffi.ffi_map(raw, fn(out) {
    let arr : FixedArray[A] = out.cast()
    @ffi.js(Array::from_fixed_array(arr))
  }).cast()
}

///|
/// Filter and transform elements of `xs` effectfully: `Some(b)` values are
/// collected and `None` values are skipped (`Effect.filterMapEffect`).
///
/// - **Upstream**: `effect/Effect.filterMapEffect`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#filterMapEffect
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[A, B, E, R] filter_map(
  xs : ArrayView[A],
  f : (A) -> Effect[B?, E, R],
  concurrency? : Concurrency,
) -> Effect[Array[B], E, R] {
  let items = FixedArray::makei(xs.length(), fn(i) { @ffi.js(xs[i]) })
  let opts = ffi_comb_concurrency_opts(comb_concurrency_to_js(concurrency))
  let raw = ffi_comb_filter_map_effect(
    items,
    fn(a) {
      @ffi.js(
        f(a.cast()).map(fn(opt) {
          match opt {
            Some(b) => @ffi.ffi_result_succeed(@ffi.js(b))
            None => @ffi.ffi_result_fail(@ffi.ffi_undefined())
          }
        }),
      )
    },
    opts,
  )
  @ffi.ffi_map(raw, fn(out) {
    let arr : FixedArray[B] = out.cast()
    @ffi.js(Array::from_fixed_array(arr))
  }).cast()
}

///|
/// Filter and transform elements of `xs` with a synchronous `A -> B?` function
/// inside an `Effect` (`Effect.filterMap`).
///
/// - **Upstream**: `effect/Effect.filterMap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#filterMap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[A, B, E, R] filter_map_sync(
  xs : ArrayView[A],
  f : (A) -> B?,
) -> Effect[Array[B], E, R] {
  let items = FixedArray::makei(xs.length(), fn(i) { @ffi.js(xs[i]) })
  let raw = ffi_comb_filter_map(items, fn(a) {
    match f(a.cast()) {
      Some(b) => @ffi.ffi_result_succeed(@ffi.js(b))
      None => @ffi.ffi_result_fail(@ffi.ffi_undefined())
    }
  })
  @ffi.ffi_map(raw, fn(out) {
    let arr : FixedArray[B] = out.cast()
    @ffi.js(Array::from_fixed_array(arr))
  }).cast()
}

///|
/// Try `effects` in sequence and succeed with the first one that succeeds
/// (`Effect.firstSuccessOf`).
///
/// If all fail, fails with the last effect's error. Dies on an empty slice.
///
/// - **Upstream**: `effect/Effect.firstSuccessOf`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#firstSuccessOf
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[A, E, R] first_success_of(
  effects : ArrayView[Effect[A, E, R]],
) -> Effect[A, E, R] {
  let xs = FixedArray::makei(effects.length(), fn(i) { @ffi.js(effects[i]) })
  ffi_comb_first_success_of(xs).cast()
}

///|
/// Race `effects` concurrently and settle with whichever fiber completes first
/// (whether it succeeds or fails), interrupting all remaining fibers
/// (`Effect.raceAllFirst`).
///
/// - **Upstream**: `effect/Effect.raceAllFirst`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#raceAllFirst
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[A, E, R] race_all_first(
  effects : ArrayView[Effect[A, E, R]],
) -> Effect[A, E, R] {
  let xs = FixedArray::makei(effects.length(), fn(i) { @ffi.js(effects[i]) })
  ffi_comb_race_all_first(xs).cast()
}

///|
/// Rank-2 interruption restorer passed to `interruptible_mask` and
/// `uninterruptible_mask`. Calling `restore.apply(eff)` restores the enclosing
/// region's interruption status for `eff` at any `[A, E, R]`.
#external
pub type Restore

///|
/// Run `effect` under the interruption status captured before entering
/// `interruptible_mask` or `uninterruptible_mask`.
///
/// - **Extension**: MoonBit rank-2 helper for `interruptible_mask` / `uninterruptible_mask`.
pub fn[A, E, R] Restore::apply(
  self : Restore,
  effect : Effect[A, E, R],
) -> Effect[A, E, R] {
  ffi_comb_restore_apply(@ffi.js(self), @ffi.js(effect)).cast()
}

///|
/// Make the body interruptible, passing a `Restore` handle that restores the
/// previous interruption status for selected sub-effects (`Effect.interruptibleMask`).
///
/// - **Upstream**: `effect/Effect.interruptibleMask`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#interruptibleMask
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[A, E, R] interruptible_mask(
  f : (Restore) -> Effect[A, E, R],
) -> Effect[A, E, R] {
  ffi_comb_interruptible_mask(fn(restore) { @ffi.js(f(restore.cast())) }).cast()
}

///|
/// Make the body uninterruptible, passing a `Restore` handle that restores the
/// previous interruption status for selected sub-effects (`Effect.uninterruptibleMask`).
///
/// - **Upstream**: `effect/Effect.uninterruptibleMask`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#uninterruptibleMask
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[A, E, R] uninterruptible_mask(
  f : (Restore) -> Effect[A, E, R],
) -> Effect[A, E, R] {
  ffi_comb_uninterruptible_mask(fn(restore) { @ffi.js(f(restore.cast())) }).cast()
}

///|
/// Mark `self` as uninterruptible (`Effect.uninterruptible`).
///
/// - **Upstream**: `effect/Effect.uninterruptible`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#uninterruptible
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[A, E, R] Effect::uninterruptible(
  self : Effect[A, E, R],
) -> Effect[A, E, R] {
  ffi_comb_uninterruptible(@ffi.js(self)).cast()
}

///|
/// Mark `self` as interruptible (`Effect.interruptible`).
///
/// - **Upstream**: `effect/Effect.interruptible`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#interruptible
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts
pub fn[A, E, R] Effect::interruptible(
  self : Effect[A, E, R],
) -> Effect[A, E, R] {
  ffi_comb_interruptible(@ffi.js(self)).cast()
}

///|
/// Pipeline form of `Effect::timeout_or_fail`: fails with a `TimeoutError`
/// (`UpstreamError`) if `effect` does not finish within `duration`
/// (`eff |> @Effect.timeout_or_fail(50)`).
///
/// - **Extension**: Pipeline companion to `Effect::timeout_or_fail` in `opraying/effect/Effect`.
pub fn[A, E : Error, R, D : ToDuration] timeout_or_fail(
  effect : Effect[A, E, R],
  duration : D,
) -> Effect[A, Error, R] {
  effect.timeout_or_fail(duration)
}

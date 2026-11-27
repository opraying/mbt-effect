// Package-local FFI bindings for WS-2 hand-written Schedule combinators.
// All signatures strictly adhere to MoonBit v0.10.20 --target js ABI rules.

///|
#module("effect/Effect")
extern "js" fn ffi_sched_retry_or_else(
  eff : @ffi.Js,
  policy : @ffi.Js,
  or_else : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "retryOrElse"

///|
extern "js" fn ffi_sched_meta_attempt(meta : @ffi.Js) -> @ffi.Js =
  #| (meta) => meta.attempt

///|
extern "js" fn ffi_sched_meta_start(meta : @ffi.Js) -> Double =
  #| (meta) => meta.start

///|
extern "js" fn ffi_sched_meta_now(meta : @ffi.Js) -> Double =
  #| (meta) => meta.now

///|
extern "js" fn ffi_sched_meta_elapsed_prev(meta : @ffi.Js) -> Double =
  #| (meta) => meta.elapsedSincePrevious

///|
#module("effect/Schedule")
extern "js" fn ffi_sched_to_step(schedule : @ffi.Js) -> @ffi.Js = "toStep"

///|
#module("effect/Pull")
extern "js" fn ffi_sched_pull_match_effect(
  eff : @ffi.Js,
  handlers : @ffi.Js,
) -> @ffi.Js = "matchEffect"

///|
#module("effect/Cause")
extern "js" fn ffi_sched_cause_done(value : @ffi.Js) -> @ffi.Js = "done"

///|
extern "js" fn ffi_sched_both_pair_step(
  s1 : @ffi.Js,
  s2 : @ffi.Js,
  to_step : (@ffi.Js) -> @ffi.Js,
  flat_map : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  map_fn : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  succeed : (@ffi.Js) -> @ffi.Js,
  fail_cause : (@ffi.Js) -> @ffi.Js,
  pull_match : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  cause_done : (@ffi.Js) -> @ffi.Js,
  dur_max : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  make_pair : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (s1, s2, toStep, flatMap, mapFn, succeed, failCause, pullMatch, causeDone, durMax, makePair) =>
  #|   flatMap(toStep(s1), (step1) =>
  #|     mapFn(toStep(s2), (step2) => (now, input) => {
  #|       const run = (step) => pullMatch(step(now, input), {
  #|         onSuccess: (res) => succeed({ done: false, out: res[0], dur: res[1] }),
  #|         onDone: (out) => succeed({ done: true, out }),
  #|         onFailure: failCause
  #|       });
  #|       return flatMap(run(step1), (r1) =>
  #|         flatMap(run(step2), (r2) => {
  #|           const pair = makePair(r1.out, r2.out);
  #|           if (r1.done || r2.done) return causeDone(pair);
  #|           return succeed([pair, durMax(r1.dur, r2.dur)]);
  #|         })
  #|       );
  #|     })
  #|   )

///|
extern "js" fn ffi_sched_either_pair_step(
  s1 : @ffi.Js,
  s2 : @ffi.Js,
  to_step : (@ffi.Js) -> @ffi.Js,
  flat_map : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  map_fn : (@ffi.Js, (@ffi.Js) -> @ffi.Js) -> @ffi.Js,
  succeed : (@ffi.Js) -> @ffi.Js,
  fail_cause : (@ffi.Js) -> @ffi.Js,
  pull_match : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  cause_done : (@ffi.Js) -> @ffi.Js,
  dur_min : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  make_either : (Bool, @ffi.Js, Bool, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (s1, s2, toStep, flatMap, mapFn, succeed, failCause, pullMatch, causeDone, durMin, makeEither) =>
  #|   flatMap(toStep(s1), (step1) =>
  #|     mapFn(toStep(s2), (step2) => {
  #|       let done1 = false;
  #|       let done2 = false;
  #|       let lastPair = undefined;
  #|       let hasLastPair = false;
  #|       return (now, input) => {
  #|         if (done1 && done2) {
  #|           return causeDone(hasLastPair ? lastPair : makeEither(false, undefined, false, undefined));
  #|         }
  #|         const run1 = () => done1
  #|           ? succeed({ done: true, justDone: false, out: undefined })
  #|           : pullMatch(step1(now, input), {
  #|               onSuccess: (res) => succeed({ done: false, justDone: false, out: res[0], dur: res[1] }),
  #|               onDone: (out) => {
  #|                 done1 = true;
  #|                 return succeed({ done: true, justDone: true, out });
  #|               },
  #|               onFailure: failCause
  #|             });
  #|         const run2 = () => done2
  #|           ? succeed({ done: true, justDone: false, out: undefined })
  #|           : pullMatch(step2(now, input), {
  #|               onSuccess: (res) => succeed({ done: false, justDone: false, out: res[0], dur: res[1] }),
  #|               onDone: (out) => {
  #|                 done2 = true;
  #|                 return succeed({ done: true, justDone: true, out });
  #|               },
  #|               onFailure: failCause
  #|             });
  #|         return flatMap(run1(), (r1) =>
  #|           flatMap(run2(), (r2) => {
  #|             if (r1.done && r2.done) {
  #|               const finalPair = (r1.justDone || r2.justDone)
  #|                 ? makeEither(r1.justDone, r1.out, r2.justDone, r2.out)
  #|                 : (hasLastPair ? lastPair : makeEither(false, undefined, false, undefined));
  #|               lastPair = finalPair;
  #|               hasLastPair = true;
  #|               return causeDone(finalPair);
  #|             }
  #|             const pair = makeEither(!r1.done, r1.out, !r2.done, r2.out);
  #|             lastPair = pair;
  #|             hasLastPair = true;
  #|             if (r1.done) return succeed([pair, r2.dur]);
  #|             if (r2.done) return succeed([pair, r1.dur]);
  #|             return succeed([pair, durMin(r1.dur, r2.dur)]);
  #|           })
  #|         );
  #|       };
  #|     })
  #|   )

///|
#module("effect/Schedule")
extern "js" fn ffi_curated_sched_duration(dur : @ffi.Js) -> @ffi.Js = "duration"

///|
#module("effect/Schedule")
extern "js" fn ffi_curated_sched_during(dur : @ffi.Js) -> @ffi.Js = "during"

///|
#module("effect/Schedule")
extern "js" fn ffi_curated_sched_fibonacci(one : @ffi.Js) -> @ffi.Js = "fibonacci"

///|
#module("effect/Schedule")
extern "js" fn ffi_curated_sched_windowed(interval : @ffi.Js) -> @ffi.Js = "windowed"

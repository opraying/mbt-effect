// Package-local FFI bindings for WS-2 hand-written Effect combinators.
// All signatures strictly adhere to MoonBit v0.10.20 --target js ABI rules.

///|
#module("effect/Effect")
extern "js" fn ffi_comb_partition(
  elements : FixedArray[@ffi.Js],
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "partition"

///|
#module("effect/Effect")
extern "js" fn ffi_comb_validate(
  elements : FixedArray[@ffi.Js],
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "validate"

///|
#module("effect/Effect")
extern "js" fn ffi_comb_reduce(
  elements : FixedArray[@ffi.Js],
  zero : () -> @ffi.Js,
  f : (@ffi.Js, @ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "reduce"

///|
#module("effect/Effect")
extern "js" fn ffi_comb_find_first(
  elements : FixedArray[@ffi.Js],
  predicate : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "findFirst"

///|
#module("effect/Effect")
extern "js" fn ffi_comb_filter(
  elements : FixedArray[@ffi.Js],
  predicate : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "filter"

///|
#module("effect/Effect")
extern "js" fn ffi_comb_filter_map(
  elements : FixedArray[@ffi.Js],
  filter : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "filterMap"

///|
#module("effect/Effect")
extern "js" fn ffi_comb_filter_map_effect(
  elements : FixedArray[@ffi.Js],
  filter : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "filterMapEffect"

///|
#module("effect/Effect")
extern "js" fn ffi_comb_first_success_of(
  effects : FixedArray[@ffi.Js],
) -> @ffi.Js = "firstSuccessOf"

///|
#module("effect/Effect")
extern "js" fn ffi_comb_race_all_first(
  effects : FixedArray[@ffi.Js],
) -> @ffi.Js = "raceAllFirst"

///|
#module("effect/Effect")
extern "js" fn ffi_comb_interruptible_mask(
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "interruptibleMask"

///|
#module("effect/Effect")
extern "js" fn ffi_comb_uninterruptible_mask(
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "uninterruptibleMask"

///|
#module("effect/Effect")
extern "js" fn ffi_comb_uninterruptible(eff : @ffi.Js) -> @ffi.Js = "uninterruptible"

///|
#module("effect/Effect")
extern "js" fn ffi_comb_interruptible(eff : @ffi.Js) -> @ffi.Js = "interruptible"

///|
extern "js" fn ffi_comb_restore_apply(
  restore : @ffi.Js,
  eff : @ffi.Js,
) -> @ffi.Js =
  #| (restore, eff) => restore(eff)

///|
extern "js" fn ffi_comb_concurrency_opts(concurrency : @ffi.Js) -> @ffi.Js =
  #| (concurrency) => concurrency === undefined ? undefined : ({ concurrency })

///|
extern "js" fn ffi_comb_validate_opts(
  concurrency : @ffi.Js,
  discard : Bool,
) -> @ffi.Js =
  #| (concurrency, discard) => {
  #|   const o = {};
  #|   if (concurrency !== undefined) o.concurrency = concurrency;
  #|   if (discard) o.discard = true;
  #|   return o;
  #| }

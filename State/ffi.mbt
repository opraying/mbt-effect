///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_sub_make(value : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_sub_get(ref_ : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_sub_set(ref_ : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "set"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_sub_update(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "update"

///|
#module("effect/SubscriptionRef")
extern "js" fn ffi_sub_modify(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "modify"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_sync_make(value : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_sync_get(ref_ : @ffi.Js) -> @ffi.Js = "get"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_sync_set(ref_ : @ffi.Js, value : @ffi.Js) -> @ffi.Js = "set"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_sync_update(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "update"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_sync_modify(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "modify"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_sync_update_effect(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "updateEffect"

///|
#module("effect/SynchronizedRef")
extern "js" fn ffi_sync_modify_effect(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "modifyEffect"

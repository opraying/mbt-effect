///|
#module("effect/Effect")
extern "js" fn ffi_test_effect_promise(thunk : () -> @ffi.Js) -> @ffi.Js = "promise"

///|
/// Read the live value stored in Effect's own `Toolkit.PreliminaryBuffer`
/// reference inside `ctx` as `"<typeof>:<value>"` (e.g. `"string:unbounded"`
/// or `"number:4"`).
extern "js" fn ffi_read_toolkit_ref_in_ctx(ctx : @ffi.Js) -> @ffi.Js =
  #| (ctx) => Promise.all([import("effect/Effect"), import("effect/ai/Toolkit")]).then(([E, T]) => {
  #|   const val = E.runSync(E.provide(E.gen(function*() { return yield* T.PreliminaryBuffer }), ctx));
  #|   return `${typeof val}:${String(val)}`;
  #| })

///|
fn read_upstream_preliminary_buffer_desc() -> @Effect.Effect[
  String,
  @Effect.NoError,
  @Effect.NoEnv,
] {
  let get_ctx : @Effect.Effect[@ffi.Js, @Effect.NoError, @Effect.NoEnv] = @Effect.unsafe_from_js(
    @ffi.ffi_effect_context(),
  )
  get_ctx.flat_map(fn(ctx) {
    @Effect.unsafe_from_js(
      ffi_test_effect_promise(fn() { ffi_read_toolkit_ref_in_ctx(ctx) }),
    )
  })
}

///|
test "RawRefValue int32/string codecs round-trip cleanly" {
  assert_eq(@Effect.RawRefValue::from_int32(4).to_int32(), Some(4))
  assert_eq(@Effect.RawRefValue::from_int32(-42).to_int32(), Some(-42))
  assert_eq(@Effect.RawRefValue::from_int32(0).to_int32(), Some(0))
  assert_eq(@Effect.RawRefValue::from_int32(4).to_string(), None)
  assert_eq(@Effect.RawRefValue::from_string("unbounded").to_int32(), None)
  assert_eq(
    @Effect.RawRefValue::from_string("unbounded").to_string(),
    Some("unbounded"),
  )
}

///|
async test "Ai.PreliminaryBuffer: default, provide, provide_upstream_reference, layer, and live Effect JS interop" {
  assert_eq(@Ai.PreliminaryBuffer::default_value(), @Ai.Unbounded)
  assert_eq(@Ai.PreliminaryBuffer::Unbounded.to_string(), "unbounded")
  assert_eq(@Ai.PreliminaryBuffer::Bounded(4).to_string(), "4")
  assert_eq(@Ai.PreliminaryBuffer::bounded(4), Some(@Ai.Bounded(4)))
  assert_eq(@Ai.PreliminaryBuffer::bounded(1), Some(@Ai.Bounded(1)))
  assert_eq(@Ai.PreliminaryBuffer::bounded(0), None)
  assert_eq(@Ai.PreliminaryBuffer::bounded(-3), None)

  // Default (no override in context)
  let default_get : @Effect.Effect[
    @Ai.PreliminaryBuffer,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Ai.PreliminaryBuffer::get()
  let default_alias : @Effect.Effect[
    @Ai.PreliminaryBuffer,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Ai.preliminary_buffer()
  let default_ov : @Effect.Effect[
    @Ai.PreliminaryBuffer?,
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.upstream_reference_override()
  assert_eq(default_get.run_sync(), @Ai.Unbounded)
  assert_eq(default_alias.run_sync(), @Ai.Unbounded)
  assert_eq(default_ov.run_sync(), None)
  let default_desc = read_upstream_preliminary_buffer_desc() |> @Async.wait
  assert_eq(default_desc, "string:unbounded")

  // Combined reader: MoonBit get + override + live upstream Effect Toolkit.PreliminaryBuffer
  let read_triple : @Effect.Effect[
    (@Ai.PreliminaryBuffer, @Ai.PreliminaryBuffer?, String),
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @Effect.gen(g => {
    let v = @Ai.PreliminaryBuffer::get().bind(g)
    let ov : @Ai.PreliminaryBuffer? = @Effect.upstream_reference_override().bind(
      g,
    )
    let js_desc = read_upstream_preliminary_buffer_desc().bind(g)
    (v, ov, js_desc)
  })

  // PreliminaryBuffer::provide with Bounded(4) and Unbounded
  assert_eq(
    @Ai.PreliminaryBuffer::provide(read_triple, @Ai.Bounded(4)) |> @Async.wait,
    (@Ai.Bounded(4), Some(@Ai.Bounded(4)), "number:4"),
  )
  assert_eq(
    @Ai.PreliminaryBuffer::provide(read_triple, @Ai.Unbounded) |> @Async.wait,
    (@Ai.Unbounded, Some(@Ai.Unbounded), "string:unbounded"),
  )

  // Effect::provide_upstream_reference directly (both variants + nested override)
  assert_eq(
    read_triple.provide_upstream_reference(@Ai.Bounded(4)) |> @Async.wait,
    (@Ai.Bounded(4), Some(@Ai.Bounded(4)), "number:4"),
  )
  assert_eq(
    read_triple
    .provide_upstream_reference(@Ai.Unbounded)
    .provide_upstream_reference(@Ai.Bounded(4))
    |> @Async.wait,
    (@Ai.Unbounded, Some(@Ai.Unbounded), "string:unbounded"),
  )

  // PreliminaryBuffer::layer and Layer::upstream_reference (both variants)
  assert_eq(
    read_triple.provide_layer(@Ai.PreliminaryBuffer::layer(@Ai.Bounded(4)))
    |> @Async.wait,
    (@Ai.Bounded(4), Some(@Ai.Bounded(4)), "number:4"),
  )
  assert_eq(
    read_triple.provide_layer(@Ai.PreliminaryBuffer::layer(@Ai.Unbounded))
    |> @Async.wait,
    (@Ai.Unbounded, Some(@Ai.Unbounded), "string:unbounded"),
  )
  assert_eq(
    read_triple.provide_layer(
      @Effect.Layer::upstream_reference(@Ai.Bounded(16)),
    )
    |> @Async.wait,
    (@Ai.Bounded(16), Some(@Ai.Bounded(16)), "number:16"),
  )
  assert_eq(
    read_triple.provide_layer(
      @Effect.Layer::upstream_reference(@Ai.PreliminaryBuffer::Unbounded),
    )
    |> @Async.wait,
    (@Ai.Unbounded, Some(@Ai.Unbounded), "string:unbounded"),
  )
}

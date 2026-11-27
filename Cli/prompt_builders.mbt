// Hand-written callback-field option builders for Cli Prompt options (Phase 11A.3 Layer 2).

///|
extern "js" fn ffi_prompt_opts_with_validate(
  opts : @ffi.Js,
  validate : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (opts, validate) => ({ ...(opts ?? {}), validate })

///|
extern "js" fn ffi_prompt_opts_message(opts : @ffi.Js) -> String =
  #| (opts) => String(opts?.message ?? "")

///|
extern "js" fn ffi_prompt_opts_has_validate(opts : @ffi.Js) -> Bool =
  #| (opts) => typeof opts?.validate === "function"

///|
extern "js" fn ffi_prompt_opts_run_validate(
  opts : @ffi.Js,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (opts, value) => opts.validate(value)

///|
/// Clone `self` with an effectful `validate` callback (`TextOptions.validate`),
/// preserving all existing JSON option fields (e.g. `message`, `default`).
///
/// - **Extension**: Callback-field option builder for `effect/cli/Prompt` `TextOptions.validate`.
pub fn TextOptions::with_validate(
  self : TextOptions,
  validate : (String) -> @Effect.Effect[String, String, @Effect.NoEnv],
) -> TextOptions {
  ffi_prompt_opts_with_validate(@ffi.js(self), fn(v) {
    @ffi.js(validate(v.cast()))
  }).cast()
}

///|
/// Read the `message` field of `TextOptions`.
///
/// - **Extension**: Metadata getter for `effect/cli/Prompt` `TextOptions.message`.
pub fn TextOptions::message(self : TextOptions) -> String {
  ffi_prompt_opts_message(@ffi.js(self))
}

///|
/// Run `self`'s attached `validate` callback on `value`, or succeed with
/// `value` unchanged when no validator is configured.
///
/// - **Extension**: Validator runner helper for `effect/cli/Prompt` `TextOptions`.
pub fn TextOptions::validate_input(
  self : TextOptions,
  value : String,
) -> @Effect.Effect[String, String, @Effect.NoEnv] {
  if ffi_prompt_opts_has_validate(@ffi.js(self)) {
    @Effect.unsafe_from_js(
      ffi_prompt_opts_run_validate(@ffi.js(self), @ffi.js(value)),
    )
  } else {
    @Effect.succeed(value)
  }
}

///|
/// Clone `self` with an effectful `validate` callback (`IntOptions.validate`),
/// preserving all existing JSON option fields (e.g. `message`, `min`, `max`).
///
/// - **Extension**: Callback-field option builder for `effect/cli/Prompt` `IntOptions.validate`.
pub fn IntOptions::with_validate(
  self : IntOptions,
  validate : (Int32) -> @Effect.Effect[Int32, String, @Effect.NoEnv],
) -> IntOptions {
  ffi_prompt_opts_with_validate(@ffi.js(self), fn(v) {
    @ffi.js(validate(@ffi.ffi_to_int32(v)))
  }).cast()
}

///|
/// Read the `message` field of `IntOptions`.
///
/// - **Extension**: Metadata getter for `effect/cli/Prompt` `IntOptions.message`.
pub fn IntOptions::message(self : IntOptions) -> String {
  ffi_prompt_opts_message(@ffi.js(self))
}

///|
/// Run `self`'s attached `validate` callback on `value`, or succeed with
/// `value` unchanged when no validator is configured.
///
/// - **Extension**: Validator runner helper for `effect/cli/Prompt` `IntOptions`.
pub fn IntOptions::validate_input(
  self : IntOptions,
  value : Int32,
) -> @Effect.Effect[Int32, String, @Effect.NoEnv] {
  if ffi_prompt_opts_has_validate(@ffi.js(self)) {
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        ffi_prompt_opts_run_validate(@ffi.js(self), @ffi.js(value)),
        fn(out) { @ffi.js(@ffi.ffi_to_int32(out)) },
      ),
    )
  } else {
    @Effect.succeed(value)
  }
}

///|
/// Clone `self` with an effectful `validate` callback (`NumberOptions.validate`),
/// preserving all existing JSON option fields (e.g. `message`, `precision`).
///
/// - **Extension**: Callback-field option builder for `effect/cli/Prompt` `NumberOptions.validate`.
pub fn NumberOptions::with_validate(
  self : NumberOptions,
  validate : (Double) -> @Effect.Effect[Double, String, @Effect.NoEnv],
) -> NumberOptions {
  ffi_prompt_opts_with_validate(@ffi.js(self), fn(v) {
    @ffi.js(validate(v.cast()))
  }).cast()
}

///|
/// Read the `message` field of `NumberOptions`.
///
/// - **Extension**: Metadata getter for `effect/cli/Prompt` `NumberOptions.message`.
pub fn NumberOptions::message(self : NumberOptions) -> String {
  ffi_prompt_opts_message(@ffi.js(self))
}

///|
/// Run `self`'s attached `validate` callback on `value`, or succeed with
/// `value` unchanged when no validator is configured.
///
/// - **Extension**: Validator runner helper for `effect/cli/Prompt` `NumberOptions`.
pub fn NumberOptions::validate_input(
  self : NumberOptions,
  value : Double,
) -> @Effect.Effect[Double, String, @Effect.NoEnv] {
  if ffi_prompt_opts_has_validate(@ffi.js(self)) {
    @Effect.unsafe_from_js(
      ffi_prompt_opts_run_validate(@ffi.js(self), @ffi.js(value)),
    )
  } else {
    @Effect.succeed(value)
  }
}

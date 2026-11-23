///|
/// Convert an Effect runtime `Option<A>` JS object into MoonBit `A?`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[V, A] option_from_js(raw : V) -> A? {
  let j = @ffi.js(raw)
  if @ffi.ffi_option_is_some(j) {
    Some(@ffi.ffi_option_value(j).cast())
  } else {
    None
  }
}

///|
/// Convert a MoonBit `A?` into an Effect runtime `Option<A>` (`Option.some` / `Option.none`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, V] option_to_js(opt : A?) -> V {
  match opt {
    Some(a) => @ffi.ffi_option_some(@ffi.js(a)).cast()
    None => @ffi.ffi_option_none().cast()
  }
}

///|
/// Convert an Effect runtime `Result<A, E>` JS object into MoonBit `Result[A, E]`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[V, A, E] result_from_js(raw : V) -> Result[A, E] {
  let j = @ffi.js(raw)
  if @ffi.ffi_result_is_ok(j) {
    Ok(@ffi.ffi_result_ok(j).cast())
  } else {
    Err(@ffi.ffi_result_err(j).cast())
  }
}

///|
/// Convert a MoonBit `Result[A, E]` into an Effect runtime `Result<A, E>` (`Result.succeed` / `Result.fail`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E, V] result_to_js(res : Result[A, E]) -> V {
  match res {
    Ok(a) => @ffi.ffi_result_succeed(@ffi.js(a)).cast()
    Err(e) => @ffi.ffi_result_fail(@ffi.js(e)).cast()
  }
}

// ---- Synchronous Option.gen & Result.gen --------------------------------------

///|
/// Handle passed to `option_gen` blocks for short-circuiting on `None`.
pub struct OptionGen {}

///|
/// Direct-style `Option` comprehension (`Option.gen`).
/// Any bound `None` short-circuits and returns `None` using MoonBit's native `raise`.
///
/// - **Upstream**: `effect/Effect.gen`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#gen
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L2258
pub fn[A] option_gen(body : (OptionGen) -> A raise NoSuchElementError) -> A? {
  Some(body(OptionGen::{ })) catch {
    NoSuchElementError => None
  }
}

///|
/// Unwrap `opt` inside `option_gen`, short-circuiting on `None` (`g.bind(opt)` or `g[opt]`).
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
#alias("_[_]")
pub fn[A] OptionGen::bind(
  self : OptionGen,
  opt : A?,
) -> A raise NoSuchElementError {
  ignore(self)
  match opt {
    Some(a) => a
    None => raise NoSuchElementError
  }
}

///|
/// Unwrap a `Result[A, E]` inside `option_gen`, turning `Err(_)` into `None`.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub fn[A, E] OptionGen::bind_result(
  self : OptionGen,
  res : Result[A, E],
) -> A raise NoSuchElementError {
  ignore(self)
  match res {
    Ok(a) => a
    Err(_) => raise NoSuchElementError
  }
}

///|
/// Postfix pipeline helper inside `option_gen`: `opt |> @Effect.bind_opt(g)`.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub fn[A] bind_opt(opt : A?, g : OptionGen) -> A raise NoSuchElementError {
  g.bind(opt)
}

///|
/// Handle passed to `result_gen` blocks, pinning error type `E`.
#external
pub type ResultGen[E]

///|
fn[E] ResultGen::make() -> ResultGen[E] {
  @ffi.js(()).cast()
}

///|
/// Direct-style `Result` comprehension (`Result.gen`).
/// Any bound `Err(e)` or `raise e` short-circuits the block into `Err(e)`.
///
/// - **Upstream**: `effect/Effect.gen`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Effect#gen
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Effect.ts#L2258
#warnings("-result_error_return")
pub fn[A, E : Error] result_gen(
  body : (ResultGen[E]) -> A raise E,
) -> Result[A, E] {
  Ok(body(ResultGen::make())) catch {
    e => Err(e)
  }
}

///|
/// Unwrap `res` inside `result_gen`, raising `E` on `Err` (`g.bind(res)` or `g[res]`).
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
#alias("_[_]")
pub fn[A, E : Error] ResultGen::bind(
  self : ResultGen[E],
  res : Result[A, E],
) -> A raise E {
  ignore(self)
  match res {
    Ok(a) => a
    Err(e) => raise e
  }
}

///|
/// Unwrap `res` with error adaptation `E2 -> E` inside `result_gen`.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub fn[A, E : Error, E2] ResultGen::bind_map(
  self : ResultGen[E],
  res : Result[A, E2],
  f : (E2) -> E,
) -> A raise E {
  ignore(self)
  match res {
    Ok(a) => a
    Err(e) => raise f(e)
  }
}

///|
/// Unwrap `opt` inside `result_gen`, raising `on_none()` on `None`.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub fn[A, E : Error] ResultGen::bind_option(
  self : ResultGen[E],
  opt : A?,
  on_none : () -> E,
) -> A raise E {
  ignore(self)
  match opt {
    Some(a) => a
    None => raise on_none()
  }
}

///|
/// Postfix pipeline helper inside `result_gen`: `res |> @Effect.bind_res(g)`.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub fn[A, E : Error] bind_res(
  res : Result[A, E],
  g : ResultGen[E],
) -> A raise E {
  g.bind(res)
}

///|
/// Postfix pipeline helper inside `result_gen` with error adaptation:
/// `res |> @Effect.bind_res_map(g, fn(e) { ... })`.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub fn[A, E : Error, E2] bind_res_map(
  res : Result[A, E2],
  g : ResultGen[E],
  f : (E2) -> E,
) -> A raise E {
  g.bind_map(res, f)
}

// ---- Yielding Option / Result / Exit directly inside @Effect.gen --------------

///|
/// Unwrap `A?` inside a `Gen[NoSuchElementError, R]` block, failing with `NoSuchElementError` on `None`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, R] Gen::unwrap_some(
  self : Gen[NoSuchElementError, R],
  opt : A?,
) -> A raise NoSuchElementError {
  ignore(self)
  match opt {
    Some(a) => a
    None => raise NoSuchElementError
  }
}

///|
/// Unwrap `Result[A, E2]` inside `Gen[E, R]`, mapping `Err(e)` via `f`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub fn[A, E : Error, E2, R] Gen::unwrap_result_map(
  self : Gen[E, R],
  res : Result[A, E2],
  f : (E2) -> E,
) -> A raise E {
  ignore(self)
  match res {
    Ok(a) => a
    Err(e) => raise f(e)
  }
}

///|
/// Unwrap an `Exit[A, E]` inside `Gen[E, R]` (`Success(a)` -> `a`, `Failure(c)` -> fails block with `c`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Effect`.
pub async fn[A, E : Error, R] Gen::unwrap_exit(
  self : Gen[E, R],
  exit : Exit[A, E],
) -> A raise E {
  match exit {
    Success(a) => a
    Failure(Fail(e)) => raise e
    Failure(cause) => self.bind(fail_cause(cause))
  }
}

///|
/// Pipeline postfix helper inside `@Effect.gen`: `opt |> @Effect.bind_option(g, () => err)`.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub fn[A, E : Error, R] bind_option(
  opt : A?,
  g : Gen[E, R],
  on_none : () -> E,
) -> A raise E {
  g.unwrap_option(opt, on_none)
}

///|
/// Pipeline postfix helper inside `@Effect.gen`: `opt |> @Effect.bind_some(g)`.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub fn[A, R] bind_some(
  opt : A?,
  g : Gen[NoSuchElementError, R],
) -> A raise NoSuchElementError {
  g.unwrap_some(opt)
}

///|
/// Pipeline postfix helper inside `@Effect.gen`: `res |> @Effect.bind_result(g)`.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub fn[A, E : Error, R] bind_result(
  res : Result[A, E],
  g : Gen[E, R],
) -> A raise E {
  g.unwrap_result(res)
}

///|
/// Pipeline postfix helper inside `@Effect.gen`: `res |> @Effect.bind_result_map(g, f)`.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub fn[A, E : Error, E2, R] bind_result_map(
  res : Result[A, E2],
  g : Gen[E, R],
  f : (E2) -> E,
) -> A raise E {
  g.unwrap_result_map(res, f)
}

///|
/// Pipeline postfix helper inside `@Effect.gen`: `exit |> @Effect.bind_exit(g)`.
///
/// - **Extension**: MoonBit direct-style capability / binding helper (`do` / `gen` / `bind`).
pub async fn[A, E : Error, R] bind_exit(
  exit : Exit[A, E],
  g : Gen[E, R],
) -> A raise E {
  g.unwrap_exit(exit)
}

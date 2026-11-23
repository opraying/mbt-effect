///|
/// A typed configuration description (`Config<T>` of `effect/Config`).
#external
pub type Config[T]

///|
/// A source of raw configuration values (`ConfigProvider` of `effect/ConfigProvider`).
#external
pub type ConfigProvider

///|
/// Raised when loading or validating configuration fails.
#derive(Eq, @debug.Debug)
pub(all) suberror ConfigError {
  ConfigError(message~ : String)
}

///|
pub extend ConfigError with Eq::{equal, not_equal}

///|
pub extend ConfigError with @debug.Debug::{to_repr}

///|
pub impl Show for ConfigError with fn output(self, logger) {
  let ConfigError(message~) = self
  logger.write_string(message)
}

///|
pub extend ConfigError with Show::{to_string, output}

///|
pub fn ConfigError::message(self : ConfigError) -> String {
  let ConfigError(message~) = self
  message
}

///|
fn decode_config_error(e : @ffi.Js) -> @ffi.Js {
  @ffi.js(ConfigError(message=@ffi.ffi_error_message(e)))
}

// ---- Constructors ---------------------------------------------------------------

///|
pub fn string(name? : String) -> Config[String] {
  ffi_cfg_string(name).cast()
}

///|
pub fn non_empty_string(name? : String) -> Config[String] {
  ffi_cfg_non_empty_string(name).cast()
}

///|
pub fn number(name? : String) -> Config[Double] {
  ffi_cfg_number(name).cast()
}

///|
pub fn finite(name? : String) -> Config[Double] {
  ffi_cfg_finite(name).cast()
}

///|
pub fn int(name? : String) -> Config[Int32] {
  ffi_cfg_int(name).cast()
}

///|
/// Port integer in `1..=65535`.
pub fn port(name? : String) -> Config[Int32] {
  ffi_cfg_port(name).cast()
}

///|
pub fn bool(name? : String) -> Config[Bool] {
  ffi_cfg_bool(name).cast()
}

///|
/// Parse a human-readable duration setting (`"10 seconds"`, `"250 millis"`, etc.).
pub fn duration(name? : String) -> Config[@Effect.Duration] {
  ffi_cfg_duration(name).cast()
}

///|
/// Parse a list of `T` values from either a JSON/structured array or a comma-separated string.
pub fn[T] array_of(item : Config[T], name? : String) -> Config[Array[T]] {
  let raw_arr : Config[FixedArray[T]] = ffi_cfg_array_of(
    @ffi.js(item),
    ffi_cfg_string(None),
    name,
    ffi_prov_from_unknown,
    ffi_cfg_fail,
    @ffi.ffi_succeed,
    @ffi.ffi_fail,
    @ffi.ffi_map,
    @ffi.ffi_flat_map,
    ffi_cfg_eff_all,
    ffi_cfg_res_succeed,
  ).cast()
  raw_arr.map(Array::from_fixed_array)
}

///|
pub fn literal(value : String, name? : String) -> Config[String] {
  ffi_cfg_literal(value, name).cast()
}

///|
pub fn literals(values : Array[String], name? : String) -> Config[String] {
  ffi_cfg_literals(FixedArray::from_array(values), name).cast()
}

///|
/// Validate a config tree or key using any `@Schema.Schema[T, Enc]`.
pub fn[T, Enc] from_schema(
  schema : @Schema.Schema[T, Enc],
  path? : String,
) -> Config[T] {
  ffi_cfg_schema(@ffi.js(schema), path).cast()
}

///|
pub fn[T] succeed(value : T) -> Config[T] {
  ffi_cfg_succeed(@ffi.js(value)).cast()
}

///|
/// Always fail with a `ConfigError` carrying `message` (`Config.fail`).
pub fn[T] fail(message : String) -> Config[T] {
  ffi_cfg_fail(@ffi.js(message)).cast()
}

// ---- Combinators ----------------------------------------------------------------

///|
pub fn[A, B] Config::map(self : Config[A], f : (A) -> B) -> Config[B] {
  ffi_cfg_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
pub fn[A, B] Config::flat_map(
  self : Config[A],
  f : (A) -> Config[B],
) -> Config[B] {
  ffi_cfg_flat_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// Transform a parsed config value with a fallible function, failing with `ConfigError` on `Err(msg)`.
pub fn[A, B] Config::map_or_fail(
  self : Config[A],
  f : (A) -> Result[B, String],
) -> Config[B] {
  self.flat_map(fn(a) {
    match f(a) {
      Ok(b) => succeed(b)
      Err(msg) => fail(msg)
    }
  })
}

///|
/// Ensure the parsed value satisfies `pred`, failing with `ConfigError(message~)` otherwise.
pub fn[T] Config::validate(
  self : Config[T],
  message~ : String,
  pred : (T) -> Bool,
) -> Config[T] {
  self.map_or_fail(fn(v) { if pred(v) { Ok(v) } else { Err(message) } })
}

///|
pub fn[A] Config::with_default(self : Config[A], fallback : A) -> Config[A] {
  ffi_cfg_with_default(@ffi.js(self), @ffi.js(fallback)).cast()
}

///|
/// Returns `None` when the configuration path is absent (converting Effect's
/// `Option` into a MoonBit `T?`).
pub fn[A] Config::option(self : Config[A]) -> Config[A?] {
  ffi_cfg_map(ffi_cfg_option(@ffi.js(self)), fn(o) {
    let out : A? = if @ffi.ffi_option_is_some(o) {
      Some(@ffi.ffi_option_value(o).cast())
    } else {
      None
    }
    @ffi.js(out)
  }).cast()
}

///|
pub fn[A] Config::or_else(
  self : Config[A],
  fallback : (ConfigError) -> Config[A],
) -> Config[A] {
  ffi_cfg_or_else(@ffi.js(self), fn(err) {
    let decoded : ConfigError = decode_config_error(err).cast()
    @ffi.js(fallback(decoded))
  }).cast()
}

///|
/// Nest all lookups of `self` under `prefix`.
pub fn[A] Config::nested(self : Config[A], prefix : String) -> Config[A] {
  ffi_cfg_nested(@ffi.js(self), prefix).cast()
}

///|
pub fn[A, B] zip2(a : Config[A], b : Config[B]) -> Config[(A, B)] {
  ffi_cfg_map(ffi_cfg_all([@ffi.js(a), @ffi.js(b)]), fn(arr) {
    let xs : FixedArray[@ffi.Js] = arr.cast()
    let out : (A, B) = (xs[0].cast(), xs[1].cast())
    @ffi.js(out)
  }).cast()
}

///|
pub fn[A, B, C] zip3(
  a : Config[A],
  b : Config[B],
  c : Config[C],
) -> Config[(A, B, C)] {
  ffi_cfg_map(ffi_cfg_all([@ffi.js(a), @ffi.js(b), @ffi.js(c)]), fn(arr) {
    let xs : FixedArray[@ffi.Js] = arr.cast()
    let out : (A, B, C) = (xs[0].cast(), xs[1].cast(), xs[2].cast())
    @ffi.js(out)
  }).cast()
}

///|
pub fn[A, B, C, D] Config::zip4(
  self : Config[A],
  b : Config[B],
  c : Config[C],
  d : Config[D],
) -> Config[(A, B, C, D)] {
  ffi_cfg_map(
    ffi_cfg_all([@ffi.js(self), @ffi.js(b), @ffi.js(c), @ffi.js(d)]),
    fn(arr) {
      let xs : FixedArray[@ffi.Js] = arr.cast()
      let out : (A, B, C, D) = (
        xs[0].cast(),
        xs[1].cast(),
        xs[2].cast(),
        xs[3].cast(),
      )
      @ffi.js(out)
    },
  ).cast()
}

///|
pub fn[A, B, C, D] zip4(
  a : Config[A],
  b : Config[B],
  c : Config[C],
  d : Config[D],
) -> Config[(A, B, C, D)] {
  a.zip4(b, c, d)
}

// ---- Running Configs ------------------------------------------------------------

///|
/// Resolve `self` using the current fiber's `ConfigProvider` reference.
pub fn[T, R] Config::load(
  self : Config[T],
) -> @Effect.Effect[T, ConfigError, R] {
  @Effect.unsafe_from_js(@ffi.ffi_map_error(@ffi.js(self), decode_config_error))
}

///|
/// Parse `self` directly against an explicit `ConfigProvider`.
pub fn[T, R] Config::parse(
  self : Config[T],
  provider : ConfigProvider,
) -> @Effect.Effect[T, ConfigError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_cfg_parse(@ffi.js(self), @ffi.js(provider)),
      decode_config_error,
    ),
  )
}

// ---- ConfigProvider -------------------------------------------------------------

///|
/// Build a `ConfigProvider` from an explicit `Map[String, String]` (using `_`
/// path splitting just like environment variables).
pub fn ConfigProvider::from_map(
  entries : Map[String, String],
  preserve_empty_strings~ : Bool = false,
) -> ConfigProvider {
  let pairs : Array[@ffi.Js] = []
  for k, v in entries {
    pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(v)))
  }
  ffi_prov_from_env_record(
    ffi_pairs_to_object(FixedArray::from_array(pairs)),
    ffi_preserve_options(preserve_empty_strings),
  ).cast()
}

///|
/// Build a `ConfigProvider` from a JSON text document.
pub fn[R] ConfigProvider::from_json(
  json_text : String,
  preserve_empty_strings~ : Bool = false,
) -> @Effect.Effect[ConfigProvider, ConfigError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      @ffi.ffi_suspend(fn() {
        ffi_prov_from_json_eff(
          json_text,
          ffi_preserve_options(preserve_empty_strings),
          ffi_prov_from_unknown,
          @ffi.ffi_succeed,
          @ffi.ffi_fail,
        )
      }),
      decode_config_error,
    ),
  )
}

///|
/// Build a `ConfigProvider` synchronously from a MoonBit `Json` value (`ConfigProvider.fromUnknown`).
pub fn ConfigProvider::from_json_value(
  value : Json,
  preserve_empty_strings~ : Bool = false,
) -> ConfigProvider {
  ffi_prov_from_unknown(
    @ffi.js(@Schema.json_to_unknown(value)),
    ffi_preserve_options(preserve_empty_strings),
  ).cast()
}

///|
/// Build a `ConfigProvider` from `.env` file contents.
pub fn ConfigProvider::from_dotenv_contents(
  contents : String,
  preserve_empty_strings~ : Bool = false,
) -> ConfigProvider {
  ffi_prov_from_dotenv_contents(
    contents,
    ffi_preserve_options(preserve_empty_strings),
  ).cast()
}

///|
/// Default runtime environment provider (`process.env`).
pub fn ConfigProvider::from_env(
  preserve_empty_strings~ : Bool = false,
) -> ConfigProvider {
  ffi_prov_from_env(ffi_preserve_options(preserve_empty_strings)).cast()
}

///|
pub fn ConfigProvider::or_else(
  self : ConfigProvider,
  fallback : ConfigProvider,
) -> ConfigProvider {
  ffi_prov_or_else(@ffi.js(self), @ffi.js(fallback)).cast()
}

///|
pub fn ConfigProvider::nested(
  self : ConfigProvider,
  prefix : String,
) -> ConfigProvider {
  ffi_prov_nested(@ffi.js(self), prefix).cast()
}

///|
pub fn ConfigProvider::constant_case(self : ConfigProvider) -> ConfigProvider {
  ffi_prov_constant_case(@ffi.js(self)).cast()
}

///|
/// Layer that replaces the current `ConfigProvider` reference.
pub fn[E, RIn] ConfigProvider::layer(
  self : ConfigProvider,
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  @Effect.unsafe_layer_from_js(ffi_prov_layer(@ffi.js(self)))
}

///|
/// Layer that appends `self` as a fallback `ConfigProvider`.
pub fn[E, RIn] ConfigProvider::layer_add(
  self : ConfigProvider,
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  @Effect.unsafe_layer_from_js(ffi_prov_layer_add(@ffi.js(self)))
}

///|
/// Run `effect` with `provider` installed as the fiber's `ConfigProvider`.
pub fn[A, E, R] with_provider(
  effect : @Effect.Effect[A, E, R],
  provider : ConfigProvider,
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_provide_service(
      @ffi.js(effect),
      @ffi.ffi_service_key_cached("effect/ConfigProvider"),
      @ffi.js(provider),
    ),
  )
}

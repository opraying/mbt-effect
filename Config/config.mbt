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
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn ConfigError::message(self : ConfigError) -> String {
  let ConfigError(message~) = self
  message
}

///|
fn decode_config_error_val(e : @ffi.Js) -> ConfigError {
  if @ffi.ffi_is_mbt_error(e) {
    e.cast()
  } else {
    ConfigError(message=ffi_cfg_error_message(e))
  }
}

///|
/// Full-fidelity decoder from a raw upstream `ConfigError` into MoonBit
/// `ConfigError`.
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Config`.
pub fn ConfigError::from_raw(raw : @Effect.RawError) -> ConfigError {
  decode_config_error_val(@ffi.js(raw))
}

///|
fn decode_config_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(decode_config_error_val(e))
  }
}

// ---- Constructors ---------------------------------------------------------------

///|
/// - **Upstream**: `effect/Config.String`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#String
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L1398
pub fn string(name? : String) -> Config[String] {
  ffi_cfg_string(name).cast()
}

///|
/// - **Upstream**: `effect/Config.NonEmptyString`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#NonEmptyString
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L1420
pub fn non_empty_string(name? : String) -> Config[String] {
  ffi_cfg_non_empty_string(name).cast()
}

///|
/// - **Upstream**: `effect/Config.Number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#Number
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L1443
pub fn number(name? : String) -> Config[Double] {
  ffi_cfg_number(name).cast()
}

///|
/// - **Upstream**: `effect/Config.Finite`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#Finite
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L1465
pub fn finite(name? : String) -> Config[Double] {
  ffi_cfg_finite(name).cast()
}

///|
/// - **Upstream**: `effect/Config.Int`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#Int
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L1487
pub fn int(name? : String) -> Config[Int32] {
  ffi_cfg_int(name).cast()
}

///|
/// Port integer in `1..=65535`.
///
/// - **Upstream**: `effect/Config.Port`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#Port
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L1828
pub fn port(name? : String) -> Config[Int32] {
  ffi_cfg_port(name).cast()
}

///|
/// - **Upstream**: `effect/Config.Boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#Boolean
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L1730
pub fn bool(name? : String) -> Config[Bool] {
  ffi_cfg_bool(name).cast()
}

///|
/// Parse a human-readable duration setting (`"10 seconds"`, `"250 millis"`, etc.).
///
/// - **Upstream**: `effect/Config.Duration`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#Duration
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L1773
pub fn duration(name? : String) -> Config[@Effect.Duration] {
  ffi_cfg_duration(name).cast()
}

///|
/// Parse a list of `T` values from either a JSON/structured array or a comma-separated string.
///
/// - **Upstream**: `effect/Config.String`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#String
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L1398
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
/// Parse an array of `A` values decoded by a `@Schema.Schema[A, Enc]` from
/// structured array values or separator-delimited strings (`Config.Array`).
///
/// - **Upstream**: `effect/Config.Array`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#Array
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L1582
pub fn[A, Enc] array(
  value : @Schema.Schema[A, Enc],
  name? : String,
  separator? : String,
) -> Config[Array[A]] {
  let opts = ffi_curated_cfg_array_opts(
    match separator {
      Some(s) => @ffi.js(s)
      None => @ffi.ffi_undefined()
    },
  )
  let raw = match name {
    Some(path) => ffi_curated_cfg_array(@ffi.js(value), @ffi.js(path), opts)
    None => ffi_curated_cfg_array(@ffi.js(value), opts, @ffi.ffi_undefined())
  }
  let arr_cfg : Config[FixedArray[A]] = raw.cast()
  arr_cfg.map(Array::from_fixed_array)
}

///|
/// Parse a string-keyed map decoded by `key` and `value` schemas from either
/// a nested record/object or a separated key-value string (`Config.Record`).
///
/// - **Upstream**: `effect/Config.Record`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#Record
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L1654
pub fn[V, Enc] record(
  key : @Schema.Schema[String, String],
  value : @Schema.Schema[V, Enc],
  name? : String,
  separator? : String,
  key_value_separator? : String,
  trim? : Bool,
  keep_empty_values? : Bool,
) -> Config[Map[String, V]] {
  let opts = ffi_curated_cfg_record_opts(
    match separator {
      Some(s) => @ffi.js(s)
      None => @ffi.ffi_undefined()
    },
    match key_value_separator {
      Some(s) => @ffi.js(s)
      None => @ffi.ffi_undefined()
    },
    match trim {
      Some(b) => @ffi.js(b)
      None => @ffi.ffi_undefined()
    },
    match keep_empty_values {
      Some(b) => @ffi.js(b)
      None => @ffi.ffi_undefined()
    },
  )
  let raw = match name {
    Some(path) =>
      ffi_curated_cfg_record(@ffi.js(key), @ffi.js(value), @ffi.js(path), opts)
    None =>
      ffi_curated_cfg_record(
        @ffi.js(key),
        @ffi.js(value),
        opts,
        @ffi.ffi_undefined(),
      )
  }
  let obj_cfg : Config[@ffi.Js] = raw.cast()
  obj_cfg.map(fn(obj) {
    let out : Map[String, V] = Map([])
    let keys = ffi_curated_record_keys(obj)
    for k in keys {
      out[k] = ffi_curated_record_val(obj, k).cast()
    }
    out
  })
}

///|
/// - **Upstream**: `effect/Config.Literal`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#Literal
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L1517
pub fn literal(value : String, name? : String) -> Config[String] {
  ffi_cfg_literal(value, name).cast()
}

///|
/// - **Upstream**: `effect/Config.Literals`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#Literals
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L1548
pub fn literals(values : ArrayView[String], name? : String) -> Config[String] {
  ffi_cfg_literals(
    FixedArray::makei(values.length(), fn(i) { values[i] }),
    name,
  ).cast()
}

///|
/// Validate a config tree or key using any `@Schema.Schema[T, Enc]`.
///
/// - **Upstream**: `effect/Config.schema`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#schema
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L1271
pub fn[T, Enc] from_schema(
  schema : @Schema.Schema[T, Enc],
  path? : String,
) -> Config[T] {
  ffi_cfg_schema(@ffi.js(schema), path).cast()
}

///|
/// - **Upstream**: `effect/Config.succeed`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#succeed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L1365
pub fn[T] succeed(value : T) -> Config[T] {
  ffi_cfg_succeed(@ffi.js(value)).cast()
}

///|
/// Always fail with a `ConfigError` carrying `message` (`Config.fail`).
///
/// - **Upstream**: `effect/Config.fail`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#fail
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L1336
pub fn[T] fail(message : String) -> Config[T] {
  ffi_cfg_fail(@ffi.js(message)).cast()
}

// ---- Combinators ----------------------------------------------------------------

///|
/// - **Upstream**: `effect/Config.map`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#map
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L198
pub fn[A, B] Config::map(self : Config[A], f : (A) -> B) -> Config[B] {
  ffi_cfg_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// - **Upstream**: `effect/Config.flatMap`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#flatMap
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L338
pub fn[A, B] Config::flat_map(
  self : Config[A],
  f : (A) -> Config[B],
) -> Config[B] {
  ffi_cfg_flat_map(@ffi.js(self), fn(a) { @ffi.js(f(a.cast())) }).cast()
}

///|
/// Transform a parsed config value with a fallible function, failing with `ConfigError` on `Err(msg)`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Config`.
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Config`.
pub fn[T] Config::validate(
  self : Config[T],
  message~ : String,
  pred : (T) -> Bool,
) -> Config[T] {
  self.map_or_fail(fn(v) { if pred(v) { Ok(v) } else { Err(message) } })
}

///|
/// - **Upstream**: `effect/Config.withDefault`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#withDefault
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L831
pub fn[A] Config::with_default(self : Config[A], fallback : A) -> Config[A] {
  ffi_cfg_with_default(@ffi.js(self), @ffi.js(fallback)).cast()
}

///|
/// Returns `None` when the configuration path is absent (converting Effect's
/// `Option` into a MoonBit `T?`).
///
/// - **Upstream**: `effect/Config.map`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#map
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L198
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
/// - **Upstream**: `effect/Config.orElse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#orElse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L611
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
///
/// - **Upstream**: `effect/Config.nested`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#nested
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L2040
pub fn[A] Config::nested(self : Config[A], prefix : String) -> Config[A] {
  ffi_cfg_nested(@ffi.js(self), prefix).cast()
}

///|
/// - **Upstream**: `effect/Config.map`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#map
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L198
pub fn[A, B] zip2(a : Config[A], b : Config[B]) -> Config[(A, B)] {
  ffi_cfg_map(ffi_cfg_all([@ffi.js(a), @ffi.js(b)]), fn(arr) {
    let xs : FixedArray[@ffi.Js] = arr.cast()
    let out : (A, B) = (xs[0].cast(), xs[1].cast())
    @ffi.js(out)
  }).cast()
}

///|
/// - **Upstream**: `effect/Config.map`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#map
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L198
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
/// - **Upstream**: `effect/Config.map`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Config#map
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Config.ts#L198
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
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Config`.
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
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Config`.
pub fn[T, R] Config::load(
  self : Config[T],
) -> @Effect.Effect[T, ConfigError, R] {
  @Effect.unsafe_from_js(@ffi.ffi_map_error(@ffi.js(self), decode_config_error))
}

///|
/// Parse `self` directly against an explicit `ConfigProvider`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Config`.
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
///
/// - **Upstream**: `effect/ConfigProvider.fromEnvRecord`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ConfigProvider#fromEnvRecord
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ConfigProvider.ts#L1146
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
///
/// - **Upstream**: `effect/ConfigProvider.fromUnknown`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ConfigProvider#fromUnknown
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ConfigProvider.ts#L1061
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
///
/// - **Upstream**: `effect/ConfigProvider.fromUnknown`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ConfigProvider#fromUnknown
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ConfigProvider.ts#L1061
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
///
/// - **Upstream**: `effect/ConfigProvider.fromDotEnvContents`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ConfigProvider#fromDotEnvContents
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ConfigProvider.ts#L1346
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
///
/// - **Upstream**: `effect/ConfigProvider.fromEnv`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ConfigProvider#fromEnv
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ConfigProvider.ts#L1219
pub fn ConfigProvider::from_env(
  preserve_empty_strings~ : Bool = false,
) -> ConfigProvider {
  ffi_prov_from_env(ffi_preserve_options(preserve_empty_strings)).cast()
}

///|
/// - **Upstream**: `effect/ConfigProvider.orElse`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ConfigProvider#orElse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ConfigProvider.ts#L492
pub fn ConfigProvider::or_else(
  self : ConfigProvider,
  fallback : ConfigProvider,
) -> ConfigProvider {
  ffi_prov_or_else(@ffi.js(self), @ffi.js(fallback)).cast()
}

///|
/// - **Upstream**: `effect/ConfigProvider.nested`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ConfigProvider#nested
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ConfigProvider.ts#L813
pub fn ConfigProvider::nested(
  self : ConfigProvider,
  prefix : String,
) -> ConfigProvider {
  ffi_prov_nested(@ffi.js(self), prefix).cast()
}

///|
/// - **Upstream**: `effect/ConfigProvider.constantCase`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ConfigProvider#constantCase
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ConfigProvider.ts#L766
pub fn ConfigProvider::constant_case(self : ConfigProvider) -> ConfigProvider {
  ffi_prov_constant_case(@ffi.js(self)).cast()
}

///|
/// Layer that replaces the current `ConfigProvider` reference.
///
/// - **Upstream**: `effect/ConfigProvider.layer`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ConfigProvider#layer
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ConfigProvider.ts#L946
pub fn[E, RIn] ConfigProvider::layer(
  self : ConfigProvider,
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  @Effect.unsafe_layer_from_js(ffi_prov_layer(@ffi.js(self)))
}

///|
/// Layer that appends `self` as a fallback `ConfigProvider`.
///
/// - **Upstream**: `effect/ConfigProvider.layerAdd`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ConfigProvider#layerAdd
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ConfigProvider.ts#L993
pub fn[E, RIn] ConfigProvider::layer_add(
  self : ConfigProvider,
) -> @Effect.Layer[@Effect.NoEnv, E, RIn] {
  @Effect.unsafe_layer_from_js(ffi_prov_layer_add(@ffi.js(self)))
}

///|
/// Run `effect` with `provider` installed as the fiber's `ConfigProvider`.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Config`.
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

///|
/// Load raw configuration data at `path`, returning `None` when absent.
///
/// - **Upstream**: `effect/ConfigProvider.ConfigProvider.load`
pub fn[R] ConfigProvider::load(
  self : ConfigProvider,
  path : ArrayView[String],
) -> @Effect.Effect[Node?, ConfigError, R] {
  let path_arr = FixedArray::makei(path.length(), fn(i) { path[i] })
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_prov_load(@ffi.js(self), path_arr),
        decode_config_error,
      ),
      fn(raw) {
        if @ffi.ffi_is_undefined(raw) {
          let none : Node? = None
          @ffi.js(none)
        } else {
          let some : Node? = Some(raw.cast())
          @ffi.js(some)
        }
      },
    ),
  )
}

// ---- SqlError -------------------------------------------------------------------

///|
#derive(Eq, Debug)
pub(all) enum SqlErrorKind {
  Connection
  Syntax
  Constraint
  UniqueViolation
  Deadlock
  Serialization
  LockTimeout
  StatementTimeout
  ResultLengthMismatch
  Migration
  Unknown
}

///|
pub extend SqlErrorKind with Eq::{equal, not_equal}

///|
pub extend SqlErrorKind with Debug::{to_repr}

///|
pub impl Show for SqlErrorKind with fn output(self, logger) {
  let s = match self {
    Connection => "ConnectionError"
    Syntax => "SqlSyntaxError"
    Constraint => "ConstraintError"
    UniqueViolation => "UniqueViolation"
    Deadlock => "DeadlockError"
    Serialization => "SerializationError"
    LockTimeout => "LockTimeoutError"
    StatementTimeout => "StatementTimeoutError"
    ResultLengthMismatch => "ResultLengthMismatch"
    Migration => "MigrationError"
    Unknown => "UnknownError"
  }
  logger.write_string(s)
}

///|
pub extend SqlErrorKind with Show::{to_string, output}

///|
#derive(Eq, @debug.Debug)
pub(all) suberror SqlError {
  SqlError(kind~ : SqlErrorKind, message~ : String)
}

///|
pub extend SqlError with Eq::{equal, not_equal}

///|
pub extend SqlError with @debug.Debug::{to_repr}

///|
pub impl Show for SqlError with fn output(self, logger) {
  let SqlError(message~, ..) = self
  logger.write_string(message)
}

///|
pub extend SqlError with Show::{to_string, output}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn SqlError::kind(self : SqlError) -> SqlErrorKind {
  let SqlError(kind~, ..) = self
  kind
}

///|
/// - **Extension**: MoonBit `suberror` / standard trait accessor helper.
pub fn SqlError::message(self : SqlError) -> String {
  let SqlError(message~, ..) = self
  message
}

///|
fn decode_sql_error_val(e : @ffi.Js) -> SqlError {
  if @ffi.ffi_is_mbt_error(e) {
    return e.cast()
  }
  let kind = match ffi_sql_err_reason_tag(e) {
    "ConnectionError" => Connection
    "SqlSyntaxError" => Syntax
    "ConstraintError" => Constraint
    "UniqueViolation" => UniqueViolation
    "DeadlockError" => Deadlock
    "SerializationError" => Serialization
    "LockTimeoutError" => LockTimeout
    "StatementTimeoutError" => StatementTimeout
    "ResultLengthMismatch" => ResultLengthMismatch
    "MigrationError" => Migration
    _ => Unknown
  }
  SqlError(kind~, message=@ffi.ffi_error_message(e))
}

///|
/// Full-fidelity decoder from a raw upstream `SqlError` into MoonBit
/// `SqlError` (preserving `SqlErrorKind` and `message`).
///
/// - **Extension**: MoonBit `suberror` raw error decoder in `opraying/effect/Sql`.
pub fn SqlError::from_raw(raw : @Effect.RawError) -> SqlError {
  decode_sql_error_val(@ffi.js(raw))
}

///|
fn decode_sql_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(decode_sql_error_val(e))
  }
}

///|
fn decode_sql_or_schema_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    return e
  }
  match @ffi.ffi_error_tag(e) {
    Some("SqlError") | Some("MigrationError") => {
      let err : Error = decode_sql_error_val(e)
      @ffi.js(err)
    }
    _ => {
      let err : Error = @Schema.SchemaError(message=@ffi.ffi_error_message(e))
      @ffi.js(err)
    }
  }
}

// ---- SqlParam & Row -------------------------------------------------------------

///|
#derive(Eq, Debug)
pub(all) enum SqlParam {
  Null
  Text(String)
  Int(Int32)
  BigInt(Int64)
  Float(Double)
  Bool(Bool)
  Blob(Bytes)
}

///|
pub extend SqlParam with Eq::{equal, not_equal}

///|
pub extend SqlParam with Debug::{to_repr}

///|
pub impl Show for SqlParam with fn output(self, logger) {
  match self {
    Null => logger.write_string("Null")
    Text(s) => {
      logger.write_string("Text(")
      Show::output(s, logger)
      logger.write_string(")")
    }
    Int(n) => logger.write_string("Int(\{n})")
    BigInt(n) => logger.write_string("BigInt(\{n})")
    Float(d) => logger.write_string("Float(\{d})")
    Bool(b) => logger.write_string("Bool(\{b})")
    Blob(b) => {
      logger.write_string("Blob(")
      Show::output(b, logger)
      logger.write_string(")")
    }
  }
}

///|
pub extend SqlParam with Show::{to_string, output}

///|
/// Convert values into `SqlParam` for heterogeneous SQL parameter arrays.
pub(open) trait ToSqlParam {
  fn to_sql_param(Self) -> SqlParam
}

///|
pub impl ToSqlParam for SqlParam with fn to_sql_param(self) {
  self
}

///|
pub extend SqlParam with ToSqlParam::{to_sql_param}

///|
pub impl ToSqlParam for Int32 with fn to_sql_param(self) {
  Int(self)
}

///|
pub impl ToSqlParam for Int64 with fn to_sql_param(self) {
  BigInt(self)
}

///|
pub impl ToSqlParam for Double with fn to_sql_param(self) {
  Float(self)
}

///|
pub impl ToSqlParam for Bool with fn to_sql_param(self) {
  Bool(self)
}

///|
pub impl ToSqlParam for String with fn to_sql_param(self) {
  Text(self)
}

///|
pub impl ToSqlParam for Bytes with fn to_sql_param(self) {
  Blob(self)
}

///|
pub impl[T : ToSqlParam] ToSqlParam for T? with fn to_sql_param(self) {
  match self {
    Some(v) => v.to_sql_param()
    None => Null
  }
}

///|
fn parse_sql_i64(s : String) -> Int64 {
  let len = s.length()
  if len == 0 {
    return 0L
  }
  let mut neg = false
  let mut idx = 0
  if s.code_unit_at(0) == '-' {
    neg = true
    idx = 1
  } else if s.code_unit_at(0) == '+' {
    idx = 1
  }
  let mut acc : UInt64 = 0UL
  while idx < len {
    let ch = s.code_unit_at(idx)
    if ch >= '0' && ch <= '9' {
      acc = acc * 10UL + (ch.to_int() - '0'.to_int()).to_uint64()
    }
    idx += 1
  }
  if neg {
    if acc == 9223372036854775808UL {
      -9223372036854775808L
    } else {
      -acc.reinterpret_as_int64()
    }
  } else {
    acc.reinterpret_as_int64()
  }
}

///|
fn SqlParam::to_js(self : SqlParam) -> @ffi.Js {
  match self {
    Null => ffi_sql_null()
    Text(s) => @ffi.js(s)
    Int(n) => @ffi.js(n)
    BigInt(n) => ffi_str_to_bigint(n.to_string())
    Float(d) => @ffi.js(d)
    Bool(b) => @ffi.js(b)
    Blob(b) => @ffi.js(b)
  }
}

///|
fn SqlParam::from_js(v : @ffi.Js) -> SqlParam {
  match ffi_param_kind(v) {
    0 => Null
    1 => Text(v.cast())
    2 => {
      let n : Double = v.cast()
      Int(n.to_int())
    }
    3 => Float(v.cast())
    4 => Bool(v.cast())
    6 => BigInt(parse_sql_i64(ffi_bigint_to_str(v)))
    _ => Blob(v.cast())
  }
}

///|
/// A result row returned by `SqlClient`.
#external
pub type Row

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn Row::from_map(cols : Map[String, SqlParam]) -> Row {
  let pairs : Array[@ffi.Js] = []
  for k, v in cols {
    pairs.push(@ffi.ffi_pair(@ffi.js(k), v.to_js()))
  }
  ffi_pairs_to_obj(FixedArray::from_array(pairs)).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn Row::string(self : Row, column : String) -> String {
  @ffi.ffi_get(@ffi.js(self), column).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn Row::int(self : Row, column : String) -> Int32 {
  let n : Double = @ffi.ffi_get(@ffi.js(self), column).cast()
  n.to_int()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn Row::double(self : Row, column : String) -> Double {
  @ffi.ffi_get(@ffi.js(self), column).cast()
}

///|
extern "js" fn ffi_sql_to_bool(v : @ffi.Js) -> Bool =
  #| (v) => {
  #|   if (typeof v === "boolean") return v;
  #|   if (typeof v === "string") {
  #|     const s = v.trim().toLowerCase();
  #|     if (s === "" || s === "0" || s === "false") return false;
  #|   }
  #|   return Boolean(v);
  #| }

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn Row::bool(self : Row, column : String) -> Bool {
  ffi_sql_to_bool(@ffi.ffi_get(@ffi.js(self), column))
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn Row::opt_string(self : Row, column : String) -> String? {
  let v = @ffi.ffi_get(@ffi.js(self), column)
  if ffi_is_null_or_undef(v) {
    None
  } else {
    Some(v.cast())
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn Row::opt_int(self : Row, column : String) -> Int32? {
  let v = @ffi.ffi_get(@ffi.js(self), column)
  if ffi_is_null_or_undef(v) {
    None
  } else {
    let n : Double = v.cast()
    Some(n.to_int())
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn Row::bytes(self : Row, column : String) -> Bytes {
  @ffi.ffi_get(@ffi.js(self), column).cast()
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn Row::opt_bytes(self : Row, column : String) -> Bytes? {
  let v = @ffi.ffi_get(@ffi.js(self), column)
  if ffi_is_null_or_undef(v) {
    None
  } else {
    Some(v.cast())
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn Row::opt_double(self : Row, column : String) -> Double? {
  let v = @ffi.ffi_get(@ffi.js(self), column)
  if ffi_is_null_or_undef(v) {
    None
  } else {
    Some(v.cast())
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn Row::opt_bool(self : Row, column : String) -> Bool? {
  let v = @ffi.ffi_get(@ffi.js(self), column)
  if ffi_is_null_or_undef(v) {
    None
  } else {
    Some(ffi_sql_to_bool(v))
  }
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn Row::has(self : Row, col : String) -> Bool {
  ffi_row_has(@ffi.js(self), col)
}

///|
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn Row::keys(self : Row) -> Array[String] {
  Array::from_fixed_array(ffi_row_keys(@ffi.js(self)))
}

///|
/// Index a column value as a `SqlParam` (`row["title"]`), returning `Null` when absent.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
#alias("_[_]")
pub fn Row::get(self : Row, col : String) -> SqlParam {
  SqlParam::from_js(@ffi.ffi_get(@ffi.js(self), col))
}

// ---- SqlClient Service ----------------------------------------------------------

///|
#external
pub type SqlClient

///|
pub impl @Effect.ServiceTag for SqlClient with fn service_id() {
  "effect/sql/SqlClient"
}

///|
pub extend SqlClient with @Effect.ServiceTag::{service_id}

///|
pub(open) trait HasSqlClient {
  fn sql_client_cap(Self) -> @Effect.Provided[SqlClient]
}

///|
pub impl HasSqlClient for @Effect.Provided[SqlClient] with fn sql_client_cap(
  self,
) {
  self
}

///|
/// - **Upstream**: `effect/sql/SqlClient.SqlClient`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/SqlClient#SqlClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/SqlClient.ts#L212
pub fn[E, R : HasSqlClient] sql_client() -> @Effect.Effect[SqlClient, E, R] {
  @Effect.service(HasSqlClient::sql_client_cap)
}

///|
/// - **Upstream**: `effect/sql/SqlClient.SqlClient.driver`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/SqlClient#SqlClient
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/SqlClient.ts#L74
pub fn SqlClient::driver(self : SqlClient) -> String {
  @ffi.ffi_get(@ffi.js(self), "driver").cast()
}

///|
/// Execute a parameterized SQL query and collect all returned rows.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn[R] SqlClient::query(
  self : SqlClient,
  sql : String,
  params~ : Array[SqlParam] = [],
) -> @Effect.Effect[Array[Row], SqlError, R] {
  let ps = FixedArray::makei(params.length(), fn(i) { params[i].to_js() })
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_sql_unsafe(@ffi.js(self), sql, ps),
        decode_sql_error,
      ),
      fn(raw_rows) {
        let fixed : FixedArray[Row] = raw_rows.cast()
        @ffi.js(Array::from_fixed_array(fixed))
      },
    ),
  )
}

///|
/// Execute a parameterized SQL statement and discard its result.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn[R] SqlClient::execute(
  self : SqlClient,
  sql : String,
  params~ : Array[SqlParam] = [],
) -> @Effect.Effect[Unit, SqlError, R] {
  let ps = FixedArray::makei(params.length(), fn(i) { params[i].to_js() })
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_sql_unsafe(@ffi.js(self), sql, ps),
        decode_sql_error,
      ),
      fn(_) { @ffi.js(()) },
    ),
  )
}

///|
/// Stream rows from a parameterized SQL query.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn[R] SqlClient::stream(
  self : SqlClient,
  sql : String,
  params~ : Array[SqlParam] = [],
) -> @Stream.Stream[Row, SqlError, R] {
  let ps = FixedArray::makei(params.length(), fn(i) { params[i].to_js() })
  let stmt = ffi_sql_unsafe(@ffi.js(self), sql, ps)
  @Stream.unsafe_from_js(
    @ffi.ffi_stream_map_error(ffi_stmt_stream(stmt), decode_sql_error),
  )
}

///|
/// Execute a parameterized SQL query using heterogeneous `ToSqlParam` values.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn[R] SqlClient::query_with(
  self : SqlClient,
  sql : String,
  params : Array[&ToSqlParam],
) -> @Effect.Effect[Array[Row], SqlError, R] {
  self.query(sql, params=params.map(fn(p) { p.to_sql_param() }))
}

///|
/// Execute a parameterized SQL statement using heterogeneous `ToSqlParam` values.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn[R] SqlClient::execute_with(
  self : SqlClient,
  sql : String,
  params : Array[&ToSqlParam],
) -> @Effect.Effect[Unit, SqlError, R] {
  self.execute(sql, params=params.map(fn(p) { p.to_sql_param() }))
}

///|
/// Stream rows from a parameterized SQL query using heterogeneous `ToSqlParam` values.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn[R] SqlClient::stream_with(
  self : SqlClient,
  sql : String,
  params : Array[&ToSqlParam],
) -> @Stream.Stream[Row, SqlError, R] {
  self.stream(sql, params=params.map(fn(p) { p.to_sql_param() }))
}

///|
/// Run `effect` inside a transaction (`BEGIN` / `SAVEPOINT` / `COMMIT` / `ROLLBACK`).
///
/// - **Upstream**: `effect/sql/SqlClient.makeWithTransaction`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/SqlClient#makeWithTransaction
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/SqlClient.ts#L643
pub fn[A, R] SqlClient::with_transaction(
  self : SqlClient,
  effect : @Effect.Effect[A, SqlError, R],
) -> @Effect.Effect[A, SqlError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(ffi_sql_with_tx(@ffi.js(self), @ffi.js(effect)), fn(e) {
      if @ffi.ffi_error_tag(e) == Some("SqlError") {
        decode_sql_error(e)
      } else {
        e
      }
    }),
  )
}

///|
/// Run any `E : Error` effect inside a transaction, widening `E | SqlError` into `Error`.
///
/// - **Upstream**: `effect/sql/SqlClient.makeWithTransaction`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/SqlClient#makeWithTransaction
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/SqlClient.ts#L643
pub fn[A, E : Error, R] SqlClient::with_transaction_widen(
  self : SqlClient,
  effect : @Effect.Effect[A, E, R],
) -> @Effect.Effect[A, Error, R] {
  let widened = effect.widen()
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(ffi_sql_with_tx(@ffi.js(self), @ffi.js(widened)), fn(e) {
      if @ffi.ffi_error_tag(e) == Some("SqlError") {
        let err : Error = decode_sql_error_val(e)
        @ffi.js(err)
      } else {
        e
      }
    }),
  )
}

///|
/// Override the `BEGIN` statement for top-level transactions in `effect`
/// (`SqlClient.BeginTransaction` reference).
///
/// - **Upstream**: `effect/sql/SqlClient.BeginTransaction`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/SqlClient#BeginTransaction
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/SqlClient.ts#L929
pub fn[A, E, R] with_begin_transaction(
  effect : @Effect.Effect[A, E, R],
  statement : String,
) -> @Effect.Effect[A, E, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_provide_service(
      @ffi.js(effect),
      @ffi.ffi_service_key_cached("effect/sql/SqlClient/BeginTransaction"),
      @ffi.js(statement),
    ),
  )
}

// ---- SqlSchema Helpers ----------------------------------------------------------

///|
/// Build a Schema-validated query returning all decoded rows (`SqlSchema.findAll`).
///
/// - **Upstream**: `effect/sql/SqlSchema.findAll`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/SqlSchema#findAll
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/SqlSchema.ts#L35
pub fn[Req, REnc, Res, OutEnc, R] find_all(
  request~ : @Schema.Schema[Req, REnc],
  result~ : @Schema.Schema[Res, OutEnc],
  execute~ : (REnc) -> @Effect.Effect[Array[Row], SqlError, R],
) -> (Req) -> @Effect.Effect[Array[Res], Error, R] {
  let runner = ffi_sql_schema_find_all(
    ffi_sql_schema_opts(@ffi.js(request), @ffi.js(result), fn(enc_req) {
      @ffi.ffi_map(@ffi.js(execute(enc_req.cast())), fn(rows) {
        let arr : Array[Row] = rows.cast()
        @ffi.js(FixedArray::from_array(arr))
      })
    }),
  )
  fn(req : Req) -> @Effect.Effect[Array[Res], Error, R] {
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        @ffi.ffi_map_error(runner(@ffi.js(req)), decode_sql_or_schema_error),
        fn(raw) {
          let fixed : FixedArray[Res] = raw.cast()
          @ffi.js(Array::from_fixed_array(fixed))
        },
      ),
    )
  }
}

///|
/// Build a Schema-validated query returning `Some(first_row)` or `None` (`SqlSchema.findOneOption`).
///
/// - **Upstream**: `effect/sql/SqlSchema.findOneOption`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/SqlSchema#findOneOption
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/SqlSchema.ts#L157
pub fn[Req, REnc, Res, OutEnc, R] find_one_option(
  request~ : @Schema.Schema[Req, REnc],
  result~ : @Schema.Schema[Res, OutEnc],
  execute~ : (REnc) -> @Effect.Effect[Array[Row], SqlError, R],
) -> (Req) -> @Effect.Effect[Res?, Error, R] {
  let runner = ffi_sql_schema_find_one_opt(
    ffi_sql_schema_opts(@ffi.js(request), @ffi.js(result), fn(enc_req) {
      @ffi.ffi_map(@ffi.js(execute(enc_req.cast())), fn(rows) {
        let arr : Array[Row] = rows.cast()
        @ffi.js(FixedArray::from_array(arr))
      })
    }),
  )
  fn(req : Req) -> @Effect.Effect[Res?, Error, R] {
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        @ffi.ffi_map_error(runner(@ffi.js(req)), decode_sql_or_schema_error),
        fn(o) {
          let out : Res? = if @ffi.ffi_option_is_some(o) {
            Some(@ffi.ffi_option_value(o).cast())
          } else {
            None
          }
          @ffi.js(out)
        },
      ),
    )
  }
}

///|
/// Build a Schema-validated write statement discarding its result (`SqlSchema.void`).
///
/// - **Upstream**: `effect/sql/SqlSchema.void`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/SqlSchema#void
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/SqlSchema.ts
pub fn[Req, REnc, R] execute_schema(
  request~ : @Schema.Schema[Req, REnc],
  execute~ : (REnc) -> @Effect.Effect[Unit, SqlError, R],
) -> (Req) -> @Effect.Effect[Unit, Error, R] {
  let runner = ffi_sql_schema_void(
    ffi_sql_schema_opts(@ffi.js(request), @ffi.ffi_undefined(), fn(enc_req) {
      @ffi.js(execute(enc_req.cast()))
    }),
  )
  fn(req : Req) -> @Effect.Effect[Unit, Error, R] {
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        @ffi.ffi_map_error(runner(@ffi.js(req)), decode_sql_or_schema_error),
        fn(_) { @ffi.js(()) },
      ),
    )
  }
}

// ---- Migrator -------------------------------------------------------------------

///|
pub(all) struct SqlClientEnv {
  sql : @Effect.Provided[SqlClient]
}

///|
pub impl HasSqlClient for SqlClientEnv with fn sql_client_cap(self) {
  self.sql
}

///|
pub extend SqlClientEnv with HasSqlClient::{sql_client_cap}

///|
/// Run SQL migrations keyed as `"<id>_<name>"` (`0001_create_users`, etc.)
/// inside a transaction, returning the `(id, name)` pairs applied in this run.
///
/// - **Upstream**: `effect/sql/Migrator.fromRecord`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/Migrator#fromRecord
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/Migrator.ts#L447
pub fn[R : HasSqlClient] run_migrations(
  migrations : Map[String, @Effect.Effect[Unit, SqlError, SqlClientEnv]],
  table? : String,
) -> @Effect.Effect[Array[(Int32, String)], SqlError, R] {
  let _s : (R) -> @Effect.Provided[SqlClient] = HasSqlClient::sql_client_cap
  let pairs : Array[@ffi.Js] = []
  for k, eff in migrations {
    pairs.push(@ffi.ffi_pair(@ffi.js(k), @ffi.js(eff)))
  }
  let loader = ffi_migrator_from_record(
    ffi_pairs_to_obj(FixedArray::from_array(pairs)),
  )
  let run = ffi_migrator_make(ffi_empty_obj())
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        run(ffi_migrator_opts(loader, table)),
        decode_sql_error,
      ),
      fn(raw) {
        let entries : FixedArray[FixedArray[@ffi.Js]] = raw.cast()
        let out = Array::from_fixed_array(entries).map(fn(pair) {
          let id_num : Double = pair[0].cast()
          let name : String = pair[1].cast()
          (id_num.to_int(), name)
        })
        @ffi.js(out)
      },
    ),
  )
}

// ---- Deterministic Mock SqlClient Layer -----------------------------------------

///|
/// Build a real Effect `SqlClient` layer backed by a MoonBit callback, running
/// full statement compilation, transaction `BEGIN` / `SAVEPOINT` / `COMMIT` /
/// `ROLLBACK`, `SqlSchema`, and `Migrator`.
///
/// - **Extension**: MoonBit testing / mock convenience helper in `opraying/effect/Sql`.
pub fn[E, RIn] SqlClient::mock_layer_async(
  handler : (String, Array[SqlParam]) -> Result[Array[Row], String],
) -> @Effect.Layer[@Effect.Provided[SqlClient], E, RIn] {
  let load = ffi_build_mock_sql_layer(
    ffi_sql_client_make,
    ffi_make_compiler_sqlite,
    @ffi.ffi_scoped,
    @ffi.ffi_succeed,
    @ffi.ffi_fail,
    @ffi.ffi_stream_from_array,
    @ffi.ffi_layer_effect,
    @ffi.ffi_layer_provide,
    @ffi.ffi_service_key_cached("effect/sql/SqlClient"),
    fn(sql, raw_params, make_err) {
      @ffi.ffi_suspend(fn() {
        let params = Array::from_fixed_array(raw_params).map(SqlParam::from_js)
        match handler(sql, params) {
          Ok(rows) => @ffi.ffi_succeed(@ffi.js(FixedArray::from_array(rows)))
          Err(msg) => make_err(msg)
        }
      })
    },
  )
  @Effect.Layer::unsafe_from_promise(load)
}

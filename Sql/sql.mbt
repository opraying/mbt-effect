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
  Authentication
  Authorization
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
    Authentication => "AuthenticationError"
    Authorization => "AuthorizationError"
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
/// - **Upstream**: `effect/sql/SqlError.SqlErrorReason`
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
    "AuthenticationError" => Authentication
    "AuthorizationError" => Authorization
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
    Some("SqlError") | Some("MigrationError") | Some("ResultLengthMismatch") => {
      let err : Error = decode_sql_error_val(e)
      @ffi.js(err)
    }
    Some("NoSuchElementError") => {
      let err : Error = @Effect.NoSuchElementError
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
  params~ : ArrayView[SqlParam] = [],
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
  params~ : ArrayView[SqlParam] = [],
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
  params~ : ArrayView[SqlParam] = [],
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
  params : ArrayView[&ToSqlParam],
) -> @Effect.Effect[Array[Row], SqlError, R] {
  self.query(
    sql,
    params=Array::makei(params.length(), fn(i) { params[i].to_sql_param() }),
  )
}

///|
/// Execute a parameterized SQL statement using heterogeneous `ToSqlParam` values.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn[R] SqlClient::execute_with(
  self : SqlClient,
  sql : String,
  params : ArrayView[&ToSqlParam],
) -> @Effect.Effect[Unit, SqlError, R] {
  self.execute(
    sql,
    params=Array::makei(params.length(), fn(i) { params[i].to_sql_param() }),
  )
}

///|
/// Stream rows from a parameterized SQL query using heterogeneous `ToSqlParam` values.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/Sql`.
pub fn[R] SqlClient::stream_with(
  self : SqlClient,
  sql : String,
  params : ArrayView[&ToSqlParam],
) -> @Stream.Stream[Row, SqlError, R] {
  self.stream(
    sql,
    params=Array::makei(params.length(), fn(i) { params[i].to_sql_param() }),
  )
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

///|
/// Build a Schema-validated query returning the required first decoded row,
/// failing with `@Effect.NoSuchElementError` if no row is returned (`SqlSchema.findOne`).
///
/// - **Upstream**: `effect/sql/SqlSchema.findOne`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/SqlSchema#findOne
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/SqlSchema.ts#L123
pub fn[Req, REnc, Res, OutEnc, R] find_one(
  request~ : @Schema.Schema[Req, REnc],
  result~ : @Schema.Schema[Res, OutEnc],
  execute~ : (REnc) -> @Effect.Effect[Array[Row], SqlError, R],
) -> (Req) -> @Effect.Effect[Res, Error, R] {
  let runner = ffi_sql_schema_find_one(
    ffi_sql_schema_opts(@ffi.js(request), @ffi.js(result), fn(enc_req) {
      @ffi.ffi_map(@ffi.js(execute(enc_req.cast())), fn(rows) {
        let arr : Array[Row] = rows.cast()
        @ffi.js(FixedArray::from_array(arr))
      })
    }),
  )
  fn(req : Req) -> @Effect.Effect[Res, Error, R] {
    @Effect.unsafe_from_js(
      @ffi.ffi_map_error(runner(@ffi.js(req)), decode_sql_or_schema_error),
    )
  }
}

// ---- Batched SqlResolver (N+1-free SQL RequestResolver) -------------------------

///|
/// A batched SQL `RequestResolver` that automatically merges concurrent
/// lookups into a single SQL query (`effect/sql/SqlResolver`).
#external
pub type SqlResolver[Req, Res, R]

///|
/// Build a batched ordered SQL resolver where `execute` receives the encoded
/// batch of requests and must return results in the exact same order
/// (`SqlResolver.ordered`).
///
/// - **Upstream**: `effect/sql/SqlResolver.ordered`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/SqlResolver#ordered
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/SqlResolver.ts
pub fn[Req, REnc, Res, OutEnc, R] SqlResolver::ordered(
  request~ : @Schema.Schema[Req, REnc],
  result~ : @Schema.Schema[Res, OutEnc],
  execute~ : (Array[REnc]) -> @Effect.Effect[Array[Row], SqlError, R],
) -> SqlResolver[Req, Res, R] {
  ffi_sql_resolver_ordered(
    ffi_sql_schema_opts(@ffi.js(request), @ffi.js(result), fn(raw_reqs) {
      let fixed : FixedArray[REnc] = raw_reqs.cast()
      @ffi.ffi_map(@ffi.js(execute(Array::from_fixed_array(fixed))), fn(rows) {
        let arr : Array[Row] = rows.cast()
        @ffi.js(FixedArray::from_array(arr))
      })
    }),
  ).cast()
}

///|
/// Build a batched ID-indexed SQL resolver that matches returned rows back to
/// their caller by `result_id` and fails missing IDs with
/// `@Effect.NoSuchElementError` (`SqlResolver.findById`).
///
/// - **Upstream**: `effect/sql/SqlResolver.findById`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/SqlResolver#findById
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/SqlResolver.ts#L256
pub fn[Id, IdEnc, Res, OutEnc, R] SqlResolver::find_by_id(
  id~ : @Schema.Schema[Id, IdEnc],
  result~ : @Schema.Schema[Res, OutEnc],
  result_id~ : (Res) -> Id,
  execute~ : (Array[IdEnc]) -> @Effect.Effect[Array[Row], SqlError, R],
) -> SqlResolver[Id, Res, R] {
  ffi_sql_resolver_find_by_id(
    ffi_sql_resolver_find_by_id_opts(
      @ffi.js(id),
      @ffi.js(result),
      fn(res_js) { @ffi.js(result_id(res_js.cast())) },
      fn(raw_ids) {
        let fixed : FixedArray[IdEnc] = raw_ids.cast()
        @ffi.ffi_map(@ffi.js(execute(Array::from_fixed_array(fixed))), fn(
          rows,
        ) {
          let arr : Array[Row] = rows.cast()
          @ffi.js(FixedArray::from_array(arr))
        })
      },
    ),
  ).cast()
}

///|
/// Execute one request through `self`, automatically participating in request
/// batching with concurrent callers (`SqlResolver.request`).
///
/// - **Upstream**: `effect/sql/SqlResolver.request`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/sql/SqlResolver#request
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/sql/SqlResolver.ts#L77
pub fn[Req, Res, R] SqlResolver::execute(
  self : SqlResolver[Req, Res, R],
  req : Req,
) -> @Effect.Effect[Res, Error, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map_error(
      ffi_sql_resolver_request(@ffi.js(req), @ffi.js(self)),
      decode_sql_or_schema_error,
    ),
  )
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

///|
fn sql_params_to_js(params : ArrayView[SqlParam]) -> FixedArray[@ffi.Js] {
  FixedArray::makei(params.length(), fn(i) { params[i].to_js() })
}

///|
fn[R] decode_sql_rows_eff(
  eff : @ffi.Js,
) -> @Effect.Effect[Array[Row], SqlError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(@ffi.ffi_map_error(eff, decode_sql_error), fn(raw_rows) {
      let fixed : FixedArray[Row] = raw_rows.cast()
      @ffi.js(Array::from_fixed_array(fixed))
    }),
  )
}

///|
fn[R] decode_sql_values_eff(
  eff : @ffi.Js,
) -> @Effect.Effect[Array[Array[SqlParam]], SqlError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(@ffi.ffi_map_error(eff, decode_sql_error), fn(raw_rows) {
      let rows : FixedArray[FixedArray[@ffi.Js]] = raw_rows.cast()
      let out = Array::makei(rows.length(), fn(i) {
        let row = rows[i]
        Array::makei(row.length(), fn(j) { SqlParam::from_js(row[j]) })
      })
      @ffi.js(out)
    }),
  )
}

///|
/// Compile `sql` and `params` through this `SqlClient`'s dialect compiler into
/// `(compiled_sql, bound_params)` (`Statement.compile`).
///
/// - **Upstream**: `effect/sql/Statement.Compiler.compile`
pub fn SqlClient::compile(
  self : SqlClient,
  sql : String,
  params~ : ArrayView[SqlParam] = [],
  without_transform~ : Bool = false,
) -> (String, Array[SqlParam]) {
  let pair = ffi_sql_stmt_compile(
    @ffi.js(self),
    sql,
    sql_params_to_js(params),
    without_transform,
  )
  let compiled_sql : String = @ffi.ffi_tuple_at(pair, 0).cast()
  let raw_params : FixedArray[@ffi.Js] = @ffi.ffi_tuple_at(pair, 1).cast()
  let out_params = Array::makei(raw_params.length(), fn(i) {
    SqlParam::from_js(raw_params[i])
  })
  (compiled_sql, out_params)
}

///|
/// Execute an unprepared statement without prepared-statement caching
/// (`Statement.unprepared`).
///
/// - **Upstream**: `effect/sql/Statement.Statement.unprepared`
pub fn[R] SqlClient::query_unprepared(
  self : SqlClient,
  sql : String,
  params~ : ArrayView[SqlParam] = [],
) -> @Effect.Effect[Array[Row], SqlError, R] {
  decode_sql_rows_eff(
    ffi_sql_stmt_unprepared(@ffi.js(self), sql, sql_params_to_js(params)),
  )
}

///|
/// Execute a statement bypassing row and parameter transformers
/// (`Statement.withoutTransform`).
///
/// - **Upstream**: `effect/sql/Statement.Statement.withoutTransform`
pub fn[R] SqlClient::query_without_transform(
  self : SqlClient,
  sql : String,
  params~ : ArrayView[SqlParam] = [],
) -> @Effect.Effect[Array[Row], SqlError, R] {
  decode_sql_rows_eff(
    ffi_sql_stmt_without_transform(@ffi.js(self), sql, sql_params_to_js(params)),
  )
}

///|
/// Execute a raw driver statement and return the driver result as `Json`
/// (`Statement.raw`).
///
/// - **Upstream**: `effect/sql/Statement.Statement.raw`
pub fn[R] SqlClient::query_raw_json(
  self : SqlClient,
  sql : String,
  params~ : ArrayView[SqlParam] = [],
) -> @Effect.Effect[Json, SqlError, R] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(
        ffi_sql_stmt_raw(@ffi.js(self), sql, sql_params_to_js(params)),
        decode_sql_error,
      ),
      fn(raw) { @ffi.js(@ffi.ffi_js_to_json(raw)) },
    ),
  )
}

///|
/// Execute a query and return positional column arrays (`Array[Array[SqlParam]]`)
/// instead of keyed row objects (`Statement.values`).
///
/// - **Upstream**: `effect/sql/Statement.Statement.values`
pub fn[R] SqlClient::query_values(
  self : SqlClient,
  sql : String,
  params~ : ArrayView[SqlParam] = [],
) -> @Effect.Effect[Array[Array[SqlParam]], SqlError, R] {
  decode_sql_values_eff(
    ffi_sql_stmt_values(@ffi.js(self), sql, sql_params_to_js(params)),
  )
}

///|
/// Execute an unprepared query and return positional column arrays
/// (`Statement.valuesUnprepared`).
///
/// - **Upstream**: `effect/sql/Statement.Statement.valuesUnprepared`
pub fn[R] SqlClient::query_values_unprepared(
  self : SqlClient,
  sql : String,
  params~ : ArrayView[SqlParam] = [],
) -> @Effect.Effect[Array[Array[SqlParam]], SqlError, R] {
  decode_sql_values_eff(
    ffi_sql_stmt_values_unprepared(@ffi.js(self), sql, sql_params_to_js(params)),
  )
}

///|
/// Construct a `SqlError` representing a connection failure (`effect/sql/SqlError.ConnectionError`).
///
/// - **Upstream**: `effect/sql/SqlError.ConnectionError`
pub fn SqlError::connection(message : String) -> SqlError {
  SqlError(kind=Connection, message~)
}

///|
/// Construct a `SqlError` representing a SQL syntax error (`effect/sql/SqlError.SqlSyntaxError`).
///
/// - **Upstream**: `effect/sql/SqlError.SqlSyntaxError`
pub fn SqlError::syntax(message : String) -> SqlError {
  SqlError(kind=Syntax, message~)
}

///|
/// Construct a `SqlError` representing a constraint violation (`effect/sql/SqlError.ConstraintError`).
///
/// - **Upstream**: `effect/sql/SqlError.ConstraintError`
pub fn SqlError::constraint(message : String) -> SqlError {
  SqlError(kind=Constraint, message~)
}

///|
/// Construct a `SqlError` representing a unique index violation (`effect/sql/SqlError.UniqueViolation`).
///
/// - **Upstream**: `effect/sql/SqlError.UniqueViolation`
pub fn SqlError::unique_violation(message : String) -> SqlError {
  SqlError(kind=UniqueViolation, message~)
}

///|
/// Construct a `SqlError` representing a deadlock failure (`effect/sql/SqlError.DeadlockError`).
///
/// - **Upstream**: `effect/sql/SqlError.DeadlockError`
pub fn SqlError::deadlock(message : String) -> SqlError {
  SqlError(kind=Deadlock, message~)
}

///|
/// Construct a `SqlError` representing a transaction serialization failure (`effect/sql/SqlError.SerializationError`).
///
/// - **Upstream**: `effect/sql/SqlError.SerializationError`
pub fn SqlError::serialization(message : String) -> SqlError {
  SqlError(kind=Serialization, message~)
}

///|
/// Construct a `SqlError` representing a lock acquisition timeout (`effect/sql/SqlError.LockTimeoutError`).
///
/// - **Upstream**: `effect/sql/SqlError.LockTimeoutError`
pub fn SqlError::lock_timeout(message : String) -> SqlError {
  SqlError(kind=LockTimeout, message~)
}

///|
/// Construct a `SqlError` representing a statement execution timeout (`effect/sql/SqlError.StatementTimeoutError`).
///
/// - **Upstream**: `effect/sql/SqlError.StatementTimeoutError`
pub fn SqlError::statement_timeout(message : String) -> SqlError {
  SqlError(kind=StatementTimeout, message~)
}

///|
/// Construct a `SqlError` representing a result row count mismatch (`effect/sql/SqlError.ResultLengthMismatch`).
///
/// - **Upstream**: `effect/sql/SqlError.ResultLengthMismatch`
pub fn SqlError::result_length_mismatch(
  expected~ : Int32,
  actual~ : Int32,
) -> SqlError {
  SqlError(
    kind=ResultLengthMismatch,
    message="Expected \{expected} row(s), got \{actual}",
  )
}

///|
/// Construct a `SqlError` representing an authentication failure (`effect/sql/SqlError.AuthenticationError`).
///
/// - **Upstream**: `effect/sql/SqlError.AuthenticationError`
pub fn SqlError::authentication(message : String) -> SqlError {
  SqlError(kind=Authentication, message~)
}

///|
/// Construct a `SqlError` representing an authorization failure (`effect/sql/SqlError.AuthorizationError`).
///
/// - **Upstream**: `effect/sql/SqlError.AuthorizationError`
pub fn SqlError::authorization(message : String) -> SqlError {
  SqlError(kind=Authorization, message~)
}

///|
/// Construct an unknown `SqlError` (`effect/sql/SqlError.UnknownError`).
///
/// - **Upstream**: `effect/sql/SqlError.UnknownError`
pub fn SqlError::unknown(message : String) -> SqlError {
  SqlError(kind=Unknown, message~)
}

///|
/// Construct a `SqlError` representing a SQL migration failure (`effect/sql/Migrator.MigrationError`).
///
/// - **Upstream**: `effect/sql/Migrator.MigrationError`
pub fn SqlError::migration(message : String) -> SqlError {
  SqlError(kind=Migration, message~)
}

///|
/// Stream rows returned by a parameterized statement (`Statement.stream`).
///
/// - **Upstream**: `effect/sql/Statement.Statement.stream`
pub fn[R] SqlClient::query_stream(
  self : SqlClient,
  sql : String,
  params~ : ArrayView[SqlParam] = [],
) -> @Stream.Stream[Row, SqlError, R] {
  let raw = ffi_sql_stmt_stream(@ffi.js(self), sql, sql_params_to_js(params))
  @Stream.unsafe_from_js(@ffi.ffi_stream_map_error(raw, decode_sql_error))
}

///|
/// Load an empty glob migration set via `effect/sql/Migrator.fromGlob`.
///
/// - **Upstream**: `effect/sql/Migrator.fromGlob`
pub fn[R] migrator_from_glob_empty() -> @Effect.Effect[
  Array[(Int32, String)],
  SqlError,
  R,
] {
  @Effect.unsafe_from_js(
    @ffi.ffi_map(
      @ffi.ffi_map_error(ffi_migrator_from_glob_empty(), decode_sql_error),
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

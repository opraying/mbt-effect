// Service tags, proofs, and environment impls for this example.

///|
/// The key of `AuditLog` (`combinators/AuditLog`), derived from `services.mbt`.
///
/// - **Extension**: Service proof for this example.
impl @Effect.ServiceTag for AuditLog with fn service_id() {
  "combinators/AuditLog"
}

///|
/// Capability proof that `AuditLog` is present in the environment.
///
/// - **Extension**: Service proof for this example.
trait HasAuditLog {
  fn audit_log_cap(Self) -> @Effect.Provided[AuditLog]
}

///|
#warnings("-unused_value")
impl HasAuditLog for @Effect.Provided[AuditLog] with fn audit_log_cap(self) {
  self
}

///|
/// Read `AuditLog` from the Effect environment.
///
/// - **Extension**: Service proof for this example.
#warnings("-unused_value")
fn[E, R : HasAuditLog] audit_log() -> @Effect.Effect[AuditLog, E, R] {
  @Effect.service(HasAuditLog::audit_log_cap)
}

///|
/// Build a `Layer` providing a constant `AuditLog` service value.
///
/// - **Extension**: Service proof for this example.
#warnings("-unused_value")
fn[E, RIn] AuditLog::layer_succeed(
  value : AuditLog,
) -> @Effect.Layer[@Effect.Provided[AuditLog], E, RIn] {
  @Effect.Layer::succeed(value)
}

///|
/// Build a `Layer` constructing `AuditLog` from an effect.
///
/// - **Extension**: Service proof for this example.
#warnings("-unused_value")
fn[E, RIn] AuditLog::layer(
  make : @Effect.Effect[AuditLog, E, RIn],
) -> @Effect.Layer[@Effect.Provided[AuditLog], E, RIn] {
  @Effect.Layer::effect(make)
}

///|
/// Forward `record` through `AuditLog` from the environment.
///
/// - **Extension**: Service proof for this example.
#warnings("-unused_value")
fn[R : HasAuditLog] AuditLog::record_(
  arg0 : String,
) -> @Effect.Effect[Unit, @Effect.NoError, R] {
  audit_log().flat_map(fn(s) { (s.record)(arg0).relax() })
}

///|
/// Forward `entries` through `AuditLog` from the environment.
///
/// - **Extension**: Service proof for this example.
#warnings("-unused_value")
fn[R : HasAuditLog] AuditLog::entries_() -> @Effect.Effect[
  Array[String],
  @Effect.NoError,
  R,
] {
  audit_log().flat_map(fn(s) { (s.entries)().relax() })
}

///|
/// The key of `UserDirectory` (`combinators/UserDirectory`), derived from `services.mbt`.
///
/// - **Extension**: Service proof for this example.
impl @Effect.ServiceTag for UserDirectory with fn service_id() {
  "combinators/UserDirectory"
}

///|
/// Capability proof that `UserDirectory` is present in the environment.
///
/// - **Extension**: Service proof for this example.
trait HasUserDirectory {
  fn user_directory_cap(Self) -> @Effect.Provided[UserDirectory]
}

///|
#warnings("-unused_value")
impl HasUserDirectory for @Effect.Provided[UserDirectory] with fn user_directory_cap(
  self,
) {
  self
}

///|
/// Read `UserDirectory` from the Effect environment.
///
/// - **Extension**: Service proof for this example.
#warnings("-unused_value")
fn[E, R : HasUserDirectory] user_directory() -> @Effect.Effect[
  UserDirectory,
  E,
  R,
] {
  @Effect.service(HasUserDirectory::user_directory_cap)
}

///|
/// Build a `Layer` providing a constant `UserDirectory` service value.
///
/// - **Extension**: Service proof for this example.
#warnings("-unused_value")
fn[E, RIn] UserDirectory::layer_succeed(
  value : UserDirectory,
) -> @Effect.Layer[@Effect.Provided[UserDirectory], E, RIn] {
  @Effect.Layer::succeed(value)
}

///|
/// Build a `Layer` constructing `UserDirectory` from an effect.
///
/// - **Extension**: Service proof for this example.
#warnings("-unused_value")
fn[E, RIn] UserDirectory::layer(
  make : @Effect.Effect[UserDirectory, E, RIn],
) -> @Effect.Layer[@Effect.Provided[UserDirectory], E, RIn] {
  @Effect.Layer::effect(make)
}

///|
/// Forward `lookup` through `UserDirectory` from the environment.
///
/// - **Extension**: Service proof for this example.
#warnings("-unused_value")
fn[R : HasUserDirectory] UserDirectory::lookup_(
  arg0 : Int32,
) -> @Effect.Effect[String, DemoErr, R] {
  user_directory().flat_map(fn(s) { (s.lookup)(arg0).relax() })
}

///|
impl HasAuditLog for ShowcaseEnv with fn audit_log_cap(self) {
  self.audit
}

///|
impl HasUserDirectory for ShowcaseEnv with fn user_directory_cap(self) {
  self.users
}

///|
impl @FileSystem.HasFileSystem for ShowcaseEnv with fn file_system_cap(self) {
  self.fs
}

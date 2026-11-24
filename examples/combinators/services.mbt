///|
#derive(Eq)
suberror DemoErr {
  Invalid(Int)
  Missing(Int)
  Transient(String)
  StreamAbort(String)
}

///|
impl Show for DemoErr with output(self, logger) {
  match self {
    Invalid(n) => logger.write_string("Invalid(\{n})")
    Missing(n) => logger.write_string("Missing(\{n})")
    Transient(msg) => logger.write_string("Transient(\{msg})")
    StreamAbort(msg) => logger.write_string("StreamAbort(\{msg})")
  }
}

///|
/// Derived audit log service (`/// @service`) with closure forwarding helpers.
/// @service id="combinators/AuditLog"
struct AuditLog {
  record : (String) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv]
  entries : () -> @Effect.Effect[Array[String], @Effect.NoError, @Effect.NoEnv]
}

///|
/// Derived user directory service (`/// @service`) mixing data and Effect closures.
/// @service id="combinators/UserDirectory"
struct UserDirectory {
  prefix : String
  lookup : (Int) -> @Effect.Effect[String, DemoErr, @Effect.NoEnv]
}

///|
/// Combined environment proof bundle (`/// @env`) — zero hand-written `Has*` impls.
/// @env
struct ShowcaseEnv {
  audit : @Effect.Provided[AuditLog]
  users : @Effect.Provided[UserDirectory]
  fs : @Effect.Provided[@FileSystem.FileSystem]
}

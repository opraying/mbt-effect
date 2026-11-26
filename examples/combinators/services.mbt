///|
#derive(Eq)
suberror DemoErr {
  Invalid(Int32)
  Missing(Int32)
  Transient(String)
  StreamAbort(String)
}

///|
impl Show for DemoErr with fn output(self, logger) {
  match self {
    Invalid(n) => logger.write_string("Invalid(\{n})")
    Missing(n) => logger.write_string("Missing(\{n})")
    Transient(msg) => logger.write_string("Transient(\{msg})")
    StreamAbort(msg) => logger.write_string("StreamAbort(\{msg})")
  }
}

///|
/// Audit log service with closure forwarding helpers.
struct AuditLog {
  record : (String) -> @Effect.Effect[Unit, @Effect.NoError, @Effect.NoEnv]
  entries : () -> @Effect.Effect[Array[String], @Effect.NoError, @Effect.NoEnv]
}

///|
/// User directory service mixing data and Effect closures.
struct UserDirectory {
  prefix : String
  lookup : (Int32) -> @Effect.Effect[String, DemoErr, @Effect.NoEnv]
}

///|
/// Combined environment proof bundle.
struct ShowcaseEnv {
  audit : @Effect.Provided[AuditLog]
  users : @Effect.Provided[UserDirectory]
  fs : @Effect.Provided[@FileSystem.FileSystem]
}

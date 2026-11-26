// Service tags, proofs, and environment impls for this example.

///|
/// The key of `WorkspaceCatalog` (`holt/WorkspaceCatalog`), derived from `main.mbt`.
///
/// - **Extension**: Service proof for this example.
impl @Effect.ServiceTag for WorkspaceCatalog with fn service_id() {
  "holt/WorkspaceCatalog"
}

///|
/// Capability proof that `WorkspaceCatalog` is present in the environment.
///
/// - **Extension**: Service proof for this example.
trait HasWorkspaceCatalog {
  fn workspace_catalog_cap(Self) -> @Effect.Provided[WorkspaceCatalog]
}

///|
#warnings("-unused_value")
impl HasWorkspaceCatalog for @Effect.Provided[WorkspaceCatalog] with fn workspace_catalog_cap(
  self,
) {
  self
}

///|
/// Read `WorkspaceCatalog` from the Effect environment.
///
/// - **Extension**: Service proof for this example.
#warnings("-unused_value")
fn[E, R : HasWorkspaceCatalog] workspace_catalog() -> @Effect.Effect[
  WorkspaceCatalog,
  E,
  R,
] {
  @Effect.service(HasWorkspaceCatalog::workspace_catalog_cap)
}

///|
/// Build a `Layer` providing a constant `WorkspaceCatalog` service value.
///
/// - **Extension**: Service proof for this example.
#warnings("-unused_value")
fn[E, RIn] WorkspaceCatalog::layer_succeed(
  value : WorkspaceCatalog,
) -> @Effect.Layer[@Effect.Provided[WorkspaceCatalog], E, RIn] {
  @Effect.Layer::succeed(value)
}

///|
/// Build a `Layer` constructing `WorkspaceCatalog` from an effect.
///
/// - **Extension**: Service proof for this example.
#warnings("-unused_value")
fn[E, RIn] WorkspaceCatalog::layer(
  make : @Effect.Effect[WorkspaceCatalog, E, RIn],
) -> @Effect.Layer[@Effect.Provided[WorkspaceCatalog], E, RIn] {
  @Effect.Layer::effect(make)
}

///|
/// Forward `seed_tasks` through `WorkspaceCatalog` from the environment.
///
/// - **Extension**: Service proof for this example.
#warnings("-unused_value")
fn[R : HasWorkspaceCatalog] WorkspaceCatalog::seed_tasks_() -> @Effect.Effect[
  Array[TaskItem],
  @Effect.NoError,
  R,
] {
  workspace_catalog().flat_map(fn(s) { (s.seed_tasks)().relax() })
}

///|
impl @FileSystem.HasFileSystem for FsPathEnv with fn file_system_cap(self) {
  self.fs
}

///|
impl @Path.HasPath for FsPathEnv with fn path_cap(self) {
  self.path
}

///|
impl @Rpc.HasRpcHandlers for RpcSessionEnv with fn rpc_handlers_cap(self) {
  self.handlers
}

///|
impl @Effect.HasScope for RpcSessionEnv with fn scope_cap(self) {
  self.scope
}

///|
impl @Ai.HasLanguageModel for AiEnv with fn language_model_cap(self) {
  self.lm
}

///|
impl @Ai.HasEmbeddingModel for AiEnv with fn embedding_model_cap(self) {
  self.emb
}

///|
impl @Ai.HasToolHandlers for AiEnv with fn tool_handlers_cap(self) {
  self.tools
}

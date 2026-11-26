// Service tags, proofs, and environment impls for this example.

///|
/// The key of `Store` (`app/Store`), derived from `store.mbt`.
///
/// - **Extension**: Service proof for this example.
impl @Effect.ServiceTag for Store with fn service_id() {
  "app/Store"
}

///|
/// Capability proof that `Store` is present in the environment.
///
/// - **Extension**: Service proof for this example.
trait HasStore {
  fn store_cap(Self) -> @Effect.Provided[Store]
}

///|
#warnings("-unused_value")
impl HasStore for @Effect.Provided[Store] with fn store_cap(self) {
  self
}

///|
/// Read `Store` from the Effect environment.
///
/// - **Extension**: Service proof for this example.
#warnings("-unused_value")
fn[E, R : HasStore] store() -> @Effect.Effect[Store, E, R] {
  @Effect.service(HasStore::store_cap)
}

///|
/// Build a `Layer` providing a constant `Store` service value.
///
/// - **Extension**: Service proof for this example.
#warnings("-unused_value")
fn[E, RIn] Store::layer_succeed(
  value : Store,
) -> @Effect.Layer[@Effect.Provided[Store], E, RIn] {
  @Effect.Layer::succeed(value)
}

///|
/// Build a `Layer` constructing `Store` from an effect.
///
/// - **Extension**: Service proof for this example.
#warnings("-unused_value")
fn[E, RIn] Store::layer(
  make : @Effect.Effect[Store, E, RIn],
) -> @Effect.Layer[@Effect.Provided[Store], E, RIn] {
  @Effect.Layer::effect(make)
}

///|
impl @FileSystem.HasFileSystem for Host with fn file_system_cap(self) {
  self.fs
}

///|
impl @FileSystem.HasFileSystem for Deps with fn file_system_cap(self) {
  self.fs
}

///|
impl HasStore for Deps with fn store_cap(self) {
  self.store
}

///|
impl @FileSystem.HasFileSystem for Opening with fn file_system_cap(self) {
  self.fs
}

///|
impl @Effect.HasScope for Opening with fn scope_cap(self) {
  self.scope
}

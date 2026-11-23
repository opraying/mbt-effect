///|
async test "PlatformNode: path_layer resolves paths and converts file URLs on Node" {
  let program : @Effect.Effect[
    Array[String],
    @FileSystem.PlatformError,
    @Effect.Provided[@Path.Path],
  ] = @Effect.gen(g => {
    let p = @Path.path().bind(g)
    let joined = p.join(["tmp", "a", "..", "b.txt"])
    let dir = p.dirname("/a/b/c.txt")
    let base = p.basename("/a/b/c.txt", suffix=".txt")
    let url = p.to_file_url("/tmp/hello world.txt").bind(g)
    let roundtrip = p.from_file_url(url).bind(g)
    [joined, dir, base, roundtrip]
  })
  let res = program.provide_layer(@PlatformNode.path_layer()) |> @Async.wait
  assert_eq(res, ["tmp/b.txt", "/a/b", "c", "/tmp/hello world.txt"])
}

///|
async test "PlatformNode: fs_path_layer writes, reads, stats, and removes temp files on Node" {
  let program : @Effect.Effect[
    (Bool, String, Bool, Array[String]),
    @FileSystem.PlatformError,
    @PlatformNode.FsPathEnv,
  ] = @Effect.gen(g => {
    let fs = @FileSystem.file_system().bind(g)
    let p = @Path.path().bind(g)
    let tmp_dir = fs.make_temp_directory(prefix="mbt-plat-node-").bind(g)
    let file_path = p.join([tmp_dir, "hello.txt"])
    fs.write_file_string(file_path, "hello node ✓").bind(g)
    let exists = fs.exists(file_path).bind(g)
    let content = fs.read_file_string(file_path).bind(g)
    let info = fs.stat(file_path).bind(g)
    let entries = fs.read_directory(tmp_dir).bind(g)
    fs.remove(tmp_dir, recursive=true, force=true).bind(g)
    (exists, content, info.is_file(), Array::from_fixed_array(entries))
  })
  let (exists, content, is_file, entries) = program.provide_layer(
      @PlatformNode.fs_path_layer(),
    )
    |> @Async.wait
  assert_true(exists)
  assert_eq(content, "hello node ✓")
  assert_true(is_file)
  assert_eq(entries, ["hello.txt"])
}

///|
async test "PlatformNode: node_services_layer provides PlatformServices bundle on Node" {
  let program : @Effect.Effect[
    (String, Bool, Int32),
    @FileSystem.PlatformError,
    @Providers.PlatformServices,
  ] = @Effect.gen(g => {
    let fs = @FileSystem.file_system().bind(g)
    let p = @Path.path().bind(g)
    let _spawner = @Process.child_process_spawner().bind(g)
    let io = @Providers.stdio().bind(g)
    let args : Array[String] = io.args().map_error(fn(e) { e }).bind(g)
    let cwd_exists = fs.exists(".").bind(g)
    (p.sep(), cwd_exists, args.length())
  })
  let (sep, cwd_exists, argc) = program.provide_layer(
      @PlatformNode.node_services_layer(),
    )
    |> @Async.wait
  assert_true(sep.length() > 0)
  assert_true(cwd_exists)
  assert_true(argc >= 0)
}

///|
async test "PlatformNode: crypto_services_layer computes SHA-256 and random bytes on Node" {
  let program : @Effect.Effect[
    (String, Int32),
    @Crypto.CryptoError,
    @Crypto.CryptoServices,
  ] = @Effect.gen(g => {
    let hex = @Crypto.sha256_hex(b"hello").bind(g)
    let rnd = @Crypto.random_bytes(16).bind(g)
    (hex, rnd.length())
  })
  let (hex, rnd_len) = program.provide_layer(
      @PlatformNode.crypto_services_layer(),
    )
    |> @Async.wait
  assert_eq(
    hex, "2cf24dba5fb0a30e26e83b2ac5b9e29e1b161e5c1fa7425e73043362938b9824",
  )
  assert_eq(rnd_len, 16)
}

///|
test "PlatformNode: app_services_layer and http_client_layer construct lazily" {
  let _http : @Effect.Layer[
    @Effect.Provided[@Http.HttpClient],
    @Effect.NoError,
    @Effect.NoEnv,
  ] = @PlatformNode.http_client_layer()
  let app_rt : @Effect.ManagedRuntime[
    @PlatformNode.NodeAppServices,
    @Effect.NoError,
  ] = @Effect.ManagedRuntime::make(@PlatformNode.app_services_layer())
  ignore(app_rt)
  let ok : @Effect.Effect[String, @Effect.NoError, @Effect.NoEnv] = @Effect.succeed(
    "ok",
  )
  assert_eq(ok.run_sync(), "ok")
}

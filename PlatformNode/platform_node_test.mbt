///|
async test "PlatformNode: path_layer resolves paths and converts file URLs on Node" {
  let program : @Effect.Effect[
    Array[String],
    @FileSystem.PlatformError,
    @Effect.Provided[@Path.Path],
  ] = @Effect.gen(g => {
    let p = g.bind(@Path.path())
    let joined = p.join(["tmp", "a", "..", "b.txt"])
    let dir = p.dirname("/a/b/c.txt")
    let base = p.basename("/a/b/c.txt", suffix=".txt")
    let url = g.bind(p.to_file_url("/tmp/hello world.txt"))
    let roundtrip = g.bind(p.from_file_url(url))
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
    let fs = g.bind(@FileSystem.file_system())
    let p = g.bind(@Path.path())
    let tmp_dir = g.bind(fs.make_temp_directory(prefix="mbt-plat-node-"))
    let file_path = p.join([tmp_dir, "hello.txt"])
    g.bind(fs.write_file_string(file_path, "hello node ✓"))
    let exists = g.bind(fs.exists(file_path))
    let content = g.bind(fs.read_file_string(file_path))
    let info = g.bind(fs.stat(file_path))
    let entries = g.bind(fs.read_directory(tmp_dir))
    g.bind(fs.remove(tmp_dir, recursive=true, force=true))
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
    let fs = g.bind(@FileSystem.file_system())
    let p = g.bind(@Path.path())
    let _spawner = g.bind(@Process.child_process_spawner())
    let io = g.bind(@Providers.stdio())
    let args : Array[String] = g.bind(io.args().map_error(fn(e) { e }))
    let cwd_exists = g.bind(fs.exists("."))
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
    let hex = g.bind(@Crypto.sha256_hex(b"hello"))
    let rnd = g.bind(@Crypto.random_bytes(16))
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

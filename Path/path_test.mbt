///|
struct PathEnv {
  path : @Effect.Provided[@Path.Path]
}

///|
impl @Path.HasPath for PathEnv with fn path_cap(self) {
  self.path
}

///|
test "Path service: generated POSIX operations, resolve_within, parse/format, file URLs" {
  let program : @Effect.Effect[
    Array[String],
    @FileSystem.PlatformError,
    PathEnv,
  ] = @Effect.gen(g => {
    let p = @Path.path().bind(g)
    let parsed = p.parse("/home/ada/notes/todo.md")
    let safe_ok = p.resolve_within("/workspace", "sub/file.mbt")
    let safe_bad = p.resolve_within("/workspace", "../secret")
    let url = p.to_file_url("/home/ada/hello world.txt").bind(g)
    let roundtrip = p.from_file_url(url).bind(g)
    [
      p.sep(),
      p.join(["home", "ada", "..", "grace", "doc.txt"]),
      p.normalize("./a/b/../c/"),
      p.dirname("/home/ada/file.txt"),
      p.basename("/home/ada/file.txt", suffix=".txt"),
      p.extname("/home/ada/file.txt"),
      p.is_absolute("/abs").to_string(),
      p.relative("/a/b/c", "/a/d/e.txt"),
      "\{parsed.dir()}|\{parsed.name()}|\{parsed.ext()}",
      p.format(dir="/var/log", name="app", ext=".log"),
      safe_ok.unwrap_or("NONE"),
      safe_bad.unwrap_or("NONE"),
      roundtrip,
    ]
  })
  let layer = @Path.posix_layer().prove(fn(path) { PathEnv::{ path, } })
  assert_eq(program.provide_layer(layer).run_sync(), [
    "/", "home/grace/doc.txt", "a/c/", "/home/ada", "file", ".txt", "true", "../../d/e.txt",
    "/home/ada/notes|todo|.md", "/var/log/app.log", "/workspace/sub/file.mbt", "NONE",
    "/home/ada/hello world.txt",
  ])
}

///|
extern "js" fn fake_bad_file_url() -> @Path.FileUrl =
  #| () => ({ href: "file:///bad%E0%A4%A", pathname: "/bad%E0%A4%A", protocol: "file:" })

///|
test "Path: malformed FileUrl percent encoding fails with BadArgument instead of URIError" {
  let layer = @Path.posix_layer().prove(fn(path) { PathEnv::{ path, } })
  let bad_url = fake_bad_file_url()
  assert_eq(bad_url.href(), "file:///bad%E0%A4%A")
  assert_eq(bad_url.pathname(), "/bad%E0%A4%A")
  let eff : @Effect.Effect[String, @FileSystem.PlatformError, PathEnv] = @Effect.gen(g => {
      let p = @Path.path().bind(g)
      p.from_file_url(bad_url).bind(g)
    },
  )
  assert_true(
    eff.provide_layer(layer).run_sync_exit()
    is Failure(
      Fail(@FileSystem.PlatformError(reason=@FileSystem.BadArgument, ..)),
    ),
  )
}

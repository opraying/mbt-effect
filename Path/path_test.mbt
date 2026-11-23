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
  let program : @Effect.Effect[Array[String], @FileSystem.PlatformError, PathEnv] = @Effect.gen(g => {
      let p = g.bind(@Path.path())
      let parsed = p.parse("/home/ada/notes/todo.md")
      let safe_ok = p.resolve_within("/workspace", "sub/file.mbt")
      let safe_bad = p.resolve_within("/workspace", "../secret")
      let url = g.bind(p.to_file_url("/home/ada/hello world.txt"))
      let roundtrip = g.bind(p.from_file_url(url))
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
    },
  )
  let layer = @Path.posix_layer().prove(fn(path) { PathEnv::{ path, } })
  assert_eq(program.provide_layer(layer).run_sync(), [
    "/", "home/grace/doc.txt", "a/c/", "/home/ada", "file", ".txt", "true", "../../d/e.txt",
    "/home/ada/notes|todo|.md", "/var/log/app.log", "/workspace/sub/file.mbt", "NONE",
    "/home/ada/hello world.txt",
  ])
}

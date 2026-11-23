///|
struct Env {
  fs : @Effect.Provided[@FileSystem.FileSystem]
}

///|
impl @FileSystem.HasFileSystem for Env with fn file_system_cap(self) {
  self.fs
}

///|
fn env(
  fs : @FileSystem.FileSystem,
) -> @Effect.Layer[Env, @FileSystem.PlatformError, @Effect.NoEnv] {
  @FileSystem.layer(fs).prove(fn(p) { Env::{ fs: p, } })
}

///|
fn[A] run(
  fs : @FileSystem.FileSystem,
  effect : @Effect.Effect[A, @FileSystem.PlatformError, Env],
) -> @Effect.Exit[A, @FileSystem.PlatformError] {
  effect.provide_layer(env(fs)).run_sync_exit()
}

///|
extern "js" fn is_uint8array(bytes : Bytes) -> Bool =
  #| (bytes) => bytes instanceof Uint8Array

///|
test "generated methods on the in-memory file system" {
  let fs = @FileSystem.memory(files={ "/etc/app/config.json": "{}" })
  let program : @Effect.Effect[Array[String], @FileSystem.PlatformError, Env] = @Effect.gen(g => {
      let fs = @FileSystem.file_system().bind(g)
      let log = []
      log.push("config=" + fs.read_file_string("/etc/app/config.json").bind(g))
      // Labelled optional arguments are the keys of the options object.
      fs.make_directory("/data/notes/2026", recursive=true).bind(g)
      fs.write_file_string("/data/notes/2026/a.txt", "héllo ✓").bind(g)
      fs.write_file("/data/notes/b.bin", b"\x00\x01\x02").bind(g)
      let bytes = fs.read_file("/data/notes/b.bin").bind(g)
      log.push("bytes=\{bytes.length()} uint8array=\{is_uint8array(bytes)}")
      // Text is stored as UTF-8.
      let raw = fs.read_file("/data/notes/2026/a.txt").bind(g)
      log.push("utf8=\{raw.length()}")
      log.push("text=" + fs.read_file_string("/data/notes/2026/a.txt").bind(g))
      fs.copy_file("/data/notes/2026/a.txt", "/data/notes/c.txt").bind(g)
      fs.rename("/data/notes/2026", "/data/notes/old").bind(g)
      let top = fs.read_directory("/data/notes").bind(g)
      log.push("top=" + Array::from_fixed_array(top).join(","))
      let all = fs.read_directory("/data", recursive=true).bind(g)
      log.push("all=" + Array::from_fixed_array(all).join(","))
      let info = fs.stat("/data/notes/c.txt").bind(g)
      let dir = fs.stat("/data").bind(g)
      log.push("stat=\{info.kind()} \{info.size()} dir=\{dir.is_directory()}")
      let moved = fs.exists("/data/notes/old/a.txt").bind(g)
      let gone = fs.exists("/data/notes/2026").bind(g)
      log.push("exists=\{moved},\{gone}")
      fs.remove("/data/notes", recursive=true).bind(g)
      fs.remove("/data/nothing", force=true).bind(g)
      log.push(
        "after=" +
        Array::from_fixed_array(fs.read_directory("/data").bind(g)).join(","),
      )
      log
    },
  )
  guard run(fs, program) is Success(log) else { abort("the program failed") }
  assert_eq(log, [
    "config={}", "bytes=3 uint8array=true", "utf8=10", "text=héllo ✓", "top=b.bin,c.txt,old",
    "all=notes,notes/b.bin,notes/c.txt,notes/old,notes/old/a.txt", "stat=File 10 dir=true",
    "exists=true,false", "after=",
  ])
}

///|
fn[R : @FileSystem.HasFileSystem] read_missing() -> @Effect.Effect[
  String,
  @FileSystem.PlatformError,
  R,
] {
  @Effect.gen(g => {
    let fs = @FileSystem.file_system().bind(g)
    fs.read_file_string("/missing.txt").bind(g)
  })
}

///|
test "failures are PlatformErrors, decoded: match on the reason" {
  let fs = @FileSystem.memory()
  guard run(fs, read_missing())
    is Failure(Fail(PlatformError(reason~, operation~, path~, message~))) else {
    abort("expected a typed failure")
  }
  assert_true(reason is NotFound)
  assert_eq(operation, "FileSystem.readFileString")
  assert_eq(path, Some("/missing.txt"))
  assert_true(message.contains("No such file or directory"))
  // A missing parent directory, like on a real file system.
  let write : @Effect.Effect[Unit, @FileSystem.PlatformError, Env] = @Effect.gen(g => {
      let fs = @FileSystem.file_system().bind(g)
      fs.write_file_string("/no/such/dir/a.txt", "x").bind(g)
    },
  )
  assert_true(
    run(fs, write) is Failure(Fail(PlatformError(reason=NotFound, ..))),
  )
  // Recover by reason.
  let or_default : @Effect.Effect[String, @FileSystem.PlatformError, Env] = @Effect.gen(g => {
      read_missing().bind(g) catch {
        @FileSystem.PlatformError(reason=NotFound, ..) => "default"
        other => raise other
      }
    },
  )
  assert_true(run(fs, or_default) is Success("default"))
}

///|
test "a member that returns Effect<_, _, Scope> needs HasScope" {
  let fs = @FileSystem.memory()
  let temp : @Effect.Effect[
    String,
    @FileSystem.PlatformError,
    @Effect.ScopeOnly,
  ] = fs.make_temp_directory_scoped(prefix="t-")
  // The in-memory store leaves temporary files to `makeNoop`: a defect.
  assert_true(temp.scoped().run_sync_exit() is Failure(Die(_)))
}

///|
test "one store: two layers of the same value see the same files" {
  let fs = @FileSystem.memory()
  let write : @Effect.Effect[Unit, @FileSystem.PlatformError, Env] = @Effect.gen(g => {
      let fs = @FileSystem.file_system().bind(g)
      fs.write_file_string("/state.json", "[1]").bind(g)
    },
  )
  let read : @Effect.Effect[String, @FileSystem.PlatformError, Env] = @Effect.gen(g => {
      let fs = @FileSystem.file_system().bind(g)
      fs.read_file_string("/state.json").bind(g)
    },
  )
  assert_true(run(fs, write) is Success(_))
  assert_true(run(fs, read) is Success("[1]"))
  assert_true(run(@FileSystem.memory(), read) is Failure(_))
}

///|
test "generated stream and utimes on the in-memory file system" {
  let fs = @FileSystem.memory(files={ "/blob.txt": "abcdefgh" })
  let program : @Effect.Effect[Array[Int32], @FileSystem.PlatformError, Env] = @Effect.gen(g => {
      let fs = @FileSystem.file_system().bind(g)
      fs.utimes("/blob.txt", 1000.0, 2000.0).bind(g)
      let chunks = fs
        .stream("/blob.txt", offset=1, bytes_to_read=5, chunk_size=2)
        .run_collect()
        .bind(g)
      chunks.map(fn(b) { b.length() })
    },
  )
  assert_true(run(fs, program) is Success([2, 2, 1]))
}

///|
test "generated sink writes streamed chunks into the in-memory file system" {
  let fs = @FileSystem.memory(files={ "/dir/seed": "" })
  let program : @Effect.Effect[String, @FileSystem.PlatformError, Env] = @Effect.gen(g => {
      let fs = @FileSystem.file_system().bind(g)
      let chunks : @Stream.Stream[Bytes, @FileSystem.PlatformError, Env] = @Stream.Stream::from_array([
          b"hello ", b"world",
        ],
      )
      chunks.run(fs.sink("/dir/out.txt")).bind(g)
      fs.read_file_string("/dir/out.txt").bind(g)
    },
  )
  assert_true(run(fs, program) is Success("hello world"))
}

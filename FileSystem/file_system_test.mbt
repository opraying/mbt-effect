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
      log.push("top=" + top.join(","))
      let all = fs.read_directory("/data", recursive=true).bind(g)
      log.push("all=" + all.join(","))
      let info = fs.stat("/data/notes/c.txt").bind(g)
      let dir = fs.stat("/data").bind(g)
      log.push("stat=\{info.kind()} \{info.size()} dir=\{dir.is_directory()}")
      let moved = fs.exists("/data/notes/old/a.txt").bind(g)
      let gone = fs.exists("/data/notes/2026").bind(g)
      log.push("exists=\{moved},\{gone}")
      fs.remove("/data/notes", recursive=true).bind(g)
      fs.remove("/data/nothing", force=true).bind(g)
      log.push("after=" + fs.read_directory("/data").bind(g).join(","))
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
        .stream(
          "/blob.txt",
          offset=@FileSystem.ByteSizeInput::from(1),
          bytes_to_read=@FileSystem.ByteSizeInput::from(5),
          chunk_size=2,
        )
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

///|
extern "js" fn make_strict_fs_spy(
  ok_unit : @ffi.Js,
  ok_empty_arr : @ffi.Js,
  empty_stream : @ffi.Js,
  log : @ffi.Js,
) -> @FileSystem.FileSystem =
  #| (okUnit, okEmptyArr, emptyStream, log) => {
  #|   const checkBool = (method, key, opts) => {
  #|     const v = opts?.[key];
  #|     if (v !== undefined && typeof v !== "boolean") {
  #|       throw new TypeError(`${method}: options.${key} expected boolean|undefined, got ${typeof v} (${String(v)})`);
  #|     }
  #|     log.push(`${method}.${key}=${v === undefined ? "undefined" : String(v)}`);
  #|   };
  #|   return {
  #|     access: (_path, opts) => {
  #|       checkBool("access", "ok", opts);
  #|       checkBool("access", "readable", opts);
  #|       checkBool("access", "writable", opts);
  #|       return okUnit;
  #|     },
  #|     copy: (_from, _to, opts) => {
  #|       checkBool("copy", "overwrite", opts);
  #|       checkBool("copy", "preserveTimestamps", opts);
  #|       return okUnit;
  #|     },
  #|     glob: (_pattern, opts) => {
  #|       const r = opts?.root;
  #|       if (r !== undefined && typeof r !== "string") {
  #|         throw new TypeError(`glob: options.root expected string|undefined, got ${typeof r}`);
  #|       }
  #|       log.push(`glob.root=${r === undefined ? "undefined" : r}`);
  #|       return okEmptyArr;
  #|     },
  #|     makeDirectory: (_path, opts) => {
  #|       checkBool("makeDirectory", "recursive", opts);
  #|       return okUnit;
  #|     },
  #|     readDirectory: (_path, opts) => {
  #|       checkBool("readDirectory", "recursive", opts);
  #|       return okEmptyArr;
  #|     },
  #|     remove: (_path, opts) => {
  #|       checkBool("remove", "recursive", opts);
  #|       checkBool("remove", "force", opts);
  #|       return okUnit;
  #|     },
  #|     watch: (_path, opts) => {
  #|       checkBool("watch", "recursive", opts);
  #|       return emptyStream;
  #|     },
  #|   };
  #| }

///|
extern "js" fn new_js_log() -> @ffi.Js =
  #| () => []

///|
extern "js" fn read_js_log(log : @ffi.Js) -> FixedArray[String] =
  #| (log) => log

///|
test "B2 absent optional Bool flags cross JS boundary as undefined (never -1)" {
  let log = new_js_log()
  let ok_unit = @ffi.ffi_succeed(@ffi.js(()))
  let empty_arr : FixedArray[String] = []
  let ok_empty_arr = @ffi.ffi_succeed(@ffi.js(empty_arr))
  let empty_stream = @ffi.ffi_stream_from_array([])
  let fs = make_strict_fs_spy(ok_unit, ok_empty_arr, empty_stream, log)
  let program : @Effect.Effect[Unit, @FileSystem.PlatformError, Env] = @Effect.gen(g => {
      let fs = @FileSystem.file_system().bind(g)
      // All Bool? flags omitted -> must arrive as JS `undefined`, NEVER `-1`!
      fs.access("/a").bind(g)
      fs.copy("/a", "/b").bind(g)
      let _ = fs.glob(@FileSystem.Input::from_pattern("*.mbt")).bind(g)
      fs.make_directory("/d").bind(g)
      let _ = fs.read_directory("/d").bind(g)
      fs.remove("/d").bind(g)
      let _ = fs.watch("/d").run_collect().bind(g)
      // Explicit true / false flags -> must arrive as strict JS booleans.
      fs.access("/a", ok=true, readable=false, writable=true).bind(g)
      fs.copy("/a", "/b", overwrite=false, preserve_timestamps=true).bind(g)
      let _ = fs
        .glob(@FileSystem.Input::from_pattern("*.mbt"), root="/r")
        .bind(g)
      fs.make_directory("/d", recursive=false).bind(g)
      let _ = fs.read_directory("/d", recursive=true).bind(g)
      fs.remove("/d", recursive=false, force=true).bind(g)
      let _ = fs.watch("/d", recursive=true).run_collect().bind(g)
    },
  )
  assert_true(run(fs, program) is Success(_))
  assert_eq(Array::from_fixed_array(read_js_log(log)), [
    "access.ok=undefined", "access.readable=undefined", "access.writable=undefined",
    "copy.overwrite=undefined", "copy.preserveTimestamps=undefined", "glob.root=undefined",
    "makeDirectory.recursive=undefined", "readDirectory.recursive=undefined", "remove.recursive=undefined",
    "remove.force=undefined", "watch.recursive=undefined", "access.ok=true", "access.readable=false",
    "access.writable=true", "copy.overwrite=false", "copy.preserveTimestamps=true",
    "glob.root=/r", "makeDirectory.recursive=false", "readDirectory.recursive=true",
    "remove.recursive=false", "remove.force=true", "watch.recursive=true",
  ])
}

///|
test "PathFilter and IgnoreFile builders match gitignore and select patterns" {
  let gi = @FileSystem.ignore_file_gitignore(
    "node_modules/\n*.log\n!keep.log\n",
  )
  assert_true(gi.excludes("node_modules", directory=true))
  assert_true(gi.excludes("src/debug.log"))
  assert_false(gi.excludes("keep.log"))
  let sel = @FileSystem.path_filter_select(
    @FileSystem.PathFilterRules::from_patterns(["**/*.mbt", "!**/*_test.mbt"]),
    dot=false,
  )
  assert_false(sel.excludes("src/app.mbt"))
  assert_true(sel.excludes("src/app_test.mbt"))
  let restricted = @FileSystem.Input::from_filter(sel).restrict(
    @FileSystem.Input::from_filter(gi),
  )
  assert_false(restricted.excludes("src/app.mbt"))
  assert_true(restricted.excludes("node_modules/pkg/a.mbt"))
  let empty = @FileSystem.PathFilter::empty()
  assert_false(empty.excludes("anything.txt"))
}

///|
#module("node:fs")
extern "js" fn nfs_mkdtemp_sync(prefix : String) -> String = "mkdtempSync"

///|
#module("node:fs")
extern "js" fn nfs_mkdir_sync(path : String, options : @ffi.Js) -> Unit = "mkdirSync"

///|
#module("node:fs")
extern "js" fn nfs_cp_sync(
  src : String,
  dst : String,
  options : @ffi.Js,
) -> Unit = "cpSync"

///|
#module("node:fs")
extern "js" fn nfs_rm_sync(path : String, options : @ffi.Js) -> Unit = "rmSync"

///|
#module("node:fs")
extern "js" fn nfs_readdir_sync(
  path : String,
  options : @ffi.Js,
) -> FixedArray[String] = "readdirSync"

///|
#module("node:fs")
extern "js" fn nfs_write_file_sync(path : String, data : String) -> Unit = "writeFileSync"

///|
#module("node:fs")
extern "js" fn nfs_access_sync(path : String, mode : Int32) -> Unit = "accessSync"

///|
#module("node:os")
extern "js" fn nos_tmpdir() -> String = "tmpdir"

///|
extern "js" fn make_real_node_fs_sync(
  ok_unit : @ffi.Js,
  succeed_fn : (@ffi.Js) -> @ffi.Js,
  mkdir_fn : (String, @ffi.Js) -> Unit,
  cp_fn : (String, String, @ffi.Js) -> Unit,
  rm_fn : (String, @ffi.Js) -> Unit,
  readdir_fn : (String, @ffi.Js) -> FixedArray[String],
  write_fn : (String, String) -> Unit,
  access_fn : (String, Int32) -> Unit,
) -> @FileSystem.FileSystem =
  #| (okUnit, succeedFn, mkdirFn, cpFn, rmFn, readdirFn, writeFn, accessFn) => ({
  #|   // Mirrors `@effect/platform-node-shared/dist/NodeFileSystem.js` (`options?.flag ?? false`),
  #|   // which passes `-1` straight to `node:fs` and throws `ERR_INVALID_ARG_TYPE` if B2 regresses!
  #|   makeDirectory: (path, options) => {
  #|     mkdirFn(path, { recursive: options?.recursive ?? false, mode: options?.mode });
  #|     return okUnit;
  #|   },
  #|   copy: (fromPath, toPath, options) => {
  #|     cpFn(fromPath, toPath, {
  #|       force: options?.overwrite ?? false,
  #|       preserveTimestamps: options?.preserveTimestamps ?? false,
  #|       recursive: true,
  #|     });
  #|     return okUnit;
  #|   },
  #|   remove: (path, options) => {
  #|     rmFn(path, { recursive: options?.recursive ?? false, force: options?.force ?? false });
  #|     return okUnit;
  #|   },
  #|   readDirectory: (path, options) => {
  #|     const entries = readdirFn(path, { recursive: options?.recursive ?? false }).slice().sort();
  #|     return succeedFn(entries);
  #|   },
  #|   writeFileString: (path, data) => {
  #|     writeFn(path, data);
  #|     return okUnit;
  #|   },
  #|   access: (path, options) => {
  #|     let mode = 0;
  #|     if (options?.readable) mode |= 4;
  #|     if (options?.writable) mode |= 2;
  #|     accessFn(path, mode);
  #|     return okUnit;
  #|   },
  #| })

///|
test "B2 absent optional Bool flags work against real node:fs without ERR_INVALID_ARG_TYPE" {
  let root = nfs_mkdtemp_sync(nos_tmpdir() + "/mbt-effect-b2-")
  let fs = make_real_node_fs_sync(
    @ffi.ffi_succeed(@ffi.js(())),
    @ffi.ffi_succeed,
    nfs_mkdir_sync,
    nfs_cp_sync,
    nfs_rm_sync,
    nfs_readdir_sync,
    nfs_write_file_sync,
    nfs_access_sync,
  )
  let dir_a = root + "/a"
  let dir_b = root + "/b"
  let program : @Effect.Effect[Array[String], @FileSystem.PlatformError, Env] = @Effect.gen(g => {
      let fs = @FileSystem.file_system().bind(g)
      // Omitted `recursive` on `make_directory` (previously passed `-1` -> ERR_INVALID_ARG_TYPE)
      fs.make_directory(dir_a).bind(g)
      fs.make_directory(dir_a + "/nested/deep", recursive=true).bind(g)
      fs.write_file_string(dir_a + "/file.txt", "ok").bind(g)
      // Omitted `ok`/`readable`/`writable` on `access`
      fs.access(dir_a + "/file.txt").bind(g)
      // Omitted `overwrite`/`preserve_timestamps` on `copy` (previously passed `-1` -> ERR_INVALID_ARG_TYPE)
      fs.copy(dir_a, dir_b).bind(g)
      // Omitted `recursive` on `read_directory` (previously passed `-1` -> ERR_INVALID_ARG_TYPE)
      let entries = fs.read_directory(dir_b).bind(g)
      // Omitted `recursive`/`force` on `remove` (previously passed `-1` -> ERR_INVALID_ARG_TYPE)
      fs.remove(dir_b + "/file.txt").bind(g)
      // Clean up entire temp directory
      fs.remove(root, recursive=true, force=true).bind(g)
      entries
    },
  )
  let exit = run(fs, program)
  guard exit is Success(entries) else {
    abort("real node:fs absent-optional test failed")
  }
  assert_eq(entries, ["file.txt", "nested"])
}

///|
test "memory FileSystem supports chmod, recursive copy, and binary seed bytes" {
  let fs = @FileSystem.memory(
    files={ "/src/a.txt": "alpha", "/src/sub/b.txt": "beta" },
    bytes={ "/bin/runner": b"\x7fELF\x02\x01" },
  )
  let program : @Effect.Effect[
    (Int32, Bytes, String),
    @FileSystem.PlatformError,
    Env,
  ] = @Effect.gen(g => {
    let fs = @FileSystem.file_system().bind(g)
    fs.chmod("/bin/runner", 0o755).bind(g)
    let mode = fs.stat("/bin/runner").bind(g).mode()
    let raw = fs.read_file("/bin/runner").bind(g)
    fs.copy("/src", "/dst", overwrite=true).bind(g)
    let copied = fs.read_file_string("/dst/sub/b.txt").bind(g)
    (mode, raw, copied)
  })
  guard run(fs, program) is Success((mode, raw, copied)) else {
    abort("memory chmod/copy/bytes test failed")
  }
  assert_eq(mode, 0o755)
  assert_eq(raw, b"\x7fELF\x02\x01")
  assert_eq(copied, "beta")
  // Missing path chmod produces typed NotFound instead of a defect.
  let bad : @Effect.Effect[Unit, @FileSystem.PlatformError, Env] = @Effect.gen(g => {
    let fs = @FileSystem.file_system().bind(g)
    fs.chmod("/nope", 0o755).bind(g)
  })
  assert_true(run(fs, bad) is Failure(Fail(PlatformError(reason=NotFound, ..))))
}

///|
async test "memory FileSystem emits live WatchEvent streams and supports make_temp_directory + WithScope" {
  let fs = @FileSystem.memory(files={ "/app/seed.mbt": "v0" })
  let mut ready = false
  let program : @Effect.Effect[
    (Bool, Array[(String, String)], String),
    @FileSystem.PlatformError,
    Env,
  ] = @Effect.gen(g => {
    let fs = @FileSystem.file_system().bind(g)
    let tmp = fs.make_temp_directory(prefix="mem-").bind(g)
    // Verify WithScope forwards HasFileSystem cleanly
    let scoped_check : @Effect.Effect[
      Bool,
      @FileSystem.PlatformError,
      @Effect.WithScope[Env],
    ] = @Effect.gen(sg => {
      let sfs = @FileSystem.file_system().bind(sg)
      sfs.exists(tmp).bind(sg)
    })
    let scoped_exists = scoped_check.scoped_with_env().bind(g)
    let watcher : @Effect.Effect[
      Array[@FileSystem.WatchEvent],
      @FileSystem.PlatformError,
      Env,
    ] = fs
      .watch("/app", recursive=true, on_ready=fn() { ready = true })
      .take(3)
      .run_collect()
    let mutator : @Effect.Effect[Unit, @FileSystem.PlatformError, Env] = @Effect.gen(mg => {
        @Effect.sleep(@Effect.Duration::millis(5)).bind(mg)
        fs.write_file_string("/app/new.mbt", "a").bind(mg)
        fs.write_file_string("/app/new.mbt", "b").bind(mg)
        fs.remove("/app/new.mbt").bind(mg)
      },
    )
    let (events, _) = @Effect.all2(watcher, mutator, concurrency=2).bind(g)
    let pairs = events.map(fn(ev) { ("\{ev.event_kind()}", ev.path()) })
    (scoped_exists, pairs, tmp)
  })
  let (scoped_exists, pairs, tmp) = program.provide_layer(env(fs))
    |> @Async.wait
  assert_true(scoped_exists)
  assert_true(ready)
  assert_true(tmp.has_prefix("/tmp/mem-"))
  assert_eq(pairs, [
    ("Create", "/app/new.mbt"),
    ("Update", "/app/new.mbt"),
    ("Remove", "/app/new.mbt"),
  ])
}

///|
async test "FileSystem: read_alloc/read_bytes validation and memory stream large bytes_to_read" {
  let fs = @FileSystem.memory(files={ "/blob.txt": "abcdefgh" })
  let dummy_file : @FileSystem.File = @ffi.ffi_undefined().cast()
  assert_true(
    (
      dummy_file.read_alloc(-1) :
      @Effect.Effect[Bytes?, @FileSystem.PlatformError, @Effect.NoEnv]).run_sync_exit()
    is Failure(Fail(PlatformError(reason=BadArgument, ..))),
  )
  assert_true(
    (
      dummy_file.read_alloc(4, position=-1L) :
      @Effect.Effect[Bytes?, @FileSystem.PlatformError, @Effect.NoEnv]).run_sync_exit()
    is Failure(Fail(PlatformError(reason=BadArgument, ..))),
  )
  assert_true(
    (
      dummy_file.read_bytes(4, position=-1L) :
      @Effect.Effect[Bytes, @FileSystem.PlatformError, @Effect.NoEnv]).run_sync_exit()
    is Failure(Fail(PlatformError(reason=BadArgument, ..))),
  )

  let big_stream : @Effect.Effect[Array[Bytes], @FileSystem.PlatformError, Env] = @Effect.gen(g => {
      let fsys = @FileSystem.file_system().bind(g)
      fsys
      .stream(
        "/blob.txt",
        offset=@FileSystem.ByteSizeInput::from(3),
        bytes_to_read=@FileSystem.ByteSizeInput::from(2147483647),
        chunk_size=16,
      )
      .run_collect()
      .bind(g)
    },
  )
  let chunks = run(fs, big_stream)
  guard chunks is Success([b]) else {
    abort("expected single trailing slice from large bytes_to_read")
  }
  assert_eq(b, b"defgh")
}

///|
test "FileSystem: ByteSize::zero and PlatformError constructors" {
  let zero = @FileSystem.ByteSize::zero()
  assert_true(zero.is_zero())

  let bad = @FileSystem.PlatformError::bad_argument(
    operation="File.read",
    message="negative length",
    path="/tmp/x",
  )
  assert_true(bad.reason() is @FileSystem.BadArgument)
  assert_eq(bad.operation(), "File.read")
  assert_eq(bad.path(), Some("/tmp/x"))
  assert_eq(bad.message(), "negative length")

  let sys = @FileSystem.PlatformError::system_error(
    reason=@FileSystem.NotFound,
    operation="FileSystem.stat",
    message="no such file",
  )
  assert_true(sys.reason() is @FileSystem.NotFound)
  assert_eq(sys.operation(), "FileSystem.stat")
  assert_eq(sys.path(), None)
  assert_eq(sys.message(), "no such file")
}

///|
test "FileSystem: ByteSize::{combine_max, combine_min, reduce_sum}" {
  let a = @FileSystem.ByteSize::from(10)
  let b = @FileSystem.ByteSize::from(25)
  assert_true(a.combine_max(b).equals(b))
  assert_true(a.combine_min(b).equals(a))
  let total = @FileSystem.ByteSize::reduce_sum([a, b])
  assert_true(total.equals(@FileSystem.ByteSize::from(35)))
}

///|
test "FileSystem: DirectoryNotEmpty reason round-trips and fires on non-empty dir remove" {
  assert_eq(@FileSystem.DirectoryNotEmpty.name(), "DirectoryNotEmpty")
  assert_eq(
    @FileSystem.Reason::from_name("DirectoryNotEmpty"),
    @FileSystem.DirectoryNotEmpty,
  )
  let fs = @FileSystem.memory(files={ "/nonempty/child.txt": "hi" })
  let rm_dir : @Effect.Effect[Unit, @FileSystem.PlatformError, Env] = @Effect.gen(g => {
      let fs = @FileSystem.file_system().bind(g)
      fs.remove("/nonempty").bind(g)
    },
  )
  assert_true(
    run(fs, rm_dir)
    is Failure(Fail(PlatformError(reason=DirectoryNotEmpty, ..))),
  )
}

///|
struct StrictSpawnerEnv {
  spawner : @Effect.Provided[@Process.ChildProcessSpawner]
}

///|
impl @Process.HasChildProcessSpawner for StrictSpawnerEnv with fn child_process_spawner_cap(
  self,
) {
  self.spawner
}

///|
extern "js" fn make_strict_spawner_spy(
  ok_str : @ffi.Js,
  ok_lines : @ffi.Js,
  empty_stream : @ffi.Js,
  log : @ffi.Js,
) -> @Process.ChildProcessSpawner =
  #| (okStr, okLines, emptyStream, log) => {
  #|   const check = (method, opts) => {
  #|     if (!opts || typeof opts !== "object") {
  #|       throw new TypeError(`${method}: expected options object`);
  #|     }
  #|     const v = opts.includeStderr;
  #|     if (v !== undefined && typeof v !== "boolean") {
  #|       throw new TypeError(`${method}: options.includeStderr expected boolean|undefined, got ${typeof v} (${String(v)})`);
  #|     }
  #|     log.push(`${method}.includeStderr=${v === undefined ? "undefined" : String(v)}`);
  #|   };
  #|   return {
  #|     streamString: (_cmd, opts) => {
  #|       check("streamString", opts);
  #|       return emptyStream;
  #|     },
  #|     streamLines: (_cmd, opts) => {
  #|       check("streamLines", opts);
  #|       return emptyStream;
  #|     },
  #|     lines: (_cmd, opts) => {
  #|       check("lines", opts);
  #|       return okLines;
  #|     },
  #|     string: (_cmd, opts) => {
  #|       check("string", opts);
  #|       return okStr;
  #|     },
  #|   };
  #| }

///|
extern "js" fn new_spawner_log() -> @ffi.Js =
  #| () => []

///|
extern "js" fn read_spawner_log(log : @ffi.Js) -> FixedArray[String] =
  #| (log) => log

///|
test "B2 ChildProcessSpawner absent optional include_stderr crosses as undefined (never -1)" {
  let log = new_spawner_log()
  let ok_str = @ffi.ffi_succeed(@ffi.js("ok"))
  let empty_lines : FixedArray[String] = []
  let ok_lines = @ffi.ffi_succeed(@ffi.js(empty_lines))
  let empty_stream = @ffi.ffi_stream_from_array([])
  let spawner = make_strict_spawner_spy(ok_str, ok_lines, empty_stream, log)
  let layer = @Process.spawner_layer(spawner).prove(fn(spawner) {
    StrictSpawnerEnv::{ spawner, }
  })
  let cmd = @Process.Command::make("echo", args=["hi"])
  let program : @Effect.Effect[
    Unit,
    @FileSystem.PlatformError,
    StrictSpawnerEnv,
  ] = @Effect.gen(g => {
    let s = @Process.child_process_spawner().bind(g)
    // Omitted `include_stderr` -> must arrive as JS `undefined`, NEVER `-1`!
    let _ = s.stream_string(cmd).run_collect().bind(g)
    let _ = s.stream_lines(cmd).run_collect().bind(g)
    let _ = s.lines(cmd).bind(g)
    let _ = s.string(cmd).bind(g)
    // Explicit `include_stderr=false`
    let _ = s.stream_string(cmd, include_stderr=false).run_collect().bind(g)
    let _ = s.stream_lines(cmd, include_stderr=false).run_collect().bind(g)
    let _ = s.lines(cmd, include_stderr=false).bind(g)
    let _ = s.string(cmd, include_stderr=false).bind(g)
    // Explicit `include_stderr=true`
    let _ = s.stream_string(cmd, include_stderr=true).run_collect().bind(g)
    let _ = s.stream_lines(cmd, include_stderr=true).run_collect().bind(g)
    let _ = s.lines(cmd, include_stderr=true).bind(g)
    let _ = s.string(cmd, include_stderr=true).bind(g)
  })
  assert_true(program.provide_layer(layer).run_sync_exit() is Success(_))
  assert_eq(Array::from_fixed_array(read_spawner_log(log)), [
    "streamString.includeStderr=undefined", "streamLines.includeStderr=undefined",
    "lines.includeStderr=undefined", "string.includeStderr=undefined", "streamString.includeStderr=false",
    "streamLines.includeStderr=false", "lines.includeStderr=false", "string.includeStderr=false",
    "streamString.includeStderr=true", "streamLines.includeStderr=true", "lines.includeStderr=true",
    "string.includeStderr=true",
  ])
}

///|
async test "ChildProcessSpawner absent vs explicit include_stderr runtime behavior" {
  let spawner = @Process.mock_spawner(fn(_) {
    Ok({ pid: 7, exit_code: 0, stdout: "out1\n", stderr: "err1\n", })
  })
  let layer = @Process.spawner_layer(spawner).prove(fn(spawner) {
    StrictSpawnerEnv::{ spawner, }
  })
  let cmd = @Process.Command::make("tool")
  let program : @Effect.Effect[
    Array[String],
    @FileSystem.PlatformError,
    StrictSpawnerEnv,
  ] = @Effect.gen(g => {
    let s = @Process.child_process_spawner().bind(g)
    let omitted_str = s.string(cmd).bind(g)
    let false_str = s.string(cmd, include_stderr=false).bind(g)
    let true_str = s.string(cmd, include_stderr=true).bind(g)
    let omitted_lines = Array::from_fixed_array(s.lines(cmd).bind(g)).join("|")
    let true_lines = Array::from_fixed_array(
      s.lines(cmd, include_stderr=true).bind(g),
    ).join("|")
    let omitted_stream = s.stream_string(cmd).run_collect().bind(g).join("")
    [
      omitted_str, false_str, true_str, omitted_lines, true_lines, omitted_stream,
    ]
  })
  assert_eq(program.provide_layer(layer) |> @Async.wait, [
    "out1\n", "out1\n", "out1\nerr1\n", "out1", "out1|err1", "out1\n",
  ])
}

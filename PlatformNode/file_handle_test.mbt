///|
struct FileHandleReport {
  is_file : Bool
  size_initial : Double
  written : Int32
  pos0 : Int64
  chunk1 : Bytes?
  pos7 : Int64
  chunk2 : Bytes
  eof_alloc : Bytes?
  eof_bytes : Bytes
  pos_read_alloc : Bytes?
  pos_read_bytes : Bytes
  pos_unchanged : Int64
  step_read1 : Bytes
  step_read2 : Bytes
  neg_seek_bad_arg : Bool
  neg_alloc_bad_arg : Bool
  neg_bytes_bad_arg : Bool
  neg_size_alloc_bad_arg : Bool
  neg_size_bytes_bad_arg : Bool
  neg_trunc_bad_arg : Bool
  size_after_trunc5 : Double
  after_trunc5 : Bytes
  size_after_trunc0 : Double
  tmp_still_exists : Bool
}

///|
async test "PlatformNode: File handle write, sync, stat, seek, read_alloc, read_bytes, truncate, and BadArgument" {
  let program : @Effect.Effect[
    FileHandleReport,
    @FileSystem.PlatformError,
    @Effect.Provided[@FileSystem.FileSystem],
  ] = @Effect.gen(g => {
    let fs = @FileSystem.file_system().bind(g)
    let mut created_tmp = ""
    let scoped_work : @Effect.Effect[
      FileHandleReport,
      @FileSystem.PlatformError,
      @Effect.ScopeOnly,
    ] = @Effect.gen(sg => {
      let tmp_dir = fs
        .make_temp_directory_scoped(prefix="mbt-file-handle-")
        .bind(sg)
      created_tmp = tmp_dir
      let file_path = tmp_dir + "/sample.bin"
      let file = fs.open_(file_path, flag=@FileSystem.OpenFlag::WPlus).bind(sg)

      // Write data via both write_all and write, then sync and stat.
      file.write_all(b"Hello, ").bind(sg)
      let written = file.write(b"World!").bind(sg)
      file.sync().bind(sg)
      let info = file.stat().bind(sg)

      // Seek to start and read via read_alloc + relative seek + read_bytes.
      let pos0 = file.seek(0L, @FileSystem.SeekMode::Start).bind(sg)
      let chunk1 = file.read_alloc(5).bind(sg)
      let pos7 = file.seek(2L, @FileSystem.SeekMode::Current).bind(sg)
      let chunk2 = file.read_bytes(6).bind(sg)

      // EOF returns None for read_alloc and empty Bytes for read_bytes.
      let eof_alloc = file.read_alloc(4).bind(sg)
      let eof_bytes = file.read_bytes(4).bind(sg)

      // Positional reads do not move the cursor.
      let pos_read_alloc = file.read_alloc(5, position=7L).bind(sg)
      let pos_read_bytes = file.read_bytes(5, position=0L).bind(sg)
      let pos_unchanged = file.seek(0L, @FileSystem.SeekMode::Current).bind(sg)

      // Executing the same read_bytes Effect twice allocates a fresh Uint8Array
      // each time so earlier immutable Bytes values are never overwritten.
      ignore(file.seek(0L, @FileSystem.SeekMode::Start).bind(sg))
      let step_read_eff : @Effect.Effect[
        Bytes,
        @FileSystem.PlatformError,
        @Effect.ScopeOnly,
      ] = file.read_bytes(5)
      let step_read1 = step_read_eff.bind(sg)
      let step_read2 = step_read_eff.bind(sg)

      // Negative seek, negative positional reads, negative sizes, and negative truncate fail with BadArgument.
      let neg_seek_exit : @Effect.Exit[Int64, @FileSystem.PlatformError] = file
        .seek(-1L, @FileSystem.SeekMode::Start)
        .exit()
        .bind(sg)
      let neg_alloc_exit : @Effect.Exit[Bytes?, @FileSystem.PlatformError] = file
        .read_alloc(4, position=-1L)
        .exit()
        .bind(sg)
      let neg_bytes_exit : @Effect.Exit[Bytes, @FileSystem.PlatformError] = file
        .read_bytes(4, position=-1L)
        .exit()
        .bind(sg)
      let neg_size_alloc_exit : @Effect.Exit[Bytes?, @FileSystem.PlatformError] = file
        .read_alloc(-1)
        .exit()
        .bind(sg)
      let neg_size_bytes_exit : @Effect.Exit[Bytes, @FileSystem.PlatformError] = file
        .read_bytes(-1)
        .exit()
        .bind(sg)
      let neg_trunc_exit : @Effect.Exit[Unit, @FileSystem.PlatformError] = file
        .truncate(length=-1L)
        .exit()
        .bind(sg)

      // Truncate to 5 bytes, verify content, then truncate to 0 bytes.
      file.truncate(length=5L).bind(sg)
      let size_after_trunc5 = file.stat().bind(sg).size()
      ignore(file.seek(0L, @FileSystem.SeekMode::Start).bind(sg))
      let after_trunc5 = file.read_bytes(16).bind(sg)
      file.truncate().bind(sg)
      let size_after_trunc0 = file.stat().bind(sg).size()

      {
        is_file: info.is_file(),
        size_initial: info.size(),
        written,
        pos0,
        chunk1,
        pos7,
        chunk2,
        eof_alloc,
        eof_bytes,
        pos_read_alloc,
        pos_read_bytes,
        pos_unchanged,
        step_read1,
        step_read2,
        neg_seek_bad_arg: neg_seek_exit
        is Failure(Fail(@FileSystem.PlatformError(reason=BadArgument, ..))),
        neg_alloc_bad_arg: neg_alloc_exit
        is Failure(Fail(@FileSystem.PlatformError(reason=BadArgument, ..))),
        neg_bytes_bad_arg: neg_bytes_exit
        is Failure(Fail(@FileSystem.PlatformError(reason=BadArgument, ..))),
        neg_size_alloc_bad_arg: neg_size_alloc_exit
        is Failure(Fail(@FileSystem.PlatformError(reason=BadArgument, ..))),
        neg_size_bytes_bad_arg: neg_size_bytes_exit
        is Failure(Fail(@FileSystem.PlatformError(reason=BadArgument, ..))),
        neg_trunc_bad_arg: neg_trunc_exit
        is Failure(Fail(@FileSystem.PlatformError(reason=BadArgument, ..))),
        size_after_trunc5,
        after_trunc5,
        size_after_trunc0,
        tmp_still_exists: false,
      }
    })
    let report = scoped_work.scoped().bind(g)
    let tmp_still_exists = fs.exists(created_tmp).bind(g)
    { ..report, tmp_still_exists, }
  })
  let r = program.provide_layer(@PlatformNode.file_system_layer())
    |> @Async.wait
  assert_true(r.is_file)
  assert_eq(r.size_initial, 13.0)
  assert_eq(r.written, 6)
  assert_eq(r.pos0, 0L)
  assert_eq(r.chunk1, Some(b"Hello"))
  assert_eq(r.pos7, 7L)
  assert_eq(r.chunk2, b"World!")
  assert_eq(r.eof_alloc, None)
  assert_eq(r.eof_bytes, b"")
  assert_eq(r.pos_read_alloc, Some(b"World"))
  assert_eq(r.pos_read_bytes, b"Hello")
  assert_eq(r.pos_unchanged, 13L)
  assert_eq(r.step_read1, b"Hello")
  assert_eq(r.step_read2, b", Wor")
  assert_true(r.neg_seek_bad_arg)
  assert_true(r.neg_alloc_bad_arg)
  assert_true(r.neg_bytes_bad_arg)
  assert_true(r.neg_size_alloc_bad_arg)
  assert_true(r.neg_size_bytes_bad_arg)
  assert_true(r.neg_trunc_bad_arg)
  assert_eq(r.size_after_trunc5, 5.0)
  assert_eq(r.after_trunc5, b"Hello")
  assert_eq(r.size_after_trunc0, 0.0)
  assert_false(r.tmp_still_exists)
}

///|
async test "PlatformNode: read_directory_entries exposes DirectoryEntry accessors and SeekMode helpers" {
  assert_eq(@FileSystem.SeekMode::Start.to_string(), "start")
  assert_eq(@FileSystem.SeekMode::Current.to_string(), "current")
  assert_eq(
    @FileSystem.SeekMode::from_string("start"),
    Some(@FileSystem.SeekMode::Start),
  )
  assert_eq(
    @FileSystem.SeekMode::from_string("current"),
    Some(@FileSystem.SeekMode::Current),
  )
  assert_eq(@FileSystem.SeekMode::from_string("end"), None)

  let program : @Effect.Effect[
    Array[(String, @FileSystem.Type, Bool, Bool, Bool)],
    @FileSystem.PlatformError,
    @Effect.Provided[@FileSystem.FileSystem],
  ] = @Effect.gen(g => {
    let fs = @FileSystem.file_system().bind(g)
    let scoped_work : @Effect.Effect[
      Array[(String, @FileSystem.Type, Bool, Bool, Bool)],
      @FileSystem.PlatformError,
      @Effect.ScopeOnly,
    ] = @Effect.gen(sg => {
      let tmp_dir = fs
        .make_temp_directory_scoped(prefix="mbt-dir-entries-")
        .bind(sg)
      let file_path = tmp_dir + "/a.txt"
      let sub_dir = tmp_dir + "/sub"
      let link_path = tmp_dir + "/link.txt"
      fs.write_file_string(file_path, "hi").bind(sg)
      fs.make_directory(sub_dir).bind(sg)
      fs.symlink(file_path, link_path).bind(sg)
      let entries = fs.read_directory_entries(tmp_dir).bind(sg)
      entries.map(fn(e) {
        (e.name(), e.kind(), e.is_file(), e.is_directory(), e.is_symlink())
      })
    })
    scoped_work.scoped().bind(g)
  })
  let rows = program.provide_layer(@PlatformNode.file_system_layer())
    |> @Async.wait
  assert_eq(rows.length(), 3)
  let mut saw_file = false
  let mut saw_dir = false
  let mut saw_link = false
  for row in rows {
    let (name, kind, is_file, is_dir, is_link) = row
    if name == "a.txt" {
      assert_true(kind == @FileSystem.Type::File)
      assert_eq(kind.to_string(), "File")
      assert_true(is_file)
      assert_false(is_dir)
      assert_false(is_link)
      saw_file = true
    } else if name == "sub" {
      assert_true(kind == @FileSystem.Type::Directory)
      assert_eq(kind.to_string(), "Directory")
      assert_false(is_file)
      assert_true(is_dir)
      assert_false(is_link)
      saw_dir = true
    } else if name == "link.txt" {
      assert_true(kind == @FileSystem.Type::SymbolicLink)
      assert_eq(kind.to_string(), "SymbolicLink")
      assert_false(is_file)
      assert_false(is_dir)
      assert_true(is_link)
      saw_link = true
    }
  }
  assert_true(saw_file)
  assert_true(saw_dir)
  assert_true(saw_link)
}

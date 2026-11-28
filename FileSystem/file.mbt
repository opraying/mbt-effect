// ---- DirectoryEntry --------------------------------------------------------------

///|
/// Bare entry name returned by `FileSystem::read_directory_entries`.
///
/// - **Upstream**: `effect/FileSystem.DirectoryEntry.name`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FileSystem#DirectoryEntry
pub fn DirectoryEntry::name(self : DirectoryEntry) -> String {
  ffi_dir_entry_name(self)
}

///|
/// Entry type (`Type::File`, `Type::Directory`, `Type::SymbolicLink`,
/// `Type::BlockDevice`, `Type::CharacterDevice`, `Type::FIFO`, `Type::Socket`,
/// or `Type::Unknown`).
///
/// - **Upstream**: `effect/FileSystem.DirectoryEntry.type`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FileSystem#DirectoryEntry
pub fn DirectoryEntry::kind(self : DirectoryEntry) -> Type {
  Type::from_string(ffi_dir_entry_type(self)).unwrap_or(Type::Unknown)
}

///|
/// Alias for `DirectoryEntry::kind`, matching `FileInfo::type_` (`entry.type`).
///
/// - **Upstream**: `effect/FileSystem.DirectoryEntry.type`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FileSystem#DirectoryEntry
pub fn DirectoryEntry::type_(self : DirectoryEntry) -> Type {
  self.kind()
}

///|
/// Whether this directory entry is a regular file (`kind() is Type::File`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/FileSystem`.
pub fn DirectoryEntry::is_file(self : DirectoryEntry) -> Bool {
  self.kind() is Type::File
}

///|
/// Whether this directory entry is a directory (`kind() is Type::Directory`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/FileSystem`.
pub fn DirectoryEntry::is_directory(self : DirectoryEntry) -> Bool {
  self.kind() is Type::Directory
}

///|
/// Whether this directory entry is a symbolic link (`kind() is Type::SymbolicLink`).
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/FileSystem`.
pub fn DirectoryEntry::is_symlink(self : DirectoryEntry) -> Bool {
  self.kind() is Type::SymbolicLink
}

// ---- SeekMode --------------------------------------------------------------------

///|
/// Reference point for `File::seek` (`"start"` or `"current"`).
///
/// - **Extension**: MoonBit curated enum for `effect/FileSystem.SeekMode` in `opraying/effect/FileSystem`.
#derive(Eq, Debug)
pub(all) enum SeekMode {
  Start
  Current
}

///|
pub extend SeekMode with Eq::{equal, not_equal}

///|
pub extend SeekMode with Debug::{to_repr}

///|
pub impl Show for SeekMode with fn output(self, logger) {
  let s = match self {
    Start => "start"
    Current => "current"
  }
  logger.write_string(s)
}

///|
pub extend SeekMode with Show::{to_string, output}

///|
/// Parse a `SeekMode` string (`"start"` or `"current"`).
///
/// - **Extension**: MoonBit curated enum helper in `opraying/effect/FileSystem`.
pub fn SeekMode::from_string(s : String) -> SeekMode? {
  match s {
    "start" => Some(Start)
    "current" => Some(Current)
    _ => None
  }
}

// ---- File ------------------------------------------------------------------------

///|
/// Get metadata (`FileInfo`) about this open file handle.
///
/// - **Upstream**: `effect/FileSystem.File.stat`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FileSystem#File
pub fn[R] File::stat(self : File) -> @Effect.Effect[FileInfo, PlatformError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(ffi_file_stat(self)),
    PlatformError::from_raw,
  )
}

///|
/// Flush buffered file data and metadata to disk (`fsync`).
///
/// - **Upstream**: `effect/FileSystem.File.sync`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FileSystem#File
pub fn[R] File::sync(self : File) -> @Effect.Effect[Unit, PlatformError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(ffi_file_sync(self)),
    PlatformError::from_raw,
  )
}

///|
/// Move the file cursor by `offset` bytes relative to `from` (`Start` or `Current`),
/// returning the resulting byte position from the start of the file.
///
/// Seeking before byte `0` fails with `PlatformError(reason=BadArgument, ..)`
/// and leaves the cursor unchanged.
///
/// - **Upstream**: `effect/FileSystem.File.seek`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FileSystem#File
pub fn[R] File::seek(
  self : File,
  offset : Int64,
  from : SeekMode,
) -> @Effect.Effect[Int64, PlatformError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      ffi_file_seek(self, @ffi.ffi_i64_out(offset), from.to_string()),
    ),
    PlatformError::from_raw,
  )
}

///|
/// Read up to `size` bytes into a newly allocated buffer, returning `None` at EOF.
///
/// When `position` is provided, reads from that byte offset without moving the
/// file cursor; negative offsets fail with `PlatformError(reason=BadArgument, ..)`.
///
/// - **Upstream**: `effect/FileSystem.File.readAlloc`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FileSystem#File
pub fn[R] File::read_alloc(
  self : File,
  size : Int32,
  position? : Int64,
) -> @Effect.Effect[Bytes?, PlatformError, R] {
  if size < 0 {
    return @Effect.fail(
      PlatformError(
        reason=BadArgument,
        operation="FileSystem.readAlloc",
        path=None,
        message="Negative read size: \{size}",
      ),
    )
  }
  let pos_js = match position {
    Some(p) =>
      if p < 0L || p > 9007199254740991L {
        return @Effect.fail(
          PlatformError(
            reason=BadArgument,
            operation="FileSystem.readAlloc",
            path=None,
            message="Invalid file position: \{p}",
          ),
        )
      } else {
        @ffi.ffi_i64_out(p)
      }
    None => @ffi.ffi_undefined()
  }
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(ffi_file_read_alloc(self, size, pos_js), fn(opt) {
        let res : Bytes? = if @ffi.ffi_option_is_some(opt) {
          Some(@ffi.ffi_option_value(opt).cast())
        } else {
          None
        }
        @ffi.js(res)
      }),
    ),
    PlatformError::from_raw,
  )
}

///|
/// Read up to `size` bytes from the open file into a fresh immutable `Bytes`,
/// returning an empty `Bytes` (`b""`) at EOF.
///
/// Fails with `PlatformError(reason=BadArgument, ..)` when `size < 0` or when
/// `position` is negative (matching `File::read_alloc`). Allocates a fresh JS
/// `Uint8Array` per execution inside `Effect.suspend` and slices to the exact
/// byte count read so MoonBit `Bytes` values are never mutated. When `position`
/// is provided, reads from that byte offset without moving the file cursor.
///
/// - **Upstream**: `effect/FileSystem.File.read`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FileSystem#File
pub fn[R] File::read_bytes(
  self : File,
  size : Int32,
  position? : Int64,
) -> @Effect.Effect[Bytes, PlatformError, R] {
  if size < 0 {
    return @Effect.fail(
      PlatformError(
        reason=BadArgument,
        operation="FileSystem.read",
        path=None,
        message="size must be a non-negative integer",
      ),
    )
  }
  let pos_js = match position {
    Some(p) =>
      if p < 0L || p > 9007199254740991L {
        return @Effect.fail(
          PlatformError(
            reason=BadArgument,
            operation="FileSystem.read",
            path=None,
            message="Invalid file position: \{p}",
          ),
        )
      } else {
        @ffi.ffi_i64_out(p)
      }
    None => @ffi.ffi_undefined()
  }
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_suspend(fn() {
        let buf = ffi_alloc_uint8_array(size)
        @ffi.ffi_map(ffi_file_read(self, buf, pos_js), fn(n_js) {
          let n = @ffi.ffi_to_int32(n_js)
          ffi_uint8_array_slice(buf, n)
        })
      }),
    ),
    PlatformError::from_raw,
  )
}

///|
/// Truncate the open file to `length` bytes (or `0` bytes when `length` is omitted).
///
/// `length` accepts 64-bit byte lengths up to `Number.MAX_SAFE_INTEGER`
/// (`9_007_199_254_740_991L`); negative or out-of-safe-range values fail with
/// `PlatformError(reason=BadArgument, ..)`.
///
/// - **Upstream**: `effect/FileSystem.File.truncate`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FileSystem#File
pub fn[R] File::truncate(
  self : File,
  length? : Int64,
) -> @Effect.Effect[Unit, PlatformError, R] {
  match length {
    Some(n) if n < 0L || n > 9007199254740991L =>
      @Effect.fail(
        PlatformError(
          reason=BadArgument,
          operation="FileSystem.truncate",
          path=None,
          message="length must be between 0 and 9007199254740991 (Number.MAX_SAFE_INTEGER)",
        ),
      )
    _ => {
      let len_js = match length {
        Some(n) => @ffi.ffi_i64_out(n)
        None => @ffi.ffi_undefined()
      }
      @Effect.Effect::decode_error_raw(
        @Effect.unsafe_from_js(ffi_file_truncate(self, len_js)),
        PlatformError::from_raw,
      )
    }
  }
}

///|
/// Write `data` to the open file at the current cursor position, returning the
/// number of bytes written.
///
/// - **Upstream**: `effect/FileSystem.File.write`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FileSystem#File
pub fn[R] File::write(
  self : File,
  data : Bytes,
) -> @Effect.Effect[Int32, PlatformError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(ffi_file_write(self, data), fn(n) {
        @ffi.js(@ffi.ffi_to_int32(n))
      }),
    ),
    PlatformError::from_raw,
  )
}

///|
/// Write all bytes of `data` to the open file at the current cursor position,
/// looping until the full buffer is written.
///
/// - **Upstream**: `effect/FileSystem.File.writeAll`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FileSystem#File
pub fn[R] File::write_all(
  self : File,
  data : Bytes,
) -> @Effect.Effect[Unit, PlatformError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(ffi_file_write_all(self, data)),
    PlatformError::from_raw,
  )
}

///|
/// Zero-copy slice counterpart of `File::write`: passes a `Uint8Array.subarray`
/// view of `data` directly to `file.write` without copying.
///
/// - **Extension**: Zero-copy `BytesView` writer for `effect/FileSystem.File.write`.
pub fn[R] File::write_view(
  self : File,
  data : BytesView,
) -> @Effect.Effect[Int32, PlatformError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      @ffi.ffi_map(
        ffi_file_write_slice(
          self,
          data.data(),
          data.start_offset(),
          data.length(),
        ),
        fn(n) { @ffi.js(@ffi.ffi_to_int32(n)) },
      ),
    ),
    PlatformError::from_raw,
  )
}

///|
/// Zero-copy slice counterpart of `File::write_all`: passes a `Uint8Array.subarray`
/// view of `data` directly to `file.writeAll` without copying.
///
/// - **Extension**: Zero-copy `BytesView` writer for `effect/FileSystem.File.writeAll`.
pub fn[R] File::write_all_view(
  self : File,
  data : BytesView,
) -> @Effect.Effect[Unit, PlatformError, R] {
  @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(
      ffi_file_write_all_slice(
        self,
        data.data(),
        data.start_offset(),
        data.length(),
      ),
    ),
    PlatformError::from_raw,
  )
}

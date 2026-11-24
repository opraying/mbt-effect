///|
#module("effect/FileSystem")
extern "js" fn ffi_make_noop(handlers : @ffi.Js) -> @ffi.Js = "makeNoop"

///|
#module("effect/ByteSize")
extern "js" fn ffi_byte_size(bytes : Int32) -> @ffi.Js = "bytes"

///|
#module("effect/Option")
extern "js" fn ffi_none() -> @ffi.Js = "none"

///|
extern "js" fn ffi_info(
  kind : String,
  size : @ffi.Js,
  mode : Int32,
  none : @ffi.Js,
) -> @ffi.Js =
  #| (type, size, mode, none) => ({ type, size, mtime: none, atime: none, birthtime: none, dev: 0n, ino: none, mode, nlink: none, uid: none, gid: none, rdev: none, blksize: none, blocks: none })

///|
extern "js" fn ffi_handlers(
  access : (String) -> @ffi.Js,
  exists : (String) -> @ffi.Js,
  read_file : (String) -> @ffi.Js,
  read_file_string : (String) -> @ffi.Js,
  write_file : (String, Bytes) -> @ffi.Js,
  write_file_string : (String, String) -> @ffi.Js,
  make_directory : (String, Bool) -> @ffi.Js,
  read_directory : (String, Bool) -> @ffi.Js,
  remove : (String, Bool, Bool) -> @ffi.Js,
  rename : (String, String) -> @ffi.Js,
  copy_file : (String, String) -> @ffi.Js,
  copy : (String, String, Bool) -> @ffi.Js,
  chmod : (String, Int32) -> @ffi.Js,
  stat : (String) -> @ffi.Js,
  stream : (String, Int32, Int32, Int32) -> @ffi.Js,
  sink : (String) -> @ffi.Js,
  utimes : (String) -> @ffi.Js,
) -> @ffi.Js =
  #| (access, exists, readFile, readFileString, writeFile, writeFileString, makeDirectory, readDirectory, remove, rename, copyFile, copy, chmod, stat, stream, sink, utimes) => ({
  #|   access: (path) => access(path),
  #|   exists: (path) => exists(path),
  #|   readFile: (path) => readFile(path),
  #|   readFileString: (path) => readFileString(path),
  #|   writeFile: (path, data) => writeFile(path, data),
  #|   writeFileString: (path, data) => writeFileString(path, data),
  #|   makeDirectory: (path, options) => makeDirectory(path, options?.recursive === true),
  #|   readDirectory: (path, options) => readDirectory(path, options?.recursive === true),
  #|   remove: (path, options) => remove(path, options?.recursive === true, options?.force === true),
  #|   rename: (oldPath, newPath) => rename(oldPath, newPath),
  #|   copyFile: (fromPath, toPath) => copyFile(fromPath, toPath),
  #|   copy: (fromPath, toPath, options) => copy(fromPath, toPath, options?.overwrite === true),
  #|   chmod: (path, mode) => chmod(path, mode),
  #|   stat: (path) => stat(path),
  #|   lstat: (path) => stat(path),
  #|   stream: (path, options) => stream(path, Number(options?.offset ?? 0) | 0, Number(options?.bytesToRead ?? -1) | 0, Number(options?.chunkSize ?? 65536) | 0),
  #|   sink: (path) => sink(path),
  #|   utimes: (path) => utimes(path),
  #| })

///|
priv struct Memory {
  files : Map[String, Bytes]
  dirs : Map[String, Unit]
  modes : Map[String, Int32]
}

///|
/// "/a/b/" -> "/a/b"; "" -> "/".
fn normalize(path : String) -> String {
  let mut end = path.length()
  while end > 1 && path.code_unit_at(end - 1) == '/' {
    end -= 1
  }
  if end == 0 {
    "/"
  } else {
    path.unsafe_substring(start=0, end~)
  }
}

///|
fn parent(path : String) -> String {
  let mut i = path.length() - 1
  while i > 0 && path.code_unit_at(i) != '/' {
    i -= 1
  }
  if i <= 0 {
    "/"
  } else {
    path.unsafe_substring(start=0, end=i)
  }
}

///|
fn under(dir : String) -> String {
  if dir == "/" {
    "/"
  } else {
    dir + "/"
  }
}

///|
fn done() -> @ffi.Js {
  @ffi.ffi_succeed(@ffi.js(()))
}

///|
fn Memory::put(
  self : Memory,
  operation : String,
  path : String,
  data : Bytes,
) -> @ffi.Js {
  if self.dirs.contains(path) {
    failure(BadResource, operation, path, "Is a directory")
  } else if !self.dirs.contains(parent(path)) {
    failure(NotFound, operation, path, "No such file or directory")
  } else {
    self.files[path] = data
    done()
  }
}

///|
fn Memory::take(
  self : Memory,
  operation : String,
  path : String,
) -> Result[Bytes, @ffi.Js] {
  match self.files.get(path) {
    Some(data) => Ok(data)
    None =>
      if self.dirs.contains(path) {
        Err(failure(BadResource, operation, path, "Is a directory"))
      } else {
        Err(failure(NotFound, operation, path, "No such file or directory"))
      }
  }
}

///|
/// Every file and directory below `dir`.
fn Memory::below(self : Memory, dir : String) -> Array[String] {
  let prefix = under(dir)
  let out = []
  for path, _ in self.files {
    if path.has_prefix(prefix) {
      out.push(path)
    }
  }
  for path, _ in self.dirs {
    if path != dir && path.has_prefix(prefix) {
      out.push(path)
    }
  }
  // Code-unit order (the order of String::compare is by length first).
  out.sort_by(by_code_units)
  out
}

///|
fn by_code_units(a : String, b : String) -> Int32 {
  let n = if a.length() < b.length() { a.length() } else { b.length() }
  for i in 0..<n {
    let d = a.code_unit_at(i).to_int() - b.code_unit_at(i).to_int()
    if d != 0 {
      return d
    }
  }
  a.length() - b.length()
}

///|
/// A FileSystem that lives in memory: for tests, and for hosts without one.
/// `files` are its first files (their directories are made too).
///
/// It is one store: every layer made from this value sees the same files.
/// It fails like a real one, with real `PlatformError`s (a missing parent
/// directory is `NotFound`), so code tested on it meets the same failures.
/// Not implemented: links, permissions, temporary files, `open`, streams
/// (those are the defaults of `FileSystem.makeNoop`: they die).
///
/// - **Upstream**: `effect/FileSystem.makeNoop`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/FileSystem#makeNoop
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/FileSystem.ts#L712
pub fn memory(
  files~ : Map[String, String] = {},
  bytes~ : Map[String, Bytes] = {},
) -> FileSystem {
  let m : Memory = { files: {}, dirs: { "/": () }, modes: {} }
  let seed = fn(raw_path : String, data : Bytes) {
    let path = normalize(raw_path)
    let mut dir = parent(path)
    while !m.dirs.contains(dir) {
      m.dirs[dir] = ()
      dir = parent(dir)
    }
    m.files[path] = data
  }
  for path, text in files {
    seed(path, @utf8.encode(text))
  }
  for path, data in bytes {
    seed(path, data)
  }
  let lazy_ = fn(run : () -> @ffi.Js) -> @ffi.Js { @ffi.ffi_suspend(run) }
  let known = fn(path : String) {
    m.files.contains(path) || m.dirs.contains(path)
  }
  ffi_make_noop(
    ffi_handlers(
      fn(path) {
        lazy_(fn() {
          let path = normalize(path)
          if known(path) {
            done()
          } else {
            failure(NotFound, "access", path, "No such file or directory")
          }
        })
      },
      fn(path) {
        lazy_(fn() { @ffi.ffi_succeed(@ffi.js(known(normalize(path)))) })
      },
      fn(path) {
        lazy_(fn() {
          match m.take("readFile", normalize(path)) {
            Ok(data) => @ffi.ffi_succeed(@ffi.js(data))
            Err(e) => e
          }
        })
      },
      fn(path) {
        lazy_(fn() {
          let path = normalize(path)
          match m.take("readFileString", path) {
            Ok(data) => {
              let text = @utf8.decode(data) catch {
                _ =>
                  return failure(
                    InvalidData,
                    "readFileString",
                    path,
                    "Not valid UTF-8",
                  )
              }
              @ffi.ffi_succeed(@ffi.js(text))
            }
            Err(e) => e
          }
        })
      },
      fn(path, data) {
        lazy_(fn() { m.put("writeFile", normalize(path), data) })
      },
      fn(path, text) {
        lazy_(fn() {
          m.put("writeFileString", normalize(path), @utf8.encode(text))
        })
      },
      fn(path, recursive) {
        lazy_(fn() {
          let path = normalize(path)
          if m.files.contains(path) {
            failure(AlreadyExists, "makeDirectory", path, "File exists")
          } else if m.dirs.contains(path) {
            if recursive {
              done()
            } else {
              failure(AlreadyExists, "makeDirectory", path, "File exists")
            }
          } else if m.dirs.contains(parent(path)) {
            m.dirs[path] = ()
            done()
          } else if recursive {
            let mut dir = path
            while !m.dirs.contains(dir) {
              if m.files.contains(dir) {
                return failure(
                  BadResource,
                  "makeDirectory",
                  dir,
                  "Not a directory",
                )
              }
              m.dirs[dir] = ()
              dir = parent(dir)
            }
            done()
          } else {
            failure(
              NotFound,
              "makeDirectory",
              path,
              "No such file or directory",
            )
          }
        })
      },
      fn(path, recursive) {
        lazy_(fn() {
          let path = normalize(path)
          if !m.dirs.contains(path) {
            return failure(
              if m.files.contains(path) {
                BadResource
              } else {
                NotFound
              },
              "readDirectory",
              path,
              "No such directory",
            )
          }
          let prefix = under(path)
          let names : Array[String] = []
          for entry in m.below(path) {
            let name = entry.unsafe_substring(
              start=prefix.length(),
              end=entry.length(),
            )
            if recursive || !name.contains("/") {
              names.push(name)
            }
          }
          @ffi.ffi_succeed(@ffi.js(FixedArray::from_array(names)))
        })
      },
      fn(path, recursive, force) {
        lazy_(fn() {
          let path = normalize(path)
          if m.files.contains(path) {
            m.files.remove(path)
            done()
          } else if m.dirs.contains(path) {
            let inside = m.below(path)
            if inside.length() > 0 && !recursive {
              return failure(Unknown, "remove", path, "Directory not empty")
            }
            for entry in inside {
              m.files.remove(entry)
              m.dirs.remove(entry)
            }
            if path != "/" {
              m.dirs.remove(path)
            }
            done()
          } else if force {
            done()
          } else {
            failure(NotFound, "remove", path, "No such file or directory")
          }
        })
      },
      fn(old_path, new_path) {
        lazy_(fn() {
          let from = normalize(old_path)
          let to = normalize(new_path)
          if !known(from) {
            return failure(
              NotFound,
              "rename",
              from,
              "No such file or directory",
            )
          }
          if !m.dirs.contains(parent(to)) {
            return failure(NotFound, "rename", to, "No such file or directory")
          }
          if m.files.get(from) is Some(data) {
            m.files.remove(from)
            m.files[to] = data
            return done()
          }
          for entry in m.below(from) {
            let moved = to +
              entry.unsafe_substring(start=from.length(), end=entry.length())
            if m.files.get(entry) is Some(data) {
              m.files.remove(entry)
              m.files[moved] = data
            } else {
              m.dirs.remove(entry)
              m.dirs[moved] = ()
            }
          }
          m.dirs.remove(from)
          m.dirs[to] = ()
          done()
        })
      },
      fn(from_path, to_path) {
        lazy_(fn() {
          match m.take("copyFile", normalize(from_path)) {
            Ok(data) => m.put("copyFile", normalize(to_path), data)
            Err(e) => e
          }
        })
      },
      fn(from_path, to_path, overwrite) {
        lazy_(fn() {
          let from = normalize(from_path)
          let to = normalize(to_path)
          if !known(from) {
            return failure(NotFound, "copy", from, "No such file or directory")
          }
          if m.files.get(from) is Some(data) {
            if known(to) && !overwrite {
              return failure(AlreadyExists, "copy", to, "File exists")
            }
            return m.put("copy", to, data)
          }
          if m.files.contains(to) {
            return failure(BadResource, "copy", to, "Not a directory")
          }
          if m.dirs.contains(to) && !overwrite {
            return failure(AlreadyExists, "copy", to, "File exists")
          }
          let mut dir = to
          while !m.dirs.contains(dir) {
            if m.files.contains(dir) {
              return failure(BadResource, "copy", dir, "Not a directory")
            }
            m.dirs[dir] = ()
            dir = parent(dir)
          }
          for entry in m.below(from) {
            let copied = to +
              entry.unsafe_substring(start=from.length(), end=entry.length())
            if m.files.get(entry) is Some(data) {
              m.files[copied] = data
            } else {
              m.dirs[copied] = ()
            }
          }
          done()
        })
      },
      fn(path, mode) {
        lazy_(fn() {
          let path = normalize(path)
          if known(path) {
            m.modes[path] = mode
            done()
          } else {
            failure(NotFound, "chmod", path, "No such file or directory")
          }
        })
      },
      fn(path) {
        lazy_(fn() {
          let path = normalize(path)
          if m.files.get(path) is Some(data) {
            let mode = m.modes.get(path).unwrap_or(0o644)
            @ffi.ffi_succeed(
              ffi_info("File", ffi_byte_size(data.length()), mode, ffi_none()),
            )
          } else if m.dirs.contains(path) {
            let mode = m.modes.get(path).unwrap_or(0o755)
            @ffi.ffi_succeed(
              ffi_info("Directory", ffi_byte_size(0), mode, ffi_none()),
            )
          } else {
            failure(NotFound, "stat", path, "No such file or directory")
          }
        })
      },
      fn(path, offset, bytes_to_read, chunk_size) {
        let eff = lazy_(fn() {
          match m.take("stream", normalize(path)) {
            Ok(data) => {
              let start = if offset < 0 {
                0
              } else if offset > data.length() {
                data.length()
              } else {
                offset
              }
              let end = if bytes_to_read < 0 ||
                start + bytes_to_read > data.length() {
                data.length()
              } else {
                start + bytes_to_read
              }
              let step = if chunk_size <= 0 { 65536 } else { chunk_size }
              let chunks : Array[@ffi.Js] = []
              let mut pos = start
              while pos < end {
                let next = if pos + step > end { end } else { pos + step }
                let slice = Bytes::makei(next - pos, fn(i) { data[pos + i] })
                chunks.push(@ffi.js(slice))
                pos = next
              }
              @ffi.ffi_succeed(@ffi.js(FixedArray::from_array(chunks)))
            }
            Err(e) => e
          }
        })
        @ffi.ffi_stream_flat_map(@ffi.ffi_stream_from_effect(eff), fn(chunks) {
          @ffi.ffi_stream_from_array(chunks.cast())
        })
      },
      fn(path) {
        let init_eff = lazy_(fn() {
          let p = normalize(path)
          @ffi.ffi_map(m.put("sink", p, b""), fn(_) {
            @ffi.ffi_sink_for_each_array(fn(chunks) {
              lazy_(fn() {
                let prev = m.files.get(p).unwrap_or(b"")
                let mut total = prev.length()
                for c in chunks {
                  total += c.length()
                }
                let next = Bytes::makei(total, fn(i) {
                  if i < prev.length() {
                    prev[i]
                  } else {
                    let mut rem = i - prev.length()
                    let mut b : Byte = 0
                    for c in chunks {
                      if rem < c.length() {
                        b = c[rem]
                        break
                      }
                      rem -= c.length()
                    }
                    b
                  }
                })
                m.put("sink", p, next)
              })
            })
          })
        })
        @ffi.ffi_sink_unwrap(init_eff)
      },
      fn(path) {
        lazy_(fn() {
          let path = normalize(path)
          if known(path) {
            done()
          } else {
            failure(NotFound, "utimes", path, "No such file or directory")
          }
        })
      },
    ),
  ).cast()
}

///|
/// A layer that provides this FileSystem.
///
/// - **Extension**: MoonBit idiomatic API helper in `opraying/effect/FileSystem`.
pub fn[E, RIn] layer(
  file_system : FileSystem,
) -> @Effect.Layer[@Effect.Provided[FileSystem], E, RIn] {
  @Effect.Layer::succeed(file_system)
}

///|
test "ToByteSize: converts Int32, Int64, Double, String, ByteSize" {
  let a = @FileSystem.ByteSize::from(1024)
  let b = @FileSystem.ByteSize::from(1024L)
  let c = @FileSystem.ByteSize::from(1024.0)
  let d = @FileSystem.ByteSize::from("1 KiB")
  let e = @FileSystem.ByteSize::from(a)
  assert_eq(a.format(system="binary"), "1 KiB")
  assert_eq(b.format(system="binary"), "1 KiB")
  assert_eq(c.format(system="binary"), "1 KiB")
  assert_eq(d.format(system="binary"), "1 KiB")
  assert_eq(e.format(system="binary"), "1 KiB")
}

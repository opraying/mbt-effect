///|
test "ToByteSize: converts Int32, Int64, Double, String, ByteSize" {
  let a = @FileSystem.ByteSize::from(1024)
  let b = @FileSystem.ByteSize::from(1024L)
  let c = @FileSystem.ByteSize::from(1024.0)
  let d = @FileSystem.ByteSize::from("1 KiB")
  let e = @FileSystem.ByteSize::from(a)
  let bin_opts = @FileSystem.FormatOptions::from_json(
    Json::object({ "system": Json::string("binary") }),
  )
  assert_eq(a.format(options=bin_opts), "1 KiB")
  assert_eq(b.format(options=bin_opts), "1 KiB")
  assert_eq(c.format(options=bin_opts), "1 KiB")
  assert_eq(d.format(options=bin_opts), "1 KiB")
  assert_eq(e.format(options=bin_opts), "1 KiB")
}

///|
test "ByteSize: between, clamp, order, Eq, Compare, and PlatformError Eq" {
  let lo = @FileSystem.ByteSize::from("1 KiB")
  let mid = @FileSystem.ByteSize::from("2 KiB")
  let hi = @FileSystem.ByteSize::from("4 KiB")
  assert_true(mid.between(minimum=lo, maximum=hi))
  assert_true(mid.between(minimum=1024, maximum="4 KiB"))
  assert_false(lo.between(minimum=mid, maximum=hi))
  assert_eq(lo.clamp(minimum=mid, maximum=hi), mid)
  assert_eq(hi.clamp(minimum=lo, maximum=mid), mid)
  assert_eq(lo.order(mid), -1)
  assert_eq(mid.order(mid), 0)
  assert_eq(hi.order(mid), 1)
  assert_true(lo < mid && mid <= hi && hi > lo)
  let e1 = @FileSystem.PlatformError::bad_argument(
    operation="open",
    message="bad",
  )
  let e2 = @FileSystem.PlatformError::bad_argument(
    operation="open",
    message="bad",
  )
  assert_eq(e1, e2)
  assert_eq(@FileSystem.Reason::NotFound, @FileSystem.Reason::NotFound)
}

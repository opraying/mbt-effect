///|
test "Phase 11: HttpBody::{tag, content_type, content_length}" {
  let txt = @Http.body_text("hello")
  assert_eq(txt.tag(), "Uint8Array")
  assert_eq(txt.content_type(), Some("text/plain"))
  assert_eq(txt.content_length(), Some(5.0))

  let js_body = @Http.body_json_unsafe({ "ok": true })
  assert_eq(js_body.tag(), "Uint8Array")
  assert_eq(js_body.content_type(), Some("application/json"))
  assert_true(js_body.content_length() is Some(_))

  let raw = @Http.body_raw(
    "x",
    content_type="application/x-custom",
    content_length=12.0,
  )
  assert_eq(raw.tag(), "Raw")
  assert_eq(raw.content_type(), Some("application/x-custom"))
  assert_eq(raw.content_length(), Some(12.0))

  let raw_none = @Http.body_raw("x")
  assert_eq(raw_none.tag(), "Raw")
  assert_eq(raw_none.content_type(), None)
  assert_eq(raw_none.content_length(), None)
}

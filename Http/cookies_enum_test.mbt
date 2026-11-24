///|
test "Http curated cookie enums: SameSite and CookiePriority round-trip" {
  assert_eq(@Http.SameSite::Lax.to_string(), "lax")
  assert_eq(@Http.SameSite::Strict.to_string(), "strict")
  assert_eq(@Http.SameSite::None_.to_string(), "none")
  assert_eq(@Http.SameSite::from_string("lax"), Some(@Http.SameSite::Lax))
  assert_eq(@Http.SameSite::from_string("strict"), Some(@Http.SameSite::Strict))
  assert_eq(@Http.SameSite::from_string("none"), Some(@Http.SameSite::None_))
  assert_eq(@Http.SameSite::from_string("invalid"), None)

  assert_eq(@Http.CookiePriority::High.to_string(), "high")
  assert_eq(@Http.CookiePriority::Medium.to_string(), "medium")
  assert_eq(@Http.CookiePriority::Low.to_string(), "low")
  assert_eq(
    @Http.CookiePriority::from_string("high"),
    Some(@Http.CookiePriority::High),
  )
  assert_eq(
    @Http.CookiePriority::from_string("medium"),
    Some(@Http.CookiePriority::Medium),
  )
  assert_eq(
    @Http.CookiePriority::from_string("low"),
    Some(@Http.CookiePriority::Low),
  )
  assert_eq(@Http.CookiePriority::from_string("urgent"), None)
}

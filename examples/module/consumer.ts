// The TypeScript side of the application: the modules that imported settings.ts
// before it was rewritten in MoonBit. Nothing here knows that; it imports
// ./dist/settings.js (typed by ./dist/settings.d.ts) like any other module.
//
// Run and type-checked by: ./scripts/effect-build.sh example
import * as Effect from "effect/Effect"
import * as FileSystem from "effect/FileSystem"
import * as PlatformError from "effect/PlatformError"
import {
  default_settings,
  json_schema,
  load,
  parse,
  save,
  stringify,
  with_recent,
  type Settings,
  type TaggedSettingsError
} from "./dist/settings.js"

const check = (ok: boolean, what: string): void => {
  if (!ok) throw new Error("module example: " + what)
}

// The application provides the FileSystem service; the MoonBit module finds it
// by the id of its key ("effect/FileSystem"), like TypeScript code does.
const files = new Map<string, string>()
const fileSystem = FileSystem.layerNoop({
  exists: (path) => Effect.succeed(files.has(path)),
  readFileString: (path) => {
    const text = files.get(path)
    return text === undefined
      ? Effect.fail(PlatformError.systemError({ _tag: "NotFound", module: "FileSystem", method: "readFileString", pathOrDescriptor: path }))
      : Effect.succeed(text)
  },
  writeFileString: (path, data) =>
    path.startsWith("/readonly/")
      ? Effect.fail(PlatformError.systemError({ _tag: "PermissionDenied", module: "FileSystem", method: "writeFileString", pathOrDescriptor: path }))
      : Effect.sync(() => {
        files.set(path, data)
      })
})

// The types are the ones a TypeScript module would declare.
const typed: Effect.Effect<Settings, TaggedSettingsError, FileSystem.FileSystem> = load("/settings.json")

const program = Effect.gen(function*() {
  // A missing file: the defaults.
  const first = yield* typed
  check(first.theme === "dark" && first.font_size === 14 && first.editor.tab_width === 2, "defaults")
  check(first.recent.length === 0, "no recent files yet")

  // Plain functions are plain functions; the value is a plain object to TypeScript.
  const next = with_recent(with_recent(with_recent(first, "/a.txt"), "/b.txt"), "/a.txt")
  check(next.recent.join(",") === "/a.txt,/b.txt", "recent: " + next.recent.join(","))

  yield* save("/settings.json", next)
  const stored = files.get("/settings.json") ?? ""
  check(
    stored === '{"theme":"dark","fontSize":14,"recent":["/a.txt","/b.txt"],"editor":{"tabWidth":2,"wrap":true}}',
    "the wire format has the keys of the schema: " + stored
  )
  const again = yield* load("/settings.json")
  check(again.recent.length === 2 && again.editor.wrap, "round trip")

  // A struct literal written in TypeScript is a valid Settings.
  const mine: Settings = { theme: "light", font_size: 12, recent: ["/c.txt"], editor: { tab_width: 4, wrap: false } }
  const text = yield* stringify(mine)
  const back = yield* parse(text)
  check(back.theme === "light" && back.editor.tab_width === 4 && back.recent[0] === "/c.txt", "stringify / parse")

  // Failures are a tagged union: catchTag narrows, and the fields are typed.
  files.set("/broken.json", '{"theme":1}')
  const invalid = yield* load("/broken.json").pipe(
    Effect.catchTag("Invalid", (e) => Effect.succeed({ ...default_settings(), theme: "fallback: " + e.message.length }))
  )
  check(invalid.theme.startsWith("fallback: "), "catchTag(Invalid)")

  const denied = yield* save("/readonly/settings.json", mine).pipe(
    Effect.as("saved"),
    Effect.catchTag("Unreadable", (e) => Effect.succeed(e.path + ": " + e.reason))
  )
  check(denied === "/readonly/settings.json: PermissionDenied", "catchTag(Unreadable): " + denied)

  const schema = JSON.parse(json_schema()) as { properties: Record<string, unknown>; required: ReadonlyArray<string> }
  check(Object.keys(schema.properties).join(",") === "theme,fontSize,recent,editor", "json schema keys")
  check(schema.required.includes("fontSize"), "json schema required")
  return "module: ok (settings.js is MoonBit, consumer.ts is TypeScript)"
})

Effect.runPromise(program.pipe(Effect.provide(fileSystem))).then(
  (line) => console.log(line),
  (error) => {
    console.error(error)
    throw error
  }
)

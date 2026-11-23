// The TypeScript side of the application: the modules that imported settings.ts
// before it was rewritten in MoonBit. Nothing here knows that; it imports
// ./dist/settings.js (typed by ./dist/settings.d.ts) like any other module.
//
// Run and type-checked by: ./scripts/effect-build.sh example
import * as Effect from "effect/Effect"
import * as FileSystem from "effect/FileSystem"
import * as Layer from "effect/Layer"
import * as PlatformError from "effect/PlatformError"
import * as Redacted from "effect/Redacted"
import * as Stream from "effect/Stream"
import * as LanguageModel from "effect/ai/LanguageModel"
import * as HttpClient from "effect/http/HttpClient"
import * as HttpClientResponse from "effect/http/HttpClientResponse"
import * as KeyValueStore from "effect/persistence/KeyValueStore"
import type * as Atom from "effect/reactivity/Atom"
import * as AtomRegistry from "effect/reactivity/AtomRegistry"
import * as Reactivity from "effect/reactivity/Reactivity"
import * as SqlClient from "effect/sql/SqlClient"
import * as Statement from "effect/sql/Statement"
import * as WorkflowEngine from "effect/workflow/WorkflowEngine"
import {
  backup_workflow_layer,
  default_settings,
  json_schema,
  load,
  parse,
  rotate_api_key,
  run_settings_backup,
  save,
  settings_atom,
  stringify,
  sync_workspace,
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

const httpLayer = Layer.succeed(
  HttpClient.HttpClient,
  HttpClient.make((request) =>
    Effect.succeed(
      HttpClientResponse.fromWeb(
        request,
        new Response("edge-ok", { status: 200 })
      )
    )
  )
)

const sqlLayer = Layer.effect(
  SqlClient.SqlClient,
  Effect.scoped(
    SqlClient.make({
      acquirer: Effect.succeed({
        execute: (_sql, params) =>
          Effect.succeed([{ profile: params[0] === "light" ? "daylight-pro" : "midnight-pro" }]),
        executeRaw: () => Effect.succeed([]),
        executeValues: () => Effect.succeed([]),
        executeValuesUnprepared: () => Effect.succeed([]),
        executeUnprepared: () => Effect.succeed([]),
        executeStream: () => Stream.empty
      }),
      compiler: Statement.makeCompilerSqlite(),
      driver: "mock-sqlite",
      spanAttributes: []
    })
  )
).pipe(Layer.provide(Reactivity.layer))

const aiLayer = Layer.effect(
  LanguageModel.LanguageModel,
  LanguageModel.make({
    generateText: (options) => {
      const text = options.prompt.content
        .flatMap((msg) => (typeof msg.content === "string" ? [msg.content] : msg.content.map((p) => ("text" in p ? p.text : ""))))
        .join("")
      return Effect.succeed([
        { type: "text", text: "synced[" + text + "]" },
        {
          type: "finish",
          reason: "stop",
          usage: {
            inputTokens: { uncached: 4, total: 4, cacheRead: undefined, cacheWrite: undefined },
            outputTokens: { total: 6, text: 6, reasoning: undefined }
          },
          response: undefined
        }
      ])
    },
    streamText: () => Stream.empty
  })
)

const durableLayer = Layer.mergeAll(
  Layer.provideMerge(backup_workflow_layer(), WorkflowEngine.layerMemory),
  KeyValueStore.layerMemory
)

// The types are the ones a TypeScript module would declare.
const typed: Effect.Effect<Settings, TaggedSettingsError, FileSystem.FileSystem> = load("/settings.json")
const typedSync: Effect.Effect<
  string,
  TaggedSettingsError,
  FileSystem.FileSystem | HttpClient.HttpClient | SqlClient.SqlClient | LanguageModel.LanguageModel
> = sync_workspace("/settings.json", "https://holt.local/status")
const typedAtom: Atom.Writable<Settings, Settings> = settings_atom()
const typedBackupLayer: Layer.Layer<never, never, WorkflowEngine.WorkflowEngine> = backup_workflow_layer()
void typedBackupLayer
const typedBackup: Effect.Effect<
  string,
  TaggedSettingsError,
  WorkflowEngine.WorkflowEngine | KeyValueStore.KeyValueStore
> = run_settings_backup("b-1", default_settings())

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

  // Multi-service MoonBit effect (FileSystem | HttpClient | SqlClient | LanguageModel)
  const summary = yield* typedSync
  check(summary === "synced[theme=dark;profile=midnight-pro;remote=edge-ok]", "sync_workspace: " + summary)

  // Shared Atom.Writable<Settings, Settings> mutated from TypeScript
  const registry = AtomRegistry.make()
  check(registry.get(typedAtom).theme === "dark", "settings_atom initial")
  registry.set(typedAtom, mine)
  check(registry.get(typedAtom).theme === "light" && registry.get(typedAtom).font_size === 12, "settings_atom updated")
  registry.dispose()

  // Redacted<string> secret crossing TypeScript -> MoonBit -> TypeScript
  const secret: Redacted.Redacted<string> = rotate_api_key(Redacted.make("sk-holt"), "2026")
  check(String(secret) === "<redacted>", "redacted stringifies safely")
  check(Redacted.value(secret) === "sk-holt:2026", "redacted value rotated")

  // Durable workflow + KeyValueStore across the MoonBit <-> TypeScript boundary
  const firstBackup = yield* typedBackup
  const secondBackup = yield* run_settings_backup("b-1", mine)
  const kvs = yield* KeyValueStore.KeyValueStore
  const storedReceipt = yield* kvs.get("backup:b-1")
  check(firstBackup === "backup#1:b-1:dark@14", "first backup: " + firstBackup)
  check(secondBackup === "backup#1:b-1:dark@14", "idempotent second backup: " + secondBackup)
  check(storedReceipt === "backup#1:b-1:dark@14", "kvs receipt: " + String(storedReceipt))

  return "module: ok (settings.js is MoonBit, consumer.ts is TypeScript)"
})

const appLayer = Layer.mergeAll(fileSystem, httpLayer, sqlLayer, aiLayer, durableLayer)

Effect.runPromise(program.pipe(Effect.provide(appLayer))).then(
  (line) => console.log(line),
  (error) => {
    console.error(error)
    throw error
  }
)

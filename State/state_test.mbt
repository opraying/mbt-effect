///|
suberror AppError {
  Invalid(Int32)
}

///|
test "ref: state as effects" {
  let e : @Effect.Effect[String, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let counter = g.bind(@State.Ref::make(1))
    g.bind(counter.update(n => n + 1))
    let before = g.bind(counter.get_and_set(10))
    let label = g.bind(counter.modify(n => ("was \{n}", n * 2)))
    let after = g.bind(counter.update_and_get(n => n + 1))
    g.bind(counter.set(0))
    "\{before} \{label} \{after} \{g.bind(counter.get())}"
  })
  assert_eq(e.run_sync(), "2 was 10 21 0")
}

///|
async test "deferred: set once, awaited by another fiber" {
  let e : @Effect.Effect[String, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let gate : @State.Deferred[Int32, AppError] = g.bind(
      @State.Deferred::make(),
    )
    let waiter = g.bind(gate.wait().map(n => n + 1).fork())
    let pending = g.bind(gate.is_done())
    let first = g.bind(gate.succeed(41))
    let second = g.bind(gate.succeed(0))
    let value = g.bind(waiter.join())
    "\{pending} \{first} \{second} \{value}"
  })
  assert_eq(e |> @Async.wait, "false true false 42")
  let failing : @Effect.Effect[Int32, AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let gate : @State.Deferred[Int32, AppError] = g.bind(
      @State.Deferred::make(),
    )
    ignore(g.bind(gate.fail(Invalid(5))))
    g.bind(gate.wait())
  })
  let r = @Async.wait(failing) catch {
    Invalid(n) => n
    _ => -1
  }
  assert_eq(r, 5)
}

///|
async test "queue: producer and consumer fibers; end is None, never an error" {
  let e : @Effect.Effect[Array[Int32], AppError, @Effect.NoEnv] = @Effect.gen(g => {
    let queue : @State.Queue[Int32] = g.bind(@State.Queue::bounded(2))
    let produce : @Effect.Effect[Unit, AppError, @Effect.NoEnv] = @Effect.gen(p => {
      for n in 1..<=5 {
        ignore(p.bind(queue.offer(n)))
      }
      p.bind(queue.end())
    })
    let producer = g.bind(produce.fork())
    let out = []
    while g.bind(queue.take()) is Some(n) {
      out.push(n)
    }
    g.bind(producer.join())
    // After the end: still None, and offers are refused.
    guard g.bind(queue.take()) is None else { raise Invalid(0) }
    guard !g.bind(queue.offer(9)) else { raise Invalid(9) }
    out
  })
  assert_eq(e |> @Async.wait, [1, 2, 3, 4, 5])
}

///|
async test "synchronized ref: effectful updates do not interleave" {
  let e : @Effect.Effect[(Int32, Int32), AppError, @Effect.NoEnv] = @Effect.gen(g => {
      let cell = g.bind(@State.SynchronizedRef::make(0))
      // Each update sleeps between reading and writing; a plain Ref would lose updates.
      let bump = cell.update_effect(n => @Effect.sleep(2).map(_ => n + 1))
      ignore(g.bind(@Effect.all([bump, bump, bump, bump], concurrency=4)))
      let old = g.bind(
        cell.modify_effect(n => {
          if n > 100 {
            @Effect.fail(Invalid(n))
          } else {
            @Effect.succeed((n, n * 10))
          }
        }),
      )
      (old, g.bind(cell.get()))
    },
  )
  assert_eq(e |> @Async.wait, (4, 40))
}

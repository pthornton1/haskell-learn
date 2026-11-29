# Optional 03 — Concurrency

`async` lets independent `IO` actions run concurrently while retaining structured
waiting and exception propagation. Start with `mapConcurrently` for a fixed list
of independent jobs. In production, bound concurrency and use STM for coordinated
shared state rather than mutable variables and locks where possible.

Complete `runChecks` in `src/Optional/Concurrency/Exercises.hs`.


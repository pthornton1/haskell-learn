# Optional 01 — ReaderT environments

`ReaderT env m a` represents a computation that needs a read-only environment
`env`, may perform effects in `m`, and returns an `a`. Application code commonly
uses it to pass configuration, loggers, and clients without threading them through
every function manually. Think of it as explicit dependency injection with normal
function composition.

Complete the tasks in `src/Optional/ReaderT/Exercises.hs`. Keep the business rule
in `welcomeMessage` pure; `runWelcome` supplies the dependency at the boundary.


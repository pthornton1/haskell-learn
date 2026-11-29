# Lesson 06 — Failures as values

`Maybe a` represents a value that may be absent: `Just a` or `Nothing`. `Either e a`
adds a reason: `Left e` is failure and `Right a` is success. This is close to Go's
value/error pairs but is composable and encoded in the function type.

Use pattern matching for a first pass. Later, `Functor`, `Applicative`, and `Monad`
operations make longer pipelines concise—but readable case expressions are a solid
starting point.

## Tasks

Implement lookup and validation in `src/Lesson06/Exercises.hs`. Preserve the
specified error message when validation fails.


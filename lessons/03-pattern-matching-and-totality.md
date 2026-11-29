# Lesson 03 — Pattern matching and totality

Pattern matching deconstructs values directly in a function's arguments or with
`case`. Guards add boolean conditions with `|`. Prefer total functions: every
possible input produces a result. GHC can warn when a match has a missing branch,
which is one reason Haskell codebases use sum types heavily.

## Tasks

Implement `shippingLabel` and `priorityFor` in `src/Lesson03/Exercises.hs`.
Handle every delivery method, including the deliberately mundane standard case.


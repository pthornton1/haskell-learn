# Lesson 07 — Effects and IO

`IO a` describes a program which, when run, may perform effects and eventually
produce an `a`. It is not the `a` itself. This makes effectful boundaries visible
in types. `do` notation sequences such descriptions and binds their results.

Keep parsing and business rules pure; place file, network, clock, and console work
at a thin boundary. This makes most code easy to test without mocks.

## Tasks

Complete `formatStartupMessage` (pure) and `announceStartup` (effectful) in
`src/Lesson07/Exercises.hs`. The test suite exercises the pure part; run the
effectful function from GHCi to see its behavior.


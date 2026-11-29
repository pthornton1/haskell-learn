# Lesson 04 — Typeclasses

A typeclass is a named capability: `Eq a` means values of type `a` can be compared
for equality, and `Show a` means they can be rendered. It resembles a tiny Go
interface, but instances are selected by type rather than passed as values.

Constraints are written before `=>`: `Eq a => a -> a -> Bool`. Parametric code
such as `firstOr` works for any `a` because it does not need to know what an `a` is.

## Tasks

Implement `firstOr`, `sameStatus`, and the `Renderable` instance in
`src/Lesson04/Exercises.hs`.


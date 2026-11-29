# Lesson 01 — Orientation and functions

Haskell evaluates expressions and binds names to immutable values. A function is
called by putting its arguments after it: `discount 100 10`, not `discount(100, 10)`.
Type signatures put inputs to the left of `->` and the result on the right:
`String -> String` means "a function from `String` to `String`." Functions with
two arguments are curried: `Int -> Int -> Int` accepts one `Int`, then another.

`let` creates a local binding and `if` is an expression, so both branches must
produce the same type. Unlike Go, no `return` keyword is needed; the final
expression is the result.

## Tasks

In `src/Lesson01/Exercises.hs`:

1. Implement `greeting` with a customer's name.
2. Implement `applyDiscount`; its second argument is a whole-number percentage.
3. Implement `isFreeDelivery` using a £50 order threshold.

Run `cabal test lessons --test-options='--match Lesson 01'`.


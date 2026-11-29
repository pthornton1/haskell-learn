# Lesson 02 — Algebraic data types

`data` creates a new type. A type with several fields is a **product** (all the
fields exist together); a type with several constructors is a **sum** (one choice
exists at a time). This is the direct analogue of a TypeScript object plus a
discriminated union, but checked exhaustively by the compiler.

`newtype` wraps exactly one value with no runtime overhead. Use it to make IDs and
amounts difficult to mix up accidentally. `deriving` asks GHC for standard
instances such as equality and printable output.

## Tasks

Complete the `OrderStatus` definition and implement the two functions in
`src/Lesson02/Exercises.hs`. Notice that matching each constructor is required.


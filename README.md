# Haskell for reading application code

This is a hands-on course for a TypeScript/Go developer who needs to navigate a
Haskell application codebase. It has short explanations, deliberately unfinished
functions, and executable Hspec specifications.

## Start here

This project uses **Nix** to describe the developer tools needed by the course.
The flake selects the Nix package collection and `nix flake lock` writes a
`flake.lock` that pins it; commit that lock file after first entering the shell to
make GHC, Cabal, formatter, and language-server versions reproducible across
machines. Nix does not replace Cabal: Nix supplies the toolchain, while Cabal
builds this Haskell package and runs its tests.

1. [Install Nix](https://nixos.org/download/) with flakes enabled.
2. Run `nix develop` in this directory. With direnv installed, run
   `direnv allow` once and `.envrc` will activate the shell automatically.
3. Run every specification with `cabal test` (or `nix develop -c cabal test`).
4. Start at `lessons/01-orientation-and-functions.md`, implement its TODOs in
   `src/Lesson01/Exercises.hs`, then rerun the tests.

The fresh checkout is expected to have failing tests: each `error "TODO: ..."`
marks work for you to do. Use a focused loop with
`cabal test lessons --test-options='--match Lesson 01'`.

## Core path

| Lesson | Reading focus | TypeScript / Go connection |
| --- | --- | --- |
| 01 | expressions, functions, signatures | pure functions and inferred types |
| 02 | product and sum types | objects and discriminated unions |
| 03 | pattern matching and totality | exhaustive `switch` |
| 04 | polymorphism and typeclasses | generics and small interfaces |
| 05 | lists and transformations | array pipelines and iterators |
| 06 | `Maybe` and `Either` | `undefined`/`null` and `(value, error)` |
| 07 | `IO` and `do` notation | explicit side-effect boundaries |
| 08 | modules and testing idioms | package boundaries and test design |

Read an exercise before its matching test. When stuck, tests are executable
requirements—not hidden grading—and GHC's error messages are part of the lesson.

## Optional application track

After the core path, work through `lessons/optional/` for common application
patterns: dependency injection with `ReaderT`, JSON boundaries with Aeson, and
safe concurrent work with `async`. These intentionally stay small; real-world
Haskell code often composes these ideas through larger libraries.

## Editor support

Open the repository from inside `nix develop`. Haskell Language Server is included
in the shell and should be discovered by VS Code, Neovim, or other LSP-capable
editors. Format with `fourmolu --mode inplace src/Lesson01/Exercises.hs` after an
exercise is complete.


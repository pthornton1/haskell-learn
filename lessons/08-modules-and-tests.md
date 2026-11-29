# Lesson 08 — Modules and tests

A module exports a deliberately small API and imports names from other modules.
Use qualified imports when similarly named functions would otherwise be ambiguous.
Hspec specifications use `describe` to group behavior and `it` for an example.

For codebase reading, begin at a module's export list and type signatures, then
follow domain types outward. Tests often demonstrate construction and edge cases
more clearly than implementation details.

## Tasks

Implement `canCheckout` and `checkoutSummary` in `src/Lesson08/Exercises.hs`.
Make the tests read like a concise API contract.


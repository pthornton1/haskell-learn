# Lesson 05 — Collections and transformations

Lists are singly linked and homogeneous. `map`, `filter`, and folds are ordinary
functions, so pipelines are built by composition instead of methods. `foldr` is
natural for recursively consuming a list; `foldl'` (from `Data.List`) is generally
preferred for strict accumulations in production code.

## Tasks

Implement the collection transformations in `src/Lesson05/Exercises.hs` without
explicit recursion. Read the types of `map`, `filter`, and `sum` in GHCi if needed.


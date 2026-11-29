# Optional 02 — JSON boundaries

Aeson maps Haskell data to JSON. Decoding belongs at a system boundary: turn
untrusted JSON into a typed value early, then keep the internal program in normal
Haskell types. Deriving `FromJSON` and `ToJSON` is common, but learn to recognize
custom instances when APIs have awkward field names or legacy wire formats.

Complete `decodePriority` in `src/Optional/Json/Exercises.hs`.


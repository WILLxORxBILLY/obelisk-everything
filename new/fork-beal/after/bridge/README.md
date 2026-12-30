# 03 · Legal anchors and failed fixes

[1. Promise separators](SEPARATOR.md) · [Two guarded fixes](native/README.md) · [Previous study](../witness/README.md)

Lean 4.36.0 with the preceding study's Mathlib and compiled modules. From here run `lean -j2 -DwarningAsError=true -o "$OUT/$m.olean" "$m.lean"` with an empty writable output directory on `LEAN_PATH`, in this order.

| Module | Checked declarations |
|---|---|
| [CoverSide](CoverSide.lean) | [3](CoverSide.log) |
| [Separator](Separator.lean) | [3](Separator.log) |
| [Pull](Pull.lean) | [1](Pull.log) |

All three commands exited zero. [Native replay](native/README.md#3-what-the-replay-checks) includes positive proofs and reversal controls. Complexity statements are written arguments conditional on the stated hypotheses.

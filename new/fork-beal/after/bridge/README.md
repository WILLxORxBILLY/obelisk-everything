# 03 · Legal anchors and failed fixes

[1. Promise separators](SEPARATOR.md) · [Two guarded fixes](native/README.md) · [Previous study](../witness/README.md)

Lean 4.36.0 with the preceding study's Mathlib and compiled modules. From here run `lean -j2 -DwarningAsError=true -o "$OUT/$m.olean" "$m.lean"` with an empty writable output directory on `LEAN_PATH`, in this order.

| Module | Checked declarations |
|---|---|
| [CoverSide](CoverSide.lean) | [3](CoverSide.log) |
| [Separator](Separator.lean) | [3](Separator.log) |
| [Pull](Pull.lean) | [1](Pull.log) |

All three commands exited zero. [Native replay](native/README.md#3-what-the-replay-checks) includes positive proofs and reversal controls. Complexity statements are written arguments conditional on the stated hypotheses.

[2. Descent with failed coordinates and simultaneous escape](OMISSION.md) · [3. Blueprint readings](READINGS.md). Compile [Tail](Tail.lean) after Pull, [Escape](Escape.lean) after Tail, and [Sides](Sides.lean) after the prior Stops module. [3](Tail.log) + [4](Escape.log) + [3](Sides.log) further reports, all with exit zero.

[2.5 · Common certified omissions](OMISSION.md#25-an-exact-equivalence-for-one-extra-requirement) · [Common.lean](Common.lean) follows Escape and produced [three reports](Common.log) with exit zero.

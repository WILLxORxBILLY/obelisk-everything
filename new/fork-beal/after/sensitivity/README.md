# 04 · What syntax must reveal

[1. Forced certificate sensitivity](FIBRE.md) · [Native controls](native/README.md) · [Previous bridge](../bridge/REPORT.md)

New work from `f039bab6e988deca2261244b54f286bced01cd8a`. See the [promise](../PROMISE.md), [Obelisk cost semantics](../../ALGORITHM.md) and [provenance](../../PROVENANCE.md). No change to archived declarations.

| Lean module | Formal result | Reports |
|---|---|---|
| [Masked](Masked.lean) | Raw assignment equivalence, guard survival and infeasibility | [6](Masked.log) |
| [Fibre](Fibre.lean) | Missed ranks, fixed certificate and unanimity | [5](Fibre.log) |
| [SignCost](SignCost.lean) | Identity translation and free-decoder bound | [3](SignCost.log) |

Lean 4.36.0 with the previous pinned Mathlib. Each command `lean -j2 -DwarningAsError=true -o "$OUT/$m.olean" "$m.lean"` exited zero, in table order with `Guard` and `Bound` available, and `OUT` on `LEAN_PATH`. [Native replay](native/verify.log) reproduced 44 judgments, their individual reversals and the two certificate checks. The [documented replacement import](native/README.md) remains necessary for the raw export. Complexity claims and the instantiation of the finite lemmas are written proofs.

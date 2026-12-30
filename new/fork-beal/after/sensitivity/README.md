# 04 · What syntax must reveal

[1. Forced certificate sensitivity](FIBRE.md) · [Native controls](native/README.md) · [Previous bridge](../bridge/REPORT.md)

New work from `f039bab6e988deca2261244b54f286bced01cd8a`. See the [promise](../PROMISE.md), [Obelisk cost semantics](../../ALGORITHM.md) and [provenance](../../PROVENANCE.md). No change to archived declarations.

| Lean module | Formal result | Reports |
|---|---|---|
| [Masked](Masked.lean) | Raw assignment equivalence, guard survival and infeasibility | [6](Masked.log) |
| [Fibre](Fibre.lean) | Missed ranks, fixed certificate and unanimity | [5](Fibre.log) |
| [SignCost](SignCost.lean) | Identity translation and free-decoder bound | [3](SignCost.log) |

Lean 4.36.0 with the previous pinned Mathlib. Each command `lean -j2 -DwarningAsError=true -o "$OUT/$m.olean" "$m.lean"` exited zero, in table order with `Guard` and `Bound` available, and `OUT` on `LEAN_PATH`. [Native replay](native/verify.log) reproduced 44 judgments, their individual reversals and the two certificate checks. The [documented replacement import](native/README.md) remains necessary for the raw export. Complexity claims and the instantiation of the finite lemmas are written proofs.

[2. Diagonal and disjoint pairs](TAGS.md) · [3. Blueprint thresholds](CAPACITY.md) · [4. Conditional converse](COLOURS.md) · [Primary references](SOURCES.md)

| Additional module | Formal result | Reports |
|---|---|---|
| [Tags4](Tags4.lean) | Negative flag, coNP pair logic, diagonal and separation | [4](Tags4.log) |
| [Palette](Palette.lean) | Finite recoding proof and half-support query bound | [4](Palette.log) |
| [Arms](Arms.lean) | Exact threshold multiplicity and least vector in the control | [5](Arms.log) |

[Fresh rebuild](rebuild.log) · [Driver](verify.py). In this directory run `set -eo pipefail` then `python3 -IB verify.py "$MATHLIB" | diff -u rebuild.log -` with Lean 4.36.0 (`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`) on PATH and a built Mathlib checkout at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. All 44 modules compiled without a study object cache and imported together. The six new modules have 27 dependency reports. Exit zero. The logical proofs, the written complexity arguments and the concrete native replay have distinct scopes.

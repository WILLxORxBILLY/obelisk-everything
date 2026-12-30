# 05 · Exclusion and guarded syntax

[1. Adaptive reductions](ROUNDS.md) · [Native controls](native/README.md) · [Previous report](../sensitivity/REPORT.md)

New work from `35dd66849f303464364d5025ab595e9f7a8d2b83`. The [actual CNF promise](../PROMISE.md) and [shared-product operations](../../ALGORITHM.md) are unchanged. The oracle lower bounds refer to a restricted access model.

| Module | Lean statements | Dependency reports |
|---|---|---|
| [Conflict](Conflict.lean) | Residual width descent, opposite trace replies and spare colour | [3](Conflict.log) |
| [Reserve](Reserve.lean) | Transversal alternative, simultaneous disjoint choices, batch recurrence | [3](Reserve.log) |

Use Lean 4.36.0, built Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and the prior [dependency order](../sensitivity/verify.py). With `SignCost` on `LEAN_PATH` run `lean -j2 -DwarningAsError=true -o "$OUT/$m.olean" "$m.lean"` in table order with `OUT` on that path. Exit zero. The [native replay](native/verify.log) also passed 49 judgments and 49 isolated reversals on the guarded index control with two Lean checks. Its [import limitation](native/README.md#4-reproduction) is unchanged. The complexity arguments are written proofs.

[2. Global length bounds](LENGTHS.md) · [3. Uniform list characterization and sources](PROMISES.md) · [4. Blueprint comparison](PACKED.md)

| Module | Lean statements | Reports |
|---|---|---|
| [Slots](Slots.lean) | Signed slot satisfiability, negative invisibility, exact padding | [5](Slots.log) |
| [Headroom](Headroom.lean) | Rounded loss, strict slack and distinct valid prefix reductions | [4](Headroom.log) |

[Fresh log](rebuild.log) · [Driver](verify.py). Run `set -eo pipefail` then `python3 -IB verify.py "$MATHLIB" | diff -u rebuild.log -`. The pinned compiler built 49 modules in a temporary path with no prior study objects, matched the individual logs, checked the dependency reports and imported all 49 together. The four new modules have 15 reports. The CNF family and complexity class arguments, adversary and complete network lifting are written proofs.

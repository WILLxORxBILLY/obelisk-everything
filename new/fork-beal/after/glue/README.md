# 06 · What a joint answer retains

[1. Population and canonical certificates](LIFT.md) · [Previous report](../exclusion/REPORT.md)

New work from `bb9e254a865668c5d689368d0abd08866769f5c9`. [Blueprint pin](https://github.com/WILLxORxBILLY/obelisk-everything/tree/03294f532db060bcbb99ffbab4b83e7472f317d8/new/blueprint-one/lean) supplies [One.lean](pinned/One.lean) and its [34 reports](pinned/One.axioms.txt) byte for byte. SHA-256 of the source is `6f48c947101b14c9f6ce6e93e374e947a40b8fedf71302f208fafd310212071f`. Lean 4.36.0, import Init. Set an empty directory `OUT` on `LEAN_PATH` and run `lean -j2 -DwarningAsError=true -o "$OUT/One.olean" One.lean | diff -u One.axioms.txt -` in `pinned` with pipefail. Then run `lean -j2 -DwarningAsError=true -o "$OUT/Population.olean" Population.lean` here. Both exited zero.

[Population.lean](Population.lean) · [6 dependency reports](Population.log). The positive singleton lift, forced-bit corollary, exact budget implication and signed equation test are formal. The uniform equivalences, graph-level costs and sharp full-table extension theorem are written proofs.

[2. Joint future congruence](FUTURES.md) · [3. Sharp coverage thresholds](DENSITY.md) · [Sources and original hypotheses](SOURCES.md) · [Native Obelisk replay](native/README.md)

| Formal file | Checked claims | Log |
|---|---|---|
| [Context](Context.lean) | Exact early hiding, reassociation, union of tests, contextual image and extension | [7](Context.log) |
| [Dense](Dense.lean) | Even parity, quantitative rectangle bounds, normalized rank, half example | [8](Dense.log) |
| [Third](Third.lean) | One-third counterexample, failure of rank one and of additive AND | [3](Third.log) |
| [Rectangles](native/Rectangles.lean) | Active port criterion, implicit shared distinction and ancestry twins | [8](native/Rectangles.lean.log) |

[Fresh log](rebuild.log) · [Driver](verify.py). Run `set -eo pipefail` and `python3 -IB verify.py | diff -u rebuild.log -` with Lean 4.36.0 on PATH. Six modules rebuilt in isolation and imported together. Exit zero. No added axioms, placeholders or native proof shortcuts. Reports allow only the standard Lean dependencies propext, Classical.choice and Quot.sound. Classical logical reasoning in predicate proofs supplies no operational choice function. The density proofs use no classical selection. The 78 native judgments are separate and were replayed with 78 individual reversals and both [certificate checks](native/verify.log). The original dictionary lacks an unused StandardComplexity import. For raw export the documented independent replacement and its pinned Mathlib dependencies must be on the enclosing path.

# 06 · What a joint answer retains

[1. Population and canonical certificates](LIFT.md) · [Previous report](../exclusion/REPORT.md)

New work from `bb9e254a865668c5d689368d0abd08866769f5c9`. [Blueprint pin](https://github.com/WILLxORxBILLY/obelisk-everything/tree/03294f532db060bcbb99ffbab4b83e7472f317d8/new/blueprint-one/lean) supplies [One.lean](pinned/One.lean) and its [34 reports](pinned/One.axioms.txt) byte for byte. SHA-256 of the source is `6f48c947101b14c9f6ce6e93e374e947a40b8fedf71302f208fafd310212071f`. Lean 4.36.0, import Init. Set an empty directory `OUT` on `LEAN_PATH` and run `lean -j2 -DwarningAsError=true -o "$OUT/One.olean" One.lean | diff -u One.axioms.txt -` in `pinned` with pipefail. Then run `lean -j2 -DwarningAsError=true -o "$OUT/Population.olean" Population.lean` here. Both exited zero.

[Population.lean](Population.lean) · [6 dependency reports](Population.log). The positive singleton lift, forced-bit corollary, exact budget implication and signed equation test are formal. The uniform equivalences, graph-level costs and sharp full-table extension theorem are written proofs.

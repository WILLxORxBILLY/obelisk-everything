## 3-studies/exchange-and-witnesses/frame-query-01a290db (banks Menu0192 to Menu1792)

- **What the programs are:** 26 generated files, `Menu0192.obl` to `Menu1792.obl`, step 64. Each has 201 lines. Older form, with a `model` block and a `compare` matrix. They share a 9-line header. [001]
- **What is declared:** 18 ordered triples of distinct values containing `Z` [002]. One target column `chiBit` [003]. 64 literal 18-bit grant columns per file, 1,664 in all. A file name is its first mask number. Bit k of the number grants the k-th of the 12 triples with `Z` not in the middle. Middle-`Z` triples are never granted.
- **What is built:** `Z = other(E,E)`, `F = other(E,M)`. For each grant, `compile` under `braid([0])` and `braid([1])`. No `change` or `build`, so no paid step is written. [004]
- **What is judged:** one `covers(quotient, chiBit)` per grant: does the reusable record still fix the orientation bit? 1,598 `prove`, 66 `refute`. [004-007] Per file: 0 to 8 refutes.
- **In Lean:** none on this list.
- **What result of the study this carries:** `Result.md` section 7: "The 64 .obl banks compute and test all 4,096 quotients." These carry 1,664. The programs state less than the report: only yes or no. No depth table, class count or symmetry.
- **What the programs show that the report does not say:** nothing new. My text check of the tables: the 66 refuted grants are exactly those in these files unchanged by some swap of two nonzero charges (65 by one swap, 1 by all three, mask 252). This agrees with the report's criterion. The literal `chiBit` equals my recomputation of the turn and compare formula.
- **One difference of form:** the report says the orientation bit "is computed from actual compare and turn expressions". `Crossing.obl` does that. The banks give it, and each grant, as literal columns.
- **Missing here:** the linked `sweep.py` and `audit/` files.
- **Not read:** the other 38 banks and the six direct programs. Menu0192 was read by eye. The other 25 were checked by script: each file rebuilds exactly from the header, its 64 masks and its 64 verdicts.

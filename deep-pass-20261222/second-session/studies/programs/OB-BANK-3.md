# OB-BANK-3: frame-query banks Menu1856 to Menu3392

## 3-studies/exchange-and-witnesses/frame-query-01a290db
- **What the programs are:** 25 generated files, Menu1856.obl to Menu3392.obl in steps of 64, 201 lines each: grants 1856 to 3455. 32-word style (`model`, `case`, `read`, `compile`, `covers`). Independent of one another; lines 1 to 9 are identical.
- **What is declared:** ports E, M, compare [[0,1],[1,0]], Z = other(E,E), F = other(E,M). 18 cases: ordered triples of Z and two different nonzero charges. One typed-in target column `chiBit` (9 ones, 9 zeros). 64 grant columns per file. Bit k of grant number n is its value on the k-th of the 12 triples whose middle is not Z; the other 6 are 0. [001, 002]
- **What is built:** per grant, `compile(triples,g,[braid([0]),braid([1])])`, the quotient of cases by what braid words can tell through the grant. No `change`, `turn` or `force`. No paid step.
- **What is judged:** whether `covers(q,chiBit)`. 1,600 judgments: 1,542 `prove`, 58 `refute`. [003 to 028] Refutes per file: 2 each in 1856 to 2240; 0 in 2304 to 2496; 4 each in 2560 to 2752; 2 each in 2816 to 3008; 6 in 3072; 2 in 3136 and 3200; 6 in 3264; 4 in 3328; 0 in 3392.
- **In Lean:** no Lean file on this list.
- **Result carried:** `Result.md` section 7: "The [64 .obl banks](obl/banks/) compute and test all 4,096 quotients." The banks state less: one yes/no per grant. No class counts, recovery depths, frame-turn criterion or side-B inverses.
- **Beyond the report:** my text check (no evaluator, no Lean): a grant is marked `refute` exactly when swapping two of E, M, F leaves its column unchanged. No exception in 1,600; each of the 58 is fixed by exactly one swap. This agrees with the report's criterion but does not show the marks pass. No contradiction found.
- **Gap in this copy:** `sweep.py`, `audit/` and `reproduce.sh`, cited by the report and `Verification.md`, are not in the study folder.
- **Not read:** the other 39 banks, the other direct programs (Crossing.obl read for context) and the Lean files (only Probe.lean's theorem lines). Menu1856 was read directly; the other 24 as a compact rendering of every grant and mark, from which a script rebuilt each file byte for byte.

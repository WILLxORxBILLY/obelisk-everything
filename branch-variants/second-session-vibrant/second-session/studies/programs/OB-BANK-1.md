# OB-BANK-1 cards (Drive package BANK)

## 3-studies/computation/hc4-one-01a29159
- **What the programs are:** No .obl program. Three Lean files in a chain: Rec.lean (379 lines), Price.lean (48), Descent.lean (125). Descent imports Price, Price imports Rec, Rec imports `Obelisk` and `ObeliskV6.Analysis.Record.PanelCost`.
- **What is declared:** Generic types only (a bank of Boolean readings on any type X). No concrete HC4 data. The numbers 128 and 100 enter only as hypotheses of one theorem.
- **What is built:** Nothing is run. The model is: free readings are XOR and constants of the bank; each paid step multiplies two free readings (`Build k V T`, [005]). `complete` ties it to programs with at most k change gates [006].
- **What is judged:** Lean theorems only. `Descent`: an aligned bank and a target that differs outside and is blind inside give a cheaper build on one face [002]. `Price`: if n divides c times the signed mass of every free reading, then n divides c*2^k*mass of the target [003, 004]. `six`: under those hypotheses, mass 100 and 128-divisibility give at least 6 paid products [001]. Rec also has `costDual`, `separation`, `lastDual` [007], `sharedLift`, `twoTests`.
- **In Lean:** sorry 0, axiom 0, native_decide 0 in all three. Theorem counts: Rec 29, Price 3, Descent 5 (two `#print axioms` lines in Descent, one in Price, 31 in Rec).
- **What result of the study this carries:** `README.md`: "Even given all eight for free, the remaining computation of directed Hamiltonian parity needs at least six more products." The Lean file states a general implication only, less than the report.
- **What the programs show that the report does not say:** The README admits that the HC4 values are hypotheses. The Lean text confirms it: nothing about HC4 is in the files. The Lean never reaches the 258-input set, the 14-product bound or the family search. Rec also proves a linear-algebra separation test (`sep`, `costDual`) that the README mentions only by name.
- **Not read:** Nothing skipped.

## 3-studies/exchange-and-witnesses/boundary-29078
- **What the programs are:** One Lean file, Probe.lean (55 lines), importing `Obelisk.Readings.BinaryRigidity`. The study's Closed, Defect, Split and Walk .obl files are not on this list.
- **What is declared:** A binary space with an alternating pairing B; `prod`, `residual`, an expression type with leaf, add, act (turn), emit (produce).
- **What is built:** Nothing run.
- **What is judged:** Six theorems: turn is an involution (`invol`), recovery from residual and product (`recover`), `must` (a decoder given the product must separate silent inputs), `closed` (every expression stays perpendicular to d) and `hidden` (so x and x+d look the same) [009], `unavoidable` (equal record, different target forces different extra label) [008].
- **In Lean:** sorry 0, axiom 0, native_decide 0; 6 theorems, 6 `#print axioms`.
- **What result of the study this carries:** `Read.md`, section 1: "r(h) = r(k) and T(h) != T(k) => w(h) != w(k)". The file proves exactly that [008]. Section 2 says expression trees are perpendicular to R; the file proves it [009]. The report also says "six theorems concern preservation, inversion and closure only", which matches.
- **What the programs show that the report does not say:** The sufficiency half (minimum label count max over records) is not in the Lean; it is argued in prose.
- **Not read:** Nothing skipped.

## 3-studies/exchange-and-witnesses/clocks-29078
- **What the programs are:** One Lean file, Odd.lean (39 lines), imports `Std`. The Cycle and Grade .obl files are not on this list.
- **What is declared:** 128 states of 7 bits; three active actors with guard masks and write masks 113, 46, 95; 70 moves; nine sample moves (5->116, 13->124, 19->61, 21->100, 22->56, 24->54, 33->126, 34->125, 48->111) [010].
- **What is built:** `flip`, a degree-3 reading [010].
- **What is judged:** `legal` (70 moves, sample inside), `grading` (flip reverses on every move), `noQuad` (the 9-edge sample cancels all single bits and pair products, flip does not), `add`, `oddReturn` (113 xor 46 xor 95 = 0) [011].
- **In Lean:** sorry 0, axiom 0, native_decide 0; `decide +kernel` used 3 times; 5 theorems.
- **What result of the study this carries:** `Read.md`, "A sharp separation under the original law": 70 legal ordered edges, nine odd edges prove degree three, g reverses. The file states the same.
- **What the programs show that the report does not say:** Nothing more. The report's 68/60 continuation counts are not in the Lean.
- **Not read:** Nothing skipped.

## 3-studies/exchange-and-witnesses/compose-contact-29199
- **What the programs are:** 9 .obl files, all the older Boolean form: `model`, one `case` list, `read` columns, `other`, `change`, and `prove`/`refute` only in 3 small files. No `port`, `turn`, `braid`. Dependencies by construction, not by import: Keep is the 5-bit encoder (25 cases, 117 lines, 31 changes); Pair applies it twice and compares (324 cases, 1,588 lines, 386 changes, 8 rank bits); Admit compares rank with 8 ticket bits (23,716 cases, 56 lines, 9 changes); Contact joins two encoders, the threshold, the ten-participant selector (1,890 cases, 2,572 lines, 720 changes); Renew is Contact plus the delayed-edge test (336 cases, 2,563 lines, 718 changes); Survivor is H's local write (512 cases, 63 lines, 3 changes).
- **What is declared:** Case counts above; Admit's case list alone is 154,909 characters long. Contact has 45 edge columns e01 to e89 (10 participants).
- **What is built:** A paid threshold encoder that multiplies a grant by bit columns, doubling a set of products each time [015, 017]. Contact's last steps: enabled = paid product of e01 with the selector [022]; enacted = one more paid product. Renew adds oldEdge [023] and ends in six flips [024]. Survivor: go, writeH, extra [025, 026]; 21 link/after pairs [027].
- **What is judged:** Fork: 5 judgments [012]. Seam: 5 [013]. tiny: 2 [014]. All other six files: 0 judgments (the host runs the checks).
- **In Lean:** None on this list.
- **What result of the study this carries:** `Join.md` ("What the gate changes in Obelisk"): 25, 324 and 23,716 are the counts it states for Keep, Pair, Admit; "1,890 rows"; "256 fixed-template D rewires and both pulse values" (Survivor: 512 cases). The programs state the circuits, not the checks.
- **What the programs show that the report does not say:** Admit's 8 rank bits meet 8 ticket bits with 9 paid steps in total. Pair's 386 changes.
- **Not read:** Admit, Contact, Renew: only the first 200 lines and last 40 read; the rest is the same pattern of `read wN = other/change(...)`. Pair read to line 200 and the last 40; middle is XOR chains. Keep and Survivor read fully (Survivor's numeric arrays skimmed).

## 3-studies/exchange-and-witnesses/frame-query-01a290db
- **What the programs are:** 6 programs in `obl/` (Anchors, Cost, Crossing, Depth, Live, Relative) and 3 of the 64 bank files (Menu0000, Menu0064, Menu0128; I read these three). Newer form: `port`, `compare`, `turn`, `braid`, `compile`, `reuse`, `reversible`, `derive`, `force`, `covers`, `build`. All six share lines 1 to 83.
- **What is declared:** 18 ordered triples, ports E and M, Z = other(E,E), F = other(E,M). Columns orientation, leftBit, rightBit (18 each). Live uses 12 contact cases. Relative: 72 pair gaps.
- **What is built:** Orientation as `compare(F, turn...)`; slot probes hE0-hM2 [028]; the Cost formula sX, sY, crossA, crossB. Paid steps: Cost's formula 2; `rare` 1 [031]; `grant` 1 [033].
- **What is judged:** Anchors 8, Cost 14, Crossing 21, Depth 9, Live 10, Relative 9 = 71 [028 to 042]. Banks: each file has 64 compile-and-cover judgments (Menu0000 56 prove and 8 refute; Menu0064 and Menu0128 58 and 6) [043 to 046]; all 64 files together have 4,096, of which 184 are `refute covers`.
- **In Lean:** None on this list (the Lean is in `proof/`).
- **What result of the study this carries:** `Result.md`, section 4 and the 4,096-menu table: "184 | 3,912 | 4,096". The programs match: 71 judgments, class counts 3, 9, 18 [028], 3, 4, 6 [034], and 184 refutes.
- **What the programs show that the report does not say:** Menu files carry no depth data; the depth counts 50, 1,264, 1,542, 1,038, 18 are not in them. Depth.obl needs 63 columns, all words up to length 5 [038].
- **Not read:** 61 of the 64 bank files; the long pXXX/cXXX definition lines of the six programs were read once and not rechecked.

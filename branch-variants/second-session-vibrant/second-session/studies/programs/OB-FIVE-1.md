# OB-FIVE-1: Lean files named by the FIVE package

The list has four Lean files and no `.obl` program. So no form of the language and no dictionary word is used, and no file counts paid steps. All four have 0 `sorry`, 0 `axiom` declarations, 0 `native_decide`. Nothing was run. The `.log` receipts the reports cite are not in these study folders.

## 3-studies/exchange-and-witnesses/five-01a290db
- **What the programs are:** `proof/Probe.lean`, 134 lines, 14 theorems (12 by `decide`, 2 by `rfl`). Imports `Obelisk`; uses `R`, `Bq`, `Bqinv` from FourStates.
- **What is declared:** labels 0..3 as two Boolean rails. x, y, z odd (1, 3); e, b even (0, 2). Words are integer lists (contact, inverse or merge, and position).
- **What is built:** `R` = (meet, join); `B(a,b)` = (2a−b mod 4, a); the words; a current-state rule; an abstract block update `stepC`.
- **What is judged (In Lean):**
  - Five-contact copy, on 8 inputs: (1,1,s) or (s,3,3), s = x⊕e⊕3, and running it again changes nothing [001]. Output equality recovers y.
  - Current-state rule and word `U B₂ R₂` reach the same stable triple, s = x⊕e⊕y [002].
  - 13-letter word with spare 3; 17-letter word with any odd spare (16 inputs).
  - `stepC` is idempotent and satisfies the braid relation.
  - A six-contact word writes "y = z" as 1, else 3, into slot three [003].
  - Smaller: `R B⁻¹ R` gives 3 second on unequal pairs; `R` keeps or swaps by left label 1 or 3; only `R` on {0,2} loses even labels (two); a spare-3 word returns (a,b,3); guarded crossing reaches any first label in three steps.
- **What result this carries:** `Report.md`: "Both finite statements are checked in Lean." Same statement. For copying, Lean checks one word. The report's "Consequently the position of the single unmatched record determines y for every successful word" is written proof only. Shortest length and the asynchronous maxima are not in Lean.
- **Beyond the report:** the six-contact encoder is not in `Report.md`; `studies/i06.md` states it (Lean does not check "shortest"). The return word matches `studies/o05.md`, which names only inputs 103 and 303; Lean also covers b = 2.
- **Gap:** no theorem links `stepC` to the 13-contact word. The report's "This induced operation is idempotent and satisfies Yang–Baxter" joins them in prose.
- **Not read:** most of the 50 study notes (read i06, o04, o05, o07, o10, s09, s10, t06).

## 3-studies/memory-and-records/context-1220
- **What the programs are:** `Encounter.lean`, 81 lines, 7 theorems. Imports `ObeliskV6.Bridges.FourStates`.
- **What is declared:** all 64 label triples on a three-site path; an edge is live when `B²` changes the pair.
- **What is built:** moves with middle or outer pivot; `hit` (some two equal); `phase` = 2·hit + (both live); `S` swap and `D` compare-with-input.
- **What is judged (In Lean):**
  - Live means opposite parity (16 pairs).
  - Every live move keeps a live edge, shifts phase by 1 or 3 mod 4, and the other pivot undoes it [004].
  - On mixed triples, hit is phase ≥ 2.
  - Replies (m, m XOR c) transform by `D∘S` (middle) or `S∘D` (outer); twice complements both.
  - For any relation: with a readable next answer and a successor everywhere, two-step complement is equivalent to that exchange [005]; with no successor choice, the same holds on consecutive readings [006].
- **What result this carries:** `README.md`: "c′ = 1−c      m′ = m XOR c      m″ = 1−m". Same statement. "Seven Lean checks cover the three-site calculation and response identities" agrees.
- **Less than the reports:** the graph theorem (frame-free phase iff odd vertex count and zero cycle sums), the counts 4 versus 6 and 4 versus 2n, and `Protection.md` are not in Lean. `Cycle.md` says so for the graph theorem.
- **Not read:** `Protection.md`, the 30 notes, the scripts.

## 3-studies/otherness/wiring-01a290db
- **What the programs are:** `proof/Probe.lean`, 249 lines, 21 theorems (10 by `decide`, 11 by hand). Imports `Obelisk`.
- **What is declared:** y odd, h even; stable output O = (1,1,h) or (h,3,3); receiving D = (y,h,y); letters ±B₁, ±B₂, R₁, R₂; six two-copy states for each y.
- **What is built:** contacts, including edge 1–3 as a swapped contact; a next-step rule; charge (XOR of rails); linking reading; bracket and cross over ports.
- **What is judged (In Lean):**
  - Crossing changes pair charge by (1,1) exactly when linked; `R` keeps it.
  - Only one chain letter leaves O and keeps the copies [009]. Four-step cycle; D is three steps away, not one or two; no Boolean function of the triple tells the two visits apart.
  - Predecessor plus no-undo force the whole rule [008].
  - Missing either chain edge, deterministic memoryless recurrence is impossible [007].
  - Reflection identity on 16 pairs; adjacent cross vanishes exactly at u = y on O and on all four chart directions at D; a shared square over `Port Rat`.
- **What result this carries:** `Report.md`: "Edge 2–3 is necessary for y=1. Edge 1–2 is necessary for y=3." Same statement. One difference: Lean `need_edge` also requires a detour move from both D states, reached or not, so its hypothesis is slightly stronger than the prose.
- **Less than the report:** the one-bit repair (bits 0,0,0,1,0), "minimum extra storage 1", all-connected-graphs formation, and the 1,296-table enumeration are computation only.
- **Not read:** `studies/w01`–`w10`, `Studies.md`.

## 3-studies/whole-picture-and-reviews/whole-map-1220
- **What the programs are:** `Lift.lean`, 26 lines, 4 theorems. Imports `Shears` and Mathlib `Linarith`.
- **What is declared:** integer triples with (a,b,c)(A,B,C) = (a+A, b+B, c+C+aB).
- **What is built:** `turn(a,b,c)` = (−b, a−b, c + b(b−1)/2 − ab).
- **What is judged (In Lean):** 2·tri(n) = n(n−1); turn respects products [010]; three turns are the identity [011]; central elements are fixed.
- **What result this carries:** `Bridge.md`: "that T respects multiplication, T³ is the identity, and T fixes every central element." Exactly the same.
- **Much less than the rest of the report:** the four sign records, "This forces i=j=1", profile counts 32,32,32,8, the two extra bits and the two-row obstruction are not in the Lean file. The Drive note says "The full proof is in the archived Lean and written derivation". For the record split, only the written derivation (and finite checks) carries it.
- **Not read:** the other notes beyond `Bridge.md`, `corrections.md`, `formal.md`.

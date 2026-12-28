# OB-MULTI-10

## 3-studies/exchange-and-witnesses/admissible-operations/enacted
- **What the programs are:** No `.obl`. Nine Lean files in `replay/`: Generation (`Probe`), Capacity, Compulsory, Reentry (`dec18-synthesis`), GateOrder, Exclusion, Witness, Origin, Interference. Byte-identical copies of earlier studies' proofs. The study's own theorems are in `enacted/Probe.lean` (same bytes as `encounter/compiled/Enacted.lean`; see next part).
- **What is declared:** Abstract symmetric yes/no tables with silent diagonal; an 8-position frame with rows 102,121,193,130,34,211,167,108; small graphs.
- **What is built:** Writes, mostly XOR of actor into target. Paid step appears as `Obelisk.BinarySign.crossing`. Recovery goes through one outside lemma, `Obelisk.recovery_iff_constant_on_fibres`.
- **In Lean:** `sorry` 0, `axiom` 0. `native_decide` 0 except Interference (14).
  - Generation (51 theorems): novelty equals a lost common probe; line limit forces XOR partners; at most 2 of 8 targets copy. [001-003]
  - Capacity (36): passing all quartet tests equals XOR shape; XOR is forced under symmetry premises. [004-006]
  - Compulsory (27): the veto stalls; order costs one observation. [007-008]
  - Reentry (13), GateOrder (18), Exclusion (26), Witness (31), Origin (22): finite collisions, matching repairs, and generic implications with their laws assumed. [009-018]
  - Interference (10): pending contacts are not fixed by graph plus charge masks. [019-020]
  - Imports `Obelisk`; Capacity only that, Generation also Capacity, Interference `Endogenous`, the rest `Supply`.
- **Report:** Each file carries its source study's `RESULT.md` (or `Interference.md`), mostly as that report says, sometimes less:
  - `dec18-synthesis` reports five colliding records among 538 rows; Lean has one pair.
  - `blocking`-style minimality and censuses are outside these files.
  - `order-gate` `silentOnly` assumes its six facts; the finite certificate is in scripts.
  - `exclusion` `criterion` assumes the bridge property; the report says so.
- **Beyond the report:** Interference's check bounds how soon every other pending contact's comparison closes (14 steps), whether or not it fired. `testBit` and `noRestart` are near-trivial despite their place. No contradiction found.
- **Not read:** `Supply`, `Endogenous`, `Obelisk` imports. The logs and scripts the report links are not in this folder; sibling ones were not opened.

## 3-studies/exchange-and-witnesses/admissible-operations/encounter
- **What the programs are:** No `.obl`. `Probe.lean` (Encounter) plus compiled Generation, Capacity, Blocking, Enacted, importing in that chain. Capacity and Generation repeat the replay files.
- **What is declared:** A table B on any set C: symmetric, silent diagonal, rows closed under XOR, sometimes separated. Examples use four-bit masks.
- **What is built:** The "hull" of participants S: charges whose answers S's answers determine.
- **In Lean:** `sorry`, `axiom`, `native_decide` all 0.
  - Encounter (32): hull = silent to the jointly silent = fixed by symmetries fixing S; a proper closed invariant set around a positive pair equals its hull; hull decodes from the survivor iff line limit. [021-023]
  - Blocking (38): a charge represents the blocking pattern iff XOR (neutrality, Room, movement); copying's parity is not recoverable. [024-025]
  - Enacted (31): every blocked rival can return iff XOR; no single fixed helper suffices. [027-028]
  - Generation, Capacity: as above. [026, 029]
- **Report:** `RESULT.md`: "there is a unique proper region". `uniqueProper` gives uniqueness; `memberInside`, `idempotent` and `hullFixed` give the hull's properties. Same statement, provided the hull is proper. "Lean 4.36.0 checks 32 new theorems": the count matches. Policy censuses (13 of 256) are not in Lean.
  - `blocking`: "Six binary dimensions are minimal". `sixRequired` proves only that a 6x6 Gram map is injective.
  - `enacted`: both helper orders work with 1 first; the four others fail. `firstOnly` shows only one failing order.
- **Beyond the report:** nothing significant.
- **Not read:** `previous/`, `prior/`, `replay/` (not listed), logs and scripts (not in the folder).

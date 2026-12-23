# OB-RECUR-6 cards

All 53 listed files read. Nothing run. "OB n" means record OB-RECUR-6-n.

## 3-studies/obl-language/exchange-concordance-285a9
- **What the programs are:** 24 independent `.obl` files in the 32-word form (`model`, `case`, `read`, `prove`, `refute`). Exchange, Handed, Passage (three-colour hands); HistoryTick, ToContact, ToHistory, TwoHands (12-case coordinate changes); Color (2), Receive (4), Neighborhood (3), Population, Trace (rule and memory tables); small controls.
- **What is declared:** finite tables over 2 to 545 cases. Color: 545 and 96. Population: 418. Neighborhood: 64. ThreeMaps: 27.
- **What is built:** XOR (`other`) and paid products (`change`). TwoHands has 5 products, Exchange, ToContact and ToHistory 3 each, HistoryTick 0, Neighborhoods 36, 53 and 51. Handed multiplies signed words (`word`, `enact`). Passage uses `compile`, `braid`, `reversible`.
- **What is judged:** `covers` (does a reading fix a target), `force`, `derive`, `build`, `cancel`, `switch`, `compile`, `reuse`, `reversible`, `perp`, each as `prove` or `refute`. [001-033]
- **In Lean:** no Lean file on my list. The folder's `proof/` holds four. Three restate Exchange, Handed and Passage judgments. ExchangeDirect adds a period-6 law and a "must distinguish all colours" theorem.
- **Result carried:** I found no prose report. The folder has only `Dictionary.md`, and a name search of the collection's Markdown found no statement of these tables.
- **What the programs show:**
  - Color: lip plus a three-valued signal fixes the answer. No one-bit recoding of the arriving colour does (all 8 refuted). In the 545 file, colours 1 and 2 merge. [001, 003]
  - TwoHands: 5 products, and 5 cancellation certificates. My inference: 5 is minimal. Likewise 3 for ToContact and ToHistory. [029-033]
  - Receive: coarser own-history readings are refuted level by level. [023, 026]
- **Weak judgments:** Neighborhood `covers` uses all six bits of 64 distinct cases, so it cannot fail; no rule table is checked. [016-018] Exchange's `force(enabled,1,clash,0)` is true by construction. [008] Each last Receive `past` reading is distinct on every case. Trace's `x3` equals `trace`.
- **Not read:** nothing listed.

## 3-studies/whole-picture-and-reviews/audit-observation-29159
- **What the programs are:** Pair, Tick, Profile0-5, Seed1-5 (Seed4 in 2 parts, Seed5 in 5), Sources.lean. `.obl` files are independent gate circuits against expected tables.
- **What is declared:** Pair 2 cases. Tick 8. Profile width w: 2^(w+2) cases (4 to 128). Seed width w: 3, 10, 36, 136, 528 states, split in files of at most 128. My reading: counter n with countdown k at most n.
- **What is built:** XOR and `change`. Seed uses 3w-1 products; Profile 2w; Tick 2.
- **What is judged:** 137 `force` judgments that an output equals its table (Pair 3, Tick 3, Profile 33, Seed 98). Pair also has 2 `covers` and 2 `perp`. [035-043]
- **In Lean:** Sources.lean imports StandardComplexity. No theorem; `#check`/`#print` only. 0 sorry, axiom, native_decide. [034]
- **Result carried:** `README.md`. "At width w the charged generator now has 3w−1 AND and 5w−1 XOR gates." My counts of the programs match for w=1 to 5; the controller's 2L products and Tick's 2 AND, 4 XOR match too. "All seven judgments" matches Pair.obl. The programs say less: widths up to 5, not all w. Entropy values (.080793 bits) and the 3580/2560 AND run costs are in no `.obl` file.
- **Contradictions:** none found.
- **Not read:** Replay0-5 and Terminal0-5 are in the folder but not on my list.

## 3-studies/whole-picture-and-reviews/higher-frontier-dec18
- **What the programs are:** 10 Lean files, no `.obl`. 113 theorems. 0 sorry, 0 axiom declarations, 0 native_decide (several use `decide +kernel`).
- **In Lean:**
  - Control, JunctionControl (import Obelisk): only print axioms of 12 and 5 library theorems. [044-045]
  - Probe (Obelisk, 9): four intensity probes separate the guarded rotations; a collision; signed-record necessity. [046-047]
  - foundation/Models (Obelisk, 13): given the exchange axiom on three distinct points, two register programs, the quaternion law, their classification. [048]
  - foundation/Probe (Obelisk, 42): same future iff same quaternion code is equivalent to three common doubles, a return, and AA detectable. [049-050]
  - foundation/Signed (Obelisk, 5): signed words commute iff cross parity is 0. [051]
  - otherness/Common (Obelisk, 27): common double alone gives 17 classes, return after length 5, equivalences for return. [056-057]
  - twist/Circuit (imports Exchange, 5): a 345-operation word performs S and restores borrowed registers. [052-053]
  - twist/RegisterTable (SmallRegisters, 3): a mask table satisfies the return recurrences. [054]
  - twist/Routes (Response, 9): a route is nontrivial iff its indices take exactly two values. [055]
- **Result carried:** `Proof.md` ("Lean proves the trace-panel separation on the guarded rotation list...") matches Probe; signed 48-state and all-size claims are outside Lean. `foundation/README.md` ("D, R and L hold if and only if...") matches. `Composition.md` matches Models and Signed. `otherness/Return.md` matches Common; that 16 or 17 futures are attained, and the count 256, are not in Lean. No report here states the three twist files.
- **What the programs add:** Models builds AND from the exchange operation; the foundation notes do not mention it. Circuit's `trace` ignores its device argument, so "twisted and untwisted writes agree" holds by definition. [053]
- **Not read:** nothing listed. The twist imports are not in the folder.

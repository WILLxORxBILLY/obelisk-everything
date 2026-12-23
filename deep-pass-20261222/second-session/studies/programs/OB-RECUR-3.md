## 3-studies/memory-and-records/continuation-readout
- **What the programs are:** 11 Lean files, no .obl. They import local modules and Obelisk/v7 modules.
- **What is judged:** kernel theorems. Ids below are OB-RECUR-3-0xx.
- **In Lean** (0 `sorry`, `axiom`, `native_decide` in all 11):
  - no-trace: a rule drops a link whose ends have equal closed neighborhoods. It is idempotent. Four 5-site inputs end in one graph; recovery needs a one-to-one tag [001-003].
  - recursive/Bias: for every rate p in (0,1), a full-support law reproduces itself under every fixed tie schedule. It breaks erasure if p is not 1/2 [004-005].
  - recursive/Probe: the d-level pairing reader needs exactly 3^d tags. An erasing parent forces the fair child. A 4-site exchange cell runs the scanner [006-008].
  - origin: with one simplicial vertex, a single next link count means a complete graph; four-step loops [009-010].
  - otherness: clique-of-four extension has no joint third; least disagreement completion [011-012].
  - paired: four cross contacts needed and enough; 16 and 4 lower bounds; absolute frame unrecoverable [013-015].
  - sharing: laws with one pooled record form a one-parameter family x in (0,1) [016-017].
  - single: local gate identities and "a blind merge cannot be undone" [018-019].
  - synthesis/Reach: every completion profile is reachable while the graph returns [020-021].
  - triangle: C76 is nontrivial on H iff ab != c and ba != c [022].
  - whole-theory/Joint: any n first-pair decisions above any profile; independence; 6^n [023-025].
- **Report:** each folder's README (synthesis/Review.md). Headline statements match.
- **Less in Lean than in the report:** single's main in-place elimination theorem and completion-only impossibility are written only. no-trace proves "three direct tests" only among the four candidate pairs, non-adaptively. Biased laws at arbitrary depth, Reach's intermediate-table failure and Joint's length and reversible-cost formulas are written. finiteSpace states finiteness, not 2^n.
- **Not read:** none of the 11.

## 3-studies/memory-and-records/endogenous-285a9
- **What the programs are:** 1 Lean, 18 .obl (32-word form: `model`, `read`, `prove`/`refute`). Independent of each other.
- **Built:** only Tile uses `port`, `compare`, `turn`, `other`. Contact uses `other`, `change`.
- **Judged:** 68 judgments: covers 28, perp 22, force 11, build 5, cancel 2.
  - Contact: XOR is free; XOR, AND, OR cost one change [029-030]. Indivisible [031]. Order [032]. Site [037]. Tile: three turn-pairs return the pair; no paid step [038].
  - Phases2-8: cases are every phase of cycles of length 1..n (3 to 36 cases). 2n-2 future reads separate them; 2n-3 do not [033-034] (I checked the tables as text).
  - Profiles1-6: 2^n cases (2 to 64), c_j(u_i) = [i AND j = 0]; each of the n atom reads is indispensable [035-036].
- **In Lean** (FutureDistinction, imports Std, 0/0/0): distinct dates have distinct futures for the 2^k pulse; Rule 90 site +1 fires at 2^k-1; no finite machine generates it; arrival composition laws [026-028].
- **Report:** Bridges.md, Physics.md. No prose names any of the .obl files that I found.
  - Indivisible matches Bridges' two-mark table.
  - Site is the one-seed light cone, 31 sites by 31 times. It is not literally Bridges' set of odd marks.
  - Lean proves neither Bridges' M = T/2-1 recovery matrix nor its indivisibility, and not Physics' horizon bound p-2.
- **Beyond the report:** Phases states a sharp 2n-2 observation count for all cycles up to length n. No report here says it.
- **Not read:** none.

## 3-studies/obl-language/exchange-concordance-285a9 (my 8 files)
- **What the programs are:** Lean Exchange, Handed, Passage are certificates for .obl files of the same names (read for context); ExchangeDirect is free-standing. .obl: Adaptive, All2-4.
- **Judged (.obl):** 16. Adaptive: neither fixed pair of reads suffices; `branch` does [046]. All2-4: the result needs every input bit [047-048]. `complete = change(...)` (1 to 3 paid) is declared but no judgment uses it.
- **In Lean** (0/0/0):
  - Exchange (20 theorems): on the six unequal color pairs each next color depends only on the partner; "move" is not free; odd cycle unsatisfiable [039-040].
  - ExchangeDirect: the step has order 6, swaps at 3; the message must be injective on 3 colors [041-042].
  - Handed (17): 12 signed words; rotor sign determines the mover, "square" does not [043].
  - Passage (17): 12 histories; classes 6, 12, 2; reuse fails for missing color and for color plus order; reversibility [044-045].
- **Caveats:** readings and records in the certificates are literal tables. Handed's sign judgments are not recomputed from the word products. Passage proves a reusable 6-class record, not that it is the coarsest.
- **Report:** none. The collection and the package zip hold only Dictionary.md for this study, identical to endogenous-285a9's.
- **Not read:** the other .obl models (other lists), except All5 (head only), Choice, Audit, Exchange, Handed, Passage.

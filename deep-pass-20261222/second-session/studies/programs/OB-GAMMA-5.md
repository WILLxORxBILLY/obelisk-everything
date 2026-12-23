# OB-GAMMA-5 cards

28 files. 26 read in full, 2 in part (Closure.obl, Ports.obl). Nothing was run. Evidence ids are OB-GAMMA-5-NNN.

## 3-studies/exchange-and-witnesses/gamma-witness-01a2913b
- **What the programs are:** 11 flat `.obl` files (`model`, `case`, `read`, `prove`/`refute force`). None imports another.
- **What is declared:** 8 ports B-J with a symmetric comparison table. Cases: Clockless 97 starts; Frame, ClosedFrame, Closure, Incoming 119 interactions; Seven 97; Selection files 32 policies; Depth/Persistent/UnknownTest 23/46/95 rows. Most columns are given tables.
- **What is built:** `other`, `compare`, `change`. Paid: Clockless 2 [001], Frame 1 [007], Depth/Persistent/Unknown 1/3/5, Selection 50; the rest 0.
- **What is judged:** Clockless, ClosedFrame [002]: nothing. Frame: 1 prove (no sender is silent to both B and F). Depth/Persistent/Unknown: each 1 prove, 2 refute (the pair separates, neither alone) [006, 011, 017]. Incoming: 55 prove, 64 refute on the event's own actor [008, 009]. Closure: 316 prove, 26 refute, B,F and E,F records [003-005]. Selection: 5 and 5 [012]. SelectionAgain: 9 prove, 41 refute [013, 014]. Seven: 119 prove [015].
- **In Lean:** none on this list.
- **What result this carries:** Report.md: "The .obl compiler checks incoming force, selection, selection with retained comparisons, crossing evidence, and all active positives with seven labels." They match, on host-supplied tables. No program states a minimum (3, 4, 7), a basin or a search.
- **Beyond the report:** (1) Under B,F or B,J every policy passing the second test takes choice 0 (E) at class 11; the endpoint alone forces 1 (I). (2) Seven.obl's marked sets partition the 97 starts into 42 groups (5 singles, 21 pairs, 14 triples, 2 fours); the seven labels are not in the file. (3) Closure refutes 12 own-actor questions in each record, plus E at events 28 and 39 under B,F only, as the report says. (4) The 23/46/95 files judge codes for report table rows 1-3 (my match of counts and formulas); rows 4-5 have no program. No contradiction found.
- **Not read:** Closure.obl lines 201-551: the same pattern (marked arrival set, then 1-3 force lines), 119 k9 and 119 k12 events. Probe.lean is not on this list.

## 3-studies/exchange-and-witnesses/port-holonomy-3e80
- **What the programs are:** Port.lean (general proof) and Ports.obl (one concrete instance), independent.
- **What is declared:** 10 ports: an 8-port path A-H and a pair U-V. All 1,023 nonzero profiles p1-p1023. Four probe profiles for the last block.
- **What is built:** `turn` (4,099 uses), `other`, `compare`. For each p: both sides of crossing [257,258] = [258,3], each differenced with a listed profile. Three return words. One `change`.
- **What is judged:** 2,049 `prove covers(zero,…)` (2,046 crossing, 3 returns) [020]; `build` of the OR refuted at 0, proved at 1 [021].
- **In Lean:** imports Obelisk.Recovery, Mathlib group basics. 23 theorems; 0 sorry, 0 axiom, 0 native_decide. With the triangle rule, equal-endpoint positive walks agree and returns are idempotent [018]. With F19, sum = addition, x+x = 0: same endpoint and first-activity bit give the same memory effect [019]. Also crossing keeps the bit; a supplement recovers it iff it separates the two values; a marked state cannot come from an injective idempotent; in a group returns are 1.
- **What result this carries:** Proof.md (First Mark, Irreversible Return). Lean states them. Proof.md says Ports.obl "checks one concrete crossing on all 1,023 nonzero profiles, three returns and the two-input nonlinear OR calculation."
- **Where the program says less:** it has no memory effect, only profiles. `covers(zero,x)` asks only that x be constant. If a profile is read over the ports (as in standing-cross Proof.lean), all ones passes too, so this is weaker than equality. That is my reading; no certificate for Ports.obl is in the folder.
- **Not read:** Ports.obl lines 201-5093. Lines 6-1028 define p1-p1023; 1029-5120 are four lines per profile per side pair (l, r); script confirmed all 1,023 use the same target on both sides.

## 3-studies/exchange-and-witnesses/standing-cross-3e80
- **What the programs are:** 5 `.obl` (Binary, Crossings, Plane, Returns, Table) and 4 Lean files. Proof.lean is the certificate of Plane.obl (15 judgments, matching). Fusion imports Port.
- **What is declared:** Plane, Table: ports A, B comparing. Binary: 5 truth rows. Crossings: 36 rows. Returns: 5 words.
- **What is built:** c = `turn(b,a)`; `compare`, `derive`, `build`. Crossings and Plane each `build` an OR with 1 product.
- **What is judged:** Binary: 1 prove, 2 refute [028]. Crossings: 2 build, 2 force; the ever-active mark agrees across the crossing, the tick parity does not [029]. Plane: 5 covers prove, 1 refute, 1 derive, 6 force, 2 build [030-032]. Returns: 1 refute covers, 1 derive prove, 3 derive refute [033]. Table: only `prove covers(z,z)` [035].
- **In Lean:** Fusion (7 theorems): closed menus contain a+b; finite monoids are directly finite; with full F19 and direct finiteness, one fusion bab = c at c makes equal-endpoint words equal in effect [022]. Sharp (10): the plane menu is closed iff c is included; a natural-number memory satisfies every crossing and one fusion yet keeps a return [025, 026]. Proof (27): imports ForceDictionary, StandardComplexity [023, 024]. tmp/Check: 4 `#check`, no theorem [027]. All: 0 sorry, axiom, native_decide.
- **What result this carries:** Report.md. Single Fusion and Countable Escape are stated in Lean as written. The `.obl` files state finite instances only. The report itself says the menu force call "would be circular": `closed` and `primitive` are the same list. Counts 12, 8, 4 are not in Binary.obl.
- **Not read:** nothing.

## 3-studies/memory-and-records/retain-01a2915b
- **What the programs are:** one Lean file, proof/Probe.lean, importing Obelisk. 10 theorems; 0 sorry, axiom, native_decide; finite cases use `decide +kernel`.
- **What is declared:** four labels (two rail bits), triples of them, one carried seam bit.
- **In Lean:** contacts F and C act on 8 sector states; three readings recover the state; a fixed nested word returns x, y and flips the bit [036]; so no decoder gets the bit without it; on all 64 triples the nested word adds the product of the two adjacent linking bits [037]; chart pairs are interior iff chi = 1; two polarized words read parities 010 and 101.
- **What result this carries:** Report.md: "The nested commutator returns every label and adds precisely the product of the two adjacent electric–magnetic linking bits." Lean states this. It states less than the report: no 64-element count, no six starting triples, no 32-element counterexample, no 128 model.
- **Not read:** nothing.

## 3-studies/otherness/gamma-force-01a2913b
- **What the programs are:** lines.obl (older word form: `line`, `compose`, `reuse`), Lines.lean (its certificate), Join.lean (separate general lemma).
- **What is declared:** 3 ports, only A-B comparing; 6 oriented lines; one reading `compare(B,lines)`.
- **What is judged:** 1 prove compose, 3 refute compose, 1 refute reuse [040].
- **In Lean:** Join (imports ForceDictionary; 2 theorems): composability is one-way; a line is determined by which lines may follow it, if at least one may [038]. Lines (6 theorems): the certificate for `refute compose(bc,ab)` is only `2 ≠ 0` [039]; for prove compose it is a general port identity. 0 sorry, axiom, native_decide.
- **What result this carries:** the folder has no report. gamma-compose Report.md says this study "tested composition and reuse" and omitted that the compiler rejects partial actions in `compile`. gamma-support Concordance.md calls it "Force and composition", but lines.obl has no `force`. I found no prose for the Join.lean lemmas in those two places.
- **Not read:** nothing.

## 3-studies/otherness/gamma-half-01a2913b
- **What the programs are:** Probe.lean, imports Obelisk. 31 theorems; 0 sorry, axiom, native_decide.
- **In Lean:** rational 2x2 traceless tests. With A² = 1, PQP = P/2 iff tr(AB) = 0 [041]. From N² = 0 (nonzero) and interior J: a pair with the half law both ways, no square root [042]. Three excitations give the same cross but half in one case and 4/5 in another, so no decoder from the cross. Stability of B under conjugation by A forces half. The cross returns to J's line iff tr(NJ)² = -J.sq [043].
- **What result this carries:** Report.md: "The two fields admit a construction of the half law without Ising." Lean states the construction and collision. The uniqueness M = LNL for any associative algebra is written only (the report says so).
- **Not read:** nothing.

## 3-studies/otherness/gamma-logic-01a2913b
- **What the programs are:** Probe.lean, imports Obelisk. 26 theorems; 0 sorry, axiom, native_decide.
- **In Lean:** an interior J swaps the two orbit rays and gives an operation obeying OneLaw [044]; the flows (I±aN) give a harmonic pair; among 16 XOR/swap terms exactly x + sx + sy is idempotent, invertible in y and active [045]; it is Bq; six future classes separated on all mixed triples; projective commutation forces a = 0, bc = 1 [046].
- **What result this carries:** Report.md: "The earlier proof assumed a new unordered test and its invariance. Both can be conclusions." Lean states the core steps. Not in Lean: the 203 partitions, the 720 permutations, the split/quaternion eight-case classification, the identity-update countermodel.
- **Not read:** nothing.

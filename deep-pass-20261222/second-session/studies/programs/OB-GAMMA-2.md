## 3-studies/exchange-and-witnesses/gamma-growth-01a2913b
- **What the programs are:** `physics/defect4.obl`, `physics/defect5.obl`. Truth-table form (`case`, `read`, `other`, `change`, `covers`, `force`). Independent of each other.
- **What is declared:** 256 and 1024 preparation pairs (x, y) on cycles of 4 and 5 sites. Columns are the index bits.
- **What is built:** neighbour differences of x and y; "y equals x"; "y is the complement of x"; their `other`; site-by-site agreement of the differences. Paid `change`: 12 and 15.
- **What is judged:** 4 each. A constant record does not cover "equal or complement" (refute). The difference lists cover it. Difference agreement forces it to 1, disagreement to 0. [001-004]
- **In Lean:** no file of this list.
- **What result it carries:** `physics/Report.md`: the kernel "verifies the complement-or-equality identity and refutes covers for the uniform midpoint record". The program states less. It has no signed operator V, no midpoint U, no two-pass W. The "midpoint record" is `zero`. The n-1 repair bits are not stated.
- **Beyond the report:** nothing contradicts it.
- **Not read:** nothing of these two files.

## 3-studies/exchange-and-witnesses/gamma-joint-01a2913b
- **What the programs are:** `Demand0/1.obl`, `Policies0/1.obl` (tables, two wirings); `Orbit.obl`, `Sample.obl` (port form: 8x8 `compare`, `other`, `braid`). No file uses another's output by name; the tables come from the host.
- **What is declared:** Demand: 52 cases, 80 columns. Policies: 32 policies, 18 preparations in each of 3 tests, 5 choice bits. Orbit: 248 profiles, 119 actor-profile pairs. Sample: 36 pairs.
- **What is built:** Demand: componentwise "a ≤ b" (79 `change`). Policies: three 18-fold products (51 `change`). Orbit: 357 braids, 3,927 comparison reads, no `change`. Sample: one braid, one read.
- **What is judged:** only Policies: 10 each (9 prove force, 1 refute force). Wiring 0: the demand-list test forces all five bits to 1 (policy 31); the port test leaves one free. [009-011] Wiring 1: same shape, policy 30. [012] Demand, Orbit, Sample: none. [007-010, 014]
- **In Lean:** `Probe.lean`: period three; fixed only at 00; at most one open actor per receiver, from listed degree consequences; that actor is recoverable; a least-element lemma; a deficit bound. 0 sorry, 0 axiom, 0 native_decide. Imports Obelisk, Obelisk.Readings.Reciprocity. [005, 006]
- **What result it carries:** `Report.md` §2 and §4. Lean proves uniqueness from the consequences, not from the guard. Policies states the §4 selection over host tables. The report's "Native change and other operations compare every ordered rival pair" is true of Demand, but nothing is judged. Orbit asserts none of the head profiles, the return, or the guard values.
- **Beyond the report:** `forward_links` multiplies complementary columns (77 against 69; 37 against 39), so it is zero everywhere. That matches "None" for forward links. No judgment says it.
- **Not read:** Orbit lines 201-4616: the rest of the profile and pair definitions, then per pair 8 reads, 3 times (braid, 8 reads), and one `live` read.

## 3-studies/exchange-and-witnesses/gamma-order-01a2913b
- **What the programs are:** one Lean file, no `.obl`.
- **What is declared, built, judged:** nothing in `.obl`.
- **In Lean:** `Probe.lean`, 19 theorems, imports Obelisk. On all 64 four-label triples the two double contacts commute; no decoder of the output recovers the order. [016] For any responses with s(r_i)(r_j) = r_(2i-j): the two orders satisfy the same equalities of generated terms exactly when r8 = r0 [015]; equivalently the first two places agree after eight right crossings [017]; closure at four forces indistinguishability; r8 = r0 gives period 16. An arithmetic lemma: m divides 64 and 144 implies m divides 16. 0 sorry, 0 axiom, 0 native_decide.
- **What result it carries:** `Report.md` §1-2: "The original active crossing erases the order exactly" and the eighth-use theorem. Same statements. Less for the rest: the index law is assumed, not derived from the three actor equations; the 12-label minimum, 24 states, central Z and the quaternion quotient are not in Lean. Only the arithmetic step of the m = 16 result is.
- **Beyond the report:** nothing found. `Evidence.md` states this scope.
- **Not read:** nothing of the file.

## 3-studies/exchange-and-witnesses/gamma-query-01a2913b
- **What the programs are:** `Actor`, `Both`, `Candidates`, `Closure`, `Compact.obl`; port form (Actor, Closure) and table form (the others).
- **Declared and built:** Actor: 10 ports, 20 contacts; `produce`, `turn`, `compare`, `other`; builds six added profiles. Closure: 518 products, then 528 x 4 filters `other(turn, produce)`. Candidates: 46 cases (no new port, or one of 45 pair sums); 9,543 `change`. Both: 512 sender cases, host columns. Compact: 3 cases, 1 `change`.
- **Judged:** Actor, Closure: none. [024, 029] Both: 5 (2 force, 2 refute covers, 1 prove covers). [025, 026] Candidates: 116 prove force. [027, 028] Compact: 12 (8 force, 2 refute covers, 1 covers, 1 `build` at cost 0). [030, 031]
- **In Lean:** `Probe.lean` (4): generated profiles keep q = 1; two silent ones have no generated sum [021]; a separator lemma; two labels needed [022]. `Compact.lean` (14) and `Six.lean` (12) certify evaluated tables [019, 020, 023], not the expressions; imports ForceDictionary, StandardComplexity. All: 0 sorry, 0 axiom, 0 native_decide.
- **What result it carries:** `Report.md`. Candidates states "only G+H" and "G+D leaves no move". Compact states the two-bit reduction. Both states less than "All 512 pairs pass": `repeatable` is an input column of 512 ones. Closure asserts neither 28 profiles nor five sends. Five product nodes being necessary is not in Six.lean.
- **Not said by the report:** `jointReady` and the matrix-return checks use pair (B, C). Its contact `e0x1` is zero in all 46 cases [029]. So `force(blank,0,jointReady,0)` holds trivially, and the rotation terms vanish: 110 of the 116 judgments test no real crossing. `force(alone,1,nowa10b8,1)` holds by definition of `alone`. The general obstruction rests on the Lean lemma, not on this program.
- **Not read:** Candidates lines 201-21488 (guard thresholds in five blocks, for six orientation-phases, then ORs); Closure lines 201-2596 (more products and filters).

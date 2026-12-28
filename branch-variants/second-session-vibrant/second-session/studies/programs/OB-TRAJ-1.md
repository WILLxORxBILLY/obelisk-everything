## 2-core-and-proofs/20261222-repo-obelisk-palomar/parity-wyner
- **What the programs are:** 7 Lean files, no .obl. Plain Lean 4 with Mathlib, not the .obl language. Import chain: ParityModel (definitions only) <- Shannon <- ParityFit <- ParityWyner <- ParityWynerTangent <- Solution. Challenge imports Mathlib only and repeats the definitions.
- **What is declared:** noisy parity law on n signs, (1 + rho * product of signs) / 2^n. A decomposition is a finite source W with independent-sign laws that mix back to it. Cost g_n(z) = n * f(|z|^(1/n)), f = log 2 minus binary entropy of (1+a)/2. Tangency function H n a = a*A(a) - n*f(a) (A = inverse tanh).
- **What is built:** the Wyner value is the infimum of the mutual information over decompositions [1]. The file proves it equals the lower convex envelope of g_n minus f(lambda) [8], by a Jensen step [7] and a source that realises any one point.
- **What is judged:** 7 theorems in Challenge, all with `sorry` [2,3]. Solution restates the same 7 and closes each by the proof in the chain [16]. Proved in the chain: envelope reduction [8]; n-1 bits at lambda = 1 [9]; line branch [10]; unique tangent root for n >= 3 [11]; two-branch formula with endpoints [12]; kappa(n)/n tends to log 2 [13]; attainment for n >= 2 [14]. Also Pythagoras and gap lemmas [4,5], Gibbs [15], per-variable limit |lambda| log 2.
- **In Lean:** `sorry`: 7 (all in Challenge), `axiom`: 0, `native_decide`: 0. Counts of theorems: Challenge 7, ParityFit 16, ParityWyner 48, ParityWynerTangent 56, Shannon 5, Solution 7. `Classical.choose` is used for the tangent point.
- **What result of the study this carries:** `palomar/README.md` ("Parity" bullet): mixture exists, minimum attained for n >= 2, unique tangency root for n >= 3, formulas agree at the join, slope per sign tends to log 2. The programs state the same, and more: the n-1 bits, the per-variable limit for every lambda.
- **What the programs show that the report does not say:** `formalization.yaml` says `sorry_count: 0`. That is true of the proof tree, not of Challenge (7). README names Mathlib rev fc4f59e, the lakefile says v4.36.0. Not checked.
- **Not read:** formalization.yaml, comparator.json and lake files were skimmed only. The TRAJ note's numbers (t = 10^-6 bits, C4/V4 bounds) are in a Python log, not here.

## 3-studies/exchange-and-witnesses/compose-contact-29199
- **What the programs are:** 5 Lean files. The folder also holds 24 .obl programs that are not on my list; I opened only Fork.obl and Seam.obl to name the reads. Fork and Seam are generated certificates in the 32-word form (import ForceDictionary, StandardComplexity). V8Core is the v8 core (imports Obelisk.Recovery). Compose imports V8Core. Renewal imports Std only.
- **What is declared:** Fork: 8 cases, reads ready, pulse, mark [20-23]. Seam: 4 cases, reads gate, ready [27-28]. Renewal: 8-vertex graphs as bitmask lists, 16 snapshots, branch graph [8,176,208,209,238,210,188,126].
- **What is built:** Fork target = change(ready, other(pulse, mark)), one paid step. Seam target = change(gate, ready), one paid step. Renewal: ready, uniqueMove, update, twin, chosen = ready AND (pulse xor old edge).
- **What is judged:** Fork 5 and Seam 5, each: 2 refute covers, 1 prove covers, 1 refute build 0, 1 prove build 1 [21-23, 27-28]. Renewal 22: 20 by `decide +kernel` (fork menu is ready and twin-symmetric [25]; 18 edges, three lags with pulse 0 / 1 picking sender 4 / 7 [26]); 2 by cases [24]. Compose 3 [17-19]. V8Core 15 [29-33].
- **In Lean:** `sorry` 0, `axiom` 0, `native_decide` 0 in all five. Every file ends with `#print axioms` lines (Compose 3, Fork 5, Renewal 22, Seam 5, V8Core 14).
- **What result of the study this carries:** `Join.md`: frozen-on-rejection iterates by accepted count; the twin fork cannot be broken by a scalar pulse; a mark three sends back selects, and the next six sends renew it. The programs state the same.
- **What the programs show that the report does not say:** V8Core holds 15 theorems; Join.md uses 4 names. Unmentioned: GF(2) rank bounds (gram, shared) [32], order-blindness [31], backward recovery. The first-visit and E-return histories have the same three-back graph, the H-return differs, so pulse 0 flips to sender 7 there.
- **Not read:** the other 22 .obl programs (Contact 2,572 lines, Renew 2,563, Pair 1,588, Admit 1.3 MB, Original0-6 and Return0-6 near-equal series), so the 18, 154, 23,716 counts are unchecked here.

## 3-studies/exchange-and-witnesses/contact-29199
- **What the programs are:** 1 Lean file, Probe.lean, over the Obelisk library with Mathlib. No .obl.
- **What is declared:** an index type I, rational vectors u and v, a read and a law of ordered pairs.
- **What is built:** 5 theorems in namespace Paired, no paid-step language.
- **What is judged:** `kill` [34]: skew products with three nonzero v force u = 0. `decoder` [35]: equal symmetric parts and a rank-one line difference make the law recoverable. `one_copy` [36]: a fixed one-copy response cannot beat the reference on both of two opposite perturbations. `trigger`, `excess` [37]: the score (1+xy)/2 stays in [0,1] and exceeds 1/2 iff x is not 0.
- **In Lean:** `sorry` 0, `axiom` 0, `native_decide` 0. Imports Obelisk and four Mathlib tactics. 6 `#print axioms` lines.
- **What result of the study this carries:** `Result.md` section 2 (exact criterion) and section 4 (two copies). It says Lean checks the rank-one obstruction, decoder and scalar inequalities. The program states exactly that.
- **What the programs show that the report does not say:** `one_copy` is only the scalar step; the claim that any one-draw response is affine in P is a written argument. The gate law (3) is not in the Lean.
- **Not read:** none of the Lean. Dimension theorem and cylinder recurrence are prose only.

## 3-studies/exchange-and-witnesses/cycle-reuse-01a29159
- **What the programs are:** 3 Lean files. Inside and Six import nothing; Suffix uses Mathlib. Plain Lean, no .obl.
- **What is declared:** Inside: an abstract wire space with free add and paid cross. Six: 12 Boolean variables. Suffix: bits, Walsh sums, an inductive `DagBound`.
- **What is built:** Inside: Gen (raw, plus, paid), Run, Free [38,39]. Suffix: `DagBound` with aff, weaken, split.
- **What is judged:** Inside: `least`, `sound`, `extend`, `simultaneous` [38,39]. Six: `keep`, all 4,096 inputs by `decide +kernel` [40]. Suffix: 2^(n-s) divides every Walsh sum of a DagBound [41]; lower bound n - v <= s [42]; (n-v)+(m-1) <= s from one cheap projection [43].
- **In Lean:** `sorry` 0, `axiom` 0, `native_decide` 0. In Suffix those two words appear only in the header comment (line 14). 8 `#print axioms` lines.
- **What result of the study this carries:** `THEOREM.md`: cost = min dimension of a generated wire space; costs 2, 5, 12, 22 for n = 3..6; n <= 4*3^(h-1). Inside matches the closure argument and Six matches the six-point step. The costs and the bound are not in any program on this list.
- **What the programs show that the report does not say:** the Suffix header claims "every s-AND circuit". The theorem is only about the inductive `DagBound`; the link from real circuits is not proved. `suffix_only_bound` takes the cheap-projection bound as a hypothesis. README.md admits the missing conversion.
- **Not read:** nothing on the list. construct.py, verify.cpp and the .obl-free folder's other files were not on the list.

## 3-studies/exchange-and-witnesses/frame-query-01a290db
- **What the programs are:** 1 Lean file, Anchors.lean (435 lines, 61.9 KB), a generated certificate of obl/Anchors.obl in the 32-word form (imports ForceDictionary, StandardComplexity). The .obl has 8 judgments, matching j_0..j_7.
- **What is declared:** 2 charges E, M with comparison [[0,1],[1,0]] [44]; neutral Z = other(E,E), F = other(E,M); 18 triples (Z in 3 places, 6 ordered nonzero pairs). Readings: left bit, right bit, orientation, and 6 slot reads hE0-2, hM0-2.
- **What is built:** 75 `_verified` facts by `decide`: 2 profiles, 18 x 4 values (turn product p, orientation c, left l, right r). Quotients by `compile` with the two braids. One `change` appears 71 times in the synthesized formula dform_7 (20,461 characters, one line).
- **What is judged:** 3 compile: 3, 9, 18 classes, each covers and reusable [45-47]. 2 refute covers (relational, one-axis; collision of triples 0 and 1) [48]. 1 prove covers (both axes) [49]. 1 refute derive from 5 reads [50]. 1 prove derive from 6 reads [51].
- **In Lean:** `sorry` 0, `axiom` 0, `native_decide` 0, 83 theorems, 83 `#print axioms` lines.
- **What result of the study this carries:** `Result.md` section 5 table: 3, 9, 18, and orientation forced only by the 18-class record. The program states the class counts and covers/derive verdicts; not the symmetry statements ("turn by E still fixes it") nor the 6-class row.
- **What the programs show that the report does not say:** the proved derivation uses a tree of 71 paid steps, not a minimal one; the minimum (2) is in Cost.obl, not here.
- **Not read:** none of Anchors.lean line by line beyond its pattern (72 near-identical facts); the 1-line formula was measured, not read.

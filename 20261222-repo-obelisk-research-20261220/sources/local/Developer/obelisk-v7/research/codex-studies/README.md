# Codex studies, Dec 11 to 13, 2026

This folder holds 84 studies written in Codex threads between Dec 11 and Dec 13, 2026. Until Dec 16 they existed only in a working folder outside git. Each sub-folder is one study's source text exactly as Codex left it: Lean files, notes, check scripts and small data. Binaries, build output and large data files were left out; where that happened the study has a `NOT-COPIED.tsv` listing them. One more folder, `tmp/`, is not a study: it holds eight Python scripts that Codex used while making PDFs.

These are research files. None of it is in `WALL.md`, and nothing in the live build imports it.

## How the Lean here is checked

```bash
python3 research/replay.py research/codex-studies/<study>
```

`research/replay.py` compiles every `.lean` file of a study against this checkout's build, in dependency order and without editing the files, then asks Lean for each theorem the file declares and the axioms it depends on. A file passes if it compiles and nothing in it depends on `sorryAx` or on an axiom other than `propext`, `Classical.choice`, `Quot.sound`. Many files import a module by its bare name from another study. The replay looks for it where the study's own scripts do: in the file's folder; in the folder a check script or the kit's `plan.json` names; failing those, in the same study (the nearest file of that name, noted in the results); or in any study when every copy of that module is identical. An import that cannot be found is reported as missing.

Results below are for the build of commit `5ef91bb` (`main` on Dec 16, 2026) with Lean 4.36.0. The per-file results are in `replay-results.json`, and the full records behind this page are in `catalogue.json`. The summaries of each study were written by agents that read the study; they are a guide to the files, not a check of them.

| | Files | Share |
|---|---:|---:|
| Lean files | 2,244 | |
| compile and pass the axiom check | 2,184 | 97.3% |
| identical to a module of this checkout (not compiled again) | 39 | 1.7% |
| do not compile against this checkout | 12 | 0.5% |
| import a file that does not compile | 1 | 0.0% |
| import a module that is not in the study | 6 | 0.3% |
| need two different files under one module name | 2 | 0.1% |
| Theorems in the files that pass | 20,393 | |

## The studies

| Study | Topic | Lean files | Pass | Theorems | On `main` |
|---|---|---:|---:|---:|---|
| [`Obelisk-Comparison-Sufficiency`](#obelisk-comparison-sufficiency) | recovery | 15 | 15 | 171 | no |
| [`Obeliskal-Theory`](#obeliskal-theory) | otherness | 498 | 494 | 3932 | no |
| [`Otherness-Actuality`](#otherness-actuality) | otherness | 4 | 4 | 24 | no |
| [`Otherness-Capacity`](#otherness-capacity) | otherness | 3 | 3 | 20 | no |
| [`Otherness-Departure`](#otherness-departure) | otherness | 2 | 2 | 17 | no |
| [`Otherness-Discoveries-2006`](#otherness-discoveries-2006) | otherness | 309 | 307 | 3207 | partly |
| [`Otherness-Dynamics`](#otherness-dynamics) | otherness | 8 | 8 | 48 | no |
| [`Otherness-Foundations-2036`](#otherness-foundations-2036) | otherness | 137 | 136 | 1065 | no |
| [`Otherness-Foundations-2148`](#otherness-foundations-2148) | otherness | 243 | 243 | 2605 | no |
| [`Otherness-Invariant`](#otherness-invariant) | otherness | 1 | 1 | 11 | no |
| [`Otherness-Propagation`](#otherness-propagation) | otherness | 10 | 10 | 67 | no |
| [`Otherness-Reuse`](#otherness-reuse) | otherness | 2 | 2 | 12 | no |
| [`a-theorem`](#a-theorem) | forcing-exchange | 2 | 2 | 12 | no |
| [`admissible-operations`](#admissible-operations) | composition | 4 | 4 | 16 | no |
| [`axiom-backend`](#axiom-backend) | witness | 15 | 14 | 171 | no |
| [`beta-relations`](#beta-relations) | memory | 2 | 2 | 9 | no |
| [`cell-and-milieu`](#cell-and-milieu) | manuscripts | 0 | 0 | 0 | no |
| [`change-question`](#change-question) | recovery | 26 | 26 | 172 | no |
| [`charge-finitude`](#charge-finitude) | otherness | 15 | 15 | 102 | no |
| [`charge-identity`](#charge-identity) | otherness | 6 | 6 | 56 | no |
| [`charge-persistence`](#charge-persistence) | otherness | 23 | 22 | 150 | no |
| [`charge-recovery`](#charge-recovery) | forcing-exchange | 27 | 27 | 276 | no |
| [`charge-removal`](#charge-removal) | gravity | 16 | 16 | 88 | no |
| [`charge-separation`](#charge-separation) | otherness | 10 | 10 | 94 | no |
| [`clock-free`](#clock-free) | memory | 3 | 3 | 36 | no |
| [`codex-composition-audit`](#codex-composition-audit) | composition | 1 | 0 | 0 | no |
| [`composition-cost`](#composition-cost) | composition | 14 | 14 | 104 | no |
| [`composition-plus-one`](#composition-plus-one) | composition | 1 | 1 | 13 | no |
| [`consciousness`](#consciousness) | consciousness | 22 | 22 | 213 | no |
| [`disagreement-bridge`](#disagreement-bridge) | recovery | 20 | 20 | 207 | no |
| [`exchange-memory`](#exchange-memory) | memory | 1 | 1 | 67 | no |
| [`forcing`](#forcing) | forcing-exchange | 261 | 259 | 2206 | no |
| [`fusion-turn`](#fusion-turn) | quantum-foundations | 2 | 2 | 14 | no |
| [`gravity-cells`](#gravity-cells) | gravity | 7 | 7 | 82 | no |
| [`gravity-collisions`](#gravity-collisions) | gravity | 5 | 5 | 41 | no |
| [`gravity-complexity`](#gravity-complexity) | computation | 17 | 17 | 155 | no |
| [`gravity-five-circles`](#gravity-five-circles) | gravity | 10 | 10 | 122 | no |
| [`gravity-fusion`](#gravity-fusion) | gravity | 8 | 8 | 42 | no |
| [`gravity-identity`](#gravity-identity) | gravity | 6 | 6 | 82 | no |
| [`gravity-record-dynamics`](#gravity-record-dynamics) | gravity | 14 | 14 | 74 | partly |
| [`gravity-record-pulse`](#gravity-record-pulse) | gravity | 2 | 2 | 25 | no |
| [`gravity-recovery`](#gravity-recovery) | gravity | 4 | 4 | 37 | no |
| [`gravity-scale`](#gravity-scale) | gravity | 6 | 6 | 28 | no |
| [`gravity-signed-queries`](#gravity-signed-queries) | gravity | 0 | 0 | 0 | no |
| [`inevitability`](#inevitability) | computation | 3 | 3 | 27 | no |
| [`invariant-of-replay`](#invariant-of-replay) | otherness | 21 | 21 | 256 | no |
| [`invariant-reduction`](#invariant-reduction) | witness | 2 | 2 | 12 | no |
| [`irreducible-theorems`](#irreducible-theorems) | composition | 0 | 0 | 0 | no |
| [`joint-record-memory`](#joint-record-memory) | memory | 0 | 0 | 0 | no |
| [`kappa-counterexample`](#kappa-counterexample) | memory | 9 | 9 | 78 | no |
| [`lean-walk`](#lean-walk) | audits-prior-art | 11 | 9 | 64 | no |
| [`light-inquiry`](#light-inquiry) | quantum-foundations | 1 | 1 | 11 | no |
| [`local-boundary`](#local-boundary) | memory | 1 | 1 | 11 | no |
| [`measurement-memory`](#measurement-memory) | memory | 5 | 5 | 170 | no |
| [`memory-arrow`](#memory-arrow) | memory | 1 | 1 | 4 | no |
| [`memory-from-composition`](#memory-from-composition) | memory | 6 | 6 | 92 | no |
| [`memory-invariant`](#memory-invariant) | memory | 9 | 9 | 78 | no |
| [`memory-without-readout`](#memory-without-readout) | memory | 1 | 1 | 2 | no |
| [`minimality-from-otherness`](#minimality-from-otherness) | otherness | 33 | 33 | 497 | no |
| [`minimum-recovery`](#minimum-recovery) | recovery | 135 | 135 | 1007 | no |
| [`neutral-records`](#neutral-records) | memory | 6 | 6 | 29 | no |
| [`obelisk-core`](#obelisk-core) | software | 5 | 5 | 64 | no |
| [`obelisk-local`](#obelisk-local) | software | 7 | 6 | 106 | partly |
| [`obelisk-native`](#obelisk-native) | computation | 10 | 10 | 83 | no |
| [`obelisk-self-study`](#obelisk-self-study) | computation | 1 | 1 | 5 | no |
| [`one-law`](#one-law) | forcing-exchange | 12 | 12 | 176 | partly |
| [`order-rank`](#order-rank) | memory | 4 | 4 | 60 | no |
| [`otherness`](#otherness) | otherness | 11 | 11 | 74 | no |
| [`pair-memory`](#pair-memory) | memory | 7 | 7 | 69 | no |
| [`parity-frontier`](#parity-frontier) | other | 2 | 2 | 11 | no |
| [`parity-transition`](#parity-transition) | other | 1 | 1 | 3 | no |
| [`persistence-from-otherness`](#persistence-from-otherness) | otherness | 20 | 20 | 303 | no |
| [`persistent-memory`](#persistent-memory) | memory | 3 | 3 | 118 | no |
| [`prior-art-2026-12-11`](#prior-art-2026-12-11) | audits-prior-art | 0 | 0 | 0 | no |
| [`prior-art-2026-12-12`](#prior-art-2026-12-12) | audits-prior-art | 0 | 0 | 0 | no |
| [`return-from-otherness`](#return-from-otherness) | otherness | 23 | 23 | 241 | no |
| [`session-review-2026-12-13`](#session-review-2026-12-13) | audits-prior-art | 0 | 0 | 0 | no |
| [`shared-probe`](#shared-probe) | otherness | 22 | 22 | 146 | no |
| [`theorem-audit-2026-12-12`](#theorem-audit-2026-12-12) | audits-prior-art | 1 | 0 | 0 | no |
| [`tonight-theorems`](#tonight-theorems) | audits-prior-art | 0 | 0 | 0 | no |
| [`witness-composition`](#witness-composition) | witness | 18 | 18 | 153 | no |
| [`witness-frontier`](#witness-frontier) | witness | 19 | 19 | 219 | no |
| [`witness-observation`](#witness-observation) | witness | 17 | 17 | 166 | no |
| [`witness-scalar`](#witness-scalar) | witness | 35 | 30 | 185 | no |

## Memory: joint records, pair memory, cutoffs

### beta-relations

**Which relationships can still fit? (exact beta for the 26-triple three-cell family that refuted kappa)**

Codex thread `01a26807`; 12 December 2026, files 23:05 to 23:21 (Codex thread 01a26807, 'Find Obelisk theorems without prior art').

*Question.* Can the minimum per-station Hilbert dimension beta of the pair-memory contract be computed from the list of required triples alone, and what classical record is needed to predict beta after future additions of triples?

*What it shows.* For the 26-triple, three-cell family from kappa-counterexample (n = 3, labels in F2^6), a Python derivation and an exhaustive C++ census of all 2^26 = 67,108,864 subsets find that beta takes only the values 8 and 16 (66,889,852 subsets at 8, 219,012 at 16), described by a fixed Boolean rule (the 'tetrahedron' formula: 17 minimal patterns, 85 minimal expensive subsets, 20 maximal cheap subsets); the lower bound beta >= 16 rests on a written (not machine-checked) 'doubling gap' proof that beta = 2^n exactly when a rank-2n alternating form satisfies binary line and dependency equations, otherwise beta >= 2^(n+1). An abstract Lean lemma (Beta.continuation / Beta.necessary) proves that for any family given by pairwise non-nested maximal sets, two selections behave the same under every future addition iff they lie under the same maximal sets; applied by computation to the 20 maximal sets this gives 25,856 distinguishable states, so a 15-bit record is minimal for this family. Written arguments extend this to t coupled copies with all cross-copy products required (beta = 8^t or 2*8^t, 25,855^t + 1 records), give a finite algebraic feasibility characterization of beta for arbitrary triple lists (General.md), and give bounds (bounds.py) that do not always settle beta. NOT shown: no efficient algorithm for beta on general triple lists, no Lean proof of any beta value, lower bound or the rank theorem, and the Lean in this folder says nothing about Hilbert dimension; the earlier review summarised the outcome as 'beta is exact but not intrinsic'.

*What it assumes.*

- Everything is relative to a specific operational contract (README 'Contract'): two separated stations, fixed binary detectors, offsets d chosen by the source, all single-question moments Tr rho_d (A_x tensor C_y) = [x=y](-1)^B(x,d), products required only on selected triples at zero offset; beta is the least common bound on both local Hilbert dimensions.
- The exact beta values (8 or 16) are for one fixed family: the 26 triples in lines.json on n = 3 cells, inherited from kappa-counterexample. Lines 12 and 14 are irrelevant inside this family but decisive in two larger hand-built examples.
- Lower bounds (beta >= 2^n, beta >= 2^(n+1) when no rank-2n form exists) and the general characterization in General.md are written proofs, not machine-checked.
- Upper bounds are explicit certificates (signed Pauli permutation plus a second ordinary Pauli block) checked by Python (verify.py, derive.py); the census of 2^26 subsets is a C++ enumeration.
- The 15-bit record result needs both the Lean continuation lemma and the computed list of 20 maximal cheap sets (25,856 distinct profiles).
- Coupled Copies: requires every cross-copy triple {x, y, x+y} for nonzero pure labels on distinct copies, and future additions only within copies.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `Beta.continuation` (`Continuation.lean`): For any index type I and family F : I -> (X -> Prop) of 'menus' that is an antichain (F i contained in F j implies i = j), and any menus A, B: A and B give the same answer to 'is A union T contained in some F i' for every addition T if and only if, for every i, A is contained in F i exactly when B is. Pure order theory on predicates; 'cheap' is defined as lying under some F i, so nothing about beta, triples or Hilbert space appears. Axioms: propext.
- `Beta.necessary` (`Continuation.lean`): Same antichain hypothesis. If code : menu -> R and predict : R -> menu -> Prop satisfy predict (code A) T <-> cheap F (A union T) for all A, T, then code A = code B implies A and B lie under exactly the same F i. That is, any exact predictive record must at least separate the containment profiles. Axioms: propext.
- `Beta.probe` (`Continuation.lean`): Under the antichain hypothesis, A union F i is cheap iff A is contained in F i (the lemma used to separate profiles by adding a maximal set).
- `PairMemory.Cert.eleventh_line` (`Menus.lean`): For any type M with a multiplication that is assumed associative, and any A : Nat -> M with A i * A j = A (i xor j) whenever i != j appear together in one of the 11 listed two-cell triples ('extra'), all A i and A j with 1 <= i, j <= 15 commute. Two-cell (labels 1..15) only; no Hilbert-space or dimension content in the Lean. Axioms: propext, Quot.sound. This file is a byte-identical copy of pair-memory/Menus.lean.
- `PairMemory.Cert.grid_swap` (`Menus.lean`): For an associative multiplication with left and right cancellation, if A satisfies the product rule on the 6-triple 'grid' menu [[1,4,5],[1,8,9],[2,4,6],[2,8,10],[5,10,15],[6,9,15]], then A 4 commutes with A 8 and A 1 commutes with A 2. Axioms: propext. Copy from pair-memory.

*Where its own notes say more than the Lean or the computation supports.*

- Sections are titled 'The Tetrahedron Theorem', 'The Native Rank Theorem', 'The Separating Form Theorem', 'The Coupled Copies Theorem', 'The Outside Line Theorem', and General.md 'The Graded Rank Theorem'; none of these is a Lean theorem. They are written proofs plus Python/C++ finite checks. The README's last paragraph concedes this, but the headings read as theorems.
- 'A record of 15 classical bits is necessary and sufficient': the necessity is the abstract Lean lemma Beta.necessary only after one accepts, by computation, that the 20 sets found are exactly the maximal cheap sets; and beta = 16 for the expensive sets rests on the unformalized doubling-gap argument.
- 'β is a Boolean calculation ... starts from the triples alone': this holds only for this one 26-triple three-cell family (and its coupled copies under the cross-product contract). For general triple lists the folder gives only a finite algebraic feasibility reduction and a bounds calculator, and states it has no efficient algorithm; bounds.py left 20 of 206 three-cell test inputs unresolved at a reduced search budget.
- 'Lean checks ... earlier operator identities': Menus.lean is a copy of pair-memory/Menus.lean about two-cell (n = 2) labels in an abstract monoid; it does not touch the three-cell family studied here.
- and 1 more, listed in `catalogue.json`.

*Replay.* 2 of 2 Lean files pass; 9 theorems in them.

### clock-free

**Time without a clock: recovering a cycle of tests from failed identifications (clock-free)**

Codex thread `01a26729`, `01a26830`, `01a26dde`, `01a26dde`, `01a26ddf`; 2026-12-12 (README dated December 12, 2026; files written 23:42-23:46 local; zip Obelisk-clock-free.zip 23:46).

*Question.* Given only which subsets of anonymous, renamed tests can still distinguish every pair of preparations (or only the equality partitions each test induces), can the order in which the tests were taken be recovered, and how much of it (neighbours, direction, step length)?

*What it shows.* For the readout map x -> 9x mod 1 read in 18 open cells, Lean proves that two positions in a run fail to realise every pair of cells exactly when they are adjacent, so the only injective orderings whose consecutive pairs all fail this 'all blocks meet' test (stated both with full cell names and with only within-column equality) are the true order and its reversal; this holds for every window length n+1 but assumes access to the complete set of all possible trajectories, not a finite sample. Lean also proves, for coded ternary grid words of odd length n with a reference test at position 0, that a selection of test positions identifies every grid row exactly when its positions together with their successors cover at least n-1 positions, and that for n = 33 the 16 even positions 0..30 identify and no identifying selection containing position 0 is smaller. The remaining claims (the 33-of-5,456 failed triples forming one 33-cycle, uniqueness of the 33-row minimum table for cycle length at least 16, the stride-2 'fastest clock', two closed minimum orbits, the finer-cycle reconstruction, direction results at 7 and 9 bins, and the four/five-signature path-versus-branch results) are written proofs backed by exact Python checks on specific witnesses. Negative results: direction is not determined (a cell permutation plus word reversal is a symmetry of the complete record language and of the equality table), no physical unit of duration is obtained, adding three probes to the earlier 72-start panel distinguishes all 33 tests but eliminates zero candidate cyclic orders, and with a fifth local answer pattern or no restrictions any graph, including branching ones, can occur.

*What it assumes.*

- All Lean results concern one fixed map: x -> 9x modulo 18 in cell units (equivalently 9x mod 1 read in 18 equal open cells); boundary points are excluded.
- Formal/ results (Shared Bit, Mirror) use the complete support of all possible runs, not a finite or random sample, and say nothing about probabilities.
- GridLean results are about coded rows (bit b, ternary digits d, Valid with value d + 2b divisible by 4) for odd n >= 3; the main criterion and the 16-test minimum require a selected test at position 0.
- The link from coded rows to the 2,779,530,283,277,760 real grid starts j/D, the rebasing to arbitrary reference tests, and the claim that a 33-start orbit preserves every subset's identification answer are written proofs plus exact Python checks.
- Three Erasures assumes the observed failures are exactly the erasures containing two edges of a simple cycle, for cycle length at least 5; checked on one 33-row witness (5,456 triples, 33 fail).
- Unique Minimum Table holds for cycle length n >= 16 by written proof; incidence checks only for n = 16..77.
- and 6 more, listed in `catalogue.json`.

*Main theorems.*

- `ClockFree.anonymous_path` (`Formal/Circle.lean`): For any n and any map f that sends positions 0..n injectively into 0..n: every consecutive pair f(k), f(k+1) (k < n) fails Cross, if and only if f is the identity or the reversal k -> n-k. Cross n a b means: for any two realisable open-cell runs u, v of length n+1 under x -> 9x mod 18 (cell units), some realisable run agrees with u at position a and with v at position b. It compares reports only within each column, so it survives independent renaming of each test's outcomes. Quantifies over all real trajectories (complete support), not a finite table.
- `ClockFree.shared_bit` (`Formal/Circle.lean`): For positions a != b, both at most n: not Complete n a b holds iff a and b are adjacent (a+1 = b or b+1 = a). Complete n a b means every pair of cells (i, j), i, j < 18, occurs at positions a, b along some realisable open-cell trajectory of x -> 9x mod 18. Companion ClockFree.reconstruction gives the same identity-or-reversal conclusion as anonymous_path using Complete; ClockFree.anonymous_iff proves Cross n a b <-> Complete n a b.
- `ClockFree.realize` (`Formal/Circle.lean`): A cell word w of length n+1 (cells < 18) is realised by a real trajectory z with z_k in the open cell (w_k, w_k+1) and 9 z_k = 18q + z_{k+1} for some natural q, iff every consecutive pair satisfies Reach 1, i.e. the next cell is in the lower half (< 9) exactly when the current cell is even. extend_pair extends this to any two positions a < b: cells i, j occur at a, b iff Reach (b-a) i j.
- `ClockFree.support` (`Formal/Support.lean`): For k >= 1 and j < 18: Reach k i j (some u < 9^k with (9^k i + u) mod 18 = j) holds iff k >= 2, or (j < 9 iff i is even). So all 18x18 cell pairs co-occur at lag 2 or more, and lag 1 is restricted by one shared bit. ClockFree.order then shows an injective ordering of 0..n whose consecutive pairs all have non-full support must be the identity or its reversal.
- `ClockFree.mirror and ClockFree.mirror_equal` (`Formal/Circle.lean`): mirror: if w is a realisable open-cell word of length n+1, then reverse w (k -> swap(w(n-k)), where swap exchanges cells 1<->10, 3<->12, 5<->14, 7<->16 and fixes the rest) is also realisable, and reversing twice returns w. mirror_equal: for realisable u, v, reverse u at k equals reverse v at k iff u(n-k) = v(n-k). So the complete record language and its equality table have a reversal symmetry; direction is not determined.

*Where its own notes say more than the Lean or the computation supports.*

- The opening claim that 'a cycle can be recovered even after the readings themselves have been thrown away' rests on the Three Erasures Theorem, which is a written proof plus an exact check on one 33-row witness, and assumes the failure pattern is already exactly 'contains two edges of some cycle'. It is not in Lean.
- The README says the grid proof 'derives that pattern for every nonzero point on the earlier denominator' (2,779,530,283,277,760 starts). Lean proves it only for the coded words (bit plus ternary digits, with the divisibility link 4j = bM + A) and only for selections that contain position 0; the bridge from real circle coordinates to the codes, and the rebasing to arbitrary selections, are written arguments.
- Of the 24 named theorems in the register, only Shared Bit, the Lean part of Mirror (reversal and equality preservation), Single Orbit (coded form) and the Lean minimum in Sixteen Tests (coded tests, reference at position 0) are formalised. The others, including Unique Minimum Table, Fastest Clock, Two Orbits, Finer Cycle, Unmarked Direction, Gap and all Direction and Controls theorems, are written proofs and/or exact Python checks.
- The Shared Bit Lean result quantifies over the complete set of all possible open-cell trajectories of the fixed map x -> 9x mod 18; the README's statement that 'no timestamps, distances, order, names of outcomes or indicated successor enter this decoder' is true of the decoder but the generator, consecutive sampling and full-support access are hypotheses (the Formal README says so).
- and 2 more, listed in `catalogue.json`.

*Replay.* 3 of 3 Lean files pass; 36 theorems in them.

### exchange-memory

**The cost of going back: fixed backup bits needed to reverse simultaneous partner-exchange rounds with a bounded exchange circuit**

Codex thread `01a26729`; 2026-12-12, files 19:26-19:38.

*Question.* How many fixed backup bits must be stored, as a function of the start, so that a straight-line decoder of at most L ternary exchanges can recover the original first port exactly after n simultaneous partner rounds on a finite set of 2^p rational starts?

*What it shows.* A written argument (Generic.md plus the interpolation construction in README.md) claims that for 2^p distinct rational starts in the partner family and a budget L=2^q exchanges with q>=2, the worst case over start sets of the minimum backup is exactly max(0,p-q) bits at every fixed positive round count, and that a one-changing-wire decoder attains this on every such set when q>=3 (Chain.md, cap L+4). Lean (Formal/Backup.lean, 42 theorems, Mathlib only) proves the abstract counting layer: backup feasibility equals covering the starts by program success sets, a per-program success cap gives a lower bound, an interpolation property gives a matching upper bound, and on dyadic sizes these give exactly p-q bits; the projective caps (L+4, 2L-1, 1,977, 2,040, 4,076, 3,158) and the interpolation property enter only as hypotheses. Lean fully proves one concrete toy case: on ten directions indexed mod 10 with step x->7x, the minimum is 9 labels (4 bits) at odd rounds with zero gates and 1 label (0 bits) otherwise, assuming only the one partner identity S(u,u+5,-u)=3u. Not shown: the exact ten-exchange worst case for 2^64 starts (60 or 61 bits, open), any formal proof of the rational-function degree, skip and residue-class caps, and anything about physical storage, heat or an arrow of time; the written non-monotonicity example (zero bits at round r, at least 68-69 bits at round one) is prose only.

*What it assumes.*

- Model: rational projective line, ports [a:b] multiplied as complex numbers modulo scale, partner J[a:b]=[-b:a], harmonic exchange S with the rule that coincident anchors return the target unchanged; the balanced simultaneous round on the restricted family (x,Jx,x^-1,J(x^-1)) gives u=x^(-3)^n.
- Decoder: a label selects one straight-line program of at most L ternary exchanges with arbitrary fixed rational constants, all four record wires, free copying and reuse; output must be the original first port x. Program bank, constant precision and encoding cost are not charged.
- Lean results on 2^64 starts and dyadic laws take the per-program success caps and the interpolation property as explicit hypotheses; none is derived in Lean.
- Worst-case exact law needs q>=2 (L>=4) and holds per fixed positive round count; the one-changing-wire version needs q>=3 and applies only to decoders with one live data wire.
- Ten-direction Lean example uses indices mod 10 and assumes only S(u,u+5,-u)=3u; it is a subset of the real projective model, not the rational family.
- Ten-exchange worst case for 2^64 starts is open: necessary 60, sufficient 61 bits (with reuse); 54 for a particular arbitrary set.
- and 2 more, listed in `catalogue.json`.

*Main theorems.*

- `ExchangeMemory.dyadic` (`Formal/Backup.lean`): For an abstract program type and any finite start set A with |A|=2^p, q<=p, injective records on A, the hypothesis that every subset of at most 2^q starts is handled by one program (Interpolates), and the hypothesis that every program succeeds on fewer than 2^(q+1) starts: a bank of 2^b programs suffices iff p-q<=b. Both the interpolation and the cap are assumed, not derived from the exchange model.
- `ExchangeMemory.dyadic_chain` (`Formal/Backup.lean`): Same as dyadic, applied at every positive round count n, assuming q>=3 and, for each n>0, injective records, 2^q-interpolation and a per-program cap of 2^q+4 successes; then 2^b labels suffice iff p-q<=b. The L+4 cap (from Chain.md, one changing wire) is a hypothesis.
- `ExchangeMemory.dyadic_generic` (`Formal/Backup.lean`): Same as dyadic with the cap stated as at most 2*2^q-1 successes per program for the given input set; 2^b labels suffice iff p-q<=b. The 2L-1 cap for generic sets (Generic.md) is a hypothesis.
- `ExchangeMemory.exact_61` (`Formal/Backup.lean`): If |A|=2^64, records are injective, every set of at most m>=8 starts is interpolated by one program, and every program succeeds on at most c<=15 starts, then 2^61 programs suffice and 2^60 do not. Pure arithmetic over abstract hypotheses; companion lemmas uniform_54 (cap 2040 gives >=54 bits), uniform_53 (cap 4076 gives >=53), unary_61 (cap 14 gives >=61), generic_eight_61 (cap 15 gives >=61), generic_ten_60 (cap 19 gives >=60), fifty_three (Cap 1 10 = 3158 gives >=53).
- `ExchangeMemory.Ten.bits` (`Formal/Backup.lean`): On Z/10 with records ports(u)=(u,u+5,-u,-u+5), forward step x->7x applied n times, and any gate function S satisfying S(u,u+5,-u)=3u: for all n, L, b, a bank of 2^b straight-line programs of at most L gates recovers every start iff b >= 4 when n is odd and L=0, and b >= 0 otherwise. Built from Ten.all_rounds (minimum label count 9 or 1).

*Where its own notes say more than the Lean or the computation supports.*

- The boxed headline (worst-case backup = max(0,p-q) bits for q>=2, and the one-wire result on every set for q>=3) is a written theorem; Lean proves only the arithmetic implication from assumed caps and an assumed interpolation property (dyadic, dyadic_chain, dyadic_generic). The README says this in its third paragraph, but the table and research record label the result 'proved'.
- The research log and record say 'Proved under the stated hypotheses'; the projective-algebra steps (degree 653/416 bounds, 1,198/728 exceptions, the mod-3 valuation argument for L+4, the 2L-1 parameter-count bound for generic sets, the interpolation construction for general m) are prose with internal same-model review only.
- Generic.md's lower bound holds for generic tuples (outside an unspecified algebraic set); the claim about the worst case therefore rests on existence of such a set, while a specific given set needs a separate check.
- The section 'What the extra rounds do' and the phrase 'rule out a universal monotone arrow of time' rest on a ten-direction real-model toy (Lean-checked, but assuming the partner identity on indices) and a written 68/69-bit example for 3^r-1 directions that is not formalized; the conclusion is limited to this terminal backup cost.
- and 1 more, listed in `catalogue.json`.

*Replay.* 1 of 1 Lean files pass; 67 theorems in them.

Earlier version of: persistent-memory (bundles an identical copy of Formal/Backup.lean, sha 575ef0a5..., and the exchange-memory folder inside Obelisk-persistent-memory.zip, and builds the multi-horizon backup results on it). Later version of: evidence/prior/Recovery.md inside this folder: the earlier written 53-bit lower bound for one round, ten gates.

### joint-record-memory

**Joint Majorana records: weak retention beats random discard, and a variational formula for joint Majorana memory**

Codex thread `01a26737`, `01a26738`; Dec 11 2026, 16:26-17:02 (joint-records 16:30-16:37; shared-cut 16:50-17:02); output/ mtime Dec 13 23:12 is a Finder .DS_Store write only.

*Question.* In one parity sector of 2m Majorana modes, what is the smallest memory (one common CPTP encoder and decoder) that keeps every even Majorana monomial of degree at most 2t within operator-norm error epsilon, and is random discard of modes optimal at leading order as t grows?

*What it shows.* Two written mathematical notes (LaTeX plus PDF), with no Lean. The first (joint-records.tex) argues that random discard of modes is not the optimal leading-order strategy: damping plus compression of a low-occupation subspace saves memory at rate 1-R_t >= (s/(1-beta)) a_t, giving a leading multiplier 1.0780654865... at p=58/125, q=39/2000 (1.073199 already with unbiased flips at r=1/5), and shows that a proposed Bell-degree converse at threshold Delta fails, since folded Bell degree/Delta tends to 0.9275874355. The second (shared-cut/shared-cut.tex) argues that the scaled limit exists and equals g(a_t) for an explicit entropy-difference optimization over finite even states, proves the multiplier is exactly C_occ (enclosed in (1.078066172756, 1.078066172757)) for decoders whose Kraus outputs on maximally mixed input are diagonal in some occupation basis, and bounds the unrestricted constant by 1.078066172756 < C_Q <= 2u*/(cosh(u*) ln 2) < 1.91227328896. It does NOT determine C_Q, does not show C_Q > C_occ (whether C_Q = C_occ is left open), makes no claim for arbitrary linear combinations of monomials or for record order growing with m, and nothing is machine-checked beyond rational-arithmetic enclosures of the constants and small numerical matrix checks (8 and 10 Majoranas for the first note; D=8, k=3 and 4/6/8 Majoranas for the second).

*What it assumes.*

- No Lean anywhere; all results are hand-written proofs (README: 'a mathematical argument and has no Lean certification'; shared-cut README: 'research proofs, without a Lean certification').
- Error is measured only on the specified Majorana monomials P_S, |S| <= 2t even, in one fixed Majorana basis, all simultaneously; no promise for arbitrary linear combinations with the same error.
- Record order t is fixed while m -> infinity; no statement for t growing with system size. The t -> infinity multiplier is taken after the m limit.
- Requires 0 < epsilon < 1/2 and a_t < 1-beta for the chosen p, q.
- C_occ sharpness holds only for decoders admitting a Kraus family whose outputs on maximally mixed input are diagonal in some occupation basis; the unrestricted C_Q is only bounded (1.078066172756 < C_Q < 1.91227328896); C_Q = C_occ is open.
- The numerical checks are finite: check.py at 8 and 10 Majoranas (m = 4, 5), fixed placement, full list of centers, cutoff of one excitation; check_identities.py at D=8, k=3 and 4/6/8 Majoranas with floating-point residuals. The short list's existence, truncation bounds, placement averaging and limits are proved only on paper.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `Theorem (Weak retention beats random discard)` (`joint-records.tex (output/pdf/joint-records.pdf, page 1)`): Written proof, not Lean. In either parity sector of 2m Majoranas (D = 2^(m-1)), with R_t the liminf over m of log2(k_min)/(m-1) for codes keeping every even monomial of size <= 2t within operator-norm error epsilon, and a_t = 1-(1-epsilon)^(1/(2t)): for 0<q<p<=1/2, beta = 2 sqrt((1-p)q), s = h2(p)-h2(q), every fixed t>=1 and 0<epsilon<1/2 with a_t < 1-beta gives 1-R_t(epsilon) >= (s/(1-beta)) a_t. With p=58/125, q=39/2000: liminf_t t(1-R_t) >= 1.07806548... * (-ln(1-epsilon))/2, so random discard (multiplier 1) is not optimal.
- `Elementary counterexample with unbiased flips (r = 1/5)` (`joint-records.tex (pages 2-3)`): Written proof. Pairwise-independent random flips, amplitude damping by r on a fraction f of interlaced pairs, and compression to the subspace with at most about Lq occupied modes give retention beta = r at cost 1-h2(q) per selected mode with q = r^2/2; at r = 1/5 the savings factor is 1.073199 > 1, already refuting optimality of random discard.
- `Bell-degree limit for the constructed channel (Q08)` (`joint-records.tex (page 6)`): Written proof. For the page-5 channel at fixed f>0, with Delta = log2(D/k), the folded Bell degree d_B satisfies d_B/Delta -> (1-beta)/s = 0.9275874355... in probability, so P{d_B < 0.95 Delta} -> 1; a proposed converse requiring d_B >= (1-eta)Delta fails. (The shared-cut note gives 0.9275868... for its own optimized parameters.)
- `Theorem (variational formula for joint Majorana memory)` (`shared-cut/shared-cut.tex (shared-cut/output/pdf/shared-cut.pdf, page 1)`): Written proof. For every fixed t>=1 and 0<epsilon<1/2 the ordinary limit in m exists and 1-R_t(epsilon) = g(a_t), where g(x) is the supremum over n and states rho on two n-mode Fock spaces supported on matching joint parity of (S(rho_R)-S(rho_B))/n subject to defect 1-Tr(rho T_n) <= x; and lim_t t(1-R_t) = C_Q (-ln(1-epsilon))/2 with C_Q = sup gain/defect, bounded 1.078066172756 < C_Q <= 2u*/(cosh(u*) ln 2) < 1.91227328896 (u* the positive root of u tanh u = 1).
- `Sharp bound for occupation-diagonal decoders (C_occ)` (`shared-cut/shared-cut.tex (pages 7-8)`): Written proof. Restricted to codes having a decoder Kraus family whose unnormalized outputs on maximally mixed input are each diagonal in some occupation (pairing) basis, the best leading multiplier is exactly C_occ = sup_{0<q<p<=1/2} (h2(p)-h2(q))/(1-2 sqrt((1-p)q)), certified by exact rational arithmetic to lie in (1.078066172756, 1.078066172757). Beating C_occ requires leaving this decoder class; whether C_Q = C_occ is open.

*Where its own notes say more than the Lean or the computation supports.*

- The joint-records.tex headline 'The conjecture that random discard has the optimal leading coefficient is false' and the title 'Weak retention beats random discard' rest on a written proof only; the folder's checks certify the constant and small finite algebra (8 and 10 Majoranas), not the asymptotic theorem. A Gemini thread (fe724867) claims random discard 'cannot be beaten' through m = 6; this conflict was never adjudicated.
- The shared-cut.tex opening line 'The scaled limit exists' and the equality 1-R_t = g(a_t) are stated as results but are research proofs without Lean or independent checking.
- Not an overstatement in this folder, but downstream: the week SYNTHESIS wrote C_occ < 1.078066172757 < C_Q; shared-cut.tex states only 1.078066172756 < C_Q and leaves C_Q = C_occ open.

### kappa-counterexample

**The Split Offset Theorem (kappa is not universal)**

Codex thread `01a26807`; 2026-12-12, files timestamped 21:15 to 21:24 (zip Obelisk-Split-Offset.zip at 21:24).

*Question.* Is the cheapest signed Pauli lift (kappa), proposed in the memory-invariant study as the exact cost of the offset-memory test, always equal to the true minimum device dimension D?

*What it shows.* No new Lean. On one explicit 26-triple menu over three cells (64 labels), exact Python enumeration shows that no signed Pauli lift fits on four qubits. The first method checks 1,533 image/form pairs. The second enumerates all 2^19 admissible forms on the 10-dimensional presentation and finds a minimum cost of 5. An explicit five-qubit lift is certified, so kappa = 5. A fixed 16-dimensional device, built from two 8-dimensional blocks plus a correlated local flag, meets every required correlation and joint challenge. These were checked by exact integer-matrix replay (262,144 correlations and 936 challenge identities), so D <= 16. The matching lower bound D >= 16 is a written proof, as are the One-Flag bound tau <= D <= tau + 2^n, the t-copy family (kappa = 5t qubits against an optimum of 3t+1 qubits on 3t cells) and the Block Cover characterization D = beta. Python checks only the product constructions for t copies, not their minimality. The study does not find a finite combinatorial formula for beta, does not show that the 26-triple witness has the fewest triples, and does not treat the variants that require one common occupied support or joint tests at every offset.

*What it assumes.*

- The setting is the project's own offset-memory contract: n cells, labels in F_2^(2n), chi_x(d) = (-1)^B(x,d), a source state rho_d that may depend on the offset d, fixed binary detectors, no communication and no shared randomness. Joint tests are required at d = 0 only. A different source support may carry different offsets. Requiring one common occupied support, or joint tests at every offset, changes the question and is not treated.
- kappa is the cheapest signed Pauli lift as defined in previous/README.md (Signed Lift Theorem). The counterexample refutes kappa = log2 D as a universal formula. It does not refute kappa as a bound for Pauli encodings.
- kappa = 5 and D <= 16 for the 26-triple witness are exact computer checks (Python with exact integer arithmetic). D >= 16, the One-Flag bound, the all-t Unbounded Gap Theorem and D = beta are written proofs only.
- The t-copy family requires the added cross-copy tests: all 3,969 products between nonzero labels of each pair of copies, so 26t + 3969*t(t-1)/2 triples. Without them, the earlier Copy Pairing Theorem applies instead.
- Whether a menu with fewer than 26 triples gives a gap is unknown. Only inclusion-minimality is claimed.
- The README records that an early pruning loop skipped some two-dimensional subspaces. The final witness uses the corrected enumeration and a second full-form-space count (full.py).
- and 1 more, listed in `catalogue.json`.

*Main theorems.*

- `Split Offset witness, kappa = 5 (Python: audit.py, full.py, certify.py; no Lean)` (`audit.py / full.py / certify.py (logs audit.log, full.log, certify.log)`): For the 26-triple menu in witness.json, on n = 3 cells (labels 0..63 under XOR): no signed Pauli lift exists on at most four qubits (1,533 image/form pairs fail). Among all 524,288 admissible commutator forms on the 10-dimensional presentation W, the cost histogram is 5:142,786, 6:296,990, 7:79,524, 8:4,988. An explicit five-qubit lift (S_x tensor X^(x1) tensor X^(x4)) is verified. So kappa = 5 for this menu only.
- `Explicit 16-dimensional device (Python: device.py)` (`device.py / device.log`): 128 fixed 16-dimensional Hermitian involutions (A_x = S_x^T (+) P_x^T, C_y = S_y (+) P_y), with the state Phi_8 in the first block at d = 0 and (I tensor P_d)Phi_8 in the second block for d != 0. These reproduce all 262,144 required correlations Tr rho_d(A_x tensor C_y) = [x=y] chi_x(d) exactly, and all 936 joint-challenge identities at d = 0, using Gaussian-integer arithmetic. This gives the upper bound D <= 16 for this menu.
- `D >= 16 for the witness (written proof)` (`README.md section 'Why sixteen is optimal'`): Any finite quantum device with both local dimensions at most 15 fails the contract for this menu. The argument is a specialization of the earlier doubling gap and is written prose only, with no computer check of the lower bound. Combined with device.py it gives D = 16, which is 4 qubits, against kappa = 5.
- `Eight-Line Deletion Theorem (Python: certify.py, audit.py)` (`certify.py / certify.log / encodings.json`): Deleting any one of the 8 lines in the single even-incidence dependency (lines 10, 11, 13, 15, 16, 17, 19, 25) gives kappa = 3 and D = 8. Deleting any of the other 18 lines gives kappa = 4 and D = 16. Explicit lifts are certified for all 26 deletions. The D values rely on the written orthogonality and doubling-gap bounds. From this the README infers that the menu is inclusion-minimal.
- `Unbounded Gap Theorem (written proof; constructions checked in copies.py)` (`README.md / copies.py / copies.log`): For every t >= 1, take t copies of the witness on 3t cells and add all 3,969 cross-copy triples for each pair of copies. Then kappa = 5t qubits and D = 2^(3t+1). The all-t lower bound and optimality are written arguments. copies.py checks the 3,969 cross products of both zero encodings for t = 2, and internal products and tensor span ranks through t = 8. Its printed 'lift' and 'device' columns are the formulas 32^t and 2*8^t, not computed minima.

*Where its own notes say more than the Lean or the computation supports.*

- 'This is the least possible cell count and the least possible common device dimension for a strict separation': the minimum-cell-count part rests on the earlier two-cell classification, which is a Python census of 32,768 menus with Lean word certificates for only two representative menus, plus written arguments. The D >= 16 lower bound for the witness is a written proof, not computed.
- 'Proof for all t' (Unbounded Gap): the all-t statement is written mathematics. copies.py verifies only the product constructions. Its table columns 'lift' 32^t and 'device' 2*8^t are formulas, not computed optima. The earlier ledger's phrase 'checked exhaustively for two copies' overstates this: the two-copy check covers the 3,969 cross products of the two constructions, not the lower bound of 10 qubits or the optimum of 7 qubits.
- 'D = beta' (Block Cover Theorem) is called an exact characterization, but it is a prose proof with no accompanying check. The beta census quoted in the rundown ledger (beta in {8,16}, 219,012 of 67,108,864 cases) is not in this folder.
- The README says Lean 'checks the cited earlier algebra and arithmetic'. The Lean in this folder is inherited from the memory-invariant and pair-memory studies. None of the new Split Offset, device, deletion, one-flag, unbounded-gap or block-cover results is in Lean.
- and 1 more, listed in `catalogue.json`.

*Replay.* 9 of 9 Lean files pass; 78 theorems in them.

Later version of: memory-invariant (copied as previous/, minus PNG plates and SHA256SUMS; kappa was proposed there); pair-memory (copied as previous/earlier/, minus SHA256SUMS and some PNG plates).

### local-boundary

**The Last Triple Theorem (first dimension boundary of the Obelisk beta experiment)**

Codex thread `01a26807`; Dec 12-13, 2026 (files dated Dec 13 00:37-00:39).

*Question.* In the Obelisk beta (per-station Hilbert dimension) experiment with n cells, which added compatible triple pushes the required dimension above the minimum 2^n, how large can an inclusion-minimal failing family be, and what does crossing cost?

*What it shows.* In a two-station device model (Contract.md) where beta is the least local dimension meeting fixed single-label calibrations at every offset plus joint answers on a chosen set of compatible triples at offset zero, the folder gives written proofs that beta = 2^n exactly when a nonsingular alternating binary form passes the commutation and dependency-sign tests, otherwise beta >= 2^(n+1); that each added triple contributes one binary equation (commutation or sign, decided by incidence); and that every inclusion-minimal failure has at most 4^n - 2n - 1 triples. Exact Python checks show this bound is attained at n = 3 (57 triples, beta 8 for every proper subset, 64 for the full family) and n = 4 (247 triples, beta 16 versus 256), while at n = 2 the maximum is 10, below the bound 11; a written construction, checked in Python for n = 4..7, gives minimal failures of size at least (4^n - 8)/12 for n >= 4, so no bounded-size witness test suffices. The only Lean result is Boundary.full: for the specific 57-triple, three-cell list, abstract word laws for involutions force all 64 labels to commute pairwise; the four-cell commutation, the size bound, the deletion devices and all quantum dimension arguments are Python checks or prose. Not shown: the cost of crossing in general beyond the lower bound 2q (intermediate costs are stated as open), the n -> 2n qubit doubling for any n other than 3 and 4, and an efficient algorithm for beta.

*What it assumes.*

- Everything is relative to the Obelisk beta device model in Contract.md: two non-communicating stations, binary sign observables with fixed calibration moments Tr rho_d(A_x tensor C_y) = [x=y] chi_x(d) for all offsets d in F_2^(2n), joint answers required on selected compatible triples only at offset zero; beta is the least common upper bound on the two local dimensions.
- A compatible triple is {a, b, a+b} of distinct nonzero labels with B(a,b) = 0 for the fixed standard symplectic form B.
- Lean covers only n = 3 and only the abstract implication from the word laws (associativity, identity A 0, involutions, product law on the 57 listed triples) to full commutation of the 64 labels; the step from quantum devices to those word laws (transfer identity, restriction to the zero support) and from commutation to beta >= 4^n is prose.
- Attainment of 4^n - 2n - 1 is shown only at n = 3 and 4 by exact Python checks (certify.py with explicit Pauli devices in devices.json, comm.py replaying 3,546 and 63,264 deductions); n = 2 maximum is 10 by exhaustive enumeration; growth families checked for n = 4..7.
- The general cost of crossing the boundary is only bounded below by 2q = 2^(n+1); intermediate costs are explicitly left open.
- The Local Pfaffian preprocessing bound may grow faster than any fixed polynomial in m = 4^n; no efficient algorithm for beta is claimed.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `Boundary.full` (`Full.lean`): For any type X with a multiplication and any map A : Nat -> X satisfying Boundary.Laws (multiplication associative; A 0 a two-sided identity; A i * A i = A 0 for every i; and A i * A j = A (i xor j) whenever i != j and i, j both lie in one triple of the hard-coded 57-triple list `lines` from sharp57.json), A i * A j = A j * A i for all i, j < 64. Scope: only the three-cell (n = 3) family; it is an abstract word-problem implication, it does not model Hilbert spaces, beta, minimality, compatibility of triples or the deletion devices. Imports only Std; replay.log records axioms [propext, Quot.sound].
- `Boundary.generate` (`Full.lean`): Helper: under Laws, any predicate P on X that holds on A i for the nine seed labels {10,13,15,23,27,33,38,41,54} and is closed under multiplication holds on A j for every j < 64 (the seed labels generate all 64 labels through the 57 triples).
- `Boundary.clique` (`Full.lean`): Helper: under Laws, the nine seed labels pairwise commute, A i * A j = A j * A i for seed i, j, derived by chains of explicit two-letter word identities generated from sharp57.json.
- `Boundary.turn / Boundary.rev` (`Full.lean`): Helpers: under Laws (involutions with identity A 0), A a * A b = A c * A d implies A c * A a = A d * A b (turn) and A b * A a = A d * A c (rev). These are the two deduction rules replayed by comm.py.
- `Sharp Obstruction Theorem (prose, README)` (`README.md`): Written proof: every inclusion-minimal family of compatible triples with beta > 2^n has at most 4^n - 1 - 2n triples, for all n. Attainment is checked in Python (certify.py, devices.json) only at n = 3 (57) and n = 4 (247); at n = 2 the exhaustive maximum is 10 (small.py). Not in Lean.

*Where its own notes say more than the Lean or the computation supports.*

- The bold headline 'One relationship can double the qubits needed per station, from n to 2n' reads as general, but the doubling (beta from 2^n to 4^n) is established only for the two explicit families at n = 3 and n = 4; for general n the README itself says only that crossing costs at least 2q and that intermediate costs are open.
- Results are named as theorems ('The Last Triple Theorem', 'Sharp Obstruction', 'Local Pfaffian', 'Unbounded Witness', 'Native Rank'), but only the three-cell word-law commutation (Boundary.full) is Lean-checked; the general bounds and all quantum dimension arguments are unreviewed written proofs, and the four-cell commutation and deletion devices are Python checks. The README does say this in its 'Why the full cost reaches m' section.
- 'These are the largest possible inclusion-minimal failures ... at these cell counts' depends on the prose upper bound 4^n - 2n - 1 (not machine-checked); only n = 2 is exhaustively enumerated.
- The 'Last Triple' framing (one added triple raises beta from 2^n to 4^n) applies to the two displayed maximal families; the census of single additions after deleting triple 1 (compare.py) shows many other additions also fail, at commutation or sign, so 'the last triple' is a property of the chosen families, not of every boundary crossing.

*Replay.* 1 of 1 Lean files pass; 11 theorems in them.

Later version of: ~/Developer/obelisk-v6-wt/beta-relations (earlier beta-census work by the same thread 01a26807; supplies prior.json, lines.json and the Native Rank argument restated in Contract.md).

### measurement-memory

**The anonymous clock (measurement-memory): what identifies a start when measurement changes the state and the clock is unknown**

Codex thread `01a26830`, `01a26729`, `01a26cff`; December 12, 2026 (files 20:57-21:13 local time; zip Obelisk-measurement-memory.zip at 21:13).

*Question.* If each four-wire, nine-bin reading is followed by a write that changes the exact state, which records (full history, a single later reading, or a reading pattern with phase, stride and report names erased) still identify which of eight prepared starts produced them, and at what auxiliary-label cost?

*What it shows.* For eight fixed prepared starts (integer numerators over D=(3^33-1)/2, four wires, nine bins, exact integer arithmetic), Lean proves: with midpoint reset (lambda=0) every later state is the same, so a full transcript costs exactly one auxiliary bit and any single later reading costs three; with lambda=1/9 the second reading is identical for all eight starts while exact states stay distinct, and readings one and three together identify the start; the passive map (lambda=1) equals two lambda=1/9 steps, so the passive 33-reading cycle is the lambda=1/9 cycle re-indexed by doubling mod 33; and the count T of equal readings at i, i+d, i+2d on the full 33-slot cycle takes the eight distinct values 60,54,46,50,52,36,48,108, is unchanged by any unit affine re-indexing of Z/33 and any equality-preserving renaming, and so identifies the start from an anonymous full cycle, whereas the three aggregate pair counts tie starts 3 and 4 and need one extra bit. Python exact enumerations (not Lean) add finite-family results: three orbit counts separate all 72 row-tag variants (no one or two of the 15 counts do), permuting tags can defeat T (10,350 of 40,320 tag permutations keep T injective), and 31 anonymous reports identify the row and 33 the row and tag over 47,520 trials. The general observation-window classification, calibration, hidden-branch and Bell-state quantum results are written proofs with finite checks only. Not shown: anything beyond these eight starts in Lean, robustness to noise, general strides or shuffles, or any physical claim (the README disclaims gravity and nature).

*What it assumes.*

- All Lean results are on eight hard-coded prepared starts (Fin 8, integer numerators over D=(3^33-1)/2), four wires, nine bins per wire, and three write settings lambda = 0, 1/9, 1; finite facts are checked by decide +kernel.
- The lambda=1/9 'partial write' keeps one ninth of the exact offset from the cell midpoint: an operation on the hidden exact state, not computable from the recorded bins (README states this).
- The decoder is unrestricted exact lookup that knows the experiment; only auxiliary labels are counted; reports, clock information supplied and the program bank are free.
- Period 33 is checked for these starts and settings; it is not claimed minimal.
- The anonymous-clock invariance in Lean requires the full 33-slot cycle, unit strides mod 33, a common phase shift and a consistent renaming of whole reports.
- The one-bit cost for the pair profile is only for the three aggregate pair counts computed on the lambda=1/9 words, not for every function of pairs.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `ExchangeMemory.Persistent.FirstReading.first_reading` (`Formal/FirstReading.lean`): For all n, b, on the eight fixed starts: each start's first reading is shared with exactly one other start; under midpoint reset (lambda=0) every state after the first write equals 9D (one quarter of pi) and every later reading is (2,6,6,2); recovering the start from the transcript of readings 0..n with an unrestricted lookup decoder and 2^b labels is possible iff b >= 1; from the single reading n+1 iff b >= 3; and under the passive setting (lambda=1) any transcript of length at least two needs no label.
- `ExchangeMemory.Persistent.FirstReading.silent_reading` (`Formal/FirstReading.lean`): With lambda=1/9 (setting a=1): the second reading is (3,7,5,1) for all eight starts; the exact state at every step n is injective in the start; reading 1 alone needs 2^b labels with b >= 3; readings 0 and 1 together need b >= 1; readings 0 and 2 together need no label; and every transcript of length at least three needs no label.
- `ExchangeMemory.Persistent.FirstReading.hidden_clock` (`Formal/FirstReading.lean`): For all n, k: the passive state and reading at step n equal the lambda=1/9 state and reading at step 2n mod 33 (on the eight starts, whose orbits have period 33); doubling on Fin 33 (inverse multiplication by 17) carries the passive cycle onto the lambda=1/9 cycle; and for the task 'one label must recover the start from whichever single indexed position of the 33-cycle is requested', k labels suffice iff k >= 8, under either clock.
- `ExchangeMemory.Persistent.Three.three_reading_invariant` (`Formal/Three.lean`): On the eight starts and their full 33-slot lambda=1/9 cycles: the ordered triple count T (pairs (i,d) mod 33, d != 0, with equal four-wire reports at i, i+d, i+2d) equals 60,54,46,50,52,36,48,108 and is injective; the passive cycle gives the same T; any word v : Fin 33 -> S whose equality pattern matches start x's word after some unit affine re-indexing i -> a*i+b and also matches start y's word in the same sense forces x = y; the pair profile (matches at gap classes gcd 1, 3, 11) is (138,58,10) for both starts 3 and 4 while their T values are 50 and 52; T needs no label; and the pair profile needs exactly 2 labels.
- `ExchangeMemory.Persistent.Three.affine` (`Formal/Three.lean`): For any two words w : Fin 33 -> R and v : Fin 33 -> S and any unit a and offset b of Z/33, if v(i)=v(j) exactly when w(a*i+b)=w(a*j+b) for all i, j, then T v = T w. This is the general (not start-specific) invariance step, restricted to the 33-slot cycle.

*Where its own notes say more than the Lean or the computation supports.*

- The 'Anonymous Clock Theorem' (README headline, Invariant.md) is presented as a proved complete invariant, but it is true by construction: the orbit of the equality pattern under the allowed clock changes is by definition the invariant of words modulo those clock changes and renamings. It is a written argument, not in Lean.
- The theorem index names 20 'theorems'; only four (first_reading, silent_reading, hidden_clock, three_reading_invariant) are Lean statements, and all four are about the eight fixed starts. The rest are finite Python enumerations or written proofs. The evidence column says this, but the naming makes finite checks read like general theorems.
- The Hidden Clock row says 'A congruence determines when a write equals a change of clock' with 'Lean integer clocks': Lean proves only the specific identity that the lambda=1 step equals two lambda=1/9 steps (81u = 9*9u mod M) and the resulting doubling re-indexing on the eight starts; the general congruence criterion is written only.
- 'Three integer counts identify all 72 preparations' and the 31/33-report prefix minima are exhaustive Python checks on one finite family; no Lean. The README does call it finite.
- and 2 more, listed in `catalogue.json`.

*Replay.* 5 of 5 Lean files pass; 170 theorems in them.

### memory-arrow

**When must a distinction survive? (memory-arrow, Codex, 13 Dec 2026)**

Codex thread `01a26729`; 13 Dec 2026, 09:51-09:55 (file times; zip Obelisk-memory-arrow.zip at 09:55). Codex thread 01a26729, Dec 11 16:11 to Dec 13 09:55..

*Question.* For a deterministic observer that must identify the starting state exactly at a chosen deadline, which earlier observation distinctions must its register keep, and does that requirement force accumulating or irreversible memory?

*What it shows.* A small Lean file proves an abstract criterion. Assume the full prefix-plus-suffix record identifies the start. Then every register map that still lets the decoder identify keeps all realized prefixes apart if and only if every two realized prefixes have a common compatible suffix. The forcing direction is proved for any output type; the converse uses only maps from prefixes to prefixes. Written proofs and an exact Python audit apply this to the 33-start orbit inherited from the clock-free study. With 16 stride-two tests, any split into t tests and the rest needs exactly 2t+1 register states, for every ordering of the tests; at 17 tests the first report can be erased entirely. An optimal register built from modular additions with a per-test lookup reaches identification at reading 16 and returns to blank at reading 33 without any many-to-one update. On the full grid of 3^33-1 starts, a written proof gives the minimum state count at cut t as 9^t, half the 2*9^t prefixes (cut 15: 205,891,132,094,649 states). An optimal register on that grid can merge two starts and later separate them again, so optimal exact memory need not refine monotonically. The negative results are that a distinction table alone forces no observer memory, and that forced memory does not force irreversible dynamics. Not shown: any physical time direction, chromatic-number minimality in Lean, or the full-grid counts by exhaustive computation (the audit is exhaustive only on smaller odd grids up to length 11, with pairwise suffix checks up to length 7).

*What it assumes.*

- The observer is deterministic, knows the test schedule and the family of starts, receives exact reports, and must identify the start exactly at a fixed deadline. It has no independent archive, side channel or access to the hidden start.
- The Lean criterion's converse assumes that prefix and suffix together identify (Enough p s id), and it ranges only over registers f : P -> P. The forcing direction holds for any output type.
- All concrete results (2t+1 deadline bound, register returning to blank, 9^t on the full grid, the loss-and-return witness 2 and 1,389,765,141,638,882) are written proofs or Python checks, not Lean.
- The 33-start example reuses orbit.json from the clock-free study (byte-identical). The audit checks it against the grid, all 66 fastest stride-two schedules and every cut.
- The full-grid count at cut t is proved on paper. Exhaustive computation covers odd grids of length 5, 7, 9 and 11 only, with explicit pairwise suffix-overlap checks only up to length 7.
- The returning register uses a calibrated per-test lookup table and a designated decoding phase. Only the observer's register returns to blank; the underlying state still holds the preparation.
- and 2 more, listed in `catalogue.json`.

*Main theorems.*

- `Memory.forced` (`Memory.lean`): For any types X (starts), P (prefixes), S (suffixes), M (register values) and maps p : X -> P, s : X -> S, assume Overlap (for every two starts x, y there are starts u, v with p u = p x, p v = p y and s u = s v). Then for every register f : P -> M that is Enough (f(p x) = f(p y) and s x = s y imply x = y) and all x, y, f(p x) = f(p y) implies p x = p y. In words, a register that lets the decoder identify must keep every realized prefix distinct.
- `Memory.criterion` (`Memory.lean`): Assume Enough p s id (prefix and suffix together identify the start). Then Overlap p s holds if and only if every same-type register f : P -> P that is Enough keeps all realized prefixes distinct. The converse merges one pair of prefixes with disjoint suffix sets. Uses classical logic (propext, Classical.choice, Quot.sound).
- `Memory.silent` (`Memory.lean`): A sufficient condition for Overlap: if there is a single suffix value z such that every realized prefix occurs together with suffix z (for each x some u has p u = p x and s u = z), then Overlap p s holds. Depends on no axioms.
- `Memory.common_tail` (`Memory.lean`): For all natural numbers a, b there is v with 1 <= v <= 4 such that (a + 3v) mod 4 is not 1 and (b + 3v) mod 4 is not 1. This is the arithmetic step used in the written full-grid argument to find a common suffix for two prefixes with the same parity bit.

*Where its own notes say more than the Lean or the computation supports.*

- The named results 'Unstored Observation Theorem', 'Deadline Theorem', 'Returning Register Theorem', 'Missing Bit Theorem' and 'Returning Distinction Theorem' are written proofs supported by Python checks, not Lean theorems. Only the abstract criterion and two auxiliary lemmas are in Lean. The README says this in one sentence, but the theorem headings present all five as theorems on equal footing.
- The claim that the minimum state count at a cut equals the chromatic number of the suffix-overlap graph is prose only; Lean proves just the all-pairs-overlap case (criterion).
- The README says the Lean 'proves the equivalence'. The Lean converse quantifies only over same-type registers f : P -> P and assumes that prefix and suffix jointly identify the start (idOK). The README states the same-type restriction.
- The full-grid figures at cut 15 (205,891,132,094,649 states, 411,782,264,189,298 prefixes) are printed by the audit as 9^15 and 2*9^15. They were not computed by enumeration; the audit enumerates only odd grids of length 5 to 11. The README says the full-grid count follows from the proof.
- and 2 more, listed in `catalogue.json`.

*Replay.* 1 of 1 Lean files pass; 4 theorems in them.

Later version of: clock-free (Dec 12 'Time without a clock' study; source of the identical orbit.json and the 33-start orbit; README calls it 'the earlier refinement argument'); forcing/refinement packet (Obelisk-Refinement.zip, Dec 12), the earlier refinement-order argument that assumed retention.

### memory-from-composition

**Memory from composition (v3 edition: Congruence Boundary, copy-count formula, nine records)**

Codex thread `01a2677b`; Dec 12 23:26 to Dec 13 06:09, 2026 (v3 edition).

*Question.* When a reusable composition of records is read only through an observation, exactly when must a summary keep more than the observation, and how many distinct records are then forced?

*What it shows.* In Lean (Std only), Core.lean proves that if two records have the same reading but some common right context gives them different readings, then any reusable summary that reproduces the readings and the composed readings must give them different summaries, and gives a three-record table where this happens. Copies.lean proves that for identical copies with a one-copy extension rule that respects equality, one observed difference between the 2-copy and 4-copy answers forces the first three copy-records to be pairwise distinct, and proves the general lower bound (the first m records are distinct when every gap below m divides d and m is at most p+1) plus two upper constructions (capped sum, residues mod m) that separate the counts; the exact formula M(p,d) = min{p+1, least non-divisor of d} is assembled from these in prose and checked by exhaustive search on up to 7 states for all 2,556 pairs through 72 copies. Boundary.lean proves that a failed reassociation of a mark-valued table forces a pair record different from the single-mark record of its answer, and that on three marks with the 'remaining mark' table on distinct pairs and cyclic renaming of triple answers, all nine ordered pairs (including the three diagonal singletons) get distinct records. Not shown in Lean: that two records can never suffice (the 'three-record minimum' lower half), the contextual quotient as exact minimal state, the Remaining Mark Theorem (that symmetry forces exactly three marks and the third-mark rule), the Ordered Pair n^2 theorem, the Prime Horizon theorem, the collision-graph and coloring-ceiling bounds, and the Obelisk/Silent Block counts; these are prose proofs backed only by finite Python checks (small n, primes 3,5,7,11, binary dimensions 2 and 4, tables through 5 marks). The study does not derive the initial distinction or the existence of composition, and the bare-composition result is negative: an associative answer operation forces no extra memory at all.

*What it assumes.*

- Everything is relative to a chosen readout and a reusable composition; the study explicitly does not derive the initial distinction or the availability of composition.
- Core results assume a summary with combine and out maps that reproduce both single readings and composed readings for every pair (reusability); without reuse (a side channel or non-reusable output) two internal records can suffice, as core.md itself says.
- Copy results assume identical copies, a one-copy extension rule that respects equality of records, and a single observed inequality Q(p) != Q(p+d); Lean indexes copies from zero (s i is the record of i+1 copies).
- Boundary results assume single-mark readout (read (mark a) = a) and agreement of the two cuts on every triple of marks; Trial.nine additionally assumes exactly three marks, the 'third mark' answer on distinct pairs, and cyclic equivariance of triple answers on distinct triples.
- The Ordered Pair Theorem assumes a finite group acting doubly transitively on n >= 3 marks, an essential equivariant pair rule, equivariance of answers to words through length n, and free substitution of reusable blocks; prose proof only.
- Finite checks are small: counts.py enumerates successor maps on 1 to 7 states and count pairs through 72; verify.py covers 2- and 3-mark tables, primes 3, 5, 7, 11, binary dimensions 2 and 4, and ceiling tables through 5 marks.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `Core.summary_separates` (`Core.lean`): For any System (a type of records S, readings A, a readout read : S -> A and a binary join), any summary map summary : S -> M with combine : M -> M -> M and out : M -> A such that out (summary x) = read x and out (combine (summary x) (summary z)) = read (join x z) for all x, z: if read x = read y but read (join x z) differs from read (join y z), then summary x differs from summary y. This is the formal content of the 'Congruence Boundary' lower bound. The 'exactly when' converse (readout suffices iff the congruence condition holds) is stated in core.md; in Lean the companion lemmas induced_right and induced_full only restate the hypothesis.
- `Core.three_witness (with Core.right_congruence_fails)` (`Core.lean`): On the explicit 3-element system Fin 3 with Boolean reading x == 2 and join x y = 2 if x = 1 and y = 2, else 0: records 0 and 1 read the same while joining each with 2 gives different readings, so right congruence fails. This shows three records suffice for the obstruction; it does not prove that two records cannot (that half of the 'Three-Record Minimum Theorem' is prose only).
- `Copies.two_four` (`Copies.lean`): For any type S and elements a, b, c, d with b different from d, and the three implications (a = b -> b = c), (a = c -> b = d), (b = c -> c = d): a, b, c are pairwise distinct. Read as records of 1, 2, 3, 4 identical copies under an equality-respecting one-copy extension, a single observed difference between 2 and 4 copies forces three distinct records. Copies.binary_hidden adds that a Boolean readout then identifies two of the three.
- `Copies.lower` (`Copies.lean`): For s : Nat -> S with the reuse rule (s i = s j implies s (i+1) = s (j+1)), where s i is the record of i+1 copies: if m <= p+2, every t with 0 < t < m divides d, and s p differs from s (p+d), then s is injective on indices 0..m-1, i.e. at least m distinct records. Copies.cap_reuse/cap_diff and mod_reuse/mod_diff show the capped-sum and residue-mod-m sequences obey the reuse rule and separate the two counts (mod_diff needs m not dividing d). Together these give the lower and upper halves of M(p,d) = min{p+1, least non-divisor of d}; the combination into an exact minimum and the claim that the same minimum holds for full associative commutative schemes are prose, checked by counts.py through 72 copies and 7 states.
- `Memory.Trial.obstruction` (`Boundary.lean`): For a Trial (marks X, records S, mark : X -> S, join, read, with read (mark a) = a and the two cuts of every triple of marks reading the same): if answer (answer a b) c differs from answer a (answer b c), then the record of block ab is not the mark of its answer, or the record of bc is not the mark of its answer. Memory.Trial.split strengthens this: such a block equals no single-mark record. This is the 'Three Places Theorem' lower half.

*Where its own notes say more than the Lean or the computation supports.*

- README says 'The closed-carrier minimum is three records', and core.md calls three 'exact'. Lean (Core.three_witness) proves only that a three-record example exists; the claim that no two-record closed carrier works is a prose argument with no Lean or logged computation.
- README links '17 named results', but Theorems.md and the reader list 21 theorem headings (reader.log: 21 unique theorem headings); the count in the README is stale.
- core.md says the Congruence Boundary Theorem is exact ('readout alone is sufficient exactly when ...'). Lean proves only the necessity direction (summary_separates); induced_right and induced_full merely restate the congruence hypothesis and do not construct the quotient operation. The Contextual Quotient Theorem ('exact minimal memory state') has no Lean.
- copies.md presents M(p,d) = min{p+1, nu(d)} as an exact minimum for both one-copy extensions and full associative commutative schemes. Lean proves the lower bound and that the two constructions separate the counts; the exactness assembly and the equivalence with associative schemes are prose, with an exhaustive check limited to at most 7 states and counts through 72.
- and 2 more, listed in `catalogue.json`.

*Replay.* 6 of 6 Lean files pass; 92 theorems in them.

Later version of: ~/Developer/obelisk-v6-wt/Obelisk-Memory-from-Composition.zip (v1, Dec 12 23:42, lacks Core.lean and the Congruence Boundary chapter; marked stale by the earlier review); ~/Developer/obelisk-v6-wt/Obelisk-Memory-from-Composition-v2.zip (Dec 13 06:08, superseded 66 s later; marked stale).

### memory-invariant

**What survives a change of memory? (Doubling Gap, Signed Lift, Free Cell, Copy Pairing, Neighborhood Deficit)**

Codex thread `01a26807`; Dec 12 2026, files 20:55 to 21:04.

*Question.* For two separated stations that must reproduce the full single-question correlation table on n two-bit cells at every offset, plus a chosen menu of joint-answer (reuse) tests at offset zero, what is the least common local Hilbert dimension D, and does a binary invariant (kappa, the cheapest signed Pauli lift) compute it?

*What it shows.* In written proofs (not Lean) the README argues: (1) Doubling Gap: for any menu and arbitrary finite devices the minimum common dimension is either 2^n or at least 2^(n+1); (2) Signed Lift: kappa = min over admissible alternating forms K of rank[K;pi] - rank(K)/2 is the exact qubit cost for signed tensor-Pauli encodings on maximally entangled states, and for unrestricted devices D = 2^n iff kappa = n, D = 2^(n+1) if kappa = n+1; (3) Free Cell, Copy Pairing and Neighborhood Deficit cost formulas, the last giving D = 2^(n+delta) for menus generated from a graph (path on six cells: 64; star: 1,024). Exact standard-library Python reproduces the two-cell census (28,626 menus at 2 qubits, 6 Petersen menus at 3, 4,136 at 4), the free-cell table, and the graph formula on 33,866 labeled graphs through six cells (requested-pair products checked only through four cells). The Lean is small: Bounds.lean checks three natural-number arithmetic steps, and Menus.lean (copied unchanged from pair-memory) proves abstract word-algebra certificates that the grid menu forces two commutations and the Petersen-plus-one-line menu forces all fifteen labels to commute; the step from these to dimension 16, and every Hilbert-space argument, is prose. Not shown: whether kappa equals the general-device cost when kappa >= n+2 (left open here; the follow-up folder kappa-counterexample refuted it: a three-cell 26-triple menu with kappa = 5 but optimum 4 qubits), any physical or thermodynamic cost, and priority (the README says historical priority remains open and cites Haah, EGRES and minimal-qubit-representation precedents).

*What it assumes.*

- Contract: n >= 1 cells, labels in V = F2^(2n) with the cross-product pairing B; the source may prepare an arbitrary state per offset d before questions; fixed binary single-question detectors, no messages, no free shared randomness; full single-question table exact at every offset; reuse tests required only on the selected menu triples and only on the support at offset zero.
- Signed Lift exactness is only for signed tensor Pauli observables with transpose on the other side, maximally entangled state at zero and Pauli shifts at other offsets; for general devices it decides only the 2^n and 2^(n+1) cases.
- Whether general devices can beat 2^kappa when kappa >= n+2 is left open here; it was later answered negatively for kappa (kappa-counterexample: kappa 5 vs optimum 4 qubits at n = 3).
- Free Cell: new cells are fully calibrated but have no new reuse tests (old tests embedded with zero new coordinates). Copy Pairing: reuse only within each copy, no cross-copy tests; with all compatible cross-copy tests the cost returns to the full value.
- Neighborhood Deficit: the menu is generated by a specific rule from a graph (request reuse on compatible x, y when no edge joins their supports, plus the whole triple); other rules can give different costs for the same graph. Requires n >= 2.
- All Hilbert-space and representation-theory arguments (block decomposition, implementer commutators, trace-orthogonality counting) are written proofs, not Lean.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `MemoryInvariant.gap` (`Bounds.lean`): Pure natural-number arithmetic: for q, l, r, t in Nat with 0 < q, l < 2q, r < 2q, q*q*(2q)*(2q) <= t and t <= q*q*(l*r), derive False. It is the final counting step of the Doubling Gap argument; the operator/dimension reasoning that produces these inequalities is not in Lean.
- `MemoryInvariant.sector_bound` (`Bounds.lean`): For b > 0 and a list ds of naturals, if b*(w*b) <= sum over d in ds of min(b*b, d*d), then w*b <= sum of ds (via sector_sum: sum of min(b^2,d^2) <= b * sum ds). Arithmetic step of the Neighborhood Deficit lower bound only.
- `MemoryInvariant.matching_cost` (`Bounds.lean`): For naturals with n = s + t + r and m + s = n + t, 2n - m = 2s + r (closed by omega). Arithmetic link between the matching size and the qubit count n + delta; the matching theorem itself is prose and Python.
- `PairMemory.Cert.grid_swap` (`Menus.lean`): For any type M with an associative multiplication that is left- and right-cancellative, and any A : Nat -> M with A i * A j = A (i xor j) for distinct i, j lying in a common triple of the six-triple two-cell 'grid' menu, A 4 commutes with A 8 and A 1 commutes with A 2. No dimension or Hilbert-space content.
- `PairMemory.Cert.eleventh_line` (`Menus.lean`): For any type M with an associative multiplication and A : Nat -> M obeying the product rule on the eleven-triple menu 'extra' (a Petersen menu plus one further triple), A i and A j commute for all labels 1 <= i, j <= 15. The conclusion that this forces dimension 16 is written proof.

*Where its own notes say more than the Lean or the computation supports.*

- The theorem table lists five named 'Theorems' with scopes such as 'All menus, arbitrary finite quantum devices', but none of the five dimension statements is formalized; Bounds.lean only checks three Nat arithmetic steps and Menus.lean only checks abstract commutation certificates for two specific two-cell menus. The README does say the analytic arguments are written proofs, but checks.log's 'PASS. Both enumerations and both Lean modules replayed' can read as verification of the theorems.
- The folder is named memory-invariant and presents kappa as the memory measure; the same thread's follow-up (kappa-counterexample, the Split Offset Theorem) showed kappa is not the general-device cost: a three-cell, 26-triple menu has kappa = 5 qubits but optimum 4, and for t copies the gap 5t vs 3t+1 is unbounded. This README itself flags kappa >= n+2 as open, so it does not claim universality, but the 'invariant' framing did not survive.
- 'Exact unrestricted costs for every graph in the stated family' (Neighborhood Deficit) and 'Exact unrestricted costs for every two-cell menu with any number of added unaudited cells' (Free Cell) rest on written proofs; the computation checks requested-pair products only through four cells and matching/lower certificates through six cells, and the free-cell register assignments for one to six added cells.
- The bundled earlier/README.md opening ('entanglement halves the required log dimension') was judged false as stated by the project's later results ledger (pair-memory/Quantum.md opening).

*Replay.* 9 of 9 Lean files pass; 78 theorems in them.

Earlier version of: ~/Developer/obelisk-v6-wt/kappa-counterexample (its previous/ subfolder is this folder minus SHA256SUMS and PNG plates; the parent folder refutes kappa universality with the Split Offset Theorem). Later version of: ~/Developer/obelisk-v6-wt/pair-memory (bundled here unchanged as earlier/, minus SHA256SUMS and four PNGs); ~/Developer/obelisk-v6-wt/Obelisk-pair-memory.zip and Obelisk-Petersen.zip (zipped editions of the pair-memory work).

### memory-without-readout

**Memory without a chosen readout (Common Cut, Prime Cycle, Two Flip, Missing Direction, Depth Cost, Deletion, Fifteen Mark)**

Codex thread `01a2677b`; Files dated Dec 13 2026 06:54-06:59; zip Obelisk-Common-Cut.zip at 06:58-06:59. Codex thread 'Research light, energy, and information' (Dec 11 17:42 - Dec 13 11:21)..

*Question.* If no particular readout is fixed in advance, what must an exact reusable record keep, i.e. when does a library of common substitutions force every nonconstant binary question to separate every pair of marks?

*What it shows.* One Lean theorem (cut_criterion in Cuts.lean, imports only Std): for any set X, marks x,y and any library C of maps X -> X, the graph whose edges join f(x) to f(y) for f in C (plus reflexive, symmetric, transitive closure) connects every pair of vertices exactly when every nonconstant Bool-valued question o has some f in C with o(f x) != o(f y). Everything else is handwritten proof plus exhaustive Python: a single unary map on n >= 3 marks forces separation iff it is one prime-length cycle (computer check only for primes 3..19, positive direction); for the symplectic flips T_a(x) = x + B(x,a)a on the 2^d - 1 nonzero vectors of a nondegenerate alternating binary space of even dimension d, every pair separates within two flips for d >= 4 and one for d = 2 (exhaustively checked for d = 2, 4, 6); d+1 directions are the minimum for d >= 4 (basis of d directions fails); a counting bound sum_{j<=r} C(m,j) >= 2^d - 1 on depth; deleting fewer than 2^(d-4) directions or a totally isotropic subspace keeps depth two; and an exhaustive d = 4 census of minimum worst-case depth by number of directions (5,6 -> 4; 7..11 -> 3; 12..15 -> 2). Not shown: no Lean for any of the flip, prime-cycle, depth or deletion results; no compile log for Cuts.lean; no prior-art search (the README explicitly makes no priority claim); including zero in W breaks the result (the 'is this zero?' question hides every pair).

*What it assumes.*

- Marks are the nonzero vectors only. With zero included, the question 'is this zero?' hides every nonzero pair forever (stated in the README's Scope paragraph).
- Flip results assume an even-dimensional binary vector space with a nondegenerate alternating form and right translations by flips T_a(x) = x + B(x,a)a; left translations are a separate condition and failure on one side does not transfer.
- The separating context may depend on both the question and the pair; no single context is claimed to work against all questions.
- 'Depth' counts nested generator applications with identity at depth zero and is a worst case over questions; d = 4 bound is two flips, d = 2 is one.
- Missing Direction minimum d+1 is for d >= 4; for d = 2 two directions suffice.
- Deletion bound (fewer than 2^(d-4) arbitrary directions) is for even d >= 4; isotropic deletion for d = 4, 6 rests on finite checks plus a handwritten reduction to one maximal example.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `cut_criterion` (`Cuts.lean`): For any type X, any predicate C on functions X -> X (any library of contexts, possibly bounded-depth) and any x y : X: (for all a b, Path C x y a b) iff (for every o : X -> Bool that takes two different values somewhere, there is f with C f and o (f x) != o (f y)). Path C x y is the smallest reflexive, symmetric, transitive relation containing the edges (f x, f y) for f in C. No finiteness assumption; proof uses classical logic. Only this equivalence is formalized; the counts 2^c - 2 of hiding questions and the arbitrary-output-alphabet extension are prose.

*Where its own notes say more than the Lean or the computation supports.*

- The README says 'Run lean Cuts.lean' and 'The equivalence is checked in Lean', but the folder records no Lean output or axiom log; checks.log is Python output only. The earlier rundown also lists Common-Cut among 'Lean with no log at all'.
- Section headings call the Prime Cycle, Two Flip, Missing Direction, Depth Cost and Deletion results 'Theorems'; all of them are handwritten proofs. The Python only checks finite cases (prime cycles up to 19, flip spaces of dimension 2, 4, 6, a single maximal isotropic deletion in dimension 6, the d = 4 census). The README itself concedes at the end that only the common cut equivalence is formalized.
- The Fifteen Mark table's depth row has 13 entries for 12 columns: it shows depth 3 at 12 directions, but checks.log records depth 2 for 12 directions (15 optimal sets). The log is the correct reading.
- 'Depth two holds exactly when the omitted directions are pairwise orthogonal' is established only for d = 4 (by assertion plus a matching count 15/45/15/1). In d = 6 only sufficiency for one maximal isotropic deletion is checked; extending it to every isotropic subspace relies on a handwritten equivalence argument.

*Replay.* 1 of 1 Lean files pass; 2 theorems in them.

Earlier version of: composition-plus-one (follow-on study that builds on this folder's flip space and cites its README). Later version of: memory-from-composition (predecessor; this README links its fold.md flip and says it corrects an ambiguity in the earlier reduction).

### neutral-records

**What survives neutral fusion? (Neutral Records packet)**

Codex thread `01a26737`; 2026-12-12 20:15-20:21 (file times; zip 20:19).

*Question.* When two opposite-charge packets on distinct momentum modes fuse into a neutral product, which information about the charge route (which leg carried which sign) can a reversal-symmetric detector, a contact-constrained tensor (gravitational) response, or a stored memory still carry?

*What it shows.* Lean (Records.lean) proves that Boolean route strings agree on all XOR comparisons with a reference index exactly when they are equal or complementary, that a reading invariant under one simultaneous flip factors through those comparisons, that an abstract 2x2 Hermitian 'Probe' (a,b,z) is invariant under swap-and-conjugate iff a=b and z is real, and that an additive diagonal reading of finitely many pairs invariant under the global flip is constant. Lean (HalfTurn.lean, Marginals.lean, on top of Fusion/Sparse/Neutral copied unchanged from gravity-fusion) proves two conditional 4x4 tensor-algebra facts: under assumed contact ('walls') and reaction-channel hypotheses with equal beam energies, one universal coefficient kappa exists iff the 00 entries of the like-charge single-insertion increments at the two velocities agree (halfTurnIff); and for distinct velocities, if L-B and J-R obey the p-contact shape and R-B and J-L obey the q-contact shape (or finite chains of such steps), then J = L+R-B (splitResponse, twoBanks). The quantum statements (Pauli parity counting, the order-two invariant list X_i and Z_iZ_j, the memory dimension bound k_mem >= 2^n, dephasing-blindness of the tensor response, the mean response B+kappa n[P(p)+P(q)], and the Neutral Memory bound r*2^n, which is the known Braunstein-Pati no-hiding theorem) are paper proofs, partly spot-checked by SymPy for up to six pairs. Not shown: any physical realization, that the contact or removal premises hold, that rotational covariance supplies the half-turn equality (only one SymPy example), or any of the memory bounds in Lean.

*What it assumes.*

- Route setting: two distinguishable momentum modes p,q per pair, alternatives A=(p+,q-) and B=(p-,q+); symmetry is ONE simultaneous reversal of all signs, not independent reversal per pair.
- Quantum parts assume addressable orthogonal charge states and superpositions in the neutral sector; these are stated not to follow from positivity or otherness.
- Tensor results use a fixed frame, P(v)=v v^T/v^0 with v^0>0, and the 'walls' contact condition (symmetric, zero normal flux on three tangent contacts) as a hypothesis; availability of regular metric joins is an input, not derived.
- halfTurnIff assumes equal lab energies, the side and react hypotheses for every multiset background, and that charge 'false' is the chosen sign; physical justification needs rotational-image preparations in an isotropic background with matched internal labels and apparatus.
- splitResponse/twoBanks require distinct (non-proportional) velocities; for equal velocities the README notes a correction term can pass both shape tests.
- Two-Bank quantum application assumes each bank can be removed by regular contacts leaving a preparation determined by the other bank's reduced state; the mean-response formula further assumes probability-weighted averaging on diagonal mixtures (README gives a control lambda*u(1-u) showing this is a substantive input).
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `NeutralRecords.relativeIff` (`Records.lean`): For any index type I, reference index r and Boolean strings s,t : I -> Bool, the comparison strings i |-> s(r) xor s(i) and i |-> t(r) xor t(i) are equal iff t = s or t is the pointwise complement of s.
- `NeutralRecords.factorIff` (`Records.lean`): A function f on Boolean strings (any index type, any codomain) is unchanged by the single simultaneous flip of all bits iff f factors as g(relation r s) through the comparison string with reference r. The count 2^(n-1) of classes stated in the README is not itself proved in Lean.
- `NeutralRecords.invariantIff` (`Records.lean`): For an abstract record Probe = (a : R, b : R, z : C) with rev(a,b,z) = (b,a,conj z), rev f = f iff a = b and Im z = 0. This models conjugation of a 2x2 Hermitian matrix by X; no matrix is formed in Lean.
- `NeutralRecords.localScalar` (`Records.lean`): If a Probe's off-diagonal z equals the (false,true) entry of the 'oneBody' model P s t*[!s=!t] + [s=t]*Q(!s)(!t) (which is 0 by definition) and the Probe is reversal-invariant, then it is (a,a,0), i.e. scalar. The locality content lies in the definition of oneBody.
- `NeutralRecords.additiveBlind` (`Records.lean`): For finite I and real g : I -> Bool -> R, if sum_i g i (s i) is unchanged by flipping all bits of every s, then sum_i g i (s i) = sum_i g i (t i) for all s,t: an additive diagonal reading invariant under the global flip is constant.

*Where its own notes say more than the Lean or the computation supports.*

- The section titles 'Two-Leg Memory Theorem' and 'Neutral Memory Theorem' present paper proofs as theorems; neither is in Lean, and the Neutral Memory bound (complement dimension >= r*2^n) is the known Braunstein-Pati no-hiding theorem applied to the route code (the README cites it; the project's ledgers record it as a renamed standard fact).
- 'Records.lean checks these matrix implications' / 'the one-pair matrix calculation': Lean works with an abstract triple (a,b,z) whose reversal is defined as swap-and-conjugate; no matrix, no X conjugation and no tensor-product locality are computed. localScalar's off-diagonal is zero by the definition of oneBody.
- The Half-Turn 'if and only if' is proved in Lean only as an equivalence between an assumed equality of two 00 entries and a universal kappa, under assumed side/react hypotheses; that rotational covariance supplies the equality is prose plus one SymPy check of a single half-turn for p=(1,1/2,0,0), q=(1,0,1/2,0).
- The Two-Bank conclusion that the geometric response cannot see any route coherence, and the mean J(rho) = B + kappa n[P(p)+P(q)], are paper arguments needing the extra operational removal premise and a diagonal-mixture averaging assumption; Lean proves only the linear-algebra identity J = L+R-B from four wall hypotheses.
- and 2 more, listed in `catalogue.json`.

*Replay.* 6 of 6 Lean files pass; 29 theorems in them.

Earlier version of: Otherness-Foundations-2036 (its input/Neutral/ holds all six Lean files of this folder byte-identical, plus Directions.lean, Elementary.lean, Outlet.lean). Later version of: gravity-fusion (Fusion.lean, Sparse.lean, Neutral.lean copied unchanged; README calls it the earlier contact analysis).

### order-rank

**The price of erasing order**

Codex thread `01a2677b`; Dec 12 2026, 21:22 (all files and the zip carry this timestamp).

*Question.* In a finite binary space with a nondegenerate alternating comparison form, how many paired register cells must a single common register have so that a family of fiber-translation commands is implemented by symplectic linear lifts that keep the original probes, and how does the rank of the table that detects the order of two commands fall as cells are added?

*What it shows.* Mainly in written proofs (with exact Python checks on small cases), the folder argues that in a binary symplectic space of rank d with an isotropic subspace R of dimension k>=2 and m=2^(d-k) fibers, a register that implements every fiber translation correctly on encoded addresses needs m/2+k cells, while one that also obeys the group law on every vector needs m+k cells; with m/2+k+j cells the minimum binary rank of the order-test table is max(0, 2m-4j) (the Order Rank Theorem). On the 16-address example (d=4, k=2) the four-cell optimum gives 512 register maps over 256 address actions, the order-table rank is 8, 4, 0 at 4, 5, 6 cells, and the minimum count of lit entries is 12, 4, 0. Other chapters (joint register for two complementary families: k+n/2 cells; single-probe ranks 2, 5, 13, 15; borrowed-register reversible compilation needing one register, or two for a private swap; a three-flip selector shown sharp by exhaustive search on a plane; the Gram and Four Samples theorems) are also prose proofs with finite checks. The Lean in the folder proves only three algebraic identities (the selector identity, the doubled-space cancellation for commuting involutive isometries, and the order-pairing identity for isometries with right inverses); none of the dimension bounds, the rank curve, or the 512/256 count is formalized. Nothing physical is claimed, and the folder itself says close prior art exists and priority is not established.

*What it assumes.*

- Everything takes place in a finite binary space with a nondegenerate alternating form (rank d even, d>=4) built from a symmetric zero-diagonal binary comparison table; R is a nonzero totally isotropic subspace of dimension k, m = 2^(d-k).
- The register must hold one encoding per address, keep the original space as an orthogonal summand with projection pi (pi pi^dagger = I, so native probes keep their pairings), and implement each command by a linear symplectic lift. These are added operational hypotheses, as checks.md says (group action on the register, native readout, stock of references, borrowed-register instruction set).
- Two contracts are compared: correctness only on encoded addresses (m/2+k cells for k>=2) versus the full group law on every register vector (m+k cells); for k=1 both are m/2+1. Dropping pi pi^dagger = I gives the Missing Cell variant (m+k-1).
- The Order Rank Theorem requires k>=2 and counts rank of a table built from two chosen probes p1, p2 dual to two displacements; rank counts independent rows, not the number of hidden group elements.
- The Twelve Squares minimum has an exception at d=4, k=2, j=0 (6 pairs rather than m-2j).
- The Joint Register Theorem is for d=2k>=4 with both complementary Lagrangian families; it uses that the generated address group contains the alternating group.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `Response.Algebra.order_pairing` (`Frontier.lean`): In any Algebra W (Boolean symmetric, zero-diagonal, separating test with join obeying test(join x y) z = xor), for maps f, g that preserve test and have right inverses fi, gi (f(fi x)=x, g(gi x)=x), and any p, q: xor(test(delta fi p, delta g q), test(delta f q, delta gi p)) = xor(test p (f(g q)), test p (g(f q))), where delta h x = join (h x) x. This is the algebraic identity behind the order table; it does not state or prove any rank or dimension bound.
- `Response.Algebra.doubled` (`Frontier.lean`): For maps f, g that preserve test, are involutions (f(f x)=x, g(g x)=x) and commute (f(g x)=g(f x)), and any p, q: xor(test(delta f p, delta g q), test(delta f q, delta g p)) = false. This is the doubled-space isotropy step used in the written lower bound for the full group law; the dimension count itself is not in Lean.
- `Response.Algebra.selector` (`Frontier.lean`): For any x, a, y: select x a y = (if test x a then y else join y y), where select is built from three J gates (J v a = join a (flipAt v a)). join y y is the silent element. So three flips compute B(x,a)y. Lean proves only the identity; the claim that three is the minimum (no two-flip construction) rests on the Python exhaustion in gram.py restricted to a symplectic plane.
- `Response.Algebra.selector_read` (`Frontier.lean`): For any x, a, y, t: test(select x a y, t) = (test x a && test y t).
- `Response.Algebra.J_read` (`Frontier.lean`): For any v, a, t: test(J v a, t) = (test a v && test v t); J_second gives the symmetric form.

*Where its own notes say more than the Lean or the computation supports.*

- README and guide.md headline numbers (512 register maps for 256 address actions, order-table rank 8/4/0 at 4/5/6 cells, 'six suffice to erase it everywhere') are prose proofs plus Python computation for the single case d=4, k=2; none is a Lean theorem.
- Theorems.md lists 27 named 'theorems'. Only three short identities (order_pairing, doubled, selector, with helper lemmas) are in Lean; the other results, including the Order Rank Theorem min rank2 M = max(0, 2m-4j), the Composition Gap, Missing Cell, Residual Register, Twelve Squares, Joint Register, Gram, Four Samples and borrowing theorems, are written proofs. checks.md says this itself, but the theorem list and README do not.
- The Order Rank Theorem is stated for every even d and k>=2 but is numerically checked only for d=4,6,8 (curve.py) and even d from 4 to 12 (matching.py); the general statement rests on the prose argument.
- The Lean doc comment calls doubled 'the doubled-space isotropic identity at the core of the lower bound'; the Lean statement is only a pairwise xor cancellation for commuting involutive isometries, and the dimension/radical counting that turns it into a bound is not formalized.
- and 2 more, listed in `catalogue.json`.

*Replay.* 4 of 4 Lean files pass; 60 theorems in them.

### pair-memory

**How much memory does a relationship need? (pair memory, Bell substitution, Six Petersen Exceptions)**

Codex thread `01a26807`; Dec 12 2026, about 19:26 to 19:53 (files); thread 01a26807 spans Dec 11 20:14 to Dec 13 00:40.

*Question.* How much local memory (classical states or quantum dimension, with or without entanglement) must two separated stations hold so that late, uncommunicated questions about n Obelisk charge cells reproduce the full single-question table of a hidden offset, and how much more is needed when compatible pairs of questions must also be answered consistently?

*What it shows.* Lean (abstract separated XOR comparison algebra, no finiteness) proves that for distinct questions a translation of the common probe couples the XOR readouts of any two offsets, that one comparison transvection T_u applied on one side turns the readout into the definite bit B(x,d) for every moved question x, that the moved questions separate all offsets, and that any deterministic record from which those answers are recovered must be injective on offsets; it also proves that if sign observables are multiplicative on compatible (B=0) pairs and a partner condition holds, all observables commute, with the partner condition checked on the two-cell native table, plus word certificates that Petersen-plus-one-line and grid menus force commutation. The resource law log2 D + E_F >= 2n and log2 D >= n, the Bell substitution construction (every integer ebit count 0..n attained), Pauli rigidity at minimal dimension, the n>=2 bilateral reuse bound D >= 4^n, and the One-in-Fifteen audit bound are written proofs only, with finite numerical checks (verify.py) for n = 1, 2, 3. The two-cell menu classification (28,626 / 6 / 4,136 of 32,768 menus needing 2 / 3 / 4 qubits per station) is a Python enumeration with a numerical three-qubit certificate and written lower-bound arguments; it was not proved in Lean. Not shown: any physical realization of the one-sided relabeling, persistence of the profile, energetic or gravitational cost, or results for one cell in the reuse setting (explicitly excluded); the project audit says the six exceptions are known (two-spreads) and no priority is claimed.

*What it assumes.*

- Lean results hold in an abstract Response.Algebra: symmetric, alternating, separating Boolean test with XOR law on joins; the native instance is the v6 one-cell table (and its two-cell product).
- The Single Exchange result assumes the comparison transvection T_u can be applied on one side only; README states this is a new control and its physical realization is not derived.
- Resource bounds assume exact correlations (1) for all offsets, fixed detectors per input across all tests (including audits), no communication, all correlated resources counted in local systems, finite-dimensional local quantum mechanics; pre-shared free randomness or source redraws after seeing settings evade the argument.
- Pauli rigidity holds only at minimal local dimension 2^n and gives a commutator form K that need not equal B; K = B needs a further transvection covariance assumption.
- Bilateral Reuse (D >= 4^n) needs n >= 2; for one cell there are no distinct nonzero compatible questions. The Lean partner condition is checked only for n = 2.
- The One-in-Fifteen bound assumes exact one-question calibration at minimum dimensions; attainment is claimed only for n = 2; it bounds mean error, not per-block failures.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `Response.Algebra.reveal` (`Expose.lean`): In any Response.Algebra W (symmetric, alternating, separating Boolean test with test(join x y) z = test x z XOR test y z), if test x u = true then x differs from flipAt u x, and for every probe p and offset d the XOR of test x p with test (flipAt u x) applied to flipAt u (p join d) equals test x d. No finiteness or coordinates assumed.
- `Response.Algebra.hide` (`Expose.lean`): In any Response.Algebra, for distinct questions x and y and any two offsets d, e, there is a self-inverse translation t such that the XOR readout for (x,y) at offset d and probe p equals the readout at offset e and probe p join t, for every p. This is a coupling statement; the uniform-histogram form of the Invisible Offset Theorem in the README is a written argument.
- `Response.Algebra.memory` (`Expose.lean`): If u is active (test u t = true for some t), then any store : W -> M with a read function that returns, for every offset d and every x with test x u = true, the post-flip answer B.afterFlip u x (flipAt u x) p d, must be injective on offsets. Uses Response.Algebra.distinguish (for d != e there is a moved x with test x d != test x e).
- `PairMemory.bothBits` (`Expose.lean`): On the native one-cell algebra (G = Bool x Bool with the v6 comparison chiB and XOR addition), flipping at gX, the settings (gZ, gXZ) and (gXZ, gZ) return d.2 and d.1 XOR d.2 for every offset d and probe p (decided by kernel).
- `Response.Algebra.all_commute` (`Reuse.lean`): For an algebra with the HasPartner property and any A : V -> M into an associative, left-cancellative multiplication with A(join x y) = A x * A y whenever test x y = false, A u and A v commute for all u, v. Conditional algebraic step of the Bilateral Reuse Theorem; the measurement argument that leads to the multiplicativity hypothesis is in Quantum.md only.

*Where its own notes say more than the Lean or the computation supports.*

- Quantum.md section C ('The Pauli Rigidity Theorem') opens by assuming only the full offset table (1) and asserts the Aₓ span M_q, which silently needs minimal local dimension D = 2^n; the project audit (results-codex.md row 166) records it as false as stated and valid only at minimal local dimensions. README and Theorems.md do say 'at the smallest dimensions'.
- README 'What Lean checked' is accurate for Expose.lean, but the table of minimum per-station resources (16 states, dimension 4, dimension 8, dimension 16), log2 D + E >= 2n, D >= 4^n, Bell substitution and the 1/15 bound are written proofs with numerical checks, not Lean theorems.
- The Six Petersen Exceptions counts (28,626 / 6 / 4,136) and the exclusion of dimensions 5-7 are a Python enumeration plus written arguments; Menus.lean only certifies commutation identities for two representative menus.
- Theorems.md coins 27 'Theorem' names for results that include written arguments, Python checks and known material; the project audit records the six exceptions as known two-spreads (Muller et al., arXiv 2305.10225) and the Bell substitution construction is Bennett-Wiesner encoding, as Quantum.md itself cites.
- and 1 more, listed in `catalogue.json`.

*Replay.* 7 of 7 Lean files pass; 69 theorems in them.

Later version of: Obelisk-pair-memory.zip (Dec 12 19:35, 22 files, before Menus.lean, menus.py, explorer, plates and pooling/ were added).

### persistent-memory

**One backup, many possible recovery times (persistent backup labels across several recovery horizons)**

Codex thread `01a26729`; December 12, 2026 (files 19:26-20:12; zip Obelisk-persistent-memory.zip at 20:12).

*Question.* When one stored label, fixed before the recovery time is known, must let a decoder recover the start of an exchange dynamics at any of several possible times, how many labels (fixed backup bits) are needed compared with the cost at each time separately?

*What it shows.* Lean (3 files, Mathlib only, recorded clean replay) proves the general bookkeeping for a label chosen once and decoders chosen per time: feasibility equals covering the starts by k intersections of per-time success sets (intersection_cover), infeasibility on any set of times is already witnessed on at most k^N of them (finite_witness), and adding times never lowers the minimum (horizon_mono). It also proves several conditional or finite instances: with four starts and two horizons, two labels suffice per horizon but four are needed jointly, assuming stated pair-mask hypotheses about what programs can recover (crossed_pairings); N starts each exceptional at its own horizon need N labels jointly but 2 separately, assuming the exception hypothesis (one_bit_horizons, subset_labels); with zero exchange gates and four wire laws assumed, one encoder works on a set of times iff it works at their gcd (common_divisor, successful_times, all_horizons); on the 10-element indexed model, cost is 4 bits for zero gates with an odd time and 0 bits otherwise, assuming the partner identity S(u,u+5,-u)=3u (ten_directions); and for one explicit eight-start, seven-time, nine-bin integer instance, 1 bit per time and 3 bits jointly (quantized_pairings). The general headline results (any r selected times cost exactly r bits for every positive budget, the 2*ceil(h/2) and 2*lcm(Q,2) formulas, the Linear Exception, Hamming Ball, Last Bit and Split Bin theorems) are written proofs with finite Python replays, not Lean. Not shown: the exact minimum label count in the 992-start example (between 17 and 31), a classification of all rational exchange programs, any physical storage or energy claim.

*What it assumes.*

- Model is stipulated: projective directions with x -> -3x per simultaneous exchange round, four recorded wires (x, Jx, -x, J(-x)); the study says it gives no physical storage, heat, gravity or theory-of-everything claim.
- Cost counted is only ceil(log2 K) fixed label bits; program bank, constants, encoding and clock are free; the decoder learns the time after the label is stored.
- crossed_pairings assumes the Masks hypotheses (pair containment and attainability) about actual one-exchange programs; evidence for them is the Python certificate in Crossing/.
- one_bit_horizons and subset_labels assume the IsException property on the observations and zero gates.
- common_divisor, successful_times and all_horizons assume four wire laws (identity, composition closure, involutions, commutation with F) and zero gates; all_horizons also takes a gcd-defining property as hypothesis.
- ten_slots/ten_directions are on a 10-element indexed model (Fin 10, step 7x) and assume S(u,u+5,-u)=3u.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `ExchangeMemory.Persistent.intersection_cover` (`Formal/Persistent.lean`): For any finite set of starts A, records indexed by time, program semantics and set of times H: a single encoder into k labels with a per-time bank of k programs recovers every start at every time in H iff A is the union of k sets, each the set of starts that one fixed per-time choice of programs recovers at every time in H. Fully general, no extra hypotheses.
- `ExchangeMemory.Persistent.finite_witness` (`Formal/Persistent.lean`): If k labels do not admit persistent recovery over a possibly infinite set of times H, then some finite subset J of H with |J| <= k^|A| already fails. General, no hypotheses beyond the failure.
- `ExchangeMemory.Persistent.horizon_mono` (`Formal/Persistent.lean`): For the exchange-program model with gate budget L (and nonempty X), the minimum number of persistent labels over a set of times J is at most the minimum over any superset H.
- `ExchangeMemory.Persistent.Crossed.crossed_pairings` (`Formal/Persistent.lean`): Given four starts and two horizons, and assuming the Masks hypothesis (every program's success set at horizon one lies in one of the pairs 01,12,23 and at horizon two in 02 or 13, and the covering pairs 01,23 and 02,13 are each attained by some program), then at each horizon separately k labels work iff k >= 2, and one encoder for both horizons works iff k >= 4. The mask hypotheses about the rational exchange programs are supported only by a separate Python certificate and written classification.
- `ExchangeMemory.Persistent.one_bit_horizons` (`Formal/Persistent.lean`): For zero-gate programs (projections and constants), a finite set A of at least 2 starts, and horizons indexed by the starts, assuming each start i is exceptional at its horizon (no wire shows i on start i, and one common wire shows every other start): each horizon alone needs exactly 2 labels, while one encoder for all horizons needs exactly |A| labels. subset_labels gives |H| or |H|+1 for a requested subset H.

*Where its own notes say more than the Lean or the computation supports.*

- The README's opening bullet ('for every fixed positive exchange budget ... any r selected times need exactly r fixed bits', The Full Price of Timing Theorem) is a written proof in Timing.md that relies on The Linear Exception Theorem and an external independence input; none of it is in Lean.
- README says of the 992-start replay 'The cost is exactly five bits'; bounds.log records this as conditional on the written lower bound and excludes the two-exchange correction lemma, cyclotomic independence and any search over real-constant programs.
- The Independent Horizons Theorem is listed as 'Written proof, 16-start replay'; witness.log says the eight menu counts were verified conditional on mixed-triple exclusion.
- The Quantized Pairings Theorem row states the general formula 'worst-case labels equal 2*ceil(h/2)'; Lean proves only the single eight-start, seven-time, nine-bin instance with the modular update and binning taken as definitions.
- and 2 more, listed in `catalogue.json`.

*Replay.* 3 of 3 Lean files pass; 118 theorems in them.

## Recovery: tests and extensions of the recovery theorem

### Obelisk-Comparison-Sufficiency

**Which comparisons suffice? (Obelisk Comparison Sufficiency)**

Dec 12 2026, files 11:48-11:55 (zip #42 in the artifacts ledger, 11:55).

*Question.* Once a bag's internal disagreement rate cannot be recovered from an unmarked local table of normalized comparison scores K, how many marked relabelings or certified balanced (tie) reference bags are needed to recover it, and does the arithmetic pick out which clock measures free fall?

*What it shows.* For a four-bin bag p = (a,b,c,d) with nonzero total, the rate m = Q(p)/t^2 equals 3(1 + 2K(p,Cp) + K(p,C^2 p))/16, where C is the repository's Z four-cycle relabeling. So two fixed cyclic self-comparison scores determine m. Lean also proves one concrete collision: (4,2,4,2) and (5,3,1,3) have equal totals and equal one-cycle scores but different rates. Lean further proves the scalar inequalities that force three calibrated tie references to be collinear, a three-score decoder identity, and an exact 12-4-1-1 / 24-8-2-2 / 48-16-4-4 tie panel that decodes two test bags correctly. The general claims are written proofs only, not Lean: that every nontransitive relabeling group fails, that two tie anchors never suffice on any open set, the geometric lift onto the quadric, and the clock comparison (time ratio (2/3)^((1-lambda)/2) between a tie and a uniform bag). The note states that none of its counts is a minimum over all possible operations, that the two-anchor lower bound covers only fixed tie references, and that the arithmetic cannot choose which clock or free motion is physical.

*What it assumes.*

- Every Lean result is algebra over real four-bin 'bags' (Bool x Bool -> R). Most need only a nonzero total, not positivity. Differential and open-set claims need positive real or continuously extended counts.
- Relabelings and certified tie references are assumed to be available as marked data. The README says no physical access to a relabeling, a balance test or a clock is derived from the Boolean primitive.
- The three tie references must already be certified (m = 1/2 exactly), chosen before seeing the probe, with known mutual scores. The decoder is exact but makes no claim of numerical stability; at small separation delta the denominators shrink, and mixing amplifies additive errors by 1/h^2.
- The minimality claims hold only inside stated experiments. 'Two tie anchors fail' covers fixed tie references only, not nontied references, marked copies, adaptive interventions or finite discrete domains. The local reflection converse does not apply to the global positive domain. None of the counts is a minimum over all possible operations.
- Unformalized parts: the general orbit/projection argument, the geometric lift, the implicit-function lower bound and the clock interpretation are written proofs. The Lean covers only scalar steps and concrete numeric instances.
- The Python checks (SymPy 1.14.0, rational arithmetic) cover the 30 subgroups of S4, 24 single-generator extensions and both decoders on 6,561 bags with entries 1..9. These are consistency checks, not proofs.
- and 1 more, listed in `catalogue.json`.

*Main theorems.*

- `OrbitScores.cyclic_recovery` (`minimum-recovery/sufficiency/OrbitScores.lean`): For real a,b,c,d with a+b+c+d != 0 and p = bins a b c d: rate p = 3*(1 + 2*score p (turn p) + score p (turn (turn p)))/16. Here turn is pullback along Cycles.cycle Forcing.Z, sending (a,b,c,d) to (b,c,d,a); score p u = 1 + 2 q(p-u)/(3 total p total u); rate p = q p/(total p)^2. Positivity is not assumed.
- `OrbitScores.one_fails` (`minimum-recovery/sufficiency/OrbitScores.lean`): For the concrete bags p = (4,2,4,2) and u = (5,3,1,3): equal totals, equal one-cycle scores score p (turn p) = score u (turn u), and different rates. This is one counterexample for this four-cycle. The general claim that no single permutation score works is prose.
- `OrbitScores.fixed / OrbitScores.fixed_rates` (`minimum-recovery/sufficiency/OrbitScores.lean`): Every named exchange (Otherness.Exchanges.named l r x) fixes bags of the form (a,b,b,a). Concretely, (5,1,1,5) and (3,3,3,3) have equal totals but rates 23/36 and 3/4. So the named exchanges alone cannot separate these two bags.
- `OrbitScores.local_mixing` (`minimum-recovery/sufficiency/OrbitScores.lean`): If total p = total u, then score p ((1-h)p + h u) = 1 + h^2 (score p u - 1) for every real h. Mixing at a known fraction h scales the score deficit by h^2.
- `Alignment.rigid` (`minimum-recovery/sufficiency/Alignment.lean`): Pure real-number lemma. Assume h > 0; a,c,u,v >= 0; a^2-b^2 = c^2-d^2 = h; u^2 = 1+a^2; v^2 = 1+c^2; (b-d)^2 <= s^2 <= (b+d)^2; and either (av-cu)^2 - s^2 or (av+cu)^2 - s^2 equals 4h(1+h). Then the minus case is impossible, b = d = 0, a = c and s = 0. The link from these scalars to bag scores (sinh/cosh of rapidity differences, chord lengths) is an input that is not formalized. Companions same_side and opposite_bound give the two one-sided bounds.

*Where its own notes say more than the Lean or the computation supports.*

- The ledger headline 'Two cyclic scores suffice, one never does' is stronger than the Lean. Lean proves the two-score formula and one counterexample for one four-cycle. 'Never' (no single permutation score works, every nontransitive group fails) is prose plus a Python check over the 30 subgroups of S4.
- The README section 'The three-reference theorem' presents a theorem whose Lean content is only scalar algebra. The lift to the quadric, the claim that calibrated scores force collinear ties, and the minimality claim that two tie anchors fail on every open set are written proofs. Alignment.lean says itself that the identification of scalars with bag scores is an input. The README does disclose that these parts are written proofs.
- The section title 'Which clock measures free fall?' uses physical language. The content compares two candidate metrics on prescribed paths. It does not select a clock, and no physical measurements were made; the README says so in its body.

*Replay.* 15 of 15 Lean files pass; 171 theorems in them.

### change-question

**What survives a change of question? (Nine-Question Theorem and companions)**

Codex thread `01a267af`; Dec 12, 2026, 19:25-19:42 (file times); Obelisk-change-question.zip at 19:41.

*Question.* From adjacent-answer disagreement records alone, with no absolute answers, start labels or frequencies, how short a fixed question sequence forces a deterministic instrument of at most four states to be the native v6 rule (answer chiB(q,p) up to one global flip, update p -> p XOR q), and what invariants and what failures follow?

*What it shows.* In Lean (25 standalone modules, Std only, plus 8 copied/checked v6 definitions), it proves that for any deterministic machine with three questions X, Z, Y and at most four states, if all four specified 8-bit adjacent-disagreement records occur on the fixed word XZYZYXYXZ, then the machine is conjugate by a bijection to the native v6 rule (answer = chiB(charge q, p) XOR one global bit k, update = add p (charge q)); and that no word of length at most 8 has this identifying property (a kernel-checked certificate of rival four-state machines for 1,389 normalized words, transported to all letter orders, plus a separate argument for words omitting a question), so 9 is the minimum length of a single fixed word under this observation. Conditional on the same hypotheses, two-state invariants under a common update are exactly functions of the XOR difference, one-state invariants are constant, and the difference is preserved in one step iff both states get the same question. Companion results: a seven-setting alternative protocol; an eight-state 'entry layer' model with identical answer histograms for every word but no common ordinary start for XZ vs ZX reuse; a five-state counterexample showing the four-state bound is essential; prediction/stabilization lemmas for hidden memory (After, Tail, Return); a common-split classification for answer-preserving reversible moves; and an integer-only parity-gap formula for anonymous answer columns. Not shown: any physical data, any bound on memory (the four-state bound is assumed), any quantum/Born-law or Bloch-direction content, anything about adaptive experiments or total trial counts, and no complexity-theoretic result.

*What it assumes.*

- Deterministic, time-independent machine with exactly three named questions; each question reads a bit then updates the state.
- At most four internal states (Echo.AtMostFour) is a hypothesis of nine_questions, Optimal.Identifies, Seven and the invariant theorems; Five.lean shows the conclusion fails with five states.
- Observation is ordered adjacent-disagreement bits within a single run; absolute answers are discarded. Losing order or pooling rates is not covered.
- Optimality of 9 is for a single fixed word replayed from enough starts; it is not a bound on total trials, adaptive experiments or sets of settings.
- The recovered rule is determined only up to one global answer flip k and a relabeling of states.
- After.stable/Tail/Return require that a reference start exists for every continuation (or a return property); passing one nine-question test without a state bound is weaker.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `ChangeQuestion.Word.nine_questions` (`Nine.lean`): For any type S and machine M (step, answer for questions X,Z,Y) with S having at most four elements (Echo.AtMostFour), if for each of the four reference profiles p some start s of M produces the 8-bit adjacent-disagreement record target p on XZYZYXYXZ (hypothesis observed M), then the recovered index map S -> Bool x Bool is bijective and there is one bit k with M.answer q s = chiB(charge q, index s) XOR k and index(M.step q s) = index s + charge q, for every q and s. No injectivity, repeatability, charge table or shared start is assumed beyond the at-most-four-states bound.
- `ChangeQuestion.Optimal.nine_is_optimal` (`Optimal.lean`): The word test = XZYZYXYXZ has length 9, satisfies Identifies (every machine with at most four states that, for every reference start p, has a start whose adjacent disagreements along the word agree with the native core machine from p, is conjugate to the core by a bijection and a global answer flip), and every word w with Identifies w has length at least 9 (via Optimal.minimal and Short.all_shorter).
- `ChangeQuestion.Short.all_shorter` (`AllShort.lean`): For every word w over {X,Z,Y} of length at most 8 there is a machine M on Bool x Bool whose adjacent disagreements agree with the native core machine from every start p along w, yet M is not related to the core by any relabeling and global answer flip (not Calibrates). Built from Short.shorter (decide +kernel certificate over 1,389 first-appearance-normalized words using all three letters), transported over letter permutations, and a separate construction for words missing a letter.
- `ChangeQuestion.Word.two_states` (`Invariant.lean`): Under the same hypotheses as nine_questions (at most four states, observed M), a function f : S -> S -> V of two states is invariant under applying the same question to both states iff f factors as g(index s XOR index t). Companions in the same file: same_question (the difference is unchanged after questions q and r iff q = r), reach, one_state (every single-state invariant is constant). Motion.invariant proves the unconditional analogue for translations on Bool x Bool.
- `ChangeQuestion.Seven.seven_settings` (`Seven.lean`): For at most four states, if every question repeats its answer immediately (XX, ZZ, YY), the XZY adjacent-change record takes all four values, and the endpoint comparison is constantly 'differ' on XZX, ZYZ and YXY, then there is a bijective labeling to Bool x Bool, a global bit k with a q p = chiB(charge q, label p) XOR k, label(F q p) = label p + charge q, and every update is an involution.

*Where its own notes say more than the Lean or the computation supports.*

- Headline 'Every invariant of two states moved together is a function of their difference' is stated in bold without qualification; the Lean (Word.two_states) holds only for machines satisfying the nine-record hypothesis with at most four states, or (Motion.invariant) for translations on Bool x Bool. The next sentence of the README does limit it to 'the smallest deterministic model'.
- 'Then exactly four states are needed': Lean assumes at most four states (Echo.AtMostFour) as a hypothesis; the four observed records give only the lower bound. The README itself later says minimality is an additional modeling decision.
- The 'Computational complexity' bullet ('Assuming P=NP cannot decide which of the two first-question populations generated them') is a prose remark that follows from equal histograms; no complexity statement is formalized.
- The Parity Gap Theorem's interpretation (fewest rows inconsistent with a single even profile under realignment) is argued in Anonymous.md; Lean proves only the integer coupling range and minimum, as the README acknowledges.
- and 1 more, listed in `catalogue.json`.

*Replay.* 26 of 26 Lean files pass; 172 theorems in them.

### disagreement-bridge

**What otherness needs to remember: a linked two-preparation disagreement test whose pooled one-bit rate reads off the fraction of strict-interior names (p = 1/2 + K/(192N) at depths 1/2, 3/4)**

Codex thread `01a267af`; Dec 11 2026, 21:36 to 21:45 (file times); zipped as Obelisk-disagreement-bridge.zip at 21:45.

*Question.* Can a single pooled one-bit probability, from comparing a point with its Obelisk swap, recover how many names of a setpoint assignment lie in the strict interior, and which parts of the sampling design (uniform charge, pair-type weights, keeping the two preparations linked) are forced by that requirement?

*What it shows.* In a modelled experiment where each charge axis returns an independent +-1 sign whose mean is the Bloch coordinate (Pooled.other), Linked.lean proves that a specific sampling plan (charge uniform 1/3, cross comparison 1/2, swap-self b/(2(a+b)), site-self a/(2(a+b)), save 'disagree' on cross and 'agree' on self) gives rate 1/2 on corners A, B, C and 1/2 + (b-a)^2/12 on the interior corner I, so that over any record-respecting assignment on a finite name set the summed rate is |names|/2 + (b-a)^2/12 times the number of strict-interior names (1/192 per interior name at a = 1/2, b = 3/4). Sharp.lean proves that, within that plan family, requiring the pooled rate to recover the interior indicator over all two-atom mixtures of (corner, direction) atoms forces exactly that plan, and Device.lean/Bound.lean prove that any randomized processing of the two signs, under the same recovery requirement, cannot make the I-versus-A gap on axis 0 exceed (b-a)^2/12. Side results: Height.lean shows one cone question at a single height 0<h<1 already forces equal charge weights; Tail.lean is pure algebra extracting a count histogram from one scaled number; Relative.lean shows pairwise comparisons fix the Gram geometry but not the handedness sign of a triple. Not shown: no physical device or quantum operation producing the swap (the aligned preparation is assumed), no finite-sample or efficiency result, the P vs NP paragraph is prose relying on the earlier obelisk-native reduction, and the optimality is only for this two-preparation model; the later lean-walk audit found the 1/192 figure depends on the numerical depths (squaring them gives 25/3072) and that on restricted networks with equal cover sizes the cross comparison alone doubles the gain.

*What it assumes.*

- The measurement model is assumed: along each charge axis a state of Bloch coordinate u gives an independent +-1 sign with mean u, and two preparations disagree with probability Pooled.other u v = ((1+u)(1-v)+(1-u)(1+v))/4. This comes from copied input modules (Pooled, Calibrated) of minimum-recovery, not derived.
- Preparation assumption: a source can prepare independent copies at x*n and y*n with a common (possibly unknown, varying) unit direction n per draw; the swap is supplied, not produced by any quantum operation. Misalignment (dot product c) adds xy(1-c)/12 and can mimic the signal (control: 25/48 for corner A with orthogonal directions).
- Depths are strict seeds 0 < a < b (b <= 1 for the network theorem); the 1/192 figure holds only at a=1/2, b=3/4.
- Network theorem requires every name to occur in some row (Endpoint.Used) and every row to satisfy the setpoint record Endpoint.record a b; it is a statement about the sum over a finite name set, with each name sampled uniformly.
- The forcing (iff_design) and optimality (optimal) results quantify recovery over all two-atom mixtures of (corner, direction) atoms with arbitrary real weights, a stronger requirement than recovery on one fixed network; iff_design also fixes the agree/disagree output rule.
- Optimality is only within the two-preparation, single-common-charge, sign-pair-channel model; no claim for other measurement resources or adaptive repeated trials (stated in README).
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `Anon.network` (`Linked.lean`): For any ternary record relation H in which every name occurs (Endpoint.Used H), depths 0 < a < b <= 1, an assignment f of (x,y) pairs whose rows all satisfy Endpoint.record a b, any per-name unit direction d, and any finite set of names: the sum over the names of the test rate under the chosen plan equals |names|/2 + (b-a)^2/12 times the number of names whose point Obelisk.ofPair is InStrictInterior. At a=1/2, b=3/4 this is the README's p = 1/2 + K/(192N) after dividing by N. The rate is the modelled disagreement probability, not a derived quantum measurement.
- `Anon.four` (`Linked.lean`): For 0 < a < b and any unit direction d, the chosen plan gives rate 1/2 at corners (a,a), (b,b), (a,b) and 1/2 + (b-a)^2/12 at the interior corner (b,a). Anon.evaluate gives the general closed form 1/2 + (x-y)(bx-ay)/(12(a+b)).
- `Anon.iff_design` (`Sharp.lean`): For 0 < a < b and any sampling Plan (nonnegative masses for cross/swap-self/site-self comparisons on each of three charge axes, summing to 1), the pooled rate recovers the interior indicator over all two-point mixtures of (corner, unit direction) atoms (Forcing.Recovers (avg readout) (avg inside)) if and only if the plan equals the chosen one (cross 1/6, left b/(6(a+b)), right a/(6(a+b)) per axis). The agreement/disagreement output rule is fixed in this theorem.
- `Anon.generic_failure` (`Sharp.lean`): For any plan other than the chosen one, given countably many dense requirements, there is a Cohen-generic choice of twin populations meeting them on which the interior target differs and avoids every one of a countable list of prior bit sequences (built from the copied Forcing.missing_is_cohen).
- `Anon.optimal` (`Device.lean`): For 0 < a < b and any Device (a plan plus an arbitrary randomized output table on the four raw sign pairs for each of the nine settings), if the device's pooled bit recovers the interior indicator over all two-atom mixtures, then |rate(I, axis 0) - rate(A, axis 0)| <= (b-a)^2/12. The bound is on the axis-0 gap within this two-independent-preparation, single-common-charge model; it says nothing about other measurement resources or adaptive schemes.

*Where its own notes say more than the Lean or the computation supports.*

- Headline 'This is the largest possible gap ... even if we allow any randomized rule for turning the two signs into a bit': Device.optimal bounds only the axis-0 I-versus-A gap, and only under the requirement that the rate recover the interior indicator over arbitrary two-atom mixtures of any corners and directions (not just populations of legal network assignments). The later lean-walk audit showed that on restricted networks (equal cover sizes) the cross comparison alone doubles the gain to (b-a)^2/6; the earlier review records this as '1/192 optimality ... weakened'.
- The '1/192' is not a structural constant: it is (b-a)^2/12 at the chosen depths a=1/2, b=3/4. lean-walk's adjacent checks note that squaring the depths keeps the interior fraction but changes the gain to 25/3072.
- Title and opening ('What otherness needs to remember', 'The two preparations must still be linked') present the linkage as a necessity of otherness; Lean proves only formulas in a model where the binary disagreement law, independent aligned preparations of a point and its swap, and the row-sharing experiment are assumed inputs. The README's own scope paragraph says this.
- 'A polynomial method to decide whether the minimum is 1/2 is equivalent to P = NP on that family' is prose resting on the earlier obelisk-native reduction; it is an NP-hardness statement for a constructed decision problem, not formalized here and not a result about P vs NP itself.
- and 2 more, listed in `catalogue.json`.

*Replay.* 20 of 20 Lean files pass; 207 theorems in them.

### minimum-recovery

**How much of Obelisk must be kept? The minimum-recovery tree: a minimum set of existing theorems for the six locked classifications, followed by 34 sub-studies on deriving the theory from binary otherness, and a 36-review falsification run**

Codex thread `01a267ee`; Dec 11 19:51 to Dec 13 14:32, 2026 (top level and repo/ Dec 11 19:51-20:49; falsification Dec 12 07:30-07:58; lifting/PHYSICAL.md last file Dec 13 14:32).

*Question.* What is the smallest set of existing Obelisk results (or of primitive assumptions about a binary comparison) from which the foundational v6 results can be recovered, and how much of the theory can be derived from bare otherness without assuming it back in?

*What it shows.* The checked core result (repo/Locked.lean) is about the six locked boundary classifications on the rational chart: four of them (apex, exterior site, closed region, cell) determine all six, and any fixed subset of truth values that separates all legal points must contain at least four (Locked.necessary), at a cost of 19 existing theorem declarations; dependency counts for larger targets come from a proof graph of main at ceac0e4 and show no logical independence. The first top-level result, a two-comparison orbit test that recognises the eight v6 signed words (Recovery.recovery), is proved in Lean, but the folder's own correction says it fails on the four named distinctions themselves, and the 'zero extra theorems' count is an artifact of inlining proofs. The 34 sub-studies prove many small conditional theorems about a symmetric zero-diagonal Boolean comparison table, for example: composition is unique exactly when a parity bound holds (Edge Parity), a sign-free threshold equivalent to closure, a completeness theorem S |- b iff b in S-perp-perp (already known), occurrence of a comparison cannot be certified from answers, and a profile does not fix identity or originality. Every attempt to derive physics (the Born law, gravity or focusing, free fall, Lorentz signature, dynamics) from otherness alone ended either with the key step as an explicit hypothesis or as a no-go. The falsification run (36 reports) concludes 'the unconditional reconstruction fails' and gives Lean countermodels (a direct detector with acceptance 721/1458, and a vacuum wave). It did not show that Obelisk follows from otherness, and it did not show a universal axiom minimum.

*What it assumes.*

- All tables in the sub-studies are assumed symmetric with zero diagonal and at least one positive entry; on two answer values this forces XOR. Many results also assume exact pair balance (every two distinct rows agree on half the probes), a silent row, or a nondegenerate alternating form on the completed profile space.
- Recovery.recovery assumes both operations are involutions and is local to the orbit of p; it does not apply to the named distinctions, where it fails.
- Locked results use the rational v6 chart with r >= 0, r^2 = x^2 + z^2 and heights 0 <= h <= 1, and a fixed (non-adaptive) subset of the six answers; recovering the propositions themselves needs 21 existing results plus two new proofs (Rebuild.lean).
- repo/Selection.lean assumes 1 < d, d^2 < d + 1 and s^2 = d^2 - 1 in the real recoupling model.
- Edge Parity and Sign-Free Threshold: the parity bound (Votes) and the threshold (Light) are hypotheses equivalent to closure, not consequences of otherness.
- Born-law results (from-otherness, otherness, tie, reverse) take the Bloch-ball state model, the signed exchanges and the binary probability law (1 +/- u)/2 as inputs; reverse/ conclusions about dynamics are conditional on enforcing balances throughout a stationary evolution.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `Recovery.recovery` (`Orbit.lean`): For any type S, maps x z : S -> S with x(x s) = s and z(z s) = s for all s, and a point p: (xzxz p = zxzx p and xzxz p != p) iff there is a labelling f of the eight v6 signed words (ObeliskV6.Forms.HarmonicQuadruple.Word) by states with f(1) = p, f(wX*a) = x(f a), f(wZ*a) = z(f a), and distinct words acting differently on the orbit. Local to the orbit of p. The two-query and depth-four lower bounds in the README are paper proofs plus enumeration of carriers of size 1 to 6 (controls.log). The folder's correction (repo/RESULT.md) states that this test fails on the four named distinctions, whose swaps commute; the sign exists only on vector representatives.
- `Locked.necessary (with Locked.four_reads, Locked.rows)` (`repo/Locked.lean`): On points of the rational v6 chart (Pt Rat Unit) with Reads p p.r 0 and 0 <= h <= 1: any fixed choice of which of the six classification answers (apex A, interior I, lateral interface G, exterior site E, closed region C, cell K) to keep, if it separates every two such points with different six-answer tuples, must keep E and K and either (C and (A or I)) or (A and I and G); so at least four answers are needed. four_reads: given Reads p x z, the six facts equal a fixed decoding of four form-side tests (remainder zero; 0<=h<1 and det<=0; 0<=h<=1 and PSD; exterior and StateOK), via the existing main theorems pointA_iff, exterior_iff, inCone_iff, isCell_iff. rows: six explicit points (r,h) = (1,1),(0,1),(0,0),(1,0),(1,1/2),(2,1/2) with their answers. Adaptive questioning or new questions are outside the statement.
- `Recovery.positive_pairings_iff_exchange and Recovery.one_test_iff_positive_pairings` (`repo/Selection.lean`): For real d with 1 < d, d^2 < d + 1 and s^2 = d^2 - 1: the 14-dimensional four-cell loop Gram form gram4Quad d is positive semidefinite iff Z X_d Z = -X_d with X_d = F Z F (F the recoupling matrix); and the single test vector jw4Vec(d) gives a nonnegative value iff the whole form is PSD. Both are short compositions of existing main theorems (four_cell_ising_psd_iff, Harmonic.ising_selects_harmonic); the selected value is d^2 = 2.
- `Parity.Table.criterion (Edge Parity Theorem; also all_triples, unique_composition)` (`balance/Criterion.lean`): For a finite symmetric zero-diagonal Boolean table D in which every two distinct rows agree on exactly half the probes (field orth of Table, balance/Fourier.lean): Votes (for every positive pair a,b and every row c, the triple sign sum over probes is >= 0) iff Closed (every pair a,b has a row c with D(c,t) = D(a,t) xor D(b,t) at every probe); under Votes that row is unique. The parity bound is an added hypothesis equivalent to closure, not derived from otherness; the README says so.
- `Parity.Table.threshold and sparse_iff (Sign-Free Threshold Theorem)` (`frontier/Orientation.lean, frontier/Boundary.lean`): Same pair-balanced finite table. threshold: Light (for every positive pair, the sum over rows c of |bias(a,b,c)| is < 2n, n the number of probes) iff Closed. sparse_iff: (every positive pair has fewer than four rows with nonzero bias) iff Closed. boundary_four: at mass exactly 2n the support has exactly four rows. Pair balance is an assumption; the README notes the threshold is equivalent to closure and gives no independent reason for nature to obey it.

*Where its own notes say more than the Lean or the computation supports.*

- Top-level README.md: the bold claim that two endpoint comparisons recognise 'exactly Obelisk's eight signed words' is retracted by the README's own correction line and repo/RESULT.md: the orbit test fails on the four named distinctions (the swaps on names commute; the sign lives only on vector representatives). The derivation from the orbit to formal sums, the 2x2 matrices and the boundary table is prose only; the Lean theorem stops at the faithful action.
- Top-level README.md: the 'minimum when the proof may be rewritten' of zero extra theorem declarations (Replay.lean, Verify.log) measures how proofs are stored after inlining, not a mathematical minimum. The correction note says this.
- Top-level README.md: the lower bounds 'two comparisons are minimal' and 'depth four is minimal' are paper proofs. The computer check (controls.py) only enumerates carriers of size 1 to 6 and one pair of cycles.
- repo/RESULT.md: dependency counts (19, 21, 24, 104, 268, 3,736, 4,183 declarations) are counts in a fixed proof graph of main at ceac0e4. They are upper bounds or graph facts, not axiom minima; the file says this establishes no logical independence.
- and 7 more, listed in `catalogue.json`.

*Replay.* 135 of 135 Lean files pass; 1007 theorems in them.

Later version of: ~/Developer/obelisk-v6-wt/Obelisk-minimum-recovery.zip (snapshot of the top level and repo/ at Dec 11 20:49, 54 files); About 26 zips in obelisk-v6-wt package individual sub-folders as they stood (e.g. Obelisk-pooled-otherness.zip, Obelisk-from-otherness.zip, Obelisk-Falsification.zip, Obelisk-Composition-Thresholds.zip, Obelisk-Occurrence.zip); basis/ and lifting/ Lean files have no zip.

## Forcing and exchange: what one exchange rule forces

### a-theorem

**A Theorem: recognizing the two-point exchange by counting on samples of at most three points, and by a loop on two copies (unfinished paper with two Lean files)**

Codex thread `01a267c5`; Dec 11 2026, 19:06-19:12 (Lean 19:06, tex and pdf 19:12).

*Question.* Can the exchange law s(u)=v iff u is not v be recognized from two counts on small samples (how many points stay in the sample, and whether the marked point is in it), and from a two-copy loop that leaves a record?

*What it shows.* Two Std-only Lean files (no saved compile log) prove: (1) for any type B, map s and marked point a, the exchange law (for all x y, s x = y iff x is not y) holds iff the composite of C(u,t)=(s u,t) and M(u,t)=(u, t if u=a else s t), done twice, equals F(u,t)=(u,s t) and F is not the identity (LoopTest.law_iff_loop); (2) the same law holds iff every list S of 1 to 3 distinct points satisfies k^2+d^2 <= |S|^2, where k counts points of S sent back into S and d = | |S| - 2*[a in S] | (ReturnTest.criterion); if the law fails some such S has 9*score >= 10*|S|^2 (ReturnTest.gap), and a three-point example shows that samples of size 2 do not suffice and that 10/9 is attained (ReturnTest.Sharpness.sharp). The law can only hold when B has exactly two points and s swaps them, so the result is a small-sample test that recognizes the two-point swap among all self-maps of an arbitrary set. The 7-page paper A-Theorem.tex also states, with hand proofs only (nothing in Lean here), a weighted 5/4 bound, a sums-of-squares/removable-share formula h* = 1 - r for 2x2 Hermitian matrices, a 'cost of a name' theorem (least quantum dimension 2^(n-1), least total dimension 2^n, and error (1/2)||E - RER|| for one extra non-exchange-invariant question) and a corollary identity (1-h*)^2 = tr(rho X)^2 + 4 eps^2. The paper was stopped by the owner after about ten minutes and is unfinished; nothing here is on main.

*What it assumes.*

- The exchange law (for all x y, s x = y iff x != y) holds only when B has exactly two elements and s swaps them; the theorems characterize that case among all maps on all types.
- Return.lean assumes decidable equality on B and represents finite sets as lists without repetition of length 1 to 3; all comparisons are in natural numbers (scaled by |S|^2).
- The mark a is fixed throughout; the counting criterion is relative to that a.
- Sharpness (that size-3 samples are needed and that 10/9 is attained) is shown by one explicit three-point example, not a general lower bound for all non-exchange maps.
- No compile log exists in the folder; the Lean files carry #print axioms lines but their output was not saved. The results rest on the files compiling, which was not recorded here.
- The weighted bound, matrix, boundary and quantum memory ('cost of a name') results are stated and proved by hand in the .tex only.
- and 1 more, listed in `catalogue.json`.

*Main theorems.*

- `LoopTest.law_iff_loop` (`verification/Loop.lean`): For any type B, any map s : B -> B and any a in B (no finiteness, no invertibility assumed): (for all x y, s x = y iff x != y) iff ((C s o M s a) o (C s o M s a) = F s and F s != id), where C(u,t) = (s u, t), M(u,t) = (u, if u = a then t else s t), F(u,t) = (u, s t) on B x B.
- `ReturnTest.criterion` (`verification/Return.lean`): For any type B with decidable equality, any s : B -> B and a in B: Law s (for all x y, s x = y iff x != y) iff for every list S with no repeats and length 1 to 3, k^2 + d^2 <= (length S)^2, where k = number of x in S with s x in S, and d = |length S - 2| if a is in S, else length S (natural-number arithmetic). This is the paper's x(S)^2 + z(S)^2 <= 1 scaled by |S|^2.
- `ReturnTest.gap` (`verification/Return.lean`): Same setting: if Law s fails, there is a list S of 1 to 3 distinct points with 9 * score >= 10 * (length S)^2 (score = k^2 + d^2), i.e. x^2 + z^2 >= 10/9.
- `ReturnTest.law_of_gap` (`verification/Return.lean`): Same setting: if every list S of 1 to 3 distinct points has 9 * score < 10 * (length S)^2, then Law s holds.
- `ReturnTest.bound` (`verification/Return.lean`): If Law s holds, then every list S of 1 to 3 distinct points has score <= (length S)^2.

*Where its own notes say more than the Lean or the computation supports.*

- There is no README. The paper presents (E) as a law on an arbitrary, possibly infinite set B with any map s; but (E) itself forces B to have exactly two points and s to be their swap (the paper's own proof says so), so the 'Main Theorem' is a recognition test for the two-point swap; the generality is only on the side of the hypothesis being tested.
- Most of the paper (sign of the record, harmonic directions, weighted 5/4 bound, sums-of-squares theorem, boundary h* = 1 - r, the 'cost of a name' theorem on quantum dimension 2^(n-1) and error (1/2)||E - RER||, and the corollary identity) has hand proofs only; only the Main Theorem (Return.lean) and the loop lemma (Loop.lean) have Lean in this folder.
- The earlier review's catalogue attaches the name law_iff_loop to the x^2+z^2 <= 1 result; in the Lean, law_iff_loop is the two-copy loop statement, and the x^2+z^2 result is ReturnTest.criterion (with gap and Sharpness.sharp).

*Replay.* 2 of 2 Lean files pass; 12 theorems in them.

### charge-recovery

**What can one charge recover? (qubit from one binary charge; two-test closure in the four-row model; determinant-phase ambiguity)**

Codex thread `01a267b6`; Dec 11 2026, 21:26 to 21:41.

*Question.* How much of a qubit (and of a transport acting on it) can be recovered from the readings of one binary charge plus a few exchanges, and what stays ambiguous even with complete readings?

*What it shows.* Closure.lean proves, in the 2x2 complex four-endpoint model taken from main, that if two multiplication-preserving maps F, G of one of the four signed refinement tables satisfy FZ = +-Y, F^2 Z = -Z and GZ distinguishes the two X eigenstates (equivalently GZ = +-X), then the table must be the quaternion row, F is a signed exchange about X, the fixed 11-letter word (G.F.G)^3.G^2 is a signed exchange about Z, and the three charge responses at Z, FZ and H(FZ) are injective on all complex 2x2 matrices; the X-distinguishing condition is necessary and sufficient, and three exact scores against the repository +Y witness certify the hypotheses. Transport.lean proves that these complete state readings cannot recover the determinant phase of a transport U with |det U| = 1 (U and U/det U act identically; diag(i,1) is an explicit witness), and that real pair comparisons Re d_i, Re(d_i conj d_j) of determinants recover the family exactly up to one simultaneous complex conjugation, fixed by one signed nonreal reference. The headline 'three probabilities of otherness identify a qubit' (OneCharge.md) is a written proof under an assumed mixing/erasure law, reversible control and an exact rank condition; Lean checks only its interval inequalities and the arithmetic step of the pole count (Returns.lean), and geometry.py checks examples and counterexamples (4D control with the same first two returns, a polytope, an icosahedron) in exact arithmetic. Not shown: the reduction to SO(3), the ball, or the qubit identification in Lean; any measured or Obelisk-derived return values; anything about composite systems or physical dynamics. The forcing/ subfolder is an unmodified copy of the seven-module Cohen-forcing distribution.

*What it assumes.*

- All Lean results live in the fixed 2x2 complex four-endpoint model with main's signed refinement tables (ObeliskV6.Bridges.RefinementTable) and the repository crossing B and +Y witness (QuantumMemoryCutCoherence); maps must preserve the chosen row's multiplication.
- Closure: hypotheses FZ = +-Y, F^2 Z = -Z, and GZ distinguishes the X eigenstates; the score calibration additionally assumes a calibrated B or known +Z reference, exact means, and that the measurement belongs to the signed family (a general unknown instrument can also give score 0).
- OneCharge qubit theorem: assumes a compact convex preparation set in finite affine dimension, the erasure/mixing identity (p + Dp)/2 = ((1+z)/2)p+ + ((1-z)/2)p-, reversible affine T, the windows 0.65<=x<=0.68, |y|<=0.02, and exact det H_4 = 0. Hand proof; only arithmetic pieces in Lean.
- Quaternion-row reading via the double cover needs rotation paths up to homotopy; endpoint charge answers alone do not see the lift sign (stated in OneCharge.md).
- Transport: |det U| = 1 class; the coherent determinant-comparison experiment is an additional input; U and -U are not separated by determinants; no dynamics follow.
- Cohen forcing part (forcing/Cohen.lean) formalizes the countable dense-family projection for partial binary assignments with independent copies only; no ZFC names or independence statements.
- and 2 more, listed in `catalogue.json`.

*Main theorems.*

- `Forcing.Closure.recovered` (`Closure.lean`): For a row r of the four signed refinement tables (fixed commutator pairing, from main's ObeliskV6.Bridges.RefinementTable) and maps F, G : Signed -> Signed that preserve that row's multiplication, if (F Z) has underlying label XZ and F(F Z) = -Z, and G Z gives different measure values on the two X eigenpreparations, then r is the quaternion row (true,true), no non-neutral charge is preferred, F is a signed exchange about X, word F G = (G.F.G)^3.G^2 is a signed exchange about Z, and observed F (word F G) (charge, response at FZ, response at word(FZ)) is injective on 2x2 complex matrices. Finite model only.
- `Forcing.Closure.sharp / Forcing.Closure.missing` (`Closure.lean`): Given F with FZ labelled XZ and F^2 Z = -Z: G Z distinguishes the two X eigenpreparations iff the triple (charge a, response at FZ, response at GZ) is injective on 2x2 complex matrices; if it fails, the X-probe is not recovered (the 'differs' projection onto binary patterns is surjective, i.e. Cohen-generic disagreement is possible).
- `Forcing.Closure.from_scores (with score_table, crossed_reference)` (`Closure.lean`): Define score u = 2<u>_{+Y} + <u>_{+Z} using the repository witness rhoPlus and its image under the repository crossing B (crossed_reference: B rhoPlus B^dagger = the +Z preparation). score takes values +-3, +-2, +-1, 0 on signed 1, Y, Z, X. If score(FZ) = +-2, score(F^2 Z) = -1 and score(GZ) = 0 for row-preserving F, G, the conclusions of recovered hold. Assumes exact means and that the measurements belong to the signed family.
- `Forcing.Phase.all_inputs / Forcing.Phase.determinant_missing` (`Transport.lean`): For 2x2 complex U with |det U| = 1 and exchanges F about X, H about Z: the calibrated readings of U A U^dagger agree for every input A iff U and V have the same conjugation action; the readings do not recover Im det U (witness diag(i,1) versus its determinant-normalized partner C U from main's HermitianDualLift, det C U = (det U)^-1).
- `Forcing.Phase.relative_only` (`Transport.lean`): For any index type and families u, v : I -> C, the comparison data (Re u_i, Re(u_i conj u_j)) agree iff u = v or u = conj v (simultaneous conjugation). anchored: one index with nonzero, matching imaginary part forces u = v.

*Where its own notes say more than the Lean or the computation supports.*

- README section 'The operational result' says three probabilities of otherness suffice to identify a qubit and that 'the proof recovers dimension... forces the full rotation group... derives the Bloch ball'. That proof is on paper (OneCharge.md); Lean (Returns.lean) checks only interval inequalities and one arithmetic step of the pole count. README does say 'The geometric proof is on paper', but the heading-level claim reads as established.
- OneCharge.md's 'a rank test and two inequalities suffice' holds only under the assumed erasure/mixing law (1), affine mixing, reversibility, and an exact determinant condition det H_4 = 0; the example returns 1/6, 1/2, 2/3 come from a constructed model, not a measurement or an Obelisk-derived control (README says so).
- The earlier review (results-codex.md line 156) records this unit as 'three probabilities leave a qubit's phase ambiguous'. The folder actually claims three probabilities suffice for the qubit; the ambiguities it proves are the determinant phase of a transport (Transport.lean) and an X-mirror calibration ambiguity among 16 gate pairs (verify.py), not a qubit phase ambiguity.
- The 'eleven-letter word' minimality (no universal positive word below length 11; six of length 11; 16 admissible pairs) is a Python enumeration (verify.py), not Lean; README labels it computational.
- and 1 more, listed in `catalogue.json`.

*Replay.* 27 of 27 Lean files pass; 276 theorems in them.

Later version of: ~/Developer/obelisk-v6-wt/forcing (top-level seven modules; charge-recovery/forcing/ is a byte-identical copy and this folder extends it with Closure, Transport, Returns); ~/Developer/obelisk-v6-wt/Obelisk-Cohen-forcing.zip (the same seven-module distribution, Dec 11 21:12).

### forcing

**What otherness forces: the Cohen-forcing recovery packet and the one-exchange-axiom chain (forcing/ tree, 27 sub-studies)**

Codex thread `01a267b6`; Dec 11 2026 21:12 (top-level Cohen packet) to Dec 13 2026 10:54 (minimum-nine); later mtimes on Dec 13 23:13 are a Finder .DS_Store write only.

*Question.* Starting from Obelisk's charge-and-otherness table, and later from one proposed ternary exchange axiom on ports, which further structure is forced and which retained readings are indispensable, tested by Cohen-style forcing, explicit countermodels and exhaustive search?

*What it shows.* The top-level packet (Dec 11 21:12) proves in Lean, against obelisk-v6 at ceac0e4, that for a complex 2x2 matrix the Z-dephased reading plus two calibrated charge readings obtained from multiplicative maps of the eight-element signed charge group (one fixing X, one fixing Z) determine the matrix exactly, for every admitted orientation; that dropping any one of the three readings leaves a pair of eigenpreparations undistinguished; and that whenever a record fails to recover a target, the disagreement indicator onto Bool is surjective, so a generic sequence over finite partial assignments exists meeting any countable list of dense sets and avoiding any countable list of old sequences (a Rasiowa-Sikorski-style construction, not forcing over a model of set theory). The 26 sub-folders (Dec 11 21:29 to Dec 13 10:54) take a single ternary exchange sentence on one type of port as a proposed law and prove, each under its own extra hypotheses, finite and conditional consequences: any model with three distinct ports is infinite and its generated ports are indexed by fractions; a conditional Born-form reading and a complex-qubit form given bounded quadratic pooling; Boolean universality of three-charge otherness networks and impossibility of NAND with two charges; a minimum nine-question silent return under four added conditions. Negative results include: the axiom admits a reversible copier, a binary obstruction to exact halving of an exchange, no total internal evaluator, no forced reversibility, no forced aggregation from losing grouping, and requiring survival under composition makes every test constant. Not shown: that the exchange axiom is minimal or follows from charge and otherness (the axiom README calls it a proposed law with no shortest-description claim), that the added structure (signed lift, calibration, pooling, realization, four conditions) is forced, and the four-private-vertex NAND minimum and the Minimum Nine minimality/uniqueness are Python enumeration plus prose, not Lean.

*What it assumes.*

- Top-level packet imports main modules (Obelisk.Recovery, ObeliskV6.Bridges.RefinementTable, ObeliskV6.Analysis.Information.QuantumMemoryCutCoherence) and fixes the v6 four-charge refinement table and its cone-row signed multiplication.
- Context maps are restricted to multiplicative maps of the eight-element signed group fixing X (resp. Z) and moving the other charge; a symmetry requirement (no preferred nonzero charge) is assumed to select the cone row.
- State recovery is for complex 2x2 matrices with the repository's fixed calibration (crossing B and the diagonal phase); the same tests must be applied to both states; these are responses to alternative experiments, not single-shot tomography.
- Cohen forcing here is a generic-filter existence for finite partial functions on countably many independent copies, with countably many dense sets; independent copies are an added assumption; no forcing over a model of ZFC.
- The sub-studies take the one ternary exchange sentence (axiom/Axiom.lean) as a proposed law plus a frame of three distinct ports; the sentence admits degenerate models without such a frame.
- Many sub-studies add further structure, each stated in its README: signed record construction and H substitution, real realization, bounded quadratic pooling (reconstruction), calibration, differentiable time action and signed controls (dynamics), coherent operations (bisection), OR-pooling possibility tests (duplication, composition), the recursive-otherness interpretation from minimum-recovery (question-histories, self-reference, minimum-nine, recursive-probe).
- and 5 more, listed in `catalogue.json`.

*Main theorems.*

- `Forcing.missing_is_cohen` (`Cohen.lean`): For arbitrary types and maps r : X -> Y (record) and t : X -> Z (target), if r does not recover t (no decoder from the range of r gives t), then from any finite partial assignment p of record-twin pairs to copies indexed by N, and for any countable list D of cofinal sets of conditions, any countable list E of cofinal sets of Boolean conditions and any countable list of old Boolean sequences, there is a total assignment g extending p that meets every D n, whose disagreement pattern meets every E n and differs from every old sequence. Supporting: split_iff says the disagreement map is surjective iff r does not recover t; minimal says recovering every target in a family is equivalent to recovering the tuple of targets. No set-theoretic names or ZFC independence are formalized.
- `Forcing.Quantum.forced_complete` (`Context.lean`): For every pair F, H of maps on the eight signed charges (Bool x G from the v6 refinement table's cone row) with F multiplicative, F X = X and F moving the charge of Z, and H multiplicative, H Z = Z and H moving the charge of X, and for all complex 2x2 matrices a, b: (Z-dephasing of a, trace and trace against the Hermitian axis of F Z, trace and trace against the axis of H(F Z)) agree for a and b iff a = b. Companion every_target: this record recovers every function of the matrix. Scope: 2x2 complex matrices, the repository's fixed calibration (B from the v6 coherence witness, the diagonal phase), the same tests applied to both states.
- `Forcing.Quantum.every_omission` (`Minimal.lean`): Under the same hypotheses on F and H, each of the three readings is needed: keeping only the two readings other than the Z-dephasing fails on the two Z eigenprojectors; keeping charge and the X-type reading fails on the two Y eigenprojectors; keeping charge and the Y-type reading fails on the two X eigenprojectors; so in each case the disagreement map is surjective. Minimality is only among subsets of these three readings.
- `Forcing.Quantum.relative_only and Forcing.Quantum.opposite_generics` (`RecoveryForcing.lean`): For the two preparations of the v6 witness (identical Z-dephased reading, different crossed reading): two Boolean assignments of these preparations to copies give the same pattern of pairwise otherness of crossed results iff they are equal or complementary everywhere; and for any starting condition and countable lists of dense sets and old sequences there are generic g and its pointwise negation, both meeting every listed dense set and avoiding every old sequence, with identical uncrossed readings, opposite crossed readings at every copy, and identical pairwise otherness patterns.
- `Forcing.classify and Forcing.no_preference_iff` (`Lift.lean`): A map on the eight signed charges is multiplicative (cone-row multiplication), fixes X and changes the underlying charge of Z iff it is one of two explicit maps turn false / turn true, which send Z to XZ or its negative, square Z to -Z and have order four; fixing only the unsigned label of X admits an involutive counterexample. A refinement q of the four-charge table with each nonzero charge moved by some refinement-preserving automorphism is exactly the cone (quaternion) row.

*Where its own notes say more than the Lean or the computation supports.*

- Top README: 'We can check necessity by Cohen forcing.' Necessity is established by a single pair of preparations with equal retained readings (split_of_witness); the forcing layer only adds the existence of generic sequences of finite partial assignments for countably many dense sets. The README itself later says it does not formalize names or independence and that on a single pair 'forcing has atoms'.
- Top README: the class of answers 'is the minimum in the sense of information retained'. The Lean theorem Forcing.minimal only proves that recovering each target in a family is equivalent to recovering the tuple of targets; the minimality of the equivalence-class record is prose.
- Top README headline 'the same signed exchange rule at the two charges exposes the entire state' and title 'What otherness forces': this holds for complex 2x2 matrices in the repository's fixed calibration, after adding the v6 refinement table, a symmetry requirement, both signed contexts and the complex interpretation; 'indispensable' means only among subsets of these three readings.
- computation/README and the zip description: 'a direct NAND needs four private vertices', and check.txt prints 'Minimum: four internal vertices'. That line comes from search.py; no Lean theorem states minimality or uniqueness of the four-vertex gate.
- and 3 more, listed in `catalogue.json`.

*Replay.* 259 of 261 Lean files pass; 2206 theorems in them. Not passing: `context/FiniteTorsion.lean` (error); `context/Sixteen.lean` (error).

Later version of: ~/Developer/obelisk-v6-wt/one-law (earlier one-law/one-exchange representation in the same thread, Dec 11 19:34).

### one-law

**A representation of the projective system from one exchange (one-law), with the order-only follow-up (exact/) and the combinatorial follow-up (combinatorial/)**

Codex thread `01a267b6`; Dec 11, 2026, 19:00-19:36 (Chicago); top-level Lean 19:00-19:10, README corrected 19:29, exact/ 19:22-19:29, combinatorial/ 19:35-19:36.

*Question.* Can the whole of Obelisk's System P (P1-P6) be reduced to a single law on one type, s(x)=y iff x!=y, or to an even weaker order-only or combinatorial sentence?

*What it shows.* Lean (logged as compiled on Lean 4.36.0 against Obelisk v6 checkout bcc0082) proves that the law s(x)=y <-> x!=y on a type B is equivalent to a finite four-move loop on pairs (law_iff_loop) and to anticommutation of the shift and sign operators on rational amplitudes (law_iff_anticommute); that any such B has exactly two elements; and that, once one adds a chosen encoding of rationals as strings, finite lists of columns and records M = sum v v^dagger, the realizable 2x2 forms are exactly the cone 0<=t, x^2+y^2+z^2<=t^2 and the trace-one states are the rational Bloch ball, with the project's IsCell / lateral-interface predicates matching a determinant sign test. The exact/ follow-up proves, for any self-map s, that a distinction surviving one step and vanishing on the next (exists p,q: s p != s q and s(s p) = s(s q)) is equivalent to non-commutation of two operators X, Z built on L (+) U from the free abelian group on the inputs; X^2=Z^2=1, XZ=-ZX, (XZ)^2=-1 hold for every self-map (vacuously on a zero space), so only XZ!=ZX carries the equivalence. The combinatorial/ follow-up proves that 'among any three entries one wins against all in both orders' is exactly a total order encoded by a symmetric choice table. Not shown: that the law selects the amplitude/record/string reading (the README says these constructions are interpretation), any metric, positivity rule, complex scalars, dynamics or physics; the README itself withdrew the earlier framing that treated the P4 Euclidean radius as a starting point.

*What it assumes.*

- All results are relative to the law taken as a hypothesis (Law s or Sentence s); the explicit model is Bool.not.
- The P3/P4 cone, state-ball and cell results use added structure: a string encoding of rationals, finite lists of 4-string columns, records M = sum v v^dagger, rational or Gaussian-rational coefficients, and coordinate-reading hypotheses Reads p x z / Reads3 p x y z linking Obelisk points to (x,y,z).
- Counts.removable requires a rational square root r of x^2+y^2+z^2.
- Words.lean (P6) is for unrestricted amplitudes on ordered strings over any commutative ring R, with finiteness of B derived from the law; it is a choice of composition, not forced.
- exact/: the X, Z construction uses the free abelian group over the input set and the quotient/intersection groups U and L; the identities X^2=Z^2=1, XZ=-ZX, (XZ)^2=-1 are vacuous when no witness exists. The setpoint instance uses the project's ordered setpoint domain, bounds and apex, which are not consequences of the sentence.
- combinatorial/: the link to Obelisk predicates needs an injective order-matching labelling into an ordered ring with first label 0 and cutoff 1; enumerate.py checks only up to 6 labels.
- and 2 more, listed in `catalogue.json`.

*Main theorems.*

- `OneLaw.law_iff_loop` (`Other.lean`): For any type B and map s: B->B, Law s (for all x y, s x = y <-> x != y) holds iff for every reference a and every pair p in B x B, applying mark_a, change, mark_a, change returns flip p (position restored, second entry replaced by s of it) and flip p != p. Pure logic, no numbers.
- `OneLaw.law_iff_anticommute` (`Other.lean`): Law s holds iff for every a, every rational function f on B and every b, shift(grade_a f)(b) = -grade_a(shift f)(b), where shift f = f o s and grade_a multiplies by +1 at a and -1 elsewhere. Logged as passing on Dec 11; the Dec 13 scratch concatenation obelisk-local/.validation/Joined.lean recorded this proof failing ('No goals to be solved') and depending on sorryAx there.
- `OneLaw.sentence_iff and OneLaw.reduction` (`Other.lean`): Sentence s (exists a, for all x y, s x = y <-> (x = a <-> y != a)) iff B is nonempty and Law s. Under Sentence s there is a with the matrices of shift and grade_a on the basis (a, s a) equal to the Pauli X and Z, and 4 det of the residual matrix equals (1-k)^2 - x^2 - z^2 for all rational x, z, k.
- `OneLaw.Counts.characterization` (`Counts.lean`): Sentence s iff (some a has s a != a) and the anticommutation test holds and, for every reference a, the forms realized by finite lists of string-encoded columns are exactly 0<=t, x^2+y^2+z^2<=t^2, and the 'tight' ones are exactly 0<t, x^2+y^2+z^2=t^2. The backward direction uses only the first two conjuncts; the cone and tightness parts depend on the chosen string encoding and record construction (rational and Gaussian-rational coefficients).
- `OneLaw.Counts.cells / OneLaw.Counts.control` (`Counts.lean`): cells: for a rational Obelisk point p whose coordinates are read as (x,y,z) (hypothesis Reads3), IsCell p iff p is an exterior site and (1,x,y,z) is realizable. control: on Bool x Bool the map flipping the first coordinate is a fixed-point-free involution whose encoding still yields the full cone, yet it fails Law, so the cone alone does not recover the law.

*Where its own notes say more than the Lean or the computation supports.*

- Top-level README section 'How the four distinctions arise' and 'What counts as a state' present P1-P6 as reconstructed from the single law; the Lean proves this only after adding a chosen string encoding of rationals, finite lists of columns, the outer-product record rule and the Reads/Reads3 coordinate hypotheses. The README's own scope note and 'Exactly what is reduced' paragraph concede this, but the section headings read stronger.
- The Obelisk-one-law.zip snapshot (19:11) carries the earlier README titled 'Obelisk from one exchange' without the 19:29 scope correction; that edition overstated the status of the P4 Euclidean radius (the folder's own exact/HISTORY.md says the earlier reconstruction 'overstated its status').
- exact/README.md headline 'The algebra obtained from the sentence': the operators X, Z are constructed (free abelian group, L (+) U, chosen maps a and b), not forced; four of the five operator identities hold for every self-map, so only XZ != ZX is equivalent to the sentence (the README says this lower down).
- README P5 discussion ('What counts as a state'): Scalar.lean proves facts about fixed matrices (J^2=-I, commutant of J is u I + v J, Y = iXZ) by decide; it does not derive that Gaussian rationals must be the scalars.
- and 2 more, listed in `catalogue.json`.

*Replay.* 12 of 12 Lean files pass; 176 theorems in them.

On `main`: `~/Developer/obelisk-v6/ObeliskV6/Analysis/Information/SignCircuitCut.lean (defines the same OneLaw s := forall x y, s x = y <-> x != y with oneLaw_not, oneLaw_moves, oneLaw_exhaust, oneLaw_involutive, oneLaw_unique, listed in WALL.md; these restate only the elementary lemmas OneLaw.model/moves/exhaust/twice/unique of Other.lean. None of the folder's headline theorems, and no file of this folder, is on main; there is no research/one-law on main.)`. Later version of: ~/Developer/obelisk-v6-wt/Obelisk-one-law.zip (Dec 11 19:11 snapshot of the top level; identical Lean files, older README without the 19:29 scope correction).

## Otherness: the series, the book, derivations from otherness

### Obeliskal-Theory

**The Obeliskal Theory of Otherness: 36-page book, 100-page collected edition and check kit (Codex thread 01a26cea, Dec 12 2026)**

Codex thread `01a26cea`; Dec 12 2026, 19:07-20:00 Chicago (PDFs Dec 12 19:57; check logs Dec 13 01:10-01:54 UTC).

*Question.* Can the Obelisk v6 sessions of Dec 10-12 be compiled into one theory, organised around the question of when two admissible cases agree on every retained reading but differ on a demanded answer, with each step checked in Lean?

*What it shows.* The folder is a typeset synthesis book (Otherness.pdf, 36 pp; Collected.pdf, 100 pp, which binds the book with the earlier Formula Atlas and the 17 Exchange-and-Reconstruction papers) together with a Lean check kit of 27 new standalone files containing 254 named statements. That count includes helper lemmas, finite examples and copied prior statements. The proved core is elementary. A Boolean checker that a target is constant on the fibres of a record is correct and complete on any list covering the domain, which is a restatement of main's Obelisk.recovery_iff_constant_on_fibres. If one bit q completes a record r, then every other completing bit equals q XOR a function of r. The least auxiliary alphabet equals the largest number of distinct demanded answers at a single record value. The kit also proves exact finite and linear-algebra results: all 64 optional join subsets occur at pair counts (12,4); all 64 subsets occur at (d,m) exactly when m >= 3 and d >= 1 + ceil(3m/2); a block-deletion rank formula over GF(2) with the least faithful dimension of a stipulated sector algebra; a sensor minimax interval; and a three-frame Hilbert-realization criterion. It does not show the 'universal synthesis of logic, math, physics and biology': the physics and biology pages are prose with explicit extra hypotheses (time, differentiability, metric and trajectory choice, sector representation). The historical replay of 460 earlier Lean files recorded 457 pass and 3 fail (44 of the passes have empty logs). The two full local replays of the main repository were stopped without a verdict, so the check of main rests on GitHub CI and on a reading of stored axiom reports.

*What it assumes.*

- The new Lean files are standalone modules outside the obelisk-v6 guard registry. They are built against a v6 checkout at b52ee00427ee and its Mathlib artifacts with Lean 4.36.0 (checks/lean-toolchain).
- Otherness.lean imports Cohen and RepoBridge, which are copies of WT study files (charge-recovery/forcing/Cohen.lean, minimum-recovery/reciprocity/RepoBridge.lean) and are not on main. The verifier and repair results therefore depend on unregistered study code, although the core criterion they use is on main.
- Obeliskal.audit needs a list that covers the whole domain (allX : forall x, x in xs).
- binary_repair and irreducible_bit need a given bit q that already makes the record injective.
- Capacity.auxiliary and Capacity.bounded use classical choice. They give existence of an encoding, not a computable decoder.
- Joins.all64 is a single finite case, (d,m) = (12,4) with 96 rows. The general statement is exact_threshold, which fixes all three ordered pair marginals to the same (d,m) and requires every repeated-name triple to be present.
- and 8 more, listed in `catalogue.json`.

*Main theorems.*

- `Obeliskal.audit (with Obeliskal.verify, Obeliskal.fibre)` (`checks/fresh/Otherness.lean`): For any list xs that contains every element of X, the Boolean check verify xs r q (for every pair a,b in xs, r a = r b implies q a = q b) returns true if and only if Recovers r q. fibre is main's Obelisk.recovery_iff_constant_on_fibres re-exported, reached through copies of the WT studies Cohen.lean and RepoBridge.lean. This is the book's 'Obelisk algorithm' verifier, and the book itself calls it trivial.
- `Obeliskal.binary_repair and Obeliskal.irreducible_bit` (`checks/fresh/Otherness.lean`): Hypotheses: arbitrary types X and Y, a record r : X -> Y, and a bit q : X -> Bool such that (r, q) is injective (faith). Then for any bit p, (r, p) is injective if and only if p XOR q is a function of r. If in addition r alone is not injective, then no Unit-valued addition makes r injective, and the faithful bits p are exactly those of the form p a = offset(r a) XOR q a. No linearity is assumed.
- `Obeliskal.auxiliary, Obeliskal.bounded, Obeliskal.simultaneous` (`checks/fresh/Capacity.lean`): There is an auxiliary encoding p : X -> A such that (r, p) recovers f if and only if, for every record value y, the set of answers f takes on the fibre of y embeds into A. For A = Fin n this holds if and only if every fibre's answer set is finite with at most n elements. The same statement holds for a whole family of targets f_i recovered at once by one p. The proof is classical (uses choice) and makes no computability claim about the decoder.
- `Obeliskal.Joins.all64 and Obeliskal.Joins.realizes` (`checks/fresh/Joins.lean`): Kernel-decided finite check. For each i < 64 a stored bag of triples over Fin 4 is legal (every pairwise marginal is 12 on the diagonal and 4 off it, and every triple with a repeated name is present), has six-bit join mask exactly i, and has 96 rows. So at pair counts (12,4) every subset of the six optional joins occurs while all pair tables stay fixed. A single case only.
- `OthernessThreshold.exact_threshold (with threshold, minimum, size_formula)` (`checks/General/Supports.lean (Threshold.lean, Necessary.lean, Seeds.lean, Definitions.lean)`): For all natural numbers d and m: every predicate on the six optional ordered label pairs (distinct nonzero XOR labels on Fin 4) is realized as the exact set of joint occurrences of some legal bag (natural multiplicities on Fin 4 triples, every ordered pair-slot marginal equal to d on the diagonal and m off it, all repeated-name triples present) if and only if m >= 3 and d >= 1 + (3m+1)/2, that is, d >= 1 + ceil(3m/2). Every legal bag has 4d+12m rows; the minimum over free cases is 60, reached only at (6,3). Imports Init only; the 128 base tables are kernel-decided; replayed with leanchecker --fresh.

*Where its own notes say more than the Lean or the computation supports.*

- Title and thread framing, 'A general theory of special otherness' and 'universal synthesis of logic, math, physics and biology': the Lean covers elementary recovery and coding facts plus several finite and linear-algebra theorems. The README itself calls the universal thesis 'a proposal', and the physics and biology pages (25-30) rest on supplied hypotheses or are written arguments only.
- 'Use the Obelisk algorithm as a verifier ... with the absolute highest standards of rigor': the verifier Obeliskal.verify is a two-loop Boolean check of fibre constancy over a list assumed to cover the domain. Its correctness is a direct restatement of main's recovery_iff_constant_on_fibres.
- 'The interactive theorem index links 254 statements in 27 Lean files': Verification.md itself says the count includes prior material, helper lemmas, private declarations and finite examples and 'is not a count of discoveries'. SensorProof/Turn.lean (8 statements) is an unmodified copy of fusion-turn/Turn.lean.
- 'The one-bit theorem classifies every successful repair': only relative to a given faithful bit q (the hypothesis faith). It classifies one-bit repairs, not repairs with larger alphabets; those are covered separately by Capacity.auxiliary.
- and 3 more, listed in `catalogue.json`.

*Replay.* 494 of 498 Lean files pass; 3932 theorems in them. Not passing: `checks/input/0ae3842dec2d73a6/Kernel.lean` (conflicting-imports); `checks/input/3e3222e1ca3e6991/Sixteen.lean` (error); `checks/input/f40e23a01082c47a/FiniteTorsion.lean` (error); `checks/repairs/Kernel.lean` (conflicting-imports).

Earlier version of: Obelisk-Otherness-Collected-2148.zip (bundles this folder as Vol I, 1,103 checks entries plus plates and sources, with Otherness-Discoveries-2006, Otherness-Foundations-2036 and Otherness-Foundations-2148 as Vols II-IV).

### Otherness-Actuality

**Can otherness force an occurrence? (Otherness-Actuality, with the Instantiation audit)**

Codex thread `01a26cea`; 2026-12-13 14:16-14:30 (Actuality files 14:16-14:20; Instance/Instantiation files 14:30).

*Question.* In the V6 alternating binary form B over F2, does the algebra of comparisons (including XOR irreducibility of the positive pairs) force any interaction E(x,y) to actually be realized?

*What it shows.* No: with 'allowed' meaning E implies B=1 and E is invariant under every simultaneous transvection, both the empty relation and E = {B=1} are allowed on the same form, so no readout of B alone decides whether any E holds (Enact.undecidableFromTable, Instance.frozen, Instance.erase). For alternating nondegenerate B, any allowed E that is nonempty must equal {B=1} exactly (dichotomy). A positive pair x,y and z=x+y form a triangle on which no one-bit-per-element labeling can explain all three positive values (noUnary), so XOR irreducibility is equivalent to the existence of a positive pair (witness); an extra premise P ('passive': every unrealized positive pair is explained by one global bit labeling) then forces E = {B=1} (conditional), but under nondegeneracy, irreducibility and the allowed law P is equivalent to E being nonempty (bridgeCost), so it is not independent evidence for occurrence. Separately, in finite dimension with nondegenerate B, a constant-B rectangle A x C has |A||C| <= |V|, and <= |V|/2 when the constant is 1 (Evidence.anyBit, Evidence.positive). Not shown: any physical or operational notion of occurrence, the attainment of the rectangle bounds and the N(N-1)/12 exception count in general (these are only prose deductions plus exhaustive checks at N=4 and N=16), and the minimality of the four-element model is argued in prose, not in Lean.

*What it assumes.*

- Works inside the V6 binary setting: V an F2-vector space with bilinear form B; most results also need B alternating, and dichotomy, conditional, bridgeCost and the profile results need B nondegenerate. Evidence.lean needs V finite-dimensional and B nondegenerate.
- 'allowed' is a definition chosen in this folder: E implies B=1, and E is invariant under simultaneous transvections turn B q. All conclusions about occurrence are relative to this definition.
- conditional depends on the added premise 'passive' (one global bit labeling explains every unrealized positive pair); bridgeCost shows this premise is equivalent to E being nonempty, so the conditional result gives no independent reason for occurrence.
- dichotomy relies on Memory.oneWitness from the sibling worktree packet Otherness-Propagation, and the build chain pulls in charge-separation, Otherness-Invariant, Otherness-Departure, Otherness-Reuse, Otherness-Capacity and Otherness-Foundations-2148/ReplayRepairs.lean, none of which is on main.
- Exception counts and rectangle maxima are exact only for N=4 and N=16 (exhaustive search in check.py); the general formulas are prose.
- The negative result is near-tautological: the empty relation satisfies the definition of 'allowed' by construction. The rundown ledger notes readers call the base of the Otherness series near-tautological.
- and 1 more, listed in `catalogue.json`.

*Main theorems.*

- `Otherness.Actuality.dichotomy` (`Enact.lean`): For an alternating, nondegenerate bilinear form B on an F2-vector space V (no finiteness assumed) and a relation E that is 'allowed' (E x y implies B x y = 1, and E is unchanged under simultaneous application of every transvection turn B q), if E holds for at least one pair then E x y holds exactly when B x y = 1. Uses Memory.oneWitness from the sibling Otherness-Propagation packet.
- `Otherness.Actuality.undecidableFromTable` (`Enact.lean`): If B has a positive pair, then no readout depending only on B can recover, across a hidden Boolean flag, whether the relation enact B flag (flag = true and B=1) is nonempty. The two worlds (flag false: empty; flag true: E = {B=1}) have the same B; rivals shows both are allowed when B is alternating.
- `Otherness.Actuality.noUnary` (`Triangle.lean`): For alternating B and a pair with B x y = 1, there is no function f : V -> F2 with B u v = f u + f v for every positive pair u,v. Proof via triangle: around x, y, x+y the residuals B + f + f sum to 1 for any f.
- `Otherness.Actuality.conditional` (`Triangle.lean`): For alternating nondegenerate B with a positive pair, an allowed E that satisfies the added premise 'passive' (some single f : V -> F2 gives B u v = f u + f v on every positive pair where E fails) must equal {B=1}. clockFree gives the intermediate step: under passive, at least one edge of each positive triangle x, y, x+y is realized.
- `Otherness.Actuality.bridgeCost` (`Instance.lean`): For alternating nondegenerate B that is XOR-irreducible and any allowed E: passive B E holds if and only if E is nonempty. So the premise used in conditional is equivalent to the conclusion it is meant to support.

*Where its own notes say more than the Lean or the computation supports.*

- Instantiation.md says the claim 'irreducibility forces occurrence' is 'refuted' and that the four-element plane is 'minimal'. The Lean refutation (frozen, erase) holds for any alternating irreducible B and rests on the empty relation trivially satisfying the support and invariance conditions; the four-element table and its minimality are argued in prose and checked by profiles.py, not proved in Lean.
- README section 'How many exceptions does P require?' gives the general lower bound N(N-1)/12 and the max-cut characterization as 'written deductions'; only the N=4 and N=16 values are computed (exhaustively, by check.py). The README states this itself.
- README 'Comparing evidence with occurrence' says the bounds are 'attained' by {0} x V and {x} x {v | B(x,v)=1}; Evidence.lean proves only the upper bounds, attainment is checked only at N=4 and 16.
- The Obelisk Core runs (core.json, profiles-core.json) 'test identifiability' on finite records where the flag is hidden or revealed; they illustrate the trivial collision and do not add evidence beyond the Lean statements, as the README partly acknowledges ('no claim of empirical detection').

*Replay.* 4 of 4 Lean files pass; 24 theorems in them.

Later version of: Otherness-Actuality.zip (Dec 13 14:20; same folder without Instance.lean, Instantiation.md, verify-instance.sh, instance.log, profiles.py and related files); Otherness-Instantiation.zip (Dec 13 14:30) has the same contents as this live folder plus the sibling dependency Lean files.

### Otherness-Capacity

**Can the algebra impose its own memory limit and clock?**

Codex thread `01a26cea`; Dec 13, 2026, 14:02-14:05 (zip 14:05).

*Question.* Does a binary space with a nondegenerate alternating comparison form by itself force a finite global memory capacity, or force some non-identity event to occur?

*What it shows.* Neither follows from the algebra. Capacity.lean builds an explicit infinite counterexample: W = all binary sequences, V = W x W* (algebraic dual), with B((u,f),(v,g)) = f(v)+g(u). This form is alternating and nondegenerate, V is infinite, and Boundary.lean shows no map into a finite set can recover the identity of every state. Boundary.frozen shows the identity map preserves any form, and Contrast.delayed shows that requiring an eventual non-identity step still allows any number of initial identity steps. On the positive side: k names span at most 2^k profiles; in finite dimension d, states fixed by every turn along directions in a subspace H are exactly the orthogonal complement of H, so k fixed slots hold 2^(k(d - dim H)) configurations; states fixed by every turn are only zero, in any dimension; a bit stored as the comparison of a reference pair survives any common turn. Under a handoff contract whose stopped storage must be fixed by every turn, every nonzero report must continue with output equal to itself (Boundary.internal). Not shown: any formal statement that no constraint on the static table can force an event, and no link in Lean between this countermodel and the minimum-recovery 'completed model' the README invokes.

*What it assumes.*

- All results are over F = ZMod 2, with 'turn' the transvection x -> x + B(x,q)q.
- The infinite countermodel is a specific algebraic construction (sequences plus algebraic dual, using choice); no physical claim.
- dormant (the 2^(k(d-h)) count) requires finite dimension and nondegeneracy; still and noFixedArchive require nondegeneracy only.
- internal assumes the handoff contract of Otherness-Reuse plus the strong premise that every stopped slot is fixed by every native turn; without that premise (a frozen register untouched by turns) the conclusion does not follow.
- invariantAnswer requires writing to commute with all turns and reading to be turn-invariant; the relational bit memory escapes it by using a chosen reference pair.
- frozen is a trivial statement (identity is an isometry); delayed only constructs one schedule, it does not classify schedules.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `Otherness.Capacity.nondegenerate (with alt, unbounded)` (`Capacity.lean`): On Space = (N -> ZMod 2) x (its algebraic dual), the form B(x,y) = x.2(y.1) + y.2(x.1) is alternating (alt) and nondegenerate (nondegenerate), and Space is infinite (unbounded, using the injective map i -> unit sequence e_i, distinguished by coordinate probes; readBit gives B(mark i, sensor j) = [j = i]).
- `Otherness.Capacity.noFiniteRecord` (`Boundary.lean`): For any finite type M and any map m : Space -> M, m does not recover the identity of states (recovers m id fails). Proved via the main repository's Obelisk.recovery_iff_constant_on_fibres: recovery would make m injective, forcing Space finite.
- `Otherness.Capacity.frozen and Otherness.Capacity.delayed` (`Boundary.lean, Contrast.lean`): frozen: for any bilinear form on any F2-space, T = id preserves B, all iterates are id, and every iterate recovers the state (trivial). delayed: for an alternating nondegenerate form, a nonzero x and any n, there is a sequence of bijective form-preserving maps that is the identity at steps i < n and moves x at step n (a single transvection turn).
- `Otherness.Capacity.localBound` (`Boundary.lean`): For any finite set s of vectors in an F2-module, the span of s has at most 2^|s| elements.
- `Otherness.Capacity.fixedSpace and Otherness.Capacity.dormant` (`Capacity.lean`): fixedSpace (B alternating): x is fixed by turn_q(x) = x + B(x,q)q for every q in a submodule H iff x lies in the B-orthogonal of H. dormant (B nondegenerate, V finite dimensional): the number of functions Fin k -> orthogonal(H) is 2^((dim V - dim H) * k).

*Where its own notes say more than the Lean or the computation supports.*

- The closing claim that 'No constraint on the static comparison table alone distinguishes two schedules on that same table' is prose; Lean proves only that the identity map preserves any form (frozen) and the delay construction (delayed).
- 'Grant even the completed model' links the minimum-recovery lifting model, but no Lean statement shows that the countermodel satisfies that model's conditions; the Lean countermodel is only a nondegenerate alternating form over F2.
- 'Boundary.lean checks failure of every finite identity record via the Obelisk recovery theorem': correct, but the cited theorem (recovery_iff_constant_on_fibres) is the elementary fibre criterion; the argument is just finite codomain plus injectivity.
- 'unlimited' / 'Repeat independently for any number of bits' counts bits by an external slot index set; every bit uses the same reference pair, so the count is supplied by the indexing, not by the algebra (the README does name the pair and indexing as resources).
- and 1 more, listed in `catalogue.json`.

*Replay.* 3 of 3 Lean files pass; 20 theorems in them.

### Otherness-Departure

**When must a pair yield a third charge? (Otherness series: Departure)**

Codex thread `01a26cea`; Dec 13, 2026, 07:32-07:36.

*Question.* Under which conditions on what a symmetric report on a positively paired couple of charges means is that report forced to be a third charge (the sum x+y), rather than one of the inputs or nothing?

*What it shows.* Over a ZMod 2 vector space V with a nondegenerate alternating form B and at least one pair with B(x,y)=1, any report G that is symmetric on positive pairs and passes the same-probe test (with x fixed, outputs for y and z agree on every probe p on which y and z agree) is, on all positive pairs, either a constant c or c+x+y (classify, in Lean, no linearity or reversibility assumed). Adding that G is never zero and takes two different values forces G(x,y)=x+y on every positive pair, and feeding back gives the cycle x, y, x+y, x, ...; if a decoder recovers any nonconstant task from G, then G = c + (x+y) and G answers exactly the questions that the sum x+y answers, with range V minus {c}; if G is merely never zero, some positive pair returns x+y, distinct from both inputs. The negative result is that the static comparison table alone compels no event: the swap (x,y)->(y,x), equivalently the return-first-argument rule, is reversible, commutes with the turn symmetries, keeps positivity and loses no information; this is shown by small, nearly definitional Lean lemmas. Not shown: that symmetry, the same-probe test, activity, feedback or an informative decoder are physically or logically required (the README calls them operational choices), and the table of rivals that drop one hypothesis is checked only by a Python enumeration of the 64 symmetric tables on the 2-dimensional binary plane.

*What it assumes.*

- Charge space is any module over ZMod 2 with an alternating, nondegenerate bilinear form B; at least one pair with B x y = 1 is needed for classify and firstDeparture.
- G is only constrained on positive pairs (B x y = 1); values elsewhere are free.
- Pair symmetry (Sym) is an added hypothesis: it replaces an ordered history by an unordered report, which the README itself calls a substantive change of experiment.
- Same-probe condition (LocalBit) only compares edges sharing their first input; it allows a different response function for each fixed input and probe.
- forced and calibrated need activity (never zero) and variation (two different outputs, or a recoverable nonconstant task); firstDeparture needs activity only and gives existence of one departing pair, not that it is visited.
- The 3-cycle needs feedback of the output as the next charge, an operational choice not derived.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `Otherness.Departure.classify` (`LocalPair.lean`): V a module over ZMod 2, B alternating and nondegenerate, G symmetric on pairs with B x y = 1 (Sym) and satisfying the same-probe condition LocalBit; given one pair with B x y = 1: either there is c with G u v = c for all positive pairs, or there is c with G u v = c + (u+v) for all positive pairs. No finiteness of V is assumed.
- `Otherness.Departure.forced` (`LocalPair.lean`): Same hypotheses as classify, plus G u v ≠ 0 on every positive pair and two positive pairs with different outputs: then G u v = u+v on every positive pair.
- `Otherness.Departure.activeCycle` (`LocalPair.lean`): Under the hypotheses of forced, for any positive pair (u,v): G u v = u+v, G v (u+v) = u and G (u+v) u = v, i.e. feeding the output back cycles with period 3 through u, v, u+v.
- `Otherness.Departure.information` (`Answers.lean`): Sym, LocalBit, B alternating nondegenerate, and some task on positive pairs that takes two different values and is recoverable from the report (recovers (report G) task): then there is c with report G p = c + (p.1+p.2) for every positive pair p. Companion equivalence: under the same hypotheses, any answer is recoverable from the report iff it is recoverable from the sum p.1+p.2.
- `Otherness.Departure.calibrated` (`Answers.lean`): Hypotheses of information plus the report is never zero on positive pairs: G x y = x+y for every positive pair.

*Where its own notes say more than the Lean or the computation supports.*

- Opening headline 'The static comparison table cannot compel an event' is a general claim; the Lean support (reversal, backtrack, flipRecord) only exhibits one countermodel and its 'respects every simultaneous comparison symmetry' is formalized only as commuting with the turn maps of Memory.Natural.
- The README states that requiring the output to compare positively with the current charge already excludes zero and every constant; that positive-comparison form of activity is not formalized. The Lean results use activity in the weaker sense G ≠ 0 plus two different outputs (forced) or a recoverable nonconstant task (calibrated).
- The 'Removing assumptions' table of rivals (smaller label, XOR plus 1, constant 1, compute-and-stop) is checked only by check.py on the binary plane (V of 4 elements, 64 symmetric tables), not for general V and not in Lean, except the return-first-argument rival.
- 'Giving 2^d−1 attained symbols in dimension d' is not a Lean statement; fullRange gives the range as V minus one point, without finite dimension.
- and 1 more, listed in `catalogue.json`.

*Replay.* 2 of 2 Lean files pass; 17 theorems in them.

### Otherness-Discoveries-2006

**What changed since the first collection? (Otherness series Vol II, follow-up to Obeliskal-Theory)**

Codex thread `01a26cea`; 12 Dec 2026, 20:07-20:23 Chicago (covers sessions 19:04:17 to 20:06:38, late review to 20:20).

*Question.* What did the Obelisk Codex sessions between 19:04 and 20:06 on 12 December 2026 add after the first Otherness collection, and do those additions recompile and survive an axiom audit?

*What it shows.* This is a second-volume audit and replay of Lean studies harvested from Codex sessions in one hour on 12 Dec 2026. It recompiles 30 study groups (276 module occurrences, 201 distinct source texts) and 24 branch modules against main at b52ee00 with warnings as errors, an axiom audit and a kernel replay. It adds nine new Lean files of its own. (1) An abstract order bound: if a linear record has higher blocks that each sum to zero and it is exactly recoverable, then the dimension is at most n+k(n-1); with dimension n(n+1), at least n+2 orders are needed. (2) The exact backup-label cost of restoring the order of a pair from its two-endpoint difference record. (3) A corruption threshold of exactly 2 for the eight-start, seven-time example. (4) A proof that four signed square tests pin down a normalized five-symbol table, and no three tests do. It also gives exact modular rank certificates (C++, two primes) showing that the two-sheet Krylov rank equals min(n(n+1), n+k(n-1)) for every n from 2 to 25. It does NOT prove that rank formula for all n (it is still item 2 in main's OPEN.md), it does not prove in Lean that the bound is attained, and it says nothing about stability under noise. Its gravity, stress and price material is written or symbolic and conditional.

*What it assumes.*

- OrderBound: the zero-sum property of every higher block is a hypothesis. The dimension n(n+1) is a hypothesis. Exact recovery is taken to mean an arbitrary (not necessarily linear) decoder. Only a necessary bound is proved; attainment is not.
- Krylov equality min(n(n+1), n+k(n-1)) is checked only for n = 2..25 at exchange g = 0 (sealed model). The proof is a nonzero minor modulo 1,000,003 and 1,000,033 that lifts to the rationals. Transcription of the definitions into verify.cpp was checked by inspection. The data are powers R L^k v (successive derivatives), not time samples, and stability under noise is open.
- The explicit indistinguishable pair (cone/last.py) is exact integer computation for n = 2..10 only.
- Branch replay: 24 modules passed, but sizes nine and ten of KrylovPBHCert had no fresh local Lean replay in this folder. Their integer identities were checked by Python.
- Endpoints: otherness is read as inequality, with every probe available. The impossibility for an invariant backup assumes that the backup alphabet is fixed under relabeling.
- Afterward: the results concern one specific eight-start, seven-time quantizer imported from Persistent/Precision.lean.
- and 5 more, listed in `catalogue.json`.

*Main theorems.*

- `Otherness.OrderBound.budget` (`input/OrderBound/OrderBound.lean`): Let K be a field and X a finite-dimensional K-vector space. Let r be a K-linear map from X to K^(m+1) x (Fin k -> K^(m+1)), meaning one zeroth block plus k higher blocks. Hypothesis zeroSum: every higher block of r x sums to zero. If r admits an exact decoder (equivalently, r is injective, via Obelisk.recovery_iff_constant_on_fibres), then finrank X <= (m+1) + k*m. With n = m+1 bins this is dim <= n + k(n-1). The statement is abstract: the zero-sum property is assumed, not derived from the cone generator, and attainment is not proved.
- `Otherness.OrderBound.earliest` (`input/OrderBound/OrderBound.lean`): Same hypotheses, plus finrank X = (m+1)(m+2), that is n(n+1). Then exact recovery forces k >= m+3, so the number of higher orders must be at least n+2. This is a necessary condition only.
- `Otherness.Endpoint.apart_iff` (`input/Endpoints/Order.lean`): For any type S, the record of a distinct ordered pair (x,y) is the set of probes t on which [x != t] and [y != t] differ. Exact recovery of (x,y) from this record together with a backup label b(x,y) is possible iff b(x,y) != b(y,x) for every distinct pair. Companion results: ordered_bit says that under a linear order the single bit [x<y] suffices. anonymous_fails says that a backup invariant under every permutation of S fails as soon as one distinct pair exists.
- `Otherness.Endpoint.full_iff` (`input/Endpoints/Order.lean`): When repeated pairs (x,x) are also allowed, some backup b : S x S -> A gives exact recovery iff there is an injection S -> A. The reason is that every repeated pair has the same empty record.
- `Otherness.Followup.error_threshold` (`input/Persistent/Afterward.lean`): This concerns the specific eight-start, seven-time quantizer imported from Precision.lean. Each time step replaces the whole tuple. The start can be recovered from any observed trace within Hamming distance e of the true trace iff e <= 2. Distinct starts lie at distance exactly 6 (theorem distance). In the same file: one_time says that no single time step suffices. two_times says that any two distinct time steps suffice. persistent_iff says that a stored label works for every single time step iff the label is injective.

*Where its own notes say more than the Lean or the computation supports.*

- Audit.md and the ledger headline 'Krylov rank min(N, n+k(n-1))' read as a theorem. The Lean (OrderBound) proves only the inequality dim <= n+k(n-1), for an abstract linear record whose zero-sum property is assumed. Equality is established only by modular C++ computation for n = 2..25. The step from the project's Lean definitions to the C++ matrix is a transcription checked by inspection, and the all-n statement remains open in main's OPEN.md.
- Audit.md calls the OrderBound result a 'General lower bound ... formalized'. It is a lower bound on the number of orders k, equivalently an upper bound on rank. It is not tied in Lean to the sealed two-sheet generator: the conservation-implies-zero-sum link is not formalized here.
- The table row 'What survives line tests? ... Four suffice' and the claim that it 'strengthens the earlier four-cell statement' hold only inside the Normal family. The link from a common decoder calibrated on row a to Normal is a written argument, not Lean (Sharp/README Scope).
- The row 'Is gravity forced by charge and conservation?' and the stress and price paragraphs read as results. The geometry is a written and symbolic argument. Only the countermodel and the failure-of-recovery steps are in Lean, and the physical assumptions and scale are open.
- and 1 more, listed in `catalogue.json`.

*Replay.* 307 of 309 Lean files pass; 3207 theorems in them. Not passing: `first/Deletion.lean` (error); `first/Query.lean` (error).

On `main`: `Only copies of the branch modules this folder replayed are on main; none of the folder's own theorems (Otherness.OrderBound.*, Otherness.Endpoint.*, Otherness.Followup.*, Otherness.Sharp.*) appear in WALL.md, and main's research/ has no folder of this name.`, `ObeliskV6/Analysis/KrylovPBHCert.lean and KrylovPBHCertFive..Ten.lean (byte-identical to branches/ObeliskV6/Analysis/*; listed in WALL.md)`, `ObeliskV6/Analysis/Substrate/{CliffordDivisibility,QuadraticLawForm,RegionAutCompact,RegionCompact,SharedPortDetector}.lean and ObeliskV6/Analysis/Games/SignedCycleN.lean (identical); EvenYGraph.lean and GramRealisation.lean differ`, `core/ObeliskV6/Bridges/SpinBoundaryN.lean and core/ObeliskV6/Forms/InvariantFormC.lean (identical); the other nine Bridges files exist on main under core/ObeliskV6/Bridges/ but differ`, `OPEN.md item 2 near line 2132 still lists the Cone3D Krylov staircase min(n+k(n-1), n(n+1)) for general n as open`.

### Otherness-Dynamics

**Can irreducibility determine motion? (The Obeliskal Theory of Otherness: Dynamics)**

Codex thread `01a26cea`; Dec 12, 2026, 22:41-22:56 (files); zip 22:56.

*Question.* If one adds the hypothesis that no proper nonzero set of state differences stays closed under a repeated deterministic update, how far does that fix the update, the storage needed to answer repeated questions, and the period of motion?

*What it shows.* Lean (8 files, 47 theorems, standalone against the built obelisk-v6 tree) proves: (a) with no algebraic structure, on a finite set of 2m states (m >= 2) a map lets every half-size membership question eventually tell all starting states apart exactly when it is a permutation with one fixed state and one cycle through the other 2m-1 states; 2m-2 readings then suffice and 2m-3 do not; (b) over the two-element field, a linear update has no proper nonzero invariant subspace exactly when any one nonzero linear bit read for dim V steps determines the start, and then n readings of that bit produce exactly 2^min(n, dim V) distinct traces, which is also the least size of any record that recovers them; (c) for such an update, all nonzero states share one period p with p dividing |V|-1 and |V| <= 2^p; with 16 states and a preserved biadditive separating pairing, every nonzero state has period 5 and x_{t+4} = x_t + x_{t+1} + x_{t+2} + x_{t+3}; (d) if instead every half-size question must recover the start and a biadditive separating pairing is preserved, the state count must be 4 and the update obeys x_{t+2} = x_{t+1} + x_t, and on 4 states the only two such maps fixing 0 are the two 3-cycles (forward and backward exchange products). Not shown: why any update must exist or be irreducible; irreducibility is an added hypothesis, and the follow-on Otherness-Propagation packet and the week's results ledger record that this premise is independent of the comparison structure (the 'irreducibility implies dynamics' reading was withdrawn). The general intermediate storage count M_n = 2^(d - dim K_n) for an arbitrary response g is argued in prose only; Lean covers the one-linear-bit case and the full-horizon endpoint.

*What it assumes.*

- Dynamical irreducibility (Irred T: no proper nonzero T-invariant subspace) is an added hypothesis, not derived; the README calls it a proposed principle. Later work in the same series (Otherness-Propagation) shows it is independent of the comparison structure.
- Linear results (Linear, Growth, Period) are over ZMod 2 only, for finite-dimensional V and linear T; observations are ideal readouts with the decoder knowing T and the probe.
- Balanced-question results (Turns, Horizon, Pairing) need an even number of states 2m with m >= 2 and require every half-size subset to work as a probe; they assume no algebra, but fourOnly additionally needs x + x = 0 and a preserved pairing B that is additive in each argument and has separating rows.
- Period-5 and five-term recurrence (five, fifthLaw) hold only for |V| = 16 with a preserved biadditive separating pairing; the four-state result (three) needs |V| = 4 and injectivity.
- The explicit 16-state rotation and the four-state maps are checked by finite kernel decision (decide +kernel), not proved generally.
- The general intermediate storage law M_n = 2^(d - dim K_n) for arbitrary g is prose only.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `Otherness.Turns.classification` (`Horizon.lean`): For a finite type X with exactly 2m elements, m >= 2, and any function T : X -> X: Visible m T (for every subset s with m elements, two starts whose membership in s agrees at every time i are equal) holds iff Shape m T (T is injective, has a fixed point o, and every other point has minimal period 2m-1). No group or order structure is assumed. Companion theorems: necessary (Turns.lean) and sufficient (Horizon.lean, readings at times 0..2m-3 suffice).
- `Otherness.Turns.sharp` (`Horizon.lean`): Same setting (|X| = 2m, m >= 2). If Shape m T holds, then 2m-3 readings are not enough: there is a half-size subset and two distinct starts whose first 2m-3 membership answers agree. Together with sufficient, the worst-case number of readings is exactly 2m-2.
- `Otherness.Turns.fourOnly` (`Pairing.lean`): Let X be a finite additive commutative group with x + x = 0 for all x and |X| = 2m, m >= 2. Let T : X -> X satisfy Visible m T, and let B : X -> X -> Y (Y any additive commutative group) be additive in each argument, have separating rows, and satisfy B(Tx, Ty) = B(x, y). Then |X| = 4. Companion theorems in the same file under the same hypotheses: additive (T(x+y) = Tx + Ty), sumIsPower (Tx + x = T^k x for some k) and recurrence (T(Tx) = Tx + x for all x).
- `Otherness.Turns.orientations` (`Four.lean`): On Fin 4, any T with Visible 2 T and T 0 = 0 equals forward = exchange 1 after exchange 2 or backward = exchange 2 after exchange 1 (the two 3-cycles on the nonzero labels). No pairing or linearity is assumed here. examples (same file, by kernel decision) checks that both maps preserve compareBit, satisfy T(Tx) = Tx XOR x and are mutual inverses; twoAnswers checks two readings suffice for both.
- `Otherness.Turns.dynamic` (`Linear.lean`): V a finite-dimensional vector space over ZMod 2, T a linear endomorphism. Irred T (every proper T-invariant subspace is zero) iff for every nonzero linear functional f, the readings f(T^i x) for i < dim V determine x. Related in the same file: collapse (the subspace of differences invisible for n steps is zero once n > dim W, for proper W) and record (for g with nonzero required differences, a record recovers the shifted profile g(T^i x + z), i < dim V, iff it is injective).

*Where its own notes say more than the Lean or the computation supports.*

- Opening claim 'In two binary dimensions it determines the exchange up to reversal': the Lean theorem orientations assumes balanced-question recovery (Visible 2) and T 0 = 0, not irreducibility; the link from linear irreducibility is the separate theorem three, which also needs injectivity as a hypothesis. The exchange factorization is only a realization, as the README itself concedes.
- Section 3 says pairing preservation forces injectivity and additivity 'even without assuming linearity'. In Lean, additive takes the Visible m hypothesis and gets injectivity from it; the pairing-only injectivity lemma preservedInjection is stated for linear T. The argument in prose may be sound, but the Lean statement carries the extra hypothesis.
- Section 2 presents M_n = 2^(d - dim K_n) as 'an exact law for minimum storage at every horizon' for a general response g. Lean proves the recursion (step), the collapse bound, the full-horizon endpoint (record) and the one-linear-bit count (growth, optimum); the intermediate count for arbitrary g is a written argument only (the README says so near the end of section 2).
- The title and framing ('Can irreducibility determine motion?', 'dynamical content') can read as deriving motion; every dynamical result assumes the irreducibility principle (or balanced-question recovery). The next packet, Otherness-Propagation, shows the premise is not forced by the comparison symmetries, and the results ledger lists 'Irreducibility implies dynamics' as premise independent and withdrawn.

*Replay.* 8 of 8 Lean files pass; 48 theorems in them.

### Otherness-Foundations-2036

**The Obeliskal Theory of Otherness: Foundations (third collection, Vol III), 12 December 2026**

Codex thread `01a26cea`; 12 December 2026, about 20:36 to 21:05 Chicago time (file times 20:37-21:05); session window audited through 21:00.

*Question.* Which comparisons of signed records can be composed, which errors does a record survive, and how much of the memory that keeps an answer recoverable has to stay quantum-coherent rather than classical?

*What it shows.* A 596-file compilation (Vol III of the Otherness series) that gathers Lean files from earlier sessions and sibling worktrees and rebuilds them in 13 isolated groups (87 module occurrences, all recorded PASS), plus Python enumerations, written proofs and an HTML/PDF reader. The new formal results are finite and algebraic: over ZMod 2 with an order-three map J (J^2 = I + J), two cells of the 3x3 cyclic comparison table recover the whole table exactly when they lie on different diagonals (Plane/Answer.lean, which uses the main repository's recovery_iff_constant_on_fibres); for one fixed 8-bit quadratic form, partitions of the 255 nonzero words into 85 lines have exactly 0, 2, ..., 84 active lines; an equal-coverage list of distinct active lines needs exactly 170 entries; on a connected graph, preserving every edge XOR under arbitrary local operations forces one common flip bit; and a calibration word of n^2 questions is sufficient, and no shorter word is, under the stated Stable and Coherent laws. The quantum memory criteria (m*floor(d/2^r) >= 2^z for Pauli question lists; md >= 2^n and (n odd or d >= 2) for the report outlet), the weighted lower bound of 90, the strength bound (sum <= 15, 1/17 per question) and the two-maximal-class coherence result are written proofs or finite checks only; Lean covers only their counting or scalar steps. Nothing physical or biological is shown: the 'phase-sensor' and organism transfers are proposals, and the audit itself says no step converts a bit price into energy.

*What it assumes.*

- All main memory results hold only in the stated memory model: exact reproduction of every measurement on every input, m classical flags with d coherent levels each, environment receiving exactly the report in orthogonal labels.
- The two-test (two cells) result is for single-cell reads of an unknown table; the audit notes that arbitrary preprocessing could store one bit naming the case.
- Plane/Answer.lean needs f surjective onto F x F (all four (p,q) values realized); the enumeration in tower/recovery.py checks this hypothesis for the 7,140 ordered triple pairs.
- Spread results are for one fixed quadratic form on 8-bit words (255 nonzero words, 85 lines), proved by kernel decision on explicit tables.
- Calibration results (n^2 word) hold only for machines satisfying the Stable and Coherent laws; the audit says there is no guarantee for machines outside those laws.
- NinthMatching needs d != 0 and d^2 != 1; CoverFusion's d^2 = 2 needs the normalisation ab = 1 and d = a = 2b, which the audit calls a real hypothesis.
- and 5 more, listed in `catalogue.json`.

*Main theorems.*

- `Otherness.Return.Quarter.test_criterion` (`input/Plane/Answer.lean`): Let F = ZMod 2 and let f : X -> F x F be surjective. Model the 3x3 comparison table of a pair (p,q) as response p q (row+column mod 3). Observing the two cells a and b determines the whole table, and also determines whether the table is zero, if and only if a and b lie on different diagonals (a.1+a.2 differs from b.1+b.2 in Fin 3). The proof applies Obelisk.recovery_iff_constant_on_fibres from the main repository. The companion theorem cannot_repeat says that, for a nondegenerate form B and J with J(Jx) = x + Jx, reading the same cell twice cannot decide whether the table is zero.
- `Cover.spectrum` (`input/Spread/Spectrum.lean`): For the fixed quadratic form q(x) = sum of the four products of adjacent bit pairs (bits 0-1, 2-3, 4-5, 6-7) mod 2 on 8-bit words, a list of 85 lines {x, y, x xor y} that partitions the 255 nonzero words has exactly k lines with polar form 1 for some partition if and only if k <= 84 and k is even. Proved by a parity argument plus 43 explicit example partitions checked by decide.
- `Cover.exact_minimum (with Cover.uniform and Cover.weighted)` (`input/Spread/Designs.lean`): A list of distinct active lines in which every nonzero 8-bit word occurs exactly k > 0 times and has length at most n exists if and only if n >= 170. Cover.uniform exhibits a 170-line list covering each word twice. Cover.weighted exhibits 80 lines used twice plus 10 used once (90 distinct supports) with equal coverage. The claimed lower bound of 90 for weighted settings is not in Lean; it is a written argument.
- `Otherness.CommonFlip.local_graph` (`input/Joint/CommonFlip.lean`): Let a graph on I be connected and have at least one edge r-s. Each vertex i has its own state type with a base state, a Boolean readout and an arbitrary map op i (not required to be injective, surjective or invertible). If, for every edge (i,j) and every pair of local states x,y, read i x xor read j y = read i (op i x) xor read j (op j y), then there is a unique bit k such that read i (op i x) = read i x xor k for every vertex i and every state x. Companions: fixed_graph (two global assignments with equal edge XORs differ by one common bit), one_anchor (agreement at one vertex forces equality), hidden_loss (an example where the operations merge hidden states).
- `Removal.report_packing (with Removal.half_bound)` (`input/Joint/Packing.lean`): half_bound: for any finite index set I, twice the number of sign words with total charge zero is at most 2^|I|. report_packing: if the number of zero-charge words is 2b, then (2^|I| <= m*d and b <= m*floor(d/2)) holds if and only if (2^|I| <= m*d and (b = 0 or d >= 2)). This is arithmetic only; the reduction of exact storage to one- and two-dimensional blocks, and the fact that b = 0 exactly for odd |I|, are not in this file.

*Where its own notes say more than the Lean or the computation supports.*

- Latest.md states the report-outlet storage criterion 'md >= 2^n and (n odd or d >= 2)' and links it as 'Lean, counting and packing'. Packing.lean proves only an arithmetic equivalence that assumes the number of balanced words is 2b; the operator reduction to blocks, the trace-distance bound and the odd/even case split are written proofs (Audit.md admits this in its addendum).
- Audit.md's ledger row 'Memory for any finite list of Pauli questions ... requires and suffices that m floor(d/2^r) >= 2^z' links 'Lean, residuals and commutation', but Readout/Witness.lean proves only operator lemmas (a lossless delayed readout forces intertwining; cross terms commute). The counting criterion is the written block decomposition plus finite checks.
- The strength result (sum of strengths <= 15, 1/17 per class, success 9/17) is a written Fourier proof; input/Strength/Strength.lean contains only scalar inequalities (for example b <= 1/(q+1), 16 <= K).
- The weighted minimum of 90 settings is claimed as a minimum, but Lean proves only that a 90-support construction exists; the lower bound 90 is written and reviewed in prose (domains/weighted-review.md).
- and 3 more, listed in `catalogue.json`.

*Replay.* 136 of 137 Lean files pass; 1065 theorems in them. Not passing: `inputs/drafts/change-geometry/Test.lean` (error).

Earlier version of: Otherness-Foundations-2148; Obelisk-Otherness-Collected-2148.zip. Later version of: Obeliskal-Theory; Otherness-Discoveries-2006.

### Otherness-Foundations-2148

**The Obeliskal Theory of Otherness, Volume IV: What survives a choice?**

Codex thread `01a26cea`, `01a26d68`; Built 12 Dec 2026, 21:49 to 22:10 Chicago; census cutoff 21:48:29.

*Question.* Given a reading, a set of permitted operations, an implementation and an error model, which distinctions must a record keep, and can one extra permitted operation change how well a classical record approximates future answers while the exact quantum storage bill stays the same?

*What it shows.* Volume IV of the Otherness series (census closed 21:48:29 Chicago, 12 Dec 2026): a written synthesis (Foundations.md, PDF, HTML reader) plus 11 new Lean modules with 89 named theorems, recompiled together with 78 Lean files recovered from other Codex threads in 20 isolated build groups. The new Lean proves elementary but exact structural facts: the four-corner contrast of a table determines it up to row and column offsets; the binary quotient of states by readings and action-differences is the universal object for persistent triangular bits, and a least finite word image has size divisible by 2^d; anchored-rectangle-preserving maps are exactly those with a unique normalized binary correction that composes as a cocycle; the span of labels reachable within k quarter-turns over ZMod 2 equals the span of the start plus enabled axes reached by walks of at most k positive pairings, so every deterministic target is equally decodable from either; a sharpened four-point positive-semidefinite bound for an even normalized kernel, with the recurrence at spacing y holding everywhere exactly when c(2y)=2c(y)^2-1. The headline numerical result (six endpoints: visibility 1/sqrt5 with the first swap disabled versus 0.435381862744... at step 6, 0.433611432708... at step 7 and (3+2sqrt3)/15 from step 8 with all swaps enabled; eight endpoints: 1/sqrt7 from step 6 under both choices) rests on written proofs, exact rational and interval certificates and a floating SVD enumeration, not on Lean; Lean covers only a divisibility step, a 1,024-case sign enumeration, a scalar bound that takes three spectral identities as hypotheses, and the support, skew symmetry and orthogonality of the eight-endpoint construction. Not shown: the delayed quantum storage criterion m*floor(d/2^r) >= 2^z (written only), the affine symplectic extension theorem (written only), the biology transfer (reported counts not recovered or rerun), and any derivation of physical, biological or experiential laws from otherness, which the folder itself lists as open.

*What it assumes.*

- All Lean study groups are built in 20 isolated groups because projects reuse module names; they are not one jointly imported theory.
- Only 11 modules (89 named theorems) are new to this edition; the other Lean files in input/ (PriceOfReturn, Wave, Persistence, Sensor, Calibration, Position, Time, Witness, etc.) are copies of Lean recovered from other Codex threads, recompiled here, not results of this edition.
- input/Sensor/Join.lean was reconstructed from a Codex transcript (thread 01a26d68, L1063) because the live file changed during collection; it matches a recorded hash.
- The foundational recovery theorem Obelisk.recovery_iff_constant_on_fibres is elementary (the project's own book calls it trivial); several new statements are direct consequences of it.
- Horizon.lean works over ZMod 2 with deterministic full readings; it does not model a quantum channel. The delayed quantum storage criterion m*floor(d/2^r) >= 2^z is a written operator argument building on Volume III (Otherness-Foundations-2036/domains/WhatChargeRemembers.md).
- The six- and eight-endpoint visibility values are written proofs plus exact/interval certificates (step-7 value certified in an interval of width about 1e-45) and a floating SVD check over 8,192 and 16,384 signings.
- and 9 more, listed in `catalogue.json`.

*Main theorems.*

- `Separation.same_span and Separation.every_target` (`input/Motion/Horizon.lean`): Over F = ZMod 2, for any bilinear form B on a vector space V, an enabled-axis predicate M, a start label s and a budget k: the linear span of the labels reachable from s by at most k quarter-turns x -> x + B(x,q)q (q enabled) equals the span of s together with the enabled axes reachable by walks of at most k positive pairings. Consequently, for any target function goal : V -> Y, goal is decodable from the pairings with the reachable set iff it is decodable from the pairings with that axis set. No finiteness, alternation or nondegeneracy is assumed. Deterministic readings only; no quantum channel is modelled.
- `Otherness.ComparisonQuotient.classify, invisible, maximal, universal` (`input/Quotient/ComparisonQuotient.lean`): For states S, a reading r : S -> Y and actions T : Q -> S -> S, form the ZMod 2 free space on S modulo e_x - e_y (when r x = r y) and (e_{T i x} - e_{T i y}) - (e_x - e_y). A binary comparison D satisfies the Law (decodable from the pair of readings, additive over triangles D x z = D x y + D y z, and nonzero values persist under every action) iff D x y = L(view x - view y) for some linear functional L on the quotient. Two states have equal classes iff every lawful D vanishes on them, and a target is recoverable from the class iff it is constant on pairs no lawful D separates. Every readable, difference-preserving vector record factors uniquely through the quotient.
- `Otherness.ComparisonQuotient (ResidualDivisibility) exactCount and oddBlind` (`input/Quotient/ResidualDivisibility.lean`): Assume every state is reachable from s by some word of actions, and p is a word whose image is finite and of least size among sandwiched words. Then |image p| = 2^d times the size of one offset class, where d is the ZMod 2 dimension of the span of attained offsets (all classes have equal size). If |image p| is odd, every lawful persistent binary comparison D is identically zero.
- `Corners.same, Corners.recover, Corners.difference, Corners.ninth` (`input/Contrast/Corners.lean`): For tables F : I -> J -> A in an additive abelian group and an anchor (i,j), the contrast F a b - F a j - F i b + F i j agrees for F and G iff F - G is a sum of a row offset and a column offset; hence a question is recoverable from the contrast iff it is invariant under such offsets (via Obelisk.recovery_iff_constant_on_fibres). A zero-diagonal square D has vanishing anchored contrast iff D x z = D x y + D y z for all x,y,z. Over a field, the equation p*s - q*r = 0 has a unique solution s iff p is nonzero, and a change delta in q moves s by delta*r/p (sensitivity).
- `Corners.Gauge.criterion, unique, compose, triangle_iff, example_four` (`input/Contrast/Gauge.lean`): For a binary (ZMod 2) zero-diagonal comparison D on X and a map T : X -> X, T preserves every anchored rectangle contrast iff there is h : X -> ZMod 2 with D(Tx,Ty) - D(x,y) = h x + h y; symmetry is not needed for this. The correction normalized at an anchor is unique, composes by the stated cocycle rule, and vanishes iff D is preserved exactly. For symmetric D, preservation is equivalent to preservation of all triangle parities. A four-state example shows a non-injective map that keeps all contrasts while changing an edge.

*Where its own notes say more than the Lean or the computation supports.*

- README 'central result' (an extra permitted operation changes classical-record accuracy while exact quantum storage stays unchanged; six endpoints separate first at step six; eight endpoints keep the same strength under both choices at every budget) is not a Lean theorem. The strengths 1/sqrt5, 0.435381862744..., 0.433611432708..., (3+2sqrt3)/15 and 1/sqrt7 come from written proofs (endpoint/Endpoint.md, intermediate/Intermediate.md, intermediate/Eight.md), exact rational and interval certificates and a floating SVD enumeration (witness/polar.log). The 'exact quantum storage unchanged' half rests on the written criterion m*floor(d/2^r) >= 2^z in domains/Horizon.md, not Lean.
- Audit.md lists Bound.lean as proving the 'scalar spectral bound'; the Lean theorem Six.spectral takes the Frobenius, order-four and Pfaffian identities as hypotheses, so the six-endpoint upper bound is only conditionally formalized.
- 'Eight endpoints retain the same strength under both choices at every budget': Eight.lean verifies properties of the seven signed permutations (support, skew symmetry, orthogonality, required entries); it does not prove that 1/sqrt7 is optimal or that both control choices give the same optimum.
- The series framing 'Obeliskal Theory of Otherness' and 'derivations from otherness' is stronger than the Lean: the core recovery theorem is the elementary fact that a decoder exists iff the target is constant on fibres of the reading, and Foundations.md itself leaves the identification with the user's axiom phrases open and lists universality (physics, biology, experience) as open.
- and 1 more, listed in `catalogue.json`.

*Replay.* 243 of 243 Lean files pass; 2605 theorems in them.

Earlier version of: Obelisk-Otherness-Collected-2148.zip (combined archive of Volumes I-IV including this folder). Later version of: Otherness-Foundations-2036 (Volume III); Otherness-Discoveries-2006 (Volume II); Obeliskal-Theory (Volume I).

### Otherness-Invariant

**What can be erased together? (Otherness-Invariant: the period subspace K_g and the minimum record count 2^(n - dim K_g))**

Codex thread `01a26cea`; Dec 12, 2026, 22:35-22:36 (file times).

*Question.* For a response g on a binary vector space, which input differences can a record erase, and how many distinct records are needed to recover g, or g after any later XOR shift?

*What it shows.* For any response g : V -> Y on a finite-dimensional vector space V over ZMod 2 (Y arbitrary, g possibly nonlinear), the set K_g of shifts v with g(x+v) = g(x) for all x is a subspace, and two inputs have the same full shifted-response profile t |-> g(x+t) exactly when they lie in the same coset of K_g. Consequently any record (any function m) from which every shifted response can be decoded must already determine the coset, so it takes at least 2^(dim V - dim K_g) distinct values; the quotient map V -> V/K_g attains this and also recovers g itself. For linear records, recovering g is equivalent to ker m being contained in K_g, and equivalent to recovering all shifted responses. For the zero-indicator response, recovering all shifted responses forces the record to be injective. Not shown in Lean: that every optimal record equals the coset record up to relabeling (stated in the README, only implied), the one-bit claim for a fixed reference, and any reason, from otherness or otherwise, why a record should be required to answer after arbitrary XOR shifts; the README itself says that requirement is not derived and that for arbitrary required-difference sets the safe directions need not form a subspace.

*What it assumes.*

- Inputs live in a vector space over ZMod 2 (the README says F_2^n; the Lean allows any finite-dimensional ZMod 2 module, and `exact`, `universal`, `linear`, `linear_shift` do not need finite dimension).
- The minimum 2^(n - dim K_g) for arbitrary (nonlinear) records holds for the 'shifted' task: the record must allow decoding g(x+t) for every XOR shift t chosen after storage. For recovering g alone with an unrestricted record the bound does not apply (e.g. g = [x=0] needs only one bit).
- For the unshifted task the bound is proved only for linear records (`linear`, `linear_shift`).
- The requirement of answering after all XOR translations is an added operational assumption; the README states 'Otherness alone has yet to select that requirement' and that for arbitrary required-difference sets W the safe directions need not form a subspace (example W = {11}).
- Recovery is defined as existence of a decoder on the range of m; `fibres` reduces to main's `Obelisk.recovery_iff_constant_on_fibres`, which the project's own readers describe as elementary/near-tautological.
- check.py covers single-bit Boolean responses only, for n = 1..4 exhaustively; it checks K_g closure, coset/profile agreement and |cosets|*|K_g| = 2^n. The finite.log counts are function counts with no physical distribution.
- and 1 more, listed in `catalogue.json`.

*Main theorems.*

- `Otherness.Invariant.exact` (`Invariant.lean`): For any g : V -> Y on an additive group V that is a ZMod 2 module, and any x, y: x and y have the same image in V / periods g (periods g = {v | for all x, g(x+v) = g x}) if and only if the functions t |-> g(x+t) and t |-> g(y+t) are equal.
- `Otherness.Invariant.universal` (`Invariant.lean`): For any function m : V -> M, the shifted responses (x, t) |-> g(x+t) can be decoded from m(x) if and only if the coset of x modulo periods g can be decoded from m(x). Decoding means a function on the range of m reproducing the target.
- `Otherness.Invariant.lower` (`Invariant.lean`): Assuming V is finite-dimensional over ZMod 2: if a record m : V -> M lets one decode every shifted response g(x+t), then the range of m has at least 2^(finrank V - finrank (periods g)) elements.
- `Otherness.Invariant.attained` (`Invariant.lean`): Assuming V finite-dimensional over ZMod 2: the quotient map V -> V / periods g recovers g, recovers all shifted responses, is surjective, and the quotient has exactly 2^(finrank V - finrank (periods g)) elements (this last part is also the separate theorem `size`).
- `Otherness.Invariant.linear` (`Invariant.lean`): For a ZMod 2 linear map m : V -> M, m recovers g if and only if ker m is contained in periods g.

*Where its own notes say more than the Lean or the computation supports.*

- README: 'Any record optimal in the second experiment is the coset record up to relabeling.' No Lean theorem states this uniqueness; it follows from `universal` plus a cardinality argument but is not formalized.
- README: 'With a single fixed reference known before encoding, its answer alone fits in one bit' is prose only, not in Lean or check.py.
- README frames the result as giving 'the boundary of reducibility is the invariant' a precise form; the Lean is elementary (fibre criterion plus quotient by the period subgroup) and the shifted-query requirement that makes K_g the right object is assumed, not derived, as the README's own Boundary section concedes.

*Replay.* 1 of 1 Lean files pass; 11 theorems in them.

### Otherness-Propagation

**What can otherness set in motion? (The Obeliskal Theory of Otherness, Propagation)**

Codex thread `01a26cea`; Dec 12 2026, about 23:08 to 23:21 Chicago time (files 23:08-23:21; Otherness-Propagation.zip 23:21; session cutoff 23:07:25).

*Question.* Can the 'dynamical irreducibility' premise assumed by the earlier Otherness-Dynamics chapter be derived from comparison symmetry alone, and if not, what extra ingredient (a remembered charge, a witnessed move, a set of allowed moves, a control menu) does force propagation of every distinction?

*What it shows.* In Lean, over any module V over ZMod 2 (any dimension) with a nondegenerate bilinear form B, a deterministic rule on finite lists that commutes with every transvection E_q(x)=x+B(x,q)q always outputs a vector in the span of its inputs (noNewDirection), and an injective linear map commuting with all transvections is the identity (Link.deterministic); so symmetry alone cannot produce the irreducible update the Dynamics chapter assumed (negative result). A two-input rule G constrained only on pairs with B(x,y)=1 can only return 0, x, y or x+y; if one such pair gives an answer different from 0 and both inputs, then G(x,y)=x+y on every positively paired input, giving the 3-cycle x, y, x+y (oneWitness, cycle); without that witness the projections and zero are equally symmetric. For a symmetry-invariant relation of allowed moves with at least one move between distinct nonzero states, the states reachable in at most two moves from any nonzero x span V, so no proper nonzero subspace is closed (twoSteps, noSector); for a menu of transvections, irreducibility is equivalent to the menu spanning V and its non-commutation graph being connected (Controls.criterion), and for finite V and injective linear controls this is equivalent to one fixed schedule recovering the initial state from every nonzero linear probe read at every prefix (Schedule.iffSchedule, criterionSchedule). For the specific 7-position even-parity system (64 states, 6 adjacent swaps), five left-to-right sweeps (30 swaps) recover the state for all 63 probes and no shorter schedule does (Price.minimum). Not shown in Lean: the general cost formula C_s, the (p-1)(p-2) law for odd primes, the claim that every single swap product fails, and any physical account of the witness or of trajectory selection.

*What it assumes.*

- All Lean results are over vector spaces over ZMod 2 with a bilinear form B that is nondegenerate (both kernels trivial) and, for most results, alternating (B x x = 0). This is the 'completed comparison model'; the README itself says bare inequality of names gives less structure.
- Equivariance is required under every transvection E_q for every q in V, i.e. the full symmetry group, not a chosen subgroup; restricting the symmetry group voids the confinement and rigidity results.
- Memory results constrain G only on pairs with B(x,y)=1; the XOR law needs one witnessed pair whose output is not 0 or either input. Without it, returning 0, x or y is equally symmetric (Memory.realization).
- Branch results need a Covariant relation (the whole relation, not each move, is symmetry-invariant) plus a Live pair; individual moves may be exchanged by the symmetry.
- Schedule.iffSchedule, criterionSchedule and Link.fromOneMove assume V finite and controls injective and linear; the schedule is read at every prefix on one evolving state with a decoder that knows probe and schedule.
- Price/Attain/Seven are only for the single 7-coordinate, 64-state even-parity example with adjacent swaps; Seven.invisible checks only one seven-cycle and one probe (29) at sweep boundaries.
- and 8 more, listed in `catalogue.json`.

*Main theorems.*

- `Otherness.Memory.noNewDirection` (`Confinement.lean`): V a module over ZMod 2 (no finiteness), B nondegenerate. If H : List V -> V satisfies H(map E_q l) = E_q(H l) for every q in V and every list l, then H l lies in the span of the entries of l. Rests on finiteSpan: if z is B-orthogonal to everything orthogonal to a finite set s, then z is in span s. Alternation of B is not needed here.
- `Otherness.Memory.fourChoices` (`Memory.lean`): B alternating and nondegenerate over ZMod 2; G : V -> V -> V commutes with every E_q on inputs with B x y = 1 (Natural). Then for B x y = 1, G x y is one of 0, x, y, x+y. realization shows all four choices are Natural, so symmetry alone does not pick one.
- `Otherness.Memory.oneWitness` (`Memory.lean`): Same hypotheses as fourChoices. If for one pair s,t with B s t = 1 the value G s t is nonzero and differs from s and from t, then G x y = x + y for every pair with B x y = 1. Companion Otherness.Memory.cycle: under the same witness, G x y = x+y, G y (x+y) = x and G (x+y) x = y, i.e. the recurrence x_{t+2} = x_t + x_{t+1} cycles with period three on such pairs.
- `Otherness.Branch.twoSteps` (`Branch.lean`): B alternating and nondegenerate over ZMod 2 (no finiteness). R a relation on V that is invariant under every E_q applied to both sides (Covariant) and has at least one pair R x y with x, y nonzero and distinct (Live). For any nonzero x, any submodule W containing every state reachable from x in zero, one or two R-steps is all of V. Corollaries in the same file: noSector (a proper submodule closed under R is zero) and visible (every nonzero linear functional takes value 1 on some state within two steps).
- `Otherness.Link.deterministic` (`Link.lean`): B alternating and nondegenerate over ZMod 2. An injective linear map T whose graph is invariant under every E_q is the identity. Built on Otherness.Branch.rigid (Branch.lean): any function T commuting with all E_q and sending nonzero vectors to nonzero vectors fixes every nonzero x. This is the negative result: full comparison symmetry forces a deterministic reversible update to stand still.

*Where its own notes say more than the Lean or the computation supports.*

- Title and framing ('What can otherness set in motion?', 'Obeliskal Theory of Otherness') present the results as about otherness; the Lean is about transvections of nondegenerate alternating forms over ZMod 2, with otherness as interpretation.
- Section 4 boxes the cost formula C_s next to Lean results as the minimum worst-case cost; it is supported only by a written proof plus exhaustive search in dimensions 2 and 4 (the README does note it is not in Lean).
- 'Independent search checked all 491,520 four-bit menu/probe combinations': the search was written by the same agent in the same pass; it is independent of the written argument only.
- 'Every product of swaps... misses some nonzero probe' and the odd-prime (p-1)(p-2) law are stated in the same breath as Price.lean/Attain.lean; they rest on Python enumeration (S7) and a written proof checked to p = 47, while Seven.lean checks only one seven-cycle and one probe.
- and 1 more, listed in `catalogue.json`.

*Replay.* 10 of 10 Lean files pass; 67 theorems in them.

### Otherness-Reuse

**Does distinguishability force reuse? (Otherness series packet: stop-code budget for a report-only handoff)**

Codex thread `01a26cea`; Dec 13, 2026, 13:30-13:33 (zip 13:33).

*Question.* Over a binary space with a nondegenerate alternating comparison B, must a device that sees only the report r = x+y of a positive pair re-emit r as the next operand (so the pair evolves as (x,y) -> (y,x+y)), or can it stop?

*What it shows.* Unconditionally, nothing forces reuse: storing (y, x+y) and stopping recovers the whole pair (Lean `archive`). Under a handoff contract (the current charge y is kept, a device seeing only r emits a stop code or a next charge, every continuing output must be a legal partner of every compatible y, the surviving data must determine the old pair exactly, and the stop decision is unchanged by transvections v -> v + B(v,q)q), Lean proves that any continuing output equals r, that distinct stopped reports need distinct codes, that one stopped report forces all to stop, and hence that with fewer stop codes than nonzero vectors (N-1 for N = 2^d) every nonzero report continues as itself; with N-1 codes every report can stop, so the bound is sharp. Three such handoffs return the original pair (`cycle`). Not shown in Lean: the binomial count M_2 = C(N,2) and the table of record counts (written deductions; Obelisk Core checked only d = 2 and 4), any invocation of the handoff, any physical dynamics; the r = x+y premise is inherited from the earlier Departure packet.

*What it assumes.*

- Field is ZMod 2; B is an alternating, nondegenerate bilinear form (needed for cut, decoder, onlyChoice, forced, cycle, status, budget, shortage; not for archive or sharp).
- Handoff contract: current charge y retained, device sees only report r and outputs a stop code or a next charge; legality must hold for every compatible y (uses the full set of possible currents).
- Exact recovery: retained charge plus emitted symbol must determine the old pair.
- Stop decision invariant under all transvections turn B q (only the stop/continue status, not the code or output); without it, k codes can stop any chosen k reports.
- The report r = x+y is inherited from the Otherness-Departure packet's conditional theorem.
- Lean depends on sibling folders charge-separation, Otherness-Invariant, Otherness-Propagation, Otherness-Departure and on a built obelisk-v6 checkout; two generated `_unsafe_rec` helpers in Cone (Separation.walk, Separation.after) are excluded from the kernel replay.
- and 2 more, listed in `catalogue.json`.

*Main theorems.*

- `Otherness.Reuse.shortage` (`Budget.lean`): V any module over ZMod 2 with alternating nondegenerate bilinear form B; g : V -> M ⊕ V (stop code in M, or next charge in V), M finite. If g preserves distinctions (for every y, r, s with B y r = 1 and B y s = 1, g r = g s implies r = s), stop status is invariant under every transvection turn B q, every continuing output z for report r satisfies B y z = 1 for every y with B y r = 1, and card M < card of nonzero vectors of V, then g r = inr r for every nonzero r. (If V is infinite the card hypothesis cannot hold, so this is effectively finite V.)
- `Otherness.Reuse.sharp` (`Budget.lean`): For any nontrivial ZMod 2-module V and any bilinear form B (no alternating or nondegenerate hypothesis), there is a map f : V -> {nonzero vectors} ⊕ V that preserves distinctions in the above sense and stops on every input. So N-1 stop codes suffice for universal stopping.
- `Otherness.Reuse.budget` (`Budget.lean`): B alternating nondegenerate, M finite, g preserves distinctions: the number of nonzero reports r on which g stops is at most card M.
- `Otherness.Reuse.forced` (`Reuse.lean`): With a single stop code (out : V -> Option V, none = stop), B alternating nondegenerate over ZMod 2: if out is legal, preserves distinctions, and its stop status is invariant under all transvections, then out r = some r for every nonzero r.
- `Otherness.Reuse.cycle` (`Reuse.lean`): Same hypotheses as `forced`, and B x y = 1: out(x+y) = x+y, B y (x+y) = 1, out(y+(x+y)) = x, B (x+y) x = 1, out((x+y)+x) = y. The sequence of handoffs (x,y) -> (y,x+y) -> (x+y,x) -> (x,y) returns after three steps.

*Where its own notes say more than the Lean or the computation supports.*

- The rundown ledger headline 'Fewer than N-1 stop codes force (x,y) -> (y,x+y)' omits the handoff contract that `shortage` assumes: device sees only r, legality against every compatible current, exact recovery, and transvection-invariant stop status. The README itself states these conditions.
- 'The interface therefore gives (x,y) -> (y,x+y)': Lean proves the device emits r on report r; reading the next pair as (y, r) is the README's interpretation of the handoff, and the premise r = x+y comes from the earlier Departure packet under its hypotheses, not from this folder.
- The binomial count M_2 = (N-1)N/2 = C(N,2) and the table rows for d = 6 and 8 are not in Lean; the README says they are written deductions. Obelisk Core confirmed state counts only for d = 2 and 4 (6 and 120 states); check.py checks partner-set sizes through d = 8.
- The README's Lean results are stated for N = 2^d states, but the Lean does not assume finite dimension; finiteness enters only through the cardinality hypothesis in `shortage`/`budget`.

*Replay.* 2 of 2 Lean files pass; 12 theorems in them.

### charge-finitude

**Why would the capacity to enact charge distinctions be finite? (Charge Finitude packet)**

Codex thread `01a26737`, `01a267da`; Dec 12 2026, 22:09-22:16 (files and zip timestamps).

*Question.* Does the binary charge-and-otherness model (an F2 vector space with a nondegenerate alternating form and the turns T_q x = x + B(x,q) q) force the set of charges to be finite, and if not, which added statistical hypotheses do?

*What it shows.* The bare model does not force finitude: the countable direct sum of binary planes is an infinite model, and the note argues (in prose) that even a bounded Hamiltonian realizes countably many exact choices. Lean proves the forward direction of the stationary result: if an independent controller law d gives positive mass to every nonzero label and a discrete law w with w(0)=0 is exactly preserved by the random turn, then V is finite and w is uniform on nonzero labels (Census.stationary). Lean also proves that, given an abstract finite-approximation property (shown to hold for any normalized discrete probe law, Census.discrete), a positive lower bound on detection probability forces finitude, as do a bounded multiplicative gain under turns and a one-sided swing bound A < 1/2 when a neighbor estimate is assumed as a hypothesis. NOT shown in Lean: the converse of the stationary theorem, the collision-probability identity, the general measure-theoretic reciprocal probe theorem, the hidden-subspace theorem, the neighbor estimate, sharpness of the 1/2 threshold, the census formula p = N/(2(N-1)), and the quantum processor and programming-dimension claims; these are prose arguments, some spot-checked by exact Python for 1 to 4 planes.

*What it assumes.*

- Model: V is a module over ZMod 2 with an alternating, nondegenerate bilinear form B; turns are transvections T_q x = x + B(x,q) q. The README describes reaching this model by XOR completion and quotienting by the radical; that construction is not in Lean.
- Census.stationary needs: independent controller (encoded only as the balance series), full support d(q) > 0 on every nonzero label, discrete normalized laws, w(0) = 0, and exact stationarity. The README notes approximate stationarity (any fixed positive total-variation tolerance) does not force finitude, and stationarity without full support does not either.
- Finitude.lean results take the abstract property Approx B p as a premise; it is discharged in Lean only for discrete probe laws (Census.discrete), not for general measures.
- Census.halfSwing takes the analytic neighbor estimate as a hypothesis.
- Census.boundedGain needs some label with positive detection probability and a uniform multiplicative gain bound K.
- Quantum realization, Hamiltonian bound, program-dimension sharpness (Nielsen-Chuang no-programming setting), rate-of-amplification time bound, and collision-probability identity are prose only and add physical hypotheses the README itself lists.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `Census.stationary` (`Stationary.lean`): For any F2-vector space V with an alternating nondegenerate bilinear form B, and real functions w, d on V with w >= 0, w(0) = 0, w summing to 1, d >= 0, d(q) > 0 for every nonzero q, d summing to 1, and the balance condition that for every x the series sum_q d(q) w(T_q x) has sum w(x): V is finite and w takes the same value on all nonzero labels. Forward direction only; no cardinality bound on V is assumed.
- `Census.reciprocal` (`Finitude.lean`): If a real function p on V satisfies the abstract approximation property Approx B p (for every a > 0 there is a set G of labels and a finite coding of V such that equal codes on G give p(x+y) < a, and anything silent on G has p < a), and p(x) >= d > 0 for every nonzero x, then V is finite. No alternating or nondegeneracy hypothesis is used.
- `Census.discrete` (`Discrete.lean`): For any nonnegative real w on V summing to 1 (V may be uncountable), the exposure function p(x) = sum over t with B(x,t)=1 of w(t) satisfies Approx B p. This supplies the approximation premise for all discrete probe laws, not for general measures.
- `Census.boundedGain` (`Finitude.lean`): With B alternating and nondegenerate, Approx B p, a constant K > 0 with p(T_q x) <= K p(x) for every q and x, and some nonzero y with p(y) > 0: V is finite.
- `Census.halfSwing` (`Finitude.lean`): With B alternating, Approx B p, the neighbor estimate taken as a hypothesis (for every nonzero x and every r < 1/2 there is y with B(x,y)=1 and p(y) > r), and a one-sided swing bound p(T_q x) <= p(x) + A for all q, x with A < 1/2: V is finite. The neighbor estimate itself is proved only in prose.

*Where its own notes say more than the Lean or the computation supports.*

- The README heads 'The Stationary Charge Theorem' as an equivalence (stationary iff |V| finite and w uniform); only the forward direction is in Lean. The README does say this, but the earlier ledger (results-codex.md) repeats it as 'Stationary Charge <=> |V| < infinity'.
- 'The Reciprocal Probe Theorem' is stated for countably additive measures on possibly uncountable V; Lean covers only discrete laws (Census.discrete + Census.reciprocal). The rectangle-approximation step for general measures is prose.
- 'The Half-Swing Theorem' claims A < 1/2 forces finitude and that no larger threshold works. Lean's halfSwing assumes the neighbor estimate as a hypothesis and uses a one-sided swing bound; the sharpness construction is prose, with exact Python checks of witness swings on finite fragments only (block sizes 1, 2, 3, 4, 6; five blocks).
- 'The Bounded Amplification Theorem' is stated without the approximation premise; the Lean version needs Approx B p, which is proved only for discrete laws.
- and 2 more, listed in `catalogue.json`.

*Replay.* 15 of 15 Lean files pass; 102 theorems in them.

### charge-identity

**Identity and simultaneous access (Moving Reference, Simultaneous Access, Controller Count, Common Origin)**

Codex thread `01a26737`; Dec 13, 2026, 06:45-06:48 (zip at 06:48).

*Question.* In the binary comparison model (nondegenerate alternating form B over F_2 with turns T_q x = x + B(x,q) q), can a target charge's initial identity be recovered after many turns, and what does joint invariance of a target-and-controllers law force about the target's orbit and the set of controllers connected to it?

*What it shows.* Lean (Identity.lean, namespace IdentityLaw) proves, for any alternating form over ZMod 2 on any F_2-vector space and any finite list of controllers: applying the same list of turns to two vectors preserves their B-comparison, and replaying the list in reverse recovers the original vector. It also proves that if the set reachable from x by turns from a controller set S is finite, then the set of controllers linked to x by chains of positive comparisons is finite (it lies in {x} union sums of two reachable labels), and that for a single real weight function w on V that is nonnegative, sums to 1, is invariant under every turn in S and is positive at x, the reachable set from x is finite. The README's probabilistic statements (conditional law is a mixture of uniform laws on finite orbits almost surely, and its converse), the explicit bound |C| <= C(r,2), its converse via finite span, and the Common Origin example with its covariance computation are hand proofs only; the sharpness family (r+1 coordinates, even-weight subspace, targets e0+ei, controllers ei+ej) is checked by exact computation only for even r = 2..16. Nothing shown bounds controllers uniformly across realizations or says anything about physical distance or dimension.

*What it assumes.*

- Everything is over F_2 = ZMod 2 with an alternating bilinear form B; turns T_q x = x + B(x,q) q are symplectic transvections. Nondegeneracy is assumed in the README but is not a hypothesis of the four Identity.lean theorems (comparison and recovery need only alternation; component and orbit need neither).
- Labels are discrete and countable; active labels exclude zero. Probability, access to a second (moving) reference, the complete controller record, and invariance of a joint law are explicit extra operational assumptions, not derived.
- Recovery requires knowing the full realized controller list (the README says so); the moving reference is itself a resource.
- The Simultaneous Access statement requires the whole joint law of (target, controller list) to be invariant under each single controller's turn; Lean covers only the unconditional single-weight version with a fixed controller set.
- The bound in Controller Count applies within one realization with finite orbit size r; no uniform bound across realizations and no physical spacetime dimension follow (stated by the README itself).
- The sharpness family is exact-checked only for even r = 2..16.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `IdentityLaw.comparison` (`Identity.lean`): For an alternating bilinear form B over ZMod 2 on a vector space V, any finite list qs of controllers and any x, y: B(run qs x, run qs y) = B(x, y), where run applies the turns T_q x = x + B(x,q) q in list order. No nondegeneracy needed.
- `IdentityLaw.recovery` (`Identity.lean`): For alternating B over ZMod 2 and any finite list qs and vector x, running the reversed list after the list returns x: run (qs.reverse) (run qs x) = x (each turn is an involution). This is the Lean content of the README's 'Moving Reference Theorem'; the first build of this proof failed and depended on sorryAx, the recorded final build is clean.
- `IdentityLaw.component` (`Identity.lean`): For any B over ZMod 2 (no alternating or nondegeneracy hypothesis), any controller set S and vector x: if the set of vectors reachable from x by finitely many turns with controllers in S is finite, then the set of vectors linked to x (x itself, plus controllers q in S reached by chains z -> q with B(z,q) = 1) is finite. Proof places it in {x} union {y + y' : y, y' reachable}. The README's sharp count |C| <= C(r,2) is not stated in Lean.
- `IdentityLaw.orbit` (`Identity.lean`): For a real function w on V with w >= 0, HasSum w 1, w(T_q y) = w(y) for every q in S and every y, and w(x) > 0: the set reachable from x by turns from S is finite. This is a single unconditional weight invariant under each turn in a fixed set S, not the README's almost-sure conditional statement over a random controller list.
- `IdentityLaw.touches` (`Identity.lean`): If z is linked to x (as in component) and B(z,q) = 1, then some label y reachable from x satisfies B(y,q) = 1 (hit propagation along a path of positive comparisons).

*Where its own notes say more than the Lean or the computation supports.*

- The 'Simultaneous Access Theorem' (for almost every realization of an arbitrary correlated controller list, the conditional target law is a mixture of uniform laws on finite orbits, and conversely) is not in Lean. Lean's IdentityLaw.orbit only proves that a single invariant probability weight on V that is positive at x forces a finite orbit from x under a fixed controller set; the conditional-probability reduction, uniformity on orbits, the null-set argument and the converse are hand proofs.
- The 'Controller Count Theorem' boxed bound |C| <= C(r,2) is not in Lean; IdentityLaw.component only proves finiteness (the linked set lies inside {x} union pairwise sums of orbit labels, so at most 1 + r^2 elements). The converse (finite C implies finite orbit via x + span(C)) is not in Lean.
- Sharpness of C(r,2) is checked by verify.py only for even r from 2 to 16; the general-r construction is a written argument. verify.py checks one-step reach from x_1, that each controller moves exactly two targets, involution and form preservation, but not nondegeneracy of the even-weight subspace or joint invariance of the uniform law.
- The 'Common Origin Theorem' example and its covariance identity Var(u_J) > 0 are written only, with no Lean or computation.
- and 2 more, listed in `catalogue.json`.

*Replay.* 6 of 6 Lean files pass; 56 theorems in them.

### charge-persistence

**Must charge preserve its own population? (Redrawing theorem for binary transvection turns)**

Dec 13 2026, 06:35-06:43 (zip at 06:43).

*Question.* When charges are labels of a binary space with a nondegenerate alternating form and one charge turns another by the transvection T_q x = x + B(x,q) q, must the probability law of the charge population stay fixed, and what happens to it over repeated interactions?

*What it shows.* In Lean (conditional on an assumed process structure), for any F2-module V with a nondegenerate alternating form B and any sequence of full-support discrete laws w_n on V \ {0} that evolves by drawing target and controller independently from w_n and taking the law of T_Q X: if V is finite, every w_n(x) converges to 1/(|V|-1) (uniform on nonzero labels); if V is infinite, sup_x w_n(x) tends to 0 (theorem escape). Also in Lean: a jointly turn-invariant pair law J with c*w(x)w(q) <= J(x,q) <= C*w(x)w(q) and full-support marginal w forces V finite and c^2 w(x) <= C^2 w(y) for all nonzero x,y (theorem joint), plus the algebraic facts that the joint map (x,q) -> (T_q x, q) is an involution and that a set H not kept by some turn is crossed by a nonzero controller. Negative results, shown by exact computation or prose only: one independent-redrawing step on three labels changes the law (.60,.30,.10) to (.42,.21,.37), so reversibility does not force marginal stationarity; and a prose 'shared choice' mixture over a countable direct sum of planes is claimed to give exact joint invariance with full support and infinitely many labels. Not shown in Lean: the existence of such a process (it is a hypothesis), the 'Return', 'Spectator' and 'Shared Choice' theorems, the collision-probability limit, and any physical interpretation.

*What it assumes.*

- All Lean limit results are conditional on the structure Persistence.Process, which assumes a sequence of laws already satisfying the independent-redrawing update, normalization, w n 0 = 0, and strict positivity of w n q for every nonzero q at EVERY time n. Existence of such a process and persistence of full support (README: w_{n+1}(x) >= w_n(x)^2) are argued in prose, not proved in Lean.
- The setting is a module over ZMod 2 with an alternating, nondegenerate bilinear form; probabilities are discrete (countable support assumed via HasSum). No dimension bound; V may be infinite-dimensional.
- The 'mass' of a set is a separate field of the structure, tied to w only by the event HasSum condition.
- finiteLaw gives convergence to uniform on nonzero labels only for finite V; escape only says sup mass tends to 0 for infinite V, with no limiting law.
- Persistence.joint assumes a uniform two-sided likelihood-ratio bound between J and the product law and invariance of J under the controlled turn; it does not assume J is a probability or that its marginals equal w.
- The Return Theorem (collision probability limit, one recurring label suffices), the Spectator Theorem identity, the Shared Choice construction, the approximate-independence (r+1)h bound and the 2^n-input reversible circuit realization are prose arguments only.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `Persistence.Process.finiteLaw` (`FiniteLaw.lean`): For V a finite type with an F2 (ZMod 2) module structure and B alternating and nondegenerate, and P any Process B (a sequence of laws w n with w n 0 = 0, w n q > 0 for every nonzero q at every n, total mass 1, and the independent-redrawing update mass (n+1) S = sum_q w n q * mass n (T_q^{-1} S)), for every tol > 0 there is N such that for all n >= N and all nonzero x, |w n x - 1/(|V|-1)| < tol.
- `Persistence.Process.escape` (`Dichotomy.lean`): Same hypotheses but with V infinite ([Infinite V]): for every tol > 0 there is N with w n x < tol for all n >= N and all x. That is, the largest single-label probability tends to zero; no limiting law is asserted.
- `Persistence.Process.positivePeak` (`Dichotomy.lean`): If the eventual peak (infimum over n of uniform upper bounds on single-label mass) is positive, then V is finite and every nonzero label's mass eventually lies within tol of that peak. Core step for both finiteLaw and escape.
- `Persistence.joint` (`Joint.lean`): For B alternating and nondegenerate over F2, a full-support normalized w on V with w 0 = 0, and any real function J with c*(w x * w q) <= J x q <= C*(w x * w q) (0 < c <= C) and J (T_q x) q = J x q for all x,q: V is finite and c*c*w x <= C*C*w y for all nonzero x,y. J is not required to be normalized or to have w as marginal.
- `Persistence.Process.noBarrier` (`Limit.lean`): For a Process, if a set H containing a nonzero x has, from some time N on, a fixed gap g > 0 so that every controller q that does not keep H drops the mass of T_q^{-1} H by at least g below mass H, then every nonzero y lies in H. Uses drain (Flow.lean): a nonnegative sequence cannot lose r_n*g each step when r_{n+1} >= (1-r_n) r_n and all r_n > 0.

*Where its own notes say more than the Lean or the computation supports.*

- The README calls the Return, Spectator and Shared Choice results 'Theorems' alongside the Lean-checked Redrawing theorem; they are prose arguments, with only finite numerical spot checks for the spectator identity.
- The 'Retained Controller Theorem' about restoring the entire joint law is in Lean only as the pointwise involution identity Persistence.retained.
- The summary table answers 'Does charge and otherness force recurrence or the required bound on dependence? No ... Both have explicit counterexamples'; the shared-choice counterexample is prose, and the only computation (verify.py) checks a finite three-block mixture on 63 labels, which does not exhibit infinitely many labels.
- 'Full support persists' is stated as a fact of the update, but in the Lean Process structure positivity at every time n is an assumption.
- and 1 more, listed in `catalogue.json`.

*Replay.* 22 of 23 Lean files pass; 150 theorems in them. Not passing: `tmp/Probe.lean` (error).

### charge-separation

**Can one charge carry its distinction away? (Obelisk Charge Separation packet: Binding, Four-Label, Least Change, Five-Charge Transfer, First Influence, Symmetry Collapse)**

Codex thread `01a26737`; Dec 12, 2026, 21:00-21:06 (files 21:00-21:04; zip Obelisk-Charge-Separation.zip 21:04; tmp preview screenshots 21:06).

*Question.* Within the binary comparison (otherness) model, can a distinction carried by one charge be separated from its partner and transported elsewhere, and what notions of independent register, minimal reversible change and influence distance does the model supply?

*What it shows.* Over the two-element field, for any bilinear form B and the quarter-turn map T_q(x) = x + B(x,q)q, the Lean files prove: an isometry fixing b cannot break a positive comparison B(a,b)=1 (a one-line consequence of preservation); three consecutive turns shift an ordered positive pair one step along a path, so the nine-turn word C B A D C B E D C sends (A,B) to (D,E) on a five-element path A-B-C-D-E whose non-adjacent pairs compare to zero, and fixes any vector orthogonal to all five; for an alternating nondegenerate form, an isometry that moves something and moves every vector by either 0 or a fixed q equals T_q; the projection-away-from-a-positive-pair identity behind the order-four Pfaffian test; and an exact equivalence, for every budget n, between reaching positive comparison with y within n allowed turns and a walk of at most n+1 positive edges with enabled interior labels, plus the collapse that with all nonzero turns enabled one turn creates influence and two turns map any nonzero label to any other. Exact SymPy computation shows the specific nine-gate signed realization equals -(1+i)/sqrt(2) times SWAP, a breadth-first search gives the table impossible / 3 and 9 / 1 and 3 turns for the three menus on two qubits, and an exhaustive check over all labeled simple graphs on up to six vertices confirms that binary rank at least four is equivalent to some four vertices having an odd Pfaffian. Not shown in Lean: the 'if and only if' Four-Label Theorem, the 'moves at least half of all profiles' minimality count, the connected-component criterion for label transfer, the reservoir construction's unitarity, and any physical claim; the README itself says the model supplies no physical motion, metric, light speed or field equation, and that nothing forces a second register to exist.

*What it assumes.*

- All Lean results are over ZMod 2 (F = ZMod 2) for a bilinear form B on an arbitrary F2-module V; no finiteness is assumed in Motion.lean, Fixed.lean or Cone.lean.
- forced, common, collapse and transitive additionally assume B alternating and nondegenerate; shift, five, four and silent assume B alternating; binding, spectator, cone and noRoute assume neither.
- Closing reports under XOR and quotienting by the kernel of D is described in the README as a chosen informational construction; physical availability of a control for every report is a separate question.
- The signed quantum interpretation (positive comparison = anticommuting Hermitian involutions) is an input, not derived.
- The SWAP identity, the turn-cost table (impossible / 3,9 / 1,3) and the reservoir check refer to one explicit two-qubit realization and are exact computations, not Lean.
- The four-label equivalence is checked exhaustively only for labeled simple graphs on up to 6 vertices; the general case is a written proof.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `Separation.binding` (`Motion.lean`): For any map f : V -> V on an F2-module with any bilinear form B, if f preserves B on all pairs, f b = b and B a b = 1, then B (f a) b = 1. No linearity, alternation or finiteness is assumed; the proof is substitution into the preservation hypothesis.
- `Separation.shift` (`Motion.lean`): For an alternating form B over ZMod 2 and vectors a,b,c with B a b = 1, B b c = 1, B a c = 0, the composite slide = T_a after T_b after T_c (applied T_c first) sends a to b and b to c.
- `Separation.five` (`Motion.lean`): For an alternating form B over ZMod 2 and vectors a,b,c,d,e whose comparisons are 1 on the path edges a-b, b-c, c-d, d-e and 0 on the other six pairs, the nine-turn relay (slide a b c, then slide b c d, then slide c d e) sends a to d and b to e. The extra conjuncts B a d = 0, B a e = 0, B b d = 0, B b e = 0 are hypotheses restated.
- `Separation.spectator` (`Motion.lean`): For any bilinear form B over ZMod 2, if z has zero comparison with each of a,b,c,d,e, then the relay word leaves z unchanged (stated for the final result; the proof rewrites each of the nine turns as the identity on z).
- `Separation.forced` (`Fixed.lean`): For an alternating, nondegenerate form B over ZMod 2 on any module V, if f : V -> V preserves B, moves at least one vector, and for every y either f y = y or f y = y + q (one fixed q), then f equals the transvection T_q. This is the one-dimensional displacement step only; the README's count that a nonidentity isometry moves at least half of all profiles, with equality exactly for rank-one displacement, is a written proof.

*Where its own notes say more than the Lean or the computation supports.*

- Four-Label Theorem ('a second independent register exists if and only if some four original names have an odd number of positive perfect pairings'): Lean proves only the projection identities Separation.silent and Separation.four; the equivalence is a written proof backed by an exhaustive check (verify.py) of rank >= 4 versus the Pfaffian witness over all labeled simple graphs with up to 6 vertices.
- Least Change Theorem: the statement that any nonidentity comparison-preserving permutation is linear, moves at least half of all profiles, and attains equality only for rank-one displacement is written; Separation.forced assumes the displacement is already one-dimensional (each y moves by 0 or q). The README says this explicitly.
- Binding Theorem: Separation.binding is a one-line substitution (f preserves B and fixes b). The broader sentence that any automorphism-invariant separation test is unchanged under joint movement, and the M_2/commutant and three-charge X,Z,XZ obstruction, are prose.
- Five-Charge Transfer: the connected-component criterion for single-label transfer under a restricted menu with protected tests is a written proof; Lean covers only the specific five-vertex path. 'Every test with zero comparison against all five is fixed at every step' is proved as a statement about the final word.
- and 5 more, listed in `catalogue.json`.

*Replay.* 10 of 10 Lean files pass; 94 theorems in them.

Earlier version of: Otherness-Foundations-2148 (its input/Motion/ holds byte-identical copies of Motion.lean, Fixed.lean, Cone.lean, BlockDeletion.lean and Transvection.lean, copied at 21:51 on Dec 12, alongside new Horizon.lean, Perspective.lean, Prices.lean and Three.lean; this README and verify.py are not carried there).

### invariant-of-replay

**The invariant of a pair of histories (persistent binary comparisons, replay, square calibration, hidden-answer cost)**

Codex thread `01a267af`; Dec 12 2026, about 20:57-21:08 (Lean files 20:57, check.log 21:07, zip 21:08).

*Question.* For a deterministic machine whose named questions each read one bit and change state, what is the complete invariant that persistent binary comparisons of two histories can detect, and how does it relate to observable replay (a doubled word returns the observable future)?

*What it shows.* For an arbitrary deterministic question machine (no finiteness, no replay, no reversibility assumed), the Lean files prove that a pair test is binary (XOR triangle), one-way persistent under common continuations and observable exactly when it is the XOR of parities of a readable mask; the joint class of all such tests is the smallest relation generated by equal observable futures, deletion of a doubled word and right-appending (Fuse), with finite span certificates. They prove that these tests separate all distinct futures if and only if replay holds after every history (uu ww ~ u for all u, w), for a finite question list and, using classical choice, for an arbitrary question type; under replay only from the start, every observable, continuation-invariant pair quantity is decided by the single return test uvab ~ empty, and replay everywhere is equivalent to no common continuation merging distinct futures. Under the two earlier replay laws (Stable and Coherent), a fixed word of exactly n^2 questions calibrates all future change records for n >= 2 distinct names, no shorter fixed word does, and every record of that word is realised; Lean also characterises which hidden raw-answer frames occur. Negative and boundary results: worked Lean examples (irreversible flag keeps exactly one persistent bit, a three-state cycle keeps none, a fork replays from the start but not everywhere, an AND example satisfies replay without the four-corner law) show the implications are strict, and no derivation of replay or persistence from bare otherness is given. The numeric minimum-state formula (|H| or 2mB) is not a Lean theorem: Lean proves the set characterisation and a Python program checks the counts for the 64 three-name tables.

*What it assumes.*

- Model: deterministic machine with a step function and one Boolean answer per question; observable future (Record.Same) compares adjacent answer changes strictly inside a continuation, not the change across the cut (the boundary bit is treated separately in Layer.lean).
- The classification and Fuse/Linked results assume no replay, no finiteness and no reversibility.
- Separation.equivalence needs a finite list covering all question names; Unbounded.equivalence removes this but uses Classical.choice and is non-constructive.
- Root results assume replay from the start only (Root.Replay: ww returns the start's future for all w); Separation/Unbounded 'Replay' means replay after every prefix (u w w ~ u). The two are different premises and the fork example shows the first is strictly weaker.
- Calibration, Factor, Realize, Layer and Cost results assume the two earlier replay laws Stable (the E table is history-independent) and Coherent (the C table is a binary difference after every history), imported from input/Triangle.lean.
- Square calibration lower bound (Lower.sharp) needs at least two distinct names; for one name no data are needed.
- and 5 more, listed in `catalogue.json`.

*Main theorems.*

- `ChangeQuestion.Persistence.characterize` (`Persistence.lean`): For any machine M, start s and pair test D on histories: D is binary (D(u,v) xor D(v,w) = D(u,w)), one-way persistent (D(u,v)=true implies D(uw,vw)=true) and observable (depends only on the observable futures of u and v) if and only if D(u,v) = parity_f(u) xor parity_f(v) for some mask f that is readable (equal futures give equal f-parity). Built on Cut.classify and Persistence.rigid (one-way persistence equals two-way preservation for binary tests). No assumption on the dynamics.
- `ChangeQuestion.Invariant.complete` (`Invariant.lean`): For any machine and start, Fuse u v holds if and only if Linked u v (every persistent binary observable test reads the same on u and v as on the empty pair). Fuse is the relation generated by equal observable futures, deleting a doubled suffix (u w w to u), symmetry, transitivity and right-appending. Invariant.pair restates this as: Fuse(uv, ab) iff D(u,v)=D(a,b) for all binary, persistent, observable D. No return premise.
- `ChangeQuestion.Unbounded.equivalence` (`Unbounded.lean`): For any machine and start, with no finiteness of the question type: Separates M s (Linked a b implies a and b have the same observable future) if and only if Replay M s (for all u, w the history u w w has the same observable future as u). The converse direction builds a two-class relation by a Zorn-style tower and uses classical choice; it is an existence proof, not a computable detector. Separation.equivalence is the same statement for a finite question list L covering all names; Invariant.faithful restates it with Fuse.
- `ChangeQuestion.Root.complete` (`Root.lean`): Assuming replay only from the start (for every word w, w w returns the observable future of the start): (u v a b) loops back to the start's observable future if and only if every observable, continuation-invariant pair predicate f (of any codomain) has f(u,v) iff f(a,b). Root.exact_iff then shows, under the same premise, that the pair classification loses nothing iff no common continuation merges two different futures iff replay holds after every prefix; Root.strict gives a fork machine where start-replay holds but everywhere-replay fails.
- `ChangeQuestion.Edges.criterion` (`Edges.lean`): Given an exact chart of observable futures (vertices with representative histories and edges, assumed to match observable equality exactly), replay after every history holds iff distinct vertices have distinct parity codes under every mask that passes the per-edge check p(r_t) xor e_i xor p(r_t') even. Edges.certificate: Linked u v iff all edge-checked masks agree on u and v. The chart is an input; the Python extractor that computes it is outside Lean.

*Where its own notes say more than the Lean or the computation supports.*

- The boxed Hidden Answer formula N_min = |H| (K binary) or 2mB (otherwise) is presented with a link to Cost.lean as 'Attainability and matching lower bounds', but Cost.lean proves which frames occur (set characterisation) and contains no cardinality statement; the count is a prose argument checked by verify.py only for three-name tables (64 closure counts).
- The README says the unbounded construction 'works even in an instrument that can never return'; this is true of the classification (Fuse/Linked) but the completeness direction (tests separate all futures) requires replay after every history, which the README does state separately.
- The README calls the main objects 'Persistent Difference', 'Unbounded Separation', 'Saturation' etc. theorems; several (Transition Certificate, Square Calibration) depend on inputs not checked in Lean: the exact chart for Edges is supplied, and the finite extractor extract.py is outside the kernel.
- The Fourth Question sharpness ('four is sharp') is proved as LocalLaw.blind: any predicate on the depth-three answer tree at one state that holds for all four-corner machines holds for every machine; it is a statement about a single local tree, not a global lower bound on testing replay.

*Replay.* 21 of 21 Lean files pass; 256 theorems in them.

### minimality-from-otherness

**What otherness forces us to keep (minimality from otherness)**

Codex thread `01a267af`; Dec 12 2026, 22:02 to 22:22 (files and zip); final packet of Codex thread 'Find the irreducible invariant' started Dec 11 18:39.

*Question.* Given only partial binary change records from a deterministic question-answer instrument (the nine three-name records of the preceding packets), which future identifications and how much internal memory are forced, and does a unique coarsest or smallest explanation exist?

*What it shows.* For deterministic machines whose only observable is the XOR change bit between consecutive answers, the folder proves in standalone Lean: (a) an exact criterion for when a set of proposed future identifications is realizable (no two joined histories carry opposite observed bits for the same next pair; with global immediate repetition, additionally no observed 1 on a repeated question), a parity-graph criterion for internal-state identifications, and that a single instrument realizing every individually possible merger exists exactly when the forced-distinction relation is cotransitive; (b) for the nine three-name records this fails (no_greatest), the four-state and five-state kernels are each maximal yet mutually incompatible, and the ladder family gives maximal, pairwise incompatible kernels of every size n+3 for n >= 3, so no unique minimal explanation exists; (c) sharp counts for the nine records: 4 internal states if internal states are minimized, at least 6 (attained) if futures are first reduced to three, at least 11 (attained) if immediate repetition is also imposed at every state; for a menu of q >= 4 names the counts are q+2 and q+3; one constant future can still force 4 states; (d) the canonical future-function predictor is the unique minimal exact predictor (a Myhill-Nerode style result) and an invisible counter shows complete evidence cannot bound physical memory; bounded data never forces any identity of distinct histories (Freedom, Finite, Horizon, Diagonal). It does NOT derive any of this from a bare otherness relation: the README itself says a symmetric irreflexive relation has no dynamics, cost or size bound, so the deterministic binary-answer instrument and the nine records are imposed inputs; the three-future frontier counts (2,304 laws, 18,432 cost calculations) are a Python enumeration, not Lean.

*What it assumes.*

- Model: deterministic machine (step : Q -> S -> S, answer : Q -> S -> Bool); the only observable is the XOR of consecutive answers inside a run ('change record'); two states have the same future if every continuation gives the same change bits (comparisons across the cut not counted).
- The nine records (ii gives 0; ijki gives 1,1,0 for every ordering of three distinct names) are model inputs taken from the preceding persistence package, not derived.
- Most counting results are for exactly three questions (Fin 3); Larger.lean extends to any question type with at least four distinct names (lower bounds q+2, and q+3 under at most three futures); global repetition is not imposed in Larger.
- The 6-state bound assumes at most three observable futures; the 11-state bound additionally assumes immediate repetition at every state, including unreachable ones.
- Maximality and incompatibility (Incompatible, Ladder, Maximal) are relative to 'Necessary' relations that extend the given kernel; redesigning the transitions can give smaller machines.
- Machines' state types are restricted to Type (universe 0) in the existence statements of Conflict and Cotransitivity.
- and 5 more, listed in `catalogue.json`.

*Main theorems.*

- `ChangeQuestion.Boundary.exists_iff` (`Cotransitivity.lean`): For any observation set E (a predicate on history, ordered question pair and bit) that some machine fits, there is one machine (state type in Type) fitting E whose future equality on histories is exactly 'some fitting machine makes u and v the same future' if and only if the forced-distinction relation Apart = not Can is cotransitive: Apart u w implies Apart u v or Apart v w for all histories u, v, w.
- `ChangeQuestion.Boundary.no_greatest` (`Cotransitivity.lean`): For the nine three-name records (ii gives 0; ijki gives changes 1,1,0 for distinct i,j,k on Fin 3) no such greatest common identification exists: the four-state rule merges the empty history with XX, a five-state split rule (also immediately repeatable) merges XX with X, yet every fitting machine separates the empty history from X (fork).
- `ChangeQuestion.Conflict.criterion` (`Conflict.lean`): For any question type Q, observations E and proposed history identifications H: some deterministic machine fits E and makes every H-pair the same future if and only if there is no clash, i.e. no pair in the equivalence-and-right-append closure of H with opposite observed bits for the same next pair (i,j). Conflict.repeatable adds: with immediate repetition required at every state, the extra condition is exactly that no observation records 1 on a repeated pair (i,i). Cotransitivity.finite_obstruction: every failure is witnessed by finitely many observations and identities.
- `ChangeQuestion.Incompatible.no_common (with maximal_four, maximal_five)` (`Incompatible.lean`): Call a relation on histories Necessary if it is an equivalence, right-congruent, never relates the empty history to a single question [i], and never relates [i] to [j,i] for i != j (consequences of the nine records). The kernels of the four-state rule and of the five-state absorbing rival are each maximal among Necessary relations (any Necessary relation extending one equals it), and no Necessary relation extends both.
- `ChangeQuestion.Maximal.antichain (with Maximal.exact_kernel, Ladder.repeats, Ladder.irreducible)` (`Maximal.lean`): For each n >= 3 the ladder machine on states 0..n plus two side states (n+3 reachable states, all distinct futures) fits the nine records, repeats immediately at every state, and its kernel is maximal among Necessary relations; for 3 <= m < n no Necessary relation extends both the m-ladder and the n-ladder kernels. Sizes 4 and 5 come from the four-state and five-state kernels above.

*Where its own notes say more than the Lean or the computation supports.*

- The folder name and title ('minimality from otherness', 'What otherness forces us to keep') suggest minimality is derived from otherness. Nothing is: the deterministic machine with binary answers, the XOR change observable, and the nine supplied records are imposed premises. The README's own second section concedes that a bare otherness relation has no dynamics, cost or size bound.
- 'Every integer size from four upward admits a repeatable solution in which no further pair can be identified': maximality in Lean is relative to the 'Necessary' conditions (equivalence, right congruence, root apart from first states, [i] apart from [j,i]) while keeping the existing kernel; the README does state this scope a few lines later, but the headline sentence alone reads as an absolute irreducibility statement.
- The Three-Future Frontier table (2,304 laws, least costs 6/8/10, repeatable 11/12/14) is a Python enumeration (verify.py) whose output is in check.log; only the sharp lower bounds 6 and 11 have Lean proofs. The README says this, but the 8, 10, 12 and 14 figures are not Lean results.
- The 'Canonical Future Theorem' and 'Answer Row Theorem' are presented as new theorems; they are the minimal-automaton (Myhill-Nerode / minimal coalgebra) construction applied to the change-bit observable.

*Replay.* 33 of 33 Lean files pass; 497 theorems in them.

Later version of: persistence-from-otherness (preceding packet in the same series; its 12 Lean files are copied into input/ and checked byte-for-byte with check.sh --workspace).

### otherness

**What otherness determines (rebuilt foundational essay of the light inquiry, with 11 Lean files and corrections)**

Codex thread `01a2677b`; Dec 11 2026, 19:54-20:15 CST (file times); packed into Obelisk-light-and-cell.zip and Obelisk-light-inquiry.zip at 20:15.

*Question.* Without assuming time, order or a physical mechanism, what does bare otherness (inequality on a set with no distinguished names) and a chosen family of equality comparisons force, and how many comparison tables can share one parity record?

*What it shows.* On any type with two distinct elements, a two-argument rule that is invariant under every renaming depends only on whether its arguments are equal, so there are exactly four Boolean pair rules; the folder labels them with Obelisk's names is/isNot/both/neither by a chosen bijection. With the same invariance, no strict orientation survives, and a total label-free 'the other' selector exists only on a two-element type. A finite family of pairwise equality comparisons can be specified independently exactly when it forms a forest, and a family of assignments on finitely many places supports every forest pattern exactly when it realizes every partition into at most two blocks. For the 3-by-3 table of row-versus-column mismatches, a record of the six row and column parities fixes the table when labels are binary, allows at most 10 tables for any label set (attained with three labels, all parities odd), and exactly 16 when the nine entries are free; a general linear-algebra count gives |K|^(dim ker(p∘d) − dim ker d) labels per record over a finite field. Nothing physical is derived: CORRECTIONS.md withdraws earlier claims (otherness originating in time, 'the last ontological thing is an interaction', 'one stored sign characterizes the boundary') and narrows 'symmetry breaking is information'; the energy bound k_B T ln M, the application to graph incidence matrices and the table counts 110/128/32 are prose or Python, not Lean.

*What it assumes.*

- Renaming invariance means invariance under all permutations of the carrier (Equiv.Perm A); for exhaustive_iff it means permutations preserving D. Classification results need two distinct elements.
- 'Otherness' is read as ordinary inequality (or as D with co-transitivity, then quotiented); symmetry and irreflexivity of D are assumed.
- Forest/independence results need a finite edge set and a label type with two distinct values; places and labels may be infinite. Admissible.lean needs finitely many places.
- The 3-by-3 results concern only the complete bipartite graph K3,3 with parity records; the sharp lower bound of 10 uses all-odd records and labels from Fin 3.
- Fibers.fiberCard needs V finite-dimensional, K finite and y attainable.
- Rules.lean, Exchanges.lean and Contrast.lean import ObeliskV6.Bridges.DistinctionGroup (Name, toG, onIs, onBoth) from the obelisk-v6 core; check.sh compiles against the chatgpt-intake worktree at bcc0082 (Lean 4.36.0), external to this folder.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `Otherness.pair_classification` (`Otherness.lean`): For any type A with two distinct elements a ≠ b and any output type B, a function f : A → A → B satisfies f(e x)(e y) = f x y for every permutation e of A if and only if there is a unique pair p : B × B with f x y = p.1 when x = y and p.2 when x ≠ y. Rules.exactly_four specialises this to B = Bool and states that each such rule is exactly one of the four imported Obelisk names (via the chosen labelling is = (1,0), isNot = (0,1), both = (1,1), neither = (0,0)); Rules.one_question says a non-constant one is equality or inequality.
- `Otherness.Rules.exhaustive_iff` (`Rules.lean`): For an irreflexive relation D on A: every Boolean pair test that is invariant under the permutations preserving D has the form 'if D x y then p.2 else p.1' for some p if and only if D x y ↔ x ≠ y for all x, y. (The essay's further claim that a non-inequality D yields at least eight invariant rules is not proved in Lean.)
- `Otherness.selector_rigid` (`Otherness.lean`): If s : A → A satisfies x ≠ s x for all x and commutes with every permutation of A, then s x = y for every y ≠ x, so A has at most two elements. Companions in the same file: no_direction (a permutation-invariant asymmetric relation is empty), matching_iff (for symmetric D, 'having a common D-neighbour' is equality iff every element has exactly one D-partner), two_iff (inequality gives a unique other iff A has exactly two elements), quotient_condition (for symmetric irreflexive D, 'not D' is an equivalence iff D is co-transitive).
- `Otherness.independent_iff_forest` (`Forest.lean`): For a finite edge type E, any vertex type V, a map g : E → V × V and a label type A with two distinct elements: every prescribed agree/disagree pattern on the edges is realized by some assignment V → A if and only if g is a forest, defined as: no edge's endpoints are joined by a finite walk avoiding that edge (this excludes loops and parallel edges). Two labels suffice; no edge count or rank formula is proved.
- `Otherness.free_iff_realizesBinary` (`Admissible.lean`): For a finite set of places V and an arbitrary family Ω of assignments V → A: Ω realizes every agree/disagree pattern on every finite forest over V if and only if, for every 2-colouring c : V → Bool, Ω contains an assignment whose equality pattern is exactly that of c.

*Where its own notes say more than the Lean or the computation supports.*

- Title and essay ('So the square is derived under stated conditions'): the Lean derives four renaming-invariant Boolean pair rules; their identification with Obelisk's is/isNot/both/neither is a chosen bijection (Rules.nameOf), not derived, and nothing about four physical states follows (the file comment itself says so).
- Essay section 2 states that a relation with an edge but a distinct unrelated pair yields at least three input kinds and at least eight invariant Boolean rules; Rules.exhaustive_iff proves only the 'iff inequality' statement, not the count of eight.
- Essay section 5 table (110 tables with three labels, 128 with four or more, 32 records, the 1/49/72/6 rectangle decomposition, maximum 1 with two labels as a count) rests on exact.py, not Lean; Lean proves uniqueness for binary labels, the upper bound 10 for legal grids, ten witnesses on three labels, and 16 for free entries.
- Essay section 6: 'Every attainable record has exactly 2^b generated labels' for incidence matrices and the dimension m − n + c are prose applications of the abstract Fibers.fiberCard; the incidence matrix is never constructed in Lean.
- and 4 more, listed in `catalogue.json`.

*Replay.* 11 of 11 Lean files pass; 74 theorems in them.

Later version of: light-inquiry (its original foundational argument; CORRECTIONS.md says this essay replaces it).

### persistence-from-otherness

**What does it cost to erase a difference? (Fifth State and companion theorems)**

Codex thread `01a267af`; Dec 12, 2026, files 21:11-21:26 (zip Obelisk-persistence-from-otherness.zip at 21:26).

*Question.* Can the persistence of observable distinctions be derived from otherness itself, or from the native Obelisk change records, without assuming it?

*What it shows.* Negative on the headline request: bare otherness does not force persistence. For a symmetric zero-diagonal relation with a perfect matching (at least two pairs) and the adoption update, distinguishable starts can be silently merged and every persistent observable comparison that vanishes on the diagonal is zero (Matching), and for every finite depth N there is a symmetric, immediately repeatable machine that reproduces the native three-name change records through N+1 questions yet has a reset word, so no finite battery of trials certifies persistence (Sharp.arbitrary_depth). Positive, for exactly three question names (Fin 3): any deterministic machine that reproduces the nine native records (ii gives 0, ijki gives 110) has at least four reachable states; any such machine in which two different observable futures can later merge, or whose persistent binary comparisons fail to separate futures, has at least five; and a five-state machine fitting the records with a word XXZX that sends every state to one state exists, so five suffice. Under the added hypothesis that every two-question state lands back in the first layer (true of any four-state realization), the native rule is forced up to a common answer flip, two observable bits separate all reachable states and their XOR is conserved under every common continuation (Layer.persistence); with exchange symmetry on an origin-plus-one-state-per-name space, a single 110 trial on XZYX forces exactly three names and that rule for any name type (Relative.four_questions). Not shown: that any physical or general system must be the smallest realization (the README states this is an added modeling choice), and persistence is never derived from otherness alone.

*What it assumes.*

- Deterministic machines only; each question emits one bit and updates state; only XOR changes between consecutive answers are observed, from repeated fresh starts at one fixed state.
- Fifth State bounds (at_least_four, at_least_five, incomplete) are for exactly three question names (Q = Fin 3) and require the nine native records as input (Data).
- Layer.persistence and Layer.binary_tests require the added hypothesis Filled (every two-question state is the origin or a one-question state); the README calls selecting the smallest realization an additional modeling choice and says it would be circular to infer every system selects it.
- Relative.four_questions / Charge.unoriented require the state space to be exactly origin plus one state per name and full transposition symmetry of update and answer rules.
- Matching counterexample requires a perfect matching with at least two pairs and the specific adopt-on-0 update.
- Residue.exchange requires a finite image (some common word leaves finitely many observable futures); Escape shows it fails without it.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `ChangeQuestion.Fifth.at_least_four` (`Fifth.lean`): Questions are Fin 3, state type S arbitrary. If machine M from start s satisfies Data (diff s i i = false for every i, and for distinct i,j,k the changes along ijki are 1,1,0), then the map sending 'origin' to s and each name i to the state after i is injective into reachable states: at least four reachable states.
- `ChangeQuestion.Fifth.at_least_five` (`Fifth.lean`): Same Fin 3 setting with Data M s. If Loss M s holds (some histories u, v have different observable futures but u++w and v++w have identical futures for some w), then some injective map from a five-element type into reachable states exists: at least five reachable states. Companion Fifth.incomplete gives the same conclusion when the persistent binary comparisons do not separate observable futures (not Cut.Separates M s).
- `ChangeQuestion.Fifth.both / Fifth.erased / Fifth.loss / Fifth.short` (`Fifth.lean`): Concrete check on Fin 3: the native four-state machine and a five-state rival both satisfy Data; the word [0,0,1,0] (XXZX) sends every one of the rival's five states to the same state; hence the rival has a Loss; and the two machines give identical change records on every word of length at most 3 from their starts (they first differ on XXZX). So five states suffice for a realization that erases every distinction.
- `ChangeQuestion.Layer.persistence` (`Layer.lean`): Arbitrary question type Q with three distinct names x,y,z and arbitrary state type. Assuming Data M s and the extra hypothesis Filled M s (every state reached by two questions i,j equals the origin or some one-question state), then: every name is x, y or z; the two-bit coordinate (change on xy, change on yz) separates reachable states exactly; the XOR of coordinates of two histories is unchanged by any common continuation; and applying any word twice returns to the same state. Layer.fourth (no Filled hypothesis): with a fourth distinct name, every crossing state s_ij is outside the first layer.
- `ChangeQuestion.Relative.four_questions` (`Relative.lean`): Arbitrary name type Q; machine on Option Q (origin plus one state per name) assumed Symmetric under every transposition of names. If one trial x,y,z,x from the origin gives changes 1,1,0 (Trace), then every name is x, y or z; the two-bit profile is injective; the XOR of profiles is invariant under common continuations; u++w++w returns to u; and observational sameness equals equality. Built on Charge.unoriented, which also forces the native Formula after normalizing by a common answer bit.

*Where its own notes say more than the Lean or the computation supports.*

- Folder name and request ('persistence from otherness') suggest a derivation; the Lean shows the opposite for bare otherness and derives persistence only from the nine native three-name records plus the Filled/minimality hypothesis or from added exchange symmetry. The README body itself says this plainly.
- README table row 'Smallest realization: exactly four, unique up to state names and a common answer flip': Lean proves the rule is forced under the Filled hypothesis (Layer.formula/persistence) and that the native four-state machine is Filled; the step 'a realization with exactly four reachable states is Filled' is argued in prose, and the count of two labeled minimal machines comes from verify.py, not a single Lean theorem.
- Four-Question Theorem table (64/16/6/1 and 48/12/4/0 candidates) and 'No single shorter word suffices': the candidate counts and the at-least-four-names row are Python enumeration; the Lean shorter-word result (Sharp.short_rival) covers only three names (Fin 3) and words of length at most 3.
- Fifth State lower bounds (four, five) are stated in the README as about 'the three-question Obelisk experiment'; in Lean they hold only for Q = Fin 3, not for larger name sets.
- and 1 more, listed in `catalogue.json`.

*Replay.* 20 of 20 Lean files pass; 303 theorems in them.

Earlier version of: minimality-from-otherness (its input/ holds identical copies of Fifth, Layer, Charge, Relative, Sharp; its check.sh compares against this folder). Later version of: invariant-of-replay (source of input/Return, Record, Triangle, Factor, Local, Cut, Persistence); return-from-otherness (source of input/Terms.lean).

### return-from-otherness

**When does otherness force a return? (Replay Theorem packet)**

Codex thread `01a267af`; Dec 12 2026, files written 19:55 to 20:17 (zip 20:17).

*Question.* Does a bare symmetric distinction (otherness) force a deterministic question-answer system to be able to return to its starting condition, and if not, which conditions stated only in adjacent disagreement bits do force return?

*What it shows.* For an arbitrary deterministic machine (any state and question types, Boolean answers), Lean proves that two laws on the adjacent disagreement bits, checked after every history from a start s, force observable return: (1) the outer change of the experiment i,j,i is the same after every history (Stable), and (2) the second changes satisfy the binary triangle identity C(i,j) xor C(j,k) = C(i,k) after every history (Coherent). Then w followed by w, or by w reversed, has the same future disagreement record as s (ChangeQuestion.Triangle.replay/restore/back); this is observable return only, not return of the exact internal state. Under the earlier premise that every finite experiment fits some start of a finite closed reference pool (with state-independent outer changes and binary second changes), Coherent alone is equivalent to observable return, to one common reference start fitting all experiments, and to replay by repeating each word (Fit.criterion; specialised to the four-charge v6 reference in Fit.exact_criterion). The answer to the motivating question is negative: two explicit machines show neither law can be dropped (Against.no_stability, Against.no_coherence), and a three-name symmetric table with a symmetry-respecting, answer-repeating rule loses its start permanently (Witness.sharp), so bare otherness does not force return; Witness.alternative shows any loss needs a third distinguishing name or a move that breaks the table's swap symmetry. Further side results (group-action order criteria, finite transitivity, unread clock, finite horizon, integer drift, neighbourhood inclusion, two-endpoint term rules) are mostly small constructions and standard-style reachability facts; nothing here derives return or persistence from otherness without added premises.

*What it assumes.*

- The Replay Theorem gives observable return only (same future adjacent-disagreement record), not exact return of the internal state; Clock.lean shows exact return cannot be inferred from such observations.
- Stable and Coherent are required after every history from the chosen start; no finite sample of histories establishes them.
- Fit.criterion / exact_criterion assume the per-experiment fit premise to a finite closed reference pool with state-independent outer changes and binary second changes; exact_criterion uses the v6 four-charge reference (Z2xZ2 with chiB pairing).
- Machines are deterministic with Boolean answers and known question order; no probabilities, quantum laws, physical reset or cost bounds are involved.
- Witness, Order, Rows, Finite results assume a symmetric comparison table with zero diagonal and, where stated, moves invariant under table symmetries (Covariant); Finite.lean additionally needs a finite state set.
- Deletion.restore needs a locality/consistency law on two-point sub-tables (Deletion.Stable), an extra restriction on what a rule may consult.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `ChangeQuestion.Triangle.replay (with Triangle.restore and Triangle.back)` (`Triangle.lean`): For any machine M : Machine Q S and start s, if Stable M s (outer change of i,j,i is the same after every history from s) and Coherent M s (second changes obey the binary triangle identity after every history from s), then for every finite word w, the state after w++w (and after w++reverse w) is observably equal to s: every continuation yields the same adjacent disagreement bits. back packages this as: every history has a continuation restoring the observable future. No finiteness, invertibility or reference machine is assumed; exact internal-state return is not claimed.
- `ChangeQuestion.Triangle.same` (`Triangle.lean`): Under the same two laws, two histories w and v from s with equal XOR-parity under every Boolean weighting of questions (i.e. equal question counts mod 2) lead to observably equal states.
- `ChangeQuestion.Fit.criterion` (`Fit.lean`): Let B be a reference machine with a finite list pool of states closed under every question, whose outer changes do not depend on the state and whose second changes are binary at every state. If every finite word w is fitted (equal adjacent disagreement bits) by some pool state, possibly different per word, then: Coherent M s iff observable return (Record.Back M s); observable return iff one pool state fits all words; observable return iff for every w, w++w is observably equal to s. Stability is derived automatically from the fit premise.
- `ChangeQuestion.Fit.exact_criterion` (`Fit.lean`): Specialisation of Fit.criterion to the native v6 reference: states are the four Z2xZ2 charges G, answers chiB(label q, p), update p -> p + label q, for any labelling of questions into G (X, Z, Y suffice; zero not required). Under 'every word fits some reference start', the triangle law, observable return, a single common start and replay are equivalent.
- `ChangeQuestion.Against.no_stability and ChangeQuestion.Against.no_coherence` (`Against.lean`): Two explicit counterexamples, both with immediately repeated answers. no_stability: the Boolean machine answer = step = q && s satisfies Coherent at true but not Stable, and has no observable return from true. no_coherence: a three-question machine on Option G whose fresh entry mimics the X reference on X-first words and the zero reference otherwise satisfies Stable and fits some native reference start on every word, but is not Coherent, has no observable return, and no single reference start fits all words.

*Where its own notes say more than the Lean or the computation supports.*

- The opening line says two laws 'force observable return'; this is correct but both laws are universally quantified over every history from the start (infinitely many tests in general), so they are not finitely checkable, as the README itself concedes later.
- 'Under the previous Obelisk premise ... just one of those laws remains to be checked. It is both necessary and sufficient' holds only with the added premise that every word fits some state of a finite, question-closed reference pool whose outer changes are state-independent and whose second changes are binary (Fit.criterion), e.g. the four-charge v6 reference; it is not a statement about otherness alone.
- Section headings name about eighteen separate 'Theorems'; several (Unread Clock, Finite Horizon, Ordered Drift, Silent State, One-Question Return) are short constructions of specific counterexample machines or direct consequences of strong premises (e.g. full renaming closure), not independent foundational results. The naming follows a broadcast instruction to give every result a headline name.
- The Two-Endpoint Return and Question Access results assume the questions are the state names themselves and that the old state's name can be asked; return there is restoration by supplying the old name, which is close to assuming it.

*Replay.* 23 of 23 Lean files pass; 241 theorems in them.

### shared-probe

**Can otherness force a shared probe?**

Codex thread `01a267ee`; Dec 12, 2026, 19:11-19:22 (file times; zip Obelisk-shared-probe.zip at 19:22).

*Question.* Does a Boolean otherness (disagreement) relation, by itself or together with disagreement data from different questions, force two answers to come from the same probe, and if not, how many matched probe pairs can such data force?

*What it shows.* Mostly a negative result about joint access, plus exact counting bounds on the four-label native charge cell. The comparison table does not determine whether two ports can ever use a shared probe: with the table fixed, one admissible pairing rule allows a shared probe on every trial and another on none (Access.independent); the condition 'C(x,x)=0 for the derived test' is logically equivalent to identical probe profiles, so assuming it is circular (Access.diagonal_iff). For exact recovery of a missing comparison from an arbitrary pattern of observed comparisons (correct on every assignment of hidden values), the target is recoverable iff the two positions are linked by a chain of observed pairs and the relation is a binary XOR cut (Paths.classification). On the native pairing chiB on Z2xZ2 with one fixed table of probe pairs used at every setting, disagreement data from different questions force a fraction F of matched pairs with F >= |1-2r| in the four-setting shift experiment (Shift.shift_bounds, sharp), and the exact minimum number of matches given all twelve off-diagonal counts is (max_t H_t - 6N)/2 (Forced.sharp, forced_iff); the three active equal-question settings are necessary and sufficient to pin down the match count exactly (Rate.menu_iff). Not shown: that the matched label pairs are the same physical token, any mechanism supplying paired trials, or anything once the source may depend on the setting (Selection.selected gives zero-match replacements with identical histograms at a right setting).

*What it assumes.*

- All quantitative results (Charge, Shift, Rate, Forced, Selection, Uniform, Schedule, Example) are for the single four-label native charge cell G = Z2xZ2 with the pairing chiB (true exactly on distinct nonzero labels); nothing is proved for larger cells.
- The bounds assume one fixed table (multiset) of probe pairs used at every setting (no setting dependence of the source). Selection.selected shows that if the right probe may depend on the right question, zero matches reproduce all histograms at that setting.
- 'Matched' means equal probe labels in the table; the study explicitly does not establish that the two answers came from the same physical token or supply the paired trials.
- Paths.classification requires exact recovery on every assignment of hidden values, known incidence, D symmetric, irreflexive and with an edge, and the target pair absent from the observations.
- Translate.lean and AnchorBit.lean work in Response.Algebra (completed comparison spaces) whose join law is assumed as a field; input/Terms.lean and input/Identity.lean include the common-argument evaluation law as an assumption (the README calls them conditional mathematics, not evidence of physical reuse).
- Native mode imports ObeliskV6.Bridges.RefinementTable from the main build at b52ee00; portable mode substitutes eight copied definitions in input/Native.lean.
- and 1 more, listed in `catalogue.json`.

*Main theorems.*

- `SharedProbe.independent` (`Access.lean`): For any type A and Boolean relation D with D(a,a)=false for all a, an edge D a b = true, and separated profiles (two probes with identical columns are equal), there exist two pairing relations S, T on A, both total in each coordinate and both invariant under every injective renaming, such that S permits a pair of probes with identical profiles and T permits none. So the table D does not decide whether a shared probe is available.
- `SharedProbe.diagonal_iff` (`Access.lean`): For any D and probes p, q, the derived test cross D p q x y = D(x,p) xor D(y,q) has an all-false diagonal iff D(x,p) = D(x,q) for every x (identical probe profiles). Companion reciprocity: symmetry of the derived test holds iff the two probe columns are identical or complementary everywhere.
- `SharedProbe.Paths.classification` (`Paths.lean`): Let D be symmetric, irreflexive, with at least one true edge; let g : E -> V x V be any set of observed position pairs and s != t positions whose pair is not observed. Then the bit D(v s, v t) can be decoded from the observed bits for every assignment v : V -> A iff s and t are linked by a chain of observed pairs and there is c : A -> Bool with D x y = c x xor c y for all x, y.
- `SharedProbe.Ports.classification` (`Ports.lean`): If D is irreflexive, symmetric, has an edge, and D x y = f (L x) (R y) for one-bit encoders L, R and any decoder f : Bool -> Bool -> Bool, then for some bit k: R x = L x xor k for all x, f u v = u xor v xor k, L and R induce the same partition, and D x y = L x xor L y.
- `SharedProbe.Charge.shift_bounds` (`Shift.lean`): On the four-label native cell G = Z2xZ2 with pairing chiB, for any shift d and any finite list w of probe pairs (p,q) (the same list used at all four settings x, x+d), the number of disagreements hits d w over the four settings satisfies 2|w| <= hits + 2*matched w and hits <= 2|w| + 2*matched w, i.e. matched fraction F >= |1 - 2r|. shift_forces: if hits != 2|w| some pair is matched; sharp_shift: both extremes are attained for every m, n when d != 0.

*Where its own notes say more than the Lean or the computation supports.*

- Mild: README says the shift bound F >= |1-2r| 'is sharp as a probability bound'; Lean proves integer count bounds and integer extremal tables (shift_bounds, sharp_shift); the probability reading is by scaling and is not stated in Lean.
- Mild: README says every nonempty constant-baseline schedule 'includes at least four settings and uses the neutral question'; Lean proves weights depend only on x+y with zero baseline (schedule_rigidity) and that zero neutral weights force all weights zero (silent_required); the 'at least four settings' count is an unstated corollary. Schedule.lean also allows negative integer weights, more general than the README's nonnegative sampling counts.
- The README's links to input/Terms.lean, input/Identity.lean and the completed algebra in Translate.lean/AnchorBit.lean are conditional results (the join law B.law is a structure field); the README says so, but the Translate and AnchorBit results are not consequences of the bare relation.

*Replay.* 22 of 22 Lean files pass; 146 theorems in them.

Earlier version of: Otherness-Discoveries-2006 (its input/Shared/ holds byte-identical copies of Access, Paths, Forced, Shift, Rate, Ports, Rigidity).

## Gravity: attempts and countermodels

### charge-removal

**Must the surviving charges keep their state? (Charge Removal: Local Discard, Outlet, Balanced Reversal, Half-Distance, Separate Charge, Rotated Release)**

Codex thread `01a26737`, `01a26848`; Dec 12, 2026, files written 20:50 to 20:55 (zip 20:54).

*Question.* When one bank of an opposite-charge pair code |s>_P|-s>_Q is removed by a physical device that is calibrated on definite words, must the surviving bank be left in its true quantum marginal, and what is the least needed to make the local source tensor of the gravity-packet model independent of route coherences?

*What it shows.* Lean proves the finite combinatorics and matrix algebra behind the prose: (a) the report (signed charge sum, all XOR comparisons with a reference bit) of a sign word collides only for a word and its total reversal when the charge is zero, is injective for an odd number of legs, and already fails at two legs; (b) a Schur (entrywise) product by an overlap kernel with unit diagonal returns the diagonal of every array iff all off-diagonal overlaps vanish, and one test array with all entries nonzero suffices; (c) tracing out an outlet whose nonzero amplitudes always read a function f of the input deletes all matrix entries between inputs with different f; (d) a product of per-leg kernels that vanish at a differing leg gives the diagonal; (e) an abstract tensor-valued response J satisfying the packet-model 'walls' constraints in two distinct velocity directions (one supplied directly, one via an involutive covariant half-turn) satisfies J(a) = J(diagonal of a). The negative result is that calibration plus charge conservation does not force the true marginal: for even n a joint (non-local) device can leave balanced reversal pairs coherent, with an explicit two-pair channel (checked exactly in SymPy) whose worst-case trace-distance error is 1/2. Not shown in Lean: the isometry reduction to the Schur form, the Local Discard Theorem (standard no-signalling fact, prose only), the Half-Distance formula (written proof; only the n=2 value checked in Python), the count C(n,n/2)/2 of ambiguous classes (Python, n<=10 only), the final source formula J = J(vacuum) + kappa n [P(p)+P(q)], and any law of motion, coupling value or physical realization of the contacts.

*What it assumes.*

- Finite-dimensional tensor-product quantum mechanics; survivors use orthogonal sign states with no extra internal degrees of freedom.
- Calibration: each definite input word must leave the correct pure surviving word.
- Balanced Reversal assumes sharp additive charge conservation with fixed initial apparatus charge and that the outlet retains every internal comparison s_1 s_i; this retention is an added physical condition.
- Separate Charge Theorem assumes leg-by-leg removal with fresh sharp-charge apparatus at each step and that released systems never interact with survivors again (no side channel back).
- Rotated Release assumes the three regular tangent contacts of the gravity-fusion packet model are physically available (encoded as 'walls' hypotheses), the specific equal-energy beams p=(1,1/2,0,0), q=(1,0,1/2,0), a proper half-turn U exchanging p and q under which the response is covariant, and an involutive action on route densities commuting with single-leg dephasing.
- The final source formula additionally assumes the common gain from the earlier Half-Turn Theorem and that the response to diagonal mixtures is their mean.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `Removal.collision` (`Outlet.lean`): For any finite index type I, reference index r and sign words s,t : I -> Bool (true read as -1, false as +1), report r s = report r t, where report = (signed charge sum, XOR of each bit with bit r), holds iff t = s, or t is the bitwise flip of s and the charge of s is zero.
- `Removal.oddReport / Removal.oddAnchor` (`Outlet.lean`): oddReport: if the number of legs |I| is odd, report r is injective. oddAnchor: for any finite subset S of odd size, the pair (signed sum over S, comparisons with bit r) is injective on words.
- `Removal.minimalFailure` (`Outlet.lean`): With two legs (I = Bool) there are distinct words s = id and t = flip id with the same report; the smallest even case already collides.
- `Removal.outletCriterion (with Removal.oneTest)` (`Elementary.lean`): For a complex kernel G on a type S with G s s = 1 for all s, the entrywise product G*a equals the diagonal part of a for every array a iff G s t = 0 for all s != t. oneTest: if one array a has every entry nonzero, G*a = diag(a) for that a already implies it for all arrays. This is the matrix-algebra core of the Outlet Theorem; the reduction from a calibrated isometry to this Schur form is prose.
- `Removal.exported` (`Elementary.lean`): For amplitudes V y e s (survivor y, outlet e, input s; no product form assumed), if every nonzero amplitude has readout e = f s, then the survivor array sum_{s,t,e} V y e s a s t conj(V z e t) is unchanged when a is replaced by a with all entries between inputs of different f-value set to zero.

*Where its own notes say more than the Lean or the computation supports.*

- The opening answer ('Yes, for a deterministic operation confined to the group being removed') rests on the Local Discard Theorem, which is a standard no-signalling/partial-trace fact given only as a written proof; no Lean module states it.
- The Outlet Theorem's four-way equivalence for a collective device is only partly in Lean: outletCriterion/oneTest prove the entrywise Schur criterion on abstract complex arrays; the calibration-forces-product-vector step, the channel formula and the equivalence with perfect readability (item 3) and the 2^n outlet dimension bound are prose.
- The Half-Distance Theorem (worst-case trace distance = max|c_s|/2) has no Lean proof; verify.py checks only the two-pair value 1/2. The audit in theorem-audit-2026-12-12/Gravity.md extends it to diamond distance, also in prose.
- The claim that even n leaves C(n,n/2)/2 ambiguous classes is checked by exhaustive Python enumeration only for n <= 10; odd-subset injectivity is checked in Python only for n <= 7 (the Lean oddAnchor covers all finite cases).
- and 2 more, listed in `catalogue.json`.

*Replay.* 16 of 16 Lean files pass; 88 theorems in them.

### gravity-cells

**Can a table remember gravity? (Obelisk v6, conditional recovery experiment, 11 Dec 2026)**

Codex thread `01a26755`; Dec 11 2026, about 19:42-19:59 CST (files 19:45-19:59; zip 19:59).

*Question.* If a table of ordered label pairs is updated by a proposed positive, additive, row-shared write rule built from the Obelisk port algebra, does the stored record reproduce the spherical (Vaidya/Schwarzschild) gravitational response without the target being put into the update?

*What it shows.* Lean (82 declarations, standard axioms only, per the folder's own logs) proves an abstract conditional theorem: on any real inner-product space, if a family of linear responses on a Lorentz cone is invariant under order-preserving insertion of labels, each one-event map preserves the cone, two identical writes add exactly, the full-table mean of the trace at the identity fades as n grows, some response is nonzero, and the step adds the response at every address and then equalizes each row while conserving its sum, then only diagonal (coincident) addresses respond, the response is a positive multiple of one null direction, and after k events on n labels every entry's quadratic form shifts by beta*(k/n)*(component)^2. Separate Lean files show that on an Obelisk meridian the swap-fixed pairs are exactly the n lateral-interface pairs among n^2, and that over the rationals the only cone-preserving change of the upper diagonal entry that fixes the upper projector is the one-way shear a -> a + beta*b with beta >= 0, which equals the average of the modular generator Tm and its inverse. The passage from this quadratic shift to a spacetime metric f = 1 - 2G*E/r (area per address giving r = hn, packet energy calibration, wave-equation reading, smooth limit) is outside Lean; SymPy checks the Einstein tensor of the resulting Vaidya form, and an exact-rational finite test designed with the Schwarzschild answer known gives a tide ratio 8.000977 between radii 4 and 8 (target 8). Not shown: that the original Obelisk predicates force this extension (the README says they do not), any physical time evolution, a common coupling for different probes or matter, more than one incoming direction (two directions generally do not commute), gravitational waves, or the dimension four except under the chosen area-per-address rule; the later signed-memory extension reproduces a charged (Reissner-Nordstrom-type) profile but also yields negative ingoing energy density for 2M < r < 4M.

*What it assumes.*

- The update rule (average of the congruences by I+N and I-N at lateral pairs, row sharing, storage, no writes on quiet ticks) is an added extension; the README states the original Obelisk setpoint and port predicates do not force it.
- Abstract Lean theorem hypotheses: naturality under order-preserving insertion of labels; each one-event map preserves the Lorentz cone; exact two-write additivity (forces D^2 = 0); attenuation of the full-square mean trace as n grows; some nonzero response; a Balanced step (row equalization plus sum conservation) and a uniform starting table.
- Sampling choice: the full ordered n x n square with equal weights. Sampling only the triangle i <= j gives 2D/(n+1) instead of D/n (selection.md).
- Physical calibration is outside Lean: area 4*pi*h^2 per address so r = hn, packet energy epsilon_h, common radial orientation of the selected direction, reading the matrices as wave-equation coefficients, a smooth continuum limit, and synchronized mixing completing before the next event.
- The finite simulation (score.py) is a designed reconstruction test with the classical answer known; protocol.md says it 'is not a blinded physical prediction'. The protocol was frozen (protocol.md 19:47, digest in protocol.sha256) only about a minute (rundown says 44 s) before readings.json was generated.
- Exact checks cover grid spacings h = 1, 1/2, ..., 1/16 at radii 4 and 8 only; finite thresholds are engineering tolerances.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `GravityJoin.common_null_update` (`Join.lean`): For a real inner-product space E and a rule D giving, for each n and ordered pair (i,j) in Fin n, a real-linear map on R x E: assume D is invariant under strictly increasing embeddings (Natural), each one-event map x -> x + D x preserves the cone ||x.2|| <= x.1, two identical writes add exactly, the mean over the n x n table of 2*(D(1,0)).1 tends to 0, and some D n i j is nonzero. Then there are a unit vector s and beta > 0 (beta = trace at identity of D 1 0 0) such that for every n > 0, every step satisfying Balanced (output constant along rows and row sum equal to the row sum of z + D applied at every address), every k and every uniform start a, each entry after k steps equals a + (beta/2 * k/n * (a.1 - <s,a.2>)) * (1,s), and its quadratic t^2 - ||x||^2 increases by beta*(k/n)*(a.1 - <s,a.2>)^2. The row-sharing mixer is a hypothesis (Balanced), not derived.
- `GravityJoin.advanced_characteristic` (`Join.lean`): Same hypotheses as common_null_update. In the coordinates (v, (v+r)s + x) with x orthogonal to s, minus the quadratic form after k balanced steps from a uniform start equals 2vr + (1 - beta*k/n) r^2 + ||x||^2, for every n > 0, k, v, r. This is an algebraic identity on the abstract cone; reading it as an inverse metric with r as areal radius is not in Lean.
- `GravityJoin.step_forced` (`Join.lean`): Under naturality, whole-event cone preservation, exact two-write addition and vanishing trace mean, for n > 0 any step satisfying Balanced equals tick (D 1 0 0): write D 1 0 0 on the diagonal, then replace each row by its average. Uniqueness is relative to the Balanced condition.
- `GravityAttenuation.positive_response_selected` (`Attenuation.lean`): If a rule of linear maps on R x E is natural under strictly increasing embeddings, every D n i j is cone-positive, and the full n x n mean of the trace at identity tends to 0, then D n i j = D 1 0 0 when i = j and 0 otherwise, for every n, i, j. Depends on sampling the full ordered square with equal weights.
- `GravitySelection.selected` (`Selection.lean`): A nonzero cone-positive real-linear map D on R x E with D(D a) = 0 for all a has a unit vector s with 0 < (D(1,0)).1, D(1,0) = (D(1,0)).1 * (1,s), and D a = (a.1 - <s,a.2>) * D(1,0) for all a: one selected null output direction.

*Where its own notes say more than the Lean or the computation supports.*

- README item 1 says Lean verifies that 'only coincident labels can respond. Those are precisely the lateral boundary positions.' The combined theorem in Join.lean proves the diagonal selection on an abstract table; the identification with Obelisk lateral-boundary positions is a separate theorem in Incidence.lean that Join.lean does not import or combine with.
- README says 'neither the inverse power nor the direction had to be specified in the abstract theorem.' The 1/n comes from the Balanced hypothesis (row equalization over n addresses with a sum-conserving mixer) and the full-square uniform sampling; the 1/r form then comes from the chosen calibration r = hn (area per ordered pair), which is outside Lean.
- The 'conditional uniqueness theorem' (step_forced) is uniqueness only among steps already assumed Balanced, i.e. that add the response at every address and then equalize each row conserving its sum; the row-sharing is an input, not a conclusion.
- The thread's final message (per the rundown report codex-08) says 'The Schwarzschild gravitational factor emerges from the counting law' and 'All 82 Lean results passed verification'; the 82 Lean results contain no metric, curvature or Einstein equation. The Schwarzschild/Vaidya reading is a SymPy check plus a physical interpretation, and the 8.000977 tide ratio is a designed reconstruction with the target known, not a prediction.
- and 1 more, listed in `catalogue.json`.

*Replay.* 7 of 7 Lean files pass; 82 theorems in them.

### gravity-collisions

**What does one packet weigh? (Obelisk Gravity 02, 11 December 2026)**

Codex thread `01a26729`; Dec 11 2026, 20:02-20:18 (file times); zip 20:18.

*Question.* In a proposed exchange-clock extension of Obelisk, can a unit mark read a packet's energy, must all matter channels couple with one common strength, and does refining the clock and ruler keep a finite gravitational coupling?

*What it shows.* In a chosen two-port model built on the v6 port matrices, a sign-averaged probe reads the energy of a proposed additive exchange clock (H = eps0 * sum of odd projectors, eps0 = pi*hbar/tau) without being given an energy label; the exchange endpoint alone does not fix that energy (a 3pi winding has the same swap), and eight sign patterns are the minimum support for the needed moments (paper proof plus exact minors). With four hand-built collision channels of total four-momentum (50,30,0,0), counting one write per packet fails momentum balance while one fresh write per energy unit passes; Collision.lean proves only the last algebraic step: if a weighted collision four-vector vanishes for all positive occupations, the six per-beam slope functions are one constant (zero allowed), while the tensor/differential argument that reduces a general nonlinear weak-field response to that step, the curved-spacetime extension to G+Lambda g = cT, and the memory-formula predictions are paper arguments under stated hypotheses. Equality of couplings across different readers needs an added reciprocity (zero net two-body force) hypothesis. Negative result: under the clock's own calibration G* = h*tau/(2*pi*hbar), and with tau = h the coupling scales as h^2 and tends to zero under refinement; no mechanism fixing c, the length scale, or the momenta/collision rates was found, and physical gravity is not recovered.

*What it assumes.*

- Everything runs in a proposed extension of Obelisk: the additive exchange clock H = eps0 * sum_j P_j with eps0 = pi*hbar/tau is a chosen prescription; no observation or prior microscopic law selects it, and an alternative winding (3pi) with the same endpoint gives a different energy that the probe cannot see.
- The probe gain equals tr(rho H)/eps0 only with centred, pairwise-uncorrelated signs and the assumption that the clock and probe use the same exchanges with the same multiplicities; the averaged coefficient map need not be a trace-preserving quantum channel.
- The collision channels A, B, C, D, their four-momenta (total (50,30,0,0)), the mass of C and the collision rates are supplied inputs; the flags do not produce them, and the reversible flag realization needs an extra eligibility rule to avoid a momentum defect on stray excitations.
- Collision.lean proves only the final algebraic step for the three fixed beam pairs with nonzero rates p, q; the reduction of an arbitrary C^2 nonlinear trace-free local response to that step (Bianchi identity, tensor rank arguments) is a paper proof in a flat-background weak-field model; it fails for disconnected exchange, for coplanar momenta (exception verified), and for responses depending on derivatives, nonlocal terms or history.
- The curved-spacetime result G + Lambda g = cT (section 5) is a conditional compatibility statement under a separable integral response class, binary reversible collisions, Juttner-type equilibria in the admissible set and a connected species graph; it is a paper argument, constructs no spacetime solution, and never fixes a nonzero c.
- Equal coupling across readers needs an added hypothesis of reciprocal two-body forces in a slow conservative limit; the cell dynamics do not supply it.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `Collision.universal` (`Collision.lean`): For real rate constants p, q both nonzero and arbitrary functions a,b,c,d,e,f : R -> R: if for all positive x,y,u,v,z,w the weighted vector p(xy-uv)(A(a x,b y) - B(c u,d v)) + q(zw-uv)(C(e z,f w) - B(c u,d v)) is zero (A,B,C are the three fixed beam pairs with momenta (40,40,0,0)/(10,-10,0,0), (25,15,+-20,0), (25,15,0,+-12)), then there is one real k with all six functions equal to k at every positive argument. k = 0 is allowed. Only this finite algebraic step is in Lean.
- `Collision.calibrated` (`Collision.lean`): Same hypotheses as universal plus a(1) = 1: then all six functions equal 1 on all positive arguments.
- `Readers.all_readers` (`Readers.lean`): For a family of readers indexed by R, each satisfying the Collision compatibility hypothesis, every reader reachable from a root by a chain of edges, root anchored a_root(1) = 1, nonzero masses m_i, and a reciprocity hypothesis m_i(a_i(1) m_j) - m_j(a_j(1) m_i) = 0 on every edge: all six slope functions of every reader equal 1 on positive arguments. The reciprocity condition is assumed, not derived.
- `Readers.no_net_force` (`Readers.lean`): For real m, n nonzero, m(a n) - n(b m) = 0 implies a = b.
- `RecordUnits.measured_independent` (`Micro.lean`): Using the v6 port matrices (upstream/Port.lean, which imports ObeliskV6 modules), k repeated sign-averaged unit glides applied to the lower-port input H(0,1,0,0) give determinant k, for every natural k.

*Where its own notes say more than the Lean or the computation supports.*

- Summary-table row 'Can six different nonlinear matter responses survive collisions? Only one constant survives' reads as a proved result; Lean proves only the final linear-algebra step for three fixed beam pairs, and the differential reduction from a general nonlinear response is a paper argument (the README body says so, the table does not).
- 'Can a unit mark sense energy? Yes ... The two operators agree on all states' holds only for the chosen additive clock and centred uncorrelated signs; the probe reads the endpoint swap, so a different winding with the same endpoint would be misread.
- Section heading 'Why eight patterns are enough and seven fail' and the line 'Meter.lean checks ... scalar bounds' could suggest a formal minimum-support proof; the Lean lemmas (bin_requires_two: 36p <= 6 implies p < 1/4; cutoff: an inequality rearrangement) are trivial scalar steps.
- The earlier ledger summary 'G* = h*tau/(2*pi*hbar) -> 0' is a conditional scaling consequence under tau = h, not a Lean theorem; Meter.cutoff only rearranges an inequality.

*Replay.* 5 of 5 Lean files pass; 41 theorems in them.

### gravity-five-circles

**The Five-Circle Theorem (four midpoint observers, five rest-plane scans, conditional local Einstein equation)**

2026-12-12 19:30-19:41 (file times; release zip 19:41).

*Question.* Can a bounded-speed, finite set of observer comparisons (four midpoint velocities, five rest-plane circles) replace the unbounded boosts of the preceding gravity-identity study, so that the comparison postulate 'equal energy-density differences give equal volume-deficit responses' still characterizes G + Lambda g = kappa T?

*What it shows.* In Lean, for symmetric forms written as 10 real components in a fixed basis of four timelike observers, five hand-entered linear 'circle' coefficient pairs (ABC, ABD, BAC, CAD, DAB) determine a form up to a multiple of the metric: the geometry coefficients equal k times the energy coefficients on all five circles iff H = k*T + c*(-g) in that basis, with one k for all events but c allowed to vary per event (tetrahedron, fiveCircles). Three detector models are proved equivalent to that proportionality: ideal accumulated hard thresholds at every integer n (batchLaw/fiveCircles), any common response r that is continuous at 0 and separates t from -t (localSensitivity), and the clipped uniform-threshold rate min(1,max(0,(1+t)/2)) (boundedDetector). The step from this algebra to G + Lambda g = kappa T (small-ball identity D(u)=G(u,u), Bianchi identity plus stress conservation making the per-event constant a single Lambda) and the bounded-speed claim (pair speeds below 0.965c) are written arguments, not Lean; minimality of 'four midpoints, five circles' is a written argument plus a SymPy rank enumeration restricted to the 12 directed edge measurements of this tetrahedral design. Not shown: the comparison postulate itself, any value or sign of kappa or Lambda, any derivation of gravity from Obelisk charges; the 'Discordance Theorem' is only an exact binomial power calculation (316 disagreements, size 0.0488, power 0.9515) for one constructed alternative, not an observation.

*What it assumes.*

- Everything is conditional on the comparison (recovery) postulate: equal energy-density differences must give equal geometric responses across all trials and events. The result is a characterization (postulate iff field equation form), not a derivation; the postulate is independent physical input.
- Assumes a connected smooth 4-dimensional Lorentzian spacetime with Levi-Civita connection and a symmetric covariantly conserved stress tensor; these enter only in prose.
- The Lean conclusion allows the metric coefficient c to vary per event; constancy (a single Lambda) is a written argument via contracted Bianchi identity and conservation.
- kappa and Lambda are not determined; zero or negative coupling is not excluded by the proof.
- Accumulation version needs ideal signed means for every integer n (unbounded accumulation before thresholding); a fixed bounded set of counts can hide a small response.
- Sensitivity version needs a common detector curve continuous at zero with r(t) != r(-t) for t != 0; a discontinuous sign detector fails. The Lean r is real-valued; the [0,1] range of a yes-rate is extra.
- and 6 more, listed in `catalogue.json`.

*Main theorems.*

- `GravityIdentity.Five.fiveCircles` (`Five.lean`): For any event type E and families T H : E -> Form (10 real components in the tetrahedral observer basis): 'batches' holds for the five-circle coefficients (for every natural n there is one predicate F such that at every event, every circle and every unit setting (x,y), F(n * energy gap) iff 1 <= n * geometric gap) iff there is a single real k such that for each event e there is a real c with H e = drift (scale k (T e)) c, i.e. H = kT plus c times minus the metric in that basis. c may differ between events; constancy of c (the cosmological constant) is not in Lean.
- `GravityIdentity.Five.tetrahedron` (`Five.lean`): Pointwise linear algebra: for forms u v and real k, both coefficients of u equal k times those of v on all five circles ABC, ABD, BAC, CAD, DAB iff u = drift (scale k v) c for some c. The circle coefficients are hand-entered linear expressions (e.g. tx - 5 tt); their identification with Lorentzian rest-plane scans is checked by SymPy in verify.py, not Lean.
- `GravityIdentity.Five.localSensitivity` (`Sensitivity.lean`): For any r : R -> R that is continuous at 0 and satisfies r t = r(-t) -> t = 0 (no monotonicity or differentiability), existence of one function f with f(energy linear form) = r(geometric linear form) for every event, every one of the five circles and every unit setting is equivalent to the same conclusion as fiveCircles (one k; per-event c).
- `GravityIdentity.Five.boundedDetector` (`Dither.lean`): With rate x = min 1 (max 0 ((1+x)/2)) (the CDF of a uniform threshold on [-1,1]; the probability reading is external to Lean), existence of one f with f(energy linear form) = rate(geometric linear form) on all five circles at all events is equivalent to the fiveCircles conclusion.
- `GravityIdentity.Five.batchLaw` (`Five.lean`): Abstract version over any index type J and coefficient functions p q a b : J -> R: batches p q a b (for each n one common threshold decoder of the n-scaled energy gap reproduces the n-scaled hard bits on every index) iff there is one k with a j = k p j and b j = k q j for all j.

*Where its own notes say more than the Lean or the computation supports.*

- Headline 'four midpoint velocities and five rest-plane scans suffice to test the full local Einstein equation': Lean proves only that the five-circle coefficients fix a 10-component form up to a per-event multiple of the metric (with a common k). The small-ball identity D(u)=G(u,u), the Bianchi/conservation step making the metric coefficient a single constant Lambda, and the identification with G + Lambda g = kappa T are prose.
- 'These counts are sharp': the lower bounds (four circles leave a nonmetric ambiguity; fewer than four midpoints leave l tensor l invisible) are written arguments. verify.py checks rank only within this tetrahedral design's 12 directed edge measurements and its 792 five-of-twelve plane selections, not over all possible scans.
- 'All observers can stay below a fixed speed' (pair speeds below 0.965c): the Lean five-circle theorems do not model velocities or speeds at all; the bound is a written calculation. verify.py checks the tetrad, Gram matrix and orthonormal planes, not the speed bound.
- The README says T in Lean is 'the physical stress expressed in the tetrahedral basis'; in Lean, Form is ten arbitrary reals and the circle coefficients are hand-entered linear formulas, so the Lorentzian meaning rests on the SymPy check and prose.
- and 2 more, listed in `catalogue.json`.

*Replay.* 10 of 10 Lean files pass; 122 theorems in them.

Later version of: ~/Developer/obelisk-v6-wt/gravity-identity (preceding study: same Threshold.lean and Decoder.lean byte-for-byte; unbounded-boost version of the postulate-iff-field-equation result).

### gravity-fusion

**When does a geometric distinction require an energy distinction? (Gravity Fusion: equal-energy counterexample and conditional linear response from contact and fusion hypotheses)**

Codex thread `01a26729`; Dec 12, 2026, about 20:01-20:12 CST (file times; zip at 20:12).

*Question.* Does the charge/otherness starting information force the physical recovery postulate (a geometric volume-deficit answer is a fixed function of an energy answer), and if not, which explicit contact and fusion hypotheses would force the local Einstein response to be H(w) = H(0) + kappa * sum of packet stresses?

*What it shows.* Negative part: two explicit observer pairs (the ABC and CAD planes of the tetrahedral setting) have identical energy contrast 30*rho/sqrt(66) but geometric contrasts 0 and 165/(4*sqrt(66)), so no function of the energy contrast gives the threshold bit 'geometric contrast >= 1' for both; a second version compares flat (K=0) with curved (K=1) at equal energy data. Lean checks only this real arithmetic; that the numbers come from a product spacetime (flat 2D times a round 2-sphere of radius R) with covariantly constant positive dust, G = diag(1,-1,0,0)/R^2, is checked by SymPy in verify.py, and that charge labels can be attached unchanged is prose. Positive part (conditional): in an abstract algebra of a response H on finite multisets of packet labels, if every single insertion satisfies three tangent 'wall' equations (zero normal jump), fusion channels with distinct velocities exist along a connected graph in vacuum, and a partner channel exists in every background consisting only of parallel packets, then H(w) = H(0) + kappa * sum p p^T/p^0 for one real kappa, so any detector of the geometric gap is a function of kappa times the energy gap whenever the vacuum response has zero gap. Not shown: that such junctions, fusion reactions or the response H exist physically; the junction law n_mu[G^{mu nu}] = 0 itself is not formalized (it enters as the hypothesis 'walls'/'channel'); no value or sign of kappa (kappa = 0 is allowed); no Einstein equation is derived; free tidal curvature is outside the observable.

*What it assumes.*

- The positive results are conditional on hypotheses supplied as inputs: a response map H from finite multisets of packet labels to symmetric 4x4 arrays, reproducible across arrangements; walls (zero normal jump) for every single insertion in every background; available fusion channels with matching normals; connectivity of the channel graph in vacuum; and partner channels in parallel-only backgrounds.
- The geometric junction law (finite jump of the Einstein tensor has zero normal flux for a C^1 metric) is not formalized; it is encoded as the Lean hypotheses walls/channel.
- Packet stress is the kinetic dust form p p^T / p^0 per fixed laboratory volume; positivity p^0 > 0 is assumed.
- physicalRecovery and chargeRecovery require the vacuum response H(0) to have zero gap for the tested observer pair; gap is an unnormalized difference of quadratic readings.
- The countermodel numbers are fixed at R = 1 (K = 1) and specific observer settings from the Five-Circle study; twoScansImpossible holds for every real rho but the physical reading needs rho > 0.
- kappa is not determined in value or sign; kappa = 0 is allowed. No Einstein equation is derived. The algebra does not construct a global spacetime realizing all alternative joins.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `GravityCountermodel.twoScansImpossible` (`Countermodel.lean`): For every real rho there is no f : R -> Prop with f(contrast(dustAt rho cad)) = (1 <= contrast(geomAt cad)) for both cad = false (ABC) and cad = true (CAD). Companion GravityCountermodel.twoScans computes the two energy contrasts as identical (30*rho/sqrt 66) and the geometric contrasts as 0 and 165/(4*sqrt 66). The quantities are explicit formulas (energy = rho*(u^0)^2, geometry = (u^0)^2 - (u^x)^2, i.e. G = diag(1,-1,0,0) at R = 1); positivity of rho is not used and the spacetime origin of the formulas is not in Lean.
- `GravityCountermodel.impossible (with split, separated, twin)` (`Countermodel.lean`): For a single ABC plane with the two opposite settings, the energy gap is the same (zero) for both orderings while the geometric gap at K = 1 is +15/(4*sqrt 2) and -15/(4*sqrt 2); hence no decoder from the attained energy-gap values to the bit 'geometric gap >= 1' exists (proved via the main-repo lemma Obelisk.recovery_iff_constant_on_fibres). twin: for any common ancillary datum c, no f : C x R -> Prop gives the bit at both K = 0 (flat) and K = 1 from (c, energy gap).
- `GravityFusion.wallShape` (`Fusion.lean`): For p in R^4 with p 0 > 0 and a 4x4 array B that is symmetric and satisfies p0 * B i j = p i * B 0 j for all i, j (the three tangent-contact equations), B = (B 0 0 / p 0) * (p p^T / p 0). Pure linear algebra; the geometric junction law that would justify the hypothesis is not formalized.
- `GravityFusion.step` (`Fusion.lean`): Given p i 0 > 0 for all labels, walls for every single-insertion increment H(i::w) - H(w) in every background w, and a 'channel' i j in background w (velocities of i and j not proportional; a covector n with n.p_i = p_i^0 and n.p_j = p_j^0; some B with walls for p_i + p_j whose n-flux equals that of H(i::j::w) - H(w)), the gain of i in w equals the gain of j in w, and the gain of j after inserting i equals the gain of i in w. The key step is linear independence of p_i and p_j.
- `GravityFusion.fusionLaw and GravityFusion.physicalRecovery` (`Fusion.lean`): Under positivity, walls for all insertions in all backgrounds, a channel graph connected from a root label in every background w, and a partner channel for every label in every background, there is one real kappa with H(w) = H(0) + kappa * sum over w of p p^T/p^0. physicalRecovery adds: for any detector : R -> Y there is a decoder with detector(gap(H w) u v) = decoder(gap(total w) u v) whenever gap(H 0) u v = 0 (gap is the unnormalized difference of quadratic readings at u and v).

*Where its own notes say more than the Lean or the computation supports.*

- The headline 'Charge and otherness alone do not entail physical recovery' and the 'Equal-Energy Obstruction Theorem': the Lean (Countermodel.lean) proves only that two explicit real-number contrasts give a non-function; charges and otherness do not appear in it. The spacetime (product metric, Einstein tensor, conserved dust, scan-plane membership) is checked by SymPy, and the volume-deficit identity D(u) = G(u,u) and the claim that the same charge labels and exchanges can be attached to either experiment are prose.
- 'Lean verifies ... both sequences of contact implications': Lean verifies the algebra from the hypotheses 'walls' and 'channel'; the geometric junction law n_mu[G^{mu nu}] = 0 for C^1 metrics (Mars-Senovilla) is cited and checked symbolically at a flat first jet in verify.py, not formalized.
- 'The Charge Fusion Theorem' names a linear-independence step (GravityFusion.separate); the earlier review also notes this renames a standard fact.
- 'The Twenty-Channel Theorem', the contact ranks 4, 7, 9, the deletion check (hidden pair counterterm) and the neutral-output countermodel (fluxes 2 vs 4) are SymPy computations in verify.py, not Lean theorems; 'Nineteen is minimal' is the standard spanning-tree count, stated in prose.
- and 2 more, listed in `catalogue.json`.

*Replay.* 8 of 8 Lean files pass; 42 theorems in them.

### gravity-identity

**Gravity from a comparison of differences (conditional reconstruction of the Einstein equation from a one-bit recovery postulate)**

Codex thread `01a26737`; Dec 12 2026, 19:17-19:26 (file timestamps; zip packaged 19:26).

*Question.* If every pair of observer trials with equal energy-density differences must give the same yes/no answer about a spatial-volume-deficit difference, does that force G + Lambda g = kappa T, and conversely?

*What it shows.* Lean proves an algebraic theorem (GravityIdentity.field): for any index type E of events and any two families T, H of symmetric forms given by 10 real components each, the condition that a single Boolean decoder of the scanned T-gap reproduces the bit [1 <= scanned H-gap] for every event and every trial (three cyclic coordinate planes, both orientations, every boost s >= 1, every point on the unit circle) holds if and only if there is one real k with H(e) = k T(e) + c(e) g at each event, where c(e) may differ between events. The decoder is arbitrary (no continuity or monotonicity assumed); the proof turns it into a signed threshold with one common gain, and uses unbounded boosts to kill all bounded discrepancies except a metric multiple. The physical reading (volume deficit D(u) = G(u,u) from the small-ball expansion, the contracted Bianchi identity making c constant so that it becomes a cosmological constant, smooth connected spacetime, conserved stress) is a written argument, not Lean. Supporting Lean results: a name-free 'compare each answer to the answer at (1,0)' variant is equivalent (names, compact), and a one-coefficient inversion bound for finite maximum boost (finiteRange); a SymPy script checks the charged static spherical solution and controls. Not shown: the comparison postulate itself, any value or sign of kappa without an observed yes, the constancy of Lambda in Lean, finite-sample behaviour, or sharpness of the finite-boost bounds (only checked numerically at one boost).

*What it assumes.*

- The comparison (recovery) postulate itself is assumed, not derived; the README calls it a falsifiable physical postulate.
- Smooth connected four-dimensional Lorentzian spacetime, Levi-Civita connection, time orientation, symmetric covariantly conserved stress tensor T: assumed, not in Lean.
- D(u) = G(u,u) from the small-ball volume expansion (Jacobson 2016, Appendix A) and the contracted Gauss equation: written, standard.
- Constancy of the metric coefficient (cosmological constant) uses the contracted Bianchi identity and stress conservation: written only; Lean allows c to vary per event.
- The trial family requires arbitrarily large boosts s >= 1 (the escape lemma); with a bounded maximum boost exact recovery fails and only the finite bounds remain.
- The decoder receives only the energy gap; event, settings and preparation labels are withheld. A per-event decoder or a finite/bounded set of trials breaks the result (stated in README).
- and 5 more, listed in `catalogue.json`.

*Main theorems.*

- `GravityIdentity.field` (`Decoder.lean`): For any type E and families T, H : E -> Form (a Form is 10 real numbers tt,tx,ty,tz,xx,yy,zz,xy,yz,zx): sufficient T H (for all pairs p,q of (event, Trial), equal energy gaps gap(T e) imply equal bits [1 <= gap(H e)]) iff there exists one real k such that for every event e there is a real c with H e = shift (scale k (T e)) c, i.e. H = kT + c(e)·g in components (tt - c, spatial diagonals + c). A Trial is an axis X/Y/Z, a sign, a boost s >= 1, and (x,y) with x^2+y^2 = 1. c is per event; no differential structure is involved.
- `GravityIdentity.totalDecoder` (`Decoder.lean`): If sufficient T H, there is a single function F : R -> Prop with F(energy T p) iff bit H p for every (event, trial) p. Obtained from Obelisk.recovery_iff_constant_on_fibres (imported from main's Obelisk.Recovery) by extending the decoder arbitrarily off attained values.
- `GravityIdentity.findGain / uniqueGain / induced / parallel` (`Decoder.lean`): parallel: if F(p x + q y) iff 1 <= a x + b y on the whole unit circle and some point answers yes, then (a,b) = k(p,q) with k nonzero. findGain: then F is the threshold [1 <= k t] on |k t| <= 1. uniqueGain: two such calibrations of the same F have equal gains. induced: given one calibration with gain k, every circle that F decodes has the same bits as (k p, k q), including circles with no yes.
- `GravityIdentity.identity` (`Threshold.lean`): For Forms h, k: comparisons h k (the threshold bits of the three plane scans xy, yz, zx, each in both orientations, agree for every boost s >= 1 and every unit-circle point) iff h = shift k c for some real c. Uses recoverScan (agreement for all s >= 1 forces equal scan coefficients), via bounded (agreeing threshold circles differ by at most 2 per coefficient) and escape (a discrepancy bounded by 2 for all s >= 1 with growing f(s) must vanish).
- `GravityIdentity.physical and GravityIdentity.unit` (`Threshold.lean`): physical: exact polynomial identity that the difference of a quadratic form evaluated at the two observers u_+ and u_- (with coefficients c, d and boost s) equals c·d·(radial·x + side·y) of the corresponding plane scan. unit: if c^2 - d^2 = 1, x^2 + y^2 = 1 and s nonzero, each observer vector has Minkowski norm squared -1. These link the abstract scans to the observer construction.

*Where its own notes say more than the Lean or the computation supports.*

- The boxed theorem is stated for smooth Lorentzian spacetime with the observable D(u) defined by small-ball volume deficits and concludes a constant Lambda; Lean's GravityIdentity.field is only the algebraic statement about 10-component forms with a per-event metric coefficient c(e). The identification D = G(u,u), the constancy of Lambda via the Bianchi identity, and the passage to a smooth manifold are written proofs (the README says so in one sentence, but the title, the boxed equivalence and the PDF present it as one theorem).
- 'The same result holds with all ordered pairs of the given relative rapidity' is not proved in Lean; Lean covers only the specific three-cyclic-plane trial family with boosts s >= 1.
- The 'pure otherness after calibration' claim that agreement of comparison patterns is equivalent to the field equation with kappa = delta/q uses two positive calibrated thresholds; Lean's names/compact normalize both thresholds to 1 and say nothing about kappa = delta/q.
- The section on restricted boosts states three bounds and calls the first and third sharp as suprema; Lean proves only the one inversion lemma finiteRange, and sharpness is checked numerically at one boost value (S = 8, '99.9%' in verify.log).
- and 2 more, listed in `catalogue.json`.

*Replay.* 6 of 6 Lean files pass; 82 theorems in them.

Earlier version of: ~/Developer/obelisk-v6-wt/gravity-five-circles (Dec 12 19:30-19:41): reuses byte-identical Decoder.lean and Threshold.lean, adds Five.lean, Dither.lean, Sensitivity.lean and replaces the unbounded-boost requirement with four midpoint velocities and five rest-plane scans; its README says Threshold.lean and Decoder.lean are unchanged from the preceding study..

### gravity-record-dynamics

**Charge and otherness (gravity-record-dynamics packet)**

Codex thread `01a26737`; Dec 11, 2026, about 20:13-20:21 (ceac0e4 pushed 20:13; zip 20:21).

*Question.* Is there a unique nontrivial reversible change of a two-port transport that preserves every Hermitian reading, can its sign be measured, and, under added gravitational assumptions, does it force equal electric and matter coupling and bound the gravitational coupling a detector can support?

*What it shows.* Lean (Mathlib only, 2x2 matrices) proves that C(U) = U/det U is multiplicative, an involution on invertible matrices, fixes determinant-one matrices, gives the same sandwich action U H U^H when |det U| = 1, and sends the alternating pair amplitude to det(U)^-1 times the pair; the repository version (on main as ObeliskV6.Analysis.HermitianDualLift, commit ceac0e4) adds that the kernel of the action on Hermitian forms is exactly the unit scalars and that the alternating pair is the only amplitude (up to scale) invariant under all determinant-one 2x2 matrices. The classification for general d >= 2 (only d = 2 admits a nonidentity continuous automorphism with trivial Hermitian action), the continuum gravitational derivation, the weak-source compression limit and the coupling cap 4W^2/(9 ln 2) are paper proofs in charge.tex/charge.pdf, supported by symbolic and numerical Python checks; the other Lean files only prove finite algebraic facts (a two-shell matching identity, a shear chart, a three-direction trace bound 3s <= 2 sum w with a classical equality witness, a 2x2 phase readout). Negative results recorded: an unrestricted 'every protocol must cross the aperture' requirement forces zero nonnegative coupling; page-7 pulse families defeat the equal-coupling inference; Exchange.variable_example gives distinct couplings when the electric coefficient varies in time; two provisional numerical error constants failed. Not shown: that the physical vacuum implements the detector, that the phase is electromagnetism, or that any gravitational law follows from Obelisk without the added structure.

*What it assumes.*

- Group-theoretic setting: full complex linear group with |det U| = 1 (enlarges Obelisk's determinant-one transports by a central phase), continuous automorphisms acting trivially on every induced Hermitian transformation, a single rule for the whole group. Obelisk's original det-one joins have C(U) = U identically.
- Lean scope is dimension 2 only (Matrix (Fin 2) (Fin 2) C); the general-d classification is a written proof.
- Reading the sign needs common endpoints, fixed orientation and a coherent phase reference; the scalar phase of an isolated state is invisible.
- Equal-coupling (shell) result assumes one smooth geometry, Lorentz covariance, strictly local field data, total stress conservation, flat asymptotics and sufficiently varied pulses; it fails for the page-7 pulse families and for time-varying electric coefficients (Exchange.variable_example).
- Detector bound 3|g| <= 2W assumes fixed phase queries of total exposure W, source-independent operations, no free postselection.
- Compression limit assumes a weak independent source approaching the fully mixed state, one memory, purification fidelity, no free flags.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `ObeliskV6.Analysis.HermitianDualLift.kernel_iff` (`repository/HermitianDualLift.lean (identical to ObeliskV6/Analysis/HermitianDualLift.lean on main)`): For a 2x2 complex matrix U: U fixes every Hermitian form under HForm.act (Q -> U Q U^H) iff U = z*I with |z| = 1. Dimension 2 only.
- `ObeliskV6.Analysis.HermitianDualLift.invariant_pair_iff` (`repository/HermitianDualLift.lean`): A 2x2 complex matrix P satisfies U P U^T = P for every U with det U = 1 iff P is a scalar multiple of the alternating matrix [[0,1],[-1,0]]. Dimension 2 only.
- `ObeliskV6.Analysis.HermitianDualLift.act_C (with same_action)` (`repository/HermitianDualLift.lean; standalone same_action also in DualLift.lean`): If |det U| = 1 then C(U) = det(U)^-1 U acts on every Hermitian form (indeed every matrix H) exactly as U does: C(U) H C(U)^H = U H U^H. act_det adds that this action preserves det Q.
- `DualLift.dual_pair_action (with pair_action, det_C, involution, multiplicative, fixed_of_det_one)` (`DualLift.lean (same seven identities in repository/HermitianDualLift.lean)`): For any 2x2 complex U: U pair U^T = det(U) pair and C(U) pair C(U)^T = det(U)^-1 pair; det C(U) = det(U)^-1; C(UV) = C(U)C(V); C(C(U)) = U when det U != 0; C(U) = U when det U = 1. These are identities, not the uniqueness classification.
- `Exchange.two_shells_iff` (`Exchange.lean`): Given the assumed flux equations r^2 rho = L - w/r at two distinct nonzero radii with nonzero exchange w, the constant-coupling matching equations 2m' = kd r^2 rho + ke w/r hold at both radii iff kd = ke and 2m' = kd L. The flux and matching equations are hypotheses (definitions), not derived physics. Exchange.variable_example shows that with a time-varying electric coefficient, distinct couplings (3 vs 2) fit both shells.

*Where its own notes say more than the Lean or the computation supports.*

- The README results table states 'Only dimension two admits this extra rule for d >= 2' as a result; no Lean covers d > 2. The Lean works only with 2x2 matrices and proves the kernel and invariant-pair facts; the general-d classification (continuous automorphisms with trivial Hermitian action) is a paper proof on PDF page 1 (charge.tex lines 94-126). Even in d = 2 the Lean does not prove that C is the unique nonidentity such automorphism.
- 'A single Bell pair attains it' (3|g| <= 2W): ProbeBound.attain uses three classical orthogonal axis vectors; the Bell-pair attainment and the quantum query model are checked only in probe.py (symbolic plus 1,000 numerical state tests) and argued in the PDF.
- 'Must electrical and stream energy couple equally? Yes on the tested radial field range': the Lean (Exchange.two_shells_iff) only proves an algebraic consequence of assumed flux and matching equations; the continuum argument is paper-plus-SymPy and requires Lorentz covariance, strictly local data, stress conservation, flat asymptotics and varied pulses, and the PDF itself exhibits pulses where the inference fails.
- The coupling cap 4W^2/(9 ln 2) and the weak-source compression limit (sqrt Q - sqrt(2 gamma))_+^2/2 are paper proofs with numerical illustrations; the README's own Replay section concedes this, but the results table presents them alongside proved items without marking them as unformalized.
- and 2 more, listed in `catalogue.json`.

*Replay.* 14 of 14 Lean files pass; 74 theorems in them.

On `main`: `~/Developer/obelisk-v6/ObeliskV6/Analysis/HermitianDualLift.lean (byte-identical to repository/HermitianDualLift.lean; commit ceac0e4, Dec 11 20:13)`, `~/Developer/obelisk-v6/WALL.md section 'ObeliskV6.Analysis.HermitianDualLift' (around line 102085; 11 theorems listed with standard axioms)`.

### gravity-record-pulse

**Can a pulse of records gravitate? (conditional Vaidya inflow from entropy loss of Bell-pair records)**

Codex thread `01a26729`; Dec 11 2026, files 18:39 to 18:47 CST (zip gravity-record-pulse.zip at 18:47).

*Question.* If initial beam focusing is set equal to the normalized entropy loss of freshly prepared Bell-pair records, does a spherical inward pulse produce the Vaidya and then Schwarzschild geometry, and can Obelisk's two-port loops carry that geometry?

*What it shows.* On paper (not in Lean), for N Bell pairs with a maximally mixed one-side marginal, the second derivative of patch entropy at launch equals the sum of squared Pauli slopes supported in the patch, so entropy loss is additive over disjoint patches exactly when all multisite slopes vanish; a two-pair state with flat single-qubit marginals but joint loss 4 shows that area-like additivity can fail. Adding a proposed law (initial fractional focusing of a null pencil equals entropy second variation per bit) plus spherical symmetry, a smooth spacetime, a common geodesic law and asymptotic flatness, a paper calculation with SymPy checks yields F = 1 - 2m(v)/r with m'(v) = r^2 b^2/(2 ln 2), i.e. ingoing Vaidya then Schwarzschild; this is conditional and the focusing law is an assumption, not derived from the cells. The Lean proves two narrow things: (a) for one pair with outcome probability (1+sin(2ws))/2, binary entropy in nats has first derivative 0 and second derivative -4w^2 at s=0; (b) in Obelisk's two-port transport, even holonomies of two periodic walks sharing the same ordered base cell commute (the paper then argues, without Lean, that such loops cannot converge to the noncommuting Schwarzschild curvature operators in a common frame), while a new 'link' with one extra shear scalar per edge preserves the shared port and bracket, composes additively, and two closed three-link stars at base {e1,e2} with nonzero parameters fail to commute. Not shown: any derivation of the focusing law, of smooth spacetime, of the link parameters, of coupling to matter or of Newton's constant; no continuum limit is proved.

*What it assumes.*

- Initial state: N Bell pairs across a cut with a maximally mixed one-side marginal; the entropy identity is for smooth perturbations at launch (second order only).
- The focusing-entropy correspondence (A''/A at 0 equals S''/(n ln 2)) is a proposed physical law, not derived from Obelisk.
- The Vaidya/Schwarzschild derivation presupposes a smooth Lorentzian spacetime, a common geodesic law, spherical symmetry, a regular ingoing null chart, asymptotic flatness, additive response, identical one-site Bloch speeds, and a slope that is linear in k with no angular component and vanishes on ingoing rays.
- The source term is positive and single-direction; it cannot represent arbitrary matter.
- The explicit product example needs conservation of total tangent norm across shells as an input, and a finite limit needs u*alpha^2 held fixed under refinement; the continuum limit from a physical grid is not proved.
- The new shear link adds one free scalar per oriented edge; no rule selects those scalars.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `GravityPorts.even_commute` (`GravityPorts.lean`): Over any Lean.Grind.Field alpha: for port sequences P, Q with nonzero bracket between consecutive ports, P periodic with period 2m and Q with period 2n, and Q 0 = P 0, Q 1 = P 1 (same ordered base cell), the even holonomies holN P (2m) and holN Q (2n) commute on every port v. Uses main's even_cycle_is_boost and curvature_adds. The claimed obstruction to a Schwarzschild limit is a paper argument built on this, not a Lean statement.
- `GravityPorts.stars_noncommute` (`GravityPorts.lean`): For ports y, z with nonzero brackets against both e1 = (1,0) and e2 = (0,1), and nonzero scalars t, u, the closed three-link star through shared port e1 carrying shear t and the star through e2 carrying shear u do not commute when applied to e1. Concerns the new shear-extended link defined in the file, not the original transport.
- `GravityPorts.star_shear` (`GravityPorts.lean`): With the new link (original transport followed by a shear along the shared port s), a closed three-link star x->y->z->x sharing s, with nonzero brackets of x, y, z against s, acts as the single shear along s with parameter r + (u + t), the sum of the three edge parameters.
- `GravityPorts.link_other_bracket` (`GravityPorts.lean`): Given nonzero brackets [x,s], [y,s], the bracket of the linked image of x with y equals t*[x,s]*[s,y]; so for t nonzero the unshared port leaves its designated line (where the original transport, t = 0, keeps it). Companion lemmas: link_shared (s fixed), link_bracket (bracket preserved), link_trans (parameters add along a common shared port), link_inverse.
- `GravityPorts.shear_noncommute` (`GravityPorts.lean`): For nonzero t, u, the shears along e1 with parameter t and along e2 with parameter u applied to e1 in the two orders give different results; shear_order_gap gives the first-component difference as -(t*u).

*Where its own notes say more than the Lean or the computation supports.*

- The README title and the PDF frame the result as a pulse of records that gravitates, but the gravitational step rests on a postulated identification of initial beam focusing with normalized entropy loss plus assumed smooth spacetime and geodesics; the README's own Status section concedes this, so the headline question is answered only conditionally.
- The 'finite theorem' (entropy Hessian equals the sum of squared Pauli slopes, additivity iff multisite slopes vanish) is a paper proof with SymPy checks for 1 to 10 pairs; the Lean entropy file covers only the one-pair derivatives for one interaction family.
- The claim that the current two-port loops cannot converge to the full Schwarzschild connection uses limits and curvature operators that are not in Lean; GravityPorts.even_commute proves only that even holonomies at a common ordered base cell commute (the later review ledger's phrase 'even_commute blocks Schwarzschild' overstates what the Lean says).
- 'SL(2) realization by at most four independently weighted star loops' is a SymPy check, not a Lean theorem, and the physical choice of link parameters is left open.

*Replay.* 2 of 2 Lean files pass; 25 theorems in them.

### gravity-recovery

**Gravity after the light is gone (conditional reconstruction of the Vaidya/Schwarzschild exterior from a light-driven probe response)**

Codex thread `01a26755`; Dec 11 2026, 18:38-18:55 (file mtimes); zip at 18:55.

*Question.* Can a probe response built from the Obelisk null energy forms (Pplus, Pminus), plus stated assumptions, reproduce the spherical gravitational field left behind by an ingoing light pulse, i.e. f(v,r) = 1 - 2 G_* E(v)/r with G_* = gamma^2/(4 pi lambda)?

*What it shows.* Conditional consistency only. If one assumes (as a hypothesis) that the relative separation of a light-driven quantum probe equals the separation of neighbouring radial null geodesics in a spherical chart, together with flat initial data and a null-dust source, then the radial metric function at fixed radius is forced to be f = 1 - 2 G_* E(v)/r, which is the known ingoing Vaidya solution (Schwarzschild exterior after the pulse); Lean checks this as calculus on hypotheses (GravityRadial.radial_solution) and SymPy checks the full tensor residuals, a plane Einstein-Maxwell wave, and a tangential tidal contrast of -6 G_* E/r^3 with zero radial contrast. Lean also checks the algebraic pieces: the degree-two term of a four-factor 2x2 matrix loop is the commutator, whose value is the null forms Pplus/Pminus times Z; a symmetric 2x2 screen tide is recovered from three area measurements; a unit-determinant two-step rule is unique. Negative results: a written (not Lean) argument that the nine null difference equations under refinement force a quadratic conformal factor with constant-curvature vacuum, so a scalar conformal field cannot describe a Schwarzschild tide; SymPy negative controls (frozen width, omitted charge term) fail as expected. NOT shown: why the probe should measure spacetime (the key gravitational identification is assumed), universal gravity, Newton's constant in physical units, any derivation of the metric or geodesic equation from Obelisk cells, convergence of the loop, or matter/gauge unification.

*What it assumes.*

- Central physical postulate assumed, not derived: the probe's relative separation is identified with the angular separation of neighbouring radial null geodesics; this carries exactly the radial null content of the Einstein equation.
- Spherical symmetry, a smooth spherical chart with areal radius r > 0 and advanced time v, flat pre-pulse region over the whole radial domain (f = 1 initially), units c = 1.
- Source is null dust (radiation fluid of massless particles) with nonnegative finite-support luminosity L; extending a pointwise Maxwell intensity rule |q|^2 = T(k,k)/lambda to null dust is an extra assumption.
- The loop probe needs an added continuous transverse coordinate, imposed controls, free propagation and a selected spin branch; linear coupling of the probe to the null-form doublet is a choice; the clock normalization is not fixed by Obelisk or the categorical overlap index.
- G_* = gamma^2/(4 pi lambda) contains two free parameters (field normalization lambda, probe gain gamma); no physical value of Newton's constant is predicted.
- Lean statements are algebra/calculus on supplied hypotheses: radial_solution at one fixed radius as a family of local ray data; loop results are formal degree-two jets only; Screen results are jet algebra at one point with the Jacobi equation input; Source step classification is within a chosen class of real homogeneous linear two-step rules.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `GravityRadial.radial_solution` (`Radial.lean`): For real r > 0, lam > 0 and functions f, E, L, fv, vp, rpp of v: if for every v, vp v != 0, rpp = fv*vp^2/2 (assumed geodesic relation), rpp = -(gamma^2)*(L*vp^2/(4 pi r^2 lam))*r (assumed optical/probe acceleration), f has derivative fv, E has derivative L, f(v0) = 1 and E(v0) = 0, then f v = 1 - 2*(gamma^2/(4 pi lam))*E v / r. Pure calculus on these hypotheses at one fixed radius; no metric ansatz, geodesic equation or probe-spacetime identification is derived.
- `GravityRadial.radial_rate` (`Radial.lean`): For reals with r > 0, lam > 0, vp != 0: if rpp = fv*vp^2/2 and rpp = -(gamma^2)*(L*vp^2/(4 pi r^2 lam))*r, then fv = -2*(gamma^2/(4 pi lam))*L/r. Cancellation of the common squared rate.
- `GravityRadial.tangential` (`Radial.lean`): For reals with r > 0: if rpp = -G*L*vp^2/r + (1 - 3GE/r)*ell^2/r^3 (supplied nonradial acceleration) and K22 = ell^2/r^4 - rpp/r, then K22 = G*L*vp^2/r^2 + 3*G*E*ell^2/r^5. Algebraic substitution; both inputs are hypotheses.
- `GravityLoop.plus_quadratic (with minus_quadratic, loop_quadratic, four_formula)` (`Loop.lean`): four_formula: in any ring, the formal product exp(-A)exp(-B)exp(A)exp(B) truncated at degree two (jets storing value, first and twice the second coefficient) equals (1, 0, 2[A,B]). loop_quadratic: for 2x2 complex matrices the quadratic coefficient of the loop with A,B multiplied by i is -[A,B]. plus_quadratic: for any F : F6 (rational six-vector from ObeliskV6.Bridges.EnergyOrientation), with x = F0+F4, y = F1-F3 and H(x,y) = [[0, x-iy],[x+iy, 0]], the quadratic coefficient of loop(H(x,y), H(-y,x)) is -(2i*Pplus F)*Z; minus_quadratic is the same with Pminus. Formal degree-two only; no convergence, transverse coordinate or geometry.
- `GravitySource.source_plus / source_minus (via H_square)` (`Source.lean`): For x, y rational, applying H(x,y) twice to a complex pair multiplies it by x^2 + y^2; hence with x = F0+F4, y = F1-F3 the square is multiplication by Pplus F, and with x = F0-F4, y = F1+F3 it is Pminus F. The null forms are the main-repository definitions in ObeliskV6.Bridges.NullEnergy.

*Where its own notes say more than the Lean or the computation supports.*

- Folder name 'gravity-recovery' and the zip title suggest gravity is recovered; the README body itself says these are conditional consistency results in two sectors that do not establish universal gravity or Newton's constant. The key gravitational step (probe separation = radial null-geodesic separation) is assumed, so the Vaidya metric is reproduced from an Einstein-equivalent radial postulate, not derived.
- 'The spherical calculation recovers the known ingoing Vaidya solution from a radial focusing rule': the Lean result GravityRadial.radial_solution takes both the geodesic relation and the optical acceleration as hypotheses at one fixed radius; the metric chart, null-dust source and full Einstein residuals are only SymPy/prose.
- 'A controlled quantum loop produces the required isotropic relative acceleration of probe centers': Lean checks only the formal degree-two jet of a four-factor 2x2 matrix product; the L^2(R^2) probe with continuous transverse coordinate, free propagation and spin branch is a written argument with SymPy order-two jets, with no convergence proof.
- 'Nine traces plus ten calibrated contrasts determine 19 of 20 independent curvature components': this is a SymPy rank computation at chosen directions (check.py output 'joined 19, +timelike 20'), not a Lean theorem; the Lean Screen.recovery recovers only a symmetric 2x2 screen tide (3 entries) from three area measurements.
- and 2 more, listed in `catalogue.json`.

*Replay.* 4 of 4 Lean files pass; 37 theorems in them.

### gravity-scale

**How long must a record live? (Obelisk Gravity 03, 11 December 2026)**

Codex thread `01a26729`, `01a267ee`; Dec 11 2026, about 21:18-21:20 (checks.txt 21:18:40, README 21:20:04, zip 21:20:26).

*Question.* Can a comparison record that evolves in step with its source keep the exchange model's gravitational coupling G_* finite as cells shrink, and what does such a record cost in formation time and in consistency when a light pulse is split into packets?

*What it shows.* In a linear coefficient model, adding a comparison register C (with C^dagger C = K, the sum of odd projectors of the exchange permutations) whose tick V is matched to the source tick U (VC = CU) makes the accumulated amplitude after m ticks equal m C U^m, so its squared strength is m^2 K; with the earlier radial prescription identified as Ru = 2G_*E this gives G_* = T^2/(2 pi hbar) with T = m h, independent of cell size, versus 1/m for fresh signs and 1/m^2 for a single read (checked numerically on four flags, a 16-dimensional reserved case and a cycle of 8m sites up to m = 1024). The price is a new register, a chosen clock and a nonunitary shear; a blank record can reach at most k^2/m^2 of its target by tick k, giving a minimum mean delay of (m+1)(4m-1)/(6m) ticks (2T/3 in the continuum), and sign rules chosen without knowing the overlap reach at most 2/(m+1) of the matched strength. Negative results: a single finite Lorentz-covariant convolution kernel with unit mass must be the identity (no delay); a rest clock taken from total momentum makes predictions depend on grouping (25/2 vs 10); and for an isolated light packet whose delay law depends only on its null momentum, covariance forces the delay onto the light ray, so a packet of energy 2E has formed at most 1/4 of its response when two packets of energy E have finished (a 3/4 total-variation gap; at least 3/16 using only the doubling boost). Not shown: any measurement of gravity, a microscopic prediction of T (using measured G only calibrates it), a physical mechanism for the matched register, locality, a causal geometry or Einstein dynamics; the Lean files check only the elementary algebraic and measure-theoretic steps, not the physical identifications.

*What it assumes.*

- Everything is inside a linear coefficient model of the earlier Obelisk exchange port (Gravity 02); there is no measurement of gravity and no observational data.
- The matched comparison register (C, L = C C^dagger), its clock V with VC = CU, the phase history (half-turn per odd part) and the nonunitary shear W = I + N tensor Q are added hypotheses, not derived; the register's action off the image of C is unconstrained, and locality of L is open.
- G_* = T^2/(2 pi hbar) uses the identification Ru = 2G_*E with R = hn, u = beta/n from the earlier radial prescription, positive source energy, and tick duration equal to cell length (with independent tick tau it becomes (h/tau) T^2/(2 pi hbar)); T itself is not predicted.
- The blank-record bound F_k <= k^2/m^2 assumes a per-tick norm budget d^2 = <K> and a target equal to the maximal response at age T; the minimum-delay result additionally assumes a positive release hypothesis (nonnegative increments, F_0 = 0, F_m = 1).
- The 2/(m+1) bound on sign rules covers only sign-history distributions that do not depend on the overlap; spectrum-dependent schedules and feedback are not excluded.
- Collision transport of a record requires the isometry condition S^dagger K_o S = K_i (iff, hand proof) and K_o S = S K_i for synchronization; the 12 channel changes in carry.py use supplied momenta from Gravity 02.
- and 5 more, listed in `catalogue.json`.

*Main theorems.*

- `Partner.gain` (`Partner.lean`): For complex matrices C (Y x X), U, V with V*C = C*U and V unitary (V^H V = 1), the accumulated amplitude defined by A_0 = 0, A_{n+1} = V A_n + C U^(n+1) satisfies A_n^H A_n = n^2 (C^H C) for every n. Companion lemmas: Partner.accumulation (A_n = n V^n C), Partner.source_form (A_n = n C U^n), Partner.matched_powers (V^n C = C U^n), Partner.active_range (L C = C (C^H C) iff L agrees with C C^H on the image of C), Partner.echo (negating the stored amplitude at the midpoint cancels it exactly). The tick relation is a hypothesis; passing from generators to exponentials and the physical port identification are not in Lean.
- `QueryBudget.fraction_bound` (`Budget.lean`): In any normed additive group, if each of k vectors x_j has norm at most d > 0, then ||sum_{j<k} x_j||^2 / (m^2 d^2) <= k^2/m^2. Built on QueryBudget.cap (||sum_{k<m} x_k||^2 <= m^2 d^2). QueryBudget.calibration is pure algebra: if G = T^2/(2H), H > 0, a > 0, T >= 0 and 2HG <= a^2 then T <= a.
- `Lag.sharp_bound / Lag.sharp_eq_iff` (`Lag.lean`): For m > 0 and any real sequence F with F(m) = 1 and F(k) <= k^2/m^2 for all k < m, the discrete mean tick sum_{k<m} (k+1)(F(k+1)-F(k)) is at least (m+1)(4m-1)/(6m), with equality iff F(k) = k^2/m^2 for every k < m. Lag.ramp_mean computes the mean of the quadratic ramp. Interpreting increments as a physical release rule is outside Lean.
- `Boost.disjoint_shells` (`Boost.lean`): For a real-valued vector (signed) measure and r > 0, if two sequences of measurable, pairwise disjoint sets F_n and B_n have measures a r^n and a r^(-n) respectively, then a = 0 (via Boost.reciprocal_zero: if both sequences a r^n and a r^(-n) are summable, a = 0). The null-coordinate shell geometry, the tensor action and the conclusion that a covariant finite kernel is the delta measure are prose, not Lean.
- `Ray.rotation_support` (`Ray.lean`): For a finite positive measure mu and real functions u, y, if a family R_n (n in Z) of measure-preserving maps fixes u and shifts y by n*u, and the strips {u != 0, n <= y/u < n+1} are measurable, then mu{u != 0} = 0 (via Ray.off_ray_null: countably many disjoint strips of equal mass have null union). Ray.half_time is the arithmetic F(1/2) <= 1/4 implies 1 - F(1/2) >= 3/4. The identification of R_n with Lorentz null rotations, the causal-cone restriction and the profile comparison are outside Lean.

*Where its own notes say more than the Lean or the computation supports.*

- The boxed result G_* = T^2/(2 pi hbar) is presented as following 'for every pure or mixed state', but it rests on identifying Ru = 2G_*E in an adopted radial prescription, on a nonunitary coefficient shear W, and on an added matched register and clock; none of this is in Lean (Partner.lean proves only the matrix identity A_n^H A_n = n^2 C^H C given VC = CU and V unitary). The README itself says the calculation is algebraic and supplies no measurement apparatus.
- The opening line 'A record that evolves in step with its source keeps the coupling finite' reads as a gravitational result; what is shown is that one coefficient ratio in a chosen prescription stays at 1 under refinement (and in scale.py the surviving energy depends on choosing Fourier index sqrt(m); a fixed mode has vanishing energy and group speeds reach pi, above the adopted signal speed 1).
- The section 7 'Claim' that Lorentz covariance and unit mass force any finite convolution kernel to be the delta measure is only partly in Lean: Boost.lean proves the abstract reciprocal-geometric-sequence lemma; the shell geometry and tensor representation are prose.
- The '75 percentage points' split-light-pulse result: Lean (Ray.lean) proves the abstract strip argument under supplied measure-preserving maps and a one-line 3/4 arithmetic; the Lorentz identification, causality support and the comparison of profiles are hand arguments. The 3/16 weaker bound is Lean only for finite weighted packets.
- and 1 more, listed in `catalogue.json`.

*Replay.* 6 of 6 Lean files pass; 28 theorems in them.

Later version of: gravity-collisions (Gravity 02, whose G_* = h^2/(2 pi hbar) this study revisits); gravity-cells (source of the radial prescription).

### gravity-signed-queries

**What does an unknown sign cost? A sharp causal test for a proposed gravity detector (5-page research note, 11 December 2026)**

Dec 11 2026, 20:31-20:33 (file times; ledger gives 20:30-20:33).

*Question.* Can one fixed quantum code (one encoder and one decoder, no sign flag) compress the same observed register after m parallel phase comparisons in a uniform electric field whose sign is unknown, and how much field phase does that cost compared with a known sign?

*What it shows.* The note (signed.tex, built to output/pdf/signed.pdf) claims, by paper proof, that for an even number m >= 2 of comparisons made in one parallel layer, with L = m|E|s^2/2 and 0 <= L <= pi/2, a common exact code storing the observed D-dimensional register in k dimensions exists if and only if 1 - k/D <= tan^4(L/2), against 1 - k/D <= sin^2 L when the sign is known; so savings with an unknown sign start only at fourth order in the phase. For any m >= 1 (odd included) it states the criterion as a >= y*, where y* is the smallest root of cos(m y) = ((1-p)/(1+p)) cos((m mod 2) y), p = sqrt(1-k/D); it also gives a small-error bound sqrt(1-(k/D)^2) <= sqrt(eps) + 2 sin^2 L and a leading-order small-error coefficient p <= L^2/4 + sqrt(eps/2) + o(...). The only machine check is check.py (sympy and floating-point numpy): it confirms the construction (sufficiency) in 648 cases (D = 2..9, k = 1..D-1, m = 1..9, both signs), the discrete walk-area value 1/2 on 8 grids, and tabulates call counts (about 1.78 times more calls than a known sign at k = D/2). The converse (necessity), the odd-m argument, the error bounds and the analyticity remark are paper proofs only, there is no Lean, and the note itself says it does not derive any coupling between physical beam area and compressed memory, i.e. nothing about gravity is derived.

*What it assumes.*

- One parallel layer of m comparisons only; sequential coherent controls, extended probes and direct matter interactions are explicitly left open.
- Uniform constant pure electric field of known magnitude in flat (Minkowski) laboratory coordinates, light speed one, field normalized so a determinant comparison has phase twice the flux.
- Arbitrary fixed joint unitaries and pure ancillas before and after the layer are treated as free; no control learns the sign.
- Calibration condition: with the same controls at zero field the observed register A must be maximally mixed; only the two nonzero signs need pass the memory test.
- Exact recovery of the full purification by one common encoder and decoder for both signs (the small-error results relax this separately); all transmitted flags count toward k.
- The tan^4(L/2) criterion is for even m >= 2 and 0 <= L <= pi/2; odd m uses the root y* instead.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `Two-sign exact criterion, even m (paper statement, no Lean)` (`signed.tex (page 1 panel; converse on page 2)`): For m >= 2 even comparisons in one parallel layer, uniform constant electric field of known magnitude |E|, duration s, L = m|E|s^2/2 with 0 <= L <= pi/2, free fixed controls before and after, a pure global state that is maximally mixed on the observed register A at zero field, and one common trace-preserving encoder/decoder that must preserve the purification exactly for both signs: a k-dimensional memory suffices iff 1 - k/D <= tan^4(L/2). Necessity is a paper argument (common-support lemma plus an operator-centering bound (b+c)p <= b-c with c = cos L); sufficiency is the explicit construction checked numerically in check.py.
- `Known-sign criterion (paper statement)` (`signed.tex (pages 1-2)`): Under the same setup with the sign known, the criterion is 1 - k/D <= sin^2 L, attained by a plane rotation; at k = D/2 the unknown-sign threshold L* = arccos(3 - 2 sqrt 2) = 1.39837... versus pi/4, a ratio of 1.78046 before rounding to whole calls.
- `General-m threshold y* including odd m (paper statement)` (`signed.tex (page 3 panel)`): For every m >= 1, with p = sqrt(1-k/D), d = m mod 2 and y* the smallest root in [0, pi/(2m)] of cos(m y*) = ((1-p)/(1+p)) cos(d y*), a common exact code exists iff a = |E|s^2/2 >= y*. Sufficiency by an explicit two-rotation construction; necessity for even m from page 2 and for odd m by a monotonicity argument on cos S / cos z (paper proof). For m = 1 the root is pi/2; k = D costs nothing.
- `Small-error robustness bound (paper statement)` (`signed.tex (page 4)`): If the same channel has squared purification overlap at least 1 - eps at each sign and L <= pi/2, then sqrt(1 - (k/D)^2) <= sqrt(eps) + 2 sin^2 L. Explicitly not claimed optimal.
- `Sharp small-error coefficient (paper statement)` (`signed.tex (page 5)`): For even m and L, eps -> 0, every common memory satisfies sqrt(1-k/D) <= L^2/4 + sqrt(eps/2) + o(L^2 + sqrt eps), attainable up to integer rounding; if eps = o(L^4) and 1/D = o(L^4) the optimal saved dimension fraction is L^4/16 + o(L^4). Relies on an optimal-fidelity result cited to an arXiv preprint (Farber and Gour) or to page 11 of the companion 'Charge and otherness'.

*Where its own notes say more than the Lean or the computation supports.*

- There is no README. The subtitle 'A sharp causal test for a proposed gravity detector' frames the note as a gravity result, but the content is a quantum phase-query compression bound in a flat-space uniform electric field; the note itself states that it 'does not derive a coupling between physical beam area and compressed memory', so nothing about gravity is established.
- The page-1 panel calls the tan^4(L/2) criterion an 'Exact answer'; only the sufficiency construction is machine-checked (floating point, tolerance 1e-13, D <= 9, m <= 9). The converse, the odd-m case, the small-error bounds and the analyticity claim are paper proofs with no Lean and no exact check.
- The earlier ledger line 'Shared memory iff 1 - k/D <= tan^4(L/2)' drops the scope: it holds only for even m >= 2, one parallel layer, 0 <= L <= pi/2, known magnitude, two specified signs, exact recovery and the zero-field calibration condition.
- verification.log line 'Causal time-space area 1/2 attained for 8 finite walk grids' checks a discrete walk-area identity, not the continuum causal-area bound used in the proof.
- and 1 more, listed in `catalogue.json`.

## Computation and complexity

### gravity-complexity

**When is gravity inevitable? (curvature decision on constructed counter records, conditional equivalence with P=NP)**

Codex thread `01a26755`; 2026-12-11, files written 20:05 to 20:27.

*Question.* Is deciding whether every history compatible with a partially observed packet record gives positive curvature (in a proposed spherical model) as hard as an NP-complete problem, so that a polynomial-time decider exists exactly when P=NP?

*What it shows.* In Lean (finite combinatorics and real/rational algebra, no complexity theory): for a family C of 3-element subsets of Fin(3q), q>0, the constructed three-register unit-counter record has exactly two kinds of compatible history, so the possible early counts are 4q and, only when C has an exact cover, 0 (GravityEarly.spectrum); under the study's minimax squared-error prediction the unique optimal prediction is the uniform row K/n (GravityProjection.forced), the defined reading 12(k/n)^2 with n=6q is then 16/3 or 0, and every possible reading is positive iff C has no exact cover (GravityBridge.unavoidable). A second construction proves for any list of 3-clauses F that a calibrated two-path comparison value equals 3 on every feasible switch position iff F is unsatisfiable (TwoInputs.inevitable_gain), and Ambiguity.lean proves two determinant-placement rules give different readings (1 and 2) on the same raw data, so no predictor with any fixed oracle answers matches both. The step to 'polynomial-time decider exists iff P=NP' is a standard prose reduction from 3-dimensional matching (and 3-SAT) showing the constructed decision problem is coNP-complete; it is not formalized, says nothing new about P vs NP (which stays open), and the thread's own reviewer called it not a result about P=NP. Not shown: that nature uses the counter scheme, the minimax prediction rule or the curvature identification; the README's own consistency note gives two explicit counterexample rules that agree on all data, so the physical premise is left open.

*What it assumes.*

- Records are an added, constructed observation scheme: three registers of unit counters, each candidate packet hits one counter per register, early/late tags, no time stamps, a supplied valid baseline history.
- Curvature is identified with 12 u^2, u = k/n, through a classical Schwarzschild-type identity in the neutral spherical stationary exterior sector; this is an input, not proved.
- The common response k/n is forced only for the study's minimax squared-error prediction problem (n >= 2, fair k-step sign walk, placements including full concentration).
- Each history gets its own full-information optimal prediction; a single partial-record minimax prediction would use the maximum count instead.
- All P vs NP statements are prose reductions (Karp's 3-dimensional matching problem 17; 3-SAT for the phase route); P vs NP remains open; nothing assumes P=NP in Lean.
- The phase route needs a connected triple family, a calibrated detector (Dark.lean: unique up to one efficiency factor under the stated calibration) and a proposed coupling to the probe.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `GravityBridge.unavoidable` (`Bridge.lean`): For q>0 and any indexed family C of subsets of Fin(3q) each of size 3: every value y that is a possibleReading of C (some attainable early count k, some prediction optimal for that k, some position i with curvature = y) is strictly positive iff C has no exact cover. 'curvature' is the defined quantity 12(1 - symbol)^2 in a supplied advanced frame; its identification with r^4 times the Kretschmann scalar is stated as an outside input.
- `GravityBridge.invariant_spectrum` (`Bridge.lean`): Same hypotheses (q>0, all members of C have 3 elements): y is a possibleReading of C iff y = 16/3, or y = 0 and C has an exact cover. Each history is given its own full-information optimal prediction (actual count k), not one prediction from the partial record.
- `GravityBridge.reading (with GravityBridge.unique)` (`Bridge.lean`): For n >= 2 and the fixed weights D=(1,0,0), L=(0,2,1): a 3-coordinate prediction x is optimal for count k (score at every position <= best) iff x is the uniform field k/n*D, and then curvature x i = 12 (k/n)^2 at every position i.
- `GravityProjection.forced` (`Projection.lean`): For n >= 2, any set C of counts with an attained maximum K, any weight vectors D, L: a prediction x has worst-case score (sum over coordinates of expected squared error under a fair k-step sign walk at one unknown address) at most best n D L K for every k in C and every address iff x equals the uniform field K/n*D. The set C may be arbitrary (even undecidable) as long as its maximum is attained.
- `GravityCover.spectrum (and ambiguity_iff)` (`Cover.lean`): For 0 < m = 3q and C a family of 3-element subsets of Fin m: the totals k compatible with the cyclic unit-counter readings are exactly k = m, or k = 4q when C has an exact cover; hence the record is ambiguous (two different possible totals) iff C has an exact cover. classify lists every compatible history: the empty baseline or an exact cover with z=0, b=1.

*Where its own notes say more than the Lean or the computation supports.*

- The README title and 'Theorem' present four statements as equivalent to P=NP. Lean proves only finite exact-cover equivalences; the polynomial reductions from 3-dimensional matching and 3-SAT, the coNP-membership argument and hence the P=NP equivalence are prose. The equivalence is the standard fact that a coNP-complete problem is in P iff P=NP, applied to a problem the study constructed; the thread's own reviewer called it not a result about P=NP.
- Items 3 and 4 of the README theorem (computing the minimum and maximum curvature with attaining histories; choosing a smallest fixed set of extra packet measurements) have no Lean statement; they rest on prose in hardness.md and consistency.md and on exponential-time Python (records.py) for tiny instances.
- 'Curvature' in Lean is the defined number 12(1 - symbol)^2 in a supplied coordinate frame. The identification with r^4 R_abcd R^abcd in the neutral spherical stationary sector is a cited classical input, and the coupling from packet counts to geometry is the study's added observation scheme.
- 'What forces the formula ... derives the common response without imposing equalization' holds only under the chosen loss (minimax expected squared error), fair hidden signs and placement families that include full concentration at one address; Bridge's 'optimal' uses each history's actual count k, not one prediction from the partial record (audit.md concedes the two agree only when the count is determined).
- and 2 more, listed in `catalogue.json`.

*Replay.* 17 of 17 Lean files pass; 155 theorems in them.

### inevitability

**What every successful code must agree on (three-message channel, three-colouring and conditional P=NP equivalences)**

Codex thread `01a267af`; Dec 11 2026, 20:07-20:26.

*Question.* For a quantum channel built from a family of triples of inputs, which relative phases are forced in every perfect three-message code, and how hard is it to decide this or to compress the interior of such an experiment to its boundary behaviour?

*What it shows.* On paper, for a specific channel that splits each input over the triples containing it, a perfect three-message code exists exactly when the triple family has a proper three-colouring (equivalently, unit complex numbers summing to zero on each triple; equivalently, two mod-2 kernel vectors that together cover every input), and a two-message code exists exactly when the real incidence matrix has a nonzero kernel; the pentagonal prism (3 messages) and Petersen graph (2 messages) share every listed summary yet differ. Because graph 3-colourability (and, via Holyer, 3-edge-colourability of cubic graphs) is NP-complete, deciding three messages, deciding whether a phase equality is forced in every code, testing boundary equivalence, or computing a canonical minimum replacement is polynomial-time exactly when P=NP; this is a standard NP-hardness reduction and settles nothing about P versus NP. Lean checks only the finite gadget logic (not-all-equal triangle, clause gadget, single-switch law for arbitrary clause lists, probe completeness for relabelling-invariant relations) and the algebra (unit phases summing to zero force a common cube and are equivalent to a rainbow 3-colouring and to two covering parity vectors, for any connected triple family). The channel-to-phase derivation, the graph assembly, all complexity statements, the (3^n+3)/6-bit worst-case boundary-record bound, the 10^-6/m^2 stability bound and the same-spectrum 30-mode channel pair are written proofs, supported by exhaustive finite scripts on small cases.

*What it assumes.*

- The quantum channel is a modelling choice: each input's amplitude is split equally over the triples containing it, coherence between distinct triples is erased, one use, no reference system, exact equality of input diagonals required, perfect (zero-error) discrimination. The README calls the choice of interaction law an independent premise.
- Three-message results require the triple family to be connected and every label to occur; the two-message criterion is over the real incidence kernel.
- Lean scope: Inevitable.lean and Pairs.lean use Std only and prove finite gadget identities by decide plus short lemmas about arbitrary clause lists and arbitrary ternary relations; Phase.lean (Mathlib) proves the algebra for arbitrary connected ternary relations given unit-modulus zero-sum phases. Nothing about the channel, graph assembly, polynomial time or information bounds is in Lean.
- All complexity statements (NP-completeness, coNP-completeness of forced equality, P=NP equivalences, canonical minimisation under P=NP via hierarchy collapse) are hand proofs relying on 3-SAT NP-completeness, Holyer's theorem and standard circuit simulation.
- The (3^n+3)/6-bit lower bound is a worst case over all interiors with n exposed inputs (n >= 1), not a bound for every instance; it is a counting argument on paper.
- The stability theorem (error <= 10^-6/m^2 forces an exact code; impossible graphs reach order 1/m^2) concerns the flagged edge channel with exact old statistics; paper proof.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `Inevitable.test` (`Inevitable.lean`): For Booleans a, b, c (encoded as colours 0/1 in Fin 3), there exist three pairwise distinct colours i, j, k in Fin 3 with i different from a, j from b and k from c exactly when a, b, c are not all equal. This is the triangle 'not-all-equal' gadget, stated as an existential over colours, not over a graph.
- `Inevitable.detects` (`Inevitable.lean`): For colours x, y in Fin 3, the local detector condition (y is not 2, some colour avoids x, y and 2, and some colour avoids x, y and 1) holds exactly when (x = 0 and y = 0) or (x is not 0 and y = 1). Finite check by decide.
- `Inevitable.contract (with clauseLaw)` (`Inevitable.lean`): For any list F of three-literal clauses (literals are (Nat, Bool) pairs) and any switch value s, Extend F s (some Boolean assignment makes every clause gadget, built from three chained NAE triangles with existential private Booleans, extendable) holds exactly when s = false or F is satisfiable. clauseLaw is the per-clause version: the gadget extends iff s = false or one of the three literals is true.
- `Inevitable.oneEdge and Inevitable.inevitable` (`Inevitable.lean`): For any clause list F: some switch value s with Extend F s and colour of s different from the 'false' colour exists exactly when F is satisfiable; and every s with Extend F s has the 'false' colour exactly when F is unsatisfiable. These are immediate corollaries of contract; nothing about graphs, channels or running time is formalised.
- `Inevitable.complete (with recover and pin)` (`Inevitable.lean`): For n and two relations R, S on assignments Fin n -> Fin 3 that are invariant under any change of assignment preserving which positions are equal, R and S give the same answer on every palette probe (an injective palette map with two forbidden colours per port) exactly when R = S. This is the abstract form of the README's replacement theorem; the probe is a logical predicate, not a constructed graph. Uses Classical.choice.

*Where its own notes say more than the Lean or the computation supports.*

- The folder name and README opening ('Assume P=NP...', 'each algorithmic assertion implies P=NP in return', title 'A conditional theorem and its converse') present the work as being about P versus NP. The content is a hardness reduction: three-message feasibility reduces to and from graph 3-colourability, which is already NP-complete (Karp; Holyer for cubic edge-colouring). The P=NP equivalences are the standard consequences of NP-completeness and coNP-completeness. The README does say P versus NP is open.
- README says 'The Lean proof establishes the common cube and equivalence with three colors for arbitrary connected triple families.' True only after the channel has been reduced to 'unit complex numbers summing to zero on every triple'; that reduction (orthogonality, equal magnitudes, purity) is a written proof, not Lean.
- checks.md describes Inevitable.lean as covering 'single-edge equivalence, inevitability, recovery by a palette probe'. The Lean works in an existential extension semantics over Fin 3 and Bool; there is no graph, no edge, no adjacency and no running-time statement. oneEdge and inevitable are one-line corollaries of contract.
- The five-way equivalence in the README (P=NP; polynomial decision of three messages; of forced phase equality; of boundary replaceability; a polynomial canonical-minimum compiler) is proved only on paper in boundary.md; the minimisation direction relies on the polynomial-hierarchy collapse under P=NP and the converse on a hand case analysis that equal-pair boundary behaviour needs exactly five edges.
- and 3 more, listed in `catalogue.json`.

*Replay.* 3 of 3 Lean files pass; 27 theorems in them.

Earlier version of: consciousness/critical (later study on the critical binary exponent; cites inevitability/critical.md); minimum-recovery/critical-cover (later study; Obelisk-critical-cover.zip bundles copies of inevitability/Pairs.lean and paired.py).

### obelisk-native

**When the interior becomes unavoidable (Obelisk, 11 December 2026): shared setpoint records on triples of names, 3-edge-colouring, and an NP-hardness reduction for repairing one interior point**

Dec 11 2026, 20:33-20:54 (file mtimes); zipped as Obelisk-native.zip at 20:54.

*Question.* If the separate radial and vertical setpoint records of the three points A=(a,a), C=(a,b), B=(b,b) are imposed on many overlapping triples of names, when can every name be a cell rather than the swapped interior point (b,a), and how hard is it to decide whether a supplied assignment with one interior point can be repaired?

*What it shows.* On one meridian with a strict seed 0<a<b<=1, requiring the radial list [b,a,a] and vertical list [a,b,b] (up to order) on each specified triple of names forces every name onto one of the four corner points; Lean proves that an all-cell assignment exists exactly when the triples admit a 3-colouring with all three colours in every triple (equivalently two even binary covering vectors, or nonzero two-cell words commuting before and after the triality turn J2, or unit complex numbers summing to zero on every triple, the last two for connected systems). Lean also proves that a prescribed set of names can be exactly the interior set iff it is the intersection of two exact covers, that fixing one cover leaves a 2-colouring problem, and that the positive part of the existing remainder determinant equals (b^2-a^2)/4 exactly at interior names (5/64 at the sample a=1/2, b=3/4). The NP-hardness of deciding whether a supplied assignment with one interior name can be repaired to all cells (and hence 'polynomial iff P=NP') rests on a written graph-assembly proof plus Lean-checked gadget lemmas (Inevitable.contract, OneSite.eliminate, TwoSides.jointly/both_change) stated in an existential local-gadget semantics, plus Python checks on all 4,161 two-variable formulas with at most two clauses; the full reduction, its size bound and all complexity claims are not formalized. Nothing about whether P=NP is shown; the combinatorial core is the known NP-completeness of 3-edge-colouring cubic graphs (Holyer), with Petersen as the non-colourable example (D=1 versus D=0 for the pentagonal prism), and the bound D(H) <= floor(n/15) and local-extension statements are translations of Edmonds' matching polytope and Kaiser-Kral'-Norine, not new proofs.

*What it assumes.*

- Works on one fixed meridian with a strict seed 0<a<b<=1; the Rat examples use a=1/2, b=3/4. If a=b the experiment collapses.
- The 'added experiment' (imposing the same radial and vertical records on many triples of shared names) is new structure not supplied by the Obelisk primitives; the README says the primitives do not demand a network or any particular triple.
- Every name must occur in some triple (Endpoint.Used H); Join.lean further requires a connected triple system with at least one triple.
- The minimised quantity (sum of positive parts of remainder determinants) is an observable chosen in this folder; the chart only fixes its normalisation, and no physical process for reaching the minimum is given.
- NP-hardness and 'polynomial iff P=NP': the graph assembly, size bounds and complexity arguments are written proofs; Lean checks only the local gadget laws over arbitrary clause lists and the two-path lemma.
- repair.py exhaustive check covers only formulas with two variables and 0 to 2 ordered clauses (4,161 formulas: 4,157 satisfiable, 4 not); the two matched examples have 97 names and 62 records.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `Endpoint.native_iff_cover / Endpoint.native_iff_three` (`Endpoint.lean`): Over any ordered ring, for 0<a<b<=1, a fixed meridian theta, and a triple relation H on names in which every name occurs in some triple (Used H): there is a map p from names to depth pairs such that every triple of H carries the two records (radial depths a permutation of [b,a,a], vertical a permutation of [a,b,b]) with all three points Obelisk cells, iff there are two Boolean vectors with even sum on every triple that jointly cover every name, iff there is a map to Fin 3 giving three distinct values on every triple.
- `Overlap.supports` (`Overlap.lean`): Same hypotheses (0<a<b<=1, Used H). For any predicate S on names, there is an assignment satisfying the two records on every triple (interior points allowed) whose strictly interior names are exactly S, iff S = R intersect V for two exact covers R, V of H (each triple meets each cover in exactly one name).
- `Overlap.fixed_side` (`Overlap.lean`): For a fixed exact cover R of H: an exact cover V disjoint from R exists iff there is a Boolean labelling c such that, on each triple, the two names outside R receive different labels (a 2-colouring of the residual edges).
- `FormOverlap.on_record (with FormOverlap.contribution, FormOverlap.sample)` (`FormOverlap.lean`): Over Rat, 0<a<b<=1, Used H, any f satisfying the records on every triple, and any chart reading (u,v) of the point at name i (Reads from ObeliskV6.Bridges.FormBoundary): the remainder determinant at that point is positive iff the point is strictly interior, and max(4 det, 0) equals b^2-a^2 if the depths are (b,a) and 0 otherwise. sample: at the locked examples the determinants are -5/64 (sampleCell, reading (3/4,0)) and +5/64 (sampleInteriorPt, reading (1/2,0)). The minimum-sum identity (b^2-a^2)/4 * D(H) is assembled in prose from this and Overlap.supports.
- `OneSite.eliminate / OneSite.unavoidable / OneSite.edge_iff` (`OneSite.lean`): At a=1/2, b=3/4: edge i j (some third point completes an all-cell record with positions i, j) holds iff i != j. For any list F of 3-literal clauses, with base F s defined by existentially chosen local triangles per clause corner (fresh choices per occurrence, the Inevitable.clauseGraph semantics), there exist s and t with finalRecord F s t and t a cell iff F is satisfiable; and every such t is the interior sample point iff F is unsatisfiable. finalRecord F false inside always holds (the supplied witness).

*Where its own notes say more than the Lean or the computation supports.*

- The bold headline 'Deciding whether that repair is possible takes polynomial time if and only if P=NP' is a restatement of NP-completeness; the NP-hardness direction rests on a written graph-assembly proof. The Lean (OneSite.eliminate, TwoSides.jointly) works in an existential local-gadget semantics where each clause corner chooses fresh private colours, not on one explicit shared network of named records; the explicit assembly, the counts 7+2k+13m vertices / 11+3k+24m records, and all complexity arguments are prose (the README says so in its last section, but the headline and 'Inspect the reduction (TwoSides.lean)' link suggest more).
- The boxed D(H_F) = 0 (satisfiable) / 1 (unsatisfiable) and 'the answer is exactly zero or 5/64 regardless of the number of clauses' are not Lean theorems; they combine the prose reduction with FormOverlap.on_record and Overlap.supports.
- 'Every one of the nine ordered readings at any single vertex extends' and the bound D(H) <= floor(n/15) are translations of Edmonds' matching polytope theorem and Kaiser-Kral'-Norine; no Lean or computation beyond the Petersen/prism enumeration supports them (the README credits the sources).
- 'A second derivation inside Obelisk' (Join.lean) proves only equivalence of feasibility between the record problem, two-cell word readings and unit phases; it gives no algorithm or physical computation (README itself states this).
- and 2 more, listed in `catalogue.json`.

*Replay.* 10 of 10 Lean files pass; 83 theorems in them.

Later version of: inevitability (Dec 11 20:26; direct predecessor: Inevitable.lean, Pairs.lean, Phase.lean, switch.py and switch.log are byte-identical, and README/triality text link to ../inevitability/. This folder recasts its phase-code question in Obelisk cell geometry and adds Endpoint, Overlap, FormOverlap, OneSite, TwoSides, Join).

### obelisk-self-study

**Obelisk examines its own search (what a partial probe search may forget)**

Codex thread `01a26fb9`; 2026-12-13 10:53-10:56.

*Question.* When can a partial search for a smallest separating set of probes (the exact probe selector in Obelisk Local 1.3.0) forget how it reached its current position without changing which future additions succeed?

*What it shows.* In Lean (core only, 3 theorems, standard axioms): for any family E of required probe sets in which no member contains another (Irredundant), two selections have the same success under every future addition exactly when they hit the same members of E (ObeliskSearch.memory_iff); a corollary shows that for one mandatory pair of alternatives per index every subset of indices needs its own record (independent_lower_bound); and a graph lemma (Cut.read_bit) shows that, given a crossing matching with independent left ends and no off-diagonal cross edges, one suffix test reads one chosen bit of the prefix. By hand plus enumeration it argues a 2^m lower bound on live records for any fixed-order exact dynamic program on a subdivided complete graph with 2m primary probes (enumerated only for m=2: minimum 4 distinct rows over all 384 balanced cuts), and gives the standard SAT-to-hitting-set reduction showing a general polynomial exact minimum selector would decide SAT; P vs NP is explicitly left open. Exact computations: a prototype dynamic program agrees with the shipped selector and truth-table SAT counts on 448 formulas and 250 random relations, and component grouping cuts the 48-probe example from 708,588 peak states to 4. Negative result: a pre-registered greedy ordering rule lost to the input order on 128 new seeded formulas (worse peak on 68, better on 55, tie 5). Not shown: any time lower bound, anything about adaptive or algebraic algorithms, and no formal link between the Lean abstractions and the Python selector.

*What it assumes.*

- memory_iff requires the family to be irredundant (no member contained in another); a finite family must first be pruned of duplicates and supersets.
- Success means hitting every member of the family; future actions may only add probes (update is set union).
- The 2^m barrier applies only to fixed-order exact representations that preserve every suffix decision; it leaves adaptive algorithms, algebraic methods and searches needing only one optimum open, and the README states it gives no time lower bound.
- The barrier's counting step is hand-written; the exhaustive check covers only m=2 (384 balanced cuts, minimum 4 distinct nonzero suffix rows, maximum 12).
- The SAT reduction is standard (hitting set / exact cover style); the installed endpoint is capped at 12 probes, so it cannot bear on asymptotic claims; P vs NP is stated as open.
- Agreement checks are on finite samples: 256 two-variable clause subsets, 64 + 128 seeded six-variable formulas (SAT counts 95, 53, 105), 250 random relations, 1,024 five-probe graphs; the 48-probe experiment ran only in the prototype.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `ObeliskSearch.memory_iff` (`Continuations.lean`): For any types P (probes) and I (indices), any family E : I -> (P -> Prop) that is irredundant (for every i different from j some probe lies in E j but not in E i), and any two selections s, t: s and t have the same future (for every added selection u, s∪u hits every E i iff t∪u does) if and only if for every i, s hits E i iff t hits E i. No finiteness assumed; Irredundant is a hypothesis.
- `ObeliskSearch.independent_lower_bound` (`Continuations.lean`): Take probes I x Bool and the family pairs i = {(i,false),(i,true)}. For any record function on selections that is valid (equal records imply same future for this family), if the records of select a and select b agree (select a picks (i,true) for i in a), then a and b agree at every index. So a valid record is injective on subsets of I, giving at least 2^|I| records; the cardinality count itself is not stated in Lean.
- `Cut.read_bit` (`Continuations.lean`): For a symmetric loopless relation A on V, a 'before' predicate (the cut), and maps L, R : I -> V with every L i before the cut, every R i after it, no A-edge between any two L's, and A (L i) (R j) iff i = j: for any bit vector b and index j, the selection 'every past probe except the L i with b i false, plus every future probe except R j' covers every A-edge iff b j holds. This is the single-bit read used in the 2^m fixed-order barrier; the graph construction and the counting to 2^m are by hand in README.md.
- `ObeliskSearch.isolate` (`Continuations.lean`): Helper: for irredundant E, adding every probe outside E i to s succeeds iff s already hits E i.

*Where its own notes say more than the Lean or the computation supports.*

- The earlier ledger (results-codex.md, row 'Restricted lower bounds') credits the fixed-order barrier >= 2^m to ObeliskSearch.independent_lower_bound and marks it L. That theorem concerns the independent-pairs family, not the subdivided complete graph; the barrier's Lean content is only the single-bit lemma Cut.read_bit, and the graph construction, matching and count to 2^m are hand argument (README says this itself). The artifacts.md line '>= 2^m barrier | L' overstates in the same way.
- README says the retained record 'also determines how any two selections compose'; this is not proved in Lean.
- The equivalence is proved for abstract predicate families; the step from Obelisk's rows/probes/targets to the conflict family E (removing duplicates and supersets) and the dynamic program's correctness are argued in prose and tested in Python, not formalized.
- The component-grouping rule ('peak and expansions can only decrease or stay equal') is a hand argument checked on 1,024 five-probe graphs and 128 formulas, not a Lean theorem.
- and 1 more, listed in `catalogue.json`.

*Replay.* 1 of 1 Lean files pass; 5 theorems in them.

## Quantum foundations

### fusion-turn

**What the fusion boundary tells a turning sensor (with companion: What loses its symmetry?)**

Codex thread `01a2677b`; Dec 11, 2026, 18:33 (Turn.lean) to 20:15 (SHA256SUMS); README and SYMMETRY.md last edited 20:07.

*Question.* For a sensor whose angular response is a nonnegative first harmonic a + x cos phi + y sin phi, how large can the left-right difference be given the front and back readings, and how does that relate to the determinant of Obelisk's pairing operator; and, separately, when can a balanced binary trace be decoded above chance?

*What it shows.* Turn.lean (8 theorems, imports main's ObeliskV6.Analysis.Substrate.PairingSpace) proves that for a point p = (a, x, y) with readings F = a+x, B = a-x, L = a+y, R = a-y, the identity 4FB - (L-R)^2 = 4 det(pairingOp p) holds for every p; under the admissibility hypothesis (a >= 0 and a^2 >= x^2 + y^2) this gives (L-R)^2 <= 4FB with equality exactly when a^2 - x^2 - y^2 = 0; for every nonnegative F, B both signs of L-R = +-2 sqrt(FB) are attained on that boundary; F, B are the diagonal of pairingOp p and L, R are the diagonal after conjugation by the Ising recoupling matrix; and the two full-contrast scenes are twice the recoupled channel projectors. Symmetry.lean (6 theorems, plain Mathlib) proves that for two fair binary signs with agreement probability p, the joint law is invariant under flipping one sign alone iff p = 1/2, and some fixed decoder beats chance iff p != 1/2; it also proves every balanced joint law has this one-parameter form, and that a deterministic mirror-odd action vanishes at a mirror-fixed input. Not shown: any trigonometric statement (only the polynomial form of the half-angle identity for a unit vector), any physical or biological fusion process, any physical spinor or quarter-turn (the change of pairing is a reflection x<->y), and anything about symmetry breaking of the project's named exchanges (SYMMETRY.md's own correction says the coordinate-flip group differs from them). The bound fails for responses with a second harmonic, which the README notes with an example.

*What it assumes.*

- The sensor model is an added assumption: a first-harmonic response a + x cos phi + y sin phi; a response with a second harmonic, e.g. (1+sin phi)^2, violates the bound.
- sharp_bound and nonnegative require admissibility: a >= 0 and a^2 >= x^2 + y^2.
- The change of pairing (repair, conjugation by the recoupling matrix) swaps x and y; it is a reflection, not a physical quarter-turn; the half-angle sign flip is a feature of the parametrization, not a measured spinor.
- The identification of the sensor's readings with Ising channel data uses the project's recoupling convention from PairingSpace.lean; it is a representation, not a physical claim.
- Symmetry.lean assumes both binary variables are individually balanced (probability 1/2 each); advantage_iff and flip_iff are stated for the one-parameter family mass p (p any real in those two theorems).
- The coordinate-flip group in Symmetry.lean is different from Obelisk's two named exchanges; the folder's own correction says the theorem says nothing about symmetry breaking of those.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `ObeliskTurn.contrast_identity` (`Turn.lean`): For every p : Spin3 (no hypotheses), 4*front p*back p - (left p - right p)^2 = 4*det(pairingOp p), where front/back/left/right are a+x, a-x, a+y, a-y.
- `ObeliskTurn.sharp_bound` (`Turn.lean`): If p is admissible (0 <= a and spin3Law.norm p = a^2 - x^2 - y^2 >= 0), then (L-R)^2 <= 4FB, and equality holds iff spin3Law.norm p = 0.
- `ObeliskTurn.attainable` (`Turn.lean`): For any reals f, b >= 0 and t with t^2 = 1 there is an admissible p with norm 0, front p = f, back p = b and left p - right p = 2 t sqrt(f b).
- `ObeliskTurn.two_pairings` (`Turn.lean`): front and back are the (0,0) and (1,1) entries of pairingOp p; left and right are the (0,0) and (1,1) entries of recoupling * pairingOp p * recoupling (the Ising change of pairing, which swaps x and y).
- `ObeliskTurn.nonnegative` (`Turn.lean`): If p is admissible and c^2 + s^2 = 1, then a + x c + y s >= 0.

*Where its own notes say more than the Lean or the computation supports.*

- The title 'What the fusion boundary tells a turning sensor' and the phrase 'fusion boundary' suggest a physical fusion process; the Lean only proves algebraic identities about the linear readings of a point in Spin3 and the existing pairingOp; the link to Ising fusion is by naming the coordinates (chanOne, chanPsi, recoupling). The README's own scope note concedes this.
- README says Turn.lean 'checks the polynomial form of the half-angle relation'; quadratic_read is only the polynomial identity for a unit vector (u,v); no statement about angles or cos/sin of phi is proved.
- README says 'Lean 4.36.0 passed with warnings treated as errors'; check.txt records only the #print axioms lines for the 8 theorems, not a Lean version or command log.
- SYMMETRY.md heading 'A precise sense in which memory loses a symmetry' and the theorem phrased about 'memory': the Lean is a statement about a one-parameter probability table on two fair bits; it has no notion of memory, write, read or time. The prefatory correction and otherness/CORRECTIONS.md ('Symmetry breaking is information' judged 'Too general') downgrade the interpretation.
- and 1 more, listed in `catalogue.json`.

*Replay.* 2 of 2 Lean files pass; 14 theorems in them.

### light-inquiry

**What the light leaves out (light, energy and information inquiry; audit of a ChatGPT free-energy claim)**

Codex thread `01a2677b`; Dec 11 2026, about 17:43-20:15 CST (files dated 17:46-20:09).

*Question.* Does the boundary (graph) structure of permitted comparisons by itself fix the free energy lost when a distinction is erased, in particular the ChatGPT proposal that the largest reference-assisted loss of a binary overlap reduction is k_B T beta_1 ln 2?

*What it shows.* A philosophical and historical essay (INQUIRY.md, 12 bridge notes, 12 history notes) plus three paper-proof chapters and an audit. The audit judges the ChatGPT claim conditional: for a finite-dimensional inclusion B in R with trace-preserving conditional expectation E, T>0 and a Hamiltonian with E(H)=H, the state free-energy drop equals k_B T D(rho||E rho), its reference-assisted supremum is k_B T ln I_c(E) (by Gao-Junge-LaRacuente Thm 3.1, an external result), and I_c = 2^beta_1 only if the represented labels fill at least one entire parity class; otherwise ln max_y |C_y|; the graph alone does not imply this. Negative results: a state free-energy difference does not determine actual dissipation or writing cost (an explicit two-state register model gives identical visible trajectory laws with mean work 0.483 vs 1.174 k_B T for the same write), and the free-energy identity fails by up to ||H - EH|| if E(H) != H. Side results: two six-line spectra with disjoint support that agree on total energy, photon number and CIE XYZ (exact rational check). Not shown: any Lean formalization of the entropy, index, positivity or thermodynamic steps; no independent review (self-review plus sibling agents); no claim about consciousness or ontology follows.

*What it assumes.*

- Finite-dimensional unital star algebras B in R with a faithful trace and the trace-preserving conditional expectation E; relative entropy in nats.
- Positive temperature and the same Hamiltonian before and after with E(H)=H (with references, the joint Hamiltonian must be fixed by the amplified expectation); otherwise an exact correction Tr rho(H - EH) of size up to ||H - EH|| appears.
- Complete index equals 2^beta_1 only when the represented edge labels of equal vertex parity fill at least one entire class; otherwise the bound is ln max_y |C_y|. A graph alone does not imply this (for K_{3,3} under the binary comparison rule b = 0 although cycle rank is 4).
- The supremum-equals-log-index step relies on an external theorem (Gao, Junge, LaRacuente, arXiv 1909.01906v3, Thm 3.1) applied at each finite amplification; not reproved or formalized.
- The result concerns a defined change of state only; it gives no law for actual dissipation, power, or the cost of writing/making the state (shown false as a general inference in synthesis/03 by a two-state register model).
- The adaptive-record indistinguishability theorem in synthesis/01 needs every allowed instrument outcome to preserve the visible algebra (closure condition (1)).
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `Boundary.adaptive_equal` (`checks/Boundary.lean`): For arbitrary types of states S and tests A, a finite binary decision tree (Probe) evaluated by summing a real readout over leaves after applying branch maps push a b: if readout factors through a map view (readout (view s) = readout s) and view is closed under branching (view (push a b (view s)) = view (push a b s)), then two states with view s = view u give the same value for every tree. Purely algebraic; no positivity, probability or matrix structure.
- `Boundary.identifiable_iff` (`checks/Boundary.lean`): For an idempotent map view : S -> S and any function f : S -> Y, f factors through view (f = g o view for some g) if and only if f is constant on states with equal view. Elementary; depends on no axioms.
- `Boundary.radius_lower` (`checks/Boundary.lean`): For reals x, width, err: if |x| <= err and |x - width| <= err then width <= 2*err (an estimator that cannot tell endpoints 0 and width apart has error at least width/2).
- `Boundary.radius_upper` (`checks/Boundary.lean`): For reals with 0 <= loss <= width, |width/2 - loss| <= width/2 (the midpoint estimate attains the half-width bound).

*Where its own notes say more than the Lean or the computation supports.*

- README calls synthesis chapters 1-3 the chapters that 'contain the proofs'; they are paper proofs by Codex agents, cross-checked only by sibling agents (AUDIT.md: self-review, no independent peer review). The key step (supremum = log index) is imported from Gao-Junge-LaRacuente, not proved here.
- The four Lean theorems are elementary (function factorization through an idempotent view, equality of a tree-shaped real sum, two linear inequalities). They encode none of the matrix, entropy, index or thermodynamic content; AUDIT.md says this explicitly, but the inquiry's framing ('a rigorous impossibility') reads stronger than what is machine-checked.
- The free-energy claim k_B T beta_1 ln 2 appears throughout the essay framing, but the folder's own verdict is that it holds only under a named extra input (an entire parity class represented, E(H)=H, fixed temperature and Hamiltonian); the README's 'Revised edition' banner also withdraws an earlier priority claim about temporal succession.

*Replay.* 1 of 1 Lean files pass; 11 theorems in them.

## Composition

### admissible-operations

**Which operations does a charge determine? (admissible operations: exchange, self-distributivity, absorption, shared outcome)**

Codex thread `01a26d94`; 2026-12-13 06:46 to 09:18 (file times).

*Question.* In the completed binary comparison model, which deterministic responses of a target to a controlling charge are forced by stated comparison tests, and which extra premises (self-distributivity, no absorption, name independence, a one-bit experiment) are needed to single out the exchange rule F_q(x) = x + B(x,q)q?

*What it shows.* Working in the completed binary model (a nondegenerate alternating bilinear form B over the two-element field, reports added by XOR), a written proof classifies every deterministic response F_q on active targets that passes 'no new witness' and 'positive comparisons survive' as F_q(x) = x + e(q)B(x,q)q with one free bit e(q) per controller; under name independence the bit is constant, so the only rules are identity everywhere or exchange everywhere. Follow-up notes show (written proofs, with Lean only for finite encodings and abstract steps) that among the nine name-independent rules left by confinement, left self-distributivity leaves exactly controller-projection, target-projection and exchange; that under the extra operational reading 'B(q,x)=1 iff F(q,x) differs from x', in dimension at least 4, self-distributivity is equivalent to (no new witness and no absorption) and to exchange; that one final comparison bit after two interactions on four pairwise-positive charges identifies exchange within the nine-rule class; that overwrite and exchange have the same exact recovery cost (N/2+1 side states) with fixed-controller and simultaneous records swapped; and that a symmetric unordered result on a positive pair is {a,b} or {a+b,a+b}. Negative results: bare inequality does not select a rule (reflection versus XOR on seven names share the same change table but only reflection is self-distributive; a four-name pair rule changes pairs without agreement), a static comparison table permits overwrite, and reversibility cannot replace confinement. Not shown: nothing is derived from bare otherness; the general-dimension classification, span argument and nine-rule reduction are not in Lean; the structure is a known symplectic quandle (Navas-Nelson) and no novelty is claimed.

*What it assumes.*

- Everything is inside the completed binary model: a nondegenerate alternating bilinear form B over GF(2) on a nonzero space, reports added by XOR, identical profiles identified. The README states bare inequality does not supply this completion.
- Responses are deterministic, active (nonzero) outputs for active targets; tests 'no new witness' and 'positive comparisons survive' are imposed specifications, not derived.
- The constant-bit result needs name independence (equivariance under all comparison automorphisms); then identity and exchange both remain, and one observed change is needed to pick exchange.
- The self-distributivity classification assumes left self-distributivity as an added compositional/physical requirement; the nine-rule reduction assumes name independence and confinement to the span of the inputs.
- The equivalence SD <=> (no new witness and no absorption) <=> exchange assumes the operational reading M (B(q,x)=1 iff F(q,x) differs from x) and dimension at least 4; it fails in a single binary plane (returning the controller satisfies M and SD).
- The one-bit test needs four pairwise-positive charges (dimension at least 4) or the plane variant; the bit is a prediction, no experimental bit was supplied, and computing it from the exchange rule would be circular.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `Probe.twoTests` (`Probe.lean`): Finite encoding only: charges q,x,z are the codes 1,2,4 with XOR as addition and only the pair (1,2) positive. For each of the nine rules act s p (on distinct inputs return controller, target or XOR, with choice s on silent pairs and p on positive pairs; equal inputs return the input), self-distributivity holds at q=1, x=2 for both y=4 and y=5 iff (s,p) is (controller,controller), (target,target) or (target,sum). Proved by decide.
- `Probe.oneTest` (`Probe.lean`): Same nine-rule encoding: self-distributivity at q=1, x=2, y=5 together with the left output being neither 1 nor 5 holds iff s = target and p = sum, i.e. the exchange rule. Proved by decide.
- `Probe.oneBit` (`Probe.lean`): In a 4-bit paired basis (1,2),(4,8) with q=1, x=2, y=7, t=11 (Probe.setup checks all six pairs are positive), the reading B(t, q acting on (x acting on y)) is 0 iff the rule is exchange (s = target, p = sum), among the nine rules. Only this fixed representative is checked; the claim for every dimension at least 4 is a written argument.
- `Collision.exclude` (`Collision.lean`): For any type D and binary operation f satisfying left self-distributivity f q (f x y) = f (f q x) (f q y): if f q y = y, f x y is x or z, f q z is q or w, q is not y and w is not y, then f q x is not q (no absorption). The case split on outputs (which in the README comes from the span argument in a binary space of dimension at least 4) is supplied as hypotheses.
- `Collision.silence` (`Collision.lean`): For any self-distributive f: if q and x both fix a (f q a = a, f x a = a), then f (f q x) a = a. Abstract form of 'self-distributivity implies no new witness' under the reading fixed = silent.

*Where its own notes say more than the Lean or the computation supports.*

- README opening says 'Here we derive the complete turn on active targets'; the derivation is a written proof inside an already completed binary model with two imposed tests, and the README itself says bare inequality does not supply this completion. None of the main README classification is in Lean; it is checked by check.py only for 2 and 4 bits.
- Persistence.md answers its title 'Can otherness survive without a preservation axiom?' with 'Yes', but only under an added self-distributivity law plus dependence on both inputs (or an external one-bit experiment) and name independence; the Lean covers only the nine-rule table on fixed codes.
- Collision.md and Absorption.md cite Lean for the collision/absorption steps, but the Lean lemmas take the span-argument outcomes as hypotheses; the dimension-at-least-4 equivalence is a written proof.
- Outside the folder: SYNTHESIS_72H_2026-12-14.md (main repo, untracked, near line 512) says the folder 'proves F_q(x) = x + B(x,q)q satisfies self-distributivity iff no-absorption for dim >= 4'; the equivalence needs the operational reading M and no new witness (or name independence), is a written proof, and is not in Lean.
- and 1 more, listed in `catalogue.json`.

*Replay.* 4 of 4 Lean files pass; 16 theorems in them.

Later version of: Otherness-Departure.zip contains an older admissible-operations/README.md (6542 B, Dec 13 07:06) and the same Persistence.md; the folder README was revised at 09:18 and adds links to Collision, Absorption and Shared..

### codex-composition-audit

**Obelisk across Codex sessions: joint-import (composition) check, three interface theorems, and a verification/session census**

Codex thread `01a267ee`; Dec 13 2026, about 07:20-07:34 Chicago time (file times); part of Codex thread 01a267ee ('Identify foundational obelisk theorems', Dec 11 19:47 to Dec 13 14:33).

*Question.* Do the separately compiled Obelisk research packages (minimum-recovery, otherness, forcing, memory, propagation) build together in one Lean environment over the deterministic recovery theorem, what do their interfaces actually connect, and do all recorded checkers and archives still pass?

*What it shows.* One Lean file (Interfaces.lean) proves three small theorems in a joint environment of 37 modules drawn from sibling worktree folders: (1) for any comparison table and any postprocessing of the static comparison and the plan's full answer function, whether an evaluation plan asked anything cannot be recovered (because the plan that asks one entry and takes the same branch either way has the same answer function as the constant plan); (2) on a positive edge D a b = true the comparison-based join reading is unchanged when the table is conservatively extended with recipe-named profiles; (3) on a positive edge, a record that already contains the two plans' trace bits recovers their OR. The audit found and repaired a real name collision (Occurrence.opposite/first duplicated between the plan and pair-view packages; the plan helpers were renamed askNegated/firstQuery in minimum-recovery/occurrence), after which the 37-module build passed on main commits b52ee004 and bccd86d3. The rest is records: two full native builds of main by the agent (21,194 and 21,202 jobs, audit CLEAN, check ALL PASSED), volume II-IV rebuilds (63 groups, 592 module occurrences PASS), 78 entry-point replays exiting 0 plus one MISSING shell entry point, 116 ZIPs with intact containers, and an indexed census of 605 project Codex threads through 07:21 Dec 13. It does NOT prove any theorem linking the cited studies to one another; the interface table summarises results proved elsewhere, and it does not establish novelty or physical content.

*What it assumes.*

- The three theorems depend on modules from sibling folders of obelisk-v6-wt (minimum-recovery/occurrence, presence, visibility, realization, recursive-otherness, four-probes; forcing; otherness; Otherness-Propagation; memory-from-composition; memory-without-readout; charge-separation; Otherness-Invariant) and on a built obelisk-v6 checkout (Obelisk.recovery_iff_constant_on_fibres). The folder cannot be compiled on its own.
- Theorems 2 and 3 require a positive edge D a b = true.
- The 'trace' bit in theorem 3 is an explicitly added record coordinate (Occurrence.record = (answer, asked)); nothing identifies it with physical time or a physical event.
- The collision repair renamed helpers in a sibling folder (minimum-recovery/occurrence/Occurrence.lean: askNegated, firstQuery); this folder records the repair but does not contain the edited file.
- All build and replay results are logs produced by the Codex agent on Dec 13; they were not re-run in this cataloguing. One ledger row (joint-record-memory/check.sh) is MISSING; the Python checker for that package passed instead.
- ZIP integrity (archives.tsv) checks containers only, not compilation.
- and 2 more, listed in `catalogue.json`.

*Main theorems.*

- `CodexCompositionAudit.occurrence_cannot_follow_from_static_postprocessing` (`Interfaces.lean`): For any type A, any Boolean comparison D : A → A → Bool, any a b : A and any function postprocess taking the term comparison (pair D) and a plan's full answer function to any type R: the map p ↦ postprocess(pair D, answers p) does not recover Occurrence.asked p (whether plan p performs any query). No extra hypotheses; the proof uses that the plan `ask a b (out false) (out false)` has the same answer function as `out false`. Axioms: propext, Classical.choice, Quot.sound.
- `CodexCompositionAudit.old_edge_join_survives_extension` (`Interfaces.lean`): If D a b = true, then for all Booleans x y the join reading computed in the extended table Presence.extend D q (old names plus profiles named by recipes q) on (inl a, inl b) equals the join reading in D on (a, b); both equal x || y. Axiom: propext.
- `CodexCompositionAudit.joined_occurrence_from_tagged_plans` (`Interfaces.lean`): If D a b = true, then from the pair of records (run D p1, asked p1) and (run D p2, asked p2) of two plans, the Boolean asked p1 || asked p2 is recoverable (decoder: joinReading D a b applied to the two trace bits). The trace bits are part of the record by definition (Occurrence.record), so this shows only that the comparison-based join computes OR on a positive edge. Axiom: propext.

*Where its own notes say more than the Lean or the computation supports.*

- The section 'What composes' and its six-row interface table read as a composition result, but only three theorems are proved in this folder. The other rows (Presence, PairViews, Cohen forcing, memory quotient, common cuts, propagation confinement and three-cycle, entropy, detector counterexample, geometry) summarise results proved in sibling folders; the joint build shows only that 37 of those modules compile together without name clashes. No theorem links them.
- The entropy, detector-counterexample and geometry rows are not among the 37 modules of the joint build at all; they rest on separate replays recorded in verification.tsv.
- 'shows the join recovers the OR of two supplied trace bits': the trace bits are fields of the record by definition, so the recovery is by construction; it says nothing about detecting physical occurrence (the README's own third column admits the output has the same information as the Boolean join).
- 'Native v6 full gate' refers to builds of main run by the Codex agent in a detached worktree, not CI or an independent human run.
- and 1 more, listed in `catalogue.json`.

*Replay.* 0 of 1 Lean files pass; 0 theorems in them. Not passing: `Interfaces.lean` (missing-import).

### composition-cost

**The cost of enacting a constructed charge (Flat Price, Double-Cost 2w-1, Three-Plateau, Bounded Drive, Control Capacity)**

Codex thread `01a26737`, `01a26848`; Dec 12, 2026, 21:10-21:16 (Chicago); Lean files 21:12-21:13, README and SHA256SUMS 21:16.

*Question.* Does a constructed (XOR-composed) charge label cost more to enact physically than a primitive one, and if so, how much in pulses, error and drive time, given a fixed set of directly drivable Pauli axes?

*What it shows.* Symmetry alone sets no price: any price on nonzero labels of a nondegenerate alternating F2 space that is invariant under all transvections is constant (Lean, Cost.flat), so a cost difference must come from which axes the apparatus can drive. In a written (not Lean) proof for n-qubit Pauli rotations driven by pulses exp(i theta P_s (x) H) on installed axes S, with arbitrary auxiliary systems but non-adaptive axis order, the README argues that fewer than 2w-1 pulses cannot beat process fidelity 1/2 with the quarter-turn about v (w = fewest installed axes summing to v), that 2w-1 suffice when the running partial sums anticommute with the next axis, plus three diamond-error plateaus (1/sqrt2, 1/2, 0) for a chain family, a drive-time bound JT >= w/2, and an asymptotic menu-design cost K(n,M) = (4+o(1)) n / log2(M/n). Lean checks only the algebraic pieces: the flat-price lemma, the transvection sandwich identity, a label-level count that k positive additions give a word of 2k+1 transvections, the counting lemma behind the peeling step, and the Cauchy-Schwarz matching estimate; the Pauli/unitary model, the fidelity bound, Edmonds' matroid partition step, the plateaus, the drive bound and the asymptotics are paper proofs backed by small numerical checks (F2^4 enumeration, chains up to 4 axes, 1,000 random circuits, hub targets up to 6 qubits). The project's own audit later found that under the README's own assisted model every finite-w target costs exactly 2w-1, so the README's remark that other menus may need more pulses is wrong; nothing here derives the Pauli interpretation, the control menu, or a time unit from otherness.

*What it assumes.*

- The signed quantum interpretation (labels in F2^{2n} as Hermitian n-qubit Paulis, B as the commutation sign) is assumed, not derived; the README states that interpretation, finite dimension and the control menu are not derived from the primitive.
- Cost model: a fixed, non-adaptive sequence of data axes from the installed set S, each pulse exp(i theta P_s (x) H) with H Hermitian and H^2 = I; arbitrary auxiliary dimension, fixed purified auxiliary input, free auxiliary unitaries between pulses, discarding, and classical mixtures of such words are allowed. Excluded: free operations on the data, general joint Hamiltonians, postselection, outcome-dependent choice of later axes.
- w = w_S(v) is the fewest installed axes whose XOR is v (infinite if none); it ignores order, phase and angles.
- The fidelity figure is process (Choi-state) fidelity, the squared overlap with the pure target Choi state, not average input fidelity; the target is the quarter-turn R_v = (I + i P_v)/sqrt2.
- The exact 2w-1 upper bound in the README is stated under the anticommuting-partial-sums condition; the later audit removes that condition within the assisted model (prose).
- Three-Plateau diamond-error values are stated for the chain family only.
- and 5 more, listed in `catalogue.json`.

*Main theorems.*

- `Cost.flat` (`Prices.lean`): Let V be a module over ZMod 2 with an alternating, nondegenerate bilinear form B, and turn B q x = x + B(x,q) q. Any function price : V -> Y with price (turn B q v) = price v for all q, v takes the same value on any two nonzero x, y. No finite-dimension hypothesis; proof uses the copied lemma Separation.transitive (two turns carry any nonzero vector to any other).
- `Cost.sandwich` (`Prices.lean`): For alternating B over ZMod 2 and any q, v, x: turn_q(turn_v(turn_q x)) = turn_{turn_q v}(x), i.e. conjugating a transvection by a transvection gives the transvection about the moved vector.
- `Cost.costUpper` (`Prices.lean`): For alternating B and an axis predicate S: if v is reached from one axis in S by k steps, each adding an axis q in S with B(current, q) = 1 (inductive Grow B S k v), then the transvection turn B v is a word of length 2k+1 in the grammar Word (atom = one turn about an axis in S, wrap = conjugate an existing word by a turn about an axis in S, adding 2). This is the unsigned label-level (F2 symplectic) count, not a statement about unitaries or signs.
- `Cost.peel` (`Packing.lean`): Pure counting lemma: for a finite set s of positions, any function r : Finset E -> Nat with r(empty) = 0, any predicate contains with not contains(empty), |s| + 2 <= 2w, and w <= r(T) + 1 whenever T is a subset of s with contains(T), there is T within s with not contains(T) such that every A within s \ T satisfies |A| + 2 r(T) <= 2 r(T union A). r is not required to be a matroid rank; the link to the quotient rank and to Edmonds' partition theorem is in prose.
- `Cost.matching` (`Match.lean`): For finite index types I, J, injective maps x : I -> Q and y : J -> Q into an additive group, a finite set R of pairs with x i + y j = 0 for each (i,j) in R, and real weights a, b with sum a_i^2 = 1 and sum b_j^2 = 1: the sum over R of a_i * b_j is at most 1 (R is forced to be a partial matching, then Cauchy-Schwarz).

*Where its own notes say more than the Lean or the computation supports.*

- Section titles present five 'Theorems' (Flat Price, Double-Cost, Three-Plateau, Bounded Drive, Control Capacity), but only the Flat Price lemma (in its abstract label form) is a Lean theorem. Double-Cost's fidelity bound, the Choi-state argument, the Edmonds partition step, the plateau values, JT >= w/2 and K(n,M) = (4+o(1)) n/L are paper proofs; Lean covers only three algebraic lemma files (the README's Verification paragraph says this, but the headings do not).
- The physical reading of Flat Price (equal quarter-turn times for X, Y, Z under equal drive strength) is prose; Cost.flat is only about functions on F2 labels invariant under transvections.
- Cost.costUpper checks the unsigned label-level transvection count 2k+1; the signed unitary construction with ancilla-chosen orientations is not formalized and was checked numerically only for chains through four axes.
- README lines 36-38 say the anticommuting-partial-sum condition is only sufficient and that 'other menus may require more pulses or forbid the target entirely'. The project's own audit (theorem-audit-2026-12-12/Gravity.md, 'Correction to the scope of line 38') shows that under the README's own assisted model every finite-w target has exact cost 2w-1, so that sentence is false as stated (the README understated its own result; the unassisted ZI, IZ example remains correct).
- and 2 more, listed in `catalogue.json`.

*Replay.* 14 of 14 Lean files pass; 104 theorems in them.

### composition-plus-one

**Where the extra direction comes from (composition plus one)**

Codex thread `01a2677b`; 2026-12-13, files written 11:18 to 11:21 (zip Obelisk-Composition-Plus-One.zip at 11:21).

*Question.* Can the one extra direction (the '+1' beyond a basis of d flips) needed for universal separation in a binary alternating space be obtained from composition of the basis flips itself, and if not, how many extra reused two-flip signatures does a fixed basis need?

*What it shows.* In a finite nondegenerate alternating binary space with flips T_a(x)=x+B(x,a)a, the README argues that composition of basis flips alone cannot produce every direction: a quadratic refinement Q equal to 1 on the basis is preserved by every flip and by every bracketing of the mark operation (Lean proves the preservation step, given such a Q as a hypothesis). Lean proves the algebraic core of the extra operation: for a composite F=T_b T_a, the bit 'does x change under the flip by F(x)' equals B(x,a)+B(x,b)+B(a,b)B(x,a)B(x,b); when B(a,b)=0 the unique direction with that response is a+b, and when B(a,b)=1 no single direction has that response. The main claims are handwritten proofs: that a connected basis needs exactly one reuse of such a commuting two-flip signature, and that a basis with k connected components needs exactly max(1,k-1) reuses (the Component Cost Theorem). A Python search supports these claims for sufficiency only, and only for one chosen construction per table in dimensions 4 and 6. Not shown: that the extra direction comes from composition alone (the study shows the opposite and adds a new operation, the reuse of a signature), any Lean statement about groups, dimensions or the component cost, and the necessity of k-1 reuses for k at least 2 (handwritten only).

*What it assumes.*

- Setting: a finite, nondegenerate, alternating bilinear form B over F2 on W, of even dimension d >= 4 in the prose. Marks are the nonzero vectors. Flips are transvections T_a(x)=x+B(x,a)a. Only flips generated from a chosen basis D are initially available as controls.
- The Lean file uses an abstract structure Space with a Bool-valued form B that is symmetric, alternating, additive in the second argument, and separating. It has no finiteness, dimension or vector-space axioms beyond these. It imports only Std (no Mathlib, no Obelisk modules).
- The extra direction is not produced by composition. A new operation is added and counted: reusing the binary signature of a commuting two-flip composite as a direction. Composition, inversion and conjugation are counted as free.
- Profile.barrier takes the quadratic refinement Q and its law as hypotheses.
- The Component Cost max(1, k-1) is for binary commuting signature reuse only, not for arbitrary composite oracles or freely supplied controls. The earlier d+1 minimum optimizes over choices of basis and does not guarantee that one extra direction works for every fixed basis (for example three orthogonal paired planes need two joins).
- The Unnamed Direction uniqueness assumes some symmetry-respecting rule must return a single nonzero mark. The README calls the existence of that requirement an assumption.
- and 2 more, listed in `catalogue.json`.

*Main theorems.*

- `Profile.composite` (`Profile.lean`): For any structure S : Space W (a Bool-valued form B that is symmetric, alternating (B x x = false), additive in its second argument over an operation add, and separating: if B t x = B t y for all t then x = y) and any a, b, x: B(x, flip b (flip a x)) = B(x,a) xor B(x,b) xor (B(a,b) and B(x,a) and B(x,b)). Here flip a x = x + a if B(x,a) else x. No finiteness, dimension or group axioms on add are assumed.
- `Profile.unique` (`Profile.lean`): Same abstract Space. If B(a,b) = false, then for every c: (for all x, B(x, flip b (flip a x)) = B(x,c)) holds if and only if c = add a b. So the response of a commuting two-flip composite is the response of exactly one direction, a+b.
- `Profile.impossible` (`Profile.lean`): Same abstract Space. If B(a,b) = true, there is no c with B(x, flip b (flip a x)) = B(x,c) for all x (the hypothesis leads to False). So an interacting two-flip composite has no single-direction response.
- `Profile.barrier` (`Profile.lean`): Same abstract Space. Let D be a set of marks and Q : W -> Bool satisfy the quadratic law Q(x+y) = Q x xor Q y xor B(x,y) for all x,y, and Q x = true on D. Then every mark z in Built D (the closure of D under z := flip y x for built x, y) has Q z = true. The existence and uniqueness of such a Q for a basis, and the step from this to 'no word of basis flips equals T_c', are not in Lean.
- `Profile.response` (`Profile.lean`): Same abstract Space. For any x, y, a: B(x, flip a y) = B(x,y) xor (B(y,a) and B(x,a)). Helper lemma used by composite.

*Where its own notes say more than the Lean or the computation supports.*

- The Sealed Basis Theorem ('no word of basis flips implements the extra flip') is only partly in Lean: Profile.barrier assumes a quadratic refinement Q as a hypothesis and shows ★-built marks keep Q = 1. The existence and uniqueness of Q for the basis, and the passage from marks to words of flips, are handwritten.
- The README says to run 'lean Profile.lean', but no Lean log is recorded. verification.log contains only the Python output. The week rundown lists this folder under 'Lean with no log at all'.
- The Component Cost Theorem max(1, k-1) is stated for all dimensions. Its necessity and sufficiency are handwritten. The Python check covers only dimensions 4 and 6, only sufficiency, and only one constructed choice of pairs per table. The README itself says it does not enumerate every pair.
- The One Reuse, Unnamed Direction and extension arguments carry theorem-style names but have no Lean; the Lean Space structure has no finiteness, dimension, group or symmetry content.
- and 1 more, listed in `catalogue.json`.

*Replay.* 1 of 1 Lean files pass; 13 theorems in them.

### irreducible-theorems

**What local observation leaves out: two theorems on physical memory and composition (native-extension note)**

Codex thread `01a2673d`; Dec 11 2026, 16:40-16:49 (checks run 16:42 local; output/.DS_Store touched Dec 13 23:12 by Finder only).

*Question.* For a finite family of interfaces on a binary word (Pauli-type) algebra, when do local states or local channels that agree on overlaps glue to a global one, and what must a single physical memory retain so that every visible sharp test can still be answered exactly?

*What it shows.* A 10-page hand-written mathematical note (proof.tex, built to output/pdf/native-extension.pdf) states and proves, on paper, two results for finite families of subspaces S_i of a binary space V carrying a faithful word algebra W_uW_v = alpha(u,v)W_{u+v} with commutation form omega. Theorem 1: every compatible family of native UCP channels extends to a global UCP channel iff every compatible family of local states extends to a global state iff (D) the classical character laws on the binary duals always extend and (C) words of any two distinct maximal interfaces commute; the hard step is a 'separator lemma' proved via positivity of Crapo's beta invariant, followed by an explicit branch-by-branch gluing construction. Theorem 2: for arbitrary states of a finite-dimensional system, one encoder can identify all states agreeing on L = span(I, allowed sharp projections) while keeping every test exactly answerable iff L is a *-algebra; in general it must retain C*(L), and the minimum unassisted memory is the sum of the block sizes d_j (2^(r+c) for binary labels with rank omega = 2r and c central signs). A combined statement says exact erasure and universal extension hold together only when one declared interface contains the whole generated algebra. Nothing is formalized in Lean; the only machine work is a small exact Python control in binary dimension 3 (all 416 spanning subspace antichains, multisets of up to five columns, five fixtures), which the note itself says is not the proof; channels and states are never searched, history/multitime memory and fixed-shared-channel questions are explicitly left open, and the folder does not answer the thread's original question of which Obelisk theorems are irreducible.

*What it assumes.*

- Finite-dimensional complex systems only; finite binary vector space V with a nonempty finite family of subspaces.
- The word algebra is assumed faithful: words W_v are linearly independent, Hermitian unitaries, with phase cocycle alpha and alternating (possibly degenerate) binary form omega.
- Theorem 1 is about static existence of a global channel or state for all compatible families (universal quantifier); a particular proposed channel assignment must be tested separately (page 9 gives a positive-Gram-matrix test).
- Theorem 2 assumes unrestricted input states and exact sharp tests; approximate recovery is not addressed.
- Multitime/history memory with coherent transitions and the fixed shared-channel question are explicitly left open (page 10).
- All proofs are hand derivations; nothing is checked in Lean. The many-interface equivalence and the separator lemma extend a pair argument from the input transcript.
- and 2 more, listed in `catalogue.json`.

*Main theorems.*

- `Combined theorem (page 1, unnamed in Lean)` (`proof.tex`): For a finite family of faithful binary word algebras (interfaces S_i in V, all input states allowed, exact sharp tests), exact erasure by a single encoder (identical outputs on states agreeing on all visible tests, every visible test still exactly answerable) and universal extension (every overlap-agreeing family of local states, equivalently of native channels, has a joint one) hold together exactly when one declared interface contains the whole generated word algebra. Paper proof only.
- `Theorem 1 (state/channel extension classification)` (`proof.tex`): For finite V = sum S_i with word algebra A_V (W_0 = I, W_uW_v = alpha(u,v)W_{u+v}, alternating form omega possibly degenerate, words linearly independent): N (every compatible family of UCP maps Phi_i: A_{S_i} -> A_{S_i} has a global UCP extension on A_V) <=> S (every compatible family of local states has a global state) <=> D and C, where D = every compatible family of probability laws on the binary duals S_i* is the restriction of a law on V*, and C = words of any two distinct maximal interfaces commute. Static existence only. Paper proof only.
- `Finite test for D (page 4)` (`proof.tex`): With M = V minus the union of visible labels, D holds exactly when every minimal nonempty support of the cone of nonnegative f on V* with zero Fourier coefficient at each m in M is a restriction fiber {y : y|S_i = a} for some i. Paper proof only.
- `Separator lemma (pages 5-6)` (`proof.tex`): Assume D. For a maximal interface A and each connected branch (vector-matroid component of the other maximal interfaces projected to V/A) with span K, the separator H = A cap K equals the union of the individual overlaps A cap B over branch members B, not just their sum. Proof uses a weighted signed-maximum identity whose coefficient is Crapo's beta invariant, positive for connected loopless column lists. Paper proof only; the beta identity is checked numerically for multisets of up to five nonzero columns in F2^3.
- `Theorem 2 (necessary retention)` (`proof.tex`): For arbitrary states of a finite-dimensional complex system with L = complex span of I and the allowed sharp projections: a single quantum encoder can map all states agreeing on L to identical outputs and still answer every test exactly iff L is a *-algebra; in general exact answers force the encoder's adjoint to be a *-homomorphism onto C*(L), i.e. C*(L) must be retained, even with different readouts per test. Paper proof (Schwarz inequality / multiplicative domain argument).

*Where its own notes say more than the Lean or the computation supports.*

- README says the note 'proves a classification'; it is a paper derivation checked only by another AI model reviewer (the README's 'separate model reviewer'), with no Lean and no human or literature review. The README does say no Lean certification is made.
- The folder name and its thread ('Identify the irreducible theorems') suggest an inventory of Obelisk's irreducible theorems; the folder contains only the one native-extension note and does not identify irreducible theorems of the Obelisk theory.
- README describes page 9 as 'an operational interpretation of the planar boundary'; the note itself says the reference state and linear comparison are choices, so it supplies a reading of the boundary equation, not a derivation of it from the axioms.
- Later project prose (an Antigravity review cited in the ledger) called Compositional Descent 'airtight' and queued 21-23 Lean modules; none exist, and main's OPEN.md still lists Compositional Descent as a remaining formalization gap.

## Witnesses and irreducible invariants

### axiom-backend

**Axiom backend: sourced axiom index, whole-library Lean axiom and premise audit of v6 at ceac0e4, and a conditional 'positivity as nonemptiness' and pairing experiment**

Codex thread `01a267da`; Dec 11, 2026, about 19:26 to 20:46 (files dated 20:35-20:46; zip 20:46).

*Question.* For all of Obelisk v6's proofs and theorems, what is the irreducible set of axioms, sourced to linked files, and can the two exchanges be derived from a minimal starting point such as 'positivity exists' and 'two alternatives'?

*What it shows.* The folder does not find an irreducible universal axiom basis: its backend answer sets universalBasis to null ('unverified'). It instead indexes the stated assumptions (THEORY.md P1-P6, O1-O3, Q1-Q3, E, S, R and the four locked invariants of Primitives.lean) with verbatim quotes pinned to v6 commit ceac0e4, and documents that the user's 'two axioms' cannot be identified from the transcripts. A Lean metaprogram audit of v6 at ceac0e4 reports 10,934 guarded theorems whose Lean axioms are all within {propext, Classical.choice, Quot.sound} (700 use none), and a kernel replay in a temporary environment drops 88 syntactically unused premises from 72 theorems; the original theorems are unchanged and no remaining premise is shown necessary. New standalone Lean proves conditional results: if 'positivity' is read as 'some subset of a carrier S has a member', then S is nonempty iff exactly two occupancy answers occur, a type has exactly two elements iff it carries a unique exchange obeying the one-law front end's law, and the four Boolean response rules carry input/output flips that agree with v6's onIs/onBoth; for the four v6 names with the fixed matching, the mate-respecting permutations are exactly the eight signed words, no commutative mate-equivariant merge exists, and requiring the order of the two exchanges to be detectable at every hidden state forces at least two hidden states per name, attained by Name x Bool with an exact criterion for which involutive lifts work. Not shown: that the rational representation, chart or exchanges are forced from positivity alone, a two-axiom derivation, or that any premise is irreducible.

*What it assumes.*

- The Lean depends on the sibling folder one-law (Other.lean, combinatorial/Choice.lean, combinatorial/Incidence.lean, exact/Setpoints.lean, exact/Graded.lean, exact/Join.lean) and on a built v6 checkout; it was checked with Lean 4.36.0 at v6 commit ceac0e4a57cbd69af78431688a9c2bbad9e34909.
- 'Positivity' is read as nonemptiness: arbitrary predicates on a carrier S are the tests and only 'does the selected subset have a member' is observed. This reading is a choice and differs from positive semidefiniteness in THEORY.md P3.
- to_front_end uses the one-law front end's rational representation (matrixOf, reduction); the representation and chart are inputs, not shown to be forced.
- The pairing experiment takes the four-element type Name and the intended matching as given; on Name the partner equations allow any of the three matchings, and on an arbitrary carrier they allow arbitrarily many pairs.
- The minimum of two hidden states per name (eight states total) holds only under the requirement that the two orders of application differ at every starting state, with every name occurring; the lift classification is for involutions on the minimal space Name x Bool.
- Recover.lean's cell-to-order inverse needs the full finite bounded label set including the isolated first label; an infinite carrier needs an extra final-column hypothesis; partial observations or sites beyond the cutoff are not valid inputs (Interface.lean witness).
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `AxiomBackend.Alternatives.two_answers` (`Alternatives.lean`): For any type S: S is nonempty iff the subtype Answers S (the Booleans b such that some predicate p on S has occupied p = b, where occupied p decides whether some x satisfies p) has exactly two distinct elements. 'Positivity' is modelled as this occupancy question; the test class (all predicates) is chosen by the author.
- `AxiomBackend.Alternatives.unique_other` (`Alternatives.lean`): For any type B: B has exactly two distinct elements covering it iff there is a map s : B -> B satisfying the one-law front end's OneLaw.Sentence, and every t : B -> B satisfying OneLaw.Law equals s (a unique exchange). Imports OneLaw from the sibling folder one-law/Other.lean.
- `AxiomBackend.Alternatives.four_tests` (`Alternatives.lean`): For any type S: S is nonempty iff every Boolean test on predicates of S that depends only on the occupancy answer equals exactly one of four truth tables (labelled with the v6 names neither, is, isNot, both). Companion theorem 'exchanges' checks by cases that flipping the input gives onIs and flipping input and output gives onBoth on these labelled tables; the labelling is fixed by the definition 'table'.
- `AxiomBackend.Alternatives.to_front_end` (`Alternatives.lean`): If S is nonempty, there is an exchange s on Answers S satisfying OneLaw.Sentence and a point a such that the front end's matrixOf sends shift s to the rational X matrix, grade a to the rational Z matrix, and 4*det(residual) = (1-k)^2 - x^2 - z^2 for all rational x, z, k. This composes with one-law's 'reduction'; the matrix representation is an input from the front end, not shown to be forced.
- `AxiomBackend.Paired.all_symmetries` (`Paired.lean`): On the four v6 names with the fixed matching mate (is<->isNot, neither<->both): a map f : Name -> Name is injective and commutes with mate iff f equals perm w for exactly one of the eight signed words w (HarmonicQuadruple.Word). 'identifies' shows perm of (XZ)^2 is mate, perm Z is onIs, perm XZX is onBoth. 'named' shows the partner equations f(f x) = x, f x != x on Name allow any perfect matching; specifying the two pairs picks mate.

*Where its own notes say more than the Lean or the computation supports.*

- README: 'The two exchanges can be recovered from how the rules transform.' The Lean theorem 'exchanges' is a case check that input flip and input-and-output flip agree with v6's onIs and onBoth on truth tables that the author labelled with the v6 names; the labelling and the choice of transformations are given, so this is a consistency check rather than a derivation that selects the exchanges.
- The earlier review's one-line summary 'Nonemptiness <=> unique exchange' compresses two theorems: nonemptiness of S is equivalent to the attained-answer set having two elements (two_answers), and a two-element type is equivalent to one carrying a unique front-end exchange (unique_other). The exchange lives on the two Boolean answers, not on S, and positivity is read as occupancy by the author's choice.
- README: 'Under the rational port interpretation that reversal becomes the minus sign.' The Lean (matches_ports) checks this for a port map defined in the file as opp(toPort n) when the record bit is set; the sign is built into that definition.
- README: 'Of the 64 pairs of involutive lifts ... 16 distinguish the paths everywhere, 32 only on one pair, and 16 nowhere' is a Python exhaustive test (test_backend.py), not a Lean theorem.
- and 1 more, listed in `catalogue.json`.

*Replay.* 14 of 15 Lean files pass; 171 theorems in them. Not passing: `Drop.lean` (error).

### invariant-reduction

**What cannot be forgotten? A loop-phase threshold for three-port hidden messages, a coding theorem for algebra inclusions, the cube-root obstruction (ThirdRoot.lean), and an optical shear companion (optics/ShearTurn.lean)**

Codex thread `01a267af`, `01a267b0`; Dec 11 2026, 18:46-19:06 local (optics 18:46, theorem.md 18:59, triangle and ThirdRoot 19:04-19:05, zip 19:06).

*Question.* Which distinctions between histories survive a reduction, and what extra datum (a loop phase, the block structure of an algebra inclusion, a field element) decides how many hidden messages a newly opened interaction can read?

*What it shows.* Three paper proofs, each tested numerically or in exact arithmetic but not in Lean: (1) in a three-level complex model whose pairwise gates R_ij(t, phi_ij) carry fixed phases, models that agree on every tree experiment and generate the same full M3 algebra can read 2 or 3 hidden messages, and with two edges free the closing edge needs exactly ceil(arcsin(1/sqrt3)/delta) uses, where delta is the distance of the loop phase from a multiple of pi (no finite number when delta = 0); (2) for a unital inclusion B of R of finite-dimensional matrix algebras with multiplicity matrix M, the largest number of perfectly distinguishable messages with identical old state is sum_a m_a min(m_a, d_a f) for one new block, the asymptotic rate is a max over joint types, log2 of the squared operator norm of M with unlimited reference, and max_a sum_i m_ia when reading must preserve every old observable (worked example: 13 messages from two copies of C+M2 in M4, versus 9 from separate codes); (3) a flat 3x3 unitary over a conjugation-closed field exists exactly when the field contains a primitive cube root of unity. The Lean content is small: ThirdRoot.lean proves only the final real-coordinate arithmetic step (three unit numbers 1+z+w=0 force Re z = -1/2 and (2 Im z)^2 = 3, so no rational solution), and optics/ShearTurn.lean proves fixed-time 2x2 real-matrix identities (the determinant of X+Y*B(phi) is a first harmonic, its nonnegativity cone, a factorization, and two algebraic histories that agree on diagonal readings but swap the cross readings). Not shown: no Lean proof of the gate-count threshold, the coding theorem, the 13-message upper bound, the field criterion's reduction from flat decoders, or the optical differential equation; no physical identification of the phase, field or optics with Obelisk dynamics; the README itself says no interaction law selecting the phase is derived from the boundary.

*What it assumes.*

- Triangle model: one three-level complex system, encoder may use any density matrices with equal diagonals, no reference, no ancilla, no intermediate measurement, decoder is one common finite sequence of the allowed pair gates R_ij(t, phi_ij) with arbitrary real angle t and fixed phase per edge, followed by the port measurement; exact calibration and zero error.
- Gate count counts only uses of the closing edge 1-3; edges 1-2 and 2-3 are free. delta = distance of the loop phase from pi*Z. Restricted angles, noise, ancillas or approximate decoding are different questions.
- Coding theorem: unital inclusion of finite-dimensional complex matrix algebras, arbitrary (mixed) preparations, joint preparation and joint decoding over n copies, optional reference visible to both sides, exact privacy and zero decoding error; the rate statements are asymptotic limits.
- Section 7 budget theorem adds a faithful trace with weights w_i and the trace-preserving conditional expectation; the free-energy reading needs entropy relative to that trace.
- Field criterion concerns existence over a conjugation-closed subfield with all such matrices available; it is an exact-vs-approximate statement and the README says it does not establish what field nature uses.
- ShearTurn statements are fixed-time real 2x2 matrix identities; the interpretation as Jacobi optical histories needs the screen equation, symmetric S and A=det X>0, stated as inputs in optics/README.md.
- and 2 more, listed in `catalogue.json`.

*Main theorems.*

- `ThirdRoot.forces` (`ThirdRoot.lean`): For real x,y,u,v with x^2+y^2=1, u^2+v^2=1, 1+x+u=0 and y+v=0 (three unit complex numbers 1, x+iy, u+iv summing to zero): x = -1/2, (2y)^2 = 3, and x+iy satisfies z^2+z+1=0 written in real and imaginary parts.
- `ThirdRoot.no_gaussian` (`ThirdRoot.lean`): There are no rational x,y,u,v satisfying the same four equations (via irrationality of sqrt 3). This is the arithmetic core of the claim that Gaussian-rational entries cannot give a flat 3x3 unitary; the step from a flat decoder to these equations is a paper argument in triangle.md section 7.
- `ThirdRoot.attainable` (`ThirdRoot.lean`): The real numbers x=-1/2, y=sqrt3/2, u=-1/2, v=-sqrt3/2 satisfy the four equations (the cube roots of unity attain them).
- `ShearTurn.sweep` (`optics/ShearTurn.lean`): For any real 2x2 matrices X, Y and real b, c, s with c^2+s^2=1, det(X + Y*B(b,c,s)), where B = [[b c, b s],[b s, -b c]], equals a + x c + y s with (a,x,y) = pt X Y b = (det X - b^2 det Y, b(Z00 - Z11), b(Z01 + Z10)), Z = adj(X)*Y. A fixed-time identity; no invertibility of X needed.
- `ShearTurn.gap` (`optics/ShearTurn.lean`): For any real 2x2 X, Y and b: 4*F*B - (L - R)^2 = 4*det(pairingOp(pt X Y b)), where F, B, L, R are the areas at angles 0, pi, pi/2, -pi/2 and pairingOp is the existing main-repo operator from ObeliskV6.Analysis.Substrate.PairingSpace.

*Where its own notes say more than the Lean or the computation supports.*

- README section 'What the numbers themselves force' links the cube-root claim to a 'Lean arithmetic check'; the Lean file proves only that three unit numbers 1+z+w=0 force Re z=-1/2 and that no rational real/imaginary coordinates solve it. The passage from a flat decoder to that equation, the converse Fourier matrix and the field criterion 'exactly when F contains a cube root' are paper arguments (triangle.md says so).
- The triangle threshold ceil(arcsin(1/sqrt3)/delta) and 'exactly that many suffice' are stated as results; they are paper proofs plus a NumPy check at 31 sampled phases and sampled flat unitaries, not Lean.
- The coding-theorem numbers (13 from two copies, 4 under protection, log2 ||M||^2, the reference threshold 3/5) are paper proofs; exact.log verifies only the 13-, 3- and 5-message constructions in cyclotomic arithmetic, and the upper bounds are analytic (README does say this for 13).
- The optics title 'Which way does a pencil of rays focus?' and the gravity/fusion framing are interpretation; ShearTurn.lean proves fixed-time identities about arbitrary real 2x2 matrices. The screen equation J''=-KJ, its solution and the first-zero time t=pi/4 are analytic and not in Lean.
- and 2 more, listed in `catalogue.json`.

*Replay.* 2 of 2 Lean files pass; 12 theorems in them.

### witness-composition

**What otherness gives before a choice of coordinates (Witness Composition packet, 12 Dec 2026)**

Codex thread `01a267da`, `01a2677b`, `01a267c5`; 12 Dec 2026, files dated 20:55 to 21:08.

*Question.* Starting from a symmetric, zero-diagonal, separating comparison table with XOR joins, which data directions, quarter-turns, gate compositions and joint (two-factor) phase rules are determined by the table itself, and which require an extra choice?

*What it shows.* In an abstract 'comparison algebra' (a type W with a symmetric, zero-diagonal, separating Boolean test and a join that is XOR-linear in the test, i.e. a nondegenerate alternating form over the two-element field, no finiteness assumed), Lean proves: (1) a four-name odd-perfect-matching test on generating names decides whether the algebra is larger than the plane spanned by a positive pair d,p, equivalently whether the partner swap on witnesses of d has a square root; (2) fixing d singles out no nonzero direction perpendicular to d, and any ordered positive perpendicular pair can be carried to any other by a table automorphism fixing d; (3) the two-anchor pairing identity and its exact characterization of raw tables; (4) the shift/control maps W(a,b) on witnesses multiply as W(a,b)W(c,e) = J^{B(c,b)} W(a+c,b+e), with commutation criterion, exact coincidences and centralizer {identity, partner reversal}; (5) the XOR-joined comparison of two witness families identifies a pair of witnesses exactly up to simultaneous partner reversal; (6) fixed XOR probes cannot see a phase shared between two factors, a comparison between two variable expressions computes the missing AND carry, and the two-bit phase addition with carry y1*y2 is the unique operation compatible with quarter-turns on either side. Not shown in Lean: the dimension counts (r-2 data slots, r-3 with a common quarter-turn), the minimality of two and three name marks, the rank-six triple classification, rank addition, the signed tensor product and the many-factor version; these are written arguments, some backed by exhaustive Python checks on small cases (all tables on up to 6 names, rank 6 symmetries, 2 and 3 factors). Nothing physical is derived; the report says the XOR (disagreement) choice of composition and the separating quotient are inputs, not consequences of otherness.

*What it assumes.*

- All Lean results live in the structure Response.Algebra (minimum-recovery identity/Identity.lean): a symmetric, zero-diagonal, separating Boolean test with a join satisfying test(join x y) z = test x z XOR test y z. This makes W behave as a space with a nondegenerate alternating form over the two-element field; it is the starting point, not derived.
- four_names and root_from_table assume a family of names that generates W by joins and a positive pair test d p = true.
- Two Anchors construction and its minimality are for the ordinary inequality table on an even number m >= 4 of names; for odd m only the construction (after marking one name) is claimed, not minimality. Minimality counts individual name marks for this table and this kind of frame only.
- Three Directions Theorem: invariant unordered triple at rank six only (exhaustively checked in triples.py: 720 symmetries, 120 scalar pairs, orbit sizes 1,3,3,3,6,6,6); no invariant basis at ranks 8 to 12 checked in Python, general ranks >= 8 by written argument.
- Shared Sign / glued_eq_iff assumes the two factors can be probed independently with the full product of witness probes; the report says a restricted probe list need not distinguish the same records and that whether physical systems can be probed independently is outside the calculation.
- Phase Carry uniqueness (add_forced) requires a fixed origin op(0,0) = 0 and that a quarter-turn on either input advances the output by the same turn; the counting '32 joint profiles vs 16 complex records' is for two eight-witness factors from Python.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `Response.Algebra.four_names` (`Four.lean`): For a comparison algebra B on W, a family of names i : A -> W that generates W by joins, and d,p with test d p = true: there exist names a,b with test(x,y) XOR test(x,d)test(p,y) XOR test(x,p)test(d,y) = true (x = i a, y = i b, the parity of positive perfect matchings on d,p,x,y) if and only if W is not just the four-element cell {0,d,p,d+p} (not Requires d p). Any size of W, no finiteness.
- `Response.Algebra.root_from_table` (`Four.lean`): Same hypotheses (generating names, test d p = true): the partner reversal t -> t+d on witnesses of d (elements t with test d t = true) has a functional square root on the witness set if and only if some pair of original names passes the four-name matching test above. Combines four_names with root_iff from the witness-scalar input Root.lean.
- `Response.Algebra.anchors_iff` (`Anchors.lean`): Given test L R = true and any set S of names: test(L+x, R+y) = true holds exactly when x = y for all x,y in S if and only if every x in S has test L x = test x R, and distinct x,y in S compare positively exactly when test L x = test L y (at most two cliques). Companion anchors_dual: if test L j = test i R = true then test(L+i, R+j) = not test(i,j). Companion reserve_name: under all-positive raw readings among L,R,i,j and d seeing L,R,i,j, the step built from (L+i, R+i) squares to partner reversal and commutes with the shift L+j and control R+j (one other address j at a time).
- `Response.Algebra.move_axes` (`NoAxes.lean`): If a,b,x,y are all perpendicular to d (test d _ = false) with test a b = true and test x y = true, there is a table automorphism L (surjective, preserving all tests) with L d = d, L a = x, L b = y. Companions: move_axis (any nonzero class perpendicular to d moves to any other), invariant_axis_iff (a perpendicular a is fixed up to adding d by every automorphism fixing d iff a is 0 or d), no_axis. No dimension bound.
- `Response.Algebra.weyl_mul` (`Weyl.lean`): For directions a,b,c,e perpendicular to d and any witness t of d, with W(a,b)t = t+a, plus d if test(t,b): W(a,b)(W(c,e)t) equals W(a+c,b+e)t if test(c,b) = false and its partner reversal otherwise. Companions in the same file: weyl_commutes_iff (the two orders agree at a witness iff test(c,b) = test(a,e)), weyl_square, weyl_bijective, weyl_phase, weyl_eq_iff (when d is active, W(a,b) = W(c,e) as maps iff (c,e) = (a,b) or (a+d,b+d)).

*Where its own notes say more than the Lean or the computation supports.*

- REPORT.md presents ten bolded 'Theorems'. Only parts of six are in Lean (Four-Name, Unmarked Directions, Two Anchors/Two Cliques pairing identities, Composition Without Axes, Shared Sign for two factors, Phase Carry pieces). The Independent Directions Theorem counts (exactly r-2 slots, r-3 with a common quarter-turn), Original Components, the minimality of two and three name marks, the Three Directions Theorem, Rank Addition and Signed Tensor are written proofs; the report's last section admits this, but the headlines do not.
- Two Anchors Theorem says one ordered pair 'supplies all m-2 independent directions at once' and a third name a common quarter-turn for the other m-3; Lean proves the pairing identity and, in reserve_name, compatibility with one other address j at a time under all-positive raw readings. Independence, the count and the inequality-table specifics are written.
- Shared Sign Theorem says 'for any number of inputs ... precisely the even sets of reversals'; Lean (glued_eq_iff) covers two factors, and three factors are checked by Python only.
- Phase Carry: 'No separate Boolean AND gate is needed' is a framing. The projection P_a(t) = t + flip_a(t) is defined by a conditional on test(t,a), so the AND is built into the flip operation; compare_carry shows the comparison of two such conditional projections equals the AND.
- and 1 more, listed in `catalogue.json`.

*Replay.* 18 of 18 Lean files pass; 153 theorems in them.

### witness-frontier

**How much composition can a comparison carry? (Witness Frontier packet, 12 Dec 2026)**

Codex thread `01a267da`; 12 Dec 2026, files written 21:12-21:31 (zip at 21:31).

*Question.* Starting from the otherness comparison algebra and a marked witness pair, which operations can stand in for a quarter-turn (a square root of partner reversal J), and how far can joint records of several systems be compressed while still respecting the retained local operations?

*What it shows.* In Lean, under explicit hypotheses: (1) an involution with the same commutation profile as R=XZ (R^2=J) exists inside a composition-closed family exactly when the family has a central square root of J (Reversal.reversal_iff); on the witness set the diagonal map Y=W(a+b,a+b) is a comparison-preserving involution anticommuting with X_a and Z_b, unique up to J (Isometry.lean). (2) For any agreement relation on equal-length lists that is an equivalence, faithful on single entries, allows inserting/cancelling the same spectator at a common position, and has a transitive family of local updates preserving second-slot swaps, every agreement decomposes into 'transfers' (maps moving between two slots), transfers commute, compose and invert, and agreement reduces slot by slot (Transport.lean). (3) For registers of n address bits plus a Z/4 phase with all bit flips, bit-controlled sign changes and the quarter turn I as allowed updates, transfers are exactly constant phase shifts, so the only possible equal-length agreements are literal equality, signed code (addresses, total phase, local parities) or total-phase code, and the single two-slot test [o,Io]~[Io,o] decides whether the total-phase code holds (Registers.lean, Compact.lean); a fixed-length classification of invisible difference subgroups under slot-transposition symmetry is also proved (Sector.lean). The reciprocal-pair uniqueness, the five-families count on eight witnesses, the general orbit code and record count q^n/|A|^(n-1), and the Gate Budget bound (h <= q^2/|A|, equality iff the full centralizer is abelian) are written proofs checked only by exhaustive Python (dimensions 2-8, m=2,3,4, eight letters). Negative/stopping result: the operational conditions do not choose between literal, signed and total-phase records; selecting total phase needs an extra assumption (an actual lost parity distinction or a demand for maximal compaction), and nothing here derives amplitudes, probabilities or a physical tensor product.

*What it assumes.*

- All Lean results are relative to hypothesis structures, not derived from otherness alone: Reversal.Laws (closure, central involution J, every pair commutes or anticommutes up to J); Frontier.Test (equivalence relation, faithful single entries, spectator insertion/cancellation at common positions, transitive gate family preserving second-slot swaps); HasGates (bit flips, bit-controlled signs and quarter turn I are all allowed updates); WitnessSector.Kernel (closed under addition and slot transpositions, parity-admissible, sign (2,0) excluded).
- The comparison algebra, question language and the witness/partner set-up are taken from earlier modules (minimum-recovery Terms, Identity, Family; witness-scalar Sign, Root, Gates; witness-composition Glue, Phase, Weyl). The README itself says the existence of an other alone specifies neither the question language nor which operations are allowed.
- A marked pair (a,b) with B(a,b)=1 is chosen; marking matters (all 24 markings of the four-name example give six distinct families). Keeping only the cycle type of XZ does not suffice.
- Comparisons are of equal-length ordered lists only; no invariance under reordering of slots is assumed.
- Reciprocal pair uniqueness, general orbit code, record-count formula and Gate Budget bound are written proofs plus exhaustive Python checks in small cases (dimensions 2-8; m = 2, 3, 4; eight letters), not Lean.
- The m = 3 Gate Budget enumeration tests an abstract binary action that is not realised by an alternating comparison space (stated in the README).
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `Frontier.Reversal.reversal_iff` (`Reversal.lean`): Let H be a predicate on self-maps of a type X, closed under composition, with J an involution commuting with every member of H, and every pair in H either commuting or commuting up to J. If R is in H and R∘R = J, then: there is Y in H with Y∘Y = id and the same commutation profile as R against every member of H, if and only if there is I in H commuting with all of H with I∘I = J. (axes_iff is the same with R = x∘z for involutions x,z that anticommute up to J.) No group, field or free action assumed; axiom-free per log.
- `Response.Algebra.profile_axis / Response.Algebra.lift_unique` (`Isometry.lean`): In the comparison algebra B of the earlier modules, for a,b with B(d,a)=B(d,b)=0 and B(a,b)=1, the map Y = step d (a+b) (a+b) is an involution on witnesses of d, preserves every comparison B(Yt,Ys)=B(t,s), and anticommutes up to adding d with the shift by a and the shear by b. lift_unique: for c with B(d,c)=0 and d active, any map on witnesses that shifts each witness by c or c+d and preserves comparisons equals Y on all witnesses or Y followed by adding d on all witnesses.
- `Frontier.Test.transport / Frontier.Test.exchange / Frontier.Test.reduce` (`Transport.lean`): For a structure Test on lists over X (equivalence relation eqv; eqv [x] [y] implies x=y; inserting the same entry at equal-length positions on both sides preserves and reflects eqv; a family of 'gate' maps reaching any letter from any other; each gate preserves second-slot swaps): if x::p ~ y::q then there is a transfer f (meaning [f t, s] ~ [t, f s] for all t,s) with f x = y; any two transfers commute pointwise; transfers compose and have inverse transfers; and x::a::p ~ y::b::q holds iff some transfer f has f x = y and a::p ~ f b::q. No invariance under reordering slots is assumed.
- `Frontier.Test.allowed / Frontier.Test.all_pairs` (`Transport.lean`): Under the same Test hypotheses, a unary map k preserves all two-slot agreements in the second slot ([x,a]~[y,b] implies [x,k a]~[y,k b]) if and only if k commutes with every transfer; consequently every gate already preserves all two-slot agreements, not only swaps.
- `Frontier.Registers.HasGates.trichotomy / Frontier.Registers.centralizer` (`Registers.lean`): Registers are (n address bits, phase in Z/4). centralizer: a self-map commutes with every bit flip X_i, every bit-controlled sign Z_i (adds 2 when bit i set) and the quarter turn I (adds 1) iff it is a constant phase shift. For any Test on registers in which all X_i, Z_i and I are gates, the transfers are exactly one of: identity only; identity and J (adding 2); all four phase shifts. real_centralizer/real_transfer: if phase conjugation p -> -p is also a gate, only identity and J remain.

*Where its own notes say more than the Lean or the computation supports.*

- The 'Reciprocal Pair Theorem' (exactly one symmetry-invariant maximal passing Weyl family in every finite dimension, with (2^(m-1)-1)2^(m-2) choices) is a written argument; Lean does not prove it. Python checks it only for dim E = 2, 4, 6, 8 (hyperplanes explicitly only through 6). The README does say this in its replay paragraph, but the section headings present it as a theorem alongside the Lean ones.
- The 'Gate Budget Theorem' (a transitive signed Weyl family of h operations needs at least h pair records, with equality iff all commuting permutations commute) and its closed-form count are written proofs with exhaustive enumeration only for m = 2, 3, 4 (97, 8,081, 3,074,401 choices). No Lean. The earlier ledger row lists the zip as 'Gate Budget | L (19), W'; the 19 Lean modules do not include the Gate Budget, and 13 of the 19 are copies of earlier modules.
- The 'Two-Slot Theorem' consequences stated in the README (transfers form an abelian group acting freely; the boxed orbit code (labels, product of transfers) is exact; record count q^n/|A|^(n-1)) go beyond Transport.lean, which proves transport, commutation, product, inverse, the slot-by-slot reduction and the update criterion but not freeness, the orbit-code exactness or the count.
- The 'Five Menus Theorem' (40,320 permutations -> 32 signed gates -> 5 closed families, exactly one passing) is an exhaustive Python computation on one eight-witness example (four names), not a general theorem.
- and 2 more, listed in `catalogue.json`.

*Replay.* 19 of 19 Lean files pass; 219 theorems in them.

### witness-observation

**Which constituent carries the quarter-turn? (Witness observation, 12 Dec 2026)**

Codex thread `01a267da`; 2026-12-12 22:06 to 22:15 (thread 01a267da, Dec 11 19:26 to Dec 12 22:15).

*Question.* In a composite of two constituents built from a binary otherness comparison, can the composite record tell whether a quarter-turn I (with I squared equal to the partner map J) was applied to the first or the second constituent, i.e. is (It,s) distinguishable from (t,Is)?

*What it shows.* Lean proves that the location of the turn is detectable under extra hypotheses: if the joint record is faithful in the first slot and its equality relation is invariant under comparison symmetries of that slot fixing d, then (It,s) never equals (t,v) for any v (locate_by_renaming); and any question built by XOR (disagreement) from one-sided local leaves has zero mixed difference on every rectangle (term_flat, with converse flat_iff), so if it detects the sign flip t vs Jt at s it must separate the two candidates either before or after one known update of the first system (locate). Lean also proves that a fixed-probe comparison with zero mixed difference that reduces to the local comparison when the other side is the probe is forced to be the XOR of local comparisons (xor_forced), and an edge criterion ruling out the identification from two retained local edge readings (edge, witness_edge). The negative result: on an explicit two-register eight-witness model (Models.lean) there is a 'shared' joint comparison (keeping only the address pair and total phase mod 4) that restricts to the same solo table, is symmetric with zero diagonal and sign-complementing, separates exactly the packed records, and makes (turn a, b) and (a, turn b) identical (hidden), while the XOR ('signed') rule separates them (visible); so the local otherness table alone does not decide the question. Not shown in Lean: the all-length extension of the shared model, the 'exactly half' count of changed edge readings, the complete-witness rank/closure classification (32 signed vs 16 shared records), and the 1,808 count; these are prose arguments plus finite Python checks at length two or three.

*What it assumes.*

- Starts from a completed binary comparison algebra (symmetric, zero diagonal, separating, XOR-linear join) and assumes a quarter-turn I with I^2 = J exists; the otherness axioms alone do not supply I.
- locate_by_renaming assumes first-slot faithfulness and that record equality is invariant under independent comparison automorphisms fixing d on the first slot; if names, orientation or cross-constituent correspondence are part of the input, these renamings may be disallowed.
- locate, flat_iff and xor_forced apply only to questions built by XOR/disagreement from one-sided leaves (zero mixed difference); comparisons with two variable arguments can produce a mixed term and escape them.
- edge/witness_edge assume two retained local edge readings and that record equality survives one left update (the act hypothesis).
- preserve assumes a list Test with HasGates (closed under X_i, Z_i, I) from the imported witness-frontier modules and a single question constant on stored classes.
- Models.lean results are for one explicit eight-witness cell model at pair length (two registers); the shared comparison is hand-constructed as a counterexample.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `Response.Algebra.locate_by_renaming` (`Renaming.lean`): For a completed binary comparison algebra B, an active d, any record function record : Witnesses d -> Y -> R that is faithful in the first slot (record x y = record z y implies x = z) and whose equalities are preserved by every comparison automorphism g fixing d applied to the first slot only, and any I on witnesses with I(I x) = partner d x: record (I t) s differs from record t v for all t, s, v. The renaming-invariance and faithfulness are hypotheses, not derived.
- `Observation.flat_iff (with Observation.term_flat)` (`Observation.lean`): For arbitrary types X, Y and any F : X -> Y -> Bool (given reference points a, b): F has zero mixed difference F(x,y) xor F(u,y) xor F(x,v) xor F(u,v) on every rectangle iff F equals the evaluation of some recursive disagreement (XOR) term whose leaves are arbitrary one-sided Boolean functions of x or of y. term_flat is the forward direction for every such term.
- `Observation.locate` (`Observation.lean`): For any disagreement-built question t over one-sided leaves and any x,u,j in X, y,v in Y: if t separates (x,y) from (j,y), then t separates (u,y) from (x,v) or separates (j,y) from (u,v). (Purely combinatorial; u,j are arbitrary, intended as It and Jt.) Companion Observation.carry gives the mixed-difference identity under the two equalities.
- `Observation.xor_forced` (`Observation.lean`): If C : X -> Y -> X -> Y -> Bool, B has zero diagonal, C x q p q = B x p, C p y p q = D y q, and for each fixed probe (p,q) the map (a,b) -> C a b p q has zero mixed difference, then C x y p q = B x p xor D y q for all x,y,p,q.
- `Observation.witness_edge (via Observation.edge)` (`Observation.lean`): For a comparison algebra, a root I of the partner map on witnesses of d, and any joint comparison C on (witness, Y) pairs: if C retains the local edge readings C x v (Ix) v = B(x,Ix) and C (Ix) y (IIx) y = B(Ix,IIx), and equality of the rows of (Ix,y) and (x,v) as probes would imply equality of their columns against (IIx,y) and (Ix,v), then the rows of (Ix,y) and (x,v) are not identical. Uses root_contrast (the two local bits are complements).

*Where its own notes say more than the Lean or the computation supports.*

- The bold opening 'the composite can tell' is conditional: locate_by_renaming assumes first-slot faithfulness and invariance of record equality under independent comparison automorphisms; the folder's own shared model satisfies faithfulness but not this invariance (4 of 48 symmetries), so the theorem does not decide the question from otherness alone.
- 'The Half-Change Theorem: every comparison factoring through a shared phase must change exactly half the directed local quarter-turn readings' is not a Lean theorem: Lean proves only the two-edge contradiction (edge/witness_edge) and the per-pair statement Models.cost in the eight-witness model; the 'exactly half' count is a prose argument and a check.py count (64 of 128).
- 'The Two Extensions Theorem' says both extensions work 'with any number of neutral registers' and for arbitrary tuples; Lean (Models.lean) checks only the two-register (pair) case; the all-length statement is prose.
- 'The Complete Witness Theorem' (rank argument, 2^(r-1) witnesses, triple-XOR closure characterisation, reduction to the 32 signed records) and 'The Count of Shared Tables Theorem' (1,808) have no Lean proof; they rest on prose and Python enumeration, and 1,808 is one cell of a distribution for labeled length-two tables.
- and 2 more, listed in `catalogue.json`.

*Replay.* 17 of 17 Lean files pass; 166 theorems in them.

### witness-scalar

**When a witness can be replaced, a partner swap can be halved: from replaceable witnesses to Pauli gates and a shared quarter-turn**

Codex thread `01a267da`; Dec 12 2026, files stamped 20:02 (thread 01a267da-5bd6, 'Find irreducible proof axioms', Dec 11 19:26 to Dec 12 22:15).

*Question.* In the completed comparison algebra (symmetric, zero-diagonal, separating test with XOR join law), when does the partner swap J(t)=t+d on the witnesses of an active distinction d have a square root, and when can such a quarter-turn serve as a common scalar i for a chosen set of X- and Z-type gates?

*What it shows.* Lean proves, for any type W with the Obelisk 'Algebra' structure (no finiteness), that a particular witness x of d is dispensable (not Requires d x, in the internal-subsystem sense of Cells.lean) exactly when the partner map J on the witnesses of d has a square root f (root_iff), equivalently exactly when the witness family carries a three-bit register (x,y,k) on which explicit maps act as the Boolean tables X, Z, Y, R, I, J (witness_register_iff); every such root has order four, flips the comparison of consecutive witnesses (so no comparison-preserving automorphism is a root), and its pullback on odd readings squares to negation. It further proves the explicit roots R=t+a+B(t,b)d and I (parameters reversed), that I commutes with X_a and Z_b, a two-flip-plus-one-join circuit for R and that no one-flip shape of a stated form computes it, two-exchange port costs on an assumed port Frame, an adaptive-query minimum (2 calibrated, 3 relative) in a four-state model, a span test for a common root of J commuting with finite lists of X_a and Z_b gates (shared_scalar: exists u silent on d and all controls and not in span(d, moves)), one direction of the real-operator reciprocity (one asymmetric commuting entry gives a shared root), that no single root commutes with every admissible gate plane, and that the gate columns are the v6 Pauli matrices whose rational combinations give the v6 Hermitian form with det = t^2-x^2-y^2-z^2. NOT proved in Lean: the commutant-dimension formula, the root-count formula, the phase-capacity bound n <= r-3, the saturation to M_{2^n}(C), the Q(i) span claim, the converse half of reciprocity, and the Reduction.md group minimization; these are written arguments checked by exact Python enumeration only at rank 4 (8 witnesses) and rank 6 (32 witnesses), plus solver certificates at ranks 6, 64, 256. Nothing here supplies a probability rule, superpositions, a preferred orientation of i, a law of evolution, or a derivation of the completed algebra from the exchange axiom.

*What it assumes.*

- All Lean results assume the Obelisk 'Algebra' structure from minimum-recovery/identity/Identity.lean: a Boolean test that is symmetric, zero on the diagonal, separating, with join satisfying test(join x y) z = xor. This is the 'completed comparison algebra'; the README states explicitly that the folder does not show the exchange sentence alone forces this completion.
- 'Dispensable' means not Requires d x in the specific sense of Cells.lean: some join-closed, internally separating subsystem containing d omits x. The register equivalence concerns the whole witness family before deletion, not the smaller subsystem.
- The port-cost results (Ports.lean, Pauli.execute) hold for any Frame, whose fields (distinct ports, diagonal skip, two reciprocal swaps) are assumptions; the link to the exchange axiom is via uncompiled source extracts. Encoding and decoding are outside the cost count.
- The adaptive-query results (Queries.lean) are in a separate four-state model with three native questions; they are not about the general algebra.
- The v6 boundary (V6.lean) uses the v6 Hermitian/PSD definitions; selecting positive forms as physical states and any probability rule are explicitly additional steps not taken.
- The 12-root, 2-commuting-root, 16-element group, dimension 4 over Q(i), 14-record and capacity-table numbers are exact computations for the 8-witness (rank 4) and 32-witness (rank 6) examples only.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `Response.Algebra.root_iff` (`Root.lean`): For any Algebra W (symmetric, zero-diagonal, separating Boolean test with XOR join law; no finiteness) and any x with B.test d x = true: there is a map f on the witnesses of d with f(f t) = t+d for all witnesses t if and only if x is not required, i.e. some join-closed, internally separating subsystem containing d omits x. Companion theorems: fourth_return (f^4 = id, f^2 t != t), root_contrast (B(f t, f f t) is the negation of B(t, f t) for every root and witness), windows_iff (a probe's four consecutive readings show all four two-bit windows iff the probe witnesses d), root_iff_no_sign (equivalently, no binary square sign refining the comparison is stable under all witness flips).
- `Response.Algebra.witness_register_iff` (`Interface.lean`): Same hypotheses (x witnesses d): x is not required iff HasRegister d, i.e. there are a, b, p such that the read-out t |-> (B(t,b), B(t,a), B(t,p)) maps the witnesses onto all 8 three-bit records, the maps t+a, shear by b, step(d,a,b), step(d,b,a), their composite and t+d keep witnesses and act on the record as the Boolean tables X, Z, R, I, Y, J, a residual is fixed by R, I, J, and t is rebuilt from residual and record. The three directions are not assumed related in the definition.
- `Response.Algebra.scalar_turn` (`Gates.lean`): If B(d,a)=B(d,b)=false and B(a,b)=true, then for every t the reversed step I = step d b a satisfies I(I t) = t+d, commutes with translation by a, and commutes with the shear Z_b(t)=t+B(t,b)d. With step_squared (Root.lean) R=step d a b also squares to t+d; order_bit gives Z X = J X Z; product_axis/third_axis show Y=IR is an involution anticommuting with X and Z up to J.
- `Response.Algebra.flip_join_flip / two_flips_needed` (`Gates.lean`): Under the same a, b hypotheses and t a witness of d: flipAt(b+d)(flipAt b t + a) = R t (two comparison flips around one fixed join). two_flips_needed: for d active, no function of the specific form oneFlipShape (constant or input plus constant, plus optionally B(t+w,e)e) equals R on all witnesses. The claim that every circuit with at most one flip has that form is a written reduction, not in Lean.
- `Response.Algebra.shared_scalar` (`Common.lean`): For d active and finite lists xs (moves) and zs (controls) all silent on d: there is a map f that keeps witnesses, squares to t+d on witnesses and commutes there with every X_a (a in xs) and every Z_b (b in zs) iff some u is silent on d and every control and is not in the span of d and the moves. Arbitrary (nonlinear) maps are allowed; finiteness enters only through the lists.

*Where its own notes say more than the Lean or the computation supports.*

- THEOREMS.md headline says a dispensable witness lets comparisons 'carry the eight signed basis records of a complex two-component system'. The Lean register is a Boolean 3-bit record with permutation tables; the complex reading is an injective labeling of 8 records into pairs of Gaussian rationals (Pauli.faithful). The README itself concedes no continuum of superpositions, but the title 'to the Pauli gates' reads stronger than 'eight signed basis vectors permuted like Pauli matrices'.
- The Reciprocity Theorem is stated as an equivalence for arbitrary real linear operators; Lean proves only that one asymmetric entry yields a shared root. The symmetric-implies-no-complex-structure half and the inner-product argument are written.
- The Commutant Dimension, Root Count, Phase Capacity (n <= r-3) and Saturation (M_{2^n}(C), unique I up to sign) theorems are presented as general theorems; none is in Lean. They rest on written arguments and exact enumeration only at rank 4 and rank 6 (n = 1..4), plus solver certificate tests at ranks 6, 64, 256.
- The Two-Flip Theorem's minimality ('minimum in this model') is in Lean only as the exclusion of one specific algebraic shape (oneFlipShape); that every circuit with at most one flip reduces to that shape is a written argument.
- and 3 more, listed in `catalogue.json`.

*Replay.* 30 of 35 Lean files pass; 185 theorems in them. Not passing: `sources/After.lean` (missing-import); `sources/Optimal.lean` (missing-import); `sources/Quarter.lean` (missing-import); `sources/Split.lean` (missing-import); `sources/Word.lean` (blocked).

## Consciousness

### consciousness

**A point of view: consciousness, charges and otherness in Obelisk (root study plus 11 follow-up packets)**

Codex thread `01a26d65`; Dec 12 2026 21:15 to Dec 13 2026 14:37 (files dated Dec 12 21:19 to Dec 13 14:36).

*Question.* How much of a 'point of view' (a system for which a difference makes a difference, including telling inside from outside) can be built from binary charge comparisons alone, and what further capacities (memory, execution, persistence, access, valence) are forced or not forced by that starting point?

*What it shows.* In the completed Obelisk comparison model (a finite-dimensional space with a nondegenerate alternating pairing B; mostly over the two-element field), the root study proves in Lean that a reading on available probes Q cannot be reproduced by any internal input from I exactly when some question in J = Q ∩ I^perp pairs to 1 with the input, that the readings of J retain all information invariant under internal additions, that dim(Q∩I^perp) − dim(I∩Q^perp) = dim Q − dim I, and that having both an internally detectable change and an internally irreproducible report needs dim H ≥ 3 and dim V ≥ 4 (attained by the four-name example); for three probes it kernel-checks a parity criterion g·r, a 13-turn program whose displacement exposes the outside bit, and a 10-turn writer that stores that bit in a register and a restore sequence. Eleven follow-up packets prove conditional, mostly finite (decide-by-kernel) results on that same 4-name/6-coordinate model: a memory lower bound 2^dim(reachable probe span) for predicting one bit under bounded continuations (critical), that a calibrated register device forces the hidden exchange T_j while named turns alone cannot realize it (execution), a two-cell network that hides both stored bits from the public record forever (closure), neither cell can tell whether the two memories agree in the simultaneous loop (access), every integer 'valence' score invariant under all turns and antisymmetric is c(1[y≠0] − 1[x≠0]) so the sign is free (valence), and that recovering liveness one step later forces the policy that preserves it (privilege). Negative results are central: otherness does not force a universal encounter, persistence admits indifference, persistence can be invisible to the system, and no claim about subjective experience, a numerical threshold for consciousness, or biological data is established; the README says the interpretation of experience is a hypothesis.

*What it assumes.*

- Setting: the completed Obelisk comparison space, a finite-dimensional vector space with a nondegenerate alternating bilinear pairing; Perspective.lean works over an arbitrary field, all follow-ups over ZMod 2. The worked example is the 'four names' A, B, C, D with B = 1 between distinct names and 0 on the diagonal; follow-ups add register coordinates d, e (and u, v) orthogonal to it, giving a 6-coordinate (64-state) model.
- Internal inputs I and probes Q are assumed to be linear subspaces; the substantive interpretation uses the common-span case I = Q = H. The choice of which charges count as 'internal' is an added specification, not derived.
- Turns T_q(x) = x + B(x,q)q are an added operation; which axes are permitted (menus such as A, B, C, K = D+d, e) is specified per packet. Preparing composite axes, comparing records and decoding are unpriced; no clock, adaptive choice, copies or error model unless stated.
- Three.lean results hold only for nonzero comparison tables g ≠ 0 and in a reduced 3-bit encoding; the expanded check on actual charges is Python (verify.py, 161,280 trials).
- Minimum turn counts (5, 8, 13, 10), reachable counts, orbit sizes, horizon tables, Obelisk Local recovery trials (recovery.json) and Pauli realizations are computational (Python standard library, finite exhaustive), not Lean.
- Many follow-up theorems are decide +kernel facts about one specific finite device, selector table or schedule (closure, access, comparison, valence, participation, encounter, witness, persistence/Four); they are counterexamples or existence witnesses, not general laws.
- and 5 more, listed in `catalogue.json`.

*Main theorems.*

- `Perspective.internal_iff` (`Perspective.lean`): For any field K, finite-dimensional V, an alternating nondegenerate bilinear form B, and subspaces I (internal inputs) and Q (available probes): some i in I gives the same readings on Q as x if and only if every q in Q ∩ I^perp has B q x = 0. Companion results in the same file: outside_space (the perp of Q∩I^perp is I + Q^perp), maximal (a function of x is a function of the readings on Q∩I^perp iff it is constant on equal Q-readings and invariant under adding elements of I; uses Obelisk.recovery_iff_constant_on_fibres from main), perspective_iff (two reading-fibres are equal iff the probe spans are equal and the readings agree).
- `Perspective.balance` (`Perspective.lean`): Same hypotheses (alternating, nondegenerate, finite dimension): dim I + dim(Q ∩ I^perp) = dim Q + dim(I ∩ Q^perp), i.e. the number of independent outside tests minus the number of invisible internal directions equals dim Q − dim I.
- `Perspective.minimum` (`Perspective.lean`): Alternating nondegenerate B on finite-dimensional V and a common span H (I = Q = H): if H modulo its silent part has positive dimension and the radical H ∩ H^perp is nonzero, then dim H ≥ 3 and dim V ≥ 4. Proof uses Otherness.Block.deletion from ../Obeliskal-Theory/checks/block/BlockDeletion.lean (not on main).
- `Three.movement / Three.writes / Three.restore` (`Three.lean`): Reduced 3-bit encoding (comparison table g and three readings r, both triples of Booleans), checked by decide +kernel for all g ≠ 0: the fixed 13-turn program leaves r unchanged exactly when r is internally generated (movement); the 10-step lifted writer leaves the register bit equal to the parity g·r (writes); running the unlifted turns in reverse restores r while keeping the bit (restore). Also classification (internal generation iff g·r = 0, g ≠ 0), no_raw_decoder (no function of r alone decides it), summary (any table summary that works must distinguish all 7 nonzero tables). Minimality of 5, 8, 13 and 10 turns is NOT in Lean; it comes from Python searches.
- `Critical.lower and Critical.attains` (`critical/Critical.lean`): Over ZMod 2, alternating nondegenerate B, any set S of allowed turn axes, question j and horizon n: any memory m (arbitrary type, no linearity) from which the answer B j · after every allowed word of length ≤ n can be predicted needs at least 2^dim(span of probes reachable from j in n steps) distinct values; the quotient key map attains this bound exactly. Threshold.critical (critical/Threshold.lean) gives an exact Hamming-ball count condition for an even number of names; Names.needs_all shows for an even number of names that predicting the blind question after D-then-i turns forces an injective memory.

*Where its own notes say more than the Lean or the computation supports.*

- Root README section 4 table gives minimum turn counts (5, 8, 13, and 'impossible'; 10 for the writer) as results; only the witness programs are kernel-checked in Three.lean, and only in a reduced 3-bit (g, r) encoding. The lower bounds are Python searches (search.py, verify.py, meter.py); the README does say 'The two shorter minima are computational results'.
- Root README: 'There is a precise sense in which this is the only way' to test for something beyond oneself. The Lean (internal_iff, maximal) supports this only for linear subspaces I and Q of a nondegenerate alternating space and for the stated notion of 'internal'; it is not a statement about systems in general.
- Thread request and folder name ('ontology of consciousness'): nothing in the Lean or computations concerns experience; the README itself says the experience question 'cannot honestly be scored from this algebra alone'. Consciousness language (perspective, access, valence, privilege, participation) are interpretive labels on finite linear-algebra facts.
- critical/README: 'One bit can require a complete memory of the charge' and the 11-reachable / 2,4,16 counts and n = 8 counts are finite computations; the general Lean result is the lower bound 2^dim(reachable span) under a bounded-horizon prediction requirement. The rundown ledger records this core as known (Crapo–Rota style).
- and 3 more, listed in `catalogue.json`.

*Replay.* 22 of 22 Lean files pass; 213 theorems in them.

## Audits, prior art and reviews

### lean-walk

**What must survive the comparison? (lean-walk: whole-library premise audit plus a recovery criterion for the interior fraction)**

Codex thread `01a267af`; Dec 11, 2026, about 22:09-22:17 (zip at 22:17).

*Question.* Two questions: which negative premises and other hypotheses in the live v6 Lean library (and the fraction-recovery proofs) can be deleted without breaking the proofs; and exactly when can one fixed randomized one-bit sign-comparison device recover the mean fraction of interior names from paired preparations whose directions may differ.

*What it shows.* Lean proves (Anon.Population.criterion) that, for depths 0<a<b<=1 and a nonempty set S of allowed ordered pairs of unit directions closed under cyclic renaming of the three axes, a single device from the disagreement-bridge class (one randomized output channel per each of nine settings) recovers the mean interior fraction on every finite legal mixture if and only if all allowed pairs have one common nonzero dot product; the reverse direction gives an explicit device with rate 1/2 + |t|(b-a)^2/(6(1+|t|)) f, and the forward direction uses a two-assignment counterexample that shows per-row and global endpoint multisets cannot determine the fraction. Negative results: erasing the pairing into separate endpoint lists makes recovery impossible for every decoder; perpendicular directions (e1, e2) defeat every device; at dot product zero no device has nonzero gain. The library audit at main revision b52ee00 matched 10,990 live theorem names and axiom lists against the compiled environment, found no sorryAx or custom axioms, and verified by in-memory replay that 146 binders across 118 live theorems are unused by their proofs and can be deleted (58 are typeclass instances, 13 are negations); 1,429 negative premises occur in the current proofs and their necessity was not tested, and seven deletions were refuted by explicit Lean counterexamples. Not shown: any procedure to infer the calibration t from the retained bit, any physical source of the paired preparations, finite-sample estimation, or logical independence of the premises that remain.

*What it assumes.*

- Depths satisfy 0<a<b<=1 and the interior predicate is the strict-interior test with pair coordinates x=1-h, y=r (Fan.interior links them).
- The allowed set S of direction pairs must be nonempty and closed under simultaneous cyclic renaming of the three axes; without that symmetry the README's preferred-axis example shows the criterion changes (outside Lean).
- Devices are restricted to the disagreement-bridge class: one of three charges, one of three comparison types (cross, first-first, second-second), each with an arbitrary randomized two-sign-to-one-bit channel, and only the exact probability of a one is retained.
- Recovery is exact, from exact probabilities over arbitrary finite real mixtures of legal assignments; no finite-sample or noise tolerance is claimed.
- Population.iff_design, calibrated and optimal hold only in the aligned model (same direction for both readings).
- The control Lean depends on sibling worktree folders (disagreement-bridge, minimum-recovery/otherness Pooled, forcing ChargeRefinements, otherness) and on a compiled obelisk-v6 at b52ee00; code/build-location points to a temporary directory, so replay requires the original layout.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `Anon.Population.criterion` (`control/Criterion.lean`): Assume 0<a<b<=1, S an allowed set of ordered unit-direction pairs that is closed under the cyclic axis rotation (u,v)->(rotate u, rotate v), and S nonempty. Then there exists a Device w whose averaged read recovers the target (the mean fraction of distinct names in the strict interior, over arbitrary finite nonnegative real mixtures of legal assignments on any finite nonempty network, with any allowed pair at any name) if and only if there is a real t != 0 with dot u v = t for every (u,v) in S. 'Recovers' means the target is constant on fibres of the read map (existence of a decoder on attained readings). Kernel axioms: propext, Classical.choice, Quot.sound.
- `Anon.Fan.necessary` (`control/Invariant.lean`): If S is cyclically closed and nonempty and a device w works on all mixtures of the four fan witnesses with hidden directions from S (worksOn a b w S), then some t != 0 equals dot u v for all (u,v) in S. Proof uses the rectangle identity Anon.Fan.rectangle: the readout difference between assignments bacc and iccc equals (b-a)^2/8 times a weighted sum of u_j v_j, and summing over the three cyclic rotations gives (sum of weights) times dot u v.
- `Anon.Fan.device_gain (and Anon.Fan.exists_device)` (`control/TunedDevice.lean`): For 0<a<b and t != 0 there is a device w such that for all unit directions u,v with dot u v = t and every corner c, the separated read equals 1/2 + |t|(b-a)^2/(6(1+|t|)) times the interior indicator of c. exists_device repackages this as existence of a nonzero gain g. Only a<b and 0<a are assumed, not b<=1.
- `Anon.Fan.impossible (with Anon.Fan.erased, Anon.Fan.gap)` (`control/Erasure.lean`): For any reals a,b, no decoder recovers the four-name fraction from the per-row endpoint multisets of the two rows plus the global per-name multisets: assignments bacc and iccc give identical lists (erased) but fractions 0 and 1/4 (gap).
- `Anon.Fan.no_alignment` (`control/Alignment.lean`): For every device w and all reals a,b, reading by name with the two preparations along perpendicular axes e1 and e2 does not recover the fraction; the readout is equal on bacc and iccc.

*Where its own notes say more than the Lean or the computation supports.*

- The README lead sentence 'The pairing has to survive long enough to make the comparison' is broader than the Lean: Anon.Fan.impossible rules out one specified erasure (per-row and per-name endpoint multisets) for this four-name example, and the README itself concedes that computing the joint count before erasure would also suffice.
- The ledger summary 'audited 10,990 theorems and found 146 removable premises' reads stronger than the evidence: the 10,990 check matches names and reported axiom lists against the compiled environment, not a byte-level rebuild of statements, and the 146 removals are binders that do not occur in the proof term (58 are typeclass instance arguments, many are unused side hypotheses such as 0 <= b). This is unused-hypothesis linting, not a test of logical independence; 1,429 negative premises were left untested.
- The criterion is stated for the specific nine-setting device class from disagreement-bridge with a fixed readout statistic (exact probability of one bit); joint quantum measurements and other query protocols are outside the theorem, as the README says, so it is not a general impossibility or optimality result for measurement.
- The criterion guarantees existence of a decoder for the known S; it gives no way to learn the calibration t from data, and the gain formula's operational use needs t as an input.

*Replay.* 9 of 11 Lean files pass; 64 theorems in them. Not passing: `code/DropProp.lean` (error); `code/Walk.lean` (error).

### prior-art-2026-12-11

**Obelisk results with no matching source reported (Codex prior-art reconciliation, 11 December 2026, against v6 main ceac0e4)**

Codex thread `01a26807`; 11 December 2026, 20:22-20:49 (file times).

*Question.* Which Obelisk results, from the v6 chapter at ceac0e4, the December 10 literature ledger and the December 11 session archive, still have no earlier source after a literature comparison, and which turn out to overlap known work?

*What it shows.* A prose literature reconciliation with no Lean. It compares two lists: the 14 top-tier IDs of the December 10 novelty ledger and the 18 corollaries tagged NEW among the 102 in THEORY.md at ceac0e4. Their union is 25 IDs, and 7 are on both lists (C22, C47, C52, C63b, C65, C66, C68). The review finds that three NEW entries overlap published work: C49 is 'known after translation for the unitary criterion' (Benatti, Chruscinski and Nichele, arXiv 2405.05794); C97 has 'substantial overlap' with Iohara, Lehrer and Zhang, with some parts still to compare; C99 is a 'formal corollary and known overlap' of Audenaert's quantum skew divergence and Fattal et al. It narrows other entries: C66 is conditional on external inputs, C90 is partial, C93's general case depends on Hadamard matrices, the source supports only the single-factor value of C95, C102 was checked only at n = 5, 6, and C100's priority is unverified. A cross-session inventory adds 23 candidates that each have a recorded negative search (9 recovered from archives, 14 from the ledger) and 19 lighter leads, and groups 102 cross-session entries (keys: 9 A, 4 R, 19 S, 70 P). The review does not establish worldwide priority, did not rerun Lean, and did not review the proofs; its only computations are small finite spot checks.

*What it assumes.*

- This is a snapshot against v6 main at commit ceac0e4 (102 corollaries; 18 NEW, 33 JOIN, 6 CITED, 45 CLASSICAL). Main now has 106 corollaries.
- The fresh searches were English web and arXiv only, with selected primary texts read. Non-English, paywalled and unpublished work is weakly covered. Citation chains were checked selectively, and no PDFs were retained.
- The review did not rerun Lean and did not independently review proofs. It relies on WALL.md statements and THEORY.md text.
- C66 is conditional: the central envelope and the peak value 0.0048588 are external inputs, and the unrestricted version is false.
- C90 is partial. C93's general constructions need Hadamard matrices; only k(9) = 11 is unconditional. C95: SwapPartition.lean supports only the single-factor value, not the connected sum named in the chapter. C102 was checked only at n = 5, 6. C100's bundle priority is unverified.
- The Iohara-Lehrer-Zhang reference is given as arXiv 1707.01196 here and as 1702.08128 in a later review; this is unresolved.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `spot_checks.py pxp (finite Python check, not Lean)` (`spot_checks.py`): For the open PXP chain with L = 1..14 sites, an exact integer walk enumeration confirms that every nested-commutator order below 2L-1 of the opposite-end response vanishes, that the order-(2L-1) term equals -(2L-1)!!, and that the order-(2L+1) term equals -(2L+1)!!/12 * (3L^2 + 2L + 11 - 3*sum_{r=1}^{L-1} 1/(2r-1)). This is checked for L <= 14 only (output in spot_checks.txt).
- `spot_checks.py parity (finite Python check, not Lean)` (`spot_checks.py`): For three-row comparison tables of width n = 1..9 with 3 or 4 labels, the largest number of tables that share one (row parity, column parity) record is max(3*2^(n-1) - 2, 1 + (3^n + 3(-1)^n)/4), which gives 1, 4, 10, 22, 61, 184, 547, 1642, 4921. The number of records attaining it is 8, 4, 1, 2 for n = 1..4, then 4 for odd n and 1 for even n. This is checked for n <= 9 only.

*Where its own notes say more than the Lean or the computation supports.*

- The title of Obelisk.md, 'Obelisk results with no matching source reported', describes the list, but its own body finds published overlaps for C49, C97 and C99, which are three of the 18 NEW entries it lists.
- The C102 row cites an observability search that looked only for the project's specific weighted graph and sensor, with finite checks at n = 5, 6. Later ledgers that list C102 (Krylov S2, n up to 10) as 'judged new' rely on this row, but the row covers neither n = 7..10 nor the general statement.
- The 23 'candidates with a recorded negative search' are search records. Their own text says a negative search cannot establish priority, and some of the underlying proofs are conditional or use known arguments.

### prior-art-2026-12-12

**Prior art for computation with Obelisk otherness (three-colour NAND gadget)**

Codex thread `01a267b6`; 12 December 2026, files 15:43, report and zip 15:46.

*Question.* Is the Obelisk result that three-colour 'otherness' constraints are Boolean-universal, with a direct NAND needing exactly four private vertices (17 edges, unique wiring), already in the literature, and which part of it is new?

*What it shows.* A literature review (Computation.md) plus one standard-library Python checker. It finds that finite Boolean universality of 3-colouring constraints with a reference triangle is classical (Greenwell-Lovasz 1974 via Alon-Dinur-Friedgut-Sudakov, Muller 1979, Daneshgar-Hajiabolhassan-Taati 2010, Daneshgar-Rahimi-Taati 2010, Bulatov 2021, Lagerkvist-Nordh 2019), and that the exact 17-edge local NAND (forcing/computation/ChargeGate.lean) is obtained edge-for-edge from Jack Doerner's 2026 three-helper, 15-edge OR drawing by Boolean duality plus one output complement; the checker confirms this mapping, reproduces Doerner's 12 labelled minimum ORs as the only exact ORs with three helpers among 2,105,409 edge subsets, and finds no exact NAND with at most three helpers. The only remaining candidate novelty is narrower: under these exact rules (shared F,T,B triangle, terminals guarded by B, private vertices counted) a direct NAND needs four private vertices (prose lemma, cross-checked by exhaustive search for k<=3) and at four the wiring is unique up to input swap (resting on the forcing/computation/search.py enumeration of 1,215,450 column sets plus single-edge-deletion witnesses). Priority for these narrower claims is stated as unresolved; nothing here is Lean, and global edge-minimality among graphs with more vertices is explicitly not claimed.

*What it assumes.*

- Model is fixed by choice: three shared reference vertices F,T,B pairwise adjacent; terminals x,y,z distinct and each adjacent to B (so Boolean); only inequality edges, conjunction and existential hidden vertices; a complemented internal wire costs a vertex; the gate must accept exactly the legal triples. The bound depends on these allowable constraints (Computation.md says so).
- The four-private-vertex lower bound is a prose proof; it is cross-checked only by exhaustive search for k <= 3 helpers.
- The uniqueness/classification at four helpers rests on a Python enumeration (search.py, 1,215,450 column sets) plus a prose column-merging argument; it is not formalised in Lean.
- Size and uniqueness claims do not assert global edge-minimality among graphs with more vertices.
- Diagram transcriptions of Doerner, CMU and Gungor are manual; programs verify only the stated mappings from those transcriptions.
- Priority for the four-helper minimum and classification is explicitly 'unresolved'; the search was mainly English-language and leaves unindexed diagrams and unpublished work as gaps.
- and 2 more, listed in `catalogue.json`.

*Main theorems.*

- `Lower-bound lemma (prose, unnamed)` (`Computation.md (section 'A short lower bound independent of the search')`): Hand proof, not Lean. In the model with a shared F,T,B triangle and three distinct terminals x,y,z each adjacent to B, any network with at most three private vertices that accepts rows 110, 101, 011 and rejects 111 must accept at least two of 100, 010, 001. Since NAND accepts only 001 among single-high rows, a direct NAND needs at least four private vertices, even if multiple hidden witnesses are allowed.
- `check_obstruction (exhaustive edge-subset check)` (`compare_gates.py; output compare_gates.txt`): Exact enumeration of every subset of optional edges touching k = 0..3 labelled helpers with frame and guards fixed (1 + 64 + 8,192 + 2,097,152 = 2,105,409 graphs): 114 graphs (all at k=3) satisfy the lemma's premise and none violates its conclusion; 0 graphs compute exact NAND; 12 compute exact OR, all relabelings of Doerner's OR. Finite check for k <= 3 only.
- `Four-helper classification (search.py rerun)` (`minimum.txt (rerun of ../forcing/computation/search.py)`): Over all 1,215,450 choices of four fresh witness columns (of 75 non-visible columns over three colours, length 4), exactly two maximal graphs realise NAND, exchanged by swapping inputs; each has a unique hidden extension per legal input. Zero successes for 0..3 internal vertices. compare_gates.txt shows that deleting any of the 11 non-frame edges admits a wrong Boolean row. Relies on the column-merging argument in prose plus Python enumeration.
- `check_diagrams (Doerner mapping)` (`compare_gates.py; output compare_gates.txt`): Doerner's OR (3 private, 15 edges, one extension per row) after the substitution 0->T, 1->F, N->B, a->c, b->b, c->d, z->a plus edges Bz, az equals the local 17-edge Obelisk NAND on every edge. CMU 15-251 Theorem 11.8 NAND has 7 private vertices, 23 edges, extension counts 2,3,3,2. Gungor's Fig. 7 seven-vertex NAND works in its own encoding but forces z=B on input T,F, which the Obelisk guard Bz forbids. Diagram transcriptions are manual.
- `Obelisk.Computation.no_binary_nand (referenced, not in this folder)` (`../forcing/computation/Binary.lean`): Lean, outside this folder: no network with two-colour (binary) inequality constraints and pins computes NAND; check.txt at b52ee00 (Lean 4.36.0) reports it depends on no axioms.

*Where its own notes say more than the Lean or the computation supports.*

- Computation.md's opening calls the four-helper minimum and classification 'the most specific result I could separate from the sources'; that is fair, but its sentence 'This proves the classification from the finite enumeration' rests on Python and a prose merging argument, not on a formal proof.
- Downstream overstatement (on main, not in this folder): ~/Developer/obelisk-v6/SYNTHESIS_72H_2026-12-14.md (line ~614 and table rows ~628-629) says the work 'extends the literature with a zero-axiom Lean 4 minimality and uniqueness proof of 4 private ports' and that Doerner's gadget is a '17-edge / 4-private-vertex OR gadget'. This folder contradicts both: the minimum and uniqueness are Python plus prose, not Lean; the Lean gate theorems use classical axioms and state no minimality; and Doerner's OR has 3 private vertices and 15 edges (the 17-edge, 4-private NAND is derived from it).
- SYNTHESIS_72H attributes the 2,105,409-graph check and the Doerner match to forcing/computation/Binary.lean; they come from prior-art-2026-12-12/compare_gates.py, and Binary.lean only proves the binary (two-colour) obstruction.

### session-review-2026-12-13

**Obelisk across local Codex sessions (24-entry prior-art review, Dec 13 2026)**

Codex thread `01a27121`; Dec 13, 2026, 14:39-14:51 (files written 14:48-14:49).

*Question.* Across every local Codex session up to Dec 13, 2026, which Obelisk results are the major ones, what exactly does each say, and what prior literature do they sit against?

*What it shows.* A prose review (Review.md) written by Codex thread 01a27121 after screening 645 indexed threads in 652 session segments (snapshot ending 20:43:06 UTC on Dec 13) without project or date filters; Coverage.tsv records per-segment counts of user turns, commentary, final answers and keyword hits. It summarizes 24 results, each in two to four sentences with its stated scope, a link to the source document (mostly in obelisk-v2/v3/v5 worktrees, ~/.codex visualization folders and obelisk-v6-wt packets) and a session pointer, then lists seven prior-art comparisons (on/off-detection tomography, Hsieh-Lostaglio-Acin channel compatibility, Bluhm-Rauber-Wolf compression, fermionic joint measurements, Iohara-Lehrer-Zhang Ising/Jones quotient, Yu and Xu-Liu-Chen for cohomology/Wyner, Cui et al. max-flow/min-cut, Buchanan et al. odd covers, Jacobson 1995). The entries themselves record several limits and negative results: the four-to-six label extension fails (forces probability -1/6), the Fibonacci cable residues defeat congruence batteries but leave exact vanishing open, the nine-null-direction result does not derive gravitational dynamics, the symmetry result does not compel an update, and the interval endpoint identity gives no comparative advantage. It proves nothing new: it states it does not certify every proof, does not establish publication priority, and its reruns of specified calculations are not a fresh Lean build. The rankings the session gave (a first one at 14:43 and a replacement at 14:51) are in the chat answers, not in this file.

*What it assumes.*

- Every one of the 24 entries is a summary of another folder's document; the review states that the linked document, including later corrections, governs the scope, and it did not re-verify general proofs.
- Entry-level scopes recorded in the file: v3 four-level witness only at diameter 2*sqrt(2) with port perpendicular to the negative port; identifiability result only on seven connected five-endpoint fixtures (finite apparatus result); Petersen obstruction only for three copies of the specified pairing projector with one installed qubit per edge; moving-capacity family only for t = 1 or t >= 3; Majorana compression bound only for fixed-order even monomials in the chosen basis, global optimum open; six-state simplex threshold 3 - 4*sqrt(3)/3 rests on an exact computer-assisted upper bound and is static; parity maxima order Theta(N/log N) uses an analytic proof; reusable matching records bound is for t >= 2 on 16t-16 occurrences, worst-case deterministic, no running-time conclusion; nine null directions requires four-dimensional optical geometry, conserved stress, a supplied comparison law and calibration assumptions; uniform closure takes the product law as an input; cover/ninth matching forces sqrt(2) only with positive d, nonconstant Gram data and dimension at most eight.
- Checks repeated for the review (nine-row polynomial factorization, Ising path tests through 14 endpoints, placement checks, 57- and 247-triple deletion certificates, 53,130 six-state sign patterns, Majorana savings bound, six/eight-endpoint checks) are reported only inside Review.md and the session transcript; no output logs are in the folder.
- Coverage counts include inherited material; keyword hits are navigation aids, not claims; 20 Guardian review threads have no messages; 618 of 645 threads have a final answer in the screen.
- Many linked source paths point outside obelisk-v6-wt (obelisk-v2, obelisk-v3, obelisk-v5 worktrees, ~/.codex visualization and project folders), so the review is not self-contained.

*Where its own notes say more than the Lean or the computation supports.*

- No overstatement found in Review.md itself; it limits its own scope explicitly (no proof certification, no priority claim, checks cover only specified calculations).
- The earlier ledger (artifacts.md line 279 and 392) quotes Review.md as saying it 'does not certify worldwide priority'; that phrase is not in Review.md. The file's wording is that it does not 'certify every proof, establish publication priority or cover inaccessible copies on other machines'. The 'worldwide priority' phrase appears to come from the session's chat answer.
- The title 'Obelisk across local Codex sessions' and the entry headings (e.g. 'One extra triple doubles the qubits', 'Petersen obstruction') read as general results; each body restricts them to a specified model (specified pairing projector, specified four-label ball, specified Pauli encoder, specific diameter 2*sqrt(2), etc.). Readers should take the body, not the heading.

### theorem-audit-2026-12-12

**Obelisk after the 24-hour reduction: theorem audit of Dec 11-12, 2026 work**

Codex thread `01a26d94`; Dec 12, 2026, about 22:09-22:28 Chicago (files dated 22:24-22:28); audits the window Dec 11 22:07 to Dec 12 22:07.

*Question.* Of everything the Obelisk sessions produced between Dec 11 22:07 and Dec 12 22:07 (Chicago), which theorem families are new, already known, conditional, or wrong, and what corrections or new proofs follow?

*What it shows.* A one-day audit that inventoried 964 delivered answers in 211 threads, 103 zips and 4 in-window commits, grouped the 156 top-level final answers into 38 families, and gave each a verdict: Known core 5, Conditional 9, Restricted 9, Corrected 6, Checked examples 2, and one each Refuted extension, Refuted prediction, Partial match, Reduction, Strengthened, Open, Context; no family was judged new. Its own additions are written (prose) proofs with exact or exhaustive small-case Python checks: a rank formula R = sum r_i + h and memory bound m*floor(d/2^R) >= 2^z for delayed Pauli questions, an exact assisted quarter-turn cost 2w-1, fewest masks 1,3,4,7,11,15 at ranks 1-6 (exhaustive search), NP-hardness of the general raw-state replay minimum, a count-9 example where all count probes agree but return groups differ (Z/3 x Z/3 versus Z/9), and a converse showing EdgeCone holds exactly when a <= cos psi for the 14 MemoryBisector entries on main (source read at bccd86d, no build), refuting none of them. The only Lean result is one file, ExchangeAudit.no_marked_reply: under the forcing-packet exchange axiom with a global four-colouring obeying the missing-colour rule, the 'marked half reply' equation never holds. Not shown: any Lean formalisation of the written proofs, a rebuild of the audited Lean, or a priority claim; prior-art searches were targeted, not exhaustive.

*What it assumes.*

- Audit window is Dec 11, 2026 22:07:37 to Dec 12 22:07:37 Chicago; later work is out of scope.
- The Lean file depends on the forcing packet modules (Partner, Axiom and their imports in ../forcing/consequences, axiom, universal) and on precompiled .olean files; exchange_check.sh compiles only exchange_colour.lean against existing builds and does not rebuild dependencies.
- no_marked_reply assumes the forcing exchange axiom, three distinct frame ports, and a global four-colouring obeying the missing-colour rule on all triples; local four-name frames are explicitly not excluded.
- Composition and memory bounds assume: exact reproduction of binary answer distributions, one fixed encoder before the question is named, every letter choice available on each allowed mask, no surviving correlated resource; pulse costs assume arbitrary auxiliary dimension, free auxiliary unitaries, fixed non-adaptive words. No hardware timing or energy claim.
- Fewest-mask values 1, 3, 4, 7, 11, 15 are exhaustive only for ranks 1-6; the large-h formula relies on an outside theorem; a prescribed mask span can require more masks.
- Count-nine minimality is for additive group type at a fixed reference with equality under all count probes; with both columns variable eight already suffices for a single count match.
- and 5 more, listed in `catalogue.json`.

*Main theorems.*

- `ExchangeAudit.no_marked_reply` (`exchange_colour.lean`): For any type P with operation H satisfying the forcing-packet exchange axiom (Axiom H from ../forcing/axiom/Axiom.lean), three pairwise distinct ports i, o, e, and any colouring w : P -> Fin 4 with w o = 0, w i = 1, w e = 2 that obeys the rule 'if a, b, t have three distinct colours then s H a b t has the fourth colour' for all a, b, t: for every port x, s H x (J H i o e x) o is not equal to e. Here J H i o e = s H i o composed with s H e (s H i o e), from Partner.lean. Recorded #print axioms: propext, Classical.choice, Quot.sound.
- `ExchangeAudit.impossible` (`exchange_colour.lean`): Finite lemma proved by decide: there are no colours a, b, c in Fin 4 satisfying the six missing-colour constraints ok 2 3 a b, ok 2 3 b a, ok 1 0 b c, ok 1 0 c b, ok 0 2 a c, ok 1 3 a c (64 cases). Used as the last step of no_marked_reply.
- `Bisector converse (written, Bisector.md; not Lean)` (`Bisector.md`): For eta = exp(i psi), 0 < psi < pi/2, 0 < a < 1, the one-edge implication EdgeCone(a, eta) used in main's MemoryBisectorEdge holds exactly when a <= cos psi; for every cos psi < a < 1 an explicit two-segment counterexample breaks it, with an exact rational instance (eta = (4+3i)/5, a = 9/10, defects 175/1089, 3325/14256, -175/1089) checked in boundary_checks.py. It breaks only the local proof method above threshold, not any of the 14 statements on main.
- `Delayed Pauli rank and memory bound (written, Composition.md; not Lean)` (`Composition.md`): For t tensor sites with local Pauli comparison tables D_i and an allowed covering set of masks with span C: the requested pairing rank is 2R with R = sum r_i + h, and the radical dimension z ranges over |E| - h <= z <= sum(n_i - 1) + dim C - 2R, every value attained; exact single-encoder storage needs m*floor(d/2^R) >= 2^z (m flags, d levels each). Checked exhaustively on all 33,867 symmetric zero-diagonal binary tables through 6 names and on small menus (compose.log).
- `Assisted quarter-turn cost and fewest masks (written, Gravity.md and Composition.md; not Lean)` (`Gravity.md`): In the composition-cost pulse model with an arbitrary auxiliary system and fixed words, every target of finite XOR width w costs exactly 2w - 1 quarter-turn pulses (upper bound by an explicit auxiliary X/I/Z assignment; floating-point dense-matrix test max error 1.2e-15 for small n). For X/Z masks of binary rank h, the worst-case cost lies between 3 and 4h - 1; the fewest masks giving worst cost 3 are 1, 3, 4, 7, 11, 15 at h = 1..6 (exhaustive branching, masks.log), and 2^floor(h/2) + 2^ceil(h/2) - 1 for sufficiently large h via Ellis-Sudakov Theorem 4.

*Where its own notes say more than the Lean or the computation supports.*

- README title and lead ('Obelisk after the 24-hour reduction'; 'The graph reduces to the distinctions...') present the reduction as a result, but the README itself says the deterministic future quotient is the classical behaviour quotient; only the per-row repairs are the audit's work.
- README links several results as '[Proof]' (NP-hardness of the raw-state minimum, count-nine separation, delayed-Pauli bound, 2w-1 pulse cost, bisector converse). These are written prose arguments with small finite or floating-point checks; none is formalised in Lean. The NP-hardness reduction in particular is prose only.
- The README table row on the four-colour law cites 'the new Lean proof' and in the same cell the Q(sqrt(-7)) separation of exchange from orderability; only the colouring incompatibility is in Lean, and the Lean statement formalises the 'marked half reply' as the equation s H x (J x) o = e under the forcing-packet axiom, not the broader charge-name interpretation in the prose.
- 'I found no external result contradicting any of the 14 new v6 theorem statements' rests on a source read at bccd86d without a build and on targeted, not exhaustive, literature searches.
- and 2 more, listed in `catalogue.json`.

*Replay.* 0 of 1 Lean files pass; 0 theorems in them. Not passing: `exchange_colour.lean` (missing-import).

### tonight-theorems

**Obelisk theorem review, evening of December 11, 2026 (378-record register)**

Codex thread `01a26729`, `01a26830`; December 11, 2026, files written 21:28 to 21:44 Chicago time.

*Question.* Which theorem-like results produced across the Codex threads, ChatGPT conversations and repository branches on December 11, 2026 (especially 6 pm to 9:32 pm Chicago time) are worth putting in front of a skeptical reader, and how does each compare with the literature?

*What it shows.* The folder is a register, not a proof package: 378 records (Theorems.csv/json) of claimed results gathered from 17 Codex threads, 14 ChatGPT conversations, archived transcripts and 185 local commits, each with a claim, its limits, a source location, an evidence note, a proof-status label (paper 173, mixed 97, formal 88, computation 16, open 3, refuted 1) and a comparison label (candidate 143, overlap 131, classical 66, unresolved 38). Findings.md picks seven results to read first (parity transition Q56-Q60, hidden-state separation S08-S09, Petersen installed capacity S14, six-state simplex B11, completion regimes Q21-Q22, private communication F28-F31, gravity sign/record bounds G68 and G74) and records limited literature checks, one of which shows the noisy-Hadamard frontier T05 already appears in Heinosaari et al. (arXiv 1710.00878, Eq. 46) after substituting p=(1-r)/4. The folder's own checks are selected re-runs of other folders' Python scripts and six Gravity 03 Lean checks (replays.txt, all reported passing) plus a small exact-arithmetic script (crosschecks.py) checking a 12-bit memory counterexample (total variation 63/128, every parity gap 1/65), a 36-bit rank-37 filter example, and the Pauli substitution identity. It did NOT rebuild any proof, does not establish novelty or priority for any record ('No worldwide first is established by this count'), and the register's one refuted entry (Q08) and three open entries (Q14, T27, C66) are recorded as such.

*What it assumes.*

- Every result in the register lives in another folder or conversation; this folder only indexes and labels them, with source paths into obelisk-v6-wt, ~/.codex/visualizations, turn-master-1/history and private ChatGPT links that do not resolve without the original workspace and signed-in accounts.
- Status labels: paper 173, mixed 97, formal 88, computation 16, open 3 (Q14, T27, C66), refuted 1 (Q08: folded Bell degree need not reach the memory deficit). A 'formal' label means a Lean statement exists or was reported; the README warns that a Lean label does not certify surrounding claims.
- 'candidate' = merits priority review; 'overlap'/'classical' mark known ingredients. The literature checks were limited searches against specific statements; T05 is already in Heinosaari et al. 2017.
- Date window is 6 pm to 9:32 pm Chicago time on Dec 11 using reply times, commit times or file modification times; dates locate activity and do not establish priority.
- crosschecks.py results are finite exact checks (plus one floating-point ratio 1.0733), not proofs of any asymptotic statement.
- Theorems.csv records 21 ChatGPT previews capped at 20,000 characters and 18 turns with no visible assistant body; private sessions and unsaved work are not covered.

*Main theorems.*

- `Register Q56 (parity transition, Q56-Q60)` (`parity-transition/switches.md:14 (cited, outside this folder)`): Register claim, status mixed: label rows and columns of an N-by-N square, keep only row and column parities; for sufficiently large N every extra label from three on changes the most ambiguous record until a last switch at index N/(ln N - 2 ln ln N + c + o(1)), c = ln 2 for even N, ln 4 for odd N. The all-size asymptotic argument is written prose; Interval.lean (no_skip, change_count) checks only the discrete implication assuming the hard estimates; a finite census through side 64 passed.
- `Register S08-S09 (hidden-state separation)` (`~/.codex/visualizations/.../kernel/Memory.md (cited, outside this folder)`): Register claim, status mixed: a classical machine whose internal predictions must obey every affine identity visible in future observations can need more states; equality holds through four hidden states, five can require six, and with h addresses and b symbols the two costs can be hb versus b^h. Lean checks selected ingredients only; the first-failure proof and exponential construction have different formal coverage.
- `Register S14 (Petersen installed capacity)` (`~/.codex/visualizations/.../frontier/Placement.md (cited, outside this folder)`): Register claim, status paper: for three layers on the Petersen graph, allowing at most 0, 1, 2 or 3 moved installed qubits gives minimum totals 17, 17, 16, 15; a joint formula for movement, purchases and shared randomness. Finite algebra (1,080 mixed configurations) re-ran; the general converse is on paper only.
- `Register B11 (six-state simplex)` (`obelisk-v6/research/record-cutoffs/six_sharp.md:7 (on main)`): Register claim, status mixed: six bounded five-coordinate readouts reproduce all ten signed axial preparations exactly through contrast 3-4*sqrt(3)/3, with the optimal simplex unique up to symmetry at equality. Lean (HadamardSix.lean on main) supplies the witness and contrast bounds; the converse is a written proof plus finite classification checked over 53,130 patterns in 152 orbits.
- `Register Q21-Q22 (completion regimes)` (`light-inquiry/synthesis/02.md:88 (cited, outside this folder)`): Register claim, status paper: for a specified product visible record with arbitrary compatible hidden correlations, an advantage from correlated hidden completions appears already at two copies or never; the many-copy deficit has three regimes set by the block spectra. A free reference changes the task.

*Where its own notes say more than the Lean or the computation supports.*

- Findings.md opens 'What survives the evening review?' and states the seven 'read first' results in theorem form, but in the register only L02 among highlighted items is labelled formal; Q56, S08, B11 and G74 are 'mixed' and S14, Q21, F28, G68 are 'paper' (written arguments not checked here). The table's caveat column says this, but the headline sentences read as established results.
- The 143 rows labelled 'candidate' (and the 94 rows in Candidates.csv) mean 'merits direct priority review', not novelty; several rows describe the same result. Findings.md says so, but the count invites being read as a count of new theorems (the main repository's SYNTHESIS_72H file summarizes it as '94 candidates').
- README says crosschecks are 'independent spot checks' and replays.txt ends 'All checks passed', but replays are selected re-runs of other folders' scripts on temporary copies; no full proof rebuild was done (README states this).

## Manuscripts

### cell-and-milieu

**The turn the cell did not take**

Codex thread `01a2677b`; Dec 11 2026, files 18:24 to 20:15 (CST); SHA256SUMS written 20:15.

*Question.* When a rotating light sensor (modelled on a swimming single-celled alga) returns to its starting orientation, how much retained memory does it need to answer later questions about readings it could have made, and what would show that a cell uses an internal model rather than a fixed reflex?

*What it shows.* An essay (CELL.md, built into the offline reader The-turn.html) that mixes a literature review on Chlamydomonas phototaxis, Paramecium and Stentor electrophysiology, Physarum memory, and Uexkull/Canguilhem/Peirce on signs with a few short paper proofs about idealized detectors. The proofs show: (1) for a sensor s(phi) = b + a cos(phi - theta) with known b and a, the two worlds 'light at +beta' and 'light at -beta' (0 < beta < 180 degrees) give the same final reading, and one stored sign bit, added to that real-valued final reading, answers every later angular query exactly, while without it the best chance of naming the brighter quarter-turn is 1/2; (2) the standard counting argument that exact answers to a family of later questions need exactly K retained states (K = number of distinct answer rows), applied to a half-bright aperture with 2N slots gives 0, 1 or log2 N bits depending on which question is allowed, and the same K is a lower bound on the dimension of any quantum record with no shared resource; (3) for finite horizons a lookup table reproduces any deterministic simulator's behaviour, so behaviour alone cannot establish internal simulation. A Node script checks the JavaScript simulator against these closed forms in floating point. Nothing here is Lean, no biological measurement was made, the essay explicitly withdraws any claim that cognition or consciousness follows from the boundary equations, and whether any organism compares internally generated consequences of actions is left open.

*What it assumes.*

- No Lean; all mathematical results are short paper proofs in CELL.md.
- Ideal sensor law s = b + a cos(phi - theta) with b >= a > 0, b and a known, noiseless channel, unchanged scene; unknown contrast, noise, extra harmonics or a changing scene change the problem.
- The one-bit result is in addition to retaining the real-valued final reading and calibration; if beta is fixed and known, it could be hard-coded.
- The K-state counting bound counts history-dependent resources at readout only; measurement cost, working memory and decoder size are excluded. It is the standard one-way communication-complexity argument.
- The quantum lower bound covers exact answers and assumes no additional correlated resource; approximate answers are a different problem.
- Growth of required memory with N holds in the idealized family only; finite noise, bandwidth or phase precision could cap it.
- and 3 more, listed in `catalogue.json`.

*Main theorems.*

- `One bit after the body comes back (paper proof, no Lean name)` (`CELL.md (section 'One bit after the body comes back')`): Ideal noiseless sensor s(phi) = b + a cos(phi - theta), b >= a > 0, with b and a known; the light is at +beta or -beta with 0 < beta < 180 degrees. After a full turn back to angle 0 the final reading x = a cos beta is the same in both worlds. Storing the sign sigma of the reading at 270 degrees lets s_hat(u) = b + x cos u + sigma sqrt(a^2 - x^2) sin u equal the true reading for every u; a reader with only x answers 'which quarter-turn is brighter' correctly with probability 1/2 for equally likely worlds, and for a single query u its best worst-case error is a sin(beta)|sin u|. The bit is additional to the stored real final reading and known calibration; at beta = 0 or 180 the bound vanishes.
- `Rotation average and delayed push (paper proof)` (`CELL.md (section 'What rotation buys'); numerically checked in check.js`): For the same sensor over one uniform revolution, 2<s(phi)e(phi)> = a e(theta), and a push along the body axis proportional to s(phi - delta) - b gives twice-mean push a e(theta + delta), whose component toward the source is a cos delta; a half-cycle delay reverses it with total input and mean-square response unchanged. Also holds for 3 or more equally spaced samples.
- `Counting proposition for retained states (standard, paper proof)` (`CELL.md (section 'How many bits are in one loop?')`): For a finite family of histories, if their answer rows to all permitted later questions take K distinct values, exactly K retained states are necessary and sufficient for exact answers (ceil(log2 K) bits). For a 2N-slot aperture bright on slots k..k+N-1 (k in 1..N, N even >= 2): 'how many slots bright' needs 1 row (0 bits), 'was slot N/2 bright' needs 2 rows (1 bit), 'was slot j bright, j revealed after the sweep' needs N rows (4 bits at N = 16). Stated as the standard one-way communication-complexity argument; no priority claimed.
- `Quantum record lower bound (paper proof)` (`CELL.md (subsection 'Could a quantum memory use fewer dimensions?')`): For exact answers and no additional correlated resource, states for K distinct answer rows must have pairwise orthogonal supports, so the accessible quantum record needs dimension at least K; K orthogonal states suffice. At 16 starts, four qubits are necessary and sufficient for the late-query task. Approximate answers are not treated.
- `Behavioural equivalence of a lookup table (paper proof)` (`CELL.md (section 'Where simulation could enter')`): For a finite horizon and finite observation and action alphabets, any deterministic simulator with fixed initial state is reproduced on every adaptive external test by the table of its next action per history (induction on step number). So behaviour alone cannot establish internal simulation; also the fixed rule 'turn toward the remembered side' passes every symmetric +/-u test.

*Where its own notes say more than the Lean or the computation supports.*

- The earlier ledger's one-line summary 'One stored sign bit necessary and sufficient' drops the scope that CELL.md itself states: the bit is in addition to a stored real-valued final reading, with b and a known, two mirror-image worlds only, noiseless, and it 'gives no universal physical memory cost'.
- The title and framing ('the turn the cell did not take', bioelectric semiosis) suggest a finding about cells; the mathematics concerns an idealized flat detector with a prescribed roll, and no biological measurement or data analysis was done (README says so).
- README calls the tests checks of the models; check.js only compares the JavaScript simulator with the closed-form formulas in double precision (tolerance 1e-11) on integer-degree grids and N up to 256. It does not check the proofs; the quantum and behavioural-equivalence arguments are paper proofs, as README itself concedes.
- README states 'The HTML5 parser reported no errors'; no parser log is kept in the folder, and README says no visual browser check was done.

## Software

### obelisk-core

**Obelisk Core: native Swift MCP compiler for the binary x sign algebra, with Lean kernel proofs and eight replay studies**

Codex thread `01a26fb9`; Dec 13, 2026, about 12:17-13:57 (package files); zips 12:22-14:10.

*Question.* Can the Obelisk 'binary x sign' algebra and the original Obelisk constructions (finite recovery, force switch, six-test exchange reduction, curvature construction) be packaged as one sandboxed native program that Claude can call on new problems, and what do replays of the original results through it show?

*What it shows.* A Swift 6.3 arm64 executable (bin/obelisk-core, current build SHA-256 257b04c0...) exposes two MCP tools (obelisk_schema, obelisk_compile) with about 17 operations: signed Pauli-type words (x,z,p) with i^p X^x Z^z normal form, exact Gaussian-rational operators, finite recovery and quotients, quantum and stochastic models, SAT counting, the original force-switch compiler with graph propagation and a phase-fold solver, and a Hall-Paige group-table recognizer. Its Lean content is small: proofs/BinarySign.lean proves that the signed-word multiplication acts compatibly and is associative for every word length n and that the derived crossing equals AND; proofs/ForceSwitch.lean is a byte-identical copy of inevitability/Inevitable.lean (3-coloring switch is forced exactly when a 3-CNF is unsatisfiable, in an abstract extension semantics); replay/original-complexity/OneOther.lean proves 3-SAT equisatisfiable with systems of the one-exchange ternary test (6 tests per clause); replay/curvature-boundary has two small files (Z/4 has no transversal while (Z/2)^2 does; Hessian of a two-case log-partition function is 0 or 1/4). The replays measure exponential lower bounds only for the program's own solvers under fixed variable orders (residual states 3(2^n-1), 2^m fold signatures, 2^m propagation branches) and give exact small computations (critical binomial widths 6 and 8; 4,161 two-clause formulas agree with direct SAT). It does NOT prove anything about P vs NP: every P=NP / P!=NP statement in the replays is a conditional or written argument, and the agent says so.

*What it assumes.*

- The Swift executable runs only on Apple silicon macOS 15+, under the bundled sandbox-exec launcher; building needs Swift 6.3.
- Bounded program: 64 steps, 512 cases, 12 probes, 4,096 cells per word, dense matrices up to 32x32, 127-bit rationals, 2,048 labels / 4,096 incidence rows for the fold, group tables of order at most 128, plus a deterministic work budget; exceeding a bound returns an error.
- Quantum, stochastic, projective and link operations take their extra structure (coefficient field, trace rule, transitions, readouts) as supplied data; PROVENANCE says these models have explicit extra premises not derived from binary x sign.
- The four-valued phase i^p uses an independent complex scalar; the real algebra has only a two-valued sign.
- ForceSwitch.lean works in an abstract extension semantics; the graph-to-semantics translation is a paper proof (stated in the file).
- OneOther.reduction needs B to be a two-element type with s the swap (Law s), or an involution with a reversing Boolean coloring (matchingReduction).
- and 7 more, listed in `catalogue.json`.

*Main theorems.*

- `Obelisk.BinarySign.grouping` (`proofs/BinarySign.lean`): For every n and all words a,b,c in Word n (two Bool masks of length n plus a phase in Fin 4, multiplied by XOR of masks and phase sum plus 2*parity(left z AND right x)), (a*b)*c = a*(b*c). Associativity of the signed-word product for all finite lengths.
- `Obelisk.BinarySign.compiled_action` (`proofs/BinarySign.lean`): For every n, words a,b, input mask and phase p, acting by the product a*b equals acting by b and then by a (the word action is a monoid action of the multiplication). Companion lemmas: fourMoves (exchange/conditional applied alternately four times flips the mark), crossing_eq_and (the crossing sign is AND), choose_eq (selector built from XOR and crossing equals if-then-else).
- `Inevitable.inevitable` (`proofs/ForceSwitch.lean`): For any list F of signed 3-clauses: the switch bit is equal to the false palette color in every extension (Extend F s) iff F is unsatisfiable. Extend is defined directly by an existential over clause gadgets built from triangle 'corner' predicates on Fin 3; the file comment states that translating an actual graph into this language is a paper proof. Companions: contract (Extend F s iff s=false or Sat F), supplied, oneEdge, complete (kernel-invariant relations on 3-color assignments are recovered by palette probes). Byte-identical copy of obelisk-v6-wt/inevitability/Inevitable.lean.
- `OneOther.reduction` (`replay/original-complexity/OneOther.lean`): For any type B with a map s satisfying Law s (s x = y iff x != y, i.e. B has exactly two elements and s swaps them) and any inhabitant a, a list F of 3-clauses is satisfiable iff the compiled test list (6 tests per clause, size theorem) has a realization where every triple (x,y,z) satisfies s x = y or s y = z or s z = x. matchingReduction gives the same for any involution s with a Boolean coloring reversed by s. The file states it proves equisatisfiability, not Cook-Levin.
- `OneOther.allPatterns` (`replay/original-complexity/OneOther.lean`): Any Boolean ternary relation R invariant under complementing all three inputs is determined by its values on the four equality patterns (table3); tableCases lists the resulting forms (empty, NAE, or conjunctions of equalities/disequalities) when constants are rejected.

*Where its own notes say more than the Lean or the computation supports.*

- replay/original-complexity/summary.json states 'Uniform polynomial-time feasibility of finite systems of the one-exchange ternary relation iff P=NP.' The Lean (OneOther.reduction) proves only equisatisfiability; NP-membership, polynomial size of the compiler as a complexity statement, and Cook-Levin are not formalized (the file itself says so). The README does call the class-level transfer a written argument.
- replay/entropy-chain README: 'Thus P=NP iff some E_n=0, and P!=NP iff every E_n=1' is a prose argument with no Lean; the native run only computes conditional entropy on one SAT/UNSAT pair.
- replay/curvature-boundary README: 'Lean verifies the zero versus 1/4 separation ... A polynomial-time evaluation of this Hessian ... would decide the general exact-cover instance.' The Lean only computes the Hessian of log(1+e^s) versus s; the exact-cover reduction is cited from gravity-complexity and not proved in this folder.
- README 'Kernel proof' link for the compiler: BinarySign.lean proves associativity, action compatibility, crossing=AND and the selector; it does not prove the Walsh-transform dense-matrix compilation, the Gaussian-rational arithmetic or any other operation of the Swift program correct (PROVENANCE.md states this scope correctly).
- and 3 more, listed in `catalogue.json`.

*Replay.* 5 of 5 Lean files pass; 64 theorems in them.

Later version of: ~/Developer/obelisk-v6-wt/Obelisk-Core-1.0.0-arm64.zip (binary fbaa92..., base package); ~/Developer/obelisk-v6-wt/Obelisk-Core-Self-Replay-1.0.0-arm64.zip (+ replay/self-v1); ~/Developer/obelisk-v6-wt/Obelisk-Core-Original-Complexity-Replay-arm64.zip (+ replay/original-complexity).

### obelisk-local

**Obelisk Local 1.6.0: a sandboxed Python MCP server and CLI that runs Obelisk calculations locally, with three standalone Lean files for the recovery criterion and 44 finite support tables**

Codex thread `01a26fb9`; Dec 13 2026, 08:05 to 12:04 (releases 1.0.0 at 08:26 through 1.6.0 at 12:03; thread finished 14:31 after the Core work).

*Question.* Can the Obelisk algorithm and the v6 research calculations be packaged as a local tool set that Claude Code (or a shell user) can run on arbitrary new problems, with replayable results?

*What it shows.* The folder is the live build workspace of Obelisk Local 1.6.0 (Dec 13 2026, Codex thread 01a26fb9): a Python 3.12 MCP stdio server and CLI for macOS arm64 that exposes 84 tools (recovery tables, finite models, binary x sign algebra, memory, composition, quantum, dynamics, science and replay tools), runs each call twice and returns a SHA-256 receipt, and ships a private zip snapshot of obelisk-v6 at b52ee004. Its own Lean content is small: proofs/Obelisk/Recovery.lean is a copy of main's recovery_iff_constant_on_fibres (a target is decodable from a reading exactly when it is constant on the reading's fibres); proofs/Otherness.lean proves that a Boolean list audit equals that criterion on a finite enumerated type, that adding a probe repairs exactly the colliding pairs, and that any second complete bit equals the first XOR a function of the old record; proofs/Trials.lean checks 44 concrete lists of (record, target) pairs, 18 recoverable and 26 not. The Lean does not see what the tables mean: the finite models and their encoding into pairs are built in Python (proofs/cases.py), so the Lean confirms only that each listed table has or lacks a collision. It does not show any complexity-class result (the session found no P vs NP proof and said so), it does not compile the full Obelisk corpus (its own audit leaves 1,442 Python entries deferred, 77 JavaScript files unported and 231 Lean modules unfinished), and the agent itself later said Python never became part of the mathematical algorithm and moved to a Swift build, Obelisk Core.

*What it assumes.*

- The Lean results in Otherness.lean that concern a finite audit (audit, audit_failure) assume a list containing every element of the type and decidable equality.
- binary_repair and irreducible_bit assume a given bit q already makes the record injective; irreducible_bit also assumes the record alone is not injective.
- The 44 Trials theorems are about explicit small lists of natural-number pairs; their scientific meaning depends on the Python generator cases.py, which is not formally checked.
- The Lean files target Lean 4.36.0 with Lean core only (no Mathlib); Otherness.lean replaced two Mathlib conveniences with core proofs.
- No recorded output of proofs/check.sh was found in the folder; the Lean pass is the session's own claim in docs/verification.md.
- Python test logs: .validation/test12.log (Dec 13 09:37) 116 tests FAILED (failures=4); .validation/test16.log (12:04) 153 tests OK. docs/verification.md also cites a 147-test pass for an intermediate release.
- and 4 more, listed in `catalogue.json`.

*Main theorems.*

- `Obelisk.recovery_iff_constant_on_fibres` (`proofs/Obelisk/Recovery.lean`): For any types X, Y, Z and functions read : X -> Y and target : X -> Z: a decoder from the readings that actually occur to Z reproducing target exists if and only if any two states with the same reading have the same target. No finiteness or other hypothesis; uses Classical.choice. Identical in substance to the theorem of this name already on main (WALL.md).
- `Obeliskal.audit (with Obeliskal.audit_failure)` (`proofs/Otherness.lean`): Assuming decidable equality on Y and Z and a list xs that contains every element of X (so X is finite and enumerated), the Boolean check verify xs r q (all pairs a, b with r a = r b have q a = q b) returns true exactly when q is recoverable from r; audit_failure: it returns false exactly when there are a, b with r a = r b and q a different from q b.
- `Obeliskal.improve (with Obeliskal.probe_minimal)` (`proofs/Otherness.lean`): For any functions r, q, t: t is recoverable from the paired record (r, q) if and only if, for every pair a, b with the same r-reading and different targets, q separates them. probe_minimal is the forward direction for one such pair. General types, no finiteness.
- `Obeliskal.binary_repair` (`proofs/Otherness.lean`): Assume q : X -> Bool completes r, meaning (r, q) is injective. Then for any other bit p : X -> Bool, (r, p) is injective if and only if the bit p XOR q is recoverable from r alone.
- `Obeliskal.irreducible_bit` (`proofs/Otherness.lean`): Assume (r, q) is injective for some q : X -> Bool and r alone is not injective. Then no Unit-valued probe makes r injective, and a bit p makes (r, p) injective exactly when p = offset(r) XOR q for some function offset of the occurring readings. Quantified over all functions, no linearity assumption.

*Where its own notes say more than the Lean or the computation supports.*

- README opens with 'gives Claude Code 84 local tools' and says the corpus audit 'covers all 1,910 previously source-only files'; the audit covers them only in the sense of listing them: docs/corpus.md records 1,442 Python entries deferred, 77 JavaScript files unported and 231 Lean modules unfinished.
- The session's own framing ('compile the actual Obelisk algorithm ... in its entirety') is not met: the agent later retracted that Python never became part of the mathematical algorithm and built Obelisk Core in Swift instead.
- check.sh echoes 'Checked ... the 44 support tables' and the docs call these Lean checks of the original supports; the Lean checks only that each listed natural-number table is or is not functional. Which physical or logical question a table encodes is decided by Python (cases.py), which Lean does not verify.
- 'Every successful CLI and MCP call compares two executions' and the SHA-256 replay receipt show determinism of the Python run, not correctness of the calculation or of the modeling.
- and 2 more, listed in `catalogue.json`.

*Replay.* 6 of 7 Lean files pass; 106 theorems in them. Not passing: `.validation/Joined.lean` (error).

On `main`: `core/Obelisk/Recovery.lean (Obelisk.recovery_iff_constant_on_fibres, listed in WALL.md)`, `core/Guardrails/Obelisk/Recovery.lean`. Earlier version of: obelisk-core (Swift arm64 successor, Obelisk Core 1.0.0 and Curvature build, same thread 01a26fb9); Obelisk-Core-1.0.0-arm64.zip / Obelisk-Core-Frozen-1.0.0-arm64.zip and ~/Developer/obelisk-core-frozen. Later version of: Obelisk-Local-1.0.0.zip (24 tools); Obelisk-Local-1.1.0.zip; Obelisk-Local-1.2.0.zip.

## Other

### parity-frontier

**How often does the most ambiguous parity record change?**

Codex thread `01a2677b`; 11 December 2026, files dated 20:41-20:54.

*Question.* On an N x N table whose cells record whether a row label and a column label differ, which record of row and column parities is compatible with the most distinct tables, and how many times does that maximizing record change as the alphabet size q grows?

*What it shows.* In written proofs (not formalized), the folder argues that on an N x N square the set of maximizing parity records changes Theta(N/log N) times as q grows from 3, with explicit constants: every q from 3 to floor(N/(12 log 2N)) has a unique maximizer alternating between the all-zero and all-one difference records, and for large N every q >= (2+eta)N/log N shares one maximizer, giving (1/12-o(1))N/log N <= J_N <= Q_N <= (2+o(1))N/log N. Supporting written results: an exact formula for the 3-label maximum on every m x n rectangle with m,n >= 5 (unique all-zero maximizer; sharp, since 4 x 4 has a three-way tie and the 4-row tie persists at all widths), a constant-record theorem for each fixed q once min side >= 12q log(2q), the exact maximum and all maximizers for 3 rows and any width at every q >= 3, square asymptotics with unrestricted labels, and an exact criterion for which unread cells can hide a difference (allowed cycles of half-length up to 2q-2, with an optimal 3-label sensing design at N=(p+1)(p^2+1)). The two Lean files check only the natural-number arithmetic behind the 3-row classification and the Theorem 1 competitor gap; the combinatorial reductions, the asymptotics and the cycle classification are not formalized. Exact Python censuses (e.g. the full 24 x 24 sequence, nine changes from q=3) agree with the formulas on the cases checked. Not shown: the exact constant in Theta(N/log N) (left between 1/12 and 2; sharpened later in parity-transition) or that the changes are monotone in the middle range.

*What it assumes.*

- Model: each of the m rows and n columns gets one of q labels (repeats allowed, unused labels allowed); a cell is 1 if labels differ (difference convention) or agree (equality convention); a record is the m+n row/column parities; fiber size counts distinct tables, not label assignments; positions are fixed and labels are anonymous.
- Conventions flip between chapters: fixed.md and width.md use difference coordinates; maxima.md uses equality coordinates (flip all row bits if n odd, all column bits if m odd).
- Theorem 1 (exact 3-label maximum, unique all-zero maximizer) requires both sides >= 5; at 4 x 4 there is a three-way tie at 68, and with 4 rows the tie persists for all widths.
- Theorem 2 (constant maximizer tau = [q even][m = n mod 2]) is a sufficient threshold: min(m,n) >= 12 q log(2q); the error bound is 40 q^4 exp(-l/(2q)).
- Theorem 3 bounds: lower range uses Theorem 2 for q up to N/(12 log 2N); upper range uses the square theorem, valid only for sufficiently large N; transitions in the middle range are not claimed monotone.
- Square theorem and fixed-height results in maxima.md are asymptotic (N or n to infinity) and are written proofs only.
- and 5 more, listed in `catalogue.json`.

*Main theorems.*

- `ParityFrontier.Width.walk_formula` (`Width.lean`): For every natural t, the recurrence walk 0 = (1,0), walk (t+1) = (3*P_t, C_t + 2*P_t) has closed form: for even t, 4*C_t = 3^t + 3 and 4*P_t + 1 = 3^t; for odd t, 4*C_t + 3 = 3^t and 4*P_t = 3^t + 1. Pure arithmetic; that C_t and P_t count singleton words is argued in width.md, not in Lean.
- `ParityFrontier.Width.endpoint_formulas` (`Width.lean`): For n >= 1, with left n = 3*2^(n-1) - 2 and right n = 1 + C_n: 4*left n = 6*2^n - 8 and 4*right n = 3^n + 7 (n even) or 3^n + 1 (n odd). Arithmetic identities on these defined numbers.
- `ParityFrontier.Width.no_mixed_maximum` (`Width.lean`): For either value of the flag extra (true standing for q >= 4) and all n >= 3, t >= 1, d >= 1 with t + d = n: mixedOther extra t d < mixedCentral extra t d < max(left n, right n). These are the defined count formulas for records with mixed column parities; the Lean proves only the inequalities between the formulas, not that they are the table counts.
- `ParityFrontier.Width.endpoints` (`Width.lean`): left n = right n at n = 1, 2, 4; left 3 > right 3; and left n < right n for every n >= 5. This is the arithmetic behind the claim that the 3-row maximizer switches families at width 4.
- `ParityFrontier.Width.width_two` (`Width.lean`): For either flag value, mixedCentral extra 1 1 = left 2 and mixedOther extra 1 1 < left 2 (checked by decide).

*Where its own notes say more than the Lean or the computation supports.*

- The bold headline 'changes Theta(N/log N) times' rests entirely on written proofs (combinatorial reductions, Fourier/saddle-point square asymptotics in maxima.md); the README does say these are not formalized, but the Lean files check only integer inequalities, so the Theta claim has no machine-checked component.
- Theta(N/log N) hides that only the constants 1/12 (lower) and 2 (upper) were established, and the upper bound holds only for sufficiently large N; the follow-up folder parity-transition says 'The earlier argument only placed it between 1/12 and 2'.
- The earlier ledger entry 'L (2 lemmas)' undercounts: there are 2 Lean files with 11 theorems in total (8 in Width.lean, 3 in Three.lean), all arithmetic.

*Replay.* 2 of 2 Lean files pass; 11 theorems in them.

Earlier version of: ~/Developer/obelisk-v6-wt/parity-transition (later follow-up study, Dec 11 21:26, that sharpens Theorem 3 to J_N = Q_N - 2 and Q_N = N/(log N - 2 log log N + c_N + o(1)); a sequel rather than a re-edition).

### parity-transition

**Every switch up to the last (parity-record switching law on N x N label tables)**

Codex thread `01a2677b`; 2026-12-11 21:21-21:26.

*Question.* As the number q of labels grows, how many times, and at which q, does the set of row/column parity records fitting the most N x N difference tables change, and what is the exact asymptotic of the last change?

*What it shows.* In written proofs (switches.md, rounding.md, exclude.md, uniform.md, small.md), it claims that for all sufficiently large N the alphabet sizes where the winning parity record changes form exactly the interval {3,...,Q_N}. That gives J_N = Q_N - 2 and Q_N = N/(log N - 2 log log N + c_N + o(1)), with c_N = log 2 for even N and log 4 for odd N. It also gives the complete order of winners (O / E / M; even N has an extra mixed interval of about N log log N/(2 log^2 N) alphabet sizes) and a same-parity step law: Q can only stay the same or grow by 2 when N grows by 2. Lean proves only the discrete bookkeeping. If one assumes the parity pattern, the changes are consecutive and number Q-2, and the stated strict integer inequalities force a step of 0 or 2. The analytic characterization is not formalized. An exact integer census of all records for 5 <= N <= 64 and 3 <= q <= N+1 agrees with the predicted order and consecutive switches; no split record wins or ties. Constant-margin-only comparisons extend to sides 65-256, 500, 501, 1000 and 1001, but they do not exclude split records at those sizes. The corrected rounding formula gives the exact last switch on 54 of 60 checked sides and misses by 2 at sides 12, 17, 18, 24, 45 and 58. No general starting size N0 is established, and publication priority is open.

*What it assumes.*

- All asymptotic statements hold only for N sufficiently large. No explicit threshold N0 is given, and the README says no general starting size of five is asserted.
- The Lean theorems take the parity Pattern (or the two strict integer inequalities) as hypotheses. The analytic arguments that would establish them are unformalized prose.
- Ties count as part of the winner set. A switch means any change of the winner set, ties included.
- Proofs use equality bits. On odd N these are the complement of the displayed difference bits.
- The finite census with all records is exact integer arithmetic for 5 <= N <= 64, 3 <= q <= N+1. Floating point is used only for root evaluation and plots.
- Results for sides 65-256, 500, 501, 1000 and 1001 compare only constant-margin records.
- and 2 more, listed in `catalogue.json`.

*Main theorems.*

- `ParityTransition.no_skip` (`Interval.lean`): For any function A : Nat -> alpha, any value O and any N, Q satisfying Pattern A O N Q (3 <= Q, Q and N of opposite parity, and for every q >= 3: A q != O exactly when q has parity opposite to N and q <= Q), the following holds for each q >= 3: A q != A (q+1) iff q <= Q. This is a pure discrete implication. The Pattern hypothesis is the unformalized analytic content. Axioms: propext, Classical.choice, Quot.sound.
- `ParityTransition.change_count` (`Interval.lean`): Under the same Pattern hypothesis, there is a duplicate-free list whose members are exactly the q with 3 <= q and A q != A (q+1), and its length is Q - 2. In other words, J = Q - 2, conditional on Pattern. Axioms: propext, Classical.choice, Quot.sound.
- `ParityTransition.step_zero_or_two` (`Interval.lean`): For natural numbers Q, Q', N: if Q has parity opposite to N, Q' has parity opposite to N+2, Q < Q'+2 and Q' < Q+4, then Q' = Q or Q' = Q+2. This is pure integer arithmetic proved by omega. The analytic bounds supplying the two inequalities are not formalized. Axioms: propext, Quot.sound.

*Where its own notes say more than the Lean or the computation supports.*

- The README headline says the switching law holds 'for sufficiently large squares'. The analytic theorems (A, B, C, the asymptotic for Q_N, the length of the mixed interval) are written proofs only. Lean proves only the discrete implication from an assumed parity pattern, plus an omega integer lemma.
- 'The paper is self-contained' and 'All proof dependencies ... are included': these are the authors' claims. No independent review of the analytic proofs is recorded beyond sibling-agent reading.
- The side-60 table and the verification checks cover all records only up to N = 64. For sides 65-256 and 500/501/1000/1001, only constant-margin records were compared, so the claim that split records never win is unchecked there.
- Theorem C says the formulas give 'an exact integer answer outside a sparse exceptional set'. In the finite range the corrected rounding formula failed on 6 of 60 sides, and on even sides the early-boundary correction did worse than the uncorrected root (5 of 30 misses against 2). The README does disclose this.

*Replay.* 1 of 1 Lean files pass; 3 theorems in them.

Later version of: ~/Developer/obelisk-v6-wt/parity-frontier (and Obelisk-parity-frontier.zip): the earlier Theta(N/log N) bound on the number of switches, with constants 1/12 and 2, which this folder sharpens to leading constant one.

## December 16 additions in v7

These later studies are separate from the 84 entries and their replay totals above. The source copies retain old paths. No checks were run during copying.

| Study and question | Result and assumptions | Scope of the checks |
|---|---|---|
| [Physical minimality](../v7/physical-minimality/README.md) · Do all observed answers force four internal states? | The binary three-question trials force four observable futures. A sixteen-state model still preserves the same raw answers. | Standalone Lean covers the finite models. No inference about physical devices follows. |
| [Universal record](../v7/universal-record/README.md) · What predicts the cost of every future addition? | The free triples determine every future cost when calibration, universe and permitted updates are fixed. | Record.lean treats abstract closure. The two-cell census is computational and the asymptotic estimates require separate arguments. |
| [Direct record](../v7/direct-record/README.md) · When can we compute closure without listing all futures? | Sparse and disjoint-product families admit shortcuts under the stated incidence or product assumptions. Five triples already expose a failure of binary elimination. | Certificates address particular families. General polynomial time remains open. The original check script also uses two C++ sources outside this capture. |
| [Orientation](../v7/Otherness-Actuality/Orientation.md) · Can symmetric inputs distinguish two roles? | Overlap can distinguish endpoints in a finite binary pairing when the combined input lacks their exchange symmetry. | The direction drawn is a convention. No time order follows from the finite comparison. |
| [Delayed fusion](../v7/delayed-fusion/README.md) · Which delayed contrasts fit three levels? | With exact basis recovery the cube needs six classical labels to reach √2/3. | A chosen menu and encoding model determine the number. The script covers finite instances. |
| [Record and future](../v7/record-future/README.md) · Does the encoder class matter? | With exact private readout and 20 percent public noise unrestricted encoding exceeds the stabilizer ceiling in the seven-input example. | The Lean files cover intermediate arithmetic. The general rate arguments are written deductions. |
| [Maudlin](../v7/maudlin/README.md) · Can identical local records hide joint order? | The chosen GHZ experiments have a reversible joint signal even at fixed reduced states. | The bound uses trusted settings. Standalone Lean covers finite steps only. |
| [Bioelectric](../v7/bioelectric/README.md) · Do separately fitting tables compose? | With increasing recalibrations all 220 mitochondrial triples fit individually but five rows together exclude one product. | The supplied interval tables and forecasts concern those datasets only. |
| [Convergence](../v7/convergence/audit/README.md) · Which tests distinguish the two minimum groups? | Requiring a single noncommuting pair admits Pauli. Pairwise noncommutation strengthens the hypothesis. | Finite checks cover selected groups and subgroups. The choice of lifts remains additional structure. |

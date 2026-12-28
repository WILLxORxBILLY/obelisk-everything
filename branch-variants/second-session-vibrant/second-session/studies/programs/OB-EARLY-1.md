# Cards OB-EARLY-1: Lean files of the five earlier Drive archives

Agent-written, 2026-12-23. Twenty-two Lean files, in 21 studies. No `.obl` file was on this list, so no `.obl` form is described. Nothing was run. "Not read" below names what I only skimmed. Counts of `sorry`, `axiom` and `native_decide` are by grep on the file text.

## computation/completeness-pnp-cycle2/p5-standard-complexity-bridge
- **What the programs are:** one Lean file, `UnifiedComplexityDuality.lean` (2414 lines, 119 KB, LARGE). Imports `StandardComplexity`, `ObeliskFrontierDualityAndTransvection`, `PanelCost`, `SignCircuitCut` and two Mathlib matrix files. Lean form of the language: `other`, `change` are gate constructors of `Prog`/`Decider`.
- **What is declared:** textbook machines and classes (from `StandardComplexity`), a compiler from machines with advice to shared-wire circuits (section 1.2), a CNF codec (section 2.1), and the matrix with zero diagonal and ones elsewhere over two elements (section 3.1).
- **What is built:** `change` count of a decider (the paid step), the slice of a language at length N, a one-hot configuration encoding, a cut encoder across a balanced split.
- **What is judged:** 72 theorems, 16 `#print axioms`. Main: conditional bridge 1(a) [001]; rank and quadratic gate bound [002]; panel entropy equals 1 iff budget is below the shared cost [003]. Also bridge 1(b) (P has an exhausting panel, P/poly and the circuit class do not) and bridge 2 (CNF probe-repair jumps, `#SAT` counting).
- **In Lean:** 0 `sorry`, 0 `axiom`, 0 `native_decide`.
- **What result of the study this carries:** `REPORT.md` in the folder lists bridge 1(a) as "for any L in NP, if either ... superpolynomial ... or ... not in PolySignClass, then L not in ClassPpoly, ClassP != ClassNP". The program states exactly that, as an implication.
- **What the programs show that the report does not say:** the program's hypothesis is the whole load. Nothing in this file proves it for any NP language.
- **Not read:** the compiler proofs (lines 215-1260) and the CNF codec proofs; I read only statements.

## computation/hc4-obl-compose
- **What the programs are:** `StandardComplexity.lean` (1691 lines), one of six Lean files in the folder. Imports `PanelCost` and `ForceDictionary`.
- **What is declared:** a multi-tape machine with input and witness tapes; P, NP, coNP, PSPACE, EXP, BPP, #P, P/poly; Karp reductions.
- **What is built:** a combined machine for any two-input Boolean operator; `other` is XOR, `change` is AND.
- **What is judged:** 52 theorems, 19 `#print axioms`. NP definition [004]; P differs from NP iff an NP language has an orthogonal pair sequence [005]; P = NP iff a panel has entropy 0 on an NP-complete language [006]. Also P is closed under `other`, `change`, complement, and `Derives`; P has an exhausting panel; P/poly does not.
- **In Lean:** 0 `sorry`, 0 `axiom`, 0 `native_decide`.
- **What result of the study this carries:** I did not open the folder's `README.md`. The file's own header (lines 8-44) lists the same results; the comparison with a report is therefore not done for this study.
- **What the programs show that the report does not say:** the equivalences [005, 006] are restatements. They prove neither side of P versus NP.
- **Not read:** lines 720-1220 (machine combination proofs) and 1300-1400 (countability); skimmed by declaration names.

## computation/pnp-cycle4
- **What the programs are:** `ForceClosureMultiCut.lean` (4537 lines, 254 KB, LARGE). Imports `ForceDictionary`, `QueryMixingDepth`, `MultiCutReuse`, `FeedbackRankFibre`, `UnifiedComplexityDuality`.
- **What is declared:** exact-one chains on 2s-3 vertices; instances on 7s-9 and 12s-18 vertices; all balanced majority triple cuts.
- **What is built:** subset-incidence operator with zero `change` gates in the wiring; deciders of `eval_S` and `eval_K`.
- **What is judged:** 125 theorems, 34 `#print axioms`. The master theorem has five parts: force-closure synthesis, superpolynomial gates below depth (3-e) log m, J_1 at least 2 s^3 - 1 [007], cross-cut gate count [008], and the conditional bridge [009].
- **In Lean:** 0 `sorry`, 0 `axiom`, 0 `native_decide`.
- **What result of the study this carries:** `REPORT.md` section 1 states the shift past depth log m and linear-in-M forcing. The program states the same.
- **What the programs show that the report does not say:** part 5 [009] is the same hypothesis-bound implication as in the p5 study.
- **Not read:** all proofs between lines 70 and 4426; I read the header, the section list and the master theorem.

## computation/pnp-cycle7
- **What the programs are:** `GovernorMod8AndCollisionReuse.lean` (2621 lines, 134 KB, LARGE). Imports eleven modules including `Obelisk.Recovery` and `StandaloneComplexityBridge`.
- **What is declared:** XOR-AND DAGs, mod-8 residues, a three-block parity function, collision graphs with a tag.
- **What is built:** a decider with exactly 2 `change` gates for the three-block parity product [010].
- **What is judged:** 58 theorems, 21 `#print axioms`. Lower bound 8r+1 on DAGs for the r-fold HC4 sum [011]; n+1 and n+7 bounds; tag decodes every reading iff it separates collisions [012]; six-charge non-reversibility; the conditional P bridge.
- **In Lean:** the grep for `sorry` and `native_decide` finds 1 hit each, both in the header comment "zero sorry, zero native_decide" (line 23). In code: 0, 0. 0 `axiom`.
- **What result of the study this carries:** `REPORT.md` line 141 says all proved bounds "remain linear" and the P bridge needs superpolynomial growth. The program agrees.
- **Not read:** proofs in sections 1-3; read section 4 and the master theorem.

## exchange-and-witnesses/earlier/disagreement-bridge
- **What the programs are:** `Device.lean` (75 lines); one of eight Lean files; imports `Bound`.
- **What is declared:** a device with three channels in each of nine settings.
- **What is built:** the read bit as a sum of kernels; no `other` or `change` words.
- **What is judged:** 4 theorems. Main [013]: any such device recovering the interior has gap at most (b-a)^2/12.
- **In Lean:** 0, 0, 0.
- **What result of the study this carries:** `README.md`: the interior changes the probability "by exactly 1/192", "the largest possible gap". The program states the bound on the gap, not the 1/192 scaling.
- **Not read:** the other seven Lean files.

## gravity-and-charge/earlier/gravity-complexity
- **What the programs are:** `Walk.lean` (92 lines) and `Bridge.lean` (104). Bridge imports `Projection` and `Early` (not on my list).
- **What is declared:** fair-sign walk; coefficient vectors D = (1,0,0), L = (0,2,1).
- **What is built:** expectation by recursion; predictors.
- **What is judged:** Walk: 10 theorems; squared loss in closed form [014]; unique minimum at a + D k [015]. Bridge: 5 theorems; curvature equals 12 (k/n)^2 [018]; possible readings are 16/3 or 0 [016]; all positive iff no exact cover [017].
- **In Lean:** 0, 0, 0 in both.
- **What result of the study this carries:** `README.md`: "P=NP" iff positive-curvature decision is polynomial. The Lean states the spectrum and the cover equivalence; the P = NP step comes from the cover problem in `Early`.
- **What the programs show that the report does not say:** the formula-to-metric step is flagged in the file as a hypothesis (comments at lines 9-11 and 44).
- **Not read:** the other 16 Lean files.

## otherness/earlier/forcing/transfer
- **What the programs are:** `Cost.lean` (71 lines); imports `ColumnWords`.
- **What is built:** plans are two gate lists; cost is the total length.
- **What is judged:** 5 theorems. Counts 0, 1, 2 cost 0, 2, 3 [019]; no cheaper plan [020]; decided by case split.
- **In Lean:** 0, 0, 0.
- **What result of the study this carries:** `README.md` page 6, "Shortest Emission Theorem", same numbers. Same.
- **Not read:** the other 21 Lean files.

## otherness/forbidden-otherness
- **What the programs are:** `Recovery.lean` (19 lines). No imports.
- **What is judged:** one theorem [021]: a target is recoverable from a reading exactly when it is constant on the fibres of the reading. This is the lemma that other studies import as `Obelisk.recovery_iff_constant_on_fibres`.
- **In Lean:** 0, 0, 0 (no `#print axioms`).
- **What result of the study this carries:** `README.md`, "Fixed Point Theorem", cites this file. Same.
- **Not read:** the other three Lean files.

## 3-studies/outside-problems/local-paper-packages-2026-12-19/paper-01-24cell-contextuality (Drive object e219f358...lean)
- **What the programs are:** one Lean file, 6254 lines, 352 KB, LARGE. Imports only `Mathlib`. No `.obl` words. The collection copy in that folder is 2229 lines and has 18 fewer theorems; this file is the later, larger version.
- **What is declared:** vectors in rational 4-space; the 24 vertices, the 12 axes and the dual 24-cell.
- **What is judged:** 142 theorems, 32 `#print axioms`. Preparation noncontextuality iff lambda <= 1/2 [057-058]; minimum 8 ontic states; for d >= 3 at least d^2+3 states [059].
- **In Lean:** 0, 0, 0.
- **What result of the study this carries:** the file's header; the folder has `main.tex`. The program states the same.
- **Not read:** all proofs; read the header and the theorem list.

## otherness/angular-29199
- **What the programs are:** `Probe.lean` (33 lines); imports `Obelisk`, `PortTransport`, a Mathlib tactic.
- **What is judged:** 4 theorems. Triangle holonomy is the quarter turn [022]; twice is negation [023]; two readings recover iff equal now and later force equal states [024]; a sum-of-squares identity.
- **In Lean:** 0, 0, 0.
- **What result of the study this carries:** `Result.md`, "normalize that crossing to a quarter turn". The program states the turn and its square only; the predictive-record theorems are not in Lean.

## exchange-and-witnesses/enactment-3e80
- **What the programs are:** `Local.lean` (45 lines); imports `Std`, `Obelisk.Recovery`.
- **What is judged:** 4 theorems. Clique [025]; trapped sizes [026]; a computed five-move run ends at 7 (by `decide`); permission needs a record [027].
- **In Lean:** 0, 0, 0.
- **What result of the study this carries:** `Proof.md`, the Pair-Turn Classification (orbit is all nonzero profiles unless the reduced graph is a clique of size 4 or at least 6). The Lean states less: two lemmas and one run.

## otherness/necessity-29078
- **What the programs are:** `Probe.lean` (66 lines); imports `Obelisk.Readings.BinaryRigidity`.
- **What is judged:** 7 theorems. An actor plus a hidden direction is viable iff the direction is hidden [028]; unique viable actor iff no hidden direction [029]; the pair cannot be recovered from the first bit [030]; complement and boundary.
- **In Lean:** 0, 0, 0.
- **What result of the study this carries:** `Read.md`, "One actor across profiles". The program states the same uniqueness law.

## obl-direction-29580
- **What the programs are:** `Probe.lean` (231 lines); imports `Obelisk`, `ForceDictionary`. Terms with `.atom` and `.other`; `turn`, `pair`, `Same`.
- **What is built:** `delta` uses three `change` (AND) terms.
- **What is judged:** 19 theorems, 22 `#print axioms`. Exactly three pairs of turns have the effect of (a,x) [031]; one-way sharing across all keys [032]; no formula can name the order [033].
- **In Lean:** 0, 0, 0.
- **What result of the study this carries:** `README.md` ("Is direction already there?"): it gives checks, not the theorem in prose. Program is the statement.
- **Not read:** the 40 other files in the folder.

## obl-unified
- **What the programs are:** `Composition.lean` (110 lines); imports `Init`.
- **What is built:** `Keeps` and `Forces`; a free family generated by the three inputs, constants and `other`.
- **What is judged:** 10 theorems. Definitions [034]; separation: a private supplement must split every target collision in each public class [035]; one `change` is required (square invariant is even on the free family) [036].
- **In Lean:** 0, 0, 0.
- **What result of the study this carries:** `Read.md` section 2, "A question says what to ask...". Prose is looser; the program is exact.

## continuation-readout/future
- **What the programs are:** `Futures.lean` (113 lines); imports `Native`.
- **What is judged:** 6 theorems. One-step law checked by `decide +kernel` [037]; summary sufficient iff it recovers parity [038]; named handles recover tables [039].
- **In Lean:** 0, 0, 0.
- **What result of the study this carries:** `README.md`, "An exact quotient": two predictive states. Same.
- **Not read:** `Weights.lean`.

## obl-language/obl-a1-a2-derivation
- **What the programs are:** `Boundary.lean` (60 lines); imports `Init`.
- **What is judged:** 2 theorems. A map that adds the actor or leaves x alone and preserves B is zero or equal to b [040]; one-bit sufficient answer is the bit up to relabeling [041].
- **In Lean:** 0, 0, 0.
- **What result of the study this carries:** `Findings.md` A1, "Either f is zero or f=b". Same. It notes the three shift identities are hypotheses.

## otherness/foundations-01a289f0
- **What the programs are:** `Foundations.lean` (147 lines); imports `Std`.
- **What is judged:** 13 theorems. Future recovery from a closed record [042]; adding a product costs one silence condition [043]; the charge is positive iff nonzero and distinct [044].
- **In Lean:** 0, 0, 0.
- **What result of the study this carries:** `README.md`, "Where to start" and the charge table. Same.

## exchange-and-witnesses/maximal-29199
- **What the programs are:** `Probe.lean` (70 lines); imports `Obelisk`.
- **What is judged:** 6 theorems. Pooling equals one branch means it is greatest [045]; essential branches [046]; decode [047].
- **In Lean:** 0, 0, 0.
- **What result of the study this carries:** `Read.md`, "Why a fusion certificate works". Same.

## exchange-and-witnesses/self-admit-29199
- **What the programs are:** `Probe.lean` (113 lines); imports `Obelisk`.
- **What is judged:** 7 theorems. A branch equals the pool iff live pairs agree [048]; a mixed pair blocks it [049]; possible readings feed `change` iff one history holds all [050].
- **In Lean:** 0, 0, 0.
- **What result of the study this carries:** `Read.md`, "The exact fork". Same.

## otherness/common-29199
- **What the programs are:** `Probe.lean` (63 lines); imports Mathlib and `PortTransport`.
- **What is judged:** 8 theorems. A join with these laws is max [051]; an inhabited set need not allow a changing map [052]; exact defect identity [053]; the quarter turn again.
- **In Lean:** 0, 0, 0.
- **What result of the study this carries:** `Result.md`, "Two quotients of one read". Partial.

## whole-picture-and-reviews/concordance-29199
- **What the programs are:** `Masks.lean` (1636 lines, LARGE). No imports.
- **What is declared:** 1560 `def wire_*` lines (bit-columns as big numbers) in five namespaces: Envelope, FirstMark, Guard, Panel, TurnCross; 5 other defs.
- **What is judged:** 53 theorems: 2 budget statements [054, 055] and 51 finite checks by `decide` [056].
- **In Lean:** 0, 0, 0. No `#print axioms`.
- **What result of the study this carries:** `Read.md`: "51 corresponding finite statements plus the two budget statements". Counts match.
- **What the programs show that the report does not say:** `Read.md` says it "checks the finite columns, not the correctness of the generator".
- **Not read:** the wire lists, only the pattern (a unit mask and `&&&`, `^^^` of earlier columns).

# tracker #234, intake under tracker #237; agent-written by starscream; adopts nothing

Intake review of the uncommitted fold lane of Will's worker session `783014d6`. **No commit exists**: what was read is the snapshot `/Users/will/Developer/obelisk-tmp-preserved-20261114/session-783014d6-scratch-20261115T0052Z/` (SHA-256 prefixes: `fold-geometry/REPORT.md` 9a7f401a0ad0c9c3, `fold-geometry/ADVERSARY.md` 5392b81e415c888b, `fold-geometry/memory_time.py` 9a6a544e9b25bb12, `fold-memory/REPORT.md` bbcb19f57afaf941, `fold-memory/FoldMemory.lean` 44a5a60967484e26, `fold-state-audit/REPORT.md` d208af2e02100382, `fold-state-audit/FoldStateAudit.lean` 11899f21c9912621). This is an intake, not the review a merge needs: that must be redone on a committed version. Nothing here is approved; only Will approves. No Lean was compiled by me (a build is running; the brief forbids it).

**Verdict: pass with changes as candidate mathematics (9 findings, 4 major).** The fold-state audit is sound and mostly standard. The memory lane's computations reproduce exactly, and its main geometric result (the fold's memory is not caused by the cone's shape alone) holds. Two of its headline memory statements need narrower wording: the "memory time" depends on the chosen test wave and on the definition used, and the claim that only surface-aligned defects give finite-duration memory fails for random defects of fixed physical size (my test below).

## 1. Statements

Footing key: **L** = Lean compiled by the session with plain `lean` against the main checkout's prebuilt Mathlib, per its logs (not part of the repository build, not rebuilt by me); **E** = exact check (closed form or exact linear algebra, rerun by me); **N** = numerical only; **P** = on paper (prose proof); **A** = analogy.

| # | Statement, in one plain sentence | Footing | Assumptions | Verdict |
|---|---|---|---|---|
| 1 | The three constructions differ. (1) The closed cone surface folds two-to-one onto a disc. (2) The solid cone's density folds along whole columns. (3) The Hermitian cone has a ray fold (half-lines) and a phase fold (two-to-one on the sphere, segments in the ball). | P, E | unit cone; vertical projection | holds as stated |
| 2 | (1) and the phase fold of (3) are the same space up to homeomorphism. No identification of (2) with (3) preserves mixing (a flat face against strict convexity). The hemisphere quotient, RP² and the Bloch ball are three different spaces. | P | standard convexity and topology | holds as stated |
| 3 | Exactly one bit is lost only when the two sheets carry equal weight over almost every point. An even spread over the closed cone surface loses 0.9787 bits. | P, E | a measure with a null fixed set | holds as stated (h₂(2−√2) = 0.97866) |
| 4 | The solid-cone fold loses a continuous depth. Its conditional differential entropy for an even fill is −1.202 bits, and the loss at resolution n grows like log₂ n. | P, E | even fill; differential entropy, which depends on coordinates | holds as stated |
| 5 | Three entropies differ: the branch label (1 bit), the Holevo quantity a measurement can learn (0.400 bits on average), and the density's own entropy. | P, E | uniform pure states | holds as stated (my quadrature: 0.39989) |
| 6 | Coherence: any density-matrix representation of a folded density is an average of tables someone chose per column. The fold does not produce off-diagonal coherence; it is introduced by that choice (Theorem A). | P | affine, weak-* continuous representation | holds as stated. Coherence is introduced, not represented. |
| 7 | Reading cone points as C-082 three-answer tables, sliding each point down its column is a completely positive, trace-keeping channel and the limit of a GKSL evolution (Theorem B). | P, E | **C-082 encoding, not adopted** | narrower: "if the cone's points are read as C-082's tables, then …". The report's heading "a theorem already on file, not an analogy" overstates; the identification is a theorem, the reading is not adopted. |
| 8 | Under that reading, only the laying sin α = q lets the hemisphere be read as pure states over the columns. | E | C-082; real part matches the base table | narrower, as in row 7 |
| 9 | The phase fold J ↦ ½(J + Jᵀ) is positive and keeps the total, but is not completely positive (Theorem C). | L (`fold_positive_not_completely_positive`; statement matches prose); Choi eigenvalues E | 2×2 complex | holds as stated (the eigenvalues −½, ½, ½, 3/2 check by hand) |
| 10 | Projection defines its own later dynamics exactly when the law maps the fold's kernel into itself (lumpability). For the phase fold on pure states, the drawing plus one supplied bit (the sign of y) is predictively sufficient. | P, E; `closure_iff` is on the #225 branch | linear laws | narrower: "for linear laws" (as written in §6, not in the summary) |
| 11 | The hemisphere lift: every real table is an even mix of two conjugate pure qubits, and the shadow of the complex cone is the drawn cone. | E (10/10 rerun) | C-082 drawing; the lift is chosen | narrower: "can be written as"; by Theorem A the lift is a choice, not something the geometry gives |
| 12 | "The cone enclosed in a cylinder folds to a hemisphere with density on it, a quantum bit essentially" (Will's question to his advisor) | A | none | an analogy, not a result. The lane itself shows the density fold carries no quantum structure (rows 6, 9). |
| 13 | Fold-memory, plain summary: "On the solid cone [the fold] never is [Markovian] for natural local motion. The reason is geometric." | P | fixed-depth diffusion; no-flux walls | not established as worded. The lane's own straightening theorem (row 21) gives memory-free local, reversible motions on the cone. |
| 14 | Theorem 1: under sideways diffusion at fixed depth, with rates independent of depth and no flux through any wall, the fold is self-contained if and only if both column ends are flat. On the lattice it is never strongly lumpable. | P, E (D1–D4) | fixed-depth motion; no-flux slanted side | holds with narrower wording: "for motion that keeps depth when it steps sideways and is reflected at the side" |
| 15 | All hidden influence on the folded rate passes, at each instant, through the side excess, one number per column. | E (D1, to 2e−15) | as row 14 | holds as stated within that class |
| 16 | Theorem 2: for reversible chains, a Markov equilibrium folded process, zero one-step conditional mutual information, a self-contained law, zero out-coupling and second-moment closure are equivalent. | L for the matrix core (8 theorems, standard axioms per logs); (a′)⇒(b) and the continuum P | detailed balance; partition fold | holds as stated. Probable prior art for (a)⇔(b): Burke and Rosenblatt (1958), from my memory, not checked. |
| 17 | Compass ring: without detailed balance, the equilibrium folded process can be Markov while the folded law is not self-contained. | N/E (C1–C4) | the example | holds as stated |
| 18 | Theorem 3: with fast mixing along columns, a corrected self-contained law exists. The hidden start leaves a one-time slip that is O(ε²) from column-equilibrated starts, plus a transient. | P, N (G2–G6) | reversible lattice cones; the lift by A's column equilibria | holds with narrower wording: "checked for reversible lattice cones, M = 3" |
| 19 | "Memory time" w²/(π²κ_v) for the column over u | P | diffusion along the column | holds narrower: it is the textbook slowest rate of diffusion on a segment of length w. It is a definition (the slowest hidden mode), it follows from the chosen equation, and it is not a finding about the cone. |
| 20 | I(future; past \| present) = O((κ_h/κ_v)⁴) | N (H3, 60-digit by its adversary) | equilibrium, sampled at step 1, M = 1 and 2 | holds narrower: "for these sampled reversible lattice cones". Not varied by me. |
| 21 | Identifiability: the density law does not fix each column; branched and unbranched columns coupled through one visible cell are indistinguishable. | E (I1–I5, R1) | one visible coupling cell for the second part | holds as stated; the open part is left open |
| 22 | First-order coefficient 1/3 (lattice (2N − 1)/(6N)) | P, E (G1, J1) | fast mixing, uniform κ_v | holds as stated; the known Fick–Jacobs one-wall correction |
| 23 | Fold-geometry Theorem 1 (straightening): a fold-preserving change of coordinates carries cone motions to cylinder motions with the same folded process. So shape alone does not decide memory. | P, E (T1) | the cylinder copy degenerates at the rim (stated) | **holds as stated**; this is the lane's main result |
| 24 | Theorem 2: three channels (D1 to D3) decide self-containment for reversible diffusions. | P | reversible divergence-form diffusion | narrower: "only if" is proved; "if" needs the domain argument it omits |
| 25 | Theorem 3: the first-order law is κ_h Γ with Γ = ∫vvᵀ/κ_v. Slanted ends, not unequal lengths, cause it; a tilted channel has three times the cone's memory. | P, E (T2a–e) | the fixed-depth class; m-corrected form; locally linear profiles for the tilted channel | narrower as the report now states. The constant-κ_v case is the known (a′² + a′b′ + b′²)/3. |
| 26 | Refinement table: the cone's memory is second order and refinement-invariant; depth-varying rates give fourth order; random links give finite size. | N (T3) | one rate set, few draws | narrower: "for these test families" (as §5 says) |
| 27 | MT1: both exact memories have finite size under refinement. | N | κ_v/κ_h = 10 | holds (cone limit about −0.0312 by my extrapolation; random links −0.05 to −0.08). The check's threshold of 0.2 is arbitrary and fails at κ_v/κ_h = 1 (cone −0.21), though the size stays finite. |
| 28 | MT2: the cone's mean memory time converges, "near 1.5 × 10⁻³" (§5; the summary says 1.9 × 10⁻³). | N | **one test wave cos(πu/2)**, κ_v = 10, the mean-time definition | narrower: "for this wave, the mean memory time tends to (1/(15κ_v)) ∫c′²w³ / ∫c′²w = 1.552 × 10⁻³". It is a continuum quantity, but it depends on the wave (1.56 to 3.05 × 10⁻³ at κ_v = 10) and scales as 1/κ_v. The summary's 1.9 × 10⁻³ is the M = 40 value, not the limit. |
| 29 | MT3: the duration of random-link memory shrinks under refinement, falling like M^−1.4, so in the continuum it is homogenisation, not memory. | N | defects at the lattice scale | narrower: "for defects whose size shrinks with the grid". The slope steepens to −1.55 to −1.69 at finer grids. |
| 30 | §7.4 and the summary: generic irregularities do not reproduce the cone's memory; finite duration identifies the slanted-end kind. | N | — | **not established.** Random missing links with a fixed physical correlation length of 1/8 keep a finite duration of 1.4 to 1.5 × 10⁻³, the same size as the cone's (§2 below). Only the short-lag onset remains as a candidate discriminator, and it is untested for such defects. |
| 31 | Theorem 5: a bound on how many hidden numbers prediction needs (Zolotarev). r = 0 for the cylinder and the fibre-following cone, and r = 2M − 1 for the fixed-depth cone. | P, N (T5) | reversible; linear functionals | narrower: the bound is vacuous on every cone tested and real only for the single column; the log² growth is not proved (stated) |
| 32 | The decisive statement: the distinctive memory belongs to slanted ends met by fixed-depth motion, not to the cone. | P, N | fixed-depth class | holds narrower: true as a statement about first-order size and the channel (D3). Its "finite duration" identifier falls with row 30. |
| 33 | `stokes/` (copy of the #225 branch: Lean files and review identical; `RESULTS.md` differs from the branch head) | — | — | not part of this lane; it was reviewed under #225 |

Tally: 13 hold as stated (rows 1–6, 9, 15–17, 21–23), 17 narrower (7, 8, 10, 11, 14, 18–20, 24–29, 31, 32), 3 not established or analogy (12, 13, 30). Row 33 is out of scope.

## 2. What I re-ran (copies under `/private/tmp/claude-501/-Users-will--claude-spares-spare-nkXdCZ/d1e4e452-08eb-4903-ad17-9882596e3609/scratchpad/review-234/`)

- **All the session's scripts reran with the package venv, and every output is byte-identical to the stored `.out` files.** That covers `fold_checks.py` (33 PASS), `fold_memory_checks.py` (61), `geometry_checks.py` (25), `recheck_corrections.py` (15), `memory_time.py` (3), and `hemisphere_lift.py` (10). There is no time stepping in any memory computation: they are exact linear solves on the generator. So "step size" does not apply, and the only discretisation is lattice spacing.
- **Independent implementation** (`mt_indep.py`). It uses sparse matrices and an oblique projector Q = I − RP with an LU of QGQ − RP, not the session's `null_space` route. It reproduces the session's cone values to all printed digits (M = 8: −0.027960, 3.6343e−3; M = 40: −0.030183, 1.8873e−3; M = 48: 1.8281e−3, matching the outside audit).

| Variation | Reported | Mine |
|---|---|---|
| cone, κ_v = 10, finer grids M = 64 / 128 / 256 / 512 | limit "near 1.5e−3" (§5); "1.9e−3" (summary) | τ = 1.755, 1.649, 1.597, 1.572 (×10⁻³). Fit a + b/M over 256–512: τ∞ = 1.546e−3; memory/drift → −0.0312 |
| continuum, derived independently: each column's end kernel Σ(2/w)e^{−n²π²κ_v s/w²}, paired with c′² | — | τ₀ = (1/(15κ_v)) ∫c′²w³ / ∫c′²w = **1.552e−3**, agreeing with the lattice limit to 0.4%. At κ_v = 1000 the lattice gives 1.60e−5 against 1.55e−5 |
| test wave changed (κ_v = 10, M = 256) | not varied | sin(πu): 2.27e−3; cos(3πu/2): 3.05e−3; a bump at u = 0.5: 1.56e−3. At κ_v = 1000, sin gives 4.16e−5 against continuum 4.35e−5. **τ is wave-dependent.** |
| κ_v/κ_h = 100 and 1 | audit: κ_v = 1 to M = 48 | 1.60e−4 (κ_v = 100) and 1.75e−2 (κ_v = 1) at M = 256: about 1/κ_v; memory/drift −0.0033 and −0.216 |
| random links, 10 draws with new seeds, M to 192 | 3 draws, M ≤ 40, slope −1.42 | τ = 3.16e−3, 1.36e−3, 5.10e−4, 1.57e−4, 4.85e−5, 2.59e−5 (M = 8 to 192); local slopes −1.69 and −1.55 at the fine end; memory/drift −0.051 to −0.081 (sd ≤ 0.019). Conclusion unchanged; the exponent is not settled. |
| **adversarial: random links with a fixed physical correlation length (blocks of 1/8)** | not tried | τ = 2.41, 1.71, 1.52, 1.54, 1.43 (×10⁻³) for M = 16 to 192: **does not shrink**; memory/drift −0.07 to −0.11 |
| **adversarial: a planted vanishing sequence τ = 0.01·M^−0.2 fed to MT2's test** | — | **passes MT2** (steps decrease; last step 4.6% < 5%). MT2 cannot tell convergence from slow decay to zero; my continuum derivation and extrapolation can, and they show convergence. |
| short-lag onset, M = 64 (rough) | T4a: s^−½ onset at the slanted end | cone local log-slope −0.45 to −0.60 at lags of 3e−5 to 1e−4; blocked defects −0.14 to −0.33 over the same lags. Below the lattice time the kernel is flat for both. **Inconclusive.** |

## 3. ADVERSARY.md objections (fold-geometry)

1. Count can fall with horizon: answered (restated for a fixed threshold; planted T5b passes as a rejection).
2. Random links "no continuum memory law": answered, but the replacement (shrinking duration means homogenisation) holds only for lattice-scale defects (row 30).
3. "Settled at 9": answered (finer and continuum counts given).
4. T5a cannot fail: answered (stated as vacuous).
5. Theorem 3 needs constant m: answered (m-corrected law in §4).
6. "Cannot be produced" and "survives every change": answered in §7. The summary still leans on "finite duration" as the identifier.
7. Cylinder copy degenerate: answered (§2 qualification, plus the uniformly elliptic cone diffusion).
8. log² not proved: answered (marked).
9. Tilted channel "exact at every N": answered.
10. Recheck table items: answered.
11. Fragile rank tolerance: noted, not fixed.

The fold-memory adversary's 8 findings are each listed as done in its report, and the corresponding rewritten text is present. Neither corrected version had a second review, and MT1 to MT3 had none until this one.

## 4. The outside audit (`OBELISK_SYNTHESIS/05_CLAUDE_FOLD_MEMORY/verification_runs/AUDIT_MT1_MT3.md`; untrusted data, read only)

Its numbers are supported: I reproduce its M = 48 values exactly. It is **not independent**, though. `audit_mt1_mt3.py` copies the session's `measures`, `cone` and `diluted` functions verbatim, with the same seed formula, wave and three draws, and adds only M = 48 and κ_v/κ_h = 1. Its conclusion that τ "stabilizes monotonically toward a positive continuum value" was not shown by its own data (it fits a log-slope of −0.38, which is also consistent with slow decay to zero). It is supported by my continuum derivation (1.552e−3) and by the grids up to M = 512. Its "confirmed across both κ_v/κ_h = 10 and 1" passes over the fact that MT1's coded criterion (|memory/drift| < 0.2) would fail at κ_v/κ_h = 1. It did not vary the test wave or the defect correlation, so it could not see rows 28 and 30.

## 5. Ended pictures, and more than the approved text says

- **Content.** The memory reports describe a conserved quantity moving between cells: "content mixes", "content leaves a column", "the side cell's content". W-105: "there is no more "content"". As conditional mathematics about a test generator this is allowed. As a description of the cone it is the ended picture, "content that fills a place".
- **Cells inside the cone.** The lattice "cells" sit inside the solid cone. The approved cell "is located at a point outside the cone" [W-018 as worded under W-105]. The word collides; the lattice sites are not the theory's cells.
- **A chosen boundary law.** Every memory result rests on a no-flux reflecting side ("every wall lets nothing through") and on chosen diffusion generators. The approved text: "No law of either field or of the boundary is chosen"; "what gives memory" is listed as nature's, to derive and test. The reports call them test generators. A plain-words relay must not present the side as a wall or the memory as the cone's.
- **Density.** The approved text uses "Density" for "the energy required to reduce a unit of residual space" (CURRENT-POSITION line 201). The lane's "conserved density" is a measure on the solid cone, a different object under the same word.
- **Cylinder.** It is used as a comparison domain (fold-geometry) and as a supplier of product structure (fold-state-audit §5). W-092 ended the cylinder as a rule; a comparison domain is not that. But Will's quoted sentence "the cone enclosed in a cylinder" is answered without noting W-092.
- **Lines from A.** The ray fold "along lines from A" names the Hermitian cone's apex A. The measures from A carry no meaning (W-091); here the phrase is a standard normalisation and gives none.
- **C-082 as "a theorem already on file, not an analogy"** (fold-state-audit §1) says more than the record, which is not adopted. C-095 cites a different message of this session (14:40Z, "State as a continuum of excitement"). Nothing in this lane contradicts C-095 parts 2 and 3.
- **No reading of Will's meaning is claimed.** Each report says it gives no meaning to A, depth or the hemisphere, and none is given.

## 6. Prior art and what appears new

**Prior art (named in the reports, or from my memory):**
- the measure-and-prepare form of maps out of a commutative algebra;
- transpose-type positive, not completely positive, maps and the Choi matrix;
- Holevo and Helstrom;
- GKSL;
- lumpability (Kemeny–Snell) and Dynkin's criterion;
- probably Burke and Rosenblatt (1958) for the reversible equivalence of an equilibrium Markov function with lumpability (my memory, not checked);
- Mori–Zwanzig and intertwining (Rogers–Pitman);
- Fick–Jacobs corrections, including (a′² + a′b′ + b′²)/3 for channels with sloped walls (Kalinay–Percus; Bradley), and Kalinay–Percus's own column-straightening mapping;
- the short-time s^−½ Neumann kernel;
- Lanczos and Krein strings;
- Beckermann–Townsend and Lyapunov-Gramian singular-value decay;
- homogenisation of lattice-scale random coefficients, which is what MT3 shows.

**Appears new:** the specific application to this cone, which covers:
- the 0.979-bit figure;
- the double cover of the lateral surface;
- Theorem B's unique laying;
- the side-excess identity on the cone lattice;
- the fibre-following lattice;
- the D1–D3 phrasing for a fold;
- the variable-κ_v lattice identity;
- the refinement classification.

The reports' "new" lists overstate where standard results are only restated for the fold: Theorem 2, the straightening theorem and the product bound.

## 7. What remains open, and the cheapest test

**Open:**
- whether the short-lag onset separates slanted-end memory from defects of finite physical size;
- the "if" direction of fold-geometry Theorem 2;
- log² growth;
- identifiability on the cone itself;
- any of it in three dimensions (all lattices are the meridian slice);
- any connection to the approved model, whose interior law and boundary law are not chosen.

**Cheapest test that could show the main memory claim wrong** (that the cone's memory is of a kind generic irregularities cannot reproduce): compute K(s) at short lags for the cone and for the blocked-defect cylinder of §2 at M = 128 and 256. Then check whether the blocked defects also show a ∝ s^−½ window. If they do, the identifier claimed in §7.3 falls too, and the "decisive statement" reduces to its first-order coefficient. My rough run at M = 64 was inconclusive. The test is about ten minutes with `mt_indep.py` and `onset.py` in the scratch folder above.

## 8. Files to file for this lane to be reviewable in the repository

All from the snapshot, into one run folder (for example `records/runs/20261114-fold-lane-783014d6/`):
- `fold-state-audit/REPORT.md`, `fold_checks.py`, `FoldStateAudit.lean`;
- `fold-memory/REPORT.md`, `ADVERSARY.md`, `fold_memory_checks.py`, `checks.out`, `FoldMemory.lean`, `lean.out`, `leanc.sh`, the six `adv_*.py`, `queries.txt`;
- `fold-geometry/REPORT.md`, `ADVERSARY.md`, `geometry_checks.py`, `geometry.out`, `recheck_corrections.py`, `recheck.out`, `memory_time.py`, `memory_time.out`, the six `adv_*.py`;
- the loose `hemisphere_lift.py` and `mychecks.py`/`mychecks2.py` (if cited), and `lean/fold.log`.

Plus:
- a `brief.md` with the tracker number;
- the two Lean files moved under `theory/proofs/lean/` with `check/*Axioms.lean` entries, if they are to count as Lean, because a scratch compile against prebuilt Mathlib is not the repository build.

Leave out:
- `stokes/`, which belongs to #225's branch;
- `rows490.jsonl` and `human_msgs.py`, which are ledger and transcript tooling, not results;
- `.DS_Store` and `.partA_ok.npy`.

## Findings, by severity

1. **Major.** Row 30: "finite duration" does not separate the cone from generic irregularities. Defects of fixed physical size keep finite-duration memory of the cone's size. MT3's shrinkage follows from building defects at the lattice scale, where the diffusion time is about h². Reword §7.4, the summary and MT3's label to "defects whose size shrinks with the grid".
2. **Major.** Rows 19 and 28: "memory time" means two different things. One is the slowest mode, w²/(π²κ_v), for the column on the axis about 1.0 × 10⁻² at κ_v = 10. The other is the mean time, about 1.5 × 10⁻³ for one wave. The value depends on the test wave (by a factor of 2 at κ_v = 10) and on 1/κ_v, and it follows in closed form from the column diffusion equation. Write the expected result down, as derived here, and give the estimand with its wave. Correct the summary's 1.9 × 10⁻³.
3. **Major.** Row 13: the fold-memory summary's "the reason is geometric" is contradicted by the lane's own straightening theorem. Do not relay it.
4. **Major.** §5: content, cells inside the cone, a chosen no-flux boundary, the word "density". Every result is conditional on a chosen interior law and a chosen boundary law, both of which the approved text leaves to nature.
5. **Medium.** MT1 and MT2 are weak checks: MT2 passes a planted vanishing sequence, and MT1's threshold is arbitrary. The outside audit copies the code, so it is replication, not an independent check.
6. **Medium.** Rows 7 and 8: Theorem B is conditional on C-082, which is not adopted; drop "not an analogy".
7. **Minor.** The prior art is understated: probably Burke–Rosenblatt, plus Kalinay–Percus's straightening and the sloped-wall coefficient.
8. **Minor.** The Lean was compiled outside the repository build; I did not compile it. The statements read match the prose: the matrix core of Theorem 2, and Theorem C's negative form. The equilibrium Markov and information parts of Theorem 2 are not in Lean.
9. **Minor.** Neither corrected version had a second review. The `stokes/` copy's `RESULTS.md` differs from #225's branch head.

**Not checked:**
- the ε⁴ information law beyond the rerun;
- the Zolotarev counts beyond the rerun;
- the continuum proofs line by line;
- the fold-memory identifiability construction;
- three-dimensional cones;
- any Lean compile.

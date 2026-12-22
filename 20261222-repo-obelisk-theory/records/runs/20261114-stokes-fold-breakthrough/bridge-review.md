# Review of the bridge investigation (tracker #225, continuation)

Independent refuter (starscream), 2026-11-14. Agent-written. Reviewed commit `87ba7941` on branch
`claude/stokes-hermitian-cone-c382c2` (working tree clean at the start and at the end, apart from this file).
Read: [FOLD-INFORMATION-MAP.md](FOLD-INFORMATION-MAP.md), `verify_bridge.py`, `vb_bridge.py`,
`theory/proofs/lean/Obelisk/FoldBridge.lean`, `theory/proofs/lean/check/FoldBridgeAxioms.lean`,
`pic-folds.svg`, the continuation section of `brief.md`. For context: RESULTS sections 5 to 9, A, C and D,
`ConeStateSpace.lean` (header and encoding), the model page items 8 and 12, `theory/CURRENT-POSITION.md`
around W-092, and transcript line 6231.

## Verdict: pass with changes

No blocking finding. The Lean is sound and says what the report says it says. Most of the mathematics
held up when I attacked it by my own routes. There are three major findings. Theorem 3(a) is false as
worded. The plain-words summary and section 7 claim more than theorems 6 and 7 show, and they miss the
sharpest form of the no-go. Construction 4 brings back a cylinder without citing Will's approved ruling
that there is none. There are also eight minor findings. None of this changes the verdict "B": the fixes
make the no-go stronger, not weaker.

## Findings

### 1. Major: Theorem 3(a) is false as worded. Under turns alone a third free function, a twist, is allowed, and then the mirror does not act on tables at all.

*Where:* FOLD-INFORMATION-MAP.md, theorem 3(a) (line 87 onwards).

*What is wrong:* the hypothesis is stated for turns only: "Ask that turning the density changes the
table by a symmetry of the table space." Under that hypothesis the general covariant field is
K(q, θ, w) = R(kθ) K(q, 0, w), whose arrow is (g cos(kθ + φ0), g sin(kθ + φ0), f), where φ0(q, w) is a free
phase. The report's form fixes φ0 = 0, and the proof ("that fixes the dependence on θ") does not remove φ0. With φ0
depending on q, the mirror of the density through the centre line is not represented by any linear map
on tables, let alone the transpose.

*Evidence:* scratch `thm3.py` and `thm3b.py`. The field has k = 1, g = 0.8q, f = 0.3q, φ0 = 2q. Turn
covariance holds to 1e-15. I fitted the best linear map from (total, arrow) of 200 random densities to
(total, arrow) of their mirror images. The worst residual is 0.81 with the twist and 4e-15 without it.

*Fix:* also ask that the mirror act by a symmetry of the table space. Then the mirror's image must be an
involution that reverses the turn: a reflection in a plane containing the axis, or a half turn about an
axis across it. The reflection kills the twist (φ0 constant, absorbed into the basis) and acts as the
transpose. The half turn forces f = 0, and on the image it agrees with the transpose. Then the statement
holds. Alternatively, keep turns only and list three free functions (g, f, φ0) with no claim about the
mirror. The summary "one whole number and two or three functions free" has to follow whichever choice is
made. BR-12 cannot catch this, because it checks only fields of the claimed form.

### 2. Major: the summary says no completely positive map has the fold's shape. Theorem 6(d) itself gives one. The stronger true statement is missed.

*Where:* the plain words, paragraph 3 ("So wherever the surface fold can be written as a map on tables at all, it is 'average the table
with its transpose' … That map … fails the two-copy test … The maps of this kind that pass the test have
a different shape: they keep an axis and lose a disc"). Section 7 ("the completely positive ones keep an
axis, not a disc"). Section 3, row "The fold acts on tables" ("the fold is the transpose-average, and it
fails the two-copy test"). The caption of panel 3 of pic-folds.svg is fine in isolation.

*What is wrong:* theorem 7(b) proves something weaker. Ψ is "average with the transpose followed by a one-to-one redrawing of
the disc". It is exactly the transpose-average only if Ψ is also idempotent and keeps tables valid.
Without idempotence, blochDiag(1/2, 0, 1/2) meets every hypothesis of 7(b): it is the transpose-average
followed by halving the disc, it is the same on the two places of every fibre, and it tells folded points
apart. Its fibres are the same parallel chords. It passes the two-copy test, and 6(d) says so ("reached").
So completely positive maps with the disc shape exist. Only idempotent ones do not. Theorem 7(e) has
this right. The summaries drop the qualifier.

*Evidence and the missed sharpening (scratch `mine1.py`):* I sampled 20,000 maps (l1, 0, l3). All 10,017
that pass the two-copy test also have a Choi matrix with positive partial transpose. For two by two that
means separable, so each of these maps breaks entanglement: it is a measure-and-prepare channel. This
matches the known criterion |l1| + |l2| + |l3| ≤ 1 for maps of this diagonal kind, which with l2 = 0 is
exactly the bound blur_bound proves. A turn of the ball before and after reduces any unital map whose arrow part has rank
two to this case. So for unital maps the precise statement is this: every completely positive map on
tables with the fold's shape (one arrow direction lost) is measure-and-prepare. This answers the mission's
warning against "an arbitrary measure-and-prepare channel" head on: inside this class there is nothing
else. I did not check maps with a shift.

*Fix:* qualify paragraph 3, the section 3 row and section 7 with "idempotent" (or "a fold of the table
space"). Add the measure-and-prepare statement to theorem 6(d) or 7(e), stated for unital maps and marked as known
(Ruskai, Horodecki and Shor) and checked here, not proved here.

### 3. Major: Construction 4 brings back a cylinder without citing W-092.

*Where:* FOLD-INFORMATION-MAP.md, section 1, Construction 4 and table row 4. Section 4, row "Archimedes' map".

*What is wrong:* the approved text records Will's ruling "No cylinder. No need for it" (W-092,
`theory/CURRENT-POSITION.md` line 75, replacing W-088). The model page, item 8, gives what he meant by
the cylinder: "the implicit outer boundaries of the localized system". The approved text also says the
residual space is "the state space minus the cone" with the drawing rule of the enclosing region open
(§12). Construction 4 is exactly "the cylinder minus the cone" mapped onto a half ball, and it says only "Your sentence has a cylinder in
it". A reader can take it as a candidate residual space with a cylindrical enclosure, which the approved
text excludes. The mission said to preserve all founder-approved meanings.

*Fix:* add one sentence. W-092 removes the cylinder from the model. The enclosing region's drawing rule
is open. Construction 4 is classical geometry about the shape named in the 14 November sentence, not a
construction of the state space or of the residual. Do the same in section 4's row.

### 4. Minor: theorem 4's caveat names one hypothesis. The one a natural weakening breaks is the diagonal.

*Where:* section 8, second bullet ("theorem 4 excludes off-diagonal parts only for rules that respect mixtures").

*Evidence:* allow any cross-talk on the diagonal, M(a, b) = [[a + εb, γ(a + b)], [γ̄(a + b), b + εa]]
with |γ|² ≤ ε. The determinant is ab(1 − ε)² + (ε − |γ|²)(a + b)² ≥ 0. So the rule is linear, valid,
and has an off-diagonal part linear in the amounts. no_coherence is sharp in hdiag: the diagonal must be the
sheet amounts exactly.

*Fix:* name hdiag in section 8 and give this example.

### 5. Minor: in theorem 10(b)(ii) the "three slowest patterns" are not unique.

On a hemisphere with no flux across the rim, the allowed patterns are the spherical harmonics with l + m
even. Rate 6D has three patterns (l = 2; m = 0, ±2). The reading uses m = 0, which is one choice among
them, not "the" third slowest. The numbers are right: the threshold e^(−2Dt) = (√5 − 1)/2 = 0.618, that
is Dt = 0.2406, which I confirmed by the least two-copy value, −3e-6 at Dt = 0.2406 and +2e-4 at 0.241.
The reading's arrow length squared is (9c² − 9c + 4)/4 with c = cos²α, which is at most 1 and equals 1
only at c = 0 and c = 1. Also, theorem 10 is stated for finite sets, and this example is continuous; say
so. *Fix:* "two of the slowest patterns and one of the next".

### 6. Minor: theorem 1's "What it rules out" leaves out (b).

A linear reading with total equal to the amount but with an invalid table at some place has "this form"
(a sum against a field) and fails (b). *Fix:* "… or fails (a) or (b), or has a total that is not the amount."

### 7. Minor: theorem 9 says "parallel" where it means "pointing the same way".

Equality between the folded arrow-to-total ratio and the weighted mean needs the arrows to point the same
way (or be zero). Antiparallel arrows give strict inequality.

### 8. Minor: section 8 points at the wrong item.

"theorem 3b needs the reading to use only the folded density" refers to 3(b′), not 3(b).

### 9. Minor: theorem 5(e) and section 4 describe what reading along an axis loses differently.

Theorem 5(e) says reading along an axis "loses the arrow's direction round the axis, a full angle". On
mixed tables it also loses the length of the part across the axis, as section 4's table says ("an angle and a
length"). Panel 4 of the picture repeats 5(e). Say "on pure tables" in 5(e) and in the caption.

### 10. Minor: some checks are weaker than "independent route" suggests.

- BR-13 recomputes the three readings from the same expressions it compares against (q, sin(πq/2),
  √(1 − cos²α)), so it checks transcription only.
- BR-12 checks only fields of the claimed form (see finding 1), and `mirror_is_transpose` is the
  constant True.
- BR-42 tests the two bounds at quarter steps. Two of my planted errors survive: loosening the bounds by
  0.2, and loosening blur_bound to 1.2. The Lean proves necessity exactly, so the risk is low, but "the two
  inequalities are also sufficient there" is tested only to 0.25. A finer or randomised grid near the faces
  would close this.
- "729 exact cases": the eigenvalues there are floating point with a tolerance of 1e-12. The grid values
  are exact; the test is not.

### 11. Minor: the report reads as already reviewed.

Line 5 says "One independent refuter reviewed it: bridge-review.md", but the review log is "Filled in after
the review". Fine once this file exists. Update the log with what was done about each finding.

## What I ran and what came out

**My own checks, written before I read `vb_bridge.py`** (scratch
`/private/tmp/claude-501/-Users-will-Developer-obelisk--claude-worktrees-stokes-hermitian-cone-c382c2/fa4dbc12-50bb-4a1c-addf-69a05a54b4f2/scratchpad/refuter/mine1.py`):

- The least two-copy value of the transpose-average is −0.5. Confirmed.
- Theorem 5 numbers: h2(1/(1 + sin φ)) is 0.9183, 0.9787 and 0.9963 at 30°, 45° and 60°. The
  upper-or-lower bit is 0.8399 at push 2 and 0.2754 at push 6. All confirmed. −Φ/ln 2 equals minus the
  relative entropy from level, by hand from C4.
- Theorem 10(b)(i): the least two-copy value of (1, e^(−2t), 1) equals −(1 − e^(−2t))/2 at t = 0.1 and
  t = 1, to 1e-16.
- Theorem 6(d) with shifts and Kraus form: 3,000 random Kraus channels with one to four pieces. Their
  signed stretches, under every cyclic labelling, never violate the bounds.
- Construction 4: r dr = ρ dρ numerically, to 5e-6. One-to-one onto the half ball of radius 1 hanging from
  the top point. 2√(−det) = √(r² − D²) by hand.
- Theorem 8: (1 − cos α − sin α)/2 = −0.2071 at 45°, and it is negative strictly between the top point
  and the rim. Share within half the radius: 0.500 by columns. The 0.250 by rays I did by hand. 8(a), 8(c)
  and 8(d) re-derived by hand. The stage 3 hemisphere does stand on the base and enclose the cone
  (r + h ≤ 1 implies r² + h² ≤ 1).
- Theorem 3(c): 0.5, 0.707 and 0.866. The level hemisphere read as 1/2, −1/3 (length 0.333) and 0, and
  the point at 60° goes to 60°, 120° and 90°. All re-derived by hand.
- Theorem 6(a): the proof re-derived and sound (v ± t in the ball forces t = 0; a projection of norm at
  most 1 is perpendicular). Theorem 7(b): re-derived and sound. The involutions of O(3) are the identity,
  −I, plane reflections and half turns, so the list is complete. Purity of K is essential and stated: a
  laying on a non-round embedded sphere breaks the mirror conclusion. Theorem 9's uniqueness, 10(a),
  10(c), 10(e), 4(b) (monotonicity of the overlap is the data-processing property of fidelity) and 4(c):
  re-derived and correct.
- Theorem 3(a) attacked: finding 1 (`thm3.py`, `thm3b.py`).
- Disc-shaped maps that pass the two-copy test: finding 2.

**The owner's suite:** `verify_bridge.py` at `87ba7941`. 33 of 33 checks pass and 39 of 39 planted
errors are caught, in 1.3 s, matching the report.

**My planted errors** (scratch `mutants.py`, `mutants2.py`; each one edits one formula and reruns its named
checks). I planted 25. Two turned out not to be errors: an edit that left the formula unchanged, and
h2(1/(1 + √2)), which equals h2(√2/(1 + √2)) because h2 is symmetric. Of the 23 real errors, 20 were
caught. Survivors: the two-copy bounds loosened by 0.2 (BR-42 and BR-43) and blur_bound loosened to 1.2
(BR-42); see finding 10. Strict inequalities in place of the bounds also survive, but under the 1e-12
tolerance that edit means nothing. Caught: sheet share 1/(1 + cos φ), interference positivity strict,
Holevo cap fixed at 1, threshold 0.62, third rate 7, mirror-jump minimum −(1 − c), the doubled laying read
as 0.3, overlap direction 0, collapse minimum 0, stage 3 least value perturbed, fold ratio bound taken as
the largest ratio, the mirror-closed case dropped, a positivity test on four places only, one table for all
places, the sign of the stored work flipped, perpendicular projections allowed with a shift, winding sign
reversed, an off-diagonal part allowed when only the first coefficient vanishes, a fixed circle for −I,
blur_bound tightened to 0.9.

**Lean:** `sh leanc.sh <scratch>/lean StokesCone FoldClosure FoldBridge`, plain `lean`, exit 0.

| Module | Errors | Warnings | Axiom reports | Non-standard axioms | Axiom file |
|---|---|---|---|---|---|
| ConeStateSpace | 0 | 0 | 35 | 0 | — |
| StokesCone | 0 | 0 | 90 | 0 | 97 of 97 |
| FoldClosure | 0 | 0 | 15 | 0 | 20 of 20 |
| FoldBridge | 0 | 0 | 15 | 0 | 22 of 22 |

Every FoldBridge report reads `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `admit`,
`native_decide` or `axiom` in the source. The diff from `bbdb60c6` changes no existing Lean module: it
adds FoldBridge and its axiom file, and registers them in `check_proofs.py`, `claim-map.json` and
`reproduce.sh` in the same way as the two earlier modules. `check_proofs.py` and `check_docs.py` pass.

I read every statement:

- `no_coherence` has exactly the report's hypotheses: linear over the reals, positive on non-negative
  densities, the density on the diagonal for every density.
- `reading_factors_iff` is the report's theorem 2, for a surjective fold.
- `TwoPositive` is two-positivity as standard: the map applied blockwise to any positive four by four
  block matrix.
- `blochDiag_bounds` gives necessity only. `blur_bound` and `transposeAvg_not_twoPositive` say what the
  report says.
- The conventions (S1, S2, S3 as σ1, σ2, σ3) give the standard tetrahedron, which agrees with my Choi
  computations.
- Nothing is vacuous: the identity satisfies the hypothesis of `blochDiag_bounds`, and the plain diagonal
  rule satisfies `no_coherence`.
- `lake build` and `reproduce.sh` were not run, as the brief requires. The module counts as compiled
  standalone only.

**pic-folds.svg:** I checked the coordinates. Panel 1's column at q = 0.5 has height 0.5 and lands at 45°
from the pole, which is the mission's laying. Panel 3's mirror pairs lie on the circle. Panel 4's circles
have the right half-width, 72.1 = √(85² − 45²). The captions agree with the theorems, apart from finding 9
for panel 4 and the reading of panel 3 in finding 2.

## Recheck of the `bbdb60c6` wording in RESULTS.md

All five edits are accurate.

- Section 5: "from a start strictly inside the cone, after a finite time, written down in B6 for one
  case". Correct: a steady landing of a table with a negative value drives the inside to a multiple of
  that table, so any start leaves in finite time. B6 gives the time for a start c·1.
- Section 6: "the inside's arrow, taken relative to its total, is the arrival's relative arrow turned …".
  Correct, and it fixes the earlier wording, which was off by the factor 1/k at rest.
- Section 8: "ln 2 ≈ 0.69 per unit of amount", and "doubling it costs 0.33 at push 2 and 0.68 at push 6".
  I computed Φ(4) − Φ(2) = 0.328, Φ(12) − Φ(6) = 0.676 and Φ(400) − Φ(200) = 0.6931. "Doubling the push
  halves the unfolded part only for a strong fold" is right, since 1 − λ → 2/P.
- Section 9: "The three cases that follow are worked out by hand and checked in exact arithmetic".
  Correct. S4-02, S4-03 (I read it: Fractions, 80 laws) and S4-04 are exact. The fold case also has
  partial Lean, which the sentence before already covers.
- D1: the heading drops "Lean" while the body still names the Lean theorems. Accurate.
- The new continuation note at the top of RESULTS (at `87ba7941`) is accurate.

## What I did not check

- Continuous versions beyond the finite and two by two cases: the boundedness step of theorem 1,
  ergodicity in 3(b′), and the continuous form of theorem 4.
- Theorem 10(d) beyond reading BR-62.
- The measure-and-prepare property for maps with a shift.
- The literature list of section 9; that is skyfire's.
- `make check`.
- `reproduce.sh` and `lake build`, which the brief forbids.
- The rest of RESULTS beyond the sections named.
- Whether the report reads any of Will's words for him. I found no case. The "Yours" row quotes
  transcript line 6231 in full, including its question form, and says nothing about what he meant. The
  only problem of this kind is finding 3, which is an omission.

## Status

REVIEW: pass with changes (11 findings: 0 blocking, 3 major, 8 minor). File:
records/runs/20261114-stokes-fold-breakthrough/bridge-review.md

## Recheck (commit da3ef2eb)

Independent refuter (starscream), 2026-11-14, agent-written, tracker #225. I rechecked only what changed between `87ba7941` and `da3ef2eb`: FOLD-INFORMATION-MAP.md, vb_bridge.py, pic-folds.svg and the run index. No Lean file changed (`git diff --stat -- theory/` is empty), so I did not recompile. Before the recheck the working tree was clean.

**Verdict: pass.** All eleven findings are closed. There is one new minor finding, N1, a wording nit that does not hold up the pass.

### The eleven findings

1. **Closed.** Theorem 3(a) now asks that both turns and mirrors act by symmetries, and with that hypothesis the statement is true. I rechecked the proof. A mirror through the centre line fixes the places at angle 0, and its image has to be an involution that reverses the turn. The involutions of O(3) are the identity, −I, plane reflections and half turns. Only a reflection in a plane containing the axis, or a half turn about a line at right angles to it, reverses the turn, and those are the two cases the proof gives. In the reflection case the arrow at angle 0 lies in the plane, so there is no twist; in the half-turn case it lies along the line, so f = 0. On these tables both actions are the transpose (S2 → −S2 when the turn axis is S3). Under turns alone the report now states the twist and its consequence, which is my counterexample. BR-16 tests this by its own route: the mirrored view applied to the densities the reading cannot see is 0 with no twist and above 0.05 with the twist 2q, and turning acts by a turn in both cases. When I swapped which case is called broken (twist harmless, no twist broken), BR-16 failed.
2. **Closed.** Theorem 6(e) is correct, shift included. I checked each step.
   - A map that ignores the part along e satisfies Φ ∘ M_e = Φ.
   - M_e = Ad_U ∘ T for some unitary U.
   - The Choi table of Φ ∘ Ad_U ∘ T is the partial transpose, on the input factor, of the Choi table of Φ conjugated by a local unitary. So C = (Ad_V ⊗ id)(C^{T_A}), and C^{T_A} is unitarily equivalent to C. If Φ passes the two-copy test, then C^{T_A} ≥ 0. For two qubits that means separable (Peres–Horodecki), and separable means entanglement-breaking (Horodecki–Shor–Ruskai).
   - My own check (`recheck1.py`): over 2,000 random maps with a singular arrow part and any shift, C and its partial transpose have the same eigenvalues to 5e-15. I also tried to break it with 200,000 random maps with singular arrow parts and shifts. Of the 2,469 that pass the two-copy test, none has a negative partial transpose; the worst least value is +1.3e-5. The control 0.9 × identity gives −0.85.
   - The coin-and-two-axes form of (1/2, 0, 1/2) is right.
   - BR-44 compares the two spectra directly, which is an independent route. Its planted errors MB-S and MB-T are caught. Two more of mine were also caught: an offset of 1e-6 in the partial-transpose value, and the prepared tables reversed.
3. **Closed.** The summaries now match theorems 6 and 7. The plain words, paragraph 3, now say: "possibly followed by a redrawing", "can pass the test only by shrinking the disc", "every one that passes is … read the table once and write down a fresh one", "Among folds proper …". Theorem 7(e), the section 3 row, section 7 with its new fourth short form, and counterexamples 8 and 9 all agree with 6(a), 6(d), 6(e) and 7(b). "Only by shrinking" holds in general, because the necessary bounds of 6(d) apply to the signed stretches of any completely positive map. See N1 for one remaining nit.
4. **Closed.** W-092 is quoted exactly as `theory/APPROVALS.jsonl` and CURRENT-POSITION line 75 give it: "No cylinder. No need for it". It appears in the "Yours" row (marked approved), in construction 4 (with the statement that how the enclosing region is drawn is left open, and that the construction is not a construction of the state space or of the space outside the cone), and in the section 4 row. Nothing else in the report uses construction 4.
5. **Closed.** The bound for a leak that keeps the total is right. With γ² = ε(1 − ε) the determinant is exactly ab(1 − 2ε)², so the bound is sharp; at (a, b) = (1, 0) any larger γ fails. My random check gives a least determinant of 7e-8 and 4e-7 at the bound, and a negative one at 1.01 × the bound. Section 8 states the bound. The review log's note that my example (a leak that adds to the total, γ² ≤ ε) is also right is correct. The extended BR-20 catches MB-O and my ε², but not ε(1 − ε) × 1.01, because it only tests the factors 49/50, 1 and 51/50. That is a resolution limit, not a finding.
6. **Closed.** Theorem 1 now reads "fails (a) or (b)".
7. **Closed.** Theorem 9 now says "point the same way", and BR-24 has an opposite-arrows case that is strictly below the mean by more than 0.5.
8. **Closed.** The cross-reference is now "3(b′)", and section 8 also states that theorem 7 needs the surface laid on pure tables.
9. **Closed.** Theorem 5(e) now says "pure table", with the mixed case in a parenthesis, and the panel 4 caption reads "lost, for pure tables: the angle round the axis".
10. **Closed.**
    - BR-13 now derives the level-to-level laying from its defining property, cos α = 1 − (share of a level cone within q), and then compares it with stage 3's formula. That is an independent route.
    - BR-12's gap is covered by BR-16.
    - BR-42 is now exact: principal minors in Fractions, on 9,261 grid points plus probes on and 1/1000 beyond each face. My three survivors from before (bounds loosened by 0.2, blur bound loosened to 1.2, strict inequalities) are all caught now, as are MB-P, MB-Q and MB-R. A loosening of 1/2000, finer than the probe step, survives. Any finite probe has such a limit, and the Lean proves necessity exactly, so this is not a finding.
11. **Closed.** The header states the review's verdict and points to the log.

### Review log

The log at the end of FOLD-INFORMATION-MAP.md is accurate:
- My counts: 23 planted errors, 3 survived.
- The numbers and proofs I confirmed.
- The severities, and what was done for each finding.
- The bbdb60c6 recheck.
- What I did not cover.

### New finding

**N1, minor.** The plain words, paragraph 3 ("Among folds proper … the ones that pass keep an axis and lose a disc"), and section 7 ("the completely positive folds proper keep an axis, not a disc") are slightly inexact. By theorem 6(a) and 6(c) the folds proper that pass the two-copy test are three: the identity, the axis kind and the collapse to one table. The sentences are right for the folds proper that lose some directions but not all. *Fix:* "among folds proper that lose something and keep more than a single table" or "apart from doing nothing and replacing the table".

### What I ran

- The owner's suite at `da3ef2eb`: 35 of 35 checks pass and 46 of 46 planted errors are caught, in 7.0 s.
- My own checks: `recheck1.py` (theorem 6(e) with and without a shift, the spectrum identity, the leak bound) and `replant.py` (my three earlier survivors and six new planted errors; 7 caught, and the 2 survivors are below the checks' stated resolution). Both are in `/private/tmp/claude-501/-Users-will-Developer-obelisk--claude-worktrees-stokes-hermitian-cone-c382c2/fa4dbc12-50bb-4a1c-addf-69a05a54b4f2/scratchpad/refuter/`.
- The theorem 3(a) proof and the W-092 quotation, re-derived and read against the source.
- `check_docs.py` and `check_proofs.py` pass.
- Not run: the Lean (no Lean file changed), `make check`, and the run-index check. The Lean results above, for `87ba7941`, still stand.

REVIEW (recheck): pass (11 of 11 findings closed; 1 new minor, N1). File: records/runs/20261114-stokes-fold-breakthrough/bridge-review.md

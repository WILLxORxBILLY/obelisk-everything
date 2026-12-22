# Review: Lean attraction, two cells never push apart (tracker #72)

```text
tracker:   #72          owner: alpha-trion          reviewer: starscream
reviewed:  2686827 (module, axiom report, registration, run record) and 2e0ab13 (snapshot re-pin),
           branch claude/obelisk-head-handover-a8d468, read at worktree HEAD 2d057bc (no file under
           theory/ or .github/ differs between 2e0ab13 and 2d057bc; `git status theory/proofs/lean` clean)
date:      2026-10-27
verdict:   pass with changes (4 findings: 1 medium, 2 low, 1 nit; all wording or record, none in Lean)
```

## What I reran

- **Build.** From `theory/proofs/lean/` with `~/.elan/bin` on PATH: `lake build Obelisk.Attraction`
  exit 0, "Build completed successfully (8939 jobs)" (cached olean replayed, 7 s). Because a replay
  proves only that the trace matched, I also elaborated the source afresh with
  `lake env lean Obelisk/Attraction.lean`: exit 0, no output (no errors, no warnings), 43 s.
- **Axioms.** `lake env lean check/AttractionAxioms.lean` exit 0: 66 of 66 lines read
  `depends on axioms: [propext, Classical.choice, Quot.sound]`, no other line. The 66 `#print axioms`
  names equal, one for one, the 66 `def`/`lemma`/`theorem` declarations in the module (8 + 18 + 40).
- **Source.** No `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe` or
  `set_option` in either file. sha256 of both files equal those in RESULTS §6.
- **No existing statement changed.** `git diff a42fd89 2686827 --stat -- theory/proofs/lean` lists only
  `Obelisk/Attraction.lean` and `check/AttractionAxioms.lean`. In `claim-map.json` the only changes are
  the added claim `attraction` and the added entries for the two files in `lean_files`, `inventory` and
  `added_files`; no existing claim object differs (compared as parsed JSON). `check_proofs.py` gains one
  module in `AXIOM_REPORT_MODULES`; `claims-bindings.json` gains one unapproved entry; `reproduce.sh`
  gains one step.
- **Registration.** The `attraction` summary and the assumption list are byte-identical between
  `claim-map.json` and `CLAIM-MAP.md`; 66 declarations listed. `python3 -I .github/scripts/check_proofs.py`
  PASS. `test_check_proofs.py` 31 tests OK. `test_check_all.py` 19 tests OK. `test_claims_register.py`
  62 tests: 2 failures (`test_committed_register_is_current`,
  `test_every_claim_map_id_has_a_row_or_a_reason`) and 17 errors (all `FixtureTests`), the 19 known
  non-passes and no others. `claims_register.py check --statements` prints "FAIL: 58 differences (...
  8 added ...)", rebuild map b182391f8e36..., differences sha256 7e48488265..., committed map 9697453c...
  and register d587347a... unchanged: equal to the pins in both `test_claims_register.py` and
  `check_all.py` at 2e0ab13.

## The mathematics, read against the Lean

- `volume_pair_mono_angle` says what the brief says: for any `W` that is `WallEquivariant` and
  `WallPolarized`, any `p`, and `q`, `q'` with `‖q.1‖ = ‖q'.1‖`, `q.2 = q'.2` and
  `angle p.1 q.1 ≤ angle p.1 q'.1`, `volume (unionRule W {p, q}) ≤ volume (unionRule W {p, q'})`. No
  slab, finiteness or measurability hypothesis. `unionRule`, `shadowOf`, `Sec`, `sweep`, `cone`,
  `angle` (Mathlib's `InnerProductGeometry.angle`, the one `WedgesApart` uses) are the existing
  definitions, not redefined. Instances for all three drawings exist and are unconditional.
- **Both properties for all three drawings.** Equivariance: `shadowOf_wallEquivariant` (hull of
  reflected generators), `Sec_wallEquivariant` via `Cdir_wallEquivariant` (dual definition; `distA`
  and slab are reflection-invariant), `sweep_wallEquivariant`. Polarization: `shadowOf_wallPolarized`
  (rewrites the convex combination with a new cone point, using the two-point inequality with centre
  `a • p.1`), `Sec_wallPolarized` via `Cdir_wallPolarized` (splits on the side of the test direction),
  `sweep_wallPolarized` (two-point inequality with centre `t • p.1`). The one geometric inequality is
  `norm_wallRefl_sub_le`, as stated.
- **Volume step.** `wallReflEquiv` is a measure-preserving equivalence (linear isometry on the plane,
  identity on height); `volume_preimage_wallReflPt` holds for every set. `volume_wall_split` splits any
  set into open positive side, reflected open negative side and the wall; the wall term is equal for
  both configurations (points on the wall are fixed); on the positive side the reflected pair's two
  terms dominate the original's by containment and `μ(X ∪ Y) + μ(X ∩ Y) ≤ μX + μY`
  (`measure_union_add_inter_le_any`, any sets, through `toMeasurable`). I followed the containments by
  hand; they are the standard two-point rearrangement and Lean checks them.
- **Wall choice.** `exists_wall` uses the normal `(q.1 − q'.1)/‖·‖`; it swaps `q.1` and `q'.1`, puts
  `q` on the closed positive side, and puts `p` there whenever `⟪p.1, q'.1⟫ ≤ ⟪p.1, q.1⟫`, which
  `inner_le_inner_of_angle_le` derives from the angle hypothesis for equal norms. Correct.
- **Consistency with Wedges.** `volume_pair_eq_of_apart` is `Wedges.volume_unionRule_pair` plus
  `volume_oneCell_eq` and cancellation of the finite cone volume; `volume_pair_le_of_apart` combines it
  with the main theorem (not apart now ⇒ the angle is strictly smaller than at the apart position,
  since `halfWidth` depends only on height and axis distance). `halfWidth` is the package's
  `wedge_half_width` (`arccos((1 − h)/r)`).
- **Match with #30 T1.** PACKET.md T1 (with review F1's capped overlap formula, applied per
  `errata-applied.md`): heights in [0, 1), any distances and azimuths, p₂ rotated so the azimuth angle
  is α, volume of K ∪ W(p₁) ∪ W(p₂(α)) non-decreasing on [0°, 180°], "Hence the azimuthal component of
  the law's pull on either cell is never away from the other." The Lean statement is that statement
  (rotation of p₂ ⇔ same norm and height; unoriented angle ⇔ α ∈ [0, π]) and is more general (any
  height, either sense of turning, any equivariant polarized drawing). **The owner's flag is right**:
  #30 proved the azimuthal component (along the turn about the axis), not the component along the
  straight joining line. The Lean proof does not use #30's arc-overlap formula at all, so F1's
  correction is not a dependency.
- **Prose stays prose.** No gradient, derivative or law of motion is encoded; RESULTS §2/§4, the module
  header and the claim-map assumptions all say the step from monotone volume to "the pull is never
  away" is one line of calculus in prose. Correct, and the sign reasoning is right (W-030's velocity is
  −speed × ∇gap with speed ≥ 0, under either declared speed law, since departure ≥ 0 outside the cone).
- **Nothing adopted.** Claim status `proved` is proof status; binding `unapproved`; W-031 keeps the
  drawing unselected; W-030's scope quotes in RESULTS §1 are verbatim from `theory/APPROVALS.jsonl`
  (key W-030, "scope"). No application leakage: the ADDED encodings are reflections and two properties
  of drawings, none taken from package behaviour; `halfWidth`/`WedgesApart` were already registered as
  transcriptions of the package's wedge test under #66.

## Numerical cross-check and adversarial cases (package `regions.drawing_gap`, /usr/bin/python3)

- **Brief's check.** Four pairs × three drawings at 20°, 60°, 100°, 140°: (1, 0.5)–(1, 0.5);
  (2, 0.6)–(2, 0.6); (1.5, 0.2)–(0.8, 0.7) (unequal); (1.5, 0)–(3, 0) (floor). Every sequence
  non-decreasing; smallest step +2.8e-4.
- **Finer scan.** Six pairs (adding #30-review's near-apex (0.3, 0.9)–(0.3, 0.75) and covering pair
  (2, 0.6)–(1.7, 0.5)) × three drawings × both senses of turning, 0°–180° in 5° steps: 1,296 steps,
  worst −6.7e-16 (rounding).
- **Apart.** Pair (1, 0.5)–(1, 0.5), wedges apart from 120°: the gap at 120°, 130°, 150°, 180° is
  identical to nine digits and equals twice the lone gap, under all three drawings. RESULTS §1's
  example numbers (lobes spread 60° either side; apart from 130°) are consistent.
- **Same bearing** (q = q′): trivially equal; in Lean the `q.1 = q'.1` branch.
- **Cell on the axis.** The package refuses axis places (inside the cone), so no numerical test. In
  Lean, p on the axis gives both angles π/2 and the conclusion both ways (equal volumes, correct by
  rotational symmetry); q on the axis forces q′ = q.
- **Hypothesis needed.** Turning while also changing height or distance is not covered, and it can
  lower the volume: p = (1.5, 0.2) with q from (3, 0) at 20° to (1, 0.5) at 60° drops the gap
  0.565 → 0.255 (tent), 0.572 → 0.250 (sector), 0.577 → 0.375 (sweep). Lean's statement carries the
  equal-norm and equal-height hypotheses, so this is not a counterexample; it is why F2 matters.
- **Overlap with zero sideways pull** (basis of F1): p = (2, 0.6) at 0°, q = (1.7, 0.5) at 0°, 1°, 2°,
  4°: q lies inside p's region, the gap equals p's lone gap to nine digits under all three drawings,
  and it first rises at 6°, once q leaves p's region.

## Findings, by severity

**F1 (medium; RESULTS §1). "While the lobes overlap, the pull draws the two together" claims more than
is proved and is false in a reachable case.** Lean and #30 T1 prove only that the volume never falls
as the angle opens, so the turning part of the pull is toward the other cell *or zero*. Strictness is
not proved, and the covering case above has overlapping regions and a flat volume over 0°–4° under
all three drawings: zero sideways pull. (#30's fact 3 shows why: when one arc contains the other the
overlap is the cap min(2a, 2b), constant in the angle.) The same paragraph's "once their wedges are
apart, the turning part of the pull is exactly zero" also needs "strictly apart": at the exact
threshold Lean gives a constant volume only on the apart side. Suggested wording: "While the lobes
overlap, the turning part of the pull is toward each other or zero; in #30's computed starts it was
strictly toward, but when one cell's region holds the other, a small turn changes nothing and the
turning pull is zero. Once the wedges are strictly apart it is exactly zero." The claim-map summary
and the bindings note already say "toward the other cell or zero" and need no change.

**F2 (low; RESULTS §1 and §4). Say explicitly that the inward and downward parts of each pull are not
addressed.** §1's "This holds ... for any two cells at any heights and distances" is about p and q
differing; a reader can take it as covering moves that change height or distance, which the theorem
does not touch and which can lower the volume (the adversarial case above). The "What Lean does not
check" list names the joining-line component but not the radial and height components themselves.
Add one line: "Only the turning part of the pull is covered; the parts that change a cell's height or
its distance from the axis are not, and the result says nothing about them."

**F3 (low; RESULTS header and §6). The run record does not name the committed version.** The header
says "commit: none (brief: do not commit)" and "status: ... not yet reviewed", and the build record
says "worktree HEAD ef5a00f with the #72 files uncommitted". The work is now at 2686827 with the re-pin
at 2e0ab13. Add both hashes, note that the committed source hashes equal the ones recorded (they do),
and point to this review. The claim-map and `added_files` texts ("review pending", "not committed by
the owner") get the same update at integration, as for #66.

**F4 (nit; `.github/scripts/test_claims_register.py`, 2e0ab13).** The comment above the minted-ids
assertion still reads "Only the seven unapproved claim-map ids at ec4d19c are new"; the list now has
eight (with `attraction`, at 2686827). The assertion itself is right.

No finding touches the Lean module, the axiom report, the statement's hypotheses or the pins.

## What I did not check

- The full `theory/proofs/reproduce.sh` and a cold Mathlib rebuild (brief: build in place, reuse the
  cache). Dependencies (`Obelisk.Wedges` and below) were replayed, not recompiled; the Attraction source
  itself was elaborated afresh.
- `python -m pytest package/tests` (no package file changed in either commit).
- `claims_register.py build` (the register is not written by this work).
- #30's own layer-cake proof beyond the corrected formula (the Lean proof does not depend on it), and
  #30's computed findings S1–S6.
- The cell-on-the-axis case numerically (the package rejects it); it rests on the Lean proof alone.
- The tracker (I do not read or write it; the lead records the verdict).

REVIEW: pass with changes (4 findings)
records/runs/20261027-lean-attraction/review.md

## Recheck (wording only), 2026-10-27

Rechecked at 6b42569 (commits after the review at 46676ce: ca2ed7b F4; 68cd515 F1-F3 and the claim-map
review/commit lines; 6b42569 the `added_files` review line in `claim-map.json`). No Lean change:
`git diff 2e0ab13 HEAD --stat -- theory/proofs/lean` is empty.

- **F1 closed as worded.** RESULTS §1 now reads "toward each other or zero", says strictness is
  computed in #30's starts but not proved, and gives the covering case correctly: a cell at distance
  1.7, height 0.5 inside the region of a cell at distance 2, height 0.6, gap flat to nine digits over
  0-4° under all three drawings, first rising at 6°. "Once the wedges are strictly apart" is in place.
- **F2 closed as worded.** A new §1 paragraph "Only the turning part", a line in "What Lean does not
  check" and a §4 bullet say the inward and downward parts are not covered. The example is quoted
  correctly (cell at 1.5, 0.2; the other from 3, 0, 20° to 1, 0.5, 60°; 0.565 → 0.255 tent,
  0.572 → 0.250 sector, 0.577 → 0.375 sweep) and is correctly called not a counterexample.
- **F3 closed.** The header and §6 name 2686827, 2e0ab13 and 46676ce, and say that the committed
  source hashes equal those recorded. The claim-map origin assumption and the `added_files` ruling now
  name the review and 2686827. Advisory only: the header's "applied to this file in the working tree
  after 46676ce" is now committed at 68cd515. No change is needed for the verdict.
- **F4 closed.** The comment reads "eight unapproved claim-map ids (seven at ec4d19c, plus attraction
  at 2686827)". The assertion is unchanged.
- **Claim map.** The `attraction` summary and the whole assumption list are byte-identical in
  `claim-map.json` and `CLAIM-MAP.md`. The changed origin line is the same text in both. The
  `added_files` ruling lives only in the JSON; the md has no counterpart line for it.
- **Checks at 6b42569.** `check_proofs.py` PASS. `test_check_proofs.py` OK. `test_check_all.py` OK.
  `test_claims_register.py` gives 62 tests with 2 failures and 17 errors, the same 19 known non-passes.
  `check --statements` still gives 58 differences. The rebuild map b182391f8e36..., the differences
  sha256 7e48488265... and the committed map 9697453c... are unchanged, so the rebuild fingerprint did
  not move: the text edits are outside the summary.

Recheck verdict: all four findings closed; pass.

REVIEW: pass
records/runs/20261027-lean-attraction/review.md

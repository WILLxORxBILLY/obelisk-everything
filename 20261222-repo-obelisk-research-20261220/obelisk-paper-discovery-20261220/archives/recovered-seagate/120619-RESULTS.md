# Two cells never push apart, in Lean (tracker #72)

```text
tracker:  #72        owner: alpha-trion        reviewer: starscream
module:   theory/proofs/lean/Obelisk/Attraction.lean (66 declarations: 8 def, 18 lemma, 40 theorem)
check:    theory/proofs/lean/check/AttractionAxioms.lean (one #print axioms per declaration)
claim:    attraction (status proved; binding unapproved), registered in claim-map.json, CLAIM-MAP.md,
          claims-bindings.json; reproduce.sh step; check_proofs.py covered-module list
base:     brief named HEAD after a42fd89; built at worktree HEAD ef5a00f (later b52e7be); both
          intervening commits touch only records/runs/20261027-mixed-populations/ and
          records/runs/20261027-shared-bias/, no Lean or registration file
commit:   module, axiom report, registration and this folder committed by the head at 2686827
          (committed source sha256 equal to those in §6); statement snapshot re-pin at 2e0ab13
review:   starscream, pass with changes, 4 findings, wording only (review.md, committed 46676ce);
          F1-F3 applied to this file after 46676ce and committed at 68cd515 (no Lean change); recheck pass; F4 (a
          comment in test_claims_register.py) is the head's
status:   proved, kernel axioms only; reviewed
```

## 1. In plain words

**What "never push apart" means.** Look down on the cone from above A. Two cells sit outside it,
each with its drawn region: the cone plus a lobe of extra room reaching out toward the cell. When
two cells are close in bearing their lobes overlap, and the overlap is counted once, so the pair's
drawn region is smaller than the two lobes added. Now take one of the cells and turn it about the
axis, away from the other, keeping its height and its distance from the axis. Its lobe turns with
it, rigidly. The overlap can only shrink as it turns away, so the pair's drawn volume can only grow
or stay the same.

A before/after example. Two cells at height 0.5, distance 1 from the axis, at bearings 0 and 40
degrees: their lobes overlap a good deal (each lobe spreads up to 60 degrees either side of its
cell). Turn the second cell to 80 degrees: less overlap, more drawn volume. Turn it to 130 degrees
or more: the lobes meet only inside the cone, the volume is the two lone volumes added less the
cone, and turning further changes nothing. The shape that survives is the same kind of shape at
every step (cone plus two lobes); what changes is how much of the two lobes coincides.

**What it says about motion.** Under W-030's declared rule each cell moves so as to shrink the drawn
region fastest. Since turning away never shrinks the region, the turning part of each cell's pull is
toward the other cell or zero: never away. While the lobes overlap, the turning part of the pull is
toward each other or zero. In #30's computed starts it was strictly toward, but that is not proved,
and it can be zero while the regions overlap: in the reviewer's case a cell at distance 1.7 and
height 0.5 lies inside the region of a cell at distance 2 and height 0.6, and the gap is flat to nine
digits over a 0-4 degree turn under all three drawings (it first rises at 6 degrees, once the cell
leaves the other's region), so the turning pull there is zero. Once the wedges are strictly apart,
the turning part of the pull is exactly zero (the pair's volume does not depend on the angle at all
there). This holds for the tent, the sector and the sweep, for any two cells (they may differ from
each other in height and distance), and for either cell (the statement is symmetric).

**Only the turning part.** The theorem compares the pair before and after a turn of one cell about
the axis that keeps that cell's height and distance from the axis. The other parts of each pull, the
inward and downward parts that change a cell's height or its distance from the axis, are not
covered, and the result says nothing about them. A turn combined with a change of height or distance
can lower the volume: with one cell at distance 1.5 and height 0.2, moving the other from distance 3,
height 0, 20 degrees away to distance 1, height 0.5, 60 degrees away drops the gap from 0.565 to
0.255 under the tent (0.572 to 0.250 sector, 0.577 to 0.375 sweep; reviewer's runs). That is not a
counterexample: the theorem's hypotheses (same height, same distance from the axis) exclude it.

**Why it holds (the picture Lean checks).** #30 proved it slice by slice with radial functions and
arc overlaps. Lean uses a shorter route by mirrors. Put a vertical wall through the axis halfway
between the turned cell's old and new positions; reflecting in the wall carries the old position to
the new one, and the other cell is on the old side. Each drawing has two properties: reflecting a
cell reflects its region; and for a cell on one side of a wall, its region on that side is, point by
point across the wall, at least as big as on the far side. (The one inequality behind the second
property: a point and a centre on the same side of a wall are no farther apart than the point's
mirror image and the centre.) Pair every point on the near side with its mirror image and count
which of the two regions holds each: in every case the reflected pair holds at least as many of the
two points as the original pair. Adding up over the near side gives the volume inequality.

**What Lean now checks.**
- For each of the three drawings: turning the second cell (same height, same distance from the
  axis) to a bearing at least as far from the first cell's never lowers the pair's drawn volume;
  the same for turning the first cell; and, where volumes are finite (always for slab cells), the
  same for the gap.
- A lone cell's drawn volume depends only on its height and its distance from the axis (no
  sideways pull on a lone cell).
- While two slab cells' wedges are apart, the pair's drawn volume does not change with the angle
  between them; and any turn that makes the wedges apart gives at least the present volume.
- The general form: the theorem holds for every drawing that is reflection-equivariant and
  polarized, and all three drawings are both.

**What Lean does not check.** The pull itself: Lean has no derivative of the drawn volume (no closed
form for a raised cell or a pair, and the pair's volume is not differentiable at the moment two
regions start to touch). The step from "never decreases when turning away" to "the turning part of
the pull is never away" is one line of calculus, written in prose here. Nor: the inward and downward parts of the pull
(moves that change a cell's height or distance from the axis); the component of the
pull along the straight line joining the two cells (not what #30 proved; see §2); three or more
cells; how strong the pull is; at what angle regions stop touching; whether close pairs meet before
they land (#30's S1 to S6 are computed, not proved).

**Nothing is adopted.** No drawing rule is selected (W-031: tent as the working default). W-030's
recorded scope, as the recorder wrote it, adopts the shrink-fastest motion "ONLY as a declared
synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about
real systems"; "the speed law (gradient, or gradient scaled by departure) and whether activation
enters at all stay explicit declared choices, activation off unless Will says otherwise". The law is
not encoded in Lean; the theorems are about drawn volume. The result holds under either declared
speed law, since both multiply the gradient by a non-negative speed.

## 2. What #30 proved, and how the Lean statement matches it

**#30 T1 (as corrected by the set review).** Statement: p₁, p₂ any two cells (heights h₁, h₂ in
[0, 1); distances out r₁, r₂; any azimuths); p₂(α) is p₂ rotated about the axis so that the angle
between the azimuths is α. Under the tent, the sector and the sweep, vol(K ∪ W(p₁) ∪ W(p₂(α))) is
non-decreasing in α on [0°, 180°]; hence the azimuthal component of the law's pull on either cell is
never away from the other. Proof: slices; fact 1 (each slice's radial function is symmetric about
the cell's azimuth and non-increasing away from it, via ρ(φ) = c cos φ + √(b² − c² sin² φ) for a
disc on the ray); fact 2 (superlevel sets are centred arcs); fact 3 (overlap of two centred arcs of
half-widths a, b at centre distance α is min(2a, 2b, max(0, a + b − α) + max(0, a + b + α − 2π)),
non-increasing in α: the formula fix of review F1 was the cap min(2a, 2b, …)); layer-cake for the
slice intersection area; integrate over height.

**Lean statement** (`volume_pair_mono_angle`, instances `shadowOf_`, `Sec_`,
`sweep_volume_pair_mono_angle`):

```lean
theorem volume_pair_mono_angle {W : Point → Set Point} (hE : WallEquivariant W)
    (hP : WallPolarized W) {p q q' : Point} (hnorm : ‖q.1‖ = ‖q'.1‖) (hh : q.2 = q'.2)
    (hang : angle p.1 q.1 ≤ angle p.1 q'.1) :
    volume (unionRule W {p, q}) ≤ volume (unionRule W {p, q'})
```

`unionRule W {p, q} = cone ∪ W p ∪ W q` is the pair's drawn region, so its volume is the pair's drawn
volume as a function of the two positions. This is T1: for α ≤ α' in [0, π], q = p₂(α) and
q' = p₂(α') have equal heights and axis distances and make angles α and α' with p₁, so the
conclusion is vol(α) ≤ vol(α'). The Lean form is slightly more general: no slab hypothesis (any
heights), turning in either sense, and any equivariant, polarized drawing (#30's remark (a) in
another form). For a cell on the axis both angles are π/2 and the conclusion holds both ways.

**Which encoding of "the pull", and why.** The brief offered three: the negative gradient, a
difference quotient, or the monotonicity statement. Lean has no differentiable form of the drawn
volume to take a gradient of, so the gradient form is not available. The monotonicity statement is
chosen because it is exactly #30's T1 and carries the content without any differentiability
assumption: wherever the derivative of the gap along a turn exists it is non-negative, so the
component along the turn of W-030's velocity, −speed × gradient with speed ≥ 0, is toward the other
cell or zero. A difference quotient along a turn is the gap form (`unionGap_pair_mono_angle`):
gap(p, q') − gap(p, q) ≥ 0. Note that the package's gradient is a central difference in x, y and
height; its sideways part is not a difference along a turn, so the Lean statements bound it only up
to the discretisation.

**A flag on the brief's wording.** The brief paraphrases #30 as "the component of each cell's pull
along the line to the other never points away". #30 proved the azimuthal component: the component
along the turn about the axis. The straight joining line also has radial and height parts whenever
the two cells differ in height or distance, and even for equal heights and distances the chord
direction has an inward radial part. Nothing about the component along the joining line is claimed,
in #30 or here.

## 3. Formal statements

ADDED encodings (proof status only; none motivated by an application):

- `wallRefl n v := v − 2⟪v, n⟫ n`: reflection of the horizontal plane in the line orthogonal to a
  unit `n` (a wall: a vertical plane through the axis). `wallReflLin`, `wallReflIsom` (linear map,
  linear isometry equivalence), `wallReflPt n p := (wallRefl n p.1, p.2)`, `wallReflPtLin`,
  `wallReflEquiv` (measurable equivalence).
- `WallEquivariant W := ∀ n, ‖n‖ = 1 → ∀ p x, x ∈ W (wallReflPt n p) → wallReflPt n x ∈ W p`.
- `WallPolarized W := ∀ n, ‖n‖ = 1 → ∀ p, 0 ≤ ⟪p.1, n⟫ → ∀ x, 0 ≤ ⟪x.1, n⟫ →
  wallReflPt n x ∈ W p → x ∈ W p`.

Results, in the order of the brief:

1. Walls: `volume_preimage_wallReflPt` (reflection preserves the volume of every set, via
   `LinearIsometryEquiv.measurePreserving`); `norm_wallRefl_sub_le`, the two-point inequality
   `⟪y, n⟫ ≤ 0 ≤ ⟪a, n⟫ → ‖wallRefl n y − a‖ ≤ ‖y − a‖`.
2. The drawings: `shadowOf_wallEquivariant` (convex hull of the reflected generators),
   `shadowOf_wallPolarized` (a convex combination λp + (1 − λ)c of the mirror image is rewritten as
   λp + (1 − λ)c′ with c′ in the cone, by the two-point inequality with centre λp.1);
   `Cdir_wallEquivariant`, `Cdir_wallPolarized` (the fan of directions at A, from its dual
   definition: a test direction on the cell's side gains, one on the far side is replaced by its
   mirror image, which is again a test), `Sec_wallEquivariant`, `Sec_wallPolarized`;
   `sweep_wallEquivariant`, `sweep_wallPolarized` (the two-point inequality with centre t·p.1).
3. A lone cell: `volume_oneCell_eq` (`exists_wall`: two horizontal vectors of equal length are
   exchanged by the wall orthogonal to their difference) and the three instances.
4. Apart pairs (brief item 2, first part): `volume_pair_eq_of_apart` and three instances, from
   `Wedges.volume_unionRule_pair` and item 3. Beyond the turning statement, `Wedges.unionGap_union`
   already gives gap(pair) = gap(p alone) + gap(q alone) when the wedges are apart; if the wedge test
   holds strictly, it holds nearby, so q's whole pull equals its lone pull and has no part toward p
   (that differentiation is prose, as in #66's RESULTS).
5. The theorem (brief item 2, overlapping case): `measure_union_add_inter_le_any`
   (μ(X ∪ Y) + μ(X ∩ Y) ≤ μX + μY for any sets, through `toMeasurable`), `volume_wall_split`,
   `volume_pair_le_wallRefl` (the rearrangement), `inner_le_inner_of_angle_le`,
   `volume_pair_mono_angle`, `volume_pair_mono_angle_left`, the three instances, the gap forms
   `unionGap_pair_mono_angle` and `shadowOf_`, `Sec_`, `sweep_gap_pair_mono_angle`, and
   `volume_pair_le_of_apart` with three instances.

No statement in any existing module was changed; the module imports `Obelisk.Wedges` only.

## 4. What remains prose, and why

- **The inward and downward parts of the pull.** Only the turning part is covered. Moves that change
  a cell's height or its distance from the axis are outside the hypotheses (`hnorm`, `hh`), and a
  turn combined with such a change can lower the volume (§1: 0.565 to 0.255 under the tent). Nothing
  here bears on those parts.
- **The gradient.** Not in Lean because no differentiable form of the drawn volume exists there: the
  one-cell closed forms for a raised cell are not proved (CellRules §5), there is no closed form for
  a pair, and the pair volume has a kink where two regions begin to touch. The passage from the
  monotone statement to "the sideways pull is never away" is elementary calculus (a monotone function
  has non-negative derivative wherever it is differentiable) applied to a rotation path, which is
  not built in Lean.
- **#30's own proof.** The layer-cake argument and its formulas (fact 1's radial function, fact 3's
  corrected overlap formula) are not formalised; Lean proves the same statement by reflection, so
  the corrected formula is not a dependency of the Lean result. Polarization in every wall through
  the axis is the set-level form of #30's fact 1.
- **Three or more cells** (#30 remark (b)): not addressed. The reflection argument uses that both
  cells are on the near side of one wall; with a third cell on the far side it does not apply as it
  stands.
- **#30's computed findings** S1 to S6 (linear rise of the volume from zero separation, finite
  sideways speed, the closing threshold between 25° and 40° at height 0.6 and distance 2.0, the
  three-cell runs): not in Lean.
- **Motion over time**, the package's coverage convention after contact, floating-point tolerances
  and the package's central-difference gradient: not modelled.

## 5. Status of each layer

- **Will-approved:** nothing new; no ruling encoded. W-030 (2026-10-24, "okay agreed") adopts the
  shrink-fastest motion only as a declared synthetic law for test worlds; W-031 keeps the drawing
  rule unselected; W-033 and W-034 do not bear on this result.
- **Research consequence:** #30 T1 is now a Lean theorem for the three candidate drawings (and for
  any equivariant, polarized drawing); the pull reading (§2) is a one-step calculus consequence in
  prose.
- **Carriers:** registration only (claim `attraction`, unapproved binding). No theory carrier
  changed. Nothing is application-motivated.
- **Lean:** 66 declarations, kernel axioms only.

## 6. How to check

From `theory/proofs/lean/`, with `~/.elan/bin` on PATH:

```sh
lake build Obelisk.Attraction
lake env lean check/AttractionAxioms.lean
```

or the full `theory/proofs/reproduce.sh` (last step). From the repository root:
`python3 -I .github/scripts/check_proofs.py`.

### Build record (as `theory/proofs/BUILD-RECEIPT.md` records)

- Toolchain (`toolchain.txt`): Lean 4.34.0 (commit 293d5d0c0c3f), Lake 5.0.0-src+293d5d0, Mathlib
  5ed2965256430c3649e86755f9576b54eca72435 (lake-manifest.json).
- Commit: built at worktree HEAD ef5a00f6444a4fc04fa6c71fc8aa899f35a4d0f3 with the #72 files
  uncommitted; committed unchanged by the head at 2686827 (the sha256 of both Lean files at 2686827
  equal those below); re-pin at 2e0ab13; review at 46676ce.
- `lake build Obelisk.Attraction`: exit 0, "Build completed successfully (8939 jobs)"; one module
  built (Obelisk.Attraction, 70 s), the rest replayed. 47 log lines contain "warning": 43 replayed
  warnings from Interior (29), Cells (9) and CircleSegment (5), and 4 hint lines belonging to them;
  none in Attraction.lean (the language server also reports none). Log `build-Attraction.log`, sha256
  cac93b3d95ae571c1b362509e0e7eacca6a081140e5cef7e256b2494c293269f.
- Axiom report `lake env lean check/AttractionAxioms.lean`: exit 0; 66 of 66 lines read "depends on
  axioms: [propext, Classical.choice, Quot.sound]"; no other line. Log `axioms-Attraction.log`,
  sha256 0f8709d38aa22ab88126548a02765d9d811cc535815277c8536cece4c5e70788.
- Source: no `sorry`, `admit` or `axiom` in Attraction.lean (also enforced by check_proofs). File
  sha256: Attraction.lean 71a77518894b374013d050628432abab32f3e814d989e4f1288eae32bef41a9c,
  AttractionAxioms.lean 4c0f3daf39a92bd0ea0fcfd7098cfda3ffe91b93d36b93eee777a1b90c93959d.

### Registration checks

- `python3 -I .github/scripts/check_proofs.py`: PASS (`check-proofs-output.txt`).
- `python3 -I -m unittest discover -s .github/scripts -p test_check_proofs.py`: 31 tests, OK
  (`test-check-proofs-output.txt`). The test's 18-module baseline is a subset pin
  (`test_covered_modules_can_only_grow`), so it needed no edit; `AXIOM_REPORT_MODULES` gains
  `Obelisk/Attraction.lean`.
- `python3 -I -m unittest discover -s .github/scripts -p test_claims_register.py`: 62 tests,
  6 failures, 17 errors (`claims-register-test-output.txt`). On a `git archive` export of HEAD
  (without #72): 2 failures, 17 errors (`claims-register-test-baseline-HEAD-summary.txt`; the 17
  `FixtureTests` errors, the missing `../experiments/register`, are filtered from that summary). The
  2 shared failures (`test_committed_register_is_current`,
  `test_every_claim_map_id_has_a_row_or_a_reason`) are the known pre-existing pair. #72 adds four,
  all from the one new claim-map id: `test_fixture_copy_matches_the_snapshot`,
  `test_current_repository_matches_the_pinned_snapshot`,
  `test_statement_check_never_changes_the_committed_register` and
  `test_scratch_rebuild_refuses_the_noted_lines`. The test was not edited.

**Re-pin values for the head** (applied by the head at 2e0ab13; from `claims_register.py check --statements`,
`statement-check-output.txt`):

- `KNOWN_ENTRIES`: add `('added', 'attraction', '-', '18cf38621cc86a00f3e7507161a60bab9583078e94bcd714105793ef9a080004')`;
  the count goes from 57 to **58** ("FAIL: 58 differences (0 statement, 0 status, 1 approval,
  21 gone, 0 returned, 8 added, 0 duplicate, 0 pointer_missing, 28 refused)").
- `KNOWN_REBUILD_MAP`: 9da114f55951f7a6145170f35bc5ed55e1271c88102e840a77e31cd4571b9a2c →
  **b182391f8e36a05cc4dd7b7ba11f53df5dd2d8af30a1a4b0b0473b2f2737c543** (rebuild 293 rows).
- `KNOWN_COMMITTED_MAP` unchanged (9697453c4f3509be15750d005cd9761e4ee34bc84aa2f4bfc7fb95089cc7b546);
  register unchanged (285 rows, sha256 d587347a19cafd618fce4e03fad90cfe4219b2b61a66a83bf6afa80dd296b04d).
- Differences sha256: 7e48488265793427bf8a01059a0f275917fe2c0e8dc8dd0551d1fe3c255624dc.
- `test_scratch_rebuild_refuses_the_noted_lines`: the minted claim-map ids gain `attraction`.

## 7. Not run

- The full `theory/proofs/reproduce.sh` (only the #72 module and its report were built; no other
  Lean file changed).
- `claims_register.py build` (the register is not written).
- No numerical cross-check by the owner: the statements are exact, and #30's scan (S1, S2, 3,315
  angle steps, no push-apart step) already matches them.
- Review: done (review.md at 46676ce, pass with changes; F1-F3 applied here, F4 the head's).

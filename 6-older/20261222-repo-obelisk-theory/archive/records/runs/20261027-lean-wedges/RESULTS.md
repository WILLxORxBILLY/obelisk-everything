# Wedges in Lean: where a cell's drawn region can reach (tracker #66)

```text
tracker:  #66        owner: alpha-trion        reviewer: starscream
module:   theory/proofs/lean/Obelisk/Wedges.lean (59 declarations: 7 def, 3 lemma, 49 theorem)
check:    theory/proofs/lean/check/WedgesAxioms.lean (one #print axioms per declaration)
claim:    wedges (status proved; bindings unapproved), registered in claim-map.json, CLAIM-MAP.md,
          claims-bindings.json; reproduce.sh step added
base:     built at worktree HEAD c27c2f7 (the brief named HEAD after a8c5aa0; c27c2f7 is the #67
          drawing-evidence commit, which touches no Lean or registration file)
commit:   module, registration and this folder committed at ec4d19c (the built files' sha256 match)
review:   starscream, pass with changes, 3 findings (review.md, committed 2fed29b); F1 and F2
          (wording) applied in the working tree after 2fed29b, no Lean change; F3 (the register
          snapshot re-pin) carried by #68, pinned with `wedges` at ec4d19c
status:   proved, kernel axioms only; reviewed
```

## 1. In plain words

**What a wedge is.** Look down on the cone from above A. A cell sits off to one side at some
compass bearing (its azimuth). Whatever drawing is used, the tent, the sector or the sweep, the
cell's region is the cone plus some extra room on the cell's side. The question is how far around
the compass that extra room can spread. The package answers: no farther than an angle
arccos(1/R) on either side of the cell's own bearing, where R is how far the cell is from the axis
divided by the cone's radius at the cell's height. That band of bearings is the cell's **wedge**.

A worked example. A cell at height 0.5 and distance 1 from the axis: the cone's radius there is
0.5, so R = 2 and the half-width is arccos(1/2) = 60 degrees. Its extra room lies within 60
degrees either side of its bearing, a 120-degree band. A cell at distance 0.5 or less from the axis at
that height is inside or on the cone, its half-width is 0, and it adds no extra room at all.

**Why it holds (the picture).** Every plane that touches the cone along one of its straight
generators passes through A. Take any point outside the cone; the touching plane along that
point's own bearing has the point on its far side and the whole cone on its near side. Each of the
three drawings has the property that a touching plane with the cell on its near side has the
cell's whole region on its near side (the tent is the hull of the cell and the cone; the sector
only contains directions the cone and the cell already span; the sweep slides the cone's own
shape along the segment from A to the cell). So if a point of the region lies outside the cone,
the cell must also be on the far side of that point's touching plane, and that is exactly the
statement that the point's bearing is within arccos(1/R) of the cell's. The bound comes out
strict: the region outside the cone stays strictly inside the open band.

**Before and after, for two cells.** Two cells at height 0.5, distance 1, bearings 0 and 130
degrees: half-widths 60 + 60 = 120 < 130, so the wedges are apart. The theorem then says their two
regions overlap only inside the cone. Nothing outside the cone is counted twice, so the drawn
volume of the pair is the two one-cell volumes added, minus the cone counted once; in gap terms,
the pair's gap is the sum of the two one-cell gaps. Turn the second cell to 110 degrees and the
wedges overlap (110 < 120); then the theorem says nothing, and the gaps may or may not add. The
theorem does not change the drawn shape in either case: the region is the same union of the cone
and the two cells' regions; what it adds, when the wedges are apart, is that the volume of that
shape can be read off cell by cell.

**What this licenses for the package's sum.** `regions.components` joins two cells when their
bearings differ by less than the sum of their half-widths, and `drawing_rule` adds the groups'
gaps. The Lean statement `unionGap_biUnion` (and its three instances `*_gap_groups`) is exactly
that step: for any finite collection of finite groups of cells, with every pair of cells from
different groups apart, the gap of all the cells is the sum of the groups' gaps, for each of the
three drawings. So the decomposition is exact in exact arithmetic, for any configuration, without
assuming anything about measurability or the shape of the groups. What the package does inside a
group (a closed form for a lone cell, a quadrature for a larger group) is not covered: the
one-cell closed forms for an elevated cell are still not proved in Lean.

**What this licenses for the loneness rule's exact test (#56, PROPOSED-RULE.md step 1).** At any
one configuration in which cell C's wedge is apart from every other present cell's,
`unionGap_insert_lone` gives gap(all cells) = gap(C alone) + gap(the others), for each drawing.
The second term does not involve C at all. So at that moment the other cells contribute nothing to
the part of the gap that depends on C. A research consequence, not proved in Lean: if the test
holds with strict inequality, it keeps holding for small displacements of C, so the gap's
gradient in C's position equals that of C alone, and the flow's pull on C is C's own pull. That is
what step 1 needs, at the instant it is tested.

**What it does not license.**
- **Motion during a window.** Every theorem is about one configuration at one moment. Step 1 is
  checked at the window's start; during the window the cells move, heights and distances change,
  and half-widths change with them (arccos((1 − h)/r) grows as a cell rises or moves outward). Two
  cells apart at both ends of a window need not stay apart in between. #56's statement that
  "wedges did not grow over a window" is a numerical observation of the reviewer's runs, not a
  consequence of this module. To license "exactly zero over the whole window", the test must hold
  at every instant of the window (for instance, by bounding each cell's half-width over the window
  from the motion law and testing with the bound). That is not done here.
- **Tolerances and the margin.** The theorems are exact; "the package joins at least the pairs
  the theorem needs" holds in exact arithmetic only. The package's gap path, `drawing_rule`,
  `drawing_gap` and the flow's `drawn_gap`, calls `components` with the default margin 0, so a pair
  at the edge (azimuth difference equal to the half-width sum within rounding) is decided by
  floating-point rounding, not by the theorem, and can be left unjoined when the exact rule would
  join it. The resulting error is tiny, because the two regions' shared part outside the cone
  grows from zero at exact tangency (the review's touching case agreed to 3e-16). #56's step 1
  uses the same test and inherits this; a positive margin would remove it, at the cost of joining
  a few more pairs.
- **Sharpness.** The half-width is shown to be enough, not the least angle that works. (For the
  tent the region touches the cone along the two tangent generators at exactly arccos(1/R), so it
  should be the least, but that is not proved.)
- **Which cells are present, and the azimuth conversion.** These remain open protocol choices in
  #56; the theorems hold for whatever set of cells is supplied, as long as the cells lie between
  base and apex levels.

## 2. Formal statements

Encodings (all ADDED, proof status only; `Point = ℝ² × ℝ`, `p.1` horizontal, `p.2` height):

- `tanHalf n := {y | ⟪n, y.1⟫ + y.2 ≤ 1}`: below the plane through A with horizontal normal `n`.
- `TanClosed W := ∀ p n, ‖n‖ ≤ 1 → p ∈ tanHalf n → W p ⊆ tanHalf n`;
  `WedgeBounded W := TanClosed W ∧ ∀ p ∈ slab, W p ⊆ slab`.
- `wedge p := {y | (1 − p.2)‖y.1‖ < ⟪y.1, p.1⟫}` (open).
- `halfWidth p := if ‖p.1‖ ≤ 1 − p.2 then 0 else arccos((1 − p.2)/‖p.1‖)`: the package's
  `wedge_half_width` verbatim (`0.0 if r <= t else math.acos(t / r)`, t = 1 − h).
- `WedgesApart p q := halfWidth p + halfWidth q ≤ angle p.1 q.1`, Mathlib's unoriented angle: the
  complement of `components`' join test `d < half[i] + half[j]`.
- `unionGap W X := (volume (unionRule W X)).toReal − π/3`.

**Which azimuth condition, and why it is the package's.** The working form is the inner-product
inequality `(1 − h)‖y.1‖ < ⟪y.1, p.1⟫`, i.e. cos(azimuth difference) > (1 − h)/‖p.1‖ = 1/R. It
needs no case split on zero vectors and is linear in the cell, which makes the half-space argument
one line. `mem_wedge_iff_angle` proves it equal to the package's form: for a cell with `p.2 ≤ 1`,
`y ∈ wedge p ↔ y.1 ≠ 0 ∧ angle y.1 p.1 < halfWidth p`, including the package's case `r ≤ t`
(half-width 0, empty wedge). The package's azimuth difference `|((az_i − az_j + π) mod 2π) − π|`
is Mathlib's `angle` when both horizontal parts are nonzero; a cell on the axis has half-width 0
and an empty wedge, and for it `WedgesApart` holds against any cell (angle π/2 ≥ any half-width),
while the package may join it (harmless).

Brief item 1:

- `shadowOf_tanClosed`, `Sec_tanClosed`, `sweep_tanClosed`; `*_wedgeBounded`.
- `mem_wedge_of_tan`: `q ∈ slab → q ∉ cone → (∀ n, ‖n‖ = 1 → p ∈ tanHalf n → q ∈ tanHalf n) →
  q ∈ wedge p`.
- `diff_cone_subset_wedge (hW : WedgeBounded W) (hp : p ∈ slab) : W p \ cone ⊆ wedge p`;
  `shadowOf_diff_cone_subset_wedge` (cell in the slab), `Sec_diff_cone_subset_wedge`,
  `sweep_diff_cone_subset_wedge` (any cell).
- `angle_lt_halfWidth`: for `p ∈ slab`, `y ∈ W p`, `y ∉ cone`: `y.1 ≠ 0 ∧ angle y.1 p.1 <
  halfWidth p`.

Brief item 2:

- `wedge_inter_wedge_eq_empty (hp : p.2 ≤ 1) (hq : q.2 ≤ 1) (h : WedgesApart p q) :
  wedge p ∩ wedge q = ∅` (Mathlib's `angle_le_angle_add_angle`).
- `inter_subset_cone (hW) (hp : p ∈ slab) (hq : q ∈ slab) (h : WedgesApart p q) :
  W p ∩ W q ⊆ cone`; instances `shadowOf_`, `Sec_`, `sweep_inter_subset_cone`.

Brief item 3:

- `measure_union_add_of_separated`: for any measure and sets with `K ⊆ A`, `K ⊆ B`, a measurable
  `O` with `A \ K ⊆ O` and `B ∩ O ⊆ K`: `μ(A ∪ B) + μ K = μ A + μ B`. (Carathéodory splitting by
  `O` four times; no measurability of `A`, `B`, `K`.)
- `volume_unionRule_union (hW) (hX : X ⊆ slab) (hY : Y ⊆ slab) (h : ∀ p ∈ X, ∀ q ∈ Y,
  WedgesApart p q) : volume (unionRule W (X ∪ Y)) + volume cone = volume (unionRule W X) +
  volume (unionRule W Y)` (ENNReal, no finiteness; separator `⋃ p ∈ X, wedge p`, open).
- `volume_unionRule_pair` and `shadowOf_`, `Sec_`, `sweep_volume_pair`: the two-cell form
  `volume (unionRule W {p, q}) + volume cone = volume (cone ∪ W p) + volume (cone ∪ W q)`. This is
  the brief's "sum of the one-cell drawn volumes minus the cone's", stated additively so that it
  holds in ENNReal without a finiteness hypothesis.
- `unionGap_union` (finite volumes): `unionGap W (X ∪ Y) = unionGap W X + unionGap W Y`.
- `unionGap_insert_lone` and `*_gap_lone`: one cell apart from a finite rest splits off.
- `unionGap_biUnion` and `*_gap_groups`: finitely many finite groups, cross pairs apart, gap = sum
  of group gaps. `unionGap_finset` and `*_gap_finset`: pairwise apart single cells.
- Finiteness: `shadowOf_oneCell_ne_top`, `Sec_oneCell_ne_top`, `sweep_oneCell_ne_top`,
  `volume_unionRule_ne_top_of_finite`.
- Link to the closure-operator gaps: `gapOf_shadowCl_eq`, `gapOf_sectorCl_eq` (slab cells).

Nothing failed; no witness to record. The cell hypothesis throughout is the slab (0 ≤ h ≤ 1); every
cell of `Cells` lies in it (`cellDomS ⊆ slab`, claim cell-admissibility), so the statements apply
to cells as Will's rulings define them (W-016, W-020) and also to slab points that are not cells.

## 3. Status of each layer

- **Will-approved:** nothing new. No ruling is encoded. W-031 keeps the drawing rule unselected
  (tent as working default). The loneness rule is PROPOSED (#56), not adopted.
- **Research consequence:** the package's wedge decomposition is exact for all three candidate
  drawings; the zero-gradient reading of step 1 at a strict instant (§1), not in Lean.
- **Carriers:** registration only (claim `wedges`, unapproved binding). No theory carrier changed.
  `halfWidth` and `WedgesApart` are application-verification encodings transcribing the Obelisk
  package's code, labelled as such; they are not theory definitions. No Canonicle motivation.
- **Lean:** 59 declarations, all kernel axioms only.

## 4. How to check

From `theory/proofs/lean/`, with `~/.elan/bin` on PATH:

```sh
lake build Obelisk.Wedges
lake env lean check/WedgesAxioms.lean
```

or the full `theory/proofs/reproduce.sh` (last step). Then, from the repository root,
`python3 -I .github/scripts/check_proofs.py`.

### Build record (as `theory/proofs/BUILD-RECEIPT.md` records)

- Toolchain: Lean 4.34.0 (commit 293d5d0c0c3f), Lake 5.0.0-src+293d5d0, Mathlib
  5ed2965256430c3649e86755f9576b54eca72435 (lake-manifest.json) (`toolchain.txt`).
- Commit: built at worktree HEAD c27c2f77c2f335d6c50c78788ad9551adbf57657 with the #66 files, then
  committed unchanged at ec4d19c3a5fa62f586f57d2b1b1bf60ed1189ea5 (review item 2: hashes match).
- `lake build Obelisk.Wedges`: exit 0, "Build completed successfully (8938 jobs)"; 1 module
  built (Obelisk.Wedges, 44 s), the rest replayed from the existing build; 43 warnings, all
  replayed from Interior (29), Cells (9) and CircleSegment (5); none in Wedges.lean. Log
  `build-Wedges.log`, sha256 d1789d1f1555bbcd44714fadb08c3ef5d0d97a930ef64669784d93d0dacf476c.
- Axiom report `lake env lean check/WedgesAxioms.lean`: exit 0; 59 of 59 lines read
  "depends on axioms: [propext, Classical.choice, Quot.sound]"; no other line. Log
  `axioms-Wedges.log`, sha256 f845f82f00dd8af476e531519f8346a38c4fb81b9e4be467b829f7394efa0d86.
- Source scan: no `sorry`, `admit` or `axiom` in Wedges.lean (also enforced by check_proofs).
  File sha256: Wedges.lean 6a7bd4a66c21430b4e22b3b177f2d9ebdc211b19cb556703e38a663b06f1d7ce,
  WedgesAxioms.lean fcc6d3a34c99574b3e29505e9947790534956a7beb5f0f0b05d8327cf9795072.
- `python3 -I .github/scripts/check_proofs.py`: PASS (`check-proofs-output.txt`).

### Register tests, and the re-pin the head needs

`python3 -I -m unittest discover -s .github/scripts -p test_claims_register.py`, run in this
worktree, whose `.github/scripts/` currently carries another session's uncommitted edits (tracker
#68, register guard: `check_all.py`, `claims_register.py`, `test_check_all.py`,
`test_claims_register.py`). Three runs, outputs in this folder:

| run | registration files | scripts | result |
|---|---|---|---|
| `claims-register-test-output.txt` | with #66 | working tree (#68 edits) | 58 tests: 6 failures, 17 errors |
| `claims-register-test-baseline-output.txt` | HEAD (without #66) | working tree (#68 edits) | 58 tests: 2 failures, 17 errors |
| `claims-register-test-committed-scripts-output.txt` | with #66 | HEAD (committed scripts) | 49 tests: 5 failures, 17 errors |

The 17 errors (`FixtureTests.setUp` copies `../experiments/register`, absent) and the 2 failures
`test_committed_register_is_current` and `test_every_claim_map_id_has_a_row_or_a_reason` are the
pre-existing set recorded in `records/runs/20261027-register-check/review.md`; they occur without
#66. Against the working-tree test file, #66 adds four failures, all from the one new claim-map
id: `test_current_repository_matches_the_pinned_snapshot`,
`test_fixture_copy_matches_the_snapshot`, `test_statement_check_never_changes_the_committed_register`
and `test_scratch_rebuild_refuses_the_noted_lines`. The test was not edited. To re-pin (head):

- `KNOWN_ENTRIES`: add `('added', 'wedges', '-', '436729366d148ee93209c3c17a78f0785d06b1d6521e9399147632cd619af9e9')`;
  the difference count goes from 56 to **57** ("FAIL: 57 differences (0 statement, 0 status,
  1 approval, 21 gone, 0 returned, 7 added, 0 duplicate, 0 pointer_missing, 28 refused)").
- `KNOWN_REBUILD_MAP`: 09dceccc9996f0ce9137c408a3abc227c1aa5d17e4185d35374aa59376b097db →
  **9da114f55951f7a6145170f35bc5ed55e1271c88102e840a77e31cd4571b9a2c**.
- `KNOWN_COMMITTED_MAP` unchanged (9697453c4f3509be15750d005cd9761e4ee34bc84aa2f4bfc7fb95089cc7b546);
  register sha256 unchanged (d587347a19cafd618fce4e03fad90cfe4219b2b61a66a83bf6afa80dd296b04d,
  285 rows; rebuild 292 rows).
- Differences sha256 (for the record): 2304624398cd2e97bee467e75c21e7c99e5e5d873181e5c1baf1a20ab3f55498.
- `test_scratch_rebuild_refuses_the_noted_lines`: the minted claim-map ids gain `wedges`.

Against the committed test file (before #68's edits) the same new id gives three of these
failures (the minted-list test does not exist there). Whichever of #68 and #66 lands second needs
the re-pin above folded into the other's.

### After the review (F1, F2 applied; no Lean change)

F1 named ec4d19c and the review in this file, in claim-map.json (the `added_files` ruling for
Wedges.lean and the Origin assumption) and in CLAIM-MAP.md (the File paragraph and the Origin
bullet), identically in both claim-map files. F2 qualified the claim map's assumption bullet ("in
exact arithmetic ... never fewer", plus the margin-0 sentence, identically in both files) and §1
above. The claim's summary did not change, so the statement fingerprint did not move.

- `python3 -I .github/scripts/check_proofs.py`: PASS (`check-proofs-output-after-review.txt`).
- Register tests with the committed scripts of HEAD 2fed29b against the edited tree: 58 tests,
  2 failures and 17 errors, exactly the known 19 non-passes; every snapshot test passes with
  `wedges` pinned (`claims-register-test-after-review-committed-scripts-output.txt`).
- The same tests with the working-tree scripts, which carry another session's uncommitted edit to
  `.github/scripts/claims_register.py` (71 insertions, 40 deletions): 4 failures and 18 errors
  (`claims-register-test-after-review-output.txt`). The 3 beyond the known 19
  (`test_marker_free_text_at_a_hand_retired_line_is_refused`, `test_repository_citations_resolve`,
  `test_scratch_rebuild_refuses_the_noted_lines`) come from that edit's changed message wording
  (for example "contains the statement of CL-006, which the register retired by hand" against the
  test's "the register's row CL-006 ... was retired by hand"), not from #66.

## 5. Not run

- The full `theory/proofs/reproduce.sh` (only the #66 module and its axiom report were built; no
  other Lean file changed).
- `claims_register.py build` (never run; the register is not written).
- No numerical cross-check by the owner (the statements are exact; the transcription of
  `wedge_half_width` was compared by reading the code). The reviewer ran one against the package's
  all-cells-at-once integrators (review.md item 7).
- Review: done (review.md, pass with changes, 3 findings; F1 and F2 applied, F3 carried by #68).

# Results: covered cells add nothing, under the tent, the sector and the sweep (tracker #51)

```text
tracker: #51     owner: alpha-trion     reviewer: starscream (review.md, pass with changes, 5 findings)
worktree: obelisk-head-handover-a8d468, base HEAD 8b77aa7 (46109df at build time; that commit adds
  only records/runs/20261027-head-batch-2/PLAN.md, no Lean). Module, check file and run record
  committed by the head at ec4ae96; the committed Heredity.lean and HeredityAxioms.lean match the
  hashes recorded for the build (§5). Review committed at c57a5cd. The errata of §6 (comments in
  Heredity.lean and this file; no Lean statement changed) are committed at a4f722e; the registration at 1fcc690; recheck pass (review.md).
new files: theory/proofs/lean/Obelisk/Heredity.lean
           theory/proofs/lean/check/HeredityAxioms.lean
           records/runs/20261027-lean-heredity/{brief.md, RESULTS.md, build-Heredity.log,
             build-default.log, axioms-Heredity.log, toolchain.txt}
unchanged: WeekFacts.lean, NeverRaisesInstances.lean, CellRules.lean, Obelisk.lean (modules after
  CellRules are not imported by Obelisk.lean; they are registered as steps in reproduce.sh, which the
  brief did not list as writable: see §5), claim map, claims-bindings.
status: candidate-rule facts and research consequences with proof status only. No Will ruling is
  involved; nothing is adopted; the drawing rule stays unselected. W-031 stands, verbatim: "Keep the
  tent as the working default; let a test on real motion decide the drawing."
```

## 1. What "hereditary" means, with a picture first

Take one cell out beside the cone, two units from the axis and halfway up: o = (2, 0, 1/2). Now put a second cell p = (1, 0, 3/4) on the straight line from the top point A = (0, 0, 1) to o, halfway along. p is outside the cone (the cone's radius at height 3/4 is 1/4, and p is 1 from the axis).

- Before: the drawn region is the cone together with o's region.
- After adding p: under all three drawings p already sits inside o's region. The tent stretched from the cone to o holds the whole straight line from A to o. The sector of o holds every place whose direction from A lies between the cone's directions and o's direction, out to o's own distance from A; p lies on o's own line from A, nearer to A. The sweep of o hangs a copy of the cone from every point of the line from A to o. Since p is inside o's region, p's own region sits inside o's region too, so the drawn region is **the same set**: not just the same volume, the same shape.

That is what "hereditary" means: if a cell lies inside another cell's drawn region, its whole region lies inside that region, so it adds nothing of its own. All three drawings have this property.

Which cells count as covered does depend on the drawing. Take the point (2, 0, 0) on the floor straight below o. Under the sweep it is covered: the copy of the cone hung from o itself reaches the floor right below o. Under the tent it is not: at floor level the tent of o is just the cone's floor disc (any mix that uses o at all sits above the floor), so it reaches only 1 from the axis, and the floor point is 2 from the axis. Under the sector it is not: the floor point is farther from the top point than o is (the square root of 5 against the square root of 4.25). What does not depend on the drawing is the conclusion: under each drawing, removing the cells covered *under that drawing* leaves that drawing's region unchanged.

## 2. Fact by fact

"Proved" means: proved in Lean, `lake build Obelisk.Heredity` succeeds, and the axiom report names only `propext`, `Classical.choice`, `Quot.sound` (36 of 36 declarations; none `sorryAx`; no `sorry`, `admit` or `axiom` in the module).

### 2a. The heredity facts themselves (brief items 1 and 2): already in Lean, not restated

| Plain words | Lean name (file) | Status | Hypotheses |
|---|---|---|---|
| Tent, both halves of `Hereditary`: each place is in its own tent (self-membership); a place in a tent has its tent inside it (inclusion) | `shadowOf_hereditary : Hereditary shadowOf` (CellRules.lean, commit 762f16a) | proved earlier | none |
| Tent: a cone place's tent is in the cone | `shadowOf_cone` (CellRules.lean) | proved earlier | none |
| Sector, inclusion half only: a place in a sector has its sector inside it | `Sec_hereditary` (CellRules.lean) | proved earlier | **none** (no slab hypothesis) |
| Sector: a cone place's sector is in the cone | `Sec_subset_cone` (CellRules.lean); the brief's form `Sec_cone` (new, alias) | proved | none |
| Sector, self-membership half: a place is in its own sector | `mem_Sec_self` (CellRules.lean) | proved earlier | place in the slab; fails off it (`not_mem_Sec_self_of_not_mem_slab`) |
| Sweep: inclusion half; cone places stay in the cone; self-membership half | `sweep_hereditary`, `sweep_cone` (WeekFacts.lean); `sweep_cone'` (new, alias); `mem_sweep_self` | proved earlier | inclusion: none; self-membership needs the slab and fails off it (`not_mem_sweep_self_of_not_mem_slab`) |
| Relative-to-cone forms used by the union-rule lemmas | `shadowOf_hW`, `Sec_hW`, `sweep_hW` (NeverRaisesInstances.lean) | proved earlier | none |

So the brief's names `shadowOf_hereditary` and `Sec_hereditary` already exist; this module does not redefine them. Note the two senses. The repo's predicate `Hereditary` (CellRules.lean) has two halves: self-membership (each place lies in its own region) and inclusion (a place in a region has its region inside it). `shadowOf_hereditary` is the full predicate. `Sec_hereditary` and `sweep_hereditary` are the inclusion half only, and that half holds for all places. The self-membership half holds for the sector and the sweep only on the slab: a place off the slab is in neither its own sector nor its own sweep (both regions are cut to the slab), so `Hereditary Sec` and `Hereditary sweep` fail off the slab. New: `not_mem_Sec_self_of_not_mem_slab`, `not_mem_sweep_self_of_not_mem_slab`, with the explicit witness `above_apex_not_self` (the place one unit above A). (A one-line `¬ Hereditary Sec` corollary was not added; the witness gives it directly.) Self-membership is needed in §2c, so the sector and sweep instances there assume the cells lie in the slab; the package's cells always do (height in [0, 1)).

### 2b. One covered cell adds nothing (brief item 3)

| Plain words | Lean name | Status |
|---|---|---|
| General: for a union rule hereditary relative to the cone, adding a cell that lies in the cone or in a present cell's region leaves the drawn region the same set | `unionRule_insert_of_covered` | proved |
| Tent / sector / sweep instances, set equality | `shadowOf_insert_covered`, `Sec_insert_covered`, `sweep_insert_covered` | proved |
| Same, volume equality | `volume_shadowOf_insert_covered`, `volume_Sec_insert_covered`, `volume_sweep_insert_covered` | proved |
| The brief's replacement form: `unionRule W (insert p' Y) ⊆ unionRule W (insert p Y)` whenever `p' ∈ cone ∪ W p` | `shadowOf_replace_covered`, `Sec_replace_covered`, `sweep_replace_covered` | proved (instances of `unionRule_insert_subset`, WeekFacts.lean §2) |
| Replacement form, volume | `volume_shadowOf_replace_covered`, `volume_Sec_replace_covered`, `volume_sweep_replace_covered` | proved (one line, `measure_mono`) |

The hypothesis is `p' ∈ cone ∪ W p`, which is what the package's membership test checks (`member(q, p)` is "q lies in K ∪ W(p)"). No slab hypothesis is needed for any of these.

### 2c. The package's whole selection is exact (beyond the brief's item 3; this is what `essential` actually does)

Dropping one covered cell is not quite what the package does. `_covered_flags` flags every cell outside the cone that some *other* cell covers, all at once, with one tie rule: a later cell `j > i` that is itself covered by cell `i` (mutual coverage) does not count against `i`. `essential` keeps the unflagged cells outside the cone. (On cells in the cone: the package refuses a cell strictly inside the cone, `snap_to_surface` raises `ValueError`, and leaves out cells on the surface. Lean's `keptCells` leaves out every cell in the closed cone, which covers both.) Two things could go wrong with dropping all at once: a cell covered only by cells that are themselves dropped, and a ring of cells each covering the next. Heredity rules out both.

| Plain words | Lean name | Status |
|---|---|---|
| ADDED encoding of the package's flag and kept set, exactly as written (application-side; see §4) | `droppedAt`, `keptCells` | definitions |
| Every cell's region lies in the cone or in a kept cell's region | `exists_kept_above` | proved |
| General: the kept cells draw the same region as all the cells | `unionRule_keptCells` | proved |
| Tent (any cells) / sector and sweep (cells in the slab), set equality | `shadowOf_keptCells`, `Sec_keptCells`, `sweep_keptCells` | proved |
| Same, volume equality | `volume_shadowOf_keptCells`, `volume_Sec_keptCells`, `volume_sweep_keptCells` | proved |

The argument: among the cells whose region (with the cone) holds cell i's, take one that minimises (how many cells' regions hold its own region, its index). If that cell were flagged by some cell j, then j's region holds its region; either j is not covered back, and then strictly fewer cells hold j's region, or j is covered back, the two regions are equal, and the package's tie rule makes j the earlier index. Either way j is smaller in that order, a contradiction. Hypotheses: the drawing is hereditary relative to the cone, cone places' regions stay in the cone, and each cell lies in the cone or its own region (true for every tent; for sectors and sweeps of cells in the slab).

### 2d. Along a ray from A (brief item 4)

**Strict increase of the tent's and the sweep's one-cell gap along a ray: not attempted: no Lean closed form.** Lean has the one-cell closed form only for a base-plane cell (`shadow_gap_basePt`); for an elevated cell `CellRules.lean` §5 lists the tent gap `t·E/3` as not proved, and `WeekFacts.lean` §6 records the same; `NeverRaisesInstances.lean` §8 proves derivatives of the **formulas** `t·E(r/t)` and `sweepForm` without connecting them to volumes. The paper argument, for a ray p(s) = A + s·u with u at angle φ from straight down, tan φ > 1 (outside the cone's directions), so the cell has depth t = s cos φ and axis distance r = s sin φ:
1. Tent: gap = t·E(R)/3 with E(R) = √(R² − 1) − arccos(1/R) (#17 F2), and R = r/t = tan φ is fixed along the ray.
2. So the tent gap is (cos φ · E(tan φ)/3)·s, linear in s; E(1) = 0 and E′(R) = √(R² − 1)/R > 0, so E(tan φ) > 0 and the gap strictly increases in s.
3. Sweep: gap = E(R)·(3t − 3t² + t³)/3 (`sweepForm`, envelope evidence §4.4), whose t-derivative is E(R)·(1 − t)² > 0 for t < 1.
4. So along the ray the sweep gap strictly increases while the cell stays above the floor (s cos φ < 1). Both rest on closed forms proved in prose only.

Proved instead, at the set level only, as a consequence of heredity and star-shapedness about A: moving a cell toward A along its ray never enlarges its region, so its one-cell drawn volume is **non-decreasing** in the distance from A, under all three drawings: `towardA_mem_of_starConvex`, `shadowOf_towardA_subset`, `Sec_towardA_subset`, `sweep_towardA_subset`, `volume_shadowOf_towardA_le`, `volume_Sec_towardA_le`, `volume_sweep_towardA_le` (sector and sweep: cell in the slab). Non-decreasing is not the W-021 criterion; heredity alone does not exclude a gap constant along rays. For the sector the strict version is already in Lean within distance 1 of A (`sector_gap_towardA_lt`, CellRules.lean: gap scales by t³).

## 3. Relation to the package's `essential`

What the proofs justify: with exact membership, the package's covered-cell step changes neither the drawn region (as a set) nor its volume, for the tent, the sector and the sweep, for any finite list of cells the package accepts (it refuses cells strictly inside the cone and cells at or above A's height; sector and sweep instances assume cells in the slab, which the package's accepted cells are), including lists with mutually covering cells and lists that repeat a place, under the package's own tie rule. On repeats (F5 of review.md): Lean follows the package's list, as a check of the package's selection, and takes no position on whether two cells may share a point, which Will left open ("unclear", TC-020); the drawn region is the same whichever repeat is kept. "A covered cell contributes exactly nothing" (the docstring's words) is, in exact geometry, a theorem.

What they do not justify:
- **Tolerances.** The package decides membership with `tol = 1e-10` (tent and sweep), `1e-12` relative for the sector distance, `1e-12` in `in_cone`, and a 90-step golden-section search for the tent and the sweep. A cell within tolerance of a region but not in it is dropped; the region it would have added (a sliver) is lost. Lean says nothing about the size of that loss.
- **Snapping.** `snap_to_surface` moves near-surface places onto the cone first; Lean takes the cells as given.
- **The integrator.** Lean says the kept cells draw the same region; it does not check the package's quadrature of that region, nor the wedge-group split.
- **Encoding.** The Lean sweep is `([A, p] + C) ∩ slab` (`sweep_eq`), the package's docstring definition; the Lean `Sec` is the slab, the closed fan `Cdir {p}` and the Euclidean distance from A, matching `in_sector_of` up to its tolerance. That the package's numerical membership tests compute these sets is tested in the package, not proved.

## 4. Keeping things apart

- Will has approved nothing here; none is needed. The drawing stays unselected (W-031); W-021 excludes drawings whose gap is constant along rays, and §2d does not prove the strict increase for the tent or the sweep in Lean.
- Research consequences proved in Lean: §2b, §2c, the set-level part of §2d.
- Carriers: not touched. Registration in the claim map and bindings is the head's, after review (#42 pattern).
- Application leakage: `droppedAt` and `keptCells` encode a rule of the package's integrator (which cells to skip before integrating), including its tie rule for mutual coverage. They are labelled ADDED, application-side, in the module; nothing in theory depends on them.
- No stale encoding found: the package docstring's claim matches what Lean proves, and its sector reasoning ("p's fan lies in o's fan and s_p ≤ s_o") is exactly the proof of `Sec_hereditary`.

## 5. How to check

```sh
export PATH="$HOME/.elan/bin:$PATH"
cd theory/proofs/lean
lake build Obelisk.Heredity            # Build completed successfully (8938 jobs)
lake env lean check/HeredityAxioms.lean
```

Recorded run (2026-10-27T19:36Z): toolchain in `toolchain.txt` (Lean 4.34.0, commit 293d5d0c; Lake 5.0.0-src+293d5d0; Mathlib 5ed29652). `lake build Obelisk.Heredity`: success, 8938 jobs, no warning in `Heredity.lean` (the 43 warnings in the log are the known ones in Interior, Cells, CircleSegment and other existing modules). `lake build` (default target, which does not include this module or any module after CellRules): success, 8932 jobs. Axiom report: 36 declarations, all `[propext, Classical.choice, Quot.sound]`. SHA-256: `build-Heredity.log` 1f562ee091dcf63ae77127ae95bbacbe3470894f7ec72a010643392ce785dbc1; `axioms-Heredity.log` 90b2c342b95475babbbc15d6e020183830af2e1707001f7135a27cc7ba011554; `build-default.log` ec5ee9583ae8fc713b2f8509db444e50ef8d382cc110c0cefec0946f0c1877c7; `Heredity.lean` 4516d257665667ae6308d50124b7f13118f5e75ef6d8994bfe514a0c8f114c42; `HeredityAxioms.lean` 325fe2e3dfa2d16f24844584fac91baacc795c0588e9fd69229d2f587e3fcde7.

Errata rebuild (2026-10-27, after review findings F1-F5; comments in `Heredity.lean` only, no statement or proof changed): `lake build Obelisk.Heredity` success, 8938 jobs; `lake env lean Obelisk/Heredity.lean` exits 0 with no output; axiom report identical line for line to `axioms-Heredity.log` (36 declarations, all `[propext, Classical.choice, Quot.sound]`). Logs `build-Heredity-errata.log` (SHA-256 0c8e2f8efb43e111c66bf0e758aa267a9b33dcbd9196af518ebbe401892d1cb8), `axioms-Heredity-errata.log` (0251467828e677a070aec9273e35a17ba4ba92d06a013927d089738e8aef8f66). `Heredity.lean` after errata: 0148cdf5255fa3604d80c3b85d20b5f94260076434d44547b2e7baf73481be74 (at ec4ae96: 4516d257…, as above). `HeredityAxioms.lean` unchanged. The first line of `build-Heredity.log` says "(module uncommitted)"; that was true when it was written and the log is kept as recorded (its hash is above); the module was committed at ec4ae96 afterwards.

Not done (outside the brief's writable files): the `reproduce.sh` step. Proposed lines, after the NeverRaisesInstances step:

```sh
echo "project-build: compiling the heredity module (tracker #51)"
lake build Obelisk.Heredity
echo "axiom-report: check/HeredityAxioms.lean"
lake env lean check/HeredityAxioms.lean
```

## 6. Errata after review (review.md, pass with changes, 5 findings, all wording)

- F1: §2a and the module docstring now separate the two halves of `Hereditary` (self-membership, inclusion); the sector's and the sweep's inclusion half holds everywhere, the full predicate only on the slab.
- F2: header names ec4ae96 (and c57a5cd for the review); the build log's "uncommitted" is explained in §5, not edited.
- F3: §2c, §3, the module docstring, the §3 section comment and `unionRule_keptCells`'s docstring say the package refuses cells strictly inside the cone and leaves out surface cells, and that Lean's leaving out the closed cone covers both.
- F4: §1 has no Lean names; the floor point gets its direct reasons (tent: floor section is the cone's unit disc; sector: farther from the top point).
- F5: the module's encoding note and §3 present repeated places as a check of the package's selection, with Will's "unclear" quoted; statements unchanged.

## 7. Registration (tracker #51, at the head's request after a4f722e; #42 pattern, e78b461)

Claim `heredity`, status `proved`, added to `theory/proofs/claim-map.json` and `theory/proofs/CLAIM-MAP.md` with the same summary in both (check_proofs enforces it): the 36 declarations with their kinds, six assumption entries (origin with "review: pass with changes, 5 wording findings, applied a4f722e"; the ADDED encodings `droppedAt`, `keptCells` marked application-verification, not theory definitions, with Will's "unclear" on two cells at one point; hypotheses; what was already in Lean; what is not proved; kernel axioms). `lean_files`, `inventory` (`Obelisk/Heredity.lean`: def 2, lemma 3, theorem 31; check file empty) and `added_files` (ruling and note for both files) updated. `theory/claims-bindings.json`: entry `heredity`, `bound_to` empty, status `unapproved`, registration only. `theory/proofs/reproduce.sh`: the §5 step added after the NeverRaisesInstances step. Cross-references: one assumption entry added to claim `cell-rules` (the tent's and sector's covered-cell facts) and one to claim `week-facts` (the sweep's), in both carriers, each pointing at claim `heredity`; no summary of another claim changed. No Lean file changed (Lean tree identical to a4f722e). Checks: `python3 -I .github/scripts/check_proofs.py` PASS (`check-proofs-output.txt`, sha256 e308d1ff…); `python3 -I .github/scripts/claims_register.py check` reports only "theory/CLAIMS.jsonl is stale", which is pre-existing: the same message on a clean export of HEAD without these edits is appended to `claims-register-check-output.txt` (sha256 bb98e73e…). `build` was not run. The reproduce.sh step itself was run: `registration-build.log` (success, 8938 jobs; sha256 fa28536d…), `registration-axioms-Heredity.log` (identical line for line to `axioms-Heredity.log`; sha256 b9a516cc…). The full `reproduce.sh` was not run. The CLAIM-MAP.md section of claim `never-raises-instances` said "Review: pending" while its claim-map.json entries cited the review as passed; the head replaced it at 1fcc690.

STATUS: done, not run: full reproduce.sh, claims_register.py build (never run), strict ray increase for tent and sweep (no Lean closed form); paths theory/proofs/lean/Obelisk/Heredity.lean, theory/proofs/lean/check/HeredityAxioms.lean, theory/proofs/claim-map.json, theory/proofs/CLAIM-MAP.md, theory/claims-bindings.json, theory/proofs/reproduce.sh, records/runs/20261027-lean-heredity/

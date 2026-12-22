# Lean: drawing rules for cells with free azimuth — results

```text
run: 20261022-lean-cell-rules
owner: Claude session lean-cell-rules-bc8809 (branch claude/lean-cell-rules-bc8809, worktree
  .claude/worktrees/lean-cell-rules-bc8809), started by the lead session
  local_e76f7293-6ccf-4928-8ec3-4bd0d51545c6 on 2026-10-22.
base: c926833 (main). Commits: 762f16a (CellRules parts 1-4), 8ec0913 (part 5), 963069d
  (registration), and the records commit that adds this file.
inputs (read only): CLAUDE.md; records/runs/20261022-cell-integration/RESULTS.md;
  records/runs/20261022-what-occupies/{RECORD-PROPOSAL.md §D, §E, §N, §O; FINDINGS.md §10, §11;
  evidence/envelope-rules-characterization.md}; theory/proofs/lean/Obelisk/{Cells, Interior,
  CircleSegment, Arrangement}.lean.
status: items 1-4 of the brief proved; item 5 partial; item 6 not completed. Not merged; nothing
  pushed; nothing written in the main checkout or other worktrees; no existing Lean file edited.
  Proof status only: no definition here is adopted and no drawing rule is selected.
```

## What was done

One new module, `theory/proofs/lean/Obelisk/CellRules.lean` (imports `Obelisk.Cells` only; 155
declarations: 97 theorems, 32 lemmas, 25 defs, 1 instance), its axiom report
`theory/proofs/lean/check/CellRulesAxioms.lean`, two lines in `theory/proofs/reproduce.sh`, the
claim `cell-rules` in `theory/proofs/claim-map.json` and `theory/proofs/CLAIM-MAP.md`, and an
unapproved binding `cell-rules` in `theory/claims-bindings.json` (proof and registration only, like
`cells`). No existing Lean file, no hash-pinned file and no carrier was edited.

## What is proved (by item of the brief)

Every theorem is stated unconditionally; each docstring names the ruling that makes it relevant
(TC-020; Will's D1 "Can change", D7 "same cell", D6/D9 the distance-aware A-centred rule, D16 no
hull bridges, R6 radial motion is measured change). None of the rulings is used as an axiom.

**1. Union rules are closure operators iff hereditary.** `unionRule W X := cone ∪ ⋃ p ∈ X, W p`.

- `unionRule_isClosure_iff`: `IsClosureRule (unionRule W) ↔ ConeHereditary W`, where
  `ConeHereditary W := (∀ p, p ∈ cone ∪ W p) ∧ (∀ q ∈ cone, W q ⊆ cone) ∧ (∀ p q, q ∈ W p → W q ⊆
  cone ∪ W p)` and `IsClosureRule` is extensive ∧ monotone ∧ idempotent.
- **Deviation from the brief, with proof.** The brief's statement, with the strict
  `Hereditary W := (∀ p, p ∈ W p) ∧ (∀ p q, q ∈ W p → W q ⊆ W p)`, is false as an iff on all sets of
  points: `exists_closure_not_hereditary` (a closure-type union rule whose cone places are not in
  their own regions) and `exists_hereditary_not_closure` (`W p = univ` is strictly hereditary but
  not idempotent, because the cone is always drawn). The iff holds with the cone-relative condition
  above; the strict form is sufficient once cone places keep their regions in the cone
  (`coneHereditary_of_hereditary`), and a closure-type union rule is strictly hereditary off the cone
  (`hereditary_off_cone_of_isClosure`). The Letta report's Theorem 2.2 restricts inputs to places
  outside the cone's interior, which is why it did not need the cone clause.
- Shadow: `shadowOf_hereditary`, `shadowOf_coneHereditary`, `drawn_shadow_eq_unionRule`.
- Sector: `Sec p := {q | q ∈ slab ∧ q ∈ Cdir {p} ∧ distA q ≤ distA p}`; `Sec_hereditary`,
  `secW_hereditary`, `sectorCl`, `drawn_sector_eq` (on the slab the sector rule draws
  `cone ∪ ⋃ p ∈ X, Sec p`).
- A5–A8: `sectorSpace` (measurable, contains the cone, within the slab, finite volume) with
  `sectorSpace_contains` (A6) for any finite set in the slab, and the cell forms
  `Cells.shadowSpaceAt`, `Cells.sectorSpaceAt` with `..._contains`. Neither uses the height-below-1
  field: the sector lies within its place's distance from A (`Sec_subset_tube`), and the shadow lies
  in the hull of finitely many points with the cone. The fan rule is the one that would need the
  exclusion.

**2. A-dominance and the two-routes law for labelled cells, azimuth free.**
`ADom p q := p ∈ Cdir {q} ∧ distA p ≤ distA q`.

- `aDom_of_rayDom` (needs `p.2 ≤ 1`), `aDom_of_tiltDom` (needs `p.2 ≤ 1` and the distance
  hypothesis), `Sec_mono_of_aDom` (`ADom p q → Sec p ⊆ Sec q`), `aDom_iff_mem_Sec` on the slab,
  `aDom_refl`, `aDom_trans`, `aDom_towardA`.
- `Cells.sector_gap_le`: no cell ceased and every persisting cell A-dominated by its successor ⇒
  the sector gap did not fall. `Cells.sector_two_routes_cell`: sector gap falls ⇒ some cell ceased
  or some persisting cell drew in (`ADrewIn := ¬ ADom old new`). `Cells.sector_growth_routes_cell`:
  sector gap rises ⇒ some cell appeared or drew out. Finiteness of the present set at the
  comparison moment is a hypothesis.
- `Cells.interior_two_routes_cell_dir` / `interior_growth_routes_cell_dir`: the interior residual
  falls (rises) only if some cell ceased (appeared) or turned in (out): direction containment only,
  no azimuth hypothesis, no finiteness, no drawing rule. `aDrewIn_of_turnedIn`: the interior's
  routes are a sub-case of the sector's.

**3. The mixed move (T28 replacement).** `Cells.residuals_oppose_needs_mixed_cell` (and the
mirror `...'`): interior residual rises ∧ sector gap falls ⇒ (an appearance or a turn-out) ∧ (a
cessation or a draw-in). `Cells.mixed_move_single` (`Subsingleton Label`, no appearance or
cessation): the cell's new place is not in `Cdir {old}` and does not A-dominate the old one.
Instantiated on the existing move `(3,0,0) → (0.05,0,0.99)` (`moveModel_mixed_move`) with
`sector_gap_cellP_ge : 4π/75 ≤ gap` (the hull drawing of `(3,0,0)` lies inside its sector) and
`sector_gap_cellP'_le : gap ≤ π/1025` (the sector of `(0.05,0,0.99)` lies in a thin solid around A
of slice radius `z²⁰/5`). That witness was cheaper than `(0.5,0,0.9)`.

**4. Direction-only rules fail radial motion.** `Cdir_ray` (two places on one ray from A span the
same cone of directions), `dirOnly_const_on_rays` (any functional of `Cdir {p}` is constant along
rays), `cdirMonotone_const_on_rays`, and `cdirMonotone_not_strictly_radial` (the Letta report's
Theorem 3.1: no gap monotone in the order of direction cones can fall when a place moves toward A
by any factor `t > 0`). `irv_Cdir`, `irv_cdirMonotone`: the interior residual is such a functional.

**5. One-cell closed forms — partial.**

- Slice-area identity, `volume_iceCream`: for `R > 1`, the hull of the unit disc and the point
  `R • e0` has area `π + √(R² − 1) − arccos(1/R)` (explicit form `iceCream_eq`, convexity
  `convex_iceCreamSet`, compactness `isCompact_iceCream`).
- Exact one-cell gap for a base-plane cell in the global direction: `hull_basePt_eq` (the hull
  drawing is the cone from A over that slice) and `hull_gap_basePt`, `shadow_gap_basePt`:
  `(√(R² − 1) − arccos(1/R))/3`. This is the Letta formula `t·E/3` at depth `t = 1`.
  `hull_gap_cellP_exact`: the start of the existing move has hull gap `(√8 − arccos(1/3))/3`.
- Sector radial factor: `sector_gap_towardA`: for a cell within distance 1 of A
  (`‖p.1‖² + (1 − p.2)² ≤ 1`), moving it toward A by `t ∈ (0,1]` multiplies its sector gap by `t³`
  (`Sec_towardA_diff`, `volume_towardA_image` via Mathlib's homothety scaling). `sector_gap_pos`:
  positive for every cell off the surface. `sector_gap_towardA_lt`: strictly lower after a move
  toward A. With item 4, this proves in Lean that the sector rule registers radial motion and the
  direction-only rules cannot.
- Elevated cells, bracket only: `hull_gap_towardA_bracket`: `t³·g(p) ≤ g(towardA t p) ≤ g(p)`.

**Not proved in item 5:** the elevated-cell hull gap `t·E/3` (the Letta derivation sums horizontal
sections that are hulls of two discs for depths beyond the cell; I found no route to it in Mathlib
short of a change of variables over the visible part of the cone), and the sector's direction factor
`Ω = √2·arccos(1/R) − arccos(1/R²)` (Gauss–Bonnet). Hull results for other azimuths follow by
rotation (CircleSegment's `rotIsom`) but are not formalized.

**6. T27 failure under departure bookkeeping — not completed.** Proved: `cellQ = (0.5,0,0.9)` has
departure `2/5` and `cellQ' = (1.41,0,0)` departure `41/100` (`cellQ_dep`, `cellQ'_dep`); the end
gap exactly, `hull_gap_cellQ'_exact = (√(1.41² − 1) − arccos(1/1.41))/3`; the start lies on the ray
from A through the base point at distance 5 (`toPoint_cellQ`), so `hull_gap_cellQ_bracket` places
its gap between `(1/10)³·E(5)/3` and `E(5)/3`. That bracket does not separate the two gaps, so the
failure is not proved. I also checked elementary inscribed-solid lower bounds of the kind used in
`Cells.lean`: discs inscribed in the per-slice excess of `(0.5,0,0.9)` give about 0.04 against the
needed > 0.071 (numerical estimate, not proved), and the `t³` bracket cannot separate any elevated
start from a base-plane end with larger departure. Closing item 6 needs the elevated closed form
`t·E/3` or a lower bound capturing more than about 60% of it.

## Build and axiom outputs

`sh theory/proofs/reproduce.sh` at `963069d`, 21:50:07Z to 22:00:32Z, exit 0. Lean 4.34.0
(commit 293d5d0c), Lake 5.0.0, Mathlib `5ed29652…`, olean cache reused (`lake exe cache get`; not a
cold compile of Mathlib). Every `lake build` step reports `Build completed successfully`; the root
target 8932 jobs and `lake build Obelisk.CellRules` 8935 jobs. No warnings from `CellRules.lean`
(the log's warnings are the existing deprecation notices in Interior.lean and Cells.lean). No
`sorryAx` anywhere in the log. Log: `reproduce.log` (SHA-256
78a035b99d87b5142de980094fc9ec444048d8e8b548844c9e5d0521cfe23f9e).

Axiom report `check/CellRulesAxioms.lean`: 155 declarations, each
`depends on axioms: [propext, Classical.choice, Quot.sound]`; extracted to
`cell-rules-axioms-report.txt` (SHA-256
da099865c57d1f6485ac6e50b94bda00e6e48182efa3dc8a6f3e9730adc8c718). The other modules' reports in the
same log are unchanged in kind (two declarations of Core.lean depend on no axioms).

The baseline build of the untouched tree in this worktree (21:16–21:20Z) also passed (8932 jobs).

## Registers

- `python3 .github/scripts/check_proofs.py`: `PASS: preserved Lean sources, claim map, imports, and
  proof placeholders`.
- `python3 .github/scripts/claims_register.py check`: exactly the baseline three lines, the two
  missing sibling indexes (`../experiments/register/{hypotheses,lessons}/README.md`) and
  `theory/CLAIMS.jsonl is stale`.
- Package tests (`python -m pytest package/tests`) not run: no Lean change touches `package/`, and
  no interpreter on this Mac has pytest (see the cell-integration record).

## Encoding choices to be aware of

- `Cdir` is a closure on sets of points, so the brief's `fromA q ∈ Cdir {p}` is encoded as
  `q ∈ Cdir {p}` (the brief's literal form would test a different point).
- Distance from A is the Euclidean `distA q = √(‖q.1‖² + (1 − q.2)²)`; `‖fromA q‖` in Lean is the
  `Prod` sup norm, which would cut sectors by a box, not a ball, and break the `s³` scaling.
- `sectorCl` uses `secW p := insert p (Sec p)` so that the union rule is a closure on all sets of
  points; on the slab, where cells are, it is `Sec p`.
- `isAddHaarMeasure_volume_point`: a named instance saying Lebesgue measure on `Plane × ℝ` is an
  additive Haar measure (Mathlib's product instance, exposed through `volume_eq_prod`). It adds no
  axiom.
- Bookkeeping names `TurnedIn`, `TurnedOut`, `ADrewIn`, `ADrewOut` are encoding choices, alongside
  `Cells.lean`'s `DrewIn`/`DrewOut` (departure sense), which are untouched.

## For Will (nothing here decides these)

1. The drawing rule (D6, tracker #8) stays unselected. These results compare shadow and sector
   without choosing: both are closure-type union rules with A5–A8 on finite states; the sector's
   gap scales with distance from A (`t³`) and is the one for which the two-routes law has the clean
   A-dominance form; the shadow's one-cell gap at the base has the closed form above.
2. Whether "drew in" for L3 bookkeeping should be the sector sense (`¬ ADom old new`: the old
   direction left the new fan, or the cell came closer to A) is a reading for Will if the sector
   rule is preferred; under the shadow rule the corresponding order is membership in the shadow
   (`shadowOf_hereditary`), and no two-routes law in that order is stated here.

## How to reproduce

```
sh theory/proofs/reproduce.sh                 # includes lake build Obelisk.CellRules and check/CellRulesAxioms.lean
python3 .github/scripts/check_proofs.py
python3 .github/scripts/claims_register.py check   # expect the two missing-index lines and 'stale'
```

For this module alone, from `theory/proofs/lean`: `lake build Obelisk.CellRules` then
`lake env lean check/CellRulesAxioms.lean`.

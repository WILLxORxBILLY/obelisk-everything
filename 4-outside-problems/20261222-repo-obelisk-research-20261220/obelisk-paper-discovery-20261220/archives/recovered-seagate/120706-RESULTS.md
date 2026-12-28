# Results: the "never raises" results restated for cells (tracker #59)

Owner: alpha-trion. Reviewer: starscream (`review.md`, committed at 860a645: pass with changes, 4
wording findings, no proof change). Module, check file, registration and this record committed by
the head at f42b7f8; the review's findings are applied as described in §7. The tracker is written
by the head only. Module: `theory/proofs/lean/Obelisk/CellAdmissibility.lean` (new; 70
declarations). Registration: claim `cell-admissibility` in `theory/proofs/claim-map.json` and
`theory/proofs/CLAIM-MAP.md`, bindings `unapproved` in `theory/claims-bindings.json`, a step in
`theory/proofs/reproduce.sh`, and the wording fix in claim never-raises-instances.

## 1. In plain words

**What "admissible" means here.** The "never raises" results ask: if one cell moves (straight down,
or straight toward the cone), can the drawn region of the whole configuration get bigger? The Lean
statements answer for *every* configuration, and "every configuration" means every finite set of
places the statement calls admissible. Until now the admissible places were the whole slab between
the floor and A's level. That slab holds two kinds of places that are not cells: points inside the
cone (Will, W-016: "no, nothing can be placed inside the cone.") and points level with A off the
axis (W-020: "In theory, sliding straight out would constitute another A altogether"; a cell's
height is below 1). So the proofs were about points, some of which are not cells. Now they are
about cells: the moved cell, the neighbour used in the proofs and every other cell of the
configuration are cells. One qualification: for a general kind of move, the place the cell moves
*to* need only lie in the slab (the theorems inherit that from §7 of `WeekFacts.lean`), so the
configuration after the move may hold one non-cell. For the two moves studied, straight down and
straight toward the cone, the target is provably a cell (`downTargets_subset_cellDom`,
`pullTargets_subset_cellDom`), so there the whole statement is about cells.

**Before and after, in a picture.** Take the published example. A cell sits at (2, 0, 1/2): two
units from the axis, halfway up. The cone at that height has radius 1/2, so the cell is well
outside. Lower it straight down to (2, 0, 0) on the floor (the cone's radius there is 1, still well
outside). Put a neighbour just beyond it, at (2.1, 0, 1/2). Under the tent, the region drawn by
{neighbour, lowered cell} is bigger than the region drawn by {neighbour, original cell}: the
neighbour's tent swallows the original cell's tent, but not the floor point's. All three places
are cells: outside the cone, below A's level. So the refutation "lowering can raise the tent's
volume" is a statement about cells, and Lean now says so (`shadowOf_not_neverRaises_down_cell`).
The same holds for the sector's two failures.

The step that needed real work is the other direction, "if moving never raises the volume, then each
cell's region holds its targets". Its proof builds a configuration of two places, the cell and a
neighbour that covers it, and shows the volume would rise if a target were outside the cell's
region. Before, that neighbour was allowed to be any slab point, and for a cell inside the closed
cone (the surface included) it was another cone point, possibly A itself. Over cells only, the
neighbour has to be a cell too, otherwise the argument tests an arrangement the theory forbids. The
neighbour used everywhere is the cell nudged outward at its own height: (2, 0, 1/2) becomes
(2.1, 0, 1/2); a cell on the surface at (0.5, 0, 0.5) becomes (0.505, 0, 0.5), just outside. Moving
outward from a place on or outside the cone keeps it on or outside, and the height does not change,
so it stays below A. That is the whole geometric content; the rest is the existing argument with the
neighbour named.

**Does the surviving shape change?** No. The drawn region of any configuration of cells is the same
set as before; nothing about the tent, the sector or the sweep changes. Every verdict stands as it
was over the slab: straight down fails for the tent and the sector and holds for the sweep;
straight pull toward the cone holds for the tent and the sweep and fails for the sector; and for
every drawing "never raises" is the same statement as "each cell's region, with the cone, holds the
move's targets". What changed is the range of "every configuration" (cells only) and the legality of
the neighbour in the "only if" direction.

**Two cell domains.** The brief and #52 item 13 name the cells strictly outside the closed cone
(`cellDom`). The approved domain is slightly larger: TC-020 R1 binds "occupants lie on or outside the
lateral surface", `theory/CURRENT-POSITION.md` line 27 lets cells sit exactly on the surface, and the
Lean `Cells` structure encodes "on or beyond the reference surface" with height below 1. I stated
both: `cellDom` as the brief asked, and `cellDomS` (on or outside the surface, height below 1),
which every cell of `Cells` lies in (`Cells.pt_mem_cellDomS`). Every equivalence holds on both. This
is a flag for the head, not a decision: the brief's domain is narrower than what Will approved, and
the faithful one is `cellDomS`.

## 2. Formal statement

Definitions (ADDED, proof status only):

- `cellDom := {p | 0 ≤ p.2 ∧ p.2 < 1 ∧ p ∉ cone}`;
- `cellDomS := {p | 0 ≤ p.2 ∧ p.2 < 1 ∧ 1 − p.2 ≤ ‖p.1‖}`; `cellDom ⊆ cellDomS ⊆ slab`;
- `PushStable D`: `D ⊆ slab`, every place of `D` off the axis, `push ε p ∈ D` for `p ∈ D`, `ε ≥ 0`
  (`push ε p = ((1 + ε) • p.1, p.2)`, from `NeverRaisesInstances.lean`). Both domains are
  push-stable (`cellDom_pushStable`, `cellDomS_pushStable`).
- `PushSeparates W`: for a slab place `p` off the axis and a slab target `q ∉ cone ∪ W p`, some
  `ε > 0` has `W p ⊆ cone ∪ W (push ε p)`, `cone ∪ W (push ε p)` measurable with finite volume, and
  an open `V ∋ q` disjoint from it.

Main theorems, for `W` each of `shadowOf`, `Sec`, `sweep`:

- `W_pushSeparates : PushSeparates W`.
- `neighbourSeparates_of_pushSeparates`: on a push-stable `D`, with targets in the slab
  (`∀ p ∈ D, M p ⊆ slab`), convexity, self-membership on the slab and the near-A cone ball,
  `PushSeparates W → NeighbourSeparates W (· ∈ D) M`.
- `W_neverRaises_iff_cell (hM : ∀ p ∈ cellDom, M p ⊆ slab) :
  NeverRaises W (· ∈ cellDom) M ↔ ContainsTargets W (· ∈ cellDom) M`, and `_cellS`, `_of D`.
- `W_straightDown_iff_vertical_cell` (and `_cellS`).
- `downTargets_subset_cellDom`, `pullTargets_subset_cellDom`: for `p ∈ cellDomS`, the targets are in
  `cellDom`.
- `neverRaises_mono`, `containsTargets_mono`: both forms restrict to a smaller domain.

**Proof sketch.** Restriction: `NeverRaises W Adm M` quantifies the moved cell and every cell of the
configuration over `Adm`, so it is antitone in `Adm`; `ContainsTargets` likewise. The separation
step is not antitone (its neighbour must be admissible), so it is re-proved: the arguments of
`shadowOf_neighbourSeparates`, `Sec_neighbourSeparates` and `sweep_neighbourSeparates` are run with
the push neighbour exposed as the witness of an existential over `ε`. Those arguments use only that
the cell is in the slab and off the axis (the old proofs used a cone neighbour for every cell in
the closed cone, surface cells included; only axis points actually need one), so they cover surface
cells with no separate case. The reduction then takes `o := push ε p`, which
lies in `D` by push-stability and differs from `p` because `p.1 ≠ 0`, and supplies positive volume
near the target by `volume_pos_near`, as in `neighbourSeparates_of_open`. §7's
`neverRaises_iff_containsTargets` and `straightDown_iff_vertical`, which are generic in `Adm`, give
the equivalences. Refutations: the witnesses `downCell = (2, 0, 1/2)`, `downCell' = (2, 0, 0)`,
`downNb = (2.1, 0, 1/2)`, `pullCell = (3/4, 0, 1/2)`, `pullCell' = (7/8, 0, 1/4)`,
`pullNb = (0.825, 0, 1/2)` are in `cellDom` (each farther from the axis than `1 − h`), and the
explicit volume inequalities `shadowOf_down_raises`, `Sec_down_raises`, `Sec_pull_raises` are
reused unchanged.

## 3. Item by item

Every result of `NeverRaisesInstances.lean` (and `sweep_neverRaises_down` of `WeekFacts.lean` §7)
that quantifies over the slab:

| Slab result | Cell result | Status |
|---|---|---|
| `shadowOf_neighbourSeparates` | `shadowOf_neighbourSeparates_of` (any push-stable D; used with `cellDom`, `cellDomS`) | proved (re-proof via `shadowOf_pushSeparates`) |
| `Sec_neighbourSeparates` | `Sec_neighbourSeparates_of` | proved (re-proof via `Sec_pushSeparates`) |
| `sweep_neighbourSeparates` | `sweep_neighbourSeparates_of` | proved (re-proof via `sweep_pushSeparates`) |
| `neighbourSeparates_of_open` (reduction) | `neighbourSeparates_of_pushSeparates` | proved (replacement reduction) |
| `shadowOf_neverRaises_iff` | `shadowOf_neverRaises_iff_cell`, `_cellS`, `_of` | proved |
| `Sec_neverRaises_iff` | `Sec_neverRaises_iff_cell`, `_cellS`, `_of` | proved |
| `sweep_neverRaises_iff` | `sweep_neverRaises_iff_cell`, `_cellS`, `_of` | proved |
| `shadowOf_straightDown_iff_vertical` | `shadowOf_straightDown_iff_vertical_cell`, `_cellS` | proved |
| `Sec_straightDown_iff_vertical` | `Sec_straightDown_iff_vertical_cell`, `_cellS` | proved |
| `sweep_straightDown_iff_vertical` | `sweep_straightDown_iff_vertical_cell`, `_cellS` | proved |
| `sweep_neverRaises_down` (WeekFacts §7) | `sweep_neverRaises_down_cell`, `_cellS` | follows by restriction |
| `sweep_containsTargets_down` | `sweep_containsTargets_down_cell`, `_cellS` | follows by restriction |
| `shadowOf_containsTargets_pull` | `shadowOf_containsTargets_pull_cell`, `_cellS` | follows by restriction |
| `sweep_containsTargets_pull` | `sweep_containsTargets_pull_cell`, `_cellS` | follows by restriction |
| `shadowOf_neverRaises_pull` | `shadowOf_neverRaises_pull_cell`, `_cellS` | follows by restriction |
| `sweep_neverRaises_pull` | `sweep_neverRaises_pull_cell`, `_cellS` | follows by restriction |
| `shadowOf_not_neverRaises_down` | `shadowOf_not_neverRaises_down_cell` | witness in cellDom |
| `Sec_not_neverRaises_down` | `Sec_not_neverRaises_down_cell` | witness in cellDom |
| `shadowOf_not_containsTargets_down` | `shadowOf_not_containsTargets_down_cell` | witness in cellDom |
| `Sec_not_containsTargets_down` | `Sec_not_containsTargets_down_cell` | witness in cellDom |
| `Sec_not_neverRaises_pull` | `Sec_not_neverRaises_pull_cell` | witness in cellDom |
| `Sec_not_containsTargets_pull` | `Sec_not_containsTargets_pull_cell` | witness in cellDom |
| `shadowOf_down_raises`, `Sec_down_raises`, `Sec_pull_raises` | unchanged (statements about named points, all cells: `downCell_mem_cellDom` and the five like it) | witness in cellDom |
| §8 formula facts (`hasDerivAt_mul_Eform`, `tentForm_deriv`, `sweepForm_deriv`) | none | not applicable (no domain) |

A refutation over `cellDom` is the strongest form: it implies the refutation over `cellDomS` and
over the slab (contrapositive of `neverRaises_mono`, `containsTargets_mono`). The `cellDomS` forms of
the refutations are not stated separately. Added beyond the brief: the targets of a cell's
straight-down and straight-pull moves are cells (`downTargets_subset_cellDom`,
`pullTargets_subset_cellDom`), so §7's permission for a non-admissible target is not used by these
moves.

## 4. Registration

- `claim-map.json` and `CLAIM-MAP.md`, identically: never-raises-instances summary "never raises the
  drawn volume in any configuration exactly when" now reads "in any finite configuration of slab
  points exactly when ... (the same equivalence over cells, on or outside the cone's lateral surface
  and below height 1, is claim cell-admissibility)" (wording after review F1). I did not use "(and so of cells)": the equivalence over cells does not
  follow from the slab one by restriction (only each side does), so that wording would overstate.
  Its assumption "a version for that narrower class is not stated in Lean (its ⇐ half follows from
  §7, its ⇒ half is unproved)" now points to this claim (the cross-reference). New claim
  `cell-admissibility`, status `proved`, 70 declarations, 8 assumptions; `lean_files`, `inventory`
  (`def` 3, `lemma` 21, `structure` 1, `theorem` 45) and `added_files` entries for the module and
  its check file.
- `claims-bindings.json`: `cell-admissibility`, `bound_to: []`, `unapproved`.
- `reproduce.sh`: `lake build Obelisk.CellAdmissibility` and `lake env lean
  check/CellAdmissibilityAxioms.lean`.

## 5. Assumptions, and what this does not establish

- Hypothesis carried over: every move's targets lie in the slab (`hM`). §7's definitions are used
  unchanged.
- Configurations are finite **sets of points**: labels are not encoded, so two cells at one place are
  not represented (TC-020 leaves co-location "unclear" in Will's words). Drawn **volumes** are
  compared, not gaps; they agree in order while volumes are finite (§7's note).
- Not established: anything about moves whose targets leave the slab; any selection among the three
  drawings (W-031 keeps the rule unselected, tent as working default); the sizes of the volume rises
  in the refutations; that the package's numerical drawings compute these sets.
- Approved vs consequence vs carrier vs Lean: Will approved the cell domain's two exclusions
  (W-016, W-020; TC-020 R1 includes the surface). The restatement is a research consequence. The
  carriers now register it as `proved`, bindings `unapproved`. Lean verifies the 70 declarations.
  Nothing is adopted.
- Stale or narrower encodings flagged: (a) the brief's `cellDom` excludes surface cells, which the
  approved domain admits; `cellDomS` is the faithful one. (b) The week-facts claim summary said
  "in any configuration" for §7's abstract theorems (there the configuration ranges over a finite
  set of places of any admissible set `Adm`); changed under this issue (review F3) to "in any
  finite configuration of admissible places", identically in both claim-map files (§7). (c) `theory/CLAIMS.jsonl` is stale before and after
  this change (baseline recorded); not rebuilt, as instructed.
- Application leakage: none. `PushStable` and `PushSeparates` are proof devices; no definition here
  is motivated by Canonicle or the package.

## 6. How to check

From `theory/proofs/lean` with `~/.elan/bin` on `PATH`:

```sh
lake build Obelisk.CellAdmissibility
lake env lean check/CellAdmissibilityAxioms.lean
cd ../../.. && python3 -I .github/scripts/check_proofs.py
python3 -I .github/scripts/claims_register.py check   # "stale" expected, pre-existing
```

Build record (as `theory/proofs/BUILD-RECEIPT.md` does):

- Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`),
  Lake 5.0.0-src+293d5d0, `lean-toolchain` `leanprover/lean4:v4.34.0`, Mathlib
  `5ed2965256430c3649e86755f9576b54eca72435` (`toolchain.txt`).
- Commit: module, check file, registration and run record at `f42b7f8`. The Lean files at `f42b7f8`
  are byte-identical to the ones whose hashes are given below, and starscream rebuilt the module and
  ran the axiom report from a clean export of `f42b7f8` (`review.md`, committed at `860a645`).
- Command: `lake build Obelisk.CellAdmissibility` after deleting the module's own build outputs, so it
  was compiled, not replayed: `✔ [8938/8938] Built Obelisk.CellAdmissibility (35s)`, `Build completed
  successfully (8938 jobs)`, 2026-10-27T20:08:04Z to 20:08:45Z (`build-times.txt`). The first build
  (8938 jobs, 32 s for the module) also succeeded with no warning in the module.
- Warnings: 43 in the log, none in `Obelisk/CellAdmissibility.lean`: 29 in `Interior.lean`, 9 in
  `Cells.lean`, 5 in `CircleSegment.lean` (deprecations, unused names, linter style; known).
- Axiom report: `check/CellAdmissibilityAxioms.lean`, 70 lines, every one
  `[propext, Classical.choice, Quot.sound]`; no `sorryAx`. No `sorry`, `admit` or `axiom` in the
  module (`check_proofs.py` scans it).
- `check_proofs.py`: PASS (`check-proofs-output.txt`). `claims_register.py check`: exit 1, "theory/CLAIMS.jsonl
  is stale", identical on a clean export of HEAD 3213efc without the #59 edits
  (`claims-register-check-output.txt`).
- SHA-256: `build-CellAdmissibility.log`
  `2260fb039694f985f842237e6f0c32912f98e8128524e739d3ba1c32f06534d9`; `axioms-CellAdmissibility.log`
  `509cc8ef6deb609fb296310ab50b8b8e1897adf8cba3fef101611a78e462d37e`;
  `Obelisk/CellAdmissibility.lean` `77fb5f42e97a20e0051bb01b1f4b7a5367e7b6ce6a268df1a8f64f6f9637a073`;
  `check/CellAdmissibilityAxioms.lean`
  `16e2dc574ac9d6276b8cc530ab05d8f15565930e02d9937c6eab457686baa151`.
- Not run: the full `sh theory/proofs/reproduce.sh` and the default-target `lake build`; `python -m
  pytest package/tests` (no package change); `claims_register.py check --statements` (#57's new
  mode).

## 7. Review findings applied (tracker #59)

starscream's review (`review.md`, committed at 860a645): pass with changes, 4 wording findings, no
proof change. Applied in the working tree after 860a645 (Lean files untouched):

- F1: in the never-raises-instances entry of both claim-map files, identically, the cross-reference
  in the summary and the Hypotheses assumption now describe the approved cell domain as "on or
  outside the cone's lateral surface, below height 1" instead of "outside the cone".
- F2: this record names f42b7f8 (module, check file, registration, record) and the review commit
  860a645, and no longer gives a pre-commit build HEAD or calls the files uncommitted. The
  cell-admissibility "review: pending" lines (Origin assumption, the md File paragraph, the
  added_files ruling) now record the review.
- F3: the week-facts summary "in any configuration" now reads "in any finite configuration of
  admissible places", identically in both claim-map files. Done under this issue.
- F4: the cell-admissibility summary now reads "for a moved cell among any finite configuration of
  other cells ... (the moved cell's target need only lie in the slab; for straight-down and
  straight-pull moves it is provably a cell)", identically in both files; §1 above says the same in
  plain words.
- Note A (informational): §2's aside about the old proofs' cone case is corrected. `PushStable`
  asks for outward closure for every ε ≥ 0, so it fits only outwardly unbounded domains; both cell
  domains are, and the theory records no outer wall. A local version (ε ≤ 1) would be needed if
  an application ever imposed one. No change made.
- `python3 -I .github/scripts/check_proofs.py`: PASS after the edits (`check-proofs-output.txt`,
  second block).

A passing build shows that the stated Lean theorems follow from their encoded assumptions. It does
not show that an empirical application meets those assumptions, and it does not ratify the theory.

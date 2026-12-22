# Lean: this week's candidate-rule facts — results

```text
run: 20261024-lean-week-facts        tracker: #23        owner: alpha-trion        reviewer: starscream
branch: claude/lean-week-facts-577842 (worktree .claude/worktrees/lean-week-facts-577842)
base: e482549 (main). Lean commits: aea14e6 (module), f8b4ef8 (review errata). Record commits:
  5bd1952 and the commit that adds review.md.
brief: from the lead session ("Obelisk main takeover"), 2026-10-24; plan item §3 of
  records/runs/20261023-carry-forward-plan/PLAN.md.
inputs (read only): records/runs/20261022-shadow-vs-minkowski/PACKET.md (#17),
  records/runs/20261023-members-or-rules/PACKET.md (#18),
  records/runs/20261023-measurement-from-a/PACKET.md (#19),
  records/runs/20261023-research-packet-review/review.md (findings for #17, #18, #19);
  theory/proofs/lean/Obelisk/{CellRules, Interior, Geometry}.lean.
status: five of six items proved, sorry-free; item 6 stated as a conjecture in a comment only.
  Candidate-rule facts: nothing adopted, no drawing rule selected (tent is a testing default
  only). Not merged.
```

## What was done

One new module, `theory/proofs/lean/Obelisk/WeekFacts.lean` (imports `Obelisk.CellRules` only;
53 declarations after the review errata), its axiom report `theory/proofs/lean/check/WeekFactsAxioms.lean`, and four lines
in `theory/proofs/reproduce.sh`. No existing Lean file was edited, so no existing statement was
weakened. The claim map (`theory/proofs/claim-map.json`, `CLAIM-MAP.md`) and
`theory/claims-bindings.json` were not touched; registering the module there is left to the lead.

New encoding names (ADDED, proof status only): `vcone` (the vector cone at A), `sweep` (the
Minkowski sweep), `lpair` (the Lorentzian pairing), `reflectA`, `reflectPt`, `reflectLin`
(reflection through the axis), `exprInteriorL` and `irvL` (interior and residual under `lpair`).
`sweep` is written with the segment points `towardA t p`; `sweep_eq` proves it equals the packets'
`([A, p] + C) ∩ slab` with Mathlib's `segment` and pointwise sum, so the encoding can be checked
against the prose definition.

## The six items

Wording follows the review's corrections, not the packets' original text.

**1. #19 T1, star-shaped about A — proved.** A star-shaped region about A is `StarConvex ℝ apexPt S`
(every point's segment to A lies in S). `starConvex_shadowOf`, `starConvex_Sec`, `starConvex_sweep`
(each region is convex and contains A); `starConvex_unionRule` (a union rule with star-shaped
regions, together with the cone, is star-shaped) and its three instances
`starConvex_unionRule_{shadowOf,Sec,sweep}`, and for the drawn operators themselves
`starConvex_drawn_shadowCl` (any configuration) and `starConvex_drawn_sectorCl` (cells in the
slab, via `drawn_sector_eq`). The sweep has no closure operator in the development, so its
instance is for `unionRule sweep`. The reach
formulation is given at the set level only: `mem_ray_of_starConvex` (along each ray from A a
star-shaped region is an initial segment); the recovery of S from its reach, and the union-is-max
rule, are prose consequences and are not stated in Lean. The polar-coordinate volume formula
`gap = ∫ (ρ³ − ρ_K³)/3 dω` is **not** stated: the development has no polar-coordinate machinery,
and building it is out of proportion to this item. Per review F1 on #19, nothing covers the fin.

**2. #17 F1 and F4 (⇐ only), the sweep's straight-down heredity — proved.** `mem_sweep_below`
(the point straight below a cell, still in the slab, lies in its sweep); `sweep_hereditary`;
`sweep_cone`; `unionRule_insert_subset` (for regions hereditary relative to the cone, putting
`p'` in `cone ∪ W p` in place of `p` never enlarges the drawn region, whatever the other cells);
`straightDown_of_vertical` (F4's ⇐: if the vertical segment below each cell lies in `cone ∪ W p`,
lowering a cell never enlarges the drawn region; the hypotheses are heredity relative to the cone
(`hW`) and that a point of the cone draws nothing outside the cone (`hc`), two clauses of
`ConeHereditary`; `hc` stands in for the packet's requirement that the lowered cell stay outside
the cone); `sweep_straightDown` and
`volume_sweep_straightDown` (the sweep instance, as sets and as volume). The converse of F4 is
conjectured in the packet and is **not** stated.

**3. #18 T2(c), the sector's maximality — proved.** `Sec_isGreatest`: the sector is the greatest
member of `{W | W ⊆ slab ∧ W ⊆ Cdir {p} ∧ ∀ q ∈ W, distA q ≤ distA p}`. Both conditions are
present, as review F1 on #18 requires; `ball_not_subset_Sec` shows the distance condition alone is
not enough (the cell `(2, 0, 0)` and the point `(−2, 0, 0)`).

**4. #18 T3, the near half — proved.** `shadowOf_not_subset_Sec` (nearer A than √2: the rim
point `(1, 0, 0)` is in the tent and beyond the cell's distance); `shadowOf_subset_Sec_iff` (for a
cell in the slab, tent ⊆ sector ⟺ distance² ≥ 2, the far half being the existing
`shadowOf_subset_Sec`); `not_convex_cone_union_Sec` (a cell in the slab, **outside the cone**,
nearer A than √2: `cone ∪ Sec p` is not convex, witnessed by an explicit point on the segment from
the rim point at the cell's azimuth to the cell). The hypothesis `p ∉ cone` is needed and is not
in the packet's statement: for `p` inside the cone, `Sec p ⊆ cone` and the union is the cone, which
is convex. Cells are outside the cone by TC-020, so this narrows nothing the packet meant.

**5. #19 T3, the two pairings — proved, including the volume corollary.**
`lpair_eq_pair_reflectA` (η(c, p) = ⟨⟨c̄, p⟩⟩); `exprInteriorL_eq_preimage` (the Lorentzian
interior is the reflected adopted interior); `carvedL_eq_image` (the carved part of the cone
under η is the mirror image through the axis of the carved part under the adopted pairing, for
every configuration); `irvL_eq_irv` (the residual interior volume is equal under both, for every
configuration); `iotaL_eq_iotaE` (hence the accounted share ι is equal). The drawing-dependent
`IRV`/`iota` on `dualIn` of a drawn region are not covered; the adopted IRV is `irv`. The volume step uses Mathlib's `addHaar_preimage_linearMap` with the determinant
of the reflection, `det_reflectLin = 1`. Per review F2 on #19: the adopted interior result uses
the Euclidean pairing; these theorems say only that no IRV number differs between the two.

**6. #17 F2, the sign of the tent's one-cell derivative in depth — stated only.** The one-cell
closed form `t·E(R)/3` for an elevated cell is not in Lean (CellRules §5 lists it as not proved;
only the base-plane cell `shadow_gap_basePt` and the bracket `hull_gap_towardA_bracket` are).
As the brief directs, the derivative statement `d/dt [t·E(r/t)] = −arccos(t/r) < 0` is recorded as
a comment in §6 of the module docstring ("proved in prose (#17 F2), not stated in Lean"), with no
theorem.

## What the proofs rest on

Existing development only: `convex_Sec`, `convex_cone`, `convex_slab`, `cone_subset_Cdir`,
`mem_Sec_self`, `distA_le_distA_iff`, `shadowOf_subset_Sec`, `mem_unionRule`,
`towardA_eq_homothety`, `isAddHaarMeasure_volume_point`, `norm_e0`; and Mathlib (`StarConvex`,
`Convex.starConvex`, `starConvex_iUnion`, `segment_eq_image_lineMap`,
`AffineMap.homothety_eq_lineMap`, `Measure.addHaar_preimage_linearMap`, `LinearMap.det_prodMap`,
`LinearMap.det_smul`). No new axioms, no `sorry`/`admit`, no external prover, no remote search
tool used.

## Build and axiom report

Toolchain `leanprover/lean4:v4.34.0`, Mathlib `v4.34.0` (rev `5ed2965256430c3649e86755f9576b54eca72435`
per the checkout), from `theory/proofs/lean/` with `export PATH="$HOME/.elan/bin:$PATH"`.

- `lake exe cache get` (`cache-get.log`): cloned the nine package sources, then "Decompressing 8716
  already-cached file(s) … No files to download … Completed successfully in 21702 ms!". **Download
  size 0 bytes**: the Mathlib olean cache was already in `~/.cache/mathlib` (448 MB). Total time
  89 s (mostly the git clones); `.lake` is 7.9 GB after decompression.
- Baseline `lake build` on e482549 (default target `Obelisk`): "Build completed successfully (8932
  jobs)", 266 s; then `lake build Obelisk.CellRules`: "Build completed successfully (8935 jobs)",
  270 s. `baseline-build-tail.log` keeps the tail of the default-target run only; the CellRules
  baseline line is from the session transcript. Warnings are pre-existing deprecations in
  Interior.lean and Cells.lean.
- `lake build Obelisk.WeekFacts` at aea14e6: "✔ [8936/8936] Built Obelisk.WeekFacts (49s) / Build
  completed successfully (8936 jobs).", 50 declarations. After the errata, at f8b4ef8 (`build.log`,
  sha256 `ea20df780040d7534e152821a020d39160613d459a3ec884352968ff0959fe2f`): "✔ [8936/8936] Built
  Obelisk.WeekFacts (40s) / Build completed successfully (8936 jobs)." No warning from
  WeekFacts.lean (all warnings in the log are pre-existing, in Cells.lean and Interior.lean).
- `lake env lean check/WeekFactsAxioms.lean` at f8b4ef8 (`week-facts-axioms-report.txt`, sha256
  `18adad91f3d3e7a3fd9ba6fba908ac0b8fc06486b1970362e0e623b468cf1deb`): 53 lines, every one
  "depends on axioms: [propext, Classical.choice, Quot.sound]"; the check file names exactly the 53
  theorems, lemmas and defs of the module. (At aea14e6: 50 lines, same axioms, sha256 a840f879…1581.)
- `grep -nE "sorry|admit|^axiom|sorryAx" Obelisk/WeekFacts.lean`: no output.

## What this does not establish

- It adopts nothing and selects no drawing rule; it encodes no Will decision. The candidate
  definitions (`sweep`, `lpair`, …) are proof-status encodings.
- It does not formalize the dynamics of #20 (W-030 is a declared synthetic law for test worlds).
- It does not state the reach volume formula (item 1), the converse of #17 F4 (item 2), or the
  tent's one-cell derivative (item 6).
- The fin is not covered anywhere (review F1/F2).

## How to check

```bash
cd theory/proofs/lean && export PATH="$HOME/.elan/bin:$PATH" && lake build Obelisk.WeekFacts && lake env lean check/WeekFactsAxioms.lean
```

or `sh theory/proofs/reproduce.sh`, whose last step is this module.

## Review

starscream, `review.md`: **pass with changes** (1 required, 6 advisory). Applied in f8b4ef8 and this
file: F1 (required; `mem_ray_of_starConvex` docstring and item 1 no longer credit recovery from
the reach or the union-is-max rule), F2 (`starConvex_drawn_shadowCl`, `starConvex_drawn_sectorCl`
added), F3 (`hc` disclosed in item 2), F4 (`iotaL_eq_iotaE` added; scope note), F5 (baseline log
sentence corrected), F7 (item 6 comment wording). F6 (register the module in `Obelisk.lean` or
the claim map at merge) is left to the lead. After the errata the build and the axiom report were
rerun (above); the reviewer has not rechecked the errata.

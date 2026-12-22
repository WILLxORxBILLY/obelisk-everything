# Decisions for Will: the nine Lean-proved items, reworded after TC-020

```text
run: 20261022-cell-integration
status: proposal for Will; nothing here is adopted
replaces: theory/DECISIONS-20261022.md (untracked, worktree repo-work-741609, written 2026-10-22 02:09,
  six hours before the 08:36 rulings; in content/expression vocabulary; asks for answers by number).
  That file should be withdrawn, not answered: an answer by number there could adopt text that
  TC-020 supersedes (items 3, 4, 6, 8 say "expression"; item 4's equal-heights clause presupposes
  A10; item 5 adopts a statement about a point that is no longer an occupant).
```

Nine register rows wait on a ruling. Each is a Lean-proved theorem not adopted into the general theory. The tenth item of the old file (CL-209, RULES E6) is unchanged by TC-020 and is not repeated here; see the old file's item 10 for its three options.

Reply by number, as on 2026-10-15. **approve** adopts the result under the plain wording shown; **revise: …** adopts it under your wording; **proof only** leaves it recorded as proved under its exact hypotheses and not adopted (W-015 already rules this for items 1 and 2); **reject** records that it is not part of the theory, with the proof staying in the project.

No answer selects an exterior drawing rule, decides any item TC-020 leaves open (D2, D4, D5, D6, D8, D11–D15), or makes the interior share a reading. The plain wordings are Claude's; where Lean and the wording differ, the Lean statement governs.

Notation: a cell has height *h* < 1 and departure *d* ≥ 0 (TC-020: the unit is the cell; every cell is below A's level). Its **relative departure** is ρ = *d* / (1 − *h*). *F*(ρ) is the interior share of a single cell at height 0 with departure ρ.

Dependency order (each Lean file builds on the one above it):

```
1 circle-segment ─▶ 2 lipschitz ─▶ 3 rel-departure ─┬▶ 4 rel-departure-recovery
                                  └▶ 7 aperture      ├▶ 5 boundary (non-occupant point)
                                                     ├▶ 6 arrangement
                                                     └▶ 8 diminishing-returns ─▶ 9 finite-sandwich
```

### 1. `circle-segment` — the share carved by one cell

**Plain wording:** For one cell at height *h* < 1 with departure *d* > 0, set *a* = (1 − *h*) / ((1 − *h*) + *d*). Its interior share is (arccos *a* − *a*·√(1 − *a*²)) / π. Since every cell has height below 1, this covers the whole cell domain.

- **Lean:** `interior_share_single` in `Obelisk/CircleSegment.lean`; restated on cells as `Cells.share_single_eq_F` in `Obelisk/Cells.lean`.
- **Now:** proof status recorded by W-015. Adoption unruled.

### 2. `lipschitz` — how fast the single share can change

**Plain wording:** *F* is zero at zero departure. On ρ ≥ 0, *F* changes by at most 4 / (3√3·π) ≈ 0.245 per unit change in ρ. No smaller constant works.

- **Lean:** `interior_share_lipschitz`, `interior_share_lipschitz_optimal`, `interior_share_zero` in `Obelisk/Lipschitz.lean`.
- **Now:** proof status recorded by W-015. Adoption unruled.

### 3. `rel-departure` — only relative departure matters for one cell

**Plain wording:** For one cell, in any direction, the interior share is *F*(*d* / (1 − *h*)). Height and departure affect the share only through relative departure.

- **Lean:** `interior_share_relDep` in `Obelisk/RelDeparture.lean`.
- **Note:** TC-019 rules that height dependence in the interior is intentional; this states its exact form. Under TC-020 a cell's height may change between moments, so the share of one cell changes along any move that changes ρ, and is constant along a ray from A (ρ fixed). The interior share is never a reading, and it cannot stand in for the L3 that W-021 requires.

### 4. `rel-departure-recovery` — the single share determines relative departure

**Plain wording:** *F* is strictly increasing for ρ ≥ 0. So two single cells with the same interior share have the same relative departure. This holds for single cells only, not for configurations (item 6).

- **Lean:** `strictMonoOn_F`, `injOn_F`, `relDeparture_eq_of_interior_share_eq` in `Obelisk/RelDepartureRecovery.lean`.
- **Reworded:** the old item's clause "at equal heights, they also have the same departure" (`departure_eq_of_height_eq_of_interior_share_eq`) stands as mathematics but presupposed content fixing height; under TC-020 equal heights at two moments is a coincidence, not a rule. Approve the first sentence; the equal-heights theorem stays in the project either way.

### 5. `boundary` — behaviour at A's level (a statement about a non-occupant)

**Plain wording:** *F* tends to ½ as relative departure grows without bound. Separately, the Lean theorem `interior_share_top` says that a point at height 1 off the axis carves exactly half the cone; **under TC-020 (W-020) such a point is not a cell of A's space**, so that theorem is mathematics about a non-occupant point and adopting it says nothing about any cell.

- **Lean:** `interior_share_top`, `F_tendsto_half`, `interior_share_boundary` in `Obelisk/Boundary.lean`.
- **Ask:** approve the limit statement only; record `interior_share_top` as proof only. Approving the old file's wording ("One expression at height 1 with positive departure carves exactly half the cone") would adopt a claim about an occupant that no longer exists.
- **Not claimed:** continuity through A.

### 6. `arrangement` — two single shares are not enough to give the joint share

**Plain wording:** The region carved by two cells is the union of the regions each carves alone. In the same direction, the joint share is the larger of the two single shares; in opposite directions the regions do not overlap and the joint share is the sum. No rule that takes only the two single shares can give the joint share: where the cells sit relative to each other matters.

- **Lean:** `interior_share_pair_same_dir`, `interior_share_pair_antipodal`, `no_joint_share_from_singleton_shares` in `Obelisk/Arrangement.lean`.
- **Note:** TC-020's azimuth-turn witness (`cell_turn_raises_irv`) is built on these two cases: a cell turning from the same to the opposite azimuth doubles the share with no appearance, cessation or tilt change.

### 7. `aperture` — slope 1 is the only self-dual round cone

**Plain wording:** Among round cones with slope *s* > 0, only slope 1 is self-dual under the ruled pairing. Rescaling the base radius by λ maps the slope-1 cone onto the slope-λ cone, and the single-cell share formula becomes *F*(*d* / (λ(1 − *h*))).

- **Lean:** `aperture_selfDual_iff`, `selfDual_cone_rescaled`, `interior_share_aperture` in `Obelisk/Aperture.lean`.
- **Not claimed:** self-duality under a rescaled pairing; the meaning of the 45° angles (still open).

### 8. `diminishing-returns` — adding cells has diminishing returns

**Plain wording:** For a set of cells: the interior share never decreases as cells are added, and the empty set has share 0; what one more cell adds is never negative, never grows as the set grows, is at most its own single share, at most ½, and at most *F* of its relative departure.

- **Lean:** `iotaE_mono`, `iotaE_submodular`, `iotaE_marginal_antitone`, `iotaE_marginal_le_single`, `iotaE_marginal_le_half`, `iotaE_marginal_le_relDep` in `Obelisk/DiminishingReturns.lean`; restated on cells as `Cells.iotaE_mono_at`, `Cells.iotaE_submodular_at`, `Cells.iotaE_marginal_le_relDep_at`.

### 9. `finite-sandwich` — bounds on the joint share of a finite set

**Plain wording:** For any finite set of cells, the joint share is at least the largest single share and at most the smaller of 1 and the sum of the single shares.

- **Lean:** `iotaE_finset_le_sum`, `iotaE_finset_sandwich`, `iotaE_finset_sandwich_nonempty` in `Obelisk/FiniteSandwich.lean`.
- **Now:** proof and registration only (#hermes 1562158594399543428).

---

### Not asked here

- **TiltDom, `Cells` and the witnesses of `Obelisk/Cells.lean`** are the TC-020 encoding, not adoptable results; they rest on Will's rulings and the build adopts nothing on their strength.
- **The drawing rule** (tracker #8) and the open questions D2, D4, D5, D8, D11–D15 (tracker #9).

### What this list rests on

- Lean statements checked against `theory/proofs/lean/Obelisk/`; no `sorry`, no added `axiom`. The build on this branch is recorded in `RESULTS.md` beside this file.
- Register ids and statuses as of this branch's registers after the TC-020 commit.

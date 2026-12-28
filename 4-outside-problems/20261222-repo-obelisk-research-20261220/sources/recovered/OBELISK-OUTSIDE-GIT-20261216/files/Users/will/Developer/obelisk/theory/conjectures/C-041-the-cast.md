# C-041 The cast: straight down and straight across

```text
id: C-041
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/CastGeometry.lean, Obelisk/RightAngleLaw.lean]
assumptions: [the unit right cone with A at height 1; a place is a point on or outside the cone; each place casts one arm straight down and one arm straight across in the half-plane of its direction]
```

Agent-written 2026-11-11 (Claude Code session `e13cf057`, tracker #160). `proved` means the statements below are Lean theorems under the stated assumptions. Nothing here is adopted.

## His words it formalizes (statements, not rulings)

- "so it's literally just that right angle and straight down and straight across setpoints must land on cone?" (ledger `dec-20261111-cylinder-talk-typed-messages-backfill`)
- "so no matter where the point is in expressionspace it always works out to where the arms to the setpoints are equal? only by imposing that right angle and two points must set to the A cone?" (ledger `dec-20261111-unrecorded-messages-backfill`)
- Ruled: "No cylinder. No need for it" (W-092). Nothing below uses a cylinder.

## Statement

Coordinates in the half-plane of a place's direction: r its distance from the axis, h its height; the surface is r = 1 − h; departure is d = r + h − 1.

1. **Landing.** For a place on or outside the cone, the arm straight down meets the surface if and only if r ≤ 1, at the single point (r, 1 − r); the arm straight across meets it if and only if 0 ≤ h ≤ 1, at the single point (1 − h, h). (`drop_meets_iff_of_onOrOutside`, `across_meets_iff_of_onOrOutside`, `drop_lands`, `across_lands`)
2. **Equal arms.** Each arm that lands has length exactly d, the place's departure; so when both land they are equal, and d ≤ h whenever the down arm lands. (`place_arms`, `across_length`, `departure_le_height_of_drop`)
3. **Only at 45°.** On a cone of any other slope the two arms differ: down = cot(a) × across. The arms are equal for every place off the surface exactly when the half-angle is 45°. (`down_eq_cot_mul_across`, `arms_equal_iff_angle`) *Corrected from the scratch statement: on the surface both arms are zero at any angle, so the claim needs the across arm to be longer than zero.*
4. **Which places light a point of the surface.** A surface point at radius ρ is lit by exactly the places in the same direction with r ≥ ρ and h ≥ 1 − ρ: a quarter-plane. Among places whose arms both land it is a rectangle of area ρ(1 − ρ), which is zero at A and at the rim. (`mem_strip_iff`, `receiving_rectangle_area`)
5. **Directions do not mix.** For places at or below the height of A, the strips of two places in different directions share no point of the surface, except possibly A itself, and then only if both places sit at the height of A; for cells (height below A) they are disjoint. (`strips_meet_only_at_apex`, `cell_strips_disjoint`)
6. **The bridge identity.** r² − (1 − h)² = d(d + 2(1 − h)): departure from the surface and separation from the axis determine each other at every height. (`bridge`)
7. **The narrowing toward A.** Surface per unit height over volume per unit height of the cone's slice at height h is 2√2 / (1 − h): the inside's ratio of surface to bulk grows without bound toward A. (`slice_ratio`)

In plain words: on a 45° cone, and only there, the two arms of a right-angle cast are always equal, and equal to the departure. That the cast itself follows from the cone is not proved; what is proved is that the two fit only at that angle.

## Why it matters for tests

Items 4 and 5 say which places can affect which part of the surface: only places in the same direction, and only those in a quarter-plane. That is a claim about where what a place sends can and cannot land; how much arrives, and so whether landing amounts to influence, depends on the medium (C-042). It is checkable wherever places and surface patches can both be located. Item 7 says the region feeding a patch near A is vanishingly small while that patch's share of surface per unit of interior is unboundedly large; any test of the surface conjecture (C-040) near A must allow for both.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/CastGeometry.lean`, outside the core build, 43 declarations, no gaps, only the three standard axioms; `check/CastGeometryAxioms.lean`. Results and corrections: `records/runs/20261111-formal-edition/CastGeometry-RESULTS.md`.
- Items 4 (which places light a point, and the area), 6 and 7 follow directly from the definitions; they are stated because the later records use them.
- Two scratch statements were corrected in the proving (items 3 and the square-root form of item 6, which is false for negative r and true for every real place).
- Not formalized: the reading in which a place casts along every direction inside its right angle; reflection at the surface as a mirror; what happens to a cast that misses the cone. His word on a cast that lands on nothing is that no rule is yet imposed.
- An older module, `RightAngleLaw.lean`, still states some results through a cylinder. None of those is used here.
- *Added 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* the modules `CastGeometry` and `RightAngleLaw` are in the build root since 2026-11-13, as ones the trunk (C-080) uses (tracker #211, workstream P4; `theory/proofs/lean/Obelisk.lean`), so "outside the core build" above is overtaken for them; being in the root adopts nothing. Nothing proved here changes.

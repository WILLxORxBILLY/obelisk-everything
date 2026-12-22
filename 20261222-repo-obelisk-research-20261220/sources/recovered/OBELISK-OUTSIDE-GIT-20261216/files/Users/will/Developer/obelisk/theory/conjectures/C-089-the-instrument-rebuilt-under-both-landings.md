# C-089 The instrument rebuilt under both landings: why the two-point threshold drifts, and where the spread thresholds settle

```text
id: C-089
status: open
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/Trunk.lean, Obelisk/ReplyConservation.lean]
assumptions: [the records' trunk (C-080, with C-079's shared-out reply), the storing-surface instrument: places (i, j) with weights a = tri(i,j)·mid(i)/n² counted all the way round the centre line, band areas mid(k)/n, store reading I_k = Σ_x a_x K_xk e_x / area_k, resting share σ_k = κI_k/(κI_k + λ), reply b_x = Σ_k K_xk σ_k A_k / feed_k, answer γb/(1 + b); the store law, the answer law and the shared-out reply are the records' encodings, not Will's choices; W-097 and W-098 (arrivals add, even split, stores per unit of surface, the count round the axis) are his accepted choices for that instrument; the three spread profiles (even in slant length, in surface area, in planar angle in one meridian slice) and the cell-average convention are free choices of the agents; uptake κ = 1 and loss λ = 0.75 where numbers are given]
```

Agent-written 2026-11-14 UTC by alpha-trion for the head session `b7231f99` (**tracker #221**), on Will's typed direction to make the breakthroughs the baseline (ledger `dec-20261114-b7231f99-msg-8360`), under his rule entered by W-105 (TC-044). **These are results about the instrument** (the storing-surface trunk of C-080), **not about two fields meeting at a boundary** (the approved text says this of the instrument's three results approved on 13 November, in the subsection "Proved results under stated encodings" since W-105; the source adds that a surface that stores is a picture Will has objected to as a picture of his theory, studied as the records' instrument). Source: `records/runs/20261114-foundations-onslaught/06_TRUNK_REBUILD_BOTH_LANDINGS.md` (session `22fdf85b`, filed under tracker #217), module `trunk_model.py`, script `trunk_rebuild_verify.py` (66 of 66 pass in `RUN-LOG.md`); a reviewer's blind rebuild agrees (the source's R0b). **Status `open`:** items 1, 2 and 6 are proved by hand in the source; the limits in items 3 to 5 are checked numerically only (the conjecture statuses have no "checked"). **No landing, profile or law is chosen; nothing is adopted.** Reviewed under the tracker by starscream (pass with changes, `records/runs/20261114-baseline-records/review.md`); the findings that touch this record are applied as dated corrections that keep the first wording visible.

## Where it comes from, and what it settles

**A picture first.** *Before*: under Two points the least gain that lights the instrument fell as the surface was cut finer (3.02, 2.98, 2.70, 2.50, 2.41 on 6 to 72 bands), and the reason was not stated. *After*: the band next to A is fed by a whole column of places but is very thin, so per unit of its surface it is landed on without limit as the cut is refined; a faint lit state can then live on that one band alone, ever more cheaply. Spread a place's sending over its stretch instead and nothing on the surface grows with the cut: the least gain settles. Where the lit state crests depends on the spread profile, which nothing fixes.

## Statement

c_k = feed_k/area_k is how thickly a level sending is counted per unit of surface on band k.

1. **The two-point bound (proved).** Under Two points the least gain g*(n) ≤ 2 + 4√(λ/(κn)) on every lattice: send q on the column of places whose across cell is band 0; it is a sub-solution once γ ≥ 2 + q + 2λ/(κ c₀ q), c₀ = n/2, and minimising over q gives the bound; a lit rest exists there by Knaster–Tarski. The bound is informative from 6 bands on at κ = 1, λ = 0.75. (R2; checks B3, B4, B4b)
2. **The bracket for any conserving landing (proved).** With rows of K summing to one and every band fed: 1 + 2√(λ/(κ max c)) ≤ g* ≤ 1 + 2√(λ/(κ min c)); the gains with a lit rest contain every gain above g*; every lit rest has largest sending at least λ/(κ max c (γ − 1)). Under Two points max c = n/2 grows without limit; under every spread profile c stays bounded. (R4, R18 item 4)
3. **Two points, numbers (checked).** g* = 3.02362, 2.97828, 2.70249, 2.49895, 2.40780, 2.35331 on 6, 12, 24, 48, 72, 96 bands; the bound gives 3.41421, 3.00000, 2.70711, 2.50000, 2.40825, 2.35355. That the limit is exactly 2 at these parameters is checked to 96 bands, not proved; in general the limit, if it exists, is at most min(2, 1 + 2√(2λ/κ)), and "heads for 2 at all parameters" is false (1.756 at loss 0.1). At the fold on 48 bands the store on the band next to A is 0.889, matching 1/(1 + √(λ/(κn))). (R1, R3, R7)
4. **The spread profiles settle (checked).** g* on 12, 24, 48, 96 bands, cell average: length-even 2.949365, 2.943289, 2.941723, 2.941325, limit 2.9412; area-even 2.992147, 2.984574, 2.982584, 2.982076, limit 2.9819; angle-even 2.927613, 2.921087, 2.919405, 2.918979, limit 2.9188 (each ±1·10⁻⁴, Richardson from 48 and 96 bands assuming second order, with the estimated order 1.93 to 1.98 as support, Aitken agreeing to 1·10⁻⁵; *Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 11):* this first said "Richardson at the estimated order 1.93 to 1.98"). The spread is across profiles, not across cuts. Another overlap convention changes the lattice values by up to 0.040 and the order, not the limits. That the least gains converge is not proved. (R5, R5b, R6)
5. **Where the lit state sits (checked).** At 1.5 g* on 48 bands the stores crest at 0.17 (length-even), 0.45 (area-even), 0.32 (angle-even) of the way down, largest store 0.822, 0.804, 0.817, within one band of where c(ρ) peaks; under length-even the stores are nearly level from A to a fifth of the way; under area-even the band next to A empties as the cut is refined. Per unit of surface a level sending is counted toward A as: Two points (1 + ρ²)/(4ρ), unbounded; length-even → 1; area-even → 0; angle-even → 2/π (closed forms proved, R9). (R8, R8b, R9, R10)
6. **The instrument's own round trip amplifies nothing (proved).** For every conserving landing the shared-out round trip Q = Kᵀ diag(a) K diag(1/feed) has column sums one and largest value 1; at silence the linear part is zero (a store at zero sends nothing back), so the lit state appears at a fold of finite size and no eigenvalue sets the threshold. (R18)

## Why it matters for tests

- Item 1 bounds the drift; together with the gathered state on the band next to A (item 3, checked) it traces the drift to how thickly that band is counted per unit of surface, which is unbounded at A in the continuum too (item 5: (1 + ρ²)/(4ρ) under Two points). The falling least gain is the lattice resolving that pile-up at A, not a defect of the grid. *Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 5):* this first said "Item 1 explains the drift as an artefact of the grid next to A under per-unit-of-surface counting with two landing points"; neither the source nor the proof says artefact, and item 1 proves only an upper bound. For comparison, the cone-wide two-point lit state ends near 3.013 (C-090's source, T5-0d).
- W-099 reads two ways here (the agents' readings, not his): nothing lands on the point A under every landing; "the landing fades to nothing approaching A" holds only for area-even. What "L1" denotes there is his and open.

## What failed (from the source)

- The pasted brief's second two-point sequence (2.86 on 12 bands, 2.53 on 48) is not reproduced.
- "Shadow locks onto one number, 2.92 to 3.06": one number per profile, 2.919 to 2.982; nothing near 3.06.
- "The lit state sits a third to halfway down": only for two of three profiles.
- "Under Shadow arrivals per unit of surface fall to zero toward A": only for area-even.
- The source's own first statements: that the least gain heads for 2 at all parameters; that settling is second order (a property of the convention); that lattice band feeds equal the continuum ones (they differ by exactly 1/(12n³) per band from the records' diagonal weight).
- Round-trip conjectures that hold only in the flat slice: no limiting largest value for Two points (false there: exactly ½), "a multiplier plus a rank-one part", every spread top pattern zero at A and peaking halfway.

## Proof status and limits

- Items 1, 2, 6 and the closed forms of item 5 are proved by hand in the source; the trunk's definitions are the Lean `Trunk` and `ReplyConservation`, which this record does not extend. Items 3 to 5's numbers and limits are checked only.
- **About the instrument only.** The store law, answer law and shared-out reply are encodings; which spread profile, if any, is nature's is to be derived, not picked (approved text section 2 since W-105; `records/runs/20261114-model-page/PAGE-DRAFT.md` section 3.1); none is chosen here. Nothing here is a result about two fields meeting at a boundary, and nothing gives a meaning to any item Will holds.

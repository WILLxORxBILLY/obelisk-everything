# C-042 The medium between a place and the surface

```text
id: C-042
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/MediumWalk.lean]
assumptions: [what a place casts travels in steps toward the surface on one of two headings, straight down or straight across; at each step it keeps its heading with chance 1 − a and switches with chance a; optionally a fraction is removed per step, the same for both headings]
```

Agent-written 2026-11-11 (Claude Code session `e13cf057`, tracker #160). `proved` means the statements below are Lean theorems under the stated assumptions. Which medium acts in the theory is open and Will's; this record develops one family and adopts nothing.

## Why a medium at all

The cast (C-041) says where what a place sends can land. It does not say how much arrives or how sharply. The surface ledger (C-040) shows the medium is what decides whether the system stays bounded. Two things a medium can do are kept apart here: **removing** (less arrives) and **smearing** (the same amount arrives, spread along the strip).

## Statement

For a place at departure d, with shares pD and pX sent on the down and across headings:

1. **Arrival.** Everything arrives after exactly d steps, and lands within the place's strip. The strip lies on the drawn cone only when r ≤ 1; for r > 1 the down cast point falls below the base. (`outside_before_arrival`, `landing_in_strip`, `landing_on_cone`, `down_point_below_base`) *Corrected: the scratch statement dropped the r ≤ 1 condition.*
2. **How much still lands at the two cast points.** Exactly (pD + pX)(1 − a)^(d−1): the sharp picture fades geometrically with distance, at a rate set by the switching chance alone. (`cast_point_share`, `cast_point_share_normalised`)
3. **Removal and smearing factor apart.** With removal the same on both headings, what arrives is e^(−γd) times the smearing law. So the total arriving falls as e^(−γd) and the share at the cast points as (1 − a)^(d−1): two different straight lines on a log plot, one for each effect. (`removal_factorises`)
4. **What smearing conserves and what it destroys.** The total amount is kept. The imbalance between the two headings decays as (1 − 2a)^(d−1). Each heading's total is conserved if and only if a = 0 or the split is even. For an amount on finitely many places, the sum of squares drops each step by exactly 2a(1 − a) Σ (down − across)². (`walk_mass`, `imbalance`, `downTot_conserved_iff`, `sq_step`)
5. **Smoothing never raises work.** For any convex cost φ with φ(0) = 0, a smearing step never increases Σ φ; in particular it never increases the total excess over a threshold. (`smoothing_never_raises`, `walk_convex_antitone`, `walk_barrier_work_antitone`)
6. **Removal can raise it.** The scratch claim that the same holds with removal for every rate is false: there is an explicit counterexample. What holds is Σ φ(after) ≤ q · Σ φ(before), with q the fraction kept; so the sum is guaranteed not to rise only when it starts non-negative. (`removal_can_raise_sum`, `walkRem_convex_step`)

In plain words: distance costs a place twice. Removal makes it fainter; smearing makes it blurrier. They are different, they multiply, and they leave different fingerprints.

## Why it matters for tests

Item 3 is a test that separates the two media without choosing between them in advance: across places at different departures, plot the log of the total arriving and the log of the share landing at the cast points. Removal alone gives a falling first line and a flat second; smearing alone gives a flat first and a falling second. Item 4 gives a second fingerprint: under smearing, the difference between the two headings dies at rate (1 − 2a) per step while the total does not move.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/MediumWalk.lean`, outside the core build, 81 declarations, no gaps, only the three standard axioms; `check/MediumWalkAxioms.lean`. Results and corrections: `records/runs/20261111-formal-edition/MediumWalk-RESULTS.md`.
- Not proved: the full closed form of where the walk lands (only the cast-point share is proved); the continuum limit (see C-043 for the wave form).
- The two-line fingerprint of item 3 separates removal from forward smearing only, the two media this record covers. A medium that loses nothing but can send some of what is sent back the way it came is not covered: there the total arriving can also fall with distance, so a falling total alone does not show removal. (Raised by the nested research session's sweep on the medium, 2026-11-11; not proved here.)
- Open and his: which medium acts (removal, smearing, both, or one that scatters back). Nothing proved forces the choice; item 3 is the cheapest test.
- *Added 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* the module `MediumWalk` is in the build root since 2026-11-13, as one the trunk (C-080) uses (tracker #211, workstream P4; `theory/proofs/lean/Obelisk.lean`), so "outside the core build" above is overtaken for it; being in the root adopts nothing. Nothing proved here changes.

## Known law

Items 2 and 3 are the split of total loss into absorption and scattering. Seismology has separated the two by distance since the 1980s, including back-scatter, which this record does not cover; that work was read through a later review, the original not opened. Items 4 and 5 are instances of majorization (Hardy, Littlewood and Pólya; Karamata); no attempt was made to open those originals, so the attribution is unconfirmed. Sources, and how much of each was read: `records/runs/20261111-defense-prior-art/PRIOR-ART.md`.

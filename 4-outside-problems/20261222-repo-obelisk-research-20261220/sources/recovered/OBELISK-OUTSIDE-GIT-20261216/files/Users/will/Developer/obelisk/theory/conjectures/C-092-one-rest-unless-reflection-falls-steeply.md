# C-092 One resting state unless reflection falls steeply: the one-rest condition, and the two routes to two states

```text
id: C-092
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/ReplyConservation.lean]
assumptions: [one stored quantity E ≥ 0 under a steady drive I > 0 with linear loss λ > 0, obeying the candidate store law dE/dt = (1 − R(E))I − λE (an agent's choice; "absorbs" read as everything not reflected); R continuous with values in [0, 1); for route (a), the records' amounts picture at one place and one band, sending e = γb/(1 + b) (C-049's answer law, not Will's), return b = R·e, store dE/dt = κ(1 − R)e − λE with the share sent back equal to the store, R = E; for route (b), a hand-chosen law for the inside's wave number; nothing about systems with more than one stored quantity]
```

Agent-written 2026-11-14 UTC by alpha-trion for the head session `b7231f99` (**tracker #221**), on Will's typed direction to make the breakthroughs the baseline (ledger `dec-20261114-b7231f99-msg-8360`), under his rule entered by W-105 (TC-044). Source: `records/runs/20261114-foundations-onslaught/02_COUPLED_CONE_INTERFACE.md`, Part A sections E5 and E6 (E6, E6a, E6a2, E6b) (session `22fdf85b`, filed under tracker #217), script `track2_verify.py` (checks E5-a to E5-f, E6-NEG, E6-a, E6-a2, E6-e, E6-e2, E6-g, E6-h, E6a-NEG, E6-b to E6-d). `proved` means items 1 to 4 are proved by hand in the source and checked by its script, except the sweeps of item 3, which are checked only; item 5 (route b) is checked only and marked so (*Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 6):* this first said items 1 to 4 are proved, sweeps included). **No law is chosen; nothing is adopted; what gives the theory memory is nature's, to be derived and tested.** Reviewed under the tracker by starscream (pass with changes, `records/runs/20261114-baseline-records/review.md`); the findings that touch this record are applied as dated corrections that keep the first wording visible.

## Where it comes from, and what it settles

**A picture first.** *Before*: a hope that a boundary which reflects more as the inside fills would throttle itself into a ceiling, and give two lasting states and a memory of the past. *After*: under a steady light, reflection that never falls as the inside builds gives exactly one resting state, reached from every start, with no cap needed; a brighter light still builds a larger inside, only more slowly. Two lasting states need something else: the outside answering what comes back to it, or an inside that becomes more open as it fills.

## Statement

1. **One rest (proved).** If R is non-decreasing, there is exactly one rest E*, every run tends to it monotonically, E* is strictly increasing in I, every run stays in [0, max(E₀, I/λ)], and E* → ∞ as I → ∞ for any continuous R < 1: a compression, not a ceiling. Under C-091's candidate closure with E ∝ φ0^p, E* grows like I^(2p/(2p+1)). (E5; E5-a to E5-f)
2. **The one-rest condition (proved).** Rests solve h(E) = λE/(1 − R(E)) = I. Two distinct rests at one drive need dR/dE < −(1 − R)/E at some point, or equality on a whole interval (R differentiable); the equality case is real (R = 1 − λE/I₀ gives an interval of rests). With R non-decreasing and a fixed drive, sweeping the drive up and down retraces one curve, up to the ramp lag. (E6; E6-NEG, E6-a, E6-a2)
3. **Route (a), the outside answers (proved).** In the records' amounts picture with one place and one band, a lit rest needs γ = 1/R + λR/(κ(1 − R)); the least gain is 1 + 2√(λ/κ) (1.4472135955 at λ/κ = 0.05). *Checked only* (the source's E6a marks the sweeps "(checked)"; *Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 6):* this first carried them under item 3's "proved"): from R(0) = 0 the up-sweep never lights; a loop closes only with a further background share (R_b = 0.25: silence lost at γ = 4, the lit branch at the fold 1.43). (E6a; E6-e, E6-g, E6-h)
4. **The factor of two (proved).** The approved one-band bound 1 + 2√(2λ/κ) is item 3's with κ replaced by κ/2, because the one place is a surface place counted as half a place while the store counts per unit of surface, so it hears 1/2 of the sending at every split (Lean `surf_hearing_one`, `dens_one_sharp`); not because of the even split. (E6a2; exact Fractions)
5. **Route (b), an inside that opens as it fills (checked only).** With a hand-chosen law k_in² = k_b² + (k_t² − k_b²)E^m/(1 + E^m), k_b = 0.02 < k_out = 1 < k_t = 1.3, m = 6, L = 0.8, λ = 1: two folds at drives 1.644 and 0.740, three rests between them, dR/dE = −1.86 at the middle one, sweeps jumping at 1.658 and 0.729. The ingredient is R falling with E. (E6b; E6-b to E6-d)

In plain words: one stored quantity under a steady drive has one resting state unless its reflection falls steeply as it fills; memory needs that, or the outside answering what comes back.

## Why it matters for tests

- It narrows where two lasting states can come from in this class of model, and C-094's scratch study shows the same pattern in a spatial model (reflecting more settled, reflecting less tipped).
- Other systems can have several stable states for other reasons; this says nothing about them.

## What failed (from the source)

- "Self-throttling saturation": one state and no cap, but a compression, not a ceiling (item 1).
- "Multistability and hysteresis from wave reflection alone": one state; two need a return loop or an inside that opens as it fills (items 2, 3, 5).
- The source's own guess that the factor of two against the approved bound comes from the even split: it comes from the half place (item 4).
- A first check of the variant asked for an agreement closer than the simulation gives; it failed and is kept on record in the source.
- E6f's least gain 10.047, from putting the wave's R into route (a), mixes two pictures and belongs to no model; it is a plain number only.

## Proof status and limits

- Items 1 to 4 proved by hand in the source, except item 3's sweeps (checked only); item 4 rests on the records' Lean. Item 5 checked only. Nothing new is in Lean.
- **Scope.** One stored quantity under a steady drive with linear loss, under an agent's store law. The source's Part B fixtures (a wave meeting a structure that grows from what it absorbs; a saturating answer giving two states in a narrow window) depend on freely chosen constants and are not stated here. No law is chosen, and nothing gives a meaning to any item Will holds.

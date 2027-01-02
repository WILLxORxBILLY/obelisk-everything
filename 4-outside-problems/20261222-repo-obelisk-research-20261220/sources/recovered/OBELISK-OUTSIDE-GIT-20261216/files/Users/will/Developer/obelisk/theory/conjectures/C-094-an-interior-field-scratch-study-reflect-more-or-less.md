# C-094 An interior field meeting the outside at the boundary, in a scratch model: reflecting more as the inside builds settles; reflecting less tips

```text
id: C-094
status: open
aliases: []
claim-map: []
lean: []
assumptions: [a scratch model built for one test (records/runs/20261114-interior-field-split/RESULTS.md states the setting of the findings; that folder's SPEC.md describes the first version, which fed 28% of what is absorbed into the inside), one flat slice counted round the centre line; outside, the records' trunk with a spread landing even in angle between a place's two arms, the shared-out reply of C-079 and the capped answer law of C-049 (loss 0.75, outside rate 1); inside, a field q ≥ 0 filling the cone that spreads like diffusion with reach ℓ (0.2 by default), leaks at rate λ = 0.75, crosses neither the centre line nor the base, and is fed at the surface by what the surface does not send back; at each band the share sent back compares the inside's level just behind the band, Q, with the outside place's level just in front, E: sharpening R = Q/(Q + E), softening R = E/(Q + E); n = 24 bands unless stated; a trace background of 1e−14 in onset runs; every one of these rules is an encoding made for the test, none is Will's or nature's]
```

Agent-written 2026-11-14 UTC by alpha-trion for the head session `b7231f99` (**tracker #221**), on Will's typed direction to make the breakthroughs the baseline (ledger `dec-20261114-b7231f99-msg-8360`), under his rule entered by W-105 (TC-044). Source: `records/runs/20261114-interior-field-split/RESULTS.md`, which alone states the main setting, and `SPEC.md`, which is the 28% version (*Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 11):* this first cited the two as equal sources of the model) (the scratch folder `f1/` of session `6594689d`, filed under tracker #217; its checking is a blind rebuild, a second checker and an adversary, described there). **Status `open`: every finding here is a numerical finding about one scratch model; nothing is proved.** It is not a test against the world and none of its rules is approved text. Nothing was rerun for this record. **No law of either field or of the boundary is chosen; nothing is adopted.** Reviewed under the tracker by starscream (pass with changes, `records/runs/20261114-baseline-records/review.md`); the findings that touch this record are applied as dated corrections that keep the first wording visible.

## Where it comes from, and what it settles

**A picture first.** The instruction Will pasted for the test (drafted by his Gemini advisor, whose reply it is character for character; `records/runs/20261114-interior-field-split/brief.md`; *Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 4):* this first called it "Will's instruction for the test"): an interior field inside the cone meeting the exterior at the boundary, the split into reflected and absorbed set by the contrast between the two at each band, with what is absorbed feeding the interior (his W-095: "whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is work that then changes the interior structure"), and both signs tried. *Sharpening*: building the inside raises the share sent back. *Softening*: building the inside lowers it. *After*, in this model: sharpening gives one resting state per gain, lit everywhere, reached from every start; softening tips band by band (where the inside stands high the boundary opens, takes in everything, sends nothing back and the outside there goes dark), its outcome can depend on the start, and with a fast outside it can flash or cycle. Nothing settles which sign is nature's.

## Statement

Six numerical findings about this one scratch model, none proved: building the inside so that the share sent back rises (sharpening) settles to one resting state per gain from every start; building it so that the share falls (softening) tips band by band, can depend on the start, and with a fast outside can flash or cycle.

*Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 11):* this section was first headed "Findings (numerical, about this model only)" with no opening sentence, so the claims list carried an empty statement for C-094; the six findings below are unchanged.

1. **Sharpening settles.** One resting state per gain, the same from every start tried, going up or down in gain, and with the outside 10 times slower up to 100 times faster; no swinging in any run. Least gain 1.56 to 1.57 on 24 and 48 bands, growing from nothing (outside total 0.003 at 1.57, 0.81 at 4). Share sent back 0.63 to 0.64 overall at every gain from 1.6 to 12. At gain 4: outside lit everywhere and nearly level (2.60 next to A, 2.19 at the rim), inside fullest next to A (about 7; not settled on the grid).
2. **Softening tips.** A lit resting state exists from about 1.8 to 1.9 (2.15, 1.94, 1.84 on 12, 24, 48 bands, still drifting); from an even trace background it stays dark up to 2.9, so between about 1.8 and 2.9 a dark and a lit resting state both exist. At gain 4 it is lit only from radius 0.67 to the rim, dark inside that; the dark patch shrinks as the gain rises and is gone by gain 12.
3. **With a fast outside, softening may not settle** (start lit, trace 1e−14, 24 bands): at 10 to 100 times faster it goes dark, or "flashes" (lights, fills, goes dark, drains, lights again; period 53, 34, 21 for traces 1e−14, 1e−8, 1e−4), or at 100 times faster "swings" in a steady cycle of period about 3 (0.14 to 0.69 at gain 6), seen on 24 and 48 bands and with a 4 times smaller time step; the adversary's cases give periods 3.65 and 3.57. With exact zero allowed it goes dark once and stays dark.
4. **What held in every set-up tried** (both feed strengths, reach 0.1 to 0.5, both meanings of the outside level, open base, ring stores): sharpening has exactly one resting state per gain, lit everywhere above its onset, reached from every start, with the inside fullest next to A; softening is the only one whose outcome ever depended on the start or on the relative speeds, and the only one that left part of the outside dark at rest.
5. **What did not hold:** which sign sends back more (softening 0.35 against sharpening 0.63 at gain 4 with everything fed in; 0.71 against 0.44 at 28% fed in); how level the outside is under sharpening; which sign lights first (it flips between 30% and 100% fed in); where softening's dim end sits when the outside level is taken as what arrives at the band.
6. **Sensitivity of the onsets** (24 bands, sharpening / softening "lit exists from / dark holds to"): everything fed in, reach 0.2: 1.56 / about 1.85 / 2.9; reach 0.1: 1.45 / 2.4 / 3.2; reach 0.5: 1.75 / 1.7 / 2.75; 30% fed in: 2.25 / 1.35; 3 times fed in: 1.3 / does not light up to 4; ring stores: 2.49 / 1.22.

## The choices this model makes that nobody owns

From the source's "What is whose": how the shadow spreads (evenly in angle), which sets aside the even split, the adding of the two arms (W-097, W-098) and the two points of W-100 for this run only; that the inside spreads like diffusion and leaks (Will's typed "diffusion being the countervailing force i guess?" is a question, not a ruling); the reach; the closed base; the two formulas for the split; what counts as the outside level at a band; the unit that lets an inside level be compared with an outside level. From the records, agent-written and unapproved: the shared-out reply (C-079), the capped answer law and its constants (C-049), the store rule used as a baseline (C-045, C-080). The cap on every place's answer means that nothing can run away under either sign by construction.

## Why it matters for tests

- It is the spatial counterpart of C-092: reflection that does not fall as the inside fills gave one state; reflection that falls gave start-dependence. That agreement is between two different models, not a derivation.
- Whether the cycling is real has to survive finer time steps and grids before it counts (`records/runs/20261114-model-page/PAGE-DRAFT.md`, section 3.5).

## What failed (from the source's "The author's errors found on the way")

1. The first runs fed only 28% of what the surface absorbs into the inside (caught by a checker; kept as a sensitivity row).
2. A "history-dependent dark patch" under softening was numerical underflow; with a trace background the up and down sweeps agree.
3. Several "goes dark for good" results were traps of exact zero or of the stop rule.
4. One mirror-state result came from a shell slip that dropped a start value.
5. The claim "every run settles, none swings" was false for softening with a fast outside.
- Blind rebuild (28% version): 47 of 50 numbers matched; the three misses were start-dependent softening thresholds, off by 0.02 to 0.045.

## Proof status and limits

- Nothing proved; nothing in Lean; nothing rerun for this record. Values next to A are not settled at 24 bands.
- **Scope.** One scratch model with the unowned choices above. It says nothing about which sign, which spread, which inside law or which boundary is nature's, and gives no meaning to any item Will holds.

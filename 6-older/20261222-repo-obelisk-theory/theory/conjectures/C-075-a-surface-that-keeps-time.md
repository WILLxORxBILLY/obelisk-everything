# C-075 A surface that keeps time: what recording arrival times would recover

```text
id: C-075
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/KeepsTime.lean, Obelisk/MediumWalk.lean, Obelisk/LandingKernel.lean, Obelisk/ConeSwitch.lean]
assumptions: [the lattice of places of C-057, one flat slice, n surface cells; the medium's walk of C-042, with a switching chance and shares started on the two headings; a surface that registers what arrives at each cell at each step, which is an encoding and not something the theory says; a surface place, which the walk does not cover, is taken to land whole on its own cell at the first step; one pattern over the places, cast once]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #189), eighth record of the sequence proposed under tracker #182 on Will's typed direction to promote the thought-experiment session's results (ledger `dec-20261112-promote-2am-results-to-formal-records`). `proved` means the statements below are Lean theorems under the stated assumptions. **Whether a patch of surface keeps time in any sense the theory has not said. This record states what it would buy.** Nothing is adopted. Independently reviewed at `586a9dc5` (pass with changes, findings 210 to 212 in `records/runs/20261111-formal-edition/review.md`); the corrections were rechecked and found closed at `2256d9d3`.

## Where it comes from

The statements, the route through polynomial multiplication and the exact-fraction checks at ten settings are the thought-experiment session's (its entry 2.1 and items A5 and A6 of its hand-off brief; branch at `05d82a34`, not merged). C-055 item 25 has the general form (readings over several moments decide whenever any number does); this is the instance for the cone, where the answer is: everything.

**A picture first.** The places at departure d are the stretches of surface d cells long. Under the walk, what such a place casts lands d steps later, spread over its own stretch in a way that depends on d, the switching chance and the split, and not on where the stretch is. So what arrives at step d is one fixed spread, slid along the surface and weighted by the amounts at the places of departure d. A fixed spread slid along a line never sends two different sets of weights to the same result. So the arrivals at step d give back the amount at every place of departure d, and all the steps together give back every place. The little squares that one summed landing cannot see (C-069) have their four corners at three different departures, and so arrive at three different steps.

## Statement

1. **Sliding a spread that is not zero loses nothing.** For a profile on finitely many offsets: the map taking weights on positions to the arrivals, each position's weight spread by the profile from that position on, is one-to-one if and only if the profile is not zero everywhere. (`slide_injective`, `slide_eq_zero`, `slide_injective_iff`)
2. **The spread of one departure.** Under the walk, what a place of departure d casts lands within its own stretch; the landing is one profile for each d; its total is the sum of the two started shares, at every switching chance; it is nowhere negative for a switching chance between zero and one and shares that are not negative; its two ends hold the across share and the down share, each times (1 − switching chance) to the power of the departure less one (C-042 item 2's factor); and it is not zero whenever the two shares do not add to zero. With no switching it is the sharp cast. (`kappa_support`, `coef_outside`, `kappa_sum`, `kappa_nonneg`, `kappa_ends`, `kappa_ne_zero`, `kappa_sharp`, `walk_sharp`)
3. **Arrivals by cell and step determine every place.** Whenever the two shares do not add to zero, at every switching chance: the arrivals at step s determine the amount at every place of departure s, and two patterns with the same arrivals at every cell and every step are equal. What is registered has dimension n(n + 1)/2, the number of places. If the two shares add to zero the surface places are lost and the map is not one-to-one. (`step_block`, `arrT_injective`, `eq_of_arrT`, `arrT_finrank`, `arrT_not_injective`)
4. **Summed over steps it is one landing, and registers n things.** The arrivals summed over all steps are the landing of C-069 for the medium whose shares are the slid spreads. With no switching that is sharp casting with the two shares, arrivals added. At every switching chance, with shares that do not add to zero, the summed arrivals register n things and lose n(n − 1)/2; the same count holds with C-057's weights when the shares add to one. (`sum_arrT`, `summed_sharp`, `summed_finrank`, `summed_area_finrank`)
5. **A turning square.** For sharp casting at an even split: a unit-square pattern's arrivals come, at each of its cells, from corners of opposite sign one step apart. If the pattern turns by an angle θ for each step of departure, the size of what one landing registers is exactly 2·|sin(θ/2)| when no corner of the square is a surface place, and √6·|sin(θ/2)| when one is (surface places counted whole). (`arrT_sq`, `phase_landing`, `turning_length`, `turnArr_norm`)

In plain words: under the medium's walk, when something arrives tells how far it came. A surface that kept the arrivals of each step apart would recover the whole pattern of expression over the places, at any switching chance, where a surface that only adds them up recovers one number per patch. And, for sharp casting at an even split, a unit-square pattern, which the summed landing cannot see while it holds still, is registered when it turns, with a size set by how fast: for a slow turn, the rate of turning itself.

## Why it matters for tests

- Items 3 and 4 put a number on what a clock at the surface would be worth: n(n + 1)/2 against n. Under this encoding, any claim to have reconstructed more than n independent quantities of the inside from summed arrivals needs either timing or a surface that tells the arms apart (C-069).
- Item 5 gives the size of the signal from what one landing cannot see: zero for a still pattern, 2·|sin(θ/2)| for one turning by θ per step. For small θ that is θ.
- Item 2's ends say how the sharp picture fades with switching: what still lands at the two cast points falls as (1 − switching chance) to the power of the departure less one (C-042 item 2), and yet item 3 holds at every switching chance: fading is not loss.

## Corrections this record makes

1. The thought-experiment session's "2·sin(θ/2)" needs an absolute value: at θ = 3π the length is 2 and the formula without it gives −2. Its check covered angles from zero to π, where the two agree.
2. For a square with a corner on the surface, the merged cell hears three corners, not two; the value √6·|sin(θ/2)| is as the session gave it.
3. The brief asked for item 3 at switching chances between zero and one with shares adding to more than zero. It holds at every real switching chance whenever the shares do not add to zero, and fails when they do.
4. The mapping (tracker #182) listed the count in item 4 as something the scripts find. It is proved at every switching chance; it rests on the convention that a surface place lands whole on its own cell.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/KeepsTime.lean`, outside the core build, 164 declarations by environment scan (161 in the axiom report; the other three are unnameable private auxiliaries of one definition; 61 named in the source), no gaps, only the three standard axioms (rebuilt by this session); `check/KeepsTimeAxioms.lean`. Results and build receipt: `records/runs/20261112-keeps-time/RESULTS.md`. Exact-fraction checks: the thought-experiment session's pinned `mix_check_output.txt` parts A and F in `records/runs/20261112-twoam-promotion/input/`.
- **A surface that records arrival times is an encoding.** Nothing in the approved text or any other record gives a patch a clock. This record does not say the surface keeps time.
- **A convention carries part of it.** The walk does not cover a place on the surface (departure zero). The module takes it to land whole on its own cell at the first step, as the session's script does. Item 3, in both its halves, and the count in item 4 depend on that.
- One pattern, cast once, with the switching chance and the shares known. Nothing here is about a pattern that keeps casting, or about recovering the switching chance.
- How faintly a far pattern arrives (the session's conditioning figures) is numerical and not stated.
- Item 3 is proved directly and is not derived from C-055 item 25.
- A flat slice. This is a statement about an encoding; it gives no meaning to any item Will is holding.
- *Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #211):* the theory's count is all the way round the centre line (W-098, TC-041), so this record, in one flat slice, is a worked example throughout, true as stated, not the theory's count; item 5's turning square is at an even split, the theory's split (the same row), in that example. Whether a patch keeps time stays open. Nothing proved here changes.

## Known law

That convolution with a sequence that is not zero is one-to-one on finitely supported sequences is the absence of zero divisors among polynomials. That a system's state can be read from its outputs over time when its output map is one-to-one over a window is the idea of observability; no source was opened for this record.

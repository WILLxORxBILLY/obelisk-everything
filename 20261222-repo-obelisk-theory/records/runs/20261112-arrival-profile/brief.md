# Brief: where on the surface the cast lands, and what that does to the surface (tracker #167)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. Under Will's typed directions to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`, `dec-20261112-keep-advancing-substantively`). Nothing here is adopted; no law is chosen.

## Question

The cast geometry (C-041) says which places light which point of the surface; the medium (C-042) says how a place's sending is spread over its strip between its two cast points; the store (C-045) says how a patch hardens under what arrives. Put together: how much arrives at each height of the surface, as a function of the medium, and what profile of hardness along the surface follows? This is a consequence of the cone's own shape that no record yet states.

## Picture

Work in one half-plane, coordinates r (distance from the axis) and h (height); the surface is r = 1 − h; a surface point is named by its radius ρ, from ρ = 0 at A to ρ = 1 at the rim. A place at departure d = r + h − 1 has its down cast point at radius r and its across cast point at radius 1 − h, a strip of the surface between them. Take the places whose arms both land (r ≤ 1, 0 ≤ h ≤ 1, outside the cone), and let every place send the same amount (an example, not a claim about expression).

## Statements to settle (prove, or disprove and correct). Exact small cases first; this session's own numerical check of statement 2 agreed to three decimals at ρ = 0.1, 0.3, 0.5.

1. **Sharp casting.** If each place's sending lands only at its two cast points, a share p on the down point and 1 − p on the across point, the amount arriving per unit radius at surface radius ρ is p·ρ + (1 − p)·(1 − ρ): a straight line in ρ, flat when the split is even. (The places whose down point is ρ are those with r = ρ and h from 1 − ρ to 1, a segment of length ρ; those whose across point is ρ have h = 1 − ρ and r from ρ to 1, length 1 − ρ.) State and prove the exact form, in a discrete lattice version if the continuous one is heavy; say which.
2. **Full smearing.** If each place's sending is spread evenly over its strip (per unit radius), the amount arriving per unit radius at ρ is the integral over the receiving rectangle of 1/d, which is −ρ·ln ρ − (1 − ρ)·ln(1 − ρ): the binary entropy function. It is zero at A and at the rim, greatest at mid-height, and symmetric under ρ ↦ 1 − ρ. Prove the closed form (the double integral of 1/(a + b) over a from 0 to 1 − ρ and b from 0 to ρ), and the properties: zero at both ends, strictly concave, maximal exactly at ρ = 1/2, value ln 2 there.
3. **So the medium shows in the profile.** Sharp casting gives a profile that does not vanish at A or at the rim (unless p is 0 or 1 at one end); full smearing gives one that vanishes at both. Prove the contrast as stated. If C-042's two-heading walk gives a tractable intermediate profile on a lattice (the share (1 − a)^(d−1) at the cast points and the rest inside the strip), state what can be proved; otherwise say not done.
4. **Totals agree.** In both cases the total arriving over the whole surface equals the total sent by those places (the area of the region, 1/2, times the amount per place): the profile only says where. Prove it (integral of the straight line with p arbitrary is 1/2; integral of the entropy function over [0, 1] is 1/2).
5. **What the surface does with it.** Under C-045 item 1's law, a patch under steady arrivals I rests at hardness κI/(κI + λ), increasing in I. So under full smearing with uniform sending, the resting hardness along the surface is zero at A and at the rim and greatest at mid-height; under sharp casting with an even split it is the same at every height. Prove the statements about the composed profile (monotone image of a concave symmetric profile: where it peaks, that it vanishes at the ends).
6. **Round the axis.** In three dimensions a ring of surface at radius ρ has circumference in proportion to ρ and places at distance r from the axis are more numerous in proportion to r. State what the per-unit-area arrival becomes under the two media if places are uniform in volume, and prove what is simple (the sharp down-cast keeps r = ρ, so its factor cancels; the across cast and the smeared case do not). If this is not within reach, say exactly what was and was not done.
7. Anything false in the picture above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/ArrivalProfile.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing existing modules only as needed (`CastGeometry`, `InteriorStore`) and changing none. Axiom report `theory/proofs/lean/check/ArrivalProfileAxioms.lean` in the form of `check/RecordSharpeningsAxioms.lean`.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.ArrivalProfile`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Two other agents are building other modules in the same folder at the same time: build only your own target; if a build fails on a file lock or a half-written file that is not yours, wait and retry.
- Do not edit any existing file. Commit nothing.
- Uniform sending is an example that isolates the geometry; it is not a claim about expression. Nothing is read as, or measures, activation. No meaning is proposed for any held item, and nothing here gives a meaning to the 45° angle, which the approved text leaves open.
- Priority if time is short: 2, 1, 4, 5, 3, then 6.

## Deliverable

`records/runs/20261112-arrival-profile/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt; what was not done. Cite tracker #167. End with one status line.

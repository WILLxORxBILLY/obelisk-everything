# C-054 Where the cast lands: the arrival profile along the surface, and what the medium does to it

```text
id: C-054
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/ArrivalProfile.lean, Obelisk/CastGeometry.lean, Obelisk/InteriorStore.lean, Obelisk/MediumWalk.lean]
assumptions: [the unit 45° cone and the cast of C-041; the places whose two arms both land, each sending the same amount (an example that isolates the geometry, not a claim about expression); two idealised media: sharp casting, in which a place's sending lands only at its two cast points, and even smearing, in which it is spread evenly along the place's strip of surface; for hardness, C-045 item 1's resting law; for the reading round the axis, places uniform in volume and arrival read per unit area of surface]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #167). `proved` means the statements below are Lean theorems under the stated assumptions. Uniform sending and the two media are examples chosen to show what the cone's shape alone does. No law is chosen, nothing is adopted, and nothing here gives a meaning to the 45° angle, which the approved text leaves open. Independently reviewed at `35b84ba5` (pass with changes, findings 82 to 88 in `records/runs/20261111-formal-edition/review.md`); the corrections were rechecked and found closed at `ac70eed9`, with one further note on the first test bullet applied after it. *Note 2026-11-13 (agent-written; head session `b7231f99`, tracker #211):* the recheck of that note found its wording still wrong in lattice terms (finding 258, which replaces 89); the reviewer's replacement wording for the bullet is applied below, not yet rechecked.

## What it is

The cast geometry (C-041) says which places light which point of the surface. The medium (C-042) says how a place's sending is spread between its two cast points. The store (C-045) says how a patch hardens under what arrives. No record had put the three together to ask the plainest question about the cone's own shape: if every place sends the same, how much arrives at each height of the surface?

**A picture first.** Cut the cone through its axis and look at one half. Name a point of the surface by its distance ρ from the axis: ρ = 0 is A, ρ = 1 is the rim. The places whose two arms both land fill a triangle beside the surface. A place far from the surface has its two cast points far apart, one nearer A and one nearer the rim, with a long strip of surface between them; a place close to the surface has a short strip.

## Statement

**In one half-plane, arrival per unit of ρ.**

1. **Sharp casting gives a straight line.** If a share p of each place's sending lands at its down cast point and 1 − p at its across cast point, what arrives at ρ is p·ρ + (1 − p)·(1 − ρ). With an even split it is the same at every height, A and the rim included. (`sharp_arrival`, `sharpDensity_even`, `law_iff_region`)
2. **Even smearing gives the entropy curve.** If each place's sending is spread evenly along its strip, what arrives at ρ is −ρ·ln ρ − (1 − ρ)·ln(1 − ρ). It is zero at A and at the rim, positive between, the same at ρ and 1 − ρ, strictly concave, and greatest exactly at mid-height, where it is ln 2. (`smearArrival_eq`, `smear_rect`, `smear_ends`, `smear_pos`, `smear_symm`, `smear_strictConcave`, `smear_max`, `smear_mid`)
3. **The medium moves the arrivals; it does not change their total.** Under both media the total arriving over the whole surface is 1/2, the area of the triangle of places. (`sharp_total`, `integral_sharpDensity`, `integral_binEntropy`, `integral_smearArrival`)
4. **So the medium shows at the two ends.** Sharp casting leaves nothing at A only if everything goes down (p = 1), and nothing at the rim only if everything goes across (p = 0). Even smearing leaves nothing at either. For C-042's two-heading walk on a lattice, what reaches the lattice site at A or at the rim is exactly computable, in raw amounts per site with each place sending one unit, and with any switching chance a above zero that amount stays below a fixed bound (the across share over a, or the down share over a) however many sites the lattice has; with no switching it grows in proportion to the number of sites. (`contrast`, `latticeArrival_A`, `latticeArrival_rim`, `latticeArrival_A_bounded`, `latticeArrival_rim_bounded`)
5. **The hardness the surface rests at.** Under C-045 item 1's law, with the uptake constant κ and the loss rate λ both positive, the resting hardness κI/(κI + λ) rises with arrivals I ≥ 0 and is concave in them. Under even smearing it is therefore zero at A and at the rim, positive between, symmetric, strictly concave, and strictly greatest at mid-height: a dome. Under sharp casting with an even split it is the same at every height; with more going down than across it rises strictly toward the rim. (`plainRest_strictMonoOn`, `plainRest_concaveOn`, `restSmear_ends`, `restSmear_pos`, `restSmear_symm`, `restSmear_strictConcave`, `restSmear_lt_mid`, `restSharp_even`, `restSharp_strictMono`)

**Round the axis, arrival per unit area of surface.**

6. **Arrivals no longer vanish at A.** With places uniform in volume, a ring of places at distance r from the axis holds more in proportion to r, and a ring of surface at ρ has area in proportion to ρ. For the down cast the two cancel: per unit area it is p·ρ/√2, rising from zero at A. For the across cast they do not: per unit area it grows without bound toward A whenever any share goes across. Even smearing has a closed form; per unit area it tends to 1/√2 at A, not to zero, and it is zero at the rim. The down and across casts each carry a total of 1/3. (`down_perArea`, `across_perArea_unbounded`, `smearArrival3_eq`, `smear3_perArea_at_A`, `smear3_at_rim`, `total3_down`, `total3_across`)

In plain words: counted in one flat slice, the cone's shape with an evenly smearing medium piles arrivals up at mid-height and starves both A and the rim, and the surface would rest hardest in the middle. That is a correct result of one way of counting. Counted round the axis, with places uniform in volume and arrivals per unit of surface, it changes: there is little surface near A and many places that cast across toward it. Under sharp casting with any share going across, arrival per unit of surface grows without bound toward A. Under even smearing it no longer vanishes at A but tends to a fixed positive value; where it is then greatest is computed numerically (near ρ ≈ 0.17), not proved. Which count applies depends on what a "unit of surface" and a "uniform" spread of places are taken to be, and the theory has not said.

## Why it matters for tests

- Items 1, 2 and 4 make the medium readable, in the flat-slice count, from where arrivals fall along one direction: measured against the average a surface site receives (everything sent divided by the number of sites), an amount at the very top and at the very rim that stays a fixed multiple of that average however finely the surface is divided is the mark of sharp casting with some share going each way (0 < p < 1). An amount there that becomes a vanishing multiple of the average does not single out even smearing: under C-042's own walk with any switching, what reaches the two end sites stays bounded while the average grows with the lattice (item 4). *(Wording of finding 258, `records/runs/20261111-formal-edition/review.md`, applied 2026-11-13, tracker #211; it replaces the wording of finding 89.)*
- Item 5 turns that into a statement about the surface: a hardness that is level along a direction, against one that is domed.
- Item 6 says that any such test must first declare how places are counted and how surface is measured. The same evenly smearing medium gives a dome that vanishes at A on one count and arrivals that do not vanish at A on the other.

## Corrections this record makes

1. The brief's picture, that even smearing starves A, holds in the flat-slice count and fails in the count round the axis (item 6).
2. Even smearing appears not to be a member of C-042's family of walks: computed numerically, and not proved, at a departure of four steps no single switching chance spreads a place's sending evenly. On that evidence the two idealised media here are two ends, and C-042's walk a third thing between them. Also numerical and not proved: the walk's fine-lattice profile is a tent, 2·min(ρ, 1 − ρ), not the entropy curve.
3. The condition 0 ≤ h ≤ 1 in the brief's description of the places is redundant.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/ArrivalProfile.lean`, outside the core build, 142 declarations, no gaps, only the three standard axioms (rebuilt by this session); `check/ArrivalProfileAxioms.lean`. Results, numerical checks and build receipt: `records/runs/20261112-arrival-profile/RESULTS.md`.
- Item 2's integral is an iterated integral over the receiving rectangle, not an integral against a product measure. Item 3's smeared total is proved by computing both sides.
- Not proved: the walk's profile away from the two ends, and its tent limit; the total arriving round the axis under smearing; the hardness profile round the axis as a composed theorem (item 6 gives the arrivals; that the resting hardness then does not vanish at A and does not peak at mid-height follows by item 5's monotone law and is argued, not stated in Lean). Numerically the smeared arrival per unit area peaks near ρ ≈ 0.17.
- Every place sends the same amount. Real expression is not uniform, and nothing here says how the profile changes when it is not.
- Places whose arms do not both land are left out. What becomes of a cast that lands on nothing is open and his.
- What the two ways of counting do to the loop's threshold is in C-057 (a flat slice: a threshold fixed by the geometry) and C-059 (round the axis: none as the surface is divided, when anything is cast across) (*added 2026-11-12*).
- No time: these are arrivals under steady sending, and resting hardness under steady arrivals. Nothing here joins this to the loop (C-044, C-052), in which places answer what comes back.
- *Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #211):* Will has since chosen the count (W-098, carried into the approved text by TC-041; in the words he accepted, "the surface counted all the way round the centre line"). So the theory's count is all the way round, and items 1 to 5, stated in one half-plane, are worked examples, true as stated, not the theory's count; item 5's first sentence, about C-045 item 1's law alone, holds whatever the count. Item 6 is on the theory's count, in this record's encoding of it (places uniform in volume, arrival per unit area of surface). With the even split (W-098, the session's reading that he accepted) (the same row), the even-split cases of items 1 and 5 are at the theory's split, still in the flat count. The plain-words sentence that the theory has not said which count applies is overtaken; what a unit of surface and a uniform spread of places are stays this record's encoding. Nothing proved here changes.
- *Added 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* the module `ArrivalProfile` is in the build root since 2026-11-13, as one the trunk (C-080) uses (tracker #211, workstream P4; `theory/proofs/lean/Obelisk.lean`), so "outside the core build" above is overtaken for it; being in the root adopts nothing. Nothing proved here changes.
- *Added 2026-11-13 (agent-written; an alpha-trion subagent of the head session `b7231f99`, tracker #212):* the even split is no longer only the session's reading: his pasted answer of 2026-11-13 (ledger `dec-20261113-answers-to-the-list-pasted`, a paste) accepts the head session's pick that "symmetric arms" means each place sends the same amount down each of its two arms (W-098's binding, dated note; TC-042). Where the note above says "the session's reading that he accepted", that reading is now his confirmed meaning. Nothing proved here changes.

## Known law

The curve in item 2 is the binary entropy function. The integral that produces it, of one over a sum across a rectangle, is elementary. A research session reports, from a title and from memory and without having opened the paper, that the same function arises in toric geometry as a potential built from distances to the sides of a shape; that is unverified and is not relied on here. No source was opened for this record.

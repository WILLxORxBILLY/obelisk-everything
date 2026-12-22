# C-008 Theorems the rulings already imply

```text
id: C-008
status: open
aliases: [E7]
claim-map: [e7a-gap-distance, e7c-room-hemisphere-slices, e7d-cone-dual-slope]
lean: [Obelisk/Consequences.lean]
assumptions: [listed per claim in program/proofs/claim-map.json]
```

Pointer record. It cites the original location and does not copy its text.

## Statement

Extension E7. See the source.

## Lean

Will's ruling W-012 (Hermes desktop session `20261015_033247_ed4ec5`, message 95, "3. approve revision") put E7a, E7c and E7d into the approved Lean project. They are theorems in `program/proofs/lean/Obelisk/Consequences.lean`, a file marked consequences. Claim-map ids: `e7a-gap-distance`, `e7c-room-hemisphere-slices`, `e7d-cone-dual-slope`. Each entry in `program/proofs/claim-map.json` lists its assumptions. E7b and E7e stay open until Lean proves them.

The research copy's set `hemisphere` is not carried, because it is not a definition of the approved project. E7c is stated with Mathlib's closed disc instead.

## Reading note, 2026-11-14 (agent-written)

Agent-written by alpha-trion for the head session `b7231f99`, tracker #235. Bookkeeping: this note adopts nothing,
retires nothing and rewords no approved words. The section "Statement" above and the row C-008 of `theory/CLAIMS.jsonl`,
approved by Will's per-claim word W-012 ("3. approve revision", a session ruling to revise), stay exactly as they are,
and the row stays approved. The Lean module the record rests on, `Obelisk/Consequences.lean`, is listed in
`theory/proofs/lean/ROOTS.json` as history in part, with what stands named there. A ruling ends this record only in
part, and its three parts read differently:

- **E7a** (claim-map `e7a-gap-distance`: the gap is the volume of the symmetric difference between the state space
  and the cone, and a change in the gap between two state spaces is at most the volume of their symmetric difference)
  rests on no ended picture. It stands as written.
- **E7d** (claim-map `e7d-cone-dual-slope`: only the round cone of slope 1, the 45° cone, is its own dual under the
  pairing measured from A) is stated through the angle test from A, which Will ended: "the angle test from A has no
  meaning. it does not belong in the theory." (W-091). For this one point his later word sets W-091 aside: "yes with
  the fourth 45° equivalence added too" (W-103). E7d stands as the fourth condition of item 5 of the approved
  text's proved results, and as nothing wider.
- **E7c** (claim-map `e7c-room-hemisphere-slices`: the slices and volume of the room between the cylinder and the
  cone) rests on the cylinder, which Will ended: "No cylinder. No need for it" (W-092). History: E7c's room is no
  longer part of the model; the result is kept as history and stays as mathematics.

Every Lean theorem of `Obelisk/Consequences.lean` stands as mathematics: compiled and axiom-checked, none retired or
deleted ("Listing means compiled and axiom-checked; it retires no theorem and deletes nothing", ROOTS.json). Whether
the record itself is moved to history is not settled here.

## Source

- Location: `oversight/research/obelisk/research-20261012/EXTENSIONS.md` section E7 (line 220).
- PROGRAM-DESIGN.md section 7.4: E1-E8 become `C-` records; E1 and E8 also wait on Will's Q1 and Q3.
- research-20261012/STATUS.md: other extensions remain proposals.
- Seeded under Will, #hermes [1560188249614319697](https://discord.com/channels/1544765860248555600/1544765940355567696/1560188249614319697).

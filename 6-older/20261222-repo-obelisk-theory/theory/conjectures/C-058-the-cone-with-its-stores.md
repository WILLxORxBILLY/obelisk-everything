# C-058 The cone with its stores: at an even split the whole cone is the memory example

```text
id: C-058
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/ConeWithStores.lean, Obelisk/ConeSwitch.lean, Obelisk/WholeSystem.lean, Obelisk/WholeSystemRuns.lean, Obelisk/RecordSharpenings.lean]
assumptions: [the lattice of C-057: one flat slice, n surface cells, places whose two arms both land, counted by area, sharp casting with a share p down and 1 − p across; beneath every patch the same hardening store of C-045 item 1's law; every place the same answer law, C-049's; a scale for what a store counts as arriving, which is a choice of the encoding; no drive]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #172). `proved` means the statements below are Lean theorems under the stated assumptions. A flat slice, sharp casting, and identical patches and places are examples that isolate what the cone's shape does. No law is chosen, nothing is adopted, and nothing here gives a meaning to the 45° angle. Independently reviewed at `f48619c7` (pass with changes, findings 116 to 120 in `records/runs/20261111-formal-edition/review.md`); the corrections were rechecked and found closed at `e7fe2dca`.

## What it joins

C-057 computes the loop's round trip for the cone's own geometry, with every patch sending back the same share. C-052 and C-056 let each patch's store set its share, for tables given in the abstract. C-049 and C-051 item 7 have the smallest case: one patch, one place, three resting states, and a fold. This record puts stores beneath the cone's own surface and finds the smallest case again inside the whole.

**A picture first.** Split each place's cast evenly between its two arms, and let every place send the same amount. Then every cell of the surface receives the same (C-054: the arrival line is flat). So every store comes to rest at the same level, every patch sends back the same share, and every place gets the same back. A level sending comes back level. Looked at on level states alone, the whole cone, with all its places and patches, behaves as one patch and one place. Tilt the split and this stops: arrivals lean along the surface, stores rest at different levels, and a level sending does not come back level.

## Statement

1. **The cone as a joined system.** With the cast's own tables, the system's return and its map on sendings agree, when every patch sends back the same share, with C-057's round trip, at every scale. The scale is how much a store counts as arriving for a given sending; with a uniform share it cancels, and once stores set the shares it does not. It enters the results below only through one effective constant, the store's uptake constant times the scale times the number of cells. (`returnAt_uniform`, `sendMap_uniform`)
2. **Level in, level out, at an even split.** For p = 1/2 a level sending is returned as a level sending, by an explicit function of one number. (`half_level`)
3. **The level resting states are the memory example's.** At an even split, a level sending u is a resting state of the whole cone exactly when u/2 is a resting state of the one-patch, one-place family with the effective uptake constant, the same loss rate, and half the gain. So: for gain up to 2, and above 2 but below the fold, the only level resting state is silence; at the fold there is exactly one more; above it exactly two more, in closed form. The fold is at gain 2 + 4·√(loss rate / effective uptake constant). (`level_fixed_iff`, `level_fixed_low`, `level_fixed_below`, `level_fixed_at`, `level_fixed_above`)
4. **The loudest resting state of the whole cone is level.** At an even split, C-052's greatest resting state is a level one: above the fold it is the upper level state; below the fold it is silence, and then silence is the only resting state of the whole cone at all, level or not. The quietest is always silence. So above the fold every resting state of the cone lies between silence and the upper level state, and the cone has more than one resting state. (`greatest_level`, `cone_greatest_above`, `cone_greatest_below`, `cone_only_silence_below`, `cone_least`, `cone_memory_above`)
5. **Away from an even split nothing level rests but silence.** For an uneven split, on a lattice of two or more cells, with a patch that hardens and sends back something under any positive arrival and an answer that strictly rises: a level non-zero sending is not returned level. For the memory family, silence is then the only level resting state. (`uneven_not_level`, `uneven_level_fixed_iff`)
6. **Level runs are the memory example's runs.** At an even split, with every place moving at the same rate and a step within C-056's bound: a level start stays level, and its run is exactly the run of the one-patch, one-place family with the effective constants. So a level start above the middle level state in both sending and store goes to the upper level state, and one below in both goes to silence. (`step_lift`, `run_lift`, `level_run_level`, `stepBound_fam`, `cone_upper_quarter`, `cone_lower_quarter`)

In plain words: with an even split, a cone whose surface hardens behaves, on patterns that are the same at every height, exactly as the memory example does: silent below a threshold gain; above it, two further level states, the upper of which is the loudest state the whole cone has. The threshold gain is the fold, 2 + 4·√(loss rate / effective uptake constant): above 2, the cone's own switch for a surface that sends everything back (C-057), by a term that grows as the stores lose faster and shrinks as they take up faster, so that 2 is its limit as uptake grows without bound. With an uneven split, on two or more cells, there is no resting state that is the same at every height, except silence.

## Why it matters for tests

- Item 4 gives a bound that can be computed without solving for the cone's states: at an even split no resting state, level or not, exceeds the upper level state of a two-number system.
- Items 3 and 5 separate the splits by something visible along one direction: a lit resting state that is level is possible only at an even split.
- Item 3's threshold has two parts: the 2 comes from the geometry; the rest from the stores' loss and their effective uptake. The second part also depends on the scale of arrivals, which this record leaves unfixed, so it cannot be compared with a record until that scale is declared.

## Corrections this record makes

1. The brief doubted that the loudest resting state need be level, on the ground that places are not all equivalent. It is level (item 4): an order-preserving map that takes level patterns to level patterns, with a level top, has a level greatest fixed point.
2. (Not a correction to the brief, which already asked for two or more cells; kept as a note.) Item 5 needs at least two cells; with one cell and one place everything is level.
3. The brief's derivation passed over the scale of arrivals. It is an encoding choice that this record does not make; with the scale equal to one over the number of cells, arrivals are C-054's arrival line and the number of cells drops out of the effective constant.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/ConeWithStores.lean`, outside the core build, 88 declarations, no gaps, only the three standard axioms (rebuilt by this session); `check/ConeWithStoresAxioms.lean`. Results, the exact small case and build receipt: `records/runs/20261112-cone-with-stores/RESULTS.md`.
- **Answered in C-068** (*added 2026-11-12*): the cone does have resting states that are not level (an explicit one on four cells, at a gain of 480/11), none at gain four or below, none on two cells, and each has a patch at or below the middle level and one at or above it. This record's own standing before that follows.
- **Not proved: whether the cone has resting states that are not level** above the fold. Item 4 bounds them; it does not exclude them. For two cells, C-061 item 7 (*added 2026-11-12*) proves that a resting state equal at the two corner places is level and that one that is not level has its three sendings strictly ordered along the slice; whether one exists is still not proved.
- **Not proved: where runs from starts that are not level go**, beyond what C-056 gives for any start (held between the run from silence and the run from the top). In continuous time C-066 (*added 2026-11-12*) proves more: with the same positive rate at every place, a start everywhere above the middle level state ends at the upper level state and one everywhere below ends silent; and below the fold every start ends silent, at any positive rates; starts above in some places and below in others are still not decided.
- A flat slice and sharp casting, as in C-057. Counted round the axis the round trip has no largest value as the surface is divided (C-059), and this record does not carry over; stores round the axis are in C-061 (*added 2026-11-12*).
- Identical patches and identical places. The memory family's answer law and the store law are C-049's and C-045's, each one member of a family.
- Which scale of arrivals is meant is not fixed. Nor is how a patch's reply is counted: this record takes it per unit of surface; shared out among the places that fed the patch, a level sending comes back level at every split, not only an even one (C-070 item 6, *added 2026-11-12*).
- Discrete steps, a small step, and equal place rates for item 6. The continuous-time form of item 6 is C-066 item 2 (*added 2026-11-12*).
- *Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #211):* the theory's count is all the way round the centre line (W-098, TC-041), so this record, in one flat slice, is a worked example throughout, true as stated, not the theory's count. At the theory's even split (the same row) items 2 to 4 and 6 are that split's case in the example; item 5 is an example of a split not taken. The theory's store responds to arrivals per unit of surface (the same row); in this flat-slice encoding that is the scale one over the number of cells (correction 3 above; C-068 item 3), and the results hold at every scale. Round the axis, the cone with stores is C-061 and C-066 item 6. The reply here is per unit of surface; which reply holds Will has not decided (C-070; it is being worked from the head's reading of his surface conjecture W-095 (C-079), which is not his formalization; tracker #211, workstream R), and nothing here states a reply as the theory's. Nothing proved here changes.
- *Added 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* the module `ConeWithStores` is in the build root since 2026-11-13, as one the trunk (C-080) uses (tracker #211, workstream P4; `theory/proofs/lean/Obelisk.lean`), so "outside the core build" above is overtaken for it; being in the root adopts nothing. Nothing proved here changes.

## Known law

That the greatest fixed point of an order-preserving map inherits a symmetry the map and the top respect is a standard consequence of the Knaster–Tarski construction. No source was opened for this record.

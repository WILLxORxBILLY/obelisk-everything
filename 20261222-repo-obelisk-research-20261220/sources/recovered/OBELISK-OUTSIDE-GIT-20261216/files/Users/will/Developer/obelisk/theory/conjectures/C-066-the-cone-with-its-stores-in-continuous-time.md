# C-066 The cone with its stores in continuous time: one run from every start, and which starts end lit or silent

```text
id: C-066
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/ConeFlow.lean, Obelisk/MemoryDivide.lean, Obelisk/WholeSystemExistence.lean, Obelisk/WholeSystemFlow.lean, Obelisk/ConeWithStores.lean, Obelisk/StoresRoundTheAxis.lean]
assumptions: [the cone's lattices with a hardening store beneath every patch: C-058's in a flat slice and C-061's round the axis (both ways of counting arrivals, with or without a neighbourhood of A left out); the memory family's store law and answer law, identical at every patch and place; continuous time, the relaxation law of C-060; starts in the box; for the results on level states, an even split in a flat slice and the same positive rate at every place]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #180). `proved` means the statements below are Lean theorems under the stated assumptions. The relaxation law, the store law, the answer law, the ways of counting and the scale are encoding choices, not laws of the theory. No law is chosen, nothing is adopted, and nothing here gives a meaning to A or to the 45° angle beyond the approved text. Independently reviewed at `ab4467fa` (pass with changes, findings 162 to 165 in `records/runs/20261111-formal-edition/review.md`); the corrections were rechecked and found closed at `dbad4780`, with one wording note (166) applied after it and found closed on recheck under tracker #211 (noted 2026-11-13, tracker #211).

## What it joins

The continuous-time results are stated for systems given in the abstract (C-060, C-063) and for one place and one patch (C-065). The cone's own lattice with stores had resting states (C-058, C-061) and level runs in discrete steps (C-058 item 6); C-058 said "Not proved: where runs from starts that are not level go" and C-061 "Resting states only". This record applies the continuous-time theorems to the cone itself.

**A picture first.** Take the flat-slice cone with an even split and a store beneath every cell, above the fold, every place moving at the same rate. Its level states are the memory example's: silence, a middle level state, an upper level state. Start the cone at any state, level or not, in which every place sends more than the middle level and every store holds more than the middle level. A level state just above the middle one lies beneath this start everywhere. The level run from it rises to the upper level state, and the cone's run can never fall below it. The run from the top of the box falls to the same upper level state, and the cone's run can never rise above that. So the cone is squeezed: it ends lit and level. In the same way a start that is everywhere below the middle level ends silent. Below the fold every start, whatever it is, ends silent.

## Statement

1. **The cone meets the hypotheses, so every start has exactly one run.** The flat-slice cone with stores, at any split, and the cone round the axis under either way of counting arrivals, with or without the cut-off, satisfy C-052's standing assumptions and C-060's slope bounds, for a positive gain. So by C-063, from every start in the box there is exactly one solution for all later time. (`coneFlowLip`, `axisFlowLip`, `cone_flow_existsUnique`, `axis_flow_existsUnique`)
2. **Level starts stay level and are the memory example's runs.** Flat slice, even split, the same rate at every place: the cone's solution from a level start is, at every time, the level state whose sending is twice the sending of the one-place, one-patch family's solution and whose store is the family's store, the family having the effective uptake constant of C-058, the same loss rate, half the gain and the same rate. So, for a gain of at least two and above the fold, and a positive rate, every level start ends at silence, the middle level state or the upper level state; each of the two lasting fates is open among level starts; and every continuous path of level starts from one that ends silent to one that ends lit passes one that ends at the middle level state. (`level_flow_eq`, `isFlow_lift`, `field_lift`, `endsAt_lift_iff`, `cone_level_fate`, `cone_level_lit_open`, `cone_level_silent_open`, `cone_level_path_meets_mid`)
3. **Starts that are not level.** Flat slice, even split, above the fold (gain at least two), the same positive rate at every place: a start in the box that is, at every place and every patch, at or above a level start that ends lit, ends at the upper level state; in particular every start strictly above the middle level state at every place and patch. A start at or below a level start that ends silent ends silent; in particular every start strictly below the middle level state everywhere. (`cone_above_lit`, `cone_below_silent`, `cone_upper_quarter_flow`, `cone_lower_quarter_flow`)
4. **Below the fold everything ends silent.** Flat slice, even split, gain at most two, or above two and below the fold: every solution from the box converges to silence, at any positive rates, equal or not. (`cone_below_fold_tendsto`, `cone_below_fold_endsAt`)
5. **For every start.** Flat slice, even split, above the fold: the run from the top of the box ends at the upper level state, and every state a run keeps returning near lies between silence and the upper level state. (`cone_top_endsAt`, `cone_limit_between`)
6. **Round the axis.** Under C-061's conditions for silence being the only resting state (item 4 for the density count, item 5 for the total count, item 6 with the cut-off), every solution from the box converges to silence. Under C-061 item 3's condition (density count), the run from the top of the box falls to a resting state that is not silence, and a run that starts at or above the column pattern of that item with its stores at their resting level for that pattern stays at or above it for ever. (`axis_no_lit_dens_endsAt`, `axis_no_lit_total_endsAt`, `axis_no_lit_cut_endsAt`, `axis_endsAt_silent_of_only`, `axis_lit_dens_top`, `axis_lit_dens_floor`)
7. **Uneven split, flat slice.** Existence and uniqueness hold; the run from the top never increases and converges to the loudest resting state; the run from silence stays silent. On two or more cells, with a split strictly between none and all and not even, a solution that stays level for all time sends nothing. (`cone_flow_from_top`, `cone_flow_from_silence`, `uneven_level_flow_silent`)

In plain words: for the cone with a hardening surface, moving by the relaxation law, every start has one future. In a flat slice with an even split, where every place moves at the same rate, a cone started everywhere above the middle level ends lit and level and one started everywhere below ends silent; and below the fold nothing stays lit from any start, whatever the rates, so long as every place moves. Round the axis, below the thresholds of C-061 nothing stays lit either. What is not decided is a start that is above the middle level in some places and below it in others.

## Why it matters for tests

- Item 3 is a statement about the whole cone that can be checked without knowing the run: if every place and every patch starts above the middle level, the cone must end at the upper level state, the same at every height.
- Item 4 is a global absence: below the fold no start, however loud, leaves anything lit. A record of a lasting lit state below the fold contradicts the encoding.
- Item 2 says what a level record should look like in time: exactly a run of the two-number memory example, with the constants of C-058.

## Corrections this record makes

1. C-058's limit "Not proved: where runs from starts that are not level go" is narrowed by items 3 to 5; C-061's "Resting states only" by item 6. Both are updated to point here.
2. The brief stated the floor of item 6 for a run at or above the column pattern in its sendings. That is false: started at the column pattern with every store empty, the corner place sends less than the pattern at some later time, because at the start nothing is sent back (`axis_colPat_empty_falls`). The stores must start at their resting level for the pattern.
3. The brief asked whether item 4 needs equal rates. It does not.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/ConeFlow.lean`, outside the core build, 64 declarations by environment scan (46 named, 18 generated by Lean), no gaps, only the three standard axioms (rebuilt by this session); `check/ConeFlowAxioms.lean`. Results and build receipt: `records/runs/20261112-cone-flow/RESULTS.md`. This session's numerical check before the brief: `records/runs/20261112-cone-flow/numerics/before_brief.log`.
- **Not proved: where mixed starts go**, that is, starts above the middle level state at some places or patches and below it at others; not even that they converge. In this session's numerical check (3 and 6 cells, three rates, eight such starts each) all ended at the upper level state; that is a check of a few cases, not a result.
- **Nothing at the fold itself.**
- Item 3 needs the same rate at every place; with unequal rates it is not proved. Item 4 does not.
- C-065 item 5 (the divide one point thick) is not carried over to level starts of the cone, nor the "silent first, lit last" statement along increasing paths of level starts.
- Round the axis, item 6's statements about a lit state are for the density count only; for the total count only the silent side is proved here.
- Whether the cone has resting states that are not level was open when this was written (C-058, C-061 item 7); C-068 (*added 2026-11-12*) shows that it has (an explicit one at a gain of 480/11; none at gain four or below; which gains above four have them is not proved), each with a patch at or below the middle level and one at or above it, so outside both of the basins of item 3. Item 5 bounds where any run can end; it does not exclude such states.
- Identical patches and places, sharp casting, the memory family's laws, as in C-058 and C-061. Continuous time only; nothing new in discrete steps.
- This is a statement about an encoding. It gives no meaning to any item Will is holding.
- *Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #211):* the theory's count is all the way round the centre line, and its store responds to arrivals per unit of surface (W-098, TC-041). So item 1's round-the-axis half and item 6 are on the theory's chosen branch, item 6's lit side being the density count, the theory's store; item 6's total-count statements are a worked example of a store not taken, and its statements with the cut-off depend on whether the surface runs right up to the top point, which is not decided. Items 2 to 5 and 7, in one flat slice, are worked examples, true as stated, not the theory's count: items 2 to 5 at the theory's even split (the same row), item 7 at a split not taken. The reply here is per unit of surface; which reply holds Will has not decided (C-070; it is being worked from the head's reading of his surface conjecture W-095 (C-079), which is not his formalization; tracker #211, workstream R), and nothing here states a reply as the theory's. Nothing proved here changes.
- *Added 2026-11-13 (agent-written; an alpha-trion subagent of the head session `b7231f99`, tracker #212):* his pasted answer of 2026-11-13 (W-099, TC-042) has the receiving surface run all the way up to A as a punctured cone, with no cutoff distance, A itself receiving nothing. So item 1's and item 6's statements with the cut-off are examples of a surface not taken, true as stated; their statements without it are on the theory's receiving surface in this record's encoding. Nothing proved here changes.

## Known law

The squeeze between a rising and a falling solution is the standard use of the comparison theorem for cooperative systems (C-060). No source was opened for this record.

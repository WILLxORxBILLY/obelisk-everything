# C-065 The memory example's divide: every run converges, and the line between the two fates

```text
id: C-065
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/MemoryDivide.lean, Obelisk/WholeSystemExistence.lean, Obelisk/WholeSystemFlow.lean, Obelisk/WholeSystemRuns.lean, Obelisk/CoupledMemory.lean]
assumptions: [one place and one hardening patch, C-049's memory family (the place answering γb/(1 + b), the patch's share equal to its store), gain at least one and above the fold, so that there are three resting states; continuous time, the relaxation law of C-060 with a positive rate for the place; starts in the box; for the last result, the worked example's constants (uptake one, loss three quarters, gain three)]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #179). `proved` means the statements below are Lean theorems under the stated assumptions. The relaxation law, the store law and the answer law are encoding choices, not laws of the theory. No law is chosen and nothing is adopted. Independently reviewed at `69bc1c2c` (pass with changes, findings 158 to 161 in `records/runs/20261111-formal-edition/review.md`); the corrections were rechecked and found closed at `f1259bdc`.

## What it settles

C-049, C-056, C-060 and C-063 prove that a start above the middle state in both the place's sending and the patch's store ends lit, and one below in both ends silent. All four leave the rest undecided: "the two mixed quarters", where the line dividing the two fates runs. This record says what happens there.

**A picture first.** Draw the store along one axis and the sending along the other, with the middle state at the centre of a cross. The upper-right quarter ends lit and the lower-left ends silent. Every other start also ends somewhere: at silence, at the lit state, or at the middle state itself. Raising the store or the sending can only help the lit fate, so the starts that end lit are everything above and to the right of some boundary, and those that end silent everything below and to the left. Walk from a start that ends silent to one that ends lit, along any unbroken path: somewhere on the way there is a start that ends at neither, and it ends at the middle state. For the worked example more is proved: if the path only ever goes up and to the right, there is exactly one such start. So, for the worked example, the starts that end at the middle state form a divide that is one point thick along every such path, and no one of them lies above and to the right of another. That they form a single unbroken line is not proved for any constants.

## Statement

A start "ends at" a state when the solution from it converges to that state; by C-063 there is exactly one solution from each start in the box.

1. **Every run converges.** For any one place and one patch satisfying C-052's standing assumptions and C-060's slope bounds, with a positive rate and a continuous answer, every solution starting in the box converges to a resting state. For the memory family above the fold, every start in the box ends at silence, at the middle state, or at the lit state. (`flow_converges`, `fam_converges`, `fam_fate`)
2. **The two fates are an upper and a lower set.** If a start in the box ends lit, so does every start in the box that is at or above it in both sending and store. If a start ends silent, so does every start at or below it in both. (`lit_upper`, `silent_lower`)
3. **Each fate is open.** Every start in the box that ends lit has a neighbourhood in the box all of whose starts end lit; likewise for silent. (`lit_open`, `silent_open`)
4. **Every path from silent to lit meets the divide.** On any continuous path of starts in the box from a start that ends silent to one that ends lit, there is a start strictly between that ends at the middle state. If the path never decreases in either coordinate, the starts that end silent come first and those that end lit last. (`path_meets_mid`, `path_pieces`)
5. **For the worked example the divide is one point thick.** For C-049's constants, at every positive rate: no two different starts in the box, one at or above the other in both coordinates, both end at the middle state. So on a continuous path that never decreases in either coordinate and never repeats a start, from a start that ends silent to one that ends lit, exactly one start ends at the middle state; every start before it ends silent and every start after it ends lit. (`c049_mid_not_twice`, `c049_path_exactly_once`, `c049_weighted_gap_rate`, `flow_ne_of_ne`)
6. **The same for C-049's own runs.** Every run of the worked example from a start with share between zero and one and sending between zero and three converges, to silence, to the middle state (2/5, 1/2), or to the lit state (2/3, 3/2); the upper-set, lower-set and openness statements hold for runs; and no two different ordered starts both end at the middle state. (`c049_run_converges`, `c049_run_lit_upper`, `c049_run_silent_lower`, `c049_run_lit_open`, `c049_run_silent_open`, `c049_run_mid_not_twice`, `c049_run_tendsto_iff`)

In plain words: in the memory example nothing wanders. Every start ends at one of the three resting states. The starts that end at the middle state form the divide between the two lasting outcomes; every unbroken way from the silent side to the lit side crosses it; and for the worked example, moving up and to the right crosses it exactly once. Which mixed starts fall on which side is not proved in general: computed, it depends on which of the place and the patch moves faster.

## Why it matters for tests

- Item 1 excludes a kind of record: under the encoding, from a start in the box, a single place with a single hardening patch cannot cycle or wander; a record that keeps oscillating contradicts it.
- Item 2 gives a test that needs no knowledge of the divide: if one start ends lit, every start with more of both must too. A pair of records that breaks this contradicts the encoding.
- Item 5 says the starts that end at the middle state are thin: along any increasing path only one of them. For the worked example, a run that ends at the middle state started at one of those starts.

## Corrections this record makes

1. C-049, C-056, C-060 and C-063 say the two mixed quarters are undecided. What is now proved: every mixed start ends at one of the three resting states, and the structure of items 2 to 5. Which side a given mixed start falls on is still not proved (see the limits). Those four records are updated to point here.
2. The brief asked for the path in item 4 to be increasing. Continuity is enough for a start ending at the middle state to exist; increasing is needed only for "silent first, lit last".
3. The brief asked for item 5 on paths strictly increasing in both coordinates. It holds for starts that are ordered and different, because two solutions from different starts never meet.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/MemoryDivide.lean`, outside the core build, 40 declarations by environment scan, no gaps, only the three standard axioms (rebuilt by this session); `check/MemoryDivideAxioms.lean`. Results, numerics and build receipt: `records/runs/20261112-memory-divide/RESULTS.md`.
- **Where the divide runs is not proved.** Computed (float checks of the encoding, `numerics/before_brief.log`, `numerics/rate_dependence.log`): it depends on the rate of the place against the patch. With a slow place the fate follows the sending (at rate 0.01, lit exactly when the sending starts above 1/2 on the grid tried); with a fast place it follows the store (at rate 100, lit exactly when the share starts above 2/5, with one exception at a large sending that disappears at faster rates). In one mixed quarter each start tried goes from silent to lit as the rate rises and never back; in the other, from lit to silent. None of this is a theorem.
- **Item 5 is for the worked example's constants only**, at every positive rate. For the general family it is not proved; it rests on an inequality checked by exact algebra near the worked example's middle state.
- Items 1 to 4 are for one place and one patch. For many places and patches, convergence of every run is not proved (C-060 and C-063 give it only for runs from starts the law pushes up or down, and when there is one resting state).
- Continuous time. The discrete-step statements of C-056 are not extended here.
- The path statements are proved for solutions of the whole; for C-049's runs the other statements are restated (item 6) and the path statements follow through `c049_run_tendsto_iff` but are not written separately.

## Known law

That every bounded solution of a cooperative system in two variables converges is a classical result (Hirsch); that the boundary between two basins of such a system contains no two ordered points is the standard description of the separatrix through a saddle. The proofs here are from first principles. No source was opened for this record.

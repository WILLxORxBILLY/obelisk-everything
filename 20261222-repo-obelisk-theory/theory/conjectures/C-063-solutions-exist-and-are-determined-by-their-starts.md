# C-063 Solutions of the whole system exist and are determined by their starts

```text
id: C-063
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/WholeSystemExistence.lean, Obelisk/WholeSystemFlow.lean, Obelisk/WholeSystemRuns.lean, Obelisk/WholeSystem.lean, Obelisk/CoupledMemory.lean]
assumptions: [the joined system of C-052 with its assumptions (patches harden; places' answers bounded and never decreasing); time continuous, the relaxation law of C-060; C-060's bound on how steeply each answer and each share can rise, on the ranges the box allows; starts in the box (sendings between zero and their bound, stores between zero and their top)]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #178). `proved` means the statements below are Lean theorems under the stated assumptions. The relaxation law is an encoding choice of C-049, C-052 and C-056, not a law of the theory. No law is chosen and nothing is adopted. Independently reviewed at `93c8cb58` (pass with changes, findings 147 to 151 in `records/runs/20261111-formal-edition/review.md`); the corrections were rechecked and found closed at `5c1fc6ce`, with one wording note (157) applied after it and found closed on recheck at `7d62e095` (noted 2026-11-13, tracker #211).

## What it removes

C-060 proves how the joined system moves in continuous time, for solutions that are given. Its first limit was that existence of solutions is not proved, and its results for the memory family and for C-049's own runs carried an explicit assumption that a solution exists from every start in the box. This record proves that assumption.

**A picture first.** Take any state of the cone inside the box. Inside the box every rate is bounded, and under C-060's slope bounds no rate changes faster than a fixed multiple of the change in the state. Such a law has, from each start, exactly one way forward. At the faces of the box the law points inward (a place that sends nothing has a rate of at least zero; a place at its bound has a rate of at most zero; the same for stores), so the way forward never leaves the box and goes on for ever. Before, the theory could say "if the cone started from silence has a future, that future climbs to the quietest resting state". Now the "if" is gone.

## Statement

A solution is as in C-060: a state of the whole as a function of time whose rate at every time t ≥ 0 is the law's.

1. **The law is tame on the box.** Under C-052's standing assumptions and C-060's slope bounds, the rates change by at most an explicit constant times the change of the state, for any two states of the box. (`field_lipschitzOnWith`, `field_dist_le`, `field_abs_le`)
2. **Existence for all time.** Under the same assumptions, from every start in the box there is a solution, defined at every later time. Nothing else is needed: rate constants need only be non-negative. (`flow_exists`, `tame_global`, `tame_sol_inBox`)
3. **Uniqueness.** Two solutions from the same start in the box agree at every later time. (`flow_unique`, `flow_existsUnique`)
4. **From silence up, from the top down, with nothing assumed about existence.** With positive rate constants and continuous answers: the solution from no sending and empty stores exists, never decreases, and converges to C-052's quietest resting state; the solution from the top of the box exists, never increases, and converges to the loudest. Every solution starting in the box lies between those two at every time; any state it keeps returning near lies between the quietest and loudest resting states; if those are one state, every solution in the box converges to it. (`exists_flow_from_bottom`, `exists_flow_from_top`, `flow_between_exists`, `flow_limit_between'`, `flow_tendsto_of_unique'`)
5. **The memory family, with nothing assumed about existence.** For one patch and one place with gain at least one and above the fold, and a positive rate: a solution starting in the box strictly above the middle state in both sending and store converges to the upper state, and one strictly below in both converges to silence. (`fam_flow_upper_quarter'`, `fam_flow_lower_quarter'`, `fam_hex`)
6. **C-049's runs exist, are unique, and go where C-060 said.** For C-049's worked example, at every non-negative rate, from every start with share between zero and one and sending between zero and three: a run in C-049's sense exists, keeps its share and sending in those ranges, and is the only run from that start. At every positive rate, a run that starts with share above 2/5 (and at most one) and sending above 1/2 (and at most three) tends to the lit state (2/3, 3/2), and one that starts with share at least zero and below 2/5 and sending at least zero and below 1/2 tends to silence. A run started with sending above three is not covered. (`c049_run_existsUnique`, `isRun_of_flow`, `c049_store_mem`, `c049_upper_quarter'`, `c049_lower_quarter'`, `c049_hex`)
7. **Starts that are close stay close, and a run can be restarted from any point on it.** Two solutions starting in the box are at most their starting distance times an exponential in time apart, with the constant of item 1. A solution started from the state another solution has reached is that solution, continued. (`flow_dist_le`, `flow_semigroup`)

In plain words: for a cone whose surface only hardens, moving by the relaxation law, with answers and shares that cannot rise arbitrarily steeply, every state in the box has one future, for all time. So C-060's statements are no longer about futures that happen to be supplied: from nothing the cone rises to its quietest resting state, from its fullest it falls to its loudest, and everything else stays between. For the worked memory example, every start with share between zero and one and sending between zero and three has exactly one run; a start above the divide in both the place and the patch ends lit and one below in both ends silent, and starts above in one and below in the other are undecided.

## Why it matters for tests

- Items 2 and 3 make the encoding a prediction machine in continuous time: a declared system and a declared start fix the whole run. Two records from the same start that differ contradict the encoding (under its slope bounds).
- Item 7 bounds how fast two runs from nearby starts can separate. Starts on either side of the memory example's divide do separate (C-049); this says how slowly at first.
- Item 6 closes a gap in C-049, which proved what runs do and not that there are any.

## Corrections this record makes

1. C-060's limit "Existence of solutions is not proved" and the existence assumption in its items 7 and 8 are superseded; C-060 is updated to point here.
2. C-049's limits say "Not proved: that runs exist (every theorem is about a given run)", and the Lean definition of a run in its module says the same. For starts with share between zero and one and sending between zero and three it now is proved (item 6). C-049's record gets a line pointing here; its module is not edited.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/WholeSystemExistence.lean`, outside the core build, 51 declarations by environment scan, no gaps, only the three standard axioms (rebuilt by this session); `check/WholeSystemExistenceAxioms.lean`. Results and build receipt: `records/runs/20261112-flow-existence/RESULTS.md`. The existence step uses the library's Picard–Lindelöf theorem on a version of the law made tame outside the box.
- **Starts in the box only.** Nothing is proved for starts outside it.
- **The slope bounds are needed for this proof.** Without the bound on answers, C-060 item 3 shows two solutions from one start, so uniqueness fails; whether existence survives without the bounds was not attempted (for continuous answers Peano's theorem would be the route; it is not used here).
- The constant in items 1 and 7 is crude; it is an upper bound on how fast runs can separate, not a rate.
- The rest of C-060's limits stand: the two mixed quarters of the memory family were undecided when this was written (their structure is now in C-065, *added 2026-11-12*); neither time is derived from the other; patches that soften are not covered; for many places and patches, which resting states hold what is near them is not proved.
- *Added 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* the module `WholeSystemExistence` is in the build root since 2026-11-13, as one the trunk (C-080) uses (tracker #211, workstream P4; `theory/proofs/lean/Obelisk.lean`), so "outside the core build" above is overtaken for it; being in the root adopts nothing. Nothing proved here changes.

## Known law

Existence and uniqueness for a law whose rates change at most in proportion to the change of state is the Picard–Lindelöf theorem; that a box whose faces the law points into is kept is Nagumo's condition, proved here directly. No source was opened for this record.

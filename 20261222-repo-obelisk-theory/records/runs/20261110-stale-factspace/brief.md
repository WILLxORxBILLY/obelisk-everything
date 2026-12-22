# Brief: stale factspace, smallest honest encoding (work item 4)

Agent-written 2026-11-10 by the Claude Code session `62d1a55c`, on Will's order of 2026-11-10: "Stale factspace, in the smallest honest encoding. Stop and ask me what a version of factspace determines for an outside cell before going further." No tracker issue.

## What is his and what is not

- His (turn 8, line 604): "definitely cell memory. my hypothesis is that the outside dynamics will not sort of update their orientation to new order (new facts) until they are excited or activated with respect to that structural factspace. i know i'm sloppily saying this, but some agientic cells on the outside cluster and move etc on the basis of stale factspace, and it is only through persuasion that they are activated to orient around an updated projection of order or factspace". Turn 7: new facts held as content of inner cells that "don't move but they update with new content". Turn 74 (2026-11-09): "also why is nothing happening in factspace?"
- Found this session: every time the Gemini agent quoted turn 8 back (lines 1819, 1846, 2968) the stale-factspace clause fell inside an ellipsis; that is how it dropped out of the 2026-11-09 law. The nearest thing in the record is agent-chosen: each cell reads the order delayed by ring distance (`Q_read`, UNIFIED §5.2; `CandidateLawFacts.newRead`), which makes staleness depend on distance, not persuasion.
- Agent's: versions as a sequence, a held version per cell, the rule that it changes only at a persuaded moment, and every theorem. ADDED candidate encoding; adopts nothing. Nothing of a cell's target, direction or pull is tied to its version: that is the question for him.

## Deliverable

`theory/proofs/lean/Obelisk/StaleFactspace.lean` and `check/StaleFactspaceAxioms.lean`, outside the build root; `RESULTS.md` and `review.md` here. Then stop and ask him.

Tracker: #115 (filed retroactively 2026-11-11; note agent-written, seal)

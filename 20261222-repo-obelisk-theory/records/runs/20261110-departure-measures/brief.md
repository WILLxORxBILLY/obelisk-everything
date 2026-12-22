# Brief: both measures of "relatively departed" (work item 5)

Agent-written 2026-11-10 by the Claude Code session `62d1a55c`, on Will's order of 2026-11-10 (ledger row `dec-20261110-implement-model-in-lean-new-session`). No tracker issue (see `../20261110-expressionspace/brief.md`).

## What is his and what is not

- His (`dec-20261110-gradients-cone-is-project`): "then it becomes a question of symmetry as to which region is relatively departed from the project".
- His, on the two candidate measures the head put to him (`dec-20261110-relative-departure-empirical`): "i think that's an empirical question: maybe one of those measurements explains one thing well and the other another thing well?" Neither measure is selected.
- Agent's: the two measures as written here, and every theorem. The measures are ADDED candidate encodings and adopt nothing.

## Question

For a cell inside the cylinder, take its departure relative to (a) the cone's radius at its height, `d/(1 − h)`, and (b) the room the cylinder allows at its height, `d/h`. Where do they agree, and how do they rank cells differently?

## Deliverable

`theory/proofs/lean/Obelisk/DepartureMeasures.lean` (outside the build root) and `theory/proofs/lean/check/DepartureMeasuresAxioms.lean`, building with `lake build Obelisk.DepartureMeasures`, no `sorry`, no `axiom`, standard axioms only. Results in `RESULTS.md` here; independent review in `review.md`.

## Owner and reviewer

alpha-trion (Opus 5.5) proves; starscream (Sonnet 5.5) reviews.

Tracker: #116 (filed retroactively 2026-11-11; note agent-written, seal)

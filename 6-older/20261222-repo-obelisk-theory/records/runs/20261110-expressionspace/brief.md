# Brief: expressionspace with the cylinder as its edge (work item 1)

Agent-written 2026-11-10 by the Claude Code session `62d1a55c`, on Will's order of 2026-11-10 (ledger row `dec-20261110-implement-model-in-lean-new-session`): "Your task: implement my model in Lean 4, on Obelisk's own objects, to the extent possible. The full brief is at research/proposals/standing-2026-11-10/NEXT-SESSION-BRIEF.md. Read it first and follow it exactly." No tracker issue: the tracker export stops at 2026-10-29 and work since is recorded in `research/history/`.

## What is his and what is not

- His, unruled (`dec-20261110-cylinder-idea-unruled`): "perhaps the excitement space is actually just a straight cylinder up from the bottom edges of the cone"; corrected to "expressionspace" (`dec-20261110-expressionspace-factspace-wording`): "whereas the cone interior is factspace, outside of it is expressionspace (or yes, the space where activation is observable)"; "expressionspace" names the region where cells sit, cells stay the one unit ("yeah that's right.", `dec-20261110-expressionspace-is-region-name`).
- Approved text: nothing is placed inside the cone (W-016); cells may sit on the surface; the cell domain is height < 1 (W-020). Earlier mentions of a cylinder do not bear on where cells may be: S45 ("the cylinder itself is a chosen cutoff") concerns the cylinder as a candidate normalization for the gap, and W-040's record lists the cylinder among drawings that are "not candidates". (Corrected after review finding 1; the first version of this brief cited S45 as if it supported the cell domain.)
- Agent's: the encoding below. It is an ADDED candidate encoding and adopts nothing. Whether the cylinder stands as the edge of expressionspace is his to say.

## Question

If expressionspace is bounded by the straight cylinder of radius 1 rising from the cone's bottom edge, what follows for cells and for the moves already catalogued in `Obelisk/MoveKinds.lean`?

## Deliverable

`theory/proofs/lean/Obelisk/Expressionspace.lean` (outside the build root) and `theory/proofs/lean/check/ExpressionspaceAxioms.lean`, building with `lake build Obelisk.Expressionspace`, no `sorry`, no `axiom`, standard axioms only. Results in `RESULTS.md` here; independent review in `review.md`.

## Inputs

`main` at `ce12dcf`; Lean 4.34.0 with the existing `.lake` cache; no downloads.

## Owner and reviewer

alpha-trion (Opus 5.5) proves; starscream (Sonnet 5.5) reviews whether each statement says what it claims.

Tracker: #112 (filed retroactively 2026-11-11; note agent-written, seal)

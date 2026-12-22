# Brief: the inward slide as a law on Cells (work item 2)

Agent-written 2026-11-10 by the Claude Code session `62d1a55c`, on Will's order of 2026-11-10 (ledger row `dec-20261110-implement-model-in-lean-new-session`). No tracker issue (see `../20261110-expressionspace/brief.md`).

## What is his and what is not

- His: "its all gradients all the time"; "there could be a case made for some latent gradient driving cells inward" (`dec-20261110-gradients-cone-is-project`, an idea, not a ruling). His answer "A." (`dec-20261110-move-question-answer-A`): a cell that only comes to fit A better slides straight in at the same height and direction. H1, his hypothesis in the approved text: "the surface is an asymptotic limit" (S50). S27: the governing dynamics are "the law that drives that change". W-050 ("The second"): the theory does not say how cells move.
- Agent's: the law below, its rate, its clock and every theorem. It is an ADDED candidate encoding and adopts nothing; whether anything here is put forward for "the law that drives that change" is his to say.
- Not chosen here: what a moment is (calendar time or moments of persuasive uptake; the 2026-11-09 law moved places only on moments that needed uptake, and nothing of his decides which clock a pull runs on). The approved text allows moments in order and nothing more (S46).

## Question

If each present cell slides straight in, at each moment, by a factor set by a rate in [0, 1], as an instance of `Core.Dynamics` on Obelisk's own `Cells`: does every cell stay a cell, does any departure reach zero in finitely many steps, and can the drawn volume rise under any of the three built drawings?

## Deliverable

`theory/proofs/lean/Obelisk/SlideLaw.lean` and `check/SlideLawAxioms.lean`, outside the build root; `RESULTS.md` and `review.md` here.

Tracker: #113 (filed retroactively 2026-11-11; note agent-written, seal)

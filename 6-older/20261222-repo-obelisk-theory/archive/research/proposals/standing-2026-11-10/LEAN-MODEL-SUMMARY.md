# Your model in Lean: what was proved, what was not, what waits on you

> **Overtaken 2026-11-11** (banner agent-written 2026-11-11 by the Claude Code session `62d1a55c` at the seal, tracker #132). This page describes the state of 2026-11-10 and is kept as written; it is no longer the current view. It was overtaken by Will's rulings W-089 to W-093 (`theory/APPROVALS.jsonl`: nothing-inside-the-cone withdrawn, a cell is a fixed place, the angle test from A out, no cylinder, a cell is one fixed spot like a pixel or voxel) and the change records TC-034 to TC-038 (`theory/changes/`), and by the Lean work since (25 modules now sit outside the build root). For where things stand now, read `records/runs/20261111-seal/HANDOFF.md`.

Agent-written 2026-11-10 by the Claude Code session `62d1a55c`, on your order of 2026-11-10 (ledger row `dec-20261110-implement-model-in-lean-new-session`). Nothing here is adopted. Nothing is committed. No theory text was changed.

**The standard used.** Each item is a Lean module on Obelisk's own `Place`, `Cells` and `Point`, outside the build root, with no `sorry` and no added axiom: every declaration depends on at most the three standard axioms, checked by this session after the last edit. Each had an independent review (Sonnet 5.5, the `starscream` reviewer) of whether every statement says what it claims; every review was "pass with changes", nothing blocking, and every finding was applied. Every definition is labelled as an added candidate encoding that adopts nothing. `make check` passes (101 tests, 241 tests, both verifiers). The provers were Opus 5.5. The drawing is a parameter throughout: results hold for the tent, the sector and the sweep alike, or say which.

| Item | Module | Declarations | Run folder |
|---|---|---|---|
| 1. The cylinder as the edge of expressionspace | `Expressionspace` | 65 | `records/runs/20261110-expressionspace/` |
| 2. The inward slide as a law on cells | `SlideLaw` | 78 | `records/runs/20261110-slide-law/` |
| 3. Persuadability as a gate on the slide | `GatedSlide` | 74 | `records/runs/20261110-gated-slide/` |
| 4. Stale factspace | `StaleFactspace` | 32 | `records/runs/20261110-stale-factspace/` |
| 5. Two measures of "relatively departed" | `DepartureMeasures` | 27 | `records/runs/20261110-departure-measures/` |
| Research: what a cell's version decides | `VersionCandidates` | 108 | `records/runs/20261110-factspace-version-research/` |

## What was proved

**1. Expressionspace with the cylinder as its edge.** Inside the wall a cell's distance from the surface is never more than its height; at the bottom a cell sits on the cone's edge. Sliding in, moving toward A and turning keep a cell inside. The old examples where dropping straight down raised the drawn volume used cells outside the wall: inside it, a drop never raises it under the tent or the sweep, and still can under the sector. Turning and rising can still raise it inside the wall under all three drawings.

**2. The slide as a law.** Every cell stays a cell and keeps its height and direction. While a cell's own rates stay below 1 its distance from the surface never reaches zero; if they also stay above some fixed amount it tends to zero. Never reached, but approached: that is your "asymptotic limit" read for one cell under this law. The drawn region only shrinks under all three drawings, so L3 is never negative, provided the cells are finitely many and none appears or leaves.

**3. The gate.** Persuadability stays between 0 and 1. A cell whose gate is shut after the persuadability update does not move, and neither does a cell with no uptake. Being shut is not lasting: a shut gate can reopen in one step; only a cell with resting gate zero and no excitation stays put for good.

**4. Stale factspace.** Factspace as a series of versions, each cell holding the one it last took up, changing only at a moment it is persuaded. A cell never persuaded keeps its version for ever; persuasion is needed but not enough; two cells can hold different versions at once; a cell's staleness only grows while it is not persuaded. As encoded it touches nothing a cell does: that link is the open question.

**5. The two measures.** Against the cone's width (d/(1−h)) and against the room the cylinder allows (d/h). For one cell they are equal at mid-height; above it the first is larger, below it the second. Whenever they rank two cells differently, the first calls the higher cell more departed and the second the lower one, and this can happen at any two heights.

**Research on item 4's question** (in `RESULTS.md` of its folder): "the version decides where the cell is pulled" has the most precedent in prior work and the most support among the five lenses, and "how hard it is pulled" the least. But Lean shows the first says nothing unless a version carries, for each cell, a point on the surface; with only the cone, it is the same as "nothing about motion". With such points, a stale cell can sit fully compatible at the wrong place, and staleness alone can make the drawn volume grow.

## What was not proved

- That the slide makes the whole gap approach zero (only each cell's distance does).
- Any strict fall of the drawn volume when other cells are present.
- Any influence of one cell on another: nothing here encodes "a cell that is very persuasive of other cells must itself be persuadeABLE".
- Which clock a moment is: the law runs on moments in order and does not choose between calendar time and moments of persuasive uptake.
- A cell standing on the wall under the sector; lone-cell drops under the sector; lone-cell rises under the tent and the sector.
- The gated, constraint and payoff readings of a version (Levin, Deacon, Hoffman).
- None of the six modules is in `theory/proofs/reproduce.sh` or the build root.

## What the transcript changed

In `TRANSCRIPT-FINDINGS.md` beside this page: the "18:08 rulings", the close-then-open reasoning and the "and" gate recorded as yours on 2026-11-09 were written by the Gemini agent and forwarded by you; Gemini's quotations of your turn-8 words dropped the stale-factspace clause; your "inside of the cone and indeed the surface" puts the surface with the project; your question on dormancy was never answered.

## Being researched and deliberated, not asked

Your words: "i dont know this is a research question so lets research it" and "I TOLD YOU I DO NOT HAVE ANSWERS YET WE NEED TO RESEARCH AND DELIBERATE". These stay with the work, not with you: what the version a cell holds decides for it (including whether a version names where each cell should end up, and whether the target belongs to the cell or to the agent moving it), and whether a persuaded cell may go back to an older version.

## What waits on you (practical and scope matters; nothing is asked while you are thinking)

3. Whether the cylinder is to stand as the edge of expressionspace, and whether the surface belongs to expressionspace or to the project.
4. Which clock the inward pull runs on.
5. Whether anything here is to be put forward as the candidate for "the law that drives that change".
6. Whether the six modules go into `reproduce.sh` or the build root, and whether to commit.
7. Whether the three pages that list the Gemini-written "rulings" as yours should be corrected.
8. The dormancy question the side session left you: a charge that builds while things are quiet, new people coming in, or past episodes making the next one easier.

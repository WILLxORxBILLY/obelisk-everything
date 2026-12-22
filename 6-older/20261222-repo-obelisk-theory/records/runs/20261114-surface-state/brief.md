# Brief: when the cone's surface summary is a state

**tracker #226.** Agent-written, 2026-11-14, by the worker session in worktree
`.claude/worktrees/obelisk-breakthrough-ff14e7` (branch `claude/obelisk-breakthrough-ff14e7`, cut
from `main` at `ee1019ab`), on Will's pasted mission "OBELISK — THE BREAKTHROUGH SESSION" of
2026-11-14 (a paste; its text is not his typed wording). This session is a worker, not the head. It
merges nothing to `main` and edits no theory text, no rule file, no claims list and no existing
Lean module.

Checked numbers show the arithmetic is right; they do not show that any model here is Will's
theory. Everything here is candidate mathematics about stated encodings. Nothing is adopted, no
law is chosen, and nothing gives a meaning to any word of his.

## The one question

The approved text says a state at a moment is what the next moment depends on: "given the state,
the earlier history adds nothing. This requires predictive sufficiency"
(`theory/CURRENT-POSITION.md` §2). The mission asks when a reduced description, got by a
reduction that cannot be undone, obeys a law of its own.

The records answer this only with sufficient conditions in special cases:

- record C-072 item 6: under the fold's conditions (surface places as half cells, one rate
  profile on both kinds of link) the added arrivals follow a one-line law; two failing cases on
  two cells; "It is not proved that no law of any form exists";
- the overnight run of 13/14 November (`records/runs/20261114-foundations-onslaught/` on branch
  `claude/head-b7231f99-20261113`, commit `ea386e4a`): with every place settling at one pace the
  arrivals and stores close (T5-1); with several paces one list per pace closes (T5-1e); "with
  all rates distinct no summary smaller than the full state was found; that is checked, not
  proved"; "every hidden pattern becomes visible within n ticks ... general n OPEN" (S8e);
- nothing round the axis.

Tracker #225 (a sibling worker session, `records/runs/20261114-stokes-fold-breakthrough/`) states
and formalises the generic criterion: a linear summary obeys a law of its own exactly when the
microscopic law carries the summary's kernel into itself. That criterion is established prior art
(lumpability of chains) and is used here, not repeated.

**This run's question is what lies beyond the criterion: exactly which laws keep the kernel.** For
the records' lattice of places and each way the surface can read it (Two points with any split,
the flat Shadow, each single reading, of which the fold of the outside study
`https://obelisk-fold-study.[omitted: account handle].chatgpt.site` is one), find all laws under which the
reading is a state; when it is not, the exact obstruction and the smallest addition that makes it
one; and what counting round the axis changes.

## Scope and boundaries

- Two classes of law, kept apart. (1) Neighbouring places exchange (the records' links, C-069,
  C-072). (2) Places answer only the surface (the records' trunk, C-080, is one such law).
- One flat slice for class (1) unless a statement says "round the axis". Class (2) does not
  depend on the count.
- No law of motion is chosen. Each theorem is of the form "this reading is a state under exactly
  these laws".
- No install, download or outside service except literature search in generic mathematical
  terms. Python is the repository's own virtual environment (numpy and scipy only), exact claims
  in rational arithmetic.
- No Lean module is added to the tree (tracker #221 and #222 are restructuring it).

## Inputs (read)

- `theory/CURRENT-POSITION.md` at `ee1019ab`; `theory/conjectures/C-068` to `C-085`.
- On `claude/head-b7231f99-20261113` at `c0ac4efc`: `records/runs/20261114-foundations-onslaught/`
  (`00_EXECUTIVE_BREAKTHROUGHS.md`, `01_DEC_HODGE_SHADOW_KERNEL.md`,
  `05_PREDICTIVE_SUFFICIENCY_DT.md`, `trunk_model.py`), `records/runs/20261114-model-page/`.
- Tracker #225's `brief.md` and `LEAN-BRIEF.md` (uncommitted in its working copy when read).
- The outside fold study (the page's own formulas; its fibres are the vertical columns of the
  cone, each column landing on one point of the hemisphere).

## Deliverables (this folder)

| File | What |
|---|---|
| `BREAKTHROUGH_RESULT.md` | the result, its assumptions, what is new, what it is worth, where it stops (this run's `RESULTS.md`) |
| `MATHEMATICAL_DERIVATION.md` | every statement with its proof, self-contained |
| `STATEMENTS.md` | the statements alone, as handed to the blind reviewer |
| `VERIFICATION/` | exact checkers with planted errors that must be caught |
| `FAILURE_BOUNDARIES.md` | what failed, counterexamples, hypotheses found necessary |
| `NEXT_DECISIVE_STEP.md` | the one obstacle that matters most next |
| `reviews/`, `review.md` | the blind refutation attempt, the prior-art pass, and what was done about each finding |

## Done when

Each statement has a written proof and an exact check that fails on a planted error; an
independent reviewer has tried to break the statements and the findings are acted on; what is
prior art, what the records already had and what is new are separated; the work is committed on
the branch. Merging to `main` is the head's, on Will's word.

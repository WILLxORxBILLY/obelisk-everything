# For tomorrow: one page

> **Overtaken 2026-11-11** (banner agent-written 2026-11-11 by the Claude Code session `62d1a55c` at the seal, tracker #132). This page describes the state of 2026-11-10 and is kept as written; it is no longer the current view. It was overtaken by Will's rulings W-089 to W-093 (`theory/APPROVALS.jsonl`: nothing-inside-the-cone withdrawn, a cell is a fixed place, the angle test from A out, no cylinder, a cell is one fixed spot like a pixel or voxel) and the change records TC-034 to TC-038 (`theory/changes/`), and by the Lean work since (25 modules now sit outside the build root). For where things stand now, read `records/runs/20261111-seal/HANDOFF.md`.

Agent-written overnight, 2026-11-10, by the Claude Code head session `346801cb`, on Will's words "Idk. Just keep going. Well try to make sense of it all tomorrow". Nothing here is adopted. Nothing is committed or pushed. No theory text was changed.

## Where things stand, in six sentences

1. The geometry that came out of the 11-09 work is real and is Obelisk's own: any two cells are apart, crossing or nested, decided by one number, with no law of motion needed.
2. The 11-09 candidate law is a ring model with the cone attached afterwards: your axiom plays no part in what a cell does next, cells never turn or appear, and its one geometric move pushes cells down and outward until they leave the space.
3. Its parts that hold up are the ones with memory in them: a gate that opens and closes, fatigue, a rest period, a clock that only ticks when something is taken up.
4. The loop direction it showed was put in by one term; with that term at zero there is none, and with it non-zero there is.
5. For a single cell, one number (its departure divided by its depth below the top point) fixes its tilt, its half-width and its interior share, with no drawing involved.
6. Two simple moves never raise the gap under any of the three built drawings, and the theory still has no sentence saying which move cells make.

## The picture

`five-moves.svg` beside this file. One cell in a vertical slice through the cone, with five simple moves and the 11-09 level motion drawn from computed coordinates.

## What each move does (proved in Lean on Obelisk's own cells)

"Gap" below means the drawn volume under the tent, the sector and the sweep. "With others" means any other cells held where they are.

| Move | Still a cell? | Departure | Distance from the top point | Tilt, half-width, interior share | Gap, with others | Gap, alone |
|---|---|---|---|---|---|---|
| 1. Slide in (same height, same direction) | always | shrinks by the factor | falls | all fall | never rises, all three drawings | strictly falls, all three |
| 2. Toward the top point (along the line from it) | always | shrinks by the factor | shrinks by the factor | all unchanged | never rises, all three | strictly falls, all three |
| 3. Straight down | only while the drop is no more than the departure | falls | rises | all fall | can rise under tent and sector; never rises under sweep | falls under sweep; not settled for tent and sector |
| 4. Turn round the axis | always | unchanged | unchanged | all unchanged | never rises when turning toward one other cell; strictly rises when turned half round away from a second cell that covered it | unchanged |
| 5. Rise, departure held | while below the top point's height | unchanged | falls | all rise | strictly rises beside a suitable neighbouring cell, all three | strictly rises under sweep; not settled for tent and sector |
| The 11-09 level motion | only until a computable threshold, then it is below the base | falls | rises | all fall | under the tent it depends on the cell: one case never rises, and any cell at distance 1 or more from the axis has a neighbouring cell beside which it strictly rises | not settled |

Moves 1 and 2 are the only ones that come out the same under every drawing. None is chosen here.

## What is solid, by standing

- **Proved on Obelisk's own points and cells, no law needed:** the three-way relation between cells, now including cells on the surface, and shown to be exactly a relation between the two wedges (disjoint, one inside the other, overlapping); the half-width, departure and separation relation; the table above.
- **Proved about the candidate law as coded:** persuadability, activity, fatigue and the rest counter stay in range along a whole run; a run exists and is unique for any start; an unpersuadable cell is cut out of the exchange term but still affects its neighbours (three-cell example) in the version of the law where persuadability is updated by the law itself, which is the version the Lean models; the reviewer ran the code and found that the other version, with persuadability fixed from outside and one flag off, does isolate such a cell; with symmetric data, flow round the ring is zero whenever the asymmetry term is zero (general), and is non-zero in one four-cell example at the code's default asymmetry (one example, not a general statement).
- **Proved and unfavourable to the candidate law:** the level motion drops the cell, moves it outward and farther from the top point, and takes it below the base after an exact, computable amount of motion; whether it shrinks the gap depends on the cell and its neighbours.
- **Conditional:** if the cone is read as a light cone (nobody has adopted that), its own order cannot carry a turn of a quarter or more round the axis. That order turns out to be something the library already had under another name.

## What is not solid

- Most of what the 11-09 dossier labelled "proved" is on paper or is the code agreeing with itself. The list is in `FOLD-IN.md` sections 4 to 6.
- Nothing has been tested on anything real by tonight's work.
- The 11-09 law as simulated has never been scored against a record.

## Two questions that are yours, when you want them

They will come one at a time, with the picture.

1. **What may a cell's move be?** The table shows what each simple move does. Which of them a cell makes, and what a change of height means, is not in the theory.
2. **Does L3 have to be the change in a drawn volume?** You asked tonight what purpose the tent serves. Your 10-12 wording for the gap is "the difference in volume between the state space and the axiomatic domain space", and the state space is the drawn region, so some drawing sits under L3 as long as that holds. The drawing-free quantities proved tonight are the candidates if you want another reading; the approved text currently says the interior share "is never a reading".

## Housekeeping waiting on your word

Listed in `WHERE-EVERYTHING-STANDS.md` section 8 and `COMMIT-GROUPS.md`. The short version: nothing is committed; five new Lean modules sit outside the build root; `5b95917` is unpushed; Deacon is still frozen.

## Where everything is

All in `research/proposals/standing-2026-11-10/` unless noted.

- `TOMORROW.md`: this page.
- `FOLD-IN.md`: the 11-09 work sorted into what sticks and what does not.
- `CONNECTIONS.md`: the theory's open place for a law, the candidate law and the Minneapolis placement, side by side.
- `WHERE-EVERYTHING-STANDS.md`: the full map.
- `COMMIT-GROUPS.md`: the uncommitted work in groups.
- `REGISTER-REPAIR.md`: the four register pointers fixed, and what was left.
- `readers/`: the five reader and review reports.
- `records/runs/20261110-fold-in/`: the run's brief, results and second review.
- `STATUS.md` (top of the repository): what I decided for you, each reversible.

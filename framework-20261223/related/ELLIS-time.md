**Saved by the framework session, Dec 28. Notes before reading:**
- Changed Dec 31 by `checks/ellis/computed/fix_time_71.pl` (read first; one remark from run 71, `related/ELLIS-moment.md`), run here on `1ded34d3…`; the result was `c2bdb9f6…`. Then `checks/ellis/computed/fix_time_72.pl` (read first; run 72) was run here on that; the page below is the result (`1a21d419…`), which matches.
- The report matches the sha256 the session gave (`1ded34d3…`). It was written at Billy's "Force the time step", and corrected the same day after the framework session's attack, by `checks/ellis/computed/fix_time.pl` (read first; text substitutions only) run here from the first version (`1a4e88b6…`); the result matches. It builds on the thirteenth run, `related/ELLIS-meet.md`.
- Lean: `checks/EllisTimeStep.lean` (the session's `Step.lean`, renamed because `checks/EllisStep.lean` is the tenth run's; Mathlib v4.15.0) and `checks/EllisMoments.lean` (core, 13 s). Both match the session's sha256 and compile (exit 0, no `sorry`, standard axioms only). `EllisTimeStep.lean` takes two facts about a cell from the thirteenth run's `Meet.loop` as fields of its `Cell`.
- `.obl`: `checks/ellis/obl/fourteenth/` holds N1 and its generator. `gen.sh` (read before running, text only) rewrites N1 byte for byte. `obelisk-lang run` decides all 29 judgments, and a planted false judgment is rejected (exit 2). It ran on the stand-in core.
- Limits, as the report states them and as the framework session's attack found: "each set is one meaning" holds in the frame of the twelve items, not in the frame of all 36; the order of section 5 is the order by depth that the start fixes (CHAIN step 90), not an order of events; `one_edge_per_step` shows each way to a corner also uses the edge opposite, so it does not by itself bear a fastest speed. Whether any of it enters the chain is Billy's decision.
- Then `checks/ellis/computed/fix_time_73.pl` (read first; run 73) was run here on `1a21d419…`; the page below is the result (`5363ee6c…`), which matches.

# Is it a step of time?

Agent-written, Dec 28, 2026. Fourteenth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. **Corrected the same day** after the framework session's review: the frame of point 4, the source for the order in section 5, and the hint in section 7.

The question left by `ELLIS-meet.md`: in every cell, opposite edges are other to each other. Fired, they make an item, and the turn by it takes all four places to four new ones. Is that a step of time? Does it have an order, and does it come back?

A **cell** is one tetrahedron: four places, and one charged edge for each pair of them. A **wall** is a triangle that two cells share.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **It is a step, and it is forced.** It happens in every cell, nothing new is supplied, and the next four places are the same whichever pair of edges fires.
2. **The next space is made of the same six edges.** A place now is the three edges *round a face*. A place next is the three edges that *meet at a corner*.
3. **By itself it is not time.** The same step leads back at once, and no comparison tells before from after.
4. **It is the step of one bare pair.** Among the twelve items that the six edges make, a whole space is one meaning, and it behaves as x, j and y do.
5. **The direction is in the record.** Items are kept, so the record only grows. Which space comes first is told by the start, and by nothing else.

---

## 1. The step

Let two opposite edges fire. They make the item z.

- **z is other to all four places.** [Lean, every frame: `sees_all_places`]
- **The turn by z keeps the six edges.** It exchanges the two that fired and leaves the other four. [Lean, every frame: `same_six_edges`; .obl: N1]
- **It takes the places to the corners.** [Lean, every frame: `next_place_is_a_corner`; .obl: N1]
- **It does not matter which of the three pairs fires.** The same four corners come out. [Lean, every frame: `whichever_pair`; .obl: N1]
- **The law is kept.** In the new cell, each loop is again the place opposite. [Lean, every frame: `law_is_kept`]
- **The old places are the corners of the new cell.** [Lean: `the_step`]

*Physics reading.* [Mine] Physicists who put fields on a lattice call what goes round a face magnetic, and what leaves a corner electric. The step exchanges the two. This is a resemblance only.

## 2. Why it is not time by itself

- **It goes back at once.** The same step again gives the old space. [Lean, every frame: `back_at_once`; .obl: N1]
- **No comparison changes.** [Lean, every frame: `no_comparison_changes`] So nothing inside a cell can tell it from the next one. Step 60 says the same of every firing: "no query tells the fired world from the frozen one".

## 3. It is the bare pair again

The six edges hold three sets of four items:

| Set | What it is |
|---|---|
| Faces | the three edges round a face: the places now |
| Corners | the three edges that meet at a corner: the places next |
| Across | the two edges of an opposite pair (three items), and all six edges together (one item) |

- **Two items of one set are silent to each other. Two items of different sets are other.** [Lean: `three_sets`]
- **So among these twelve, each set is one meaning** (F7). There are three rows and no more. [Lean: `three_meanings`; .obl: N1]
- **The turn by any item of one set exchanges the other two sets.** [Lean: `like_the_bare_pair`]

That is the bare pair with its three charges, one level up. The reason is simple. The three pairs of opposite edges *are* three bare pairs, silent to each other. A place takes one edge from each of them. When one pair takes its step, every place changes. [Mine, from `same_six_edges` and `edges_alone`]

This is about the frame of these twelve. Among all 36 items, the four places of one space have different rows, because the edges tell them apart. But the step is the same step in either frame, so there is no new kind of step here.

## 4. Does it come back later, if walls come between?

Go through a wall, then make the step, and repeat. The places are faces, then across, then corners, and then faces again. **After three rounds every one of the ten items is back.** [Lean: `wall_and_step`, all 4 walls and 3 pairs; every frame: `three_rounds`; .obl: N1]

Make the step first and then the wall, and the three sets come in the other order. [Lean: `wall_and_step`] Nothing prefers one way. So this is a clock face with three marks, and its hand can go round both ways.

## 5. Where the direction is

In the bare register a firing adds an item and removes none (step 83). So nothing "moves". The old places stay, and the new ones come beside them. Let every pair that is other fire, round by round, from the ten items of one cell:

| Round | Meanings in all | New |
|---|---|---|
| 0 | 10 | the cell: four faces, six edges |
| 1 | 25 | the edges behind the four walls, and the three across items |
| 2 | 35 | **the four corners**, and the last edges |
| 3 | 36 | the sum of all six edges |
| 4 | 36 | nothing: every charged meaning is there |

[Lean: `rounds`]

- **This has an order.** A round here is a depth of making. The start fixes what is there at each depth, and no schedule has to be supplied (step 90). The corners come after the faces, and a later round holds all of the earlier ones.
- **The start gives it.** Begin with the corners as places, and the same table runs in the mirror: the faces come in round 2. [Lean: `mirror_start`] The six edges alone make neither. [Lean: `edges_alone`]
- **After round 3 no meaning is new.** Only the record goes on. [Mine, from step 83]

**So time, here, is the growth of the record. The step tells what comes next, but not that it is later.** This uses only the two items that step 63 says the bare register is given: the start, and that a step has happened.

## 6. Beside Ellis

- **Agrees.** Ellis takes the direction of time to be the order of inclusion: a later universe contains the earlier one. (Ellis and Drossel, arXiv:1911.04772, §3.1, as read in `ELLIS.md`) Section 5 has just that order.
- **Agrees.** `ELLIS.md` found that no higher level has an arrow if the law below it can be undone. Section 2 is a case of it.
- **Fails.** For Ellis the future is open, because it is not decided yet. Here the start decides everything. (Run 71, `MOMENT.md`: in the added law of lengths that is not so. There each new place brings two numbers that the past does not settle. Runs 72 and 73, `SETTLE.md` and `SHORTS.md`: a rule must settle them, and then the past settles all here too.)
- **Fails.** For Ellis the present is a surface with a proper time. Here a round is a depth of making, not a length of time.

## 7. What is supplied

Nothing new for the step. The list is the one of `ELLIS-three.md`. Added only if one asks for more:

1. *That the old places go away* when the new ones come: this needs a formulation that replaces (step 83).
2. *Which way round* the clock of section 4 goes.
3. The names.

**The next reduction: is there a fastest speed?** Look at how a corner is first made. Each way starts from **one** place, never from the place at that corner itself, and it uses the edge that joins the two. All three other places occur. [Lean: `one_edge_per_step`] That looks like news that goes along one edge in one step. **It is only a hint.** Each way also uses the edge opposite, which touches neither of the two places. And in one cell all places are one edge apart, so nothing can be tested. The question to force is: when cells meet only at an edge or at a place, so that some places are farther apart, does news go edge by edge, or can it jump?

## 8. How it was checked

- Lean 4.15.0. Two files, 22 theorems, no gaps, only standard axioms where printed. `Step` uses Mathlib v4.15.0 and lists no cases of profiles. `Moments` is core only.
- One `.obl` file, 29 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- `Step` takes two facts about a cell from `Meet.loop`: opposite edges are other, and a loop is the opposite place.
- `Moments` works with one cell. All 16 cells are turns of it, and turns keep every comparison, so the same holds for each. [Mine]
- Steps 60, 63, 83 and 90 were read in `CHAIN.md`, and not rerun. The Ellis passages are from my first report. I read no new paper.

| File | Holds |
|---|---|
| `Step.lean` | Sections 1, 2 and 4, every frame |
| `Moments.lean` | Sections 1, 3, 4, 5 and 7 |
| `N1_step.obl` | Sections 1 to 4 |
| `gen.sh` | Writes it |

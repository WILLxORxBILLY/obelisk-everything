# To leave nothing out, a finite mind needs news that keeps coming

Date: Dec 30, 2026 (UTC). After audit 18 (`audit18/AUDIT18.md`). It replaces the draft `APART.md`, whose headline did not hold. Nothing in the repository was changed.

## The setting
From one x and one y. Every two others may act ("only those two"). Each thing is on the list once. A finite mind, bound by a rule, steers one mark on the list and a fixed number of hands, and is told the meanings of what is at the mark and in its hands. What more must it be told to leave nothing out?

## Results
| Told besides the meanings at hand | Leaves nothing out? | Lean |
|---|---|---|
| nothing | no | `Apart.meanings_miss` |
| *which* meanings are present on the whole list | **no** | `News.capped_misses` |
| *how many* of each, counted up to a fixed number | no | `News.capped_misses` |
| anything at all that stops changing | no | `News.news_at_rest_misses` |
| *how many* of each, not capped | **yes** | `News.counts_enough` |
| "is the number of things odd or even?" | **yes**, one mark, one hand, 3 states | `News.odd_or_even` |
| "did that just put something new on the list?" | **yes**, one mark, one hand, 2 states | `News.new_or_not` |

In the last three, the mark only stays, goes on by one, or goes back to the front, and each thing is made once.

**How one yes-or-no does it.** The machine wants to know whether it has had the thing at the mark in its hand before. So it lets a start thing act with it. If that puts something new on the list, it has not. Then it takes the thing and starts again from the front. If nothing new comes, it lets its hand act with the thing and goes on.

**Why news at rest fails.** A place never changes its thing. Once nothing new is told, the mark's route is fixed. Then it goes round among finitely many places, or leaves every place behind for good. [Lean: `Apart.alone`]

**Not looking wider, but news.** Any number of marks, each steered by its own finite mind that sees its own place and the *whole* thing there: still no, whatever steers the hands and the acts. [Lean: `Apart.apart_misses`]

## Which thing is left out
That depends on the run. For every allowed thing some finite mind makes it (auditor: `each_by_some_mind`). No finite mind of the "no" rows makes them all.

## What it means for Obelisk [my reading]
- **It matters how decision 4 is read.** The chain uses the narrow reading: *which* meanings are present (the least view, step 97). With it, a finite mind with one mark leaves something out. "Reading multiplicities as well is a wider reading" (`SYMMETRY-PREMISE.md`, line 90, branch `claude/modest-ramanujan-xt1cwm`). With that one, it need not.
- The yes-or-no "did that add something new?" is about the last act, not about meanings. Whether it is in the present state is a question for the formulation.
- This is about steering. The law allows all of it.
- Marks, hands and minds are a formulation (decision 4).

## Limits
- Changing news is not always enough. Told where the list ends, and its own place number, a mark with plain moves and hands that only take still leaves something out (auditor: `plain_moves_miss`). If it may jump by fixed rules that hold the whole plan, it does not (`Apart.told_the_end`).
- Two marks with ONE finite mind that is told meanings only can do everything, if one mark follows a fixed rule of its place that holds the plan (auditor: `two_marks_one_mind`). So the "no" for meanings is for one mark, or one mind for each mark.
- "Finite mind" is needed (auditor: `told_nothing`), and so is "bound by a rule": with a free yes or no at each tick, some answers make everything (`free_choice`).
- "Each thing once" is needed (`One.one_mark`).

## What was wrong in the draft
- "Looking at one thing at a time never does everything; something has to compare two." Nothing shows that a comparison is needed. One yes-or-no about change is enough.
- "A selection has to tell apart two things of one meaning." Not so, for the same reason.

## What is known
One reading head against several (Rabin and Scott 1959; Rosenberg 1966; Yao and Rivest 1978), pebbles and jumping marks (Blum and Hewitt 1967; Cook and Rackoff 1980): named from memory by the auditor, not looked up. Step 97 already says that going on for ever needs something that does not come to rest; this is the same border for leaving nothing out. The auditor knows no source for a list that the marks themselves lengthen.

## Open
Plain moves with hands that keep what they make; stepping back by one; two marks, one mind, meanings only, plain moves for both.

## Checks
Lean 4.15.0 core, no `sorry`, standard axioms. Build order: Finite, Past, GoBack, Apart, News (`send2/`). All of `Audit18.lean` was rebuilt here too. The auditor's program for the last two rows makes all 92 allowed things up to three deep; rerun here.

# "Count the failures", repaired run: results (agent-written, 2026-11-11)

Status: a made-up system only. No real data, no spending, no install, repository untouched.
Authority: Will's "One repaired run" (reply-button label). Fixed beforehand:
`FAILURES2-PRESTATED.md`. Table: `failures2_results.txt`. Independent review, folded in here:
`REVIEW-failures2.md`. Scripts: `tools/failures2.py`, `tools/failures2_analyze.py`. Runs repeat
exactly; the analysis script's checksum was recorded before the data existed. This was the last
run on this bench under this go.

## Verdict

It passed its pre-stated test. The pass is real but close to built in, it holds only when the
agents' choice noise is the same across the systems compared, and it reads the wrong way between
the two kinds of learner.

## The pre-stated outcome

- True tipping sizes were measured reliably (two halves of the runs agree at 1.00; the reviewer
  notes this is nearly automatic, because tipping is a step: the share of runs that tip jumps
  from about none to all between neighbouring minority sizes, so the real resolution is about
  half an agent).
- Across 12 new conditions the leak under a failed challenge by 3 ranked the conditions by
  tipping size at -0.87 (bar -0.70).
- Predicting each condition's tipping size from the others, using the leak, missed by 0.65
  agents; guessing the others' average missed by 1.97.
- True tipping sizes spanned 3.7 to 12.5 of 24.
- In all 6 pairs that differ only in how attractive the rival is, the more attractive rival
  tipped sooner and leaked more. I had predicted this would not be read. I was wrong.

## Why the pass is close to built in (reviewer, checked)

- A number read straight off the payoff table, with no simulation at all, passes the same test
  better (-0.93). Leak and tipping size are both consequences of the same payoff margin in very
  simple learners.
- Other simple readings from the same runs pass too (leak at 2, averages instead of medians, the
  drop in use of the original name).
- Between the two kinds of learner the leak reads the wrong way in 5 of 6 pairs: trial-and-error
  learners leak more and yet tip later. I confirmed this from my own table.
- Within a fixed pull, the agreement (-0.60, -0.60, -0.80 over four conditions each) is carried
  entirely by the rival's attractiveness and is not secure under resampling.

## The test that matters: conditions the design never varied (reviewer's runs, 1,240)

Using the line fitted on the 12 conditions to predict new ones:

| New condition | Predicted tipping size | True | Miss |
|---|---|---|---|
| planner, pull and bonus at in-between values | 6.5 | 5.5 | +1.0 |
| trial-and-error, half the learning rate | 10.3 | 9.5 | +0.8 |
| planner, memory of 10 | 6.4 | 5.5 | +0.9 |
| trial-and-error, memory of 4 | 5.6 | 5.8 | -0.2 |
| planner, rival penalised | 10.3 | 9.1 | +1.2 |
| planner, group of 48 | 10.9 | 10.9 | 0.0 |
| softer choice (noise not matched) | -0.1 | 6.5 | **-6.6** |

At matched noise the typical miss is 0.8 agents, against about 2 for the average guess, with a
lean toward predicting too late. With different noise the line is useless.

## What it would take on a real record

The leak is small: 0.26 to 4.99 extra uses per thousand choices, on top of an exploration floor
of about 10 per thousand. One record of 45,000 meetings measures it at only 0.5 to 4.9 times its
uncertainty; the smallest leaks need over 100 runs on each side for 20% precision. A real record
would also need a matched unchallenged baseline, a known and lasting minority, and known,
constant noise.

## My five predictions

Held: tipping sizes measured reliably (1); the overall test passes, mostly on the pull (2);
predicting from the others beats the average (4).
Failed: the rival's attractiveness will not be read (3; it was, 6 of 6).
Not evaluable: recovery time (5). My statistic was broken: it averaged over values that can be
negative.

## What this licenses, and what it does not

Licensed, on this bench: when systems share the same noise, how far the rest of a group moves
under a small challenge that fails tells how large a challenge would succeed, to within about
one agent in 24, including in settings the calibration never saw.

Not licensed: that this is "counting failures" in the physicist's sense. Overturning here is a
deterministic threshold, so the leak is a response near that threshold, of the same family as
ordinary early-warning signals, and not a record of failed chance escapes. Nor does it show
anything beyond the payoff margin, or anything across systems whose noise differs, or anything
about real systems or the theory.

## The two bench runs together

1. Small failed challenges are not silent. They leave a measurable, graded trace.
2. That trace mixes two things: how much is at stake between the incumbent and the rival, and how
   noisy the actors are. Only the first is the barrier. Comparisons are meaningful only where the
   second is held fixed: the same system at different times, or systems matched for noise.
3. Different kinds of actor leak differently for the same barrier, so comparisons across kinds of
   system need their own calibration.
4. The trace is small. Reading it takes long records, a clean baseline and a known challenger.

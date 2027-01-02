# Rain-plot test: the result (agent-written, 12 November 2026)

Status: run once, as planned, and checked independently (`CHECK-rain-result.md`). The check
reproduced every planned number, count and verdict with its own reader and code. It could not
reproduce the post hoc number, and it asked for several statements to be made more carefully. Its
corrections are applied below and listed at the end. Nothing is adopted. Nothing is in the repository. Not sent to the lead session.

Authority: Will's clicks "Yes, plan it first" and "Yes, after the check" (buttons, recorded as
clicks). Plan: `RAIN-TEST-PLAN.md`, version 3, with Addendum A (four rules fitted to the table's
structure, written before any outcome). Raw output: `rain_result.txt`.

## What was tested

Rain applied to rangeland plots at a set rate: a first run on dry ground, a pause, then a second
run starting at the same rate and stepped up to about 180 mm an hour. Runoff is what the plot sends
back. The plain law (one store, one leak) predicts, from the first run's plateau alone, how much
more a plot should take in at the top rate than at the starting rate. A fixed capacity predicts
no more at all.

## Result

- **Test C, the rest curve: "does not rise".** Observed rise as a share of the law's predicted
  rise: median -0.11, range -0.24 to 0.10 (0 is a fixed capacity, 1 is the law). With the top rate
  taken 5% lower: -0.30 (-0.54 to -0.11). 5% higher: 0.13 (0.00 to 0.26). All three below the 0.35
  line fixed in advance. In mm an hour: the law predicted a median rise of about 32; the plots
  showed about 1 (0.9). From 55 experiments at 14 sites. Confirmed by the independent check.
- **Test B, one forgetting rate: undecided.** Gap -0.12 (-0.27 to 0.25), 37 experiments. As the
  plan expected, it could not say anything.
- **Under the plan exactly as first written** (five-minute windows, starting rate within 7.5 of
  65): "cannot say" throughout. Only 14 experiments were usable, because dry runs were read just
  once or twice in their last five minutes.

## Described, with no verdict

- The second run got half-way sooner: time ratio 0.78 (0.67 to 0.86), 37 experiments. The plain law
  predicts a quicker second run too, so this does not count either way.
- At the same starting rate the second run's plateau share sent back was 0.11 higher than the
  first run's (0.08 to 0.14), 73 experiments. The plots took in less once wetted.
- Burned and unburned plots looked alike (plateau share 0.31 and 0.32; rise index -0.10 and
  -0.16). No sign of ground that takes in more once wetted: 2 of 100 dry runs sent back markedly
  more early on than at their plateau, and no wet run failed to get half-way.

## Post hoc, to help read the result (not part of the plan), and not settled

Measured inside the second run alone, from its first step to its highest, my script
(`tools/rain_posthoc.py`, saved after the check) gives a rise in the rate taken in of about 8 to 9
mm an hour, about 0.18 of what the plain law's curve predicts (range -0.04 to 0.37, 65 runs). The
independent checker, with its own code and the closest definition it could find, gets about 6 to 7
mm an hour and about 0.08 to 0.09 (range about -0.06 to 0.34). The two have not been reconciled.
What both agree on: inside the second run the rate taken in rises a little under harder rain, by
between a tenth and a fifth of what the plain law needs, and not clearly above zero.

## What it means, and what it does not

- On this record the plain law's rest curve fails. A plot does not settle at a level set by the
  rain rate, taking in more and more as the rain gets harder. It behaves like ground with a
  roughly fixed capacity that falls as it wets: it sends back a little more of the same rain the
  second time, and takes in only slightly more when the rain is nearly three times as hard.
- The plan said in advance that "does not rise" could also come from the plots hardening during
  the run, because rates are always stepped upward. The record shows that change directly: the
  second run's plateau share at the starting rate is 0.11 higher, about 7 mm an hour less taken in.
  The planned measure starts from the first run's plateau, so it mixes that change with the effect
  of the rain rate. Starting instead from the second run's own first step, the checker gets an index
  of +0.20 from 32 experiments, and the verdict under the same rule would be "undecided". So: under
  the planned rule the law's curve fails; with the between-run change removed, the plots still show
  about a fifth or less of the rise the law needs, but the test can no longer call it.
- This is the first of the theory's named kinds of test to be run on real records under rules
  fixed first. It went against the plain form of the hardening law on a physical record where the
  arrivals are identical by design. It says nothing about the wider claim that taking in changes
  how a place answers: these plots clearly do change, by taking in less once wetted.
- It does not bear on the encyclopedia pilot.

## Limits

- Only 55 of 276 experiments at 14 of 23 sites were usable for test C. Left out: 74 without exactly
  one dry run and one rained-on wet run; 84 whose dry run had not settled; 51 too slow to count as
  settled; 30 for starting rate or share. The usable ones are the plots that settle fast.
- The adapted rules were written after seeing the table's structure (not its outcomes) and tried
  on made-up experiments built like the table. Under the plan as first written nothing can be said.
- Soil wetness was not measured. Recorded rain rates are taken as given; the verdict holds at a 5%
  error and I showed on made-up records that a 10% error could change it.
- The range comes from resampling 14 sites and is probably too narrow.
- One record, one kind of ground, one simulator.

## Corrections after the independent check

- Confirmed with separate code: the reader (276 experiments, 23 sites, run counts, burned flag,
  run-on flag), the test C numbers (-0.108, -0.295, +0.130 from 55 experiments at 14 sites), the
  plateau gap (0.110 from 73), the speed ratio (0.777 from 37), and that "does not rise" is applied
  as the plan states. The verdict held without the settled requirement (-0.16), with the last
  settled step instead of the highest, for burned and unburned plots separately, and without 39
  experiments whose rain stopped briefly in mid-run.
- The post hoc number did not reproduce and its script had not been saved. Now saved; see above.
- The planned measure's anchor mixes the between-run change with the rate effect; see above.
- Rate calibration: the median index is -0.30 with top rates 5% lower, +0.13 at 5% higher, +0.31 at
  10% higher, and about 1 only if recorded rates were about 30% too low. The verdict survives a 5%
  error, not a 10% one.
- The 11 experiments that start at 74 mm an hour have a median index of -0.37. Without them the
  median is 0.00 and the verdict is still "does not rise".
- My code takes the upper of the two middle values for an even count. The median rise from 80
  experiments is 0.9 mm an hour, not 1.2.
- Addendum A says 26 site names; the table has 23 (my structure look had not trimmed spaces). The
  analysis used 23.
- 45% of consecutive runoff readings are exactly equal, so values look held between readings, and
  the "settled" rule is easy to pass.
- The check cannot confirm from the files that Addendum A was written before the outcomes: the
  plan, reader, result and fingerprint file carry one timestamp. That it was is my statement.
- The 15 mm an hour floor on the predicted rise keeps the more porous plots.
- Not checked by anyone: test B's prediction recomputed from scratch, the third runs.

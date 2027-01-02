# "Count the failures" on the bench: fixed before anything is run (agent-written, 2026-11-11)

Authority: Will answered "Which should I take up first?" with "Failures, on the bench" (the label of
the reply button; recorded as that). Scope as I put it to him: free, on the bench, a known answer,
a clear pass or fail. Standard Python on this machine, no install, no spending, files outside the
repository, independent review before anything is reported as a finding.

This file is written before the script exists. What I already know and cannot un-know: in the
earlier runs, with default settings, a lasting minority of 4 of 24 failed to overturn the group's
name and 6 mostly succeeded, for both kinds of learner. I do not know the tipping size in any of
the other ten conditions below.

## The question

Can the size of minority needed to overturn a settled group's name be predicted from what happens
when minorities of 1, 2 and 3 try and fail?

## The made-up system

Same learners as rung 1 (24 coordinators, 3 names, memory of 6). A group settles on a name. Then a
fixed set of m agents is made to use a rival name for a long stretch (the challenge), then let go
(the recovery). The other agents are never forced; only their choices are counted.

Twelve conditions, so that the true tipping size differs from one to the next:
- kind of learner: trial-and-error, planner;
- crossed with: default; a private pull toward the group's name worth 5%, 10% or 15% of the reward
  (matching then pays 95%, 90%, 85%); sharper choice (0.05); softer choice (0.2).

Lengths: settle 20,000 meetings; challenge 60,000 (the last 45,000 are measured); recovery 10,000.
Minorities of 0, 1, 2, 3: 30 runs each. Minorities of 4, 5, 6, 7, 8, 9, 10, 12, 14, 16, 18, 20:
8 runs each. Seeds are built with a fixed checksum so that runs can be repeated exactly.

## What is measured, from records only

- Spread: how often the unforced agents use the rival name during the challenge, minus how often
  they do with no minority at all. (Control: the same for the third name, which should not rise.)
- Lifetime: after the minority is let go, how long the spread takes to fall by half.
- True tipping size: the minority size at which half the runs end the challenge with the unforced
  agents using the original name less than half the time. Found from the runs with 4 or more
  (and from smaller ones if any tip).

## Predictors, each using minorities of 1, 2 and 3 only

- A (primary). The spread grows by a constant factor per added minority member (fit a straight
  line to the logarithm of the spread against minority size). Each unforced agent that defects
  adds to what the others see. Predicted tipping size: the smallest minority at which that
  feedback has no stable small solution (iterate spread = fitted curve at minority + unforced x
  spread; tipped if it runs past one half).
- B. One over the spread falls on a straight line; predicted tipping size is where it reaches zero.
- C. The recovery rate (one over the lifetime) falls on a straight line; predicted tipping size is
  where it reaches zero.
- Baseline to beat: guessing the same number for every condition.

Uncertainty: every predicted and true tipping size gets a range from resampling whole runs.

## The idea fails on the bench if (fixed now)

1. The spread at a minority of 3 is not distinguishable from zero (twice its uncertainty) in more
   than half of the twelve conditions. Then failures carry no usable signal here.
2. Predictor A's rank agreement with the true tipping sizes across conditions is below 0.7.
3. Predictor A's typical miss (median absolute error) is more than 2 agents.
The idea passes only if none of the three happens. B and C are reported but do not decide.

## My predictions (may fail)

1. The spread will be detectable at a minority of 3 in most conditions and at 1 in few.
2. The third name will not rise.
3. A will get the ordering across the private-pull conditions right but will guess too high,
   because it ignores chance fluctuations that tip a group early.
4. B will do worse than A.
5. Lifetimes will not lengthen measurably as the minority grows, so C will fail: recovery here is
   set by how fast an agent relearns, not by how close the group is to tipping.
6. With a private pull of 10% or 15%, no minority up to 20 will tip the group, and A will say
   "none" or a very large number for those.

## Not claimed

Nothing here is about real systems or about the theory. A pass would mean only that, in learners
of this kind, failed challenges carry enough information to locate the tipping size.

# "Count the failures" on the bench: results (agent-written, 2026-11-11)

Status: a made-up system only. No real data, no spending, no install, repository untouched.
Authority: Will's "Failures, on the bench" (reply-button label). Written after an independent
review (`REVIEW-failures.md`), whose corrections are folded in. Fixed beforehand:
`FAILURES-PRESTATED.md`. Tables: `failures_results.txt` (the pre-stated analysis),
`failures_posthoc.txt` (labelled post hoc). Scripts: `tools/failures.py`,
`tools/failures_analyze.py`. Runs repeat exactly; the reviewer re-ran six and matched the file.

## Verdict

By the rules fixed beforehand the idea **failed**. But the test was weak and partly broken by
three defects of mine, so the fair reading is "failed challenges did not locate the tipping size
on this bench as built", not "they cannot".

## Against the three rules

1. **Passed.** With a minority of 3, the unforced agents' extra use of the rival name was
   distinguishable from zero in 10 of 12 conditions (with a minority of 1, in 4 of 12). Failed
   challenges do leave a trace: about 0.3, 1.1 and 2.5 extra uses per thousand choices at
   minorities of 1, 2 and 3 in the default condition.
2. **Failed.** The main predictor's rank agreement with the true tipping sizes was 0.30; the
   bar was 0.7.
3. **Passed on paper only.** Its typical miss was 1.9 agents (limit 2), but guessing the same
   number everywhere misses by 0.7 to 0.8. The predictor was worse than a constant guess.

## What was wrong with my test (reviewer's findings; the first I re-checked myself)

- **The private pull pointed at a fixed name, not at the name the group settled on.** Planners
  nearly always settled on that name. Trial-and-error groups settled elsewhere in 98, 42 and 21
  of 216 runs at the three pull strengths, and in those runs the pull helped the challenger. The
  early tips in those conditions come from such runs. Keeping only correctly settled runs, the
  predictor's agreement rises from 0.30 to 0.51, still under the bar.
- **The main predictor counted the same feedback twice.** The measured spread already includes
  unforced agents influencing each other; my formula added it again. It guessed below the true
  size in 10 of 11 conditions.
- **It took the logarithm of noise.** The spread at a minority of 1 is indistinguishable from
  zero in 8 of 12 conditions, and the fit leaned on it.
- **One run that tipped at a minority of 3 was counted as a failure**, inflating that
  condition's spread sevenfold.
- **The lifetime predictor could never have worked.** My method cannot report a half-life under
  750 meetings; the agents relax in about 70 to 240.
- **The test had little power.** True tipping sizes spanned only 3.4 to 7.7 of 24, tested at
  whole sizes with 8 runs each. Two honest repeats of the true sizes would agree at 0.7 or
  better only about 62% of the time. The private pull did raise the tipping size, by at most
  about 2 agents, too little for a rank test to see.

## What the experiment did show

- Failed challenges leave a measurable trace in what the unforced agents do (rule 1).
- The third name rises too, by about an eighth to two-fifths as much as the rival, so part of
  the trace is unspecific loosening and not movement toward the challenger.
- The trace grows with minority size by roughly a factor of 2 to 3 per added member.
- Inside the agents, the premise behind my predictor is false for these learners. Under a
  minority, an agent's chance of using the rival name falls the more rivals it has just seen
  (planner, minority of 5: 0.077 down to 0.001). The group's name is held in slowly learned
  base rates, not in what an agent has just observed. Tipping also comes late in some runs (69
  of 227 at minorities of 5 to 8), so the tipping size depends on how long the challenge lasts.
  A barrier picture with a single fixed tipping size is too simple here.
- True tipping sizes are tight: 5.5 to 6 of 24 at default sharpness with no pull, for both
  kinds of learner; 3.4 to 3.5 with softer choice.

## My six predictions

Held: the trace is detectable at 3 in most conditions and at 1 in few (1); the straight-line-in-
one-over-spread predictor does worse than the main one (4); lifetimes do not lengthen measurably
(5, though my method could not have seen it if they had).
Failed: the third name does not rise (2); the main predictor gets the ordering right across the
pull conditions but guesses too high (3; it guessed too low, for the double-counting reason);
with a pull of 10 or 15% no minority up to 20 tips the group (6; they tipped at 7 to 8).

## Leads, not results (post hoc)

- Across the sharpness conditions alone the main predictor's ordering was right (0.93 over six
  conditions), but that is driven by soft choice against everything else.
- Among 24 quantities the reviewer tried, the median spread at a minority of 3 reached a rank
  agreement of -0.72 with the true tipping size (more spread, earlier tipping). With 24 tries
  this is expected to throw up something; it is a candidate for a repaired test, nothing more.

## What this licenses

In learners of this kind, sub-critical challenges are not silent: they shift what the rest of
the group does by a measurable amount that grows with the challenge. Whether that shift locates
the tipping size has not had a fair test. Nothing here bears on real systems or on the theory.

## If a repaired test is wanted (not run)

Make the pull follow the name the group actually settled on; use a dial that moves the tipping
size widely; drop the minority of 1 from the fit; do not add the feedback twice; count only
challenges that failed; measure recovery at the scale the agents relax on; test more sizes with
more runs so the true tipping sizes are known to a fraction of an agent; and treat the duration
of the challenge as a second axis, since tipping is not a single fixed size.

# Recheck of the rain-plot test, version 2 (agent-written, 12 November 2026)

This is an independent recheck of `notes/RAIN-TEST-PLAN.md` (version 2) and `tools/rain_test.py`. I used no network and did not download or open the dataset. I left the author's files untouched. All my code is in `tools/review_rain/`. `rt2.py` is a copy of the new code. Its generator gained four knobs: a store already partly full at the dry start, a real pause different from the one assumed, hollows in the plain-law world, and whether those hollows drain. The test scripts are `break.py` and one-off scripts. Each finding is tagged RAN (I ran code that shows it) or READ (I read it in the plan or code). `selfcheck` passes.

## Findings first

1. **The central claim does not hold. (RAN)** The plan says "memory outlasts it", timed from the onset of runoff, never arises in a plain-law world. I found two plain-law worlds where it does:
   - **Plots that settle slowly.** If the dry run takes 12 to 35 minutes to get half-way (settling rate 0.02 to 0.06 a minute), the verdict is "memory outlasts it" in 3 of 3 repeats. That holds with both timings, with the pause known exactly. The median gap is −0.34.
   - **A wrong pause.** With settling rates of 0.03 to 0.10 a minute, a true pause of 35 minutes read as 45 gives "memory outlasts it" from onset in 3 of 3 (median −0.21). A true pause of 25 minutes gives 3 of 3 with both timings (−0.36).
   - Porous plots that settle slowly give it in 1 of 3.

   The cause is that the dry run passes the "settled" test while it is still rising. Its plateau and its time to half then come out too small, so the leak the code infers is too large. The plan's own "slow settling" variant (0.03 to 0.10 a minute) sits at −0.10, just inside the band. One possible guard is to use only dry runs that reach half-way within 7.5 minutes, so that 45 minutes covers about six half-times. With that guard, both false alarms go away, at the cost of dropping the slow plots. I did not try fitting the asymptote instead.

2. **Onset timing does not fully forgive puddles. (RAN)** `crossing` draws a straight line from zero runoff at time zero to the first reading. If the first reading is at the onset of runoff, with nothing recorded before it, the line misplaces the onset. In a run with 10 minutes of ponding and a true half-time of 3 minutes, onset comes out at 7.5 minutes and the half-time after onset at 5.5. When zeros are recorded during the ponding, it comes out right at 2.8. When the table gives a time to runoff, use it as the onset.

## The seven must-fix items from the first review

1. **Wet plateau cut short: CLOSED. (RAN)** The selfcheck's exact plain-law gap is +0.002. The plan's own world gives +0.07 and "matches".
2. **Curve contest decided by artefacts: CLOSED. (READ)** The contest has been removed.
3. **No time origin: PARTLY.** Times now run from the start of water (RAN). The onset problem in finding 2 remains. Sparse readings still give "cannot say", and the plan now says so.
4. **Q1 counting zero runoff as agreement: CLOSED for verdicts. (READ)** Q1 is now described only. Small point: `plateau_gap` is computed before the 5% to 95% floor, so the described number still includes plots with zero runoff or full runoff.
5. **Pause fixed at 45: PARTLY.** The recorded pause is used where the table gives it (READ). Where it does not, 45 is assumed, and a 10-minute error can produce a false "memory outlasts it" (finding 1, RAN). `pause=None` crashes (RAN).
6. **Reader gaps: PARTLY.** Sorting, dropping missing values and requiring exactly one dry and one wet run are all CLOSED (RAN). A NaN runoff value is not dropped (RAN). A zero rate in mid-run still splits the dry run, because `steps` is unchanged (READ).
7. **Rate error: PARTLY. (RAN)** With a real 5% rate error, test C gave no wrong verdicts in my runs:
   - plain law: "rises" in all 3 repeats at +5% and at −5%;
   - textbook soil: "undecided" at +5%, "does not rise" at −5%;
   - patchwork: "undecided" at −5%.

   At 10% it still flips, as the plan itself reports: the two-store world reads "rises". The calibration of the rates remains unknown.

## Rise index (RAN, READ)

- **The arithmetic is right.** The law's one number is m = I·kept/(I − kept), the predicted rest intake is I/(1+I/m), and the selfcheck's exact-law index is 1.000.
- **One flaw: the three indices are computed on different sets of plots.** The 15 mm/h floor on the predicted rise is applied separately to each of the nominal, −5% and +5% versions. Fix: choose the plots once, from the nominal rate, and use the same plots for all three.
- **The top rate differs between plots.** For some plots it is the last settled step, for example 100 mm/h, and all of these are pooled into one median. Say this in the plan.

## Other new bugs (RAN)

- NaN values pass through `clean`.
- `pause=None` raises a TypeError.
- The after-onset prediction counts the time from water to onset in the wet run (`pause + ow`) as leaking, but under the law the store is rising then. This is harmless while that onset time is near zero, but it is not the law's prediction.

## Still overstated or still open

- **Section 7's claim is wrong.** "The plain law never produced it in 44 runs" holds only for the settling rates and pause the author chose.
- **Section 8 lists too few explanations.** For a "memory outlasts it" verdict it should add a dry run that had not settled, and a wrong pause, besides a slower store or undrained puddles.
- **Choices that could still be made after seeing the data:**
  - how to tell what a missing pause was;
  - whether the table's time to runoff is used as the onset;
  - what to do with NaN values and zero rates;
  - whether to add a guard against slow dry runs.

  All of these should be fixed now.

## Must fix before the data are opened

1. Add a guard against slow or unsettled dry runs, for example a time to half of at most 7.5 minutes, or fit the asymptote and use it. Rerun the made-up worlds with settling rates of 0.02 to 0.06 a minute.
2. If the table gives no pause, report test B as "cannot say", or show that the verdict holds for pauses from 25 to 60 minutes.
3. Use the table's time to runoff as the onset when it is given, and do not interpolate from time zero.
4. Choose the plots for test C once, from the nominal rate, for all three versions.
5. Make the reader drop NaN values, refuse zero rates in mid-run, and treat `pause=None` as a pause not recorded.

## Not checked

Coverage of the resampling, a two-store world with a wrong pause, and the third run.

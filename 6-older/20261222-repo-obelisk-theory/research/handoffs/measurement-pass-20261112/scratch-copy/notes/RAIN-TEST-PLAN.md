# Rain-plot test: the plan, version 3, written before any data (agent-written, 12 November 2026)

Authority. Will's click "Yes, plan it first" to "Go ahead with the rain-plot test: a written plan
first, then one 0.9 MB public-domain file?", and his click "Yes, after the check" to "Once the check
is in and its fixes applied, download the two named files (924 kB and 5 kB)?" (both buttons, recorded
as clicks). Read narrowly: the two files of section 9 and no others, after the independent check's
must-fix items are applied. Nothing here adopts anything. Nothing goes into the repository or to the
lead session. No file of the dataset has been downloaded or opened.

Version 1 of this plan (`RAIN-TEST-PLAN-v1.md`) was reviewed independently
(`REVIEW-rain-test-plan.md`). The review found the derivations right and the measurements wrong in
ways that decided the verdicts. Version 2 answered it and was rechecked
(`RECHECK-rain-test-plan.md`); the recheck broke version 2's central claim about test B and listed
five more must-fix items. This version applies them. What changed is listed in sections 11 and 12.

## 1. The record

Rain applied by a rainfall simulator to 12 square-metre rangeland plots in Arizona and Nevada, 2002
to 2013: 272 experiments at 23 sites. Each experiment: a "dry run" of 45 minutes at 65 mm an hour;
a 45-minute pause; a "wet run" that starts at 65 mm an hour and is raised (typically to 100, 125,
150, 180) each time runoff has been steady for at least five minutes. Runoff is read at a flume
through each run. Six sites had burned. (Data paper: Polyakov and others 2018, read in part; the
dataset's landing page, read.)

In the theory's words: the place is a plot; what arrives is rain at a set rate; what is sent back is
runoff; what is taken in is the rest; the store is water the plot has taken in.

## 2. What this record cannot do

It cannot separate water kept from water merely applied. How much a plot kept is an outcome of what
kind of plot it is, not something anyone set. (Withdrawn from what I first told Will; the reviewer
agrees the withdrawal is right, and notes two designs that might do it later: how the speed of
settling changes with rain rate, and repeat visits to one plot. Neither is in this plan.)

It cannot establish the plain law. The made-up trials (section 7) show that the two tests below can
count against the law but that passing them proves little: a plot with no store at all passes both.

## 3. What is tested

The plain law (the store record's first item): the share sent back is the store's level; the store
rises with what is taken in and leaks at one fixed rate. Two consequences, each with nothing free:

- **Test B, one forgetting rate.** How fast the dry run's runoff rises, and where it settles, fix
  the leak: leak = settling rate x (1 - plateau share). So the dry run alone predicts how much of
  the store survives the pause, and how much sooner the wet run should get half-way to the same
  level. Measure: the wet run's time to half, over the dry run's, minus the law's prediction.
  Timed from when runoff began in each run, so that puddles filling first are not charged to the
  law. (The same timed from the start of rain is reported beside it.)
  - "Memory outlasts it": the wet run is much quicker than a single leak allows. This counts
    against the plain law: more than one rate, or a store that does not leak, is at work.
  - Any other outcome is NOT support for the law. In the made-up trials textbook soil and a
    two-store plot often read "matches".
- **Test C, the rest curve.** From the dry run's plateau alone the law gives its one number for
  the plot, and so predicts how much more the plot takes in at the top rain rate than at 65. A
  fixed capacity (ordinary soil physics) predicts no rise. Measure: observed rise over predicted
  rise (0 for a fixed capacity, 1 for the law), for plots where the predicted rise is at least
  15 mm an hour.
  - "Does not rise": against the law's rest curve (or the plot hardened during the run; rates are
    always stepped upward, so the two cannot be told apart).
  - "Rises": the direction the law needs. A fixed patchwork of soil capacities with no store gives
    the same, so this is not evidence for a store. It would replicate, on 272 experiments, a
    published finding from 19 runs.
  - The verdict must hold when the recorded top rate is taken 5% lower and 5% higher. A 10% error
    in recorded rates would change it (section 7), and I cannot check the calibration.

Described, with no verdict: whether the second run is quicker at all; the wet plateau minus the dry
plateau (the wet step is ended by the operator, so it reads a few points low); whether the dry run
sends back more early on than at its plateau; experiments where the wet run never gets half-way;
all of these for burned against unburned plots; the third run where there is one.

## 4. Definitions, fixed now

- Time zero of a run is the start of water. If the table's clock starts at the onset of runoff and
  gives the time to runoff separately, that time is added. Runoff is taken as zero at time zero.
- Runoff in mm an hour = litres a second x 3600 / 12.2 (6.1 m by 2 m), unless the table already
  gives depth per time. The applied rate is the table's recorded rate, not the nominal one.
- Readings are put in time order. A reading with a missing rate or runoff is left out. Run labels
  are mapped from the table's own run field; an experiment that does not have exactly one dry run
  and one rained-on wet run is left out and counted. Wet runs fed from the top of the plot are left out.
- A step: readings at one applied rate (a new step when the rate moves more than 10% from the
  step's running mean). The first step must be within 7.5 mm an hour of 65.
- Plateau: mean runoff over the last five minutes of a step, at least two readings.
- Settled, dry run: the last five minutes differ from the five before by less than 5% of the rate.
  Settled, a stepped rate: no drift above 8% of the rate inside its last five minutes.
- Used: experiments whose dry run settled with a plateau share between 5% and 95%.
- Test B also needs the dry run to have lasted at least six times its own time to half. A dry run
  still creeping upward passes the settled test and would make the inferred leak too large.
- Test C uses wet runs whose highest settled rate is at least 140 mm an hour, and the same plots
  for the nominal, 5% lower and 5% higher versions (the 15 mm an hour floor is applied once).
- Half-way: half the DRY run's plateau, in both runs (the law says there is one rest; the wet step
  is cut short by the operator). Onset: the table's recorded time to runoff if it has one; otherwise
  the time runoff passes 5% of that plateau. Times by straight line between readings.
- The pause is the recorded gap between the runs if the table gives clock times. If it does not,
  test B assumes 25 minutes, not the protocol's 45: a short pause is the assumption least favourable
  to finding "memory outlasts it".
- A reading whose time, rate or runoff is missing or not a number is left out; so is a zero rate
  with rain on both sides of it.
- Summary: the median over experiments, with a 90% range from resampling whole sites 2,000 times,
  seed 20261112. With 23 sites this range is probably too narrow; it is a guide, not a guarantee.
- Every count of what was left out, and why, is reported.

## 5. Rules for the verdicts, fixed now

| Test | Verdict | Rule |
|---|---|---|
| B | memory outlasts it | range below 0 and median at or below -0.20 |
| B | matches | range inside -0.20 to +0.20 (not support; see section 3) |
| B | forgets faster | range above 0 and median at or above +0.20 (in the trials this came from flume lag, not from the plot) |
| C | rises | range above 0.35, also with the top rate 5% lower and 5% higher |
| C | does not rise | range below 0.35, in all three |
| any | undecided / cannot say | otherwise, or too few usable experiments (fewer than 8, or fewer than 4 sites) |

## 6. Order of work

1. Download the two files of section 9. Read the data dictionary.
2. Look at structure only: columns, units, how runs are labelled, where time starts, whether clock
   times are given, how often runoff was read, how many experiments have each kind of run, missing
   values. No outcome is computed. If runoff was read less often than about every three minutes,
   say now that the tests will mostly return "cannot say".
3. Write the reader. Any change section 4 needs to fit the table is written down, with its reason,
   before step 4.
4. Run `tools/rain_test.py` once. Report every verdict, every described quantity and every count.
5. Independent check of the reader and the run.

## 7. How the rules did on made-up experiments

Four made-up worlds, each under sixteen conditions, three repeats of 272 experiments each
(`rain_madeup_v4.txt`). Worlds: the plain law; textbook soil (a capacity that falls as water
accumulates, no leak); a fixed patchwork with no store, puddles only; the plain law plus a slow
store that hardens the plot. Conditions include the cases the recheck used to break version 2
(very slow settling; a true pause of 25, 35 or 70 minutes that the table does not record).

- **Test B is now safe and nearly powerless.** The plain-law world never read "memory outlasts
  it" in any of the sixteen conditions. But the guards that make it safe remove most of what it
  could catch. Textbook soil, which truly remembers, mostly read "cannot say" (about 12 usable
  experiments of 272, because its dry runs rise slowly). The two-store world mostly read
  "matches". The only world that reliably read "memory outlasts it" was a patchwork whose puddles
  do not drain, which is a trivial kind of memory. With the pause recorded it does a little
  better (textbook soil read "memory outlasts it" in 1 of 3 repeats). I expect test B to return
  "cannot say", "matches" or "forgets faster" on the real table, and none of those means anything.
- **Test C carries the weight.** Plain law: "rises" (index 0.85 to 1.3 across conditions).
  Patchwork: "rises" (about 0.8). Textbook soil: "does not rise" (about -0.1). Two stores:
  "undecided" or "does not rise". It held under slow and very slow settling, three times the
  noise, a four-minute flume lag, an early operator and a wrong pause. It failed, as before, under
  a 10% error in recorded rates (too high: textbook soil "undecided", two stores "rises"; too low:
  plain law and patchwork "undecided"), and it cannot be computed for tight plots.
- **Sparse readings** (every 3 to 5 minutes): everything reads "cannot say".
- These worlds and their noise are my guesses. The rules were adjusted on them, twice after
  independent review, and are frozen from here.

## 8. What the outcomes would and would not mean

- B "memory outlasts it": one store with one leak does not describe rain on these plots; either a
  slower store or undrained puddles. I expected this of real ground, but after the guards I no longer
  expect the test to be able to show it.
- B anything else: nothing follows.
- C "does not rise": the rate taken in at rest does not grow with the arrival rate, against the
  law's rest curve; or the plots hardened during the run.
- C "rises": the direction the law's rest curve needs, shared with a store-free patchwork.
- So this test can cost the plain law something and cannot earn it much. In practice it comes down
  to test C: does the rate taken in at rest rise with the arrival rate, or sit at a fixed capacity? Its value is that the
  arrivals are identical by design, the rules were fixed first, and both outcomes are possible.
- None of it bears on the encyclopedia result, and nothing is adopted either way.

## 9. The files (not yet downloaded)

From the dataset "Rainfall simulation experiments in the Southwestern USA using the Walnut Gulch
Rainfall Simulator", doi 10.15482/USDA.ADC/1358583, licence shown on the page: U.S. Public Domain.
- `Rainfall simulation (R11272017).csv`, 923.76 kB: the corrected table.
- `Data dictionary.csv`, 5.27 kB: the meaning of the columns.
Not wanted: the site photographs (2.36 GB), the map (50 MB), the superseded table, the cover table.

## 10. Limits, stated before the data

- Soil wetness was not measured; what was taken in is "applied minus runoff".
- One pause length. Rates always stepped upward. 23 sites.
- The flume lags the plot by an unknown time, which stretches every measured rise.
- The applied rates are as recorded; their calibration is not something I can check.

## 11. What changed from version 1, and why

- The wet run's half-way mark is now half the dry plateau. Before, it was half the wet plateau,
  which the operator cuts short; that alone made the plain-law world read "remembers".
- Times now run from the start of water with runoff zero there. Before, they ran from the first reading.
- "One rest from every start" is no longer a test: every made-up world passed it. It is described only.
- The three-curve contest is gone: unsettled steps and a 10% rate error decided it. In its place is
  one number, the observed rise over the law's own predicted rise, with rate doubt built in.
- "Does the plot remember?" is no longer a verdict: the law itself predicts almost no memory for
  typical plots, so it could not count for or against.
- Plots sending back under 5% or over 95% are left out everywhere. Readings are sorted, missing
  values dropped, run labels mapped explicitly, the real pause used where recorded, the seed fixed.
- The plan now says plainly that the tests can count against the plain law but not establish it.

## 12. What changed from version 2, and why (after the recheck)

- The recheck found plain-law worlds where test B read "memory outlasts it": dry runs that take 12
  to 35 minutes to get half-way pass the settled test while still rising, and a pause shorter than
  assumed does the same. Fixed by the six-times guard and by assuming a 25-minute pause where none
  is recorded. The cost is test B's power (section 7).
- The table's recorded time to runoff is used as the onset where there is one.
- The three versions of test C use one set of plots, and only wet runs reaching 140 mm an hour.
- Reader: values that are not numbers are dropped; a zero rate in mid-run no longer splits a run;
  a missing pause no longer crashes; the described plateau gap is taken after the 5% to 95% floor.
- In the after-onset version the law's prediction no longer counts the wet run's own wait for
  runoff as leaking time.
- Section 7's claim is now stated for sixteen conditions including the recheck's, and says what
  the test can no longer catch.

---

# Addendum A: what the table's structure required (written before any outcome was computed)

The two files were downloaded on 12 November 2026 after the recheck's fixes were applied (checksums
match the archive's). Only structure was looked at: column names, run labels, applied rates, how
many readings fall where, missing values (`rain_structure.txt`). No runoff share, plateau, timing or
any other outcome had been computed when this was written.

What the structure showed:
- 18,688 rows; 276 experiments by site, plot and date at 23 site names (first counted as 277 and 26
  before spaces were trimmed; corrected after the independent check); 257 dry runs; 217 wet runs
  that were rained on and 55 fed from the top of the plot; 82 third runs.
- Time zero is the start of rain, and runoff is already in mm an hour, as the plan assumed. There is
  no clock time, so the pause is not recorded, and no separate time-to-runoff field (the table
  carries zero-runoff readings up to the onset instead).
- Runs do not all start at 65 mm an hour. Dry runs start at 57 to 76 (most at 60 to 65, 36 at 74).
  In 16 experiments the wet run starts more than 10% away from the dry run's rate.
- Dry runs last 25 to 45 minutes, not always 45.
- **Dry runs were read sparsely near their end**: one or two readings in the last five minutes. Only
  32 of 257 have two readings in the last five minutes and two in the five before, which the plan's
  settled rule needs. With ten-minute windows 180 of 257 do. Wet runs were read about every minute.
- 17 of 217 rained-on wet runs do not step upward throughout.

Changes, each with its reason, fixed here:
1. The dry run's plateau is the mean over its last TEN minutes, and "settled" compares that with the
   ten minutes before (still under 5% of the rate). Reason: reading density. The stepped rates of the
   wet run keep the five-minute window.
2. A run must start between 50 and 80 mm an hour, and the wet run's first rate must be within 10% of
   the dry run's. Reason: the base rate is not always 65. Half-way and onset levels already scale
   with the rate.
3. Test C's top step is the settled step with the HIGHEST rate, as the plan's words say; the code
   had taken the last step in time. Reason: 17 runs are not stepped upward throughout.
4. The pause is not recorded, so test B assumes 25 minutes, as the plan already provides.
5. Resampling is by the table's 26 site names.

The plan as first written (five-minute windows, 57.5 to 72.5, last step) is run as well and reported
beside the adapted rules. On made-up experiments built like this table (`rain_madeup_v5_like_table.txt`)
the plan as written mostly returned "cannot say"; under the adapted rules test C read the plain law
and the patchwork as "rises", textbook soil as "does not rise" or "cannot say", and the two-store
world as "undecided" or "does not rise", with no wrong-direction verdict at a 5% rate error; test B
never read "memory outlasts it" in the plain-law world.

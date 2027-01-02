# Check of the rain-plot run (independent checker, agent-written, 12 November 2026)

Inputs: `raw/rain_data/*.csv` (sha256 of the table 6db82e5c...), `notes/RAIN-TEST-PLAN.md` (8d84f8c9..., matches the second
set of hashes in `rain_frozen_hashes.txt`), `tools/rain_test.py` (8bdee853...), `tools/rain_run.py` (81a78917...),
`notes/rain_result.txt`, `notes/rain_result_posthoc.txt`. My own code is in `tools/check_rain/` (`mine.py` is a reader and
measurement written from the plan's words; it does not import the author's files. `posthoc2.py` and `posthoc3.py` import
the author's reader only to try to rebuild the post hoc number). Each item is marked RAN, READ or ARGUED.

## 1. Errors that change a reported number or verdict

**1a. The post hoc number does not reproduce, and no script for it is on disk (RAN).** The post hoc note reports a rise
inside the wet run of about 8.8 mm/h, an index of about 0.18 from 65 runs, and 130 usable runs. Nothing in the scratchpad
produces those lines. I tried eleven plausible definitions: with or without a paired dry run, with or without the 5% to 95%
floor, with or without matching first rates, a 5- or 10-minute window for the first step, the highest or the last settled
step. The closest one (one rained-on wet run, first step at 50 to 80 mm/h settled on the wet-step rule, highest settled
step at 140 or more) gives 131 to 141 runs at 20 sites. The medians of the rate taken in match the note: 32.0 at the first
step and 36.4 to 37.0 at the top. But the median rise is **5.9 to 6.7 mm/h**, not 8.8. The index is **0.08 to 0.09 from
67 to 70 runs**, not 0.18 (site-resampling range about -0.06 to 0.34). Using a 10-minute window for the short first wet
step drops the rise to about 0 mm/h, so the figure also depends on the window. Statement (d) should not go out as it
stands. Either the script is recovered and rechecked, or the number is recomputed under a written definition. "About a
fifth of what the law predicts" should become "under a tenth, and not clearly above zero", unless a checked script says
otherwise.

No other reported number or verdict is wrong. Everything else below is a matter of wording, or confirmed.

## 2. Things to say more carefully

**2a. The test C index sits near zero, but its anchor mixes "wetted" with "faster rain" (RAN, ARGUED).** The rise is the
rate taken in at the wet run's top step minus the rate taken in at the dry plateau. But the same data show the plot takes
in less in the wet run even at the base rate: the plateau gap is +0.11, about 7 mm/h at 65. The plan itself says the wet
step's plateau is biased low by an operator who ends it early, and the gap is positive anyway, so the true gap is if
anything larger. So part of any rise is cancelled by the wetting before the rate goes up at all. With the wet run's own
first step as the anchor (and the plan's other rules kept), the index is 0.20 from 32 experiments (range -0.11 to 0.62),
and the verdict becomes **"undecided"**, not "does not rise". Statement (a) is right under the planned rule. Statement (b)
should name this concretely: the record shows the change between runs and does not merely allow it.

**2b. The verdict is near the edge of what a 5% rate doubt allows (RAN).** Scaling every top rate gives a median index of
-0.48 at 0.90, -0.30 at 0.95, -0.11 at 1.00, +0.13 at 1.05, +0.31 at 1.10, +0.51 at 1.15 and +0.98 at 1.30. A 10% error
upward would make the verdict "undecided". The law's value of 1 needs recorded top rates about 30% too low. Say that the
verdict holds against a 5% calibration error, not a 10% one. (The plan already says calibration cannot be checked.)

**2c. The 74 mm/h base-rate experiments pull the median down (RAN).** In the 11 test-C experiments with a dry base of 70
to 78 the median index is -0.37. Without them it is -0.00 (44 experiments). The verdict is still "does not rise" without
them. These experiments come in only because of Addendum A's wider base range.

**2d. Statement (c): only the plateau gap points cleanly to "takes in less once wetted" (ARGUED, RAN).** A second run that
reaches half-way sooner (ratio 0.78) is also what the plain law predicts from a store that survives the pause. The law's
own prediction is a ratio about 0.14 lower than observed (the leak gap is +0.14, range 0.06 to 0.26), so "quicker" is not
by itself a sign of hardening. The plateau gap (+0.11, range 0.08 to 0.14, 73 experiments, positive for burned and
unburned plots alike) is the cleaner sign. Under the law's "one rest" it should be about zero, or negative because of the
early operator.

**2e. Statement (f): say what the 55 are (RAN).** 55 of 276 experiments at 14 of 23 sites is correct. Where the rest went:
74 have no single dry run plus rained-on wet run (55 of them had water fed from the top), 84 dry runs did not settle,
18 failed the base-rate rules, 12 failed the 5% to 95% floor, 1 had no settled step at 140, and 25 had a predicted rise
under 15 mm/h. That last floor keeps the more porous plots, so test C speaks for plots that send back little at the base
rate. Burned and unburned give the same verdict (indices -0.10 from 24 experiments at 6 sites, and -0.16 from 31 at 11).

**2f. The medians are "upper medians" (READ, RAN).** For an even count the code takes the higher of the two middle values.
For the rise (80 experiments) the true median is 0.90 mm/h, not 1.17. Nothing else changes, because the other counts are odd.

**2g. Addendum A says resampling uses "the table's 26 site names". The code uses 23 (READ, RAN).** The 26 raw names include
a blank and two names with a trailing space ("Ta ", "Wi "). Stripping them gives 23 real sites, and no experiment key
changes when the spaces are removed. The run is right. The addendum's sentence (and its "277 experiments at 26 site
names", which counts the one stray row) should be corrected.

**2h. The runoff values look held, not read afresh (RAN).** 45% of consecutive positive runoff readings during rain are
exactly equal (for example 19, 19, 19, 19 and then 46, 46, 46). After a rate change, runoff often keeps the old value for
one reading. The "settled" tests are therefore easy to pass, and the readings may be step values written from a chart
rather than independent readings. This does not move the medians, but it does weaken what "settled" means. It is worth
one sentence.

## 3. What I confirmed

- **Reader (RAN).** I wrote my own reader with blank rows dropped, keys of (site stripped, plot, year, month, day), and a
  run treated as fed from the top if any Run-on cell is a number above zero or a label rate1 to rate6. It gives the same
  counts as `rain_result.txt`: 276 experiments at 23 sites, 257 DRY, 217 rained-on and 55 top-fed WET, 72 and 10 WET2, and
  one row with a condition but no label. No two raw site spellings merge into one key. No run is split across separate
  blocks of the file, and no run has two time-zero readings. No experiment has mixed N and B. Five sites have N in some
  years and B in others, and "burned" is per experiment, which is right. 62 wet runs switch to top-fed water part-way; the
  whole run is left out, as the plan says. No dry run uses Run-on. "NA" and blank values are dropped (5 rows with a
  missing time, 1 with a missing rate or runoff). Nothing else is dropped silently.
- **Two reader quirks, harmless here (RAN).** (i) Sorting by time moves typos: one wet run has 35, 27, 38 (27 is probably
  37), and two others have recession times out of order. Those experiments are excluded for other reasons. (ii) The rule
  "a zero rate between rain is a recording gap" is sometimes wrong: in some runs the rain really stopped and runoff fell
  to zero for minutes (for example a dry run with rain off from 31 to 37 minutes). 39 experiments have such a reading,
  8 of them among the 55. Leaving all 39 out gives an index of -0.10 from 47 experiments, so the verdict does not move.
- **Test C numbers (RAN, own code).** Index median -0.108 (range -0.237 to 0.101) from 55 experiments at 14 sites. At 5%
  lower, -0.295; at 5% higher, +0.130. Rise median 0.90 (upper median 1.17) from 80 experiments at 18 sites. Plateau gap
  +0.110 from 73 experiments at 16 sites. Speed ratio 0.777 from 37 experiments at 14 sites. 100 dry runs gave a plateau
  share. Every exclusion count matches the report. The verdict "does not rise" follows the plan's rule: all three ranges
  have an upper end below 0.35.
- **Robustness of C (RAN).** Rise index median, and the verdict:

  | Variant | Index median | Verdict |
  |---|---|---|
  | As run | -0.11 (n=55) | does not rise |
  | No settled requirement | -0.16 (n=87) | does not rise |
  | Last settled step instead of the highest | -0.11 (identical) | does not rise |
  | Base 70 to 78 left out | -0.00 (n=44) | does not rise |
  | Unburned | -0.16 (n=31) | does not rise |
  | Burned | -0.10 (n=24) | does not rise |
  | Experiments with a mid-run zero rate left out | -0.10 (n=47) | does not rise |
  | Top step's runoff above the rain rate left out | -0.11 (n=54) | does not rise |
  | Wet run's own first step as anchor | +0.20 (n=32) | undecided |
  | Five-minute dry windows | no index | cannot say |

  The last row is the plan as first written, which the report also shows. "Last five minutes where readings allow" would
  need the five-minute settled rule, which only 32 dry runs can meet, and that leaves too few to compute.
- **Ten experiments by eye (RAN; every fifth of the 55).** The dry plateaus the code picks are the flat tails. The wet step
  boundaries fall where the recorded rate changes, and the top step chosen is the 160 to 181 step, with runoff flat over
  its last five minutes. What could mislead:
  - Dry runs often have their last rained-on reading at 25 or 35 minutes and the next at 45, marked as rain off. The
    ten-minute window then rests on one or two readings.
  - The first wet step is often short (9 to 21 minutes) and still rising at its end, so a plateau taken from it reads low.
  - In one run the runoff dropped to zero part-way while rain went on.
  - In one run (index -2.6) the top step's runoff, 183 mm/h, is above the recorded rain rate of 174. That is a rate or
    runoff recording error; leaving it out changes nothing.
  - No dry run among the ten was still climbing at its end. No wet run started while the dry run's runoff was still
    flowing; every wet run starts from zero runoff.
- **Test B "undecided" (READ, partly RAN).** My speed ratios match exactly, so the inputs to the leak gap match. I read the
  law's prediction formula but did not rederive it independently.

## 4. Addendum A (ARGUED)

From the plan and `rain_structure.txt` alone, all four changes can be explained by structure:
- Rule 1 (ten-minute windows) follows from the reading counts on structure lines 21 and 40 (32 against 180 of 257).
- Rule 2 (base 50 to 80, with matched first rates) follows from lines 19 and 23.
- Rule 3 (the highest step) follows the plan's own words and line 22. It makes no difference to any number.
- Rule 4 (assume a 25-minute pause) is already in the plan.

The 50 to 80 range is wider than the observed 57 to 76 needs, but nothing between 76 and 80 or between 50 and 57 is used,
so the width does not matter. The one choice that matters to the outcome is letting in the 74 base rate (2c). It moves the
median down but not the verdict. Without rule 1 test C cannot be computed at all, so there was no "result in view" to
steer toward. What the evidence cannot show: the plan, `rain_run.py`, the result and the hash file all carry the same
modification time (17:39:15), and the addendum cites a file written at 17:38:38. The plan text from before the addendum
(hash f4a8dd62...) is not on disk. So the order of writing cannot be confirmed from the files, only from the author's
account.

## 5. Interpretation, statement by statement

- (a) Supported under the planned rule (-0.11 against 1). Add that it holds against a 5% rate doubt but not a 10% one, and
  that with the wet run's own base as anchor it becomes "undecided" (+0.20).
- (b) Supported. Strengthen it: the record itself shows that the plot changed between the runs (plateau gap +0.11).
- (c) Half supported. The plateau gap is a fair sign of "takes in less once wetted". The quicker second run is not, since
  the plain law also predicts it.
- (d) Not supported as written. It does not reproduce (about 6 mm/h and 0.08, not 8.8 and 0.18). Fix it or drop it.
- (e) Supported as reported, from matched inputs.
- (f) Correct. Add that the 15 mm/h floor keeps the porous plots, and that runoff values look held rather than read
  afresh.

## Not checked

The law's speed-up formula, and test B's verdict, recomputed from scratch. The made-up-experiment files. The
site-resampling ranges beyond a spot match (mine differ in the third decimal because the random draws come in a different
order). Any third (WET2) run. The data paper itself. Whether the held runoff values come from the original recording or
from transcription.

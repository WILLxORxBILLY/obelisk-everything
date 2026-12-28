# Rain-plot test: the plan, written before any data (agent-written, 12 November 2026)

Authority. Question put to Will: "Go ahead with the rain-plot test: a written plan first, then one
0.9 MB public-domain file?" His answer: the reply button labelled "Yes, plan it first" (a click, not
typed words). Read narrowly: write and check the plan; the file is not downloaded until the plan has
been checked and he has seen which files, by name. Nothing here adopts anything. Nothing goes into
the repository or to the lead session. No file of the dataset has been downloaded or opened.

## 1. The record

Rain applied by a rainfall simulator to 12 square-metre rangeland plots in Arizona and Nevada, 2002
to 2013: 272 experiments at 23 sites. Each experiment: a "dry run" of 45 minutes at 65 mm an hour;
a 45-minute pause; a "wet run" that starts at 65 mm an hour and is raised (typically to 100, 125,
150, 180) each time runoff has been steady for at least five minutes. About a fifth have a third
run. Runoff is read at a flume through each run. Six sites had burned. (Data paper: Polyakov and
others 2018, read in part; the dataset's landing page, read.)

In the theory's words: the place is a plot; what arrives is rain at a set rate; what is sent back is
runoff; what is taken in is the rest; the store is water the plot has taken in.

## 2. A correction to what I told Will

I said the first comparison would be "kept against merely arrived": plots get the same first dose,
differ in how much they kept, and the change in the share sent back should grow with the depth kept.
That comparison does not work, and I withdraw it. How much a plot kept is not set by anyone; it is
an outcome of what kind of plot it is. Plots that keep more are more porous plots, and they send
back less in both runs for that reason. Shares are also bounded, so a plot that sent back little has
more room to rise. The comparison would repeat the encyclopedia test's mistake with "which place"
in the role of "who arrives". This record cannot separate kept from merely arrived. What it can do
is below.

## 3. What the plain law says about this record, with nothing left free

The plain law (the store record's first item): the share sent back is the store's level; the store
rises with what is taken in and leaks at a fixed rate. Under a steady rain rate I it settles at one
level from any start, and the rate taken in at rest is I / (1 + I/m) for one number m per plot.

Four questions, in this order. Each can come out against the plain law.

- **Q0. Does the plot remember the first dose at all?** Measure: the time for runoff to reach half
  its plateau at 65 mm an hour, wet run over dry run. Below 1 means the wet run got there sooner.
  If there is no memory, the "store" has nothing to do in this record and Q1 and Q2 are empty.
- **Q1. One rest from every start.** The plain law says the plateau share sent back at 65 mm an
  hour is the same from a dry start and from a wet start. Measure: wet-run plateau share minus
  dry-run plateau share. A wet start that sends back clearly less is the mark of ground that takes
  in more once wetted (two resting states become possible); clearly more is slow hardening beyond
  the plain law.
- **Q2. One forgetting rate.** In the plain law the speed of settling and the plateau fix the leak:
  leak = settling rate x (1 - plateau share). So the dry run alone predicts how much of the store
  survives a 45-minute pause, and so how much sooner the wet run should reach half its plateau.
  Measure: observed speed-up minus predicted speed-up. If the wet run is much quicker than
  predicted, memory outlasts the leak the rise implies: more than one rate is at work.
- **Q3. The rest curve across rain rates.** Three one-number curves for the rate taken in at rest,
  fitted to the steps of the wet run by least squares, each with one free number:
  a fixed capacity (min(I, c)), which is ordinary soil physics; the published patchwork curve
  c(1 - exp(-I/c)), which needs no store; and the plain law's I/(1 + I/c). Compared by root-mean-
  square error, experiment by experiment. First, without any curve: does the rate taken in rise
  with the rain rate at all?

## 4. Definitions, fixed now

- Runoff in mm an hour = litres a second x 3600 / 12.2 (the plot is 6.1 m by 2 m). If the table
  gives another unit the reader converts it and the conversion is written down before outcomes.
- A step is a stretch of readings at one applied rate (a new step starts when the rate moves more
  than 10% from the step's running mean). The first step of a run must be within 7.5 mm an hour of 65.
- Plateau: the mean runoff over the last five minutes of a step, with at least two readings there.
- Settled, dry run: the last five minutes differ from the five before by less than 5% of the
  applied rate. Settled, a stepped rate: no drift of more than 8% of the rate inside its last five
  minutes, and the step lasted at least five minutes.
- Time to half: minutes from the start of the step until runoff first reaches half the plateau,
  straight-line between readings.
- Q1 uses experiments where both the dry run and the wet run's first step settled. Q0 and Q2 use
  experiments where the dry run settled and its plateau is at least 5% of the applied rate. Q3 uses
  wet runs with at least three settled steps and runoff at the top step.
- Left out: wet runs where water was fed in at the top of the plot instead of rained on; runs with
  missing rates; the superseded version of the table.
- Uncertainty: the median over experiments, with a 90% range from resampling whole sites 2,000 times.

## 5. Rules for the verdicts, fixed now

| Question | Verdict | Rule |
|---|---|---|
| Q0 | remembers | median ratio at or below 0.90 and the range below 1 |
| Q0 | no memory seen | range inside 0.90 to 1.10 |
| Q1 | same rest | range inside -0.08 to +0.08 of the applied rate |
| Q1 | wet start sends back more / less | range excludes 0 and the median is at least 0.08 away |
| Q2 | matches | range inside -0.20 to +0.20 |
| Q2 | memory outlasts it | range below 0 and median at or below -0.20 |
| Q3 | rises with the rain rate | range above 0 and median gain at least 5 mm an hour from the first step to the last |
| Q3 | a curve fits best | its error is lower than each rival's, with the range of the paired difference excluding 0 |
| Q3 | curves not compared | no clear rise with rate (unless the fixed capacity beats both curves) |
| any | undecided | otherwise. I would rather report this than stretch. |

Exploratory only, no verdict: the same quantities for burned against unburned plots; the third run
where there is one; whether the dry run sends back more in its first 15 minutes than at its plateau.

## 6. Order of work, so that nothing is chosen after seeing an outcome

1. Download two files only (section 9). Read the 5 kB data dictionary.
2. Look at structure only: column names, units, how runs are labelled, how often runoff was read,
   how many experiments have each kind of run, missing values. No outcome is computed.
3. Write the reader that turns the table into the code's input. If section 4 needs a change to fit
   the table (a unit, how steps are marked), write the change down, with the reason, before step 4.
4. Run `tools/rain_test.py` once. Report every verdict, including "undecided" and "cannot say".
5. Independent check of the reader and the run.

## 7. How the rules did on made-up experiments (12 repeats of 272 experiments at 23 sites)

| Made-up world | Q0 | Q1 | Q2 | Q3 curve | Q3 rises |
|---|---|---|---|---|---|
| The plain law | remembers 11, undecided 1 | same rest 12 | matches 12 | plain law's curve 12 | rises 12 |
| Textbook soil (capacity falls as water accumulates, no leak) | remembers 12 | same rest 12 | memory outlasts 12 | fixed capacity 12 | does not rise 12 |
| Fixed patchwork, no store, puddles only | no memory 12 | same rest 12 | matches 12 | patchwork curve 12 | rises 12 |
| Plain law plus a slow store that hardens the plot | remembers 12 | same rest 12 | memory outlasts 11, undecided 1 | not compared 12 | does not rise 12 |

What this shows and does not:
- The rules tell the four worlds apart, and the plain law is the only world that passes Q1, Q2
  and Q3 together with memory present.
- **Q1 is weak.** Every world read "same rest", including textbook soil, where the truth is a small
  rise. Q1 can only catch large gaps (0.08 or more): ground that takes in much more once wetted, or
  strong slow hardening.
- The made-up experiments are mine. Readings every 1 to 2.5 minutes with noise of 2 mm an hour, and
  a simulated operator who raises the rate after five steady minutes, are guesses. Real readings may
  be sparser or noisier, and then more verdicts will be "undecided".
- Rules were adjusted on these made-up runs (the settled tests, the 0.08 band, the guard on Q3).
  They are frozen from here.

## 8. What the outcomes would and would not mean

- All of Q1 to Q3 for the plain law, with memory present: on this record the plain law describes a
  real boundary it was not built for. It would not show that only kept water matters (section 2).
- Q2 "memory outlasts": a single store with one leak is not enough here; the record needs more than
  one rate. This is what I expect, from soil physics and from the scout's finding that one
  forgetting rate fits nowhere it was measured closely.
- Q3 "patchwork curve" or "plain law's curve": both are levelling curves. A levelling curve at rest
  can come from a fixed patchwork with no store, so Q3 by itself never proves a store.
- Q3 "fixed capacity" or "does not rise": the rate taken in does not depend on the arrival rate
  here, against the plain law's rest curve. Because rates are always stepped upward, hardening
  during the run pushes this way too, so this outcome is ambiguous between the two.
- Q0 "no memory seen": this record has no store to speak of on the scale of 45 minutes.
- None of it bears on the encyclopedia result, and nothing is adopted either way.

## 9. The files (not yet downloaded)

From the dataset "Rainfall simulation experiments in the Southwestern USA using the Walnut Gulch
Rainfall Simulator", doi 10.15482/USDA.ADC/1358583, licence shown on the page: U.S. Public Domain.
- `Rainfall simulation (R11272017).csv`, 923.76 kB: the corrected table of rain, runoff, sediment
  and flow velocity.
- `Data dictionary.csv`, 5.27 kB: the meaning of the columns. Needed to read the table; my question
  to Will named only the first file, so this one is named here for him to see.
Not wanted: the site photographs (2.36 GB), the map (50 MB), the superseded table, the cover table.

## 10. Limits, stated before the data

- Soil wetness was not measured; what was taken in is "applied minus runoff".
- One pause length. Forgetting is tested only as consistency (Q2), not measured.
- Rates are always stepped upward, so rain rate and time in the run cannot be separated.
- Plots at a site share soil and weather; resampling whole sites allows for that, with 23 sites.
- The plain law has no delay before runoff begins; real ground has one (puddles fill first). Q2
  charges that delay to the plain law, which is fair to the law as written but should be said.
- A published study on 19 runs at plots of this kind already found the rate taken in rising with the
  rain rate and fitted the patchwork curve. Q3's "rises" would be a replication, not a discovery;
  the contest between the two curves is the new part.

## 11. Go-ahead for the two files (recorded 12 November 2026, agent-written)

Question put to Will: "Once the check is in and its fixes applied, download the two named files
(924 kB and 5 kB)?" His answer: the reply button labelled "Yes, after the check" (a click, not typed
words). Read narrowly: the two files named in section 9 and no others, and only after the
independent check of this plan and its code has reported and its must-fix items are applied.

# Review of the rain-plot test plan and code (agent-written, 12 November 2026)

Independent review of `notes/RAIN-TEST-PLAN.md` and `tools/rain_test.py`. No dataset file was downloaded or opened. No network was used. The author's files are untouched. All experiments ran on copies in `tools/review_rain/`: `rt.py` (an unchanged copy of the code), `gen2.py` (the author's generator with added knobs), `battery.py`, `thresh.py`, `q3.py`, `edges.py`, and the output `battery_out.txt`. Tags: RAN = I ran code that shows it; READ = I read it in the plan or code; ARGUED = reasoning only.

## Must fix before the data are opened

1. **The plain world's "remembers" is an artefact, and so is part of its Q2 and Q1. (RAN)** Under the real protocol the wet run's first step ends when runoff has been "steady" for five minutes. That is earlier than the dry run's 45 minutes, so the wet plateau is measured before it settles. The wet run's half-level is then too low and is reached too soon. In the author's own plain world, with almost no noise and no flume lag, the store forgets almost fully during the pause: the predicted speed ratio is 0.99. The observed ratio is 0.83, which reads as "remembers". Fix tried: take the wet run's half-level from the dry plateau, since the law says there is one rest. The observed ratio then becomes 1.007 and the leak gap +0.03. With low runoff shares (m about 400) the artefact is larger: ratio 0.60, leak gap −0.40, which reads as "memory outlasts it". The same truncation explains the steady −0.03 offset in Q1 in every world. Section 7's claim that the plain law "remembers 11 of 12" therefore rests on this artefact.
   Repro: `gen2.gen("plain", 0, e, e%23, dict(m_sd=0.01, noise=0.01, lag=0.05))` for 40 experiments. Compare the median `speed_ratio` with the median `speed_ratio_predicted`.
2. **Q3 is decided by settling artefacts, not by the shape of the curve. (RAN)** Noise-free plain-law data with low shares (m about 400) give "patchwork curve fits best". The exponential was better in 30 of 30 experiments. When each step is held 30 minutes or more, the hyperbola is better in 29 of 30. The same flip happens with slow settling (k from 0.03 to 0.10 a minute): the patchwork curve wins even with 30-minute holds, because the 8% test in the last five minutes misses a slow approach. Q3 also has no minimum size for "fits best". With about 270 experiments, a median RMS difference of 0.1 to 0.3 mm/h already wins. Fix: require a minimum difference, check that the steps really settled (for example, fit each step's approach and use its asymptote), and run the contest on the author's worlds with the share and the settling speed spread widely.
3. **There is no time origin. (RAN, READ)** `t_half` counts from the step's first reading, not from the start of rain. It returns 0 when the first reading is already above half. Repro in `edges.py`: if readings start at minute 10, the time to half comes out as 0.5 minutes. With readings every 5 minutes, every Q0, Q1 and Q2 verdict was "cannot say" in all worlds. Rainfall-simulator tables often start timing at the onset of runoff and record the time to runoff separately. Pin this before the data: which column is time zero, and whether the time to runoff is added.
4. **Q1 counts plots with no runoff, or all runoff, as exact agreement. (RAN)** Zero runoff in both runs, or runoff equal to the rain, gives `rest_gap = 0.0` and is used. Q0 and Q2 have a floor of 5%; Q1 has none. This pulls Q1 toward "same rest". Use the same floor, and a ceiling.
5. **The pause and the run lengths are fixed constants. (READ)** `PAUSE = 45` is used whatever the real gap was. The prediction is sensitive to it through `exp(-lam*PAUSE)`. Use each experiment's recorded gap, or state that it is not recorded.
6. **The reader rules that turn the table into runs are missing. (RAN)** These were found in `edges.py`:
   - A missing runoff value crashes `plateau` with a TypeError.
   - A missing or zero rain value in mid-run silently splits the run. The "dry plateau" is then taken at minute 20.
   - Readings out of time order change the plateau silently (28.5 against 30) and give a wrong time to half.
   - Two runs labelled "wet" make the code take whichever is listed first, so a third run can be used as the wet run.
   Pin these: sort by time, reject missing values, map run labels explicitly, and decide whether to use the nominal or the measured rain rate.
7. **A 10% error in the applied rate decides Q3. (RAN)**
   - Rates recorded 10% high: the textbook-soil world goes from "fixed capacity, does not rise" to "rises; patchwork curve fits best". The plain-law-plus-hardening world goes to "the plain law's curve fits best", a pass it does not deserve.
   - Rates recorded 10% low: the plain law goes to "no clear rise" or "undecided", a fail it does not deserve.
   The plan must say where the rate comes from, and Q3 should be checked against that uncertainty.

## Should say in the plan

- **The derivations are right. (ARGUED)** Leak = settling rate × (1 − plateau share) holds, because the settling rate is κI+λ and 1−s* = λ/(κI+λ). The speed-up formula 1 + log2(1−x), with x = s(start of wet run)/s*, is right, including the term for an unsettled dry run (1 − e^(−kT)). That term is close to 1 anyway, because only settled dry runs are used. "One rest from every start" is right: the equation is linear with one stable point. The rest intake I/(1+I/m) is right. What the code measures does not match the derivation (finding 1): it assumes runoff jumps to I·s at once, with no ponding, no lag and a fully settled step.
- **Q0 cannot count against the plain law. (ARGUED, RAN)** Fitted to a typical dry run, the law itself predicts almost no memory after 45 minutes. For example, with a time to half of 5 minutes and a share of 0.5, about 4% of the store survives. "No memory seen" is then the law's own prediction, not "the store has nothing to do". Section 3's line "each can come out against the plain law" is false for Q0.
- **Q1 has no power. (RAN)** Every world reads "same rest", including all the extra worlds below, except when the operator raises the rate early. A Q1 pass should carry no weight in section 8.
- **Some simple worlds give the plain law a fail or a pass it does not deserve. (RAN, 3 repeats each; full output in `battery_out.txt`)**
  - Hollows of 2 mm that stay full through the pause:
    - plain law: "memory outlasts it" 3 of 3, a fail it does not deserve;
    - patchwork with no store: "remembers" and "memory outlasts it" 3 of 3.
  - Hollows that drain in the pause: the plain law gets "patchwork curve fits best" 3 of 3 and Q1 "undecided".
  - Flume lag of 4 minutes, or a 2-minute transport delay: Q0 for the plain law goes to "undecided" or "no memory seen".
  - Low shares (m about 400): plain law "memory outlasts it" and "patchwork curve fits best", 3 of 3.
  - High shares (m about 12): "does not rise" and "not compared". The law itself predicts a rise of only about 1 mm/h there, so the 5 mm/h bar is not the law's prediction, and section 8's reading "against the plain law's rest curve" does not hold.
  - Noise of 8 mm/h: the Q1 sample falls from about 240 to about 45 and Q2 is "undecided". Readings every 5 minutes: every verdict is "cannot say".
  - Operator raises the rate after 2 to 3 minutes: the plain law gets Q1 "wet start sends back less" and Q2 "memory outlasts it". Patchwork with no store gets "remembers" with a ratio near 0.
  - Slow settling: plain law "memory outlasts it" and "patchwork curve fits best".
- **The thresholds sit just outside the made-up outcomes. (RAN, 2 repeats, each threshold halved and doubled)**
  - Doubling the Q0 band (0.10 to 0.20) turns the plain world into "no memory seen".
  - Doubling the Q2 band (0.20 to 0.40) turns textbook soil and the hardening world into "matches"; their medians are −0.25 and −0.21.
  - Halving the Q0 band makes patchwork "undecided" in 1 of 2 repeats.
  - Q1's 0.08, the 5 mm/h rise and both settled thresholds changed nothing in the four worlds. That is because the four worlds never come near them.
- **The curve contest, beyond findings 2 and 7. (RAN, ARGUED)** With the author's noise model, the hyperbola and the exponential stay separated up to noise of 6 mm/h. At 8 mm/h they are not separated in 2 of 3 repeats. Noise is not the main threat; settling and the rate scale are. Steps that always go upward with ponding or sealing push the fit toward the curve that flattens sooner (the exponential, or the fixed capacity). The guard is lopsided: a fixed capacity can win without a rise, but a levelling curve cannot. That is defensible, but say so.
- **Statistics. (READ, RAN)** `boot` is correct: a percentile bootstrap of the median over whole sites, using the upper middle value for an even count. The "90% range" is a confidence interval for the median, not a spread of plots; say so. With 23 sites a percentile bootstrap tends to give too narrow an interval (ARGUED). The median of paired RMS differences describes the typical experiment, not the size of the difference. Add a sign count. The seed for the real run is not pinned: fix it.
- **Filtering selects on the outcome. (RAN, ARGUED)**
  - "Settled" with noise drops 80% of the Q1 sample.
  - A `t_half` of 0 drops fast-rising dry runs.
  - The 5% floor drops porous plots.
  - Report counts for each filter alongside each verdict.
- **The kept-against-arrived withdrawal is right for comparisons between plots, but "cannot separate" is too strong. (ARGUED)**
  - Within the law, κI(1−s) is both "κ × rate kept" and "arrival × room left", so the question needs a rival law written out.
  - One design within this record: at each wet step the law predicts a settling rate of κI+λ = λ(1+I/m). The step response should get faster with the rain rate, with λ and m fixed by the dry run and by Q3. A gain that does not shrink with the store predicts a speed that does not depend on I.
  - Repeat experiments on the same plot under different antecedent wetness hold the plot and the dose fixed while the amount kept varies. That is observational, but it is free of plot type.
- **What could still be chosen after seeing the data. (READ)**
  - In step 2, looking at "structure" exposes the runoff columns.
  - In step 3, the reader is written after seeing the table, and the items in finding 6 are open choices.
  - Also not pinned: the seed, NBOOT, which rate is used, the time origin, the pause, how repeated runs on one plot count, and the plot area (12 m² in section 1, 12.2 in section 4).
  - Add a rule that nothing is rerun after a crash or a "cannot say" except to fix a reader bug, logged.

## Not checked

The real record's columns, reading interval, rate source and run labels (not opened by design). Whether the hedged soil-physics claims in sections 8 and 10 are right. Burned against unburned, and the third run. Coverage of the site bootstrap with 23 unequal sites (argued only). The `fit_one` fixed-capacity search was checked against brute force on one case only (it matched).

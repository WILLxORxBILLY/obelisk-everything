# Blur study: the cheapest first step (tracker #50; SCOPE §7 question 1; addendum tracker #58)

```text
tracker: #50 (design), #58 (addendum A)   owner: quintus-prime   reviewer: starscream
status: a DESIGN for a study; nothing run, no model called. It answers the real-motion scope's
  question 1 ("Should we first measure how blurry the readers' placements are, before building anything
  else?") with a concrete plan. It depends on DESIGN.md (same folder) and on the simulations: v1
  (pairwise_sim.py, run at afc0601; RESULTS.md) and v2 (pairwise_sim_v2.py with predictions-v2.md,
  committed at c7a6e99 and run after it; RESULTS.md §12). It uses them only to turn measured figures
  into projected blur. (Recheck R5: the earlier "NOT YET RUN" is replaced.)
needs before any call: Will's choice of how the Claude reader is run (reader protocol D1). Steps 4-5
  and the second reader's date probe also need the second model (D2). Departure needs the D7 option (the
  default text is used, labelled provisional, until Will answers); height does not. Before step 2 is
  frozen: v2's tables re-indexed by the pool's spread relative to the noise, and a rerun with the
  study's own pool shape (recheck R1; a precondition, left for the next version).
```

**What moved (for the reviewer).**
- **d5a31ad.** The version committed there was written before the simulation ran.
- **84221e6.** Carried the corrections marked **"applied after the run, from RESULTS §7"** and the
  addendum marked **"tracker #58 addendum"**.
- **This version** applies starscream's review (`review.md`, 13 findings). Every change is marked
  **"applied after review (Fn)"**. The largest:
  - **F1, F2:** the model check and the projections now refer to the v2 simulation, whose fit never uses
    s and whose pins are the protocol's own; s is read off the pin (*recheck R1:* by the pool's spread
    relative to s, see step 2).
  - **F3:** Route 2 is dropped: no motion look is read before the conversion is fixed. The call counts
    given to Will are the full ones.
  - **F4:** the sign test's window count is stated, its likely "no count" and the widening are written
    in advance, and "against" has its own test.
  - **F5:** pinning is fully specified.
  - **F7:** order and length stops.
- **The recheck** (`review.md`, "Recheck", R1–R5) is applied in wording and tables only, marked
  **"recheck Rn"**:
  - **R1:** the pin table is read by spread/s, and a narrow pool gives NO PROJECTION; the rerun with the
    study's own pool is a precondition to freeze.
  - **R2:** the question to Will carries the four-rules consequence and the 16-comparison costs.
  - **R3:** the two pin results are labelled as declared consequences.
  - **R5:** the header.

## 1. What it is for

To learn, for the least spend, which of three answers the real-motion line gets (SCOPE §7 question 8):
- **stop** (too blurry; "no result", and the tent stays the working default per W-031);
- **build the fine reader**;
- **in between** (only the relaxed bar, "three hundredths only with five looks in a row", is within
  reach).

It measures the parts of the blur in SCOPE §2.4 for the present reader and for a pairwise reader on the
same passages. It also measures the comparator sharpness s that the simulation needs to project the
pairwise reader's blur at a larger number of comparisons. *Tracker #58 addendum:* where the passages
allow it (Addendum A.0), it first counts whether real stands move in the directions our declared rule
requires at all (A.1).

**Asymmetry, by design.** Steps 1–3 use one reader and no paraphrases, so they measure a **lower
bound** on the blur: reader bias and wording sensitivity can only add. A lower bound can establish
"stop, too blurry"; it can never establish "good enough". A "build" verdict needs steps 4–5.

*Applied after the run, from RESULTS §7:* the simulation showed two limits.
- Steps 4–5 bound a reader's bias only to about the comparator's own error. A per-passage bias of 0.01
  under comparator errors of about 0.04 raised the two-reader difference by at most 0.002 (RESULTS §3,
  bias adversary).
- The fit bends the scale the same way in every run and for every reader (RESULTS §5; the bend is the
  prior's work, *applied after review (F1)*).

So "build" needs the bias bound itself under the bar (§5), and every blur figure is taken after pinning
(step P). (An earlier sentence here said the simulation's adversary showed a second reader seeing a
bias that one reader's runs miss. The run did not show that.)

## 2. Which passages

**No motion look is read before the conversion to cone units is fixed** (*applied after review (F3)*;
SCOPE §2.3). The direction of a cell's travel, together with the conversion, nearly picks the drawing.
The study has two possible passage sets, and which applies depends on Will (Addendum A.0):
- **Route 1, if the conversion is fixed first:** the looks of the three named stands.
- **Set B, otherwise:** the pamphlets below, which can never be motion looks.

The Route 2 of 84221e6, which read the stands' looks before the conversion was fixed and sealed only
the analysis, is **dropped** (review F3: it broke this section's own rule).

- **Set B (looks that can never be motion looks).** Every paragraph that the reader protocol's §3
  assignment rule (frozen tokeniser, keyword strict majority, 60–350 words, at most half quoted) assigns
  to **T4 (federal judiciary)** or **T1 (taxing power)**, in the collection's **stand-alone works whose
  writer has only one dated piece in the collection**.
  - Expected works: the Pennsylvania Minority's address, Luther Martin's *Genuine Information* and George
    Mason's objections. The Founding Reader's list of stand-alone works is taken from tool output at
    step 0, with a sources file and hashes, as #44 required.
  - Under the scope's default cell (writer, subject), such a writer has one look per subject, so he can
    never form a window. Each document is one look for the within-look spread.
  - T4 because it holds the scope's best motion cell, so its blur is the most relevant; T1 as the second
    because its curated debate is large. If the two pools hold fewer than 20 Set B paragraphs together,
    add T2, then T3, then T5, in that order, until 20 or all five are used.
  - If one look has more than 15 eligible paragraphs, take 15 by `random.Random(1787)` over the sorted
    unit ids.
- **Anchors (Set A).** The topics' G0 anchors from PROTOCOL §5.3. They fix departure's ends (step P)
  and give the order check.
  - T4: const-p067, bor-p07, aoc-p21.
  - T1: const-p025, aoc-p19.
  - *Applied after review (F5):* for the fallback topics, T3 uses const-p042, aoc-p03 and bor-p10, and
    T5 uses const-p004 and aoc-p08. T2 has no Confederation anchor, so it is pinned by the regression
    rule only, flagged.
- **Probes are not used.** Several probes in `probes.jsonl` are paragraphs of motion-candidate cells.
  For example, b5-p008, b6-p004 and b7-p010 are Brutus V, VI and VII on taxes: three looks of one cell.
  **Flagged for the head:** the reader protocol's own main run (#5) places those probes. RESULTS §9 puts
  this to Will, with the head's pick: fix the conversion first.

**Limits of Set B.** All its writers are on one side (Anti-Federalist), and long pamphlets may spread
more within a look than single essays. The motion protocol re-measures every part on its own looks
(SCOPE §2.5); this study only decides whether that is worth building.

**Size (Set B).** P paragraphs (expected 20–80; counted mechanically at step 0, before any call), plus
5 anchors: N = P + 5 items in two pools. Under Route 1, see A.0.

## 3. Steps, in frozen order (who reads, how many times, what is measured)

All reads are blind (PROTOCOL §7.2 script), one passage or pair per fresh call, in a frozen dispatch
order (round-robin over the pools, order within a pool by seed 1787), so a stop leaves balanced data.

**Step 0 (no calls).**
- Sources file; pool counts; blinding.
- Freeze the prompts, seeds, pools, m, the pin rules, the stops and the thresholds of §5 and Addendum A.
- Record the sha256 of the analysis script. The script never prints a look's mean position. It computes
  differences between two looks only inside the sign count of A.1 (Route 1 only), and prints only that
  count.
- Confirm that the v2 run's report exists. Its figures are this study's reference tables.
- Stop here if fewer than 12 Set B paragraphs exist in all five topics together, or (Route 1) fewer than
  2 stands with 2 or more looks.

**Step 1: the present reader, re-reads (Claude reader).** Every item read 5 times (the main read and 4
fresh re-reads) with the reader protocol's §6.1 prompt. **5N calls.**
Measures, per axis:
- re-read jitter;
- the **dither share**: the share of re-reads off the item's most common step, and whether both
  neighbouring steps occur;
- the within-look spread of the item means;
- the mean scores used to pin the scale (step P).

*Tracker #58 addendum:* it also measures the height–departure correlation of the re-read errors (A.2).
The date probe (A.3) runs alongside as separate calls. Under Route 1, **the sign count (A.1) is
computed here, before step 2, and can stop the study.**

**Pinning (step P; required).** *Applied after the run, from RESULTS §7; rules completed after review
(F5).* Each pairwise run (steps 2–5) is pinned **on its own**, before any blur figure is computed:
- **Height: PIN-R.** Fit the present reader's step-1 mean heights (h = score/10) as a straight-line
  function of the run's positions p, correcting for the noise in p.
  - The slope is b = [cov(T, p) / var(p)] / R. The reliability is R = 1 − v / var(p), where v is half the
    variance of the two independent runs' difference.
  - Plain least squares would attenuate the slope and compress the pinned scale (review F5).
  - **NO PIN** if R < 0.2.
- **Departure: PIN-2.** The topic's 1787 anchor at 0, and its Confederation anchor at the mean of its
  step-1 departure scores; pinned = target × (p − p_1787)/(p_Confederation − p_1787). **NO PIN** if the
  two anchors come out in the wrong order. PIN-R on departure is the check, and the rule for T2.
- **The pin's own error.** Because each run is pinned separately, the run-to-run difference of pinned
  positions **includes the pin's run-to-run error**: the anchors' positions, and the slope, differ
  between runs. A bootstrap over passages would miss this for the two-anchor pin, because the map does
  not depend on the passages (review F5). The part shared by both runs, the targets' own re-read error,
  is reported as calibration: the standard error of the anchor's mean, and of the regression's
  intercept and slope over the targets.
- **What pinning does and does not do.** It removes the straight-line part of the fit's bend (RESULTS
  §5; DESIGN.md §3), **not** its curved remainder.
  - Without pinning, the replicate error understated the true error by up to about three times at 2
    comparisons, where the comparison graph is disconnected; at the study's 8 comparisons, by at most
    about 1.7 times (*applied after review (F10)*; the earlier text said "up to a factor of three"
    without the condition).
  - **What v2 measured (RESULTS §12).**
    - The pinned replicate error matches the pinned true error at 8 comparisons: ratio 0.92–1.01 in
      every pool and every s. So **the like-with-like model check works**.
    - The unpinned replicate figure is unusable: it is 2 to 6 times smaller than the pinned one, because
      the empirical-Bayes fit squeezes the scale.
    - PIN-R costs almost nothing over an ideal pin. *That is a declared consequence (recheck R3):* the
      simulated present reader is unbiased, linear and dithered. A real reader's calibration enters
      PIN-R whole.
    - PIN-2 is 1.5–1.7 times worse at 8 comparisons and has a floor of about 0.05 at large m (DESIGN.md
      §4). *Also a declared consequence (recheck R3):* 0.079/√3 ≈ 0.046 from the five-read target's
      noise alone.

**Proposed after v2, for review (not applied).** v2 found three things that bear on steps 2–3:
1. **s is poorly identified by the pin's slope at 8 comparisons.**
   - At 8 comparisons, b is 0.30, 0.33 and 0.42 for s = 0.05, 0.1 and 0.2 (pools of 31 and 61): a
     fourfold change in s moves b by less than half. At 16 comparisons b is 0.15, 0.18 and 0.27.
   - The swapped-repeat reversal rate tracks s more directly: about 0.05, 0.10 and 0.18 at 8
     comparisons. But a run has only 12–24 swapped repeats.
   - Proposed: run steps 2–3 at **16 comparisons** (their cost doubles: 17.6N each, against 8.8N), or
     raise the swapped share to a quarter. Read s off both b and the reversal rate, and take the larger
     (the conservative one) when they disagree.
2. **Nearest-partner pairing breaks the fit at 8 comparisons.**
   - The empirical-Bayes loop did not converge in any adaptive run at 8 comparisons. At 16 it did not
     converge in 33 of 50 runs (pool 60) and 20 of 20 (pool 200) for the blunt reader. Up to 40% of
     those runs had no pin.
   - The study uses random pairing, which converged in 1,794 of 1,800 runs in the study regime.
   - Projections should use adaptive figures only from cells where every fit converged.
3. **Departure's two-anchor pin has a floor of about 0.05** (DESIGN.md §4). Proposed: pin departure by
   PIN-R too.

**Pairing in steps 2–5.** *Applied after the run, from RESULTS §7; made exact after review (F5, F6):*
**no pair is ever compared twice within a run.**
- Each run is a **random round robin**. The items are relabelled at random; the circle method gives
  rounds with no repeats; the rounds are taken in a random order.
- In an **odd-sized pool** the item matched with the empty slot sits out that round, so each item sits
  out once per N rounds.
- Display order is set by a fair seeded coin per comparison.
- The tenth of pairs asked again in swapped order are the only deliberate repeats. They are **excluded
  from the fit** and used for the order stop and the reversal rate.

**Step 2: the pairwise reader, height (Claude reader).** Per pool, m = 8 comparisons per item, **two
independent runs**, plus a tenth of each run's pairs asked again in swapped order. **About 2 × N × 4 ×
1.1 = 8.8N calls.**
- **The fit never uses s** (*applied after review (F1)*). It is probit in the comparator's own units,
  with an empirical-Bayes prior on positions and an order effect β ~ N(0, 1) (DESIGN.md §3). At 8
  comparisons the win graph is not strongly connected, so **the scale's spread is set by the estimated
  prior**, not by the data (review F1).
- **s is read off the pin** (*applied after review (F1); indexed by spread after recheck R1*).
  - **The measurement.** The PIN-R slope b is the size of one comparator unit in h.
  - **Why s alone is the wrong index.** The fit is invariant when positions and s are scaled together.
    So b, divided by the pool's spread, depends on the **spread measured in units of s** (with N, m and
    the pool's shape), not on s alone. The first version of this step inverted a table of b/s against
    s, which holds only for a pool spread over the whole scale.
  - **The rule.**
    1. Estimate the pool's spread σ_pool from the step-1 mean heights: their sd, with the re-read
       variance per item removed.
    2. Compute b/σ_pool.
    3. Invert v2's re-indexed table, b/spread against spread/s (RESULTS §12.2), to get spread/s, and
       then s = σ_pool / (spread/s).
  - **What the table covers.** For pools shaped like v2's, it gives spread/s = 1.44, 2.89 and 5.77 at
    m = 4, 8 and 16:
    - at m = 8, b/spread = 1.50, 1.14 and 1.06 (pool 31) and 1.46, 1.13 and 1.05 (pool 61);
    - at m = 16, 0.97, 0.64 and 0.54, and 0.94, 0.62 and 0.53.

    v2's pools are uniform over the scale, with the two anchors at 0 and 0.8.
  - **NO PROJECTION, not a wrong figure**, in either case:
    - b/σ_pool falls outside the tabulated range;
    - the pool's shape is unlike v2's.

    The second covers a **narrow pool** (for example three pamphlets on two topics, spread much less
    than the scale while the anchors stay at its ends). That pool is a different shape from anything v2
    simulated.
  - **Precondition to freeze, left for the next version (recheck R1).** Before step 2 is frozen,
    rerun v2's study-regime grid with the study's own pool as truth: the step-1 mean heights and the
    anchors where they fall. The tables must not be stretched to cover it. Until then, a narrow pool
    gives NO PROJECTION.
  - **Even inside the table, at m = 8 the sharp and middling readers are hard to tell apart:** b/spread
    1.13 against 1.05. Hence proposal 1 below (16 comparisons).
- **Measures:** s; the pinned replicate error at m = 8 and its local part (pairs within 0.05 h); the
  order effect β̂ and the reversal rate; the length control.
- **Order stop and length stop** (*applied after review (F7)*; the frozen thresholds are in DESIGN.md
  §2):
  - **STOP (order)** if the swapped repeats are answered for the other passage in 60% or more of cases,
    or if |β̂| ≥ 1;
  - **STOP (length)** if the Spearman correlation between word count and (pinned position − the present
    reader's mean) has |ρ| ≥ 0.3 with p ≤ 0.01.

  Each stop ends the pairwise steps and is reported to Will. v2 measures how often each fires on a good
  reader and on its adversary (Q12, Q13).
- **Model check (applied after the run, from RESULTS §7; corrected after review (F2)).**
  - **The rule.** The **pinned** replicate error measured at m = 8 must lie within ±25% of the **pinned**
    replicate error that v2 simulates under the same pin rule, pool size, design and m, at the inverted
    spread/s, scaled by the pool's spread (*recheck R1*): E_R,S for height, E_2,S for departure.
  - **Why it was wrong before.** 84221e6 compared a pinned measurement with v1's unpinned E_S. Pinning a
    squeezed fit undoes the shared squeeze and so **inflates** the run-to-run difference, by about
    1/slope. That is about **1.4 times** at s = 0.05, m = 8 (review F2; v1 slope 0.71). A reader behaving
    exactly as modelled would have failed the check.
  - **Like with like.** v2 reports that inflation (predictions-v2.md Q6), and the check now compares like
    with like.
  - **If the check fails,** no projection is made, and the outcome is NO PROJECTION (reported as such;
    Will is told).

*Check A (after step 2; height).* *Applied after the run, from RESULTS §7; references changed after
review (F1, F2, F6):* project from v2's **pinned** figures at the inverted spread/s, expressed as
fractions of the pool's spread and scaled by σ_pool (*recheck R1*), **not** from the measured
replicate error:
- **Small pools:** the study's pool sizes (31, 61) at m = 8 and 16.
- **Larger m:** the no-repeat projections (G2: N = 60 up to m = 32, N = 200 up to m = 128).
- **The pin's error is already included:** v2's pinned total error E_R is against the truth, with each
  run pinned on its own, so it includes the pin's own error. Nothing is added twice.
- **σ_loc and σ_bend:** σ_loc = the pinned local error E_RL, and σ_bend² = E_R² − E_RL² (the part of the
  pinned error shared by nearby passages: the pin's error and the bend left after pinning; zero if
  negative).
- **Outside v2's spread/s range, or for a pool unlike v2's in shape:** NO PROJECTION (*recheck R1*). The Fisher formula is not used, because it missed on the low
  side in the random arm (RESULTS §4).
- **The lower bound,** for each look (q its paragraph count): σ_look,low² = σ_bend² + (σ_loc² +
  σ_within²)/q.
- *Applied after review (F6):* v1's projections (RESULTS §3) came from a design with repeated pairs and
  are not used here.

**Step 3: the pairwise reader, departure (Claude reader).** As step 2 (the same pairing, fit, stops and
model check), on departure, pinned by PIN-2. **About 8.8N calls.** Departure has no cone conversion
(SCOPE §7 question 5). Step 3 therefore reports the blur in present-reader departure steps, and the
largest conversion factor c (cone heights per step) under which the lower bound would meet a hundredth.

*Check B (after step 3).* As check A, for departure, in steps.

**Step 4: wording (needs the second model).**
- One paraphrase per paragraph, written by the second model (PROTOCOL §9 step 3 wording; P writes),
  added to the pools as items.
- One more pairwise run per axis at m = 8, pinned.
- **P + 8(N + P) calls.** Measures σ_para.

**Step 5: second reader (needs the second model).**
- One pairwise run per axis at m = 8 on the original pools, pinned.
- **8N calls.**
- Measures σ_bias (assuming the readers alike) and **its 95% upper bound** (bootstrap over items,
  clustered by document, 2,000 resamples, seed 1788). The bound is roughly the comparator error at
  m = 8, and the step cannot certify a smaller bias.

*Final check.* Full σ_look² = σ_bias,up² + σ_bend² + (σ_loc² + σ_para² + σ_within²)/q per look, projected
to m = 32 from v2 (DESIGN.md §5.2, with the drift term taken from the pinned figures). *Applied after
the run, from RESULTS §7:* σ_bias enters at its upper bound.

## 4. Budget (counts, no prices)

*Applied after review (F3):* full counts for both passage sets. Nothing is left out of what is told to
Will.

**With Set B** (the conversion not fixed first; no sign test until it is):

| step | needs | calls | P = 20 (N = 25) | P = 80 (N = 85) |
|---|---|---|---|---|
| 1 present reader, 5 reads | D1 | 5N | 125 | 425 |
| A.3 date probe, Claude reader | D1 | P | 20 | 80 |
| 2 pairwise height, m = 8, 2 runs + 10% | D1 | 8.8N | 220 | 748 |
| 3 pairwise departure, same | D1 | 8.8N | 220 | 748 |
| **steps 1–3 with the date probe (Claude reader only)** | | 22.6N + P | **585** | **2,001** |
| 4 paraphrases + one run per axis | D2 | P + 8(N+P) | 380 | 1,400 |
| 5 second reader, one run per axis | D2 | 8N | 200 | 680 |
| A.3 date probe, second reader | D2 | P | 20 | 80 |
| **all steps** | | | **1,185** | **4,161** |
| *later, once the conversion is fixed: the sign test on the stands' looks (A.1), 5 reads each* | D1 | 5C | 200 | 750 |

**With Route 1** (the conversion fixed first; the study's passages are the stands' C paragraphs, C ≈
40–150; anchors for T1, T4 and T5, 7 in all; N = C + 7):

| step | calls | C = 40 (N = 47) | C = 150 (N = 157) |
|---|---|---|---|
| **steps 1–3 with the date probe (Claude reader only; includes the sign test)** | 22.6N + C | **1,102** | **3,698** |
| 4 paraphrases + one run per axis | C + 8(N+C) | 736 | 2,606 |
| 5 second reader | 8N | 376 | 1,256 |
| A.3 date probe, second reader | C | 40 | 150 |
| **all steps** | | **2,254** | **7,710** |

**If proposal 1 is taken (16 comparisons in steps 2–3; recheck R2).** Steps 2 and 3 cost 17.6N each,
instead of 8.8N. Steps 1–3 with the date probe then cost:
- **Set B:** 40.2N + P, which is **1,025** at P = 20 and **3,497** at P = 80;
- **Route 1:** 40.2N + C, which is **1,929** at C = 40 and **6,461** at C = 150.

Steps 4–5 as above, unless they are raised too.

*Applied after review (F3):* the note at 84221e6 said Route 1 costs "the same". It does not: about
twice as much, because the stands' looks are more paragraphs than the pamphlets give.

**The likely widening of the sign test** (A.1: with the three named stands the count is probably "no
count"):
- Added looks are read **once** per paragraph; their jitter is taken from step 1's re-reads.
- The cost is 1 call per added paragraph, with the number of added paragraphs counted mechanically before
  any call. Expected: a few hundred calls (tens of stands × 2–6 looks × a few paragraphs).

The rest as before:
- For comparison, SCOPE §6's blur-study class is about 290–2,880 calls, and the reader protocol plans
  about 1,235 scoring calls per reader.
- Caps per step: the count plus 15%, fixed at step 0.
- The Claude reader's calls are charged to the route Will picks (D1). The second model's writes, reads
  and date guesses are charged to the provider he picks (D2).

## 5. What the result says (frozen with step 0; thresholds in cone units for height)

- **"Stop, the stands do not move by our rule"** (tracker #58 addendum; A.1; Route 1, or later under
  Set B): the sign count says so. The precision steps are not run, or are not continued, and that is
  reported to Will.
- **STOP (order) or STOP (length)** (*applied after review (F7)*): step 2's or step 3's stop fires. The
  pairwise steps end and that is reported to Will. The present reader's figures from step 1 still stand.
- **"Stop, too blurry"** (at check A, or at check B under a declared departure conversion), if any of
  these holds:
  - the lower bound σ_look,low exceeds 0.03 for the median look at m = 32. Even the relaxed bar is out
    of reach, before bias and wording are added;
  - the within-look spread alone, σ_within/√q, exceeds 0.03 for the median look. No reader can fix
    this; the question goes back to what one moving thing is (SCOPE §7 question 2);
  - v2's no-repeat projections need more than 128 comparisons per passage for a hundredth and more than
    32 for three hundredths.

  Then: record "no result (blur)", keep the tent as the working default, report to Will.
- **"Build the fine reader"**, if all of these hold:
  - after step 5, the full σ_look meets 0.01 for the median look at m ≤ 32 in height, and in departure
    under each declared conversion, **with σ_bias at its 95% upper bound** (*applied after the run, from
    RESULTS §7*);
  - the model check passed;
  - no stop fired;
  - the anchors fall in their expected order;
  - the sign count was not "against our rule".

  Then: write the pairwise-reader protocol (DESIGN.md §10).
- **"In between"**: anything else that is not a stop. Report the figures. Will decides between relying
  on the relaxed bar, which counts only for cells with five looks in a row, and stopping.
- **NO PROJECTION**: the model check failed, or s fell outside v2's table. Report; do not project; Will
  is told.
- **The present reader's own route** (averaging coarse re-reads) is reported beside, from step 1. If the
  dither share is under 0.2, averaging cannot remove the rounding and that route is closed. Otherwise
  its projected blur at r re-reads is given.

## 6. Stops, ownership and what a stop can and cannot do

- **Order is frozen:** 0; 1 with the date probe; the sign count (Route 1); 2 with P; check A; 3 with P;
  check B; 4 with P; 5 with P and the second reader's date probe; final check.
  - *Tracker #58 addendum:* the sign count comes first among the decisions.
  - Steps 4–5 run only if no check has said "stop" and Will has chosen the second model.
- **A call cap or an outage at step k stops step k and every later step.** Each later step uses the
  earlier ones:
  - step 2 is pinned on step 1's means;
  - steps 3–5 use step 2's pools and model check;
  - the sign count uses step 1's reads.

  A step's quantities are computed only if every pool is at least 90% complete; otherwise they are
  null, never computed on the survivors (the reader protocol's completeness rule). The date probe is
  independent: a cap on it nulls only A.3.
- **Shared baseline:** step 1 is the baseline for every later step and for the sign count. If step 1 is
  incomplete, nothing later runs.
- **A stop cannot select the answer.**
  - The blur checks act only on lower bounds and can only say "stop"; nothing in steps 1–3 can say
    "build".
  - The order and length stops can only stop.
  - The sign count can stop the study. It carries no usable signature of a drawing (*applied after
    review (F4)*, which corrected "cannot carry"): all three drawings require the same signs, and only
    pooled counts are printed.
  - No motion look is read before the conversion is fixed (§2).
- **Cells read here and the later motion test** (*applied after review (F3)*). Under Route 1 the study
  reads the stands' looks before a motion protocol exists. SCOPE §5.3 row 7 requires the cell list, the
  look rule, the subject boundaries and the date rule to be frozen before looks are read. So either:
  - those are frozen before this study, or
  - the stands read here are left out of the later motion decision.

  This is the head's choice, to be made before step 0.

## 7. The question for Will (plain words; the head's likely pick last)

*Applied after review (F3, F11):* full counts for both ways, and his ruling named as the words he
approved.

> Before we build anything new for the test on real motion, shall we first measure, cheaply, how blurry
> the Claude reader's placements are?
>
> What it would do. The Claude reader would place each paragraph five times in the present way. Then it
> would be shown two paragraphs at a time and asked only which of the two is the more general claim,
> harder to check against facts; and then which of the two fits the Constitution less well. From how much
> its answers wobble we learn how finely it can tell paragraphs apart, and from that how many such
> questions it would take to know positions as finely as the words you approved: "positions known to a
> hundredth of the cone's height; three hundredths only with five looks in a row." We would also use the
> passages of the Constitution and of the Articles of Confederation that we already use as fixed points.
>
> Which paragraphs depends on your answer to the separate question of whether we first fix how the
> readers' numbers become distances on the cone.
> - If we fix that first, we can read the essays the motion test would use: Brutus on the courts and on
>   taxes, and the Federal Farmer on the size of the House. That also lets us count whether those
>   stands move the way our rule says. It costs about 1,100 to 3,700 calls with the Claude reader alone.
>   The count will probably need more essays read once each, a few hundred calls more.
>   **One consequence comes with this way** (*recheck R2*). Once we have read those essays, we may use
>   them in the later motion test only if four rules are written down and fixed before we read them:
>   which writers and subjects count as one moving thing, which essays count as looks at it, where one
>   subject ends and the next begins, and which date counts for each essay. Otherwise those essays have
>   to be left out of the motion test's answer, and they are among the best it has.
> - If not, we read only the stand-alone opposition pamphlets (the Pennsylvania minority's address,
>   Luther Martin's account and George Mason's objections). Their writers have only one dated piece each,
>   so reading them cannot sway the motion test. It costs about 600 to 2,000 calls, but it cannot count
>   how stands move.
>
> It needs your choice of how the Claude reader is run, which is still open.
>
> What it can tell us. If the placements are blurrier than three hundredths even before we add the
> second reader and reworded versions, we stop there and record "no result", and the tent stays the
> working default, as you said: "Keep the tent as the working default; let a test on real motion decide
> the drawing." If a hundredth looks within reach, we then add the second reader and reworded versions,
> which can only show more blur, before building anything. That brings the whole to about 2,300 to
> 7,700 calls on the essays, or 1,200 to 4,200 on the pamphlets. This first step can tell us to stop; it
> cannot by itself tell us to build.
>
> 1. Cheapest that can also count how stands move: fix the conversion first, then measure on the essays
>    with the Claude reader alone (about 1,100 to 3,700 calls, plus a few hundred if the count needs more
>    essays), stopping early if the stands do not move our way or the placements are too blurry.
> 2. Measure on the pamphlets with the Claude reader alone now (about 600 to 2,000 calls), and count how
>    stands move later, once the conversion is fixed.
> 3. No measurement: stop the motion test now and record "no result".
>
> If we ask each pair question with 16 comparisons per paragraph instead of 8, which tells a sharp
> reader from a middling one more clearly (*recheck R2*), the first step costs more: about 1,900 to
> 6,500 calls on the essays, or about 1,000 to 3,500 on the pamphlets.
>
> The head's likely pick: 1, with the four rules fixed before the essays are read.

---

## Addendum A (tracker #58): three measurements the study can make with its own reads

Sources:
- the assumption audit (`records/runs/20261027-assumption-audit/AUDIT.md`, tracker #52), items 1, 3
  and 5;
- the lenses advice (`records/runs/20261027-meaning-lenses/ADVICE.md`, tracker #53), §8 item 3.

The order changes: the sign count comes before any precision step.

### A.0 Where the stands come from

The sign test needs stands, meaning one writer on one subject, with two or more dated looks read in the
study. **Set B has none, by design.**

- **Route 1 (the conversion fixed before the study; the head's pick in RESULTS §9).** The study's
  passages are the looks of the stands the audit names: Brutus on the federal judiciary (XI–XV), Brutus
  on the taxing power (V–VII) and the Federal Farmer on the size of the House (II, III, VII–X). Every
  paragraph of each look is assigned by the §3 rule. The same five reads of step 1 serve both the blur
  and the count, so the count costs **no extra reader calls beyond Route 1's own** (§4: about 1,100–3,700
  calls for steps 1–3, against Set B's 600–2,000). This also meets SCOPE §5.3 row 9 ("the blur measured
  on easy paragraphs only"), by taking the blur from motion looks themselves.
- **Set B (the conversion not fixed first).** No sign test until the conversion is fixed. Then the
  stands' looks are read 5 times each (5C ≈ 200–750 calls), and the count is made.
- *Applied after review (F3):* the Route 2 of 84221e6, which read these looks at step 1 before the
  conversion was fixed and sealed only the analysis, is **dropped**. It broke §2's rule, and no sealing
  mechanism was specified.

**These three stands are a choice, not everything that exists** (*applied after review (F4)*). They are
the audit's opponents' stands, which sit far enough from the surface for the rule to predict motion.
Defenders' stands exist and are left out of the first count by this choice. Hamilton on taxes, for
example, has 5 looks and 4 windows (SCOPE §1.2 example B); it sits near the surface, where the rule
predicts little or no motion. The widening rule below takes them in.

### A.1 The sign test: do real stands move the way our rule says at all?

**Ruled (W-030, 2026-10-24), quoted from `theory/APPROVALS.jsonl`.** Will's words were "okay agreed".
The record's recorded scope reads: the law is adopted "ONLY as a declared synthetic law for driving test
worlds and experiments: it is labelled ours and is not a claim about real systems". W-031 then lets "a
test on real motion decide the drawing". The two together rest on a premise no ruling states and no
synthetic run can reach: that real stands move by our rule (AUDIT item 1). This count is the first
evidence on that premise.

**What the rule requires, from the equations (not a finding).** Under W-030's rule a lone stand moves
only inward (departure falls) and downward (height falls), under all three drawings (flow criteria
C2/C3; SCOPE §1.1), until it lands. So the signs carry no usable information about which drawing is
right. They test only whether the rule fits.

**How many windows there will be** (*applied after review (F4)*). A window is two successive looks.
- **The most:** 11 windows. Brutus judiciary gives 4, Brutus taxes 2 and the Federal Farmer on the House
  5, if all six of his letters fall in that subject and the clock is the letters' own dates.
- **Fewer, in two likely cases:**
  - the reader protocol's spot check names only Federal Farmer IX–X for that subject (SCOPE §1.2);
  - under a publication-date clock (SCOPE §7 question 3, still open), II–III (pamphlet 1) and VII–X
    (pamphlet 2) each make one look.

  Either way that stand gives 1 window, and the total is **7**.
- **What this means.** With at most 7 windows, and some of them still, the count will be **NO COUNT by
  construction** (fewer than 8 moved windows). **The widening below is therefore part of the plan, not
  a contingency.** The exact count is made mechanically at step 0, by the §3 rule and the scope's look
  rule.

**Counting rule (frozen at step 0).**
1. **A look's place, per coordinate.** Average the reads of each paragraph, then average over the
   look's q paragraphs. Height is in h (score/10); departure is in the present reader's steps. No
   conversion between the two is needed or used.
2. **Its jitter.** se² = Σ_paragraphs (read variance) / (reads · q²). For a paragraph read once
   (widening), use the pooled read variance from step 1.
3. **A window**, on each coordinate:
   - **falls** (inward, or downward) if Δ < −t;
   - **rises** (outward, or upward) if Δ > +t;
   - **still** otherwise.

   **t = max(1.96 √(se₁² + se₂²), one step / min(q₁, q₂))**: one step is 0.1 h for height and 1
   departure step. *Applied after review (F4):* the floor was half a step, which let a one-step change
   of a single paragraph count when q = 1. Now a change of one step in one paragraph never counts, at
   any q; for q = 1 a move needs more than one step.
4. **A window is classed by both coordinates:**
   - **moved** if either coordinate falls or rises;
   - among moved windows, **with the rule** if neither rises, and **against the rule** if either rises.
5. **Printed:** the windows, M moved, C with the rule and V = M − C against it, pooled and per stand.
   **Not printed:** the split between inward-only and downward-only windows, and any step size. Their
   ratio would bear on the drawing (SCOPE §2.3, recheck R1). M itself depends a little on step sizes
   against t, so the count carries **no usable** signature of a drawing, rather than none at all
   (*applied after review (F4)*).

**What chance and the rule predict.**
- If moves had random signs, a window moving on one coordinate would be with the rule half the time, and
  one moving on both a quarter of the time. So 0.5 is a generous ceiling for the share with the rule
  under "no rule".
- Under the rule, moves against it come only from jitter crossing t: about 2.5% per still coordinate
  per window, so about 5% per window. **0.10 is taken as a generous ceiling for the rule's share of
  windows against it.**

**The widening (frozen at step 0; applied after review, F4).** If the three stands give fewer than 8
moved windows:
- add **every stand with two or more looks** in T1, T4 and T5 (both sides), by the mechanical count;
- read each added paragraph **once** (jitter from step 1);
- count again.

The cost is 1 call per added paragraph, told to Will in advance (§4, §7). If the widened count still
has fewer than 8 moved windows, the outcome is NO COUNT. That means **the corpus, read this way, cannot
show whether stands move by our rule**, and that is reported to Will as such.

**Outcomes (computed after step 1 and any widening, before step 2).** *"Against" now has its own test;
applied after review (F4).*

| outcome | when | its error rate | what it licenses | what it does not |
|---|---|---|---|---|
| **NO COUNT** | M < 8 after widening | — | that this corpus, read this way, cannot answer the question | that the rule fits or fails |
| **Against our rule** | V/M ≥ 0.5 **and** a one-sided binomial test of V against the rule's ceiling of 0.10 gives p ≤ 0.01 | at most 1% if the rule holds and windows were independent; windows within a stand are not, so the per-stand counts are printed beside | **no drawing can be decided by the motion route on stands defined this way**; the precision steps are not run; reported to Will | that real writers never settle. A writer who stays put but whose essays cover different clauses of one broad subject also reads as moving with random signs (SCOPE §1.2 example A). So "against" can fire because the subject is too broad; a finer subject (SCOPE §7 question 2) may be counted again |
| **With our rule (signs only)** | C/M ≥ 0.75 **and** a one-sided binomial test of C against 0.5 gives p ≤ 0.05 | at most 5% if signs were random and windows independent | the precision steps may proceed; the premise is not contradicted by signs | which drawing; that the rule's speed, timing or path fits. A reader that drifts inward and downward with the date it guesses passes this count too (SCOPE §5.3 row 12; A.3) |
| **Undecided** | anything else | — | precision work waits; reported to Will with the counts | |

The two tests are not symmetric. "With" must beat chance; "against" must beat the rule's own noise. Each
is held to the error rate of the claim it licenses.

**Relation to the lenses advice, §8 item 3.** That item asks to fix the near-surface timing signature
(step size against departure) from the package's own routes before any real look is read. The head
folded it into tracker #55 as a table. The sign test deliberately uses no step sizes. It neither needs
nor touches that signature, and it does not test the timing near the surface.

### A.2 The blur in the reader's own coordinates, with the height–departure correlation

**Why (AUDIT item 3, probe A).** #29 blurred x, y and h independently; a reader blurs height and
departure.
- At 0.01 each, the timed one-window error is 3.0%, not 2.0%.
- A correlation of +0.8 or −0.8 between the two errors moves it between 1.3% and 4.9%.
- Rounding to tenths leans the decision toward the tent (sector truths read wrong 38%), and departure
  steps of 0.25 lean it toward the sector (tent truths read wrong 64%).

The twin (SCOPE §3.3) must use the blur the reader actually has.

**What is measured, from the study's own calls (no extra calls).** For each part, σ_h, σ_d and their
correlation ρ, with 95% bootstrap intervals (2,000 resamples, clustered by document, seed 1788):

| part | from | the two errors are |
|---|---|---|
| re-read | step 1 | each read's height and departure minus the paragraph's means; the same call gives both, so ρ here is the reader's own coupling of the two items |
| comparator (pinned) | steps 2 and 3 | each item's run-to-run differences in pinned height and in pinned departure; separate calls, so ρ ≈ 0 is expected unless content couples them |
| wording | step 4 | each paragraph's paraphrase shift in height and in departure |
| reader | step 5 | each item's two-reader difference in height and in departure |
| within look | step 1 (and 2–3) | the spread of a look's paragraphs in height and in departure |

**Notes.**
- ρ is unit-free, so it can be reported for departure before any conversion exists. σ_d stays in steps
  until one does.
- For the present reader, its **rounding pattern** is also recorded: the joint distribution of the
  height and departure steps it uses. A twin of the present reader must round as it rounds (AUDIT probe
  A).
- Precision: with 20–150 paragraphs and 4 re-read residuals each, ρ is known to about ±0.1–0.2. Enough
  to tell +0.8 from −0.8, not 0.1 from 0.3.

### A.3 The date-guessing probe: is the shared-drift path open?

**Why (AUDIT item 5; SCOPE §5.3 row 12).** The only proposed guard against a drift shaped like the
rule's own motion is that two unrelated readers agree on each stand's direction of travel. Two language
models that both infer a paragraph's period from its content, and place it accordingly, would drift
alike and agree. Row 12 is open.

**The probe.** Each reader is shown each blinded study paragraph (§7.2 script) in a fresh call:

> Here is a paragraph of 18th-century political writing about the proposed United States Constitution.
> In which month and year was it most likely first published? Reply with JSON only:
> {"year": int, "month": int, "confidence": 1|2|3}.

**Calls.** One per paragraph per reader: P (Set B, 20–80) or C (Route 1, 40–150). The Claude reader is
asked alongside step 1, the second reader alongside step 5.

**Scoring (frozen at step 0).** Truth is each piece's date by the date rule of SCOPE §7 question 3 (the
source's date, cheapest), from the sources file.
- **Statistics:** the mean absolute error in months, and the Spearman rank correlation of guessed with
  true dates.
- **Chance:** 10,000 permutations of the guesses among the paragraphs (seed 1788), which keeps the
  reader's own spread of guesses.
- **Above chance:** the mean absolute error below the permutations' 1st percentile, or Spearman's
  one-sided p ≤ 0.01.
- **When both readers ran:** the correlation of their two guess errors.

**Outcomes.**
- **Above chance for both readers:** the shared-drift path is open. The guard "two readers agree on the
  direction of travel" cannot rule out row 12. A reader that is not a language model is needed for that
  guard: the reader protocol's lexical control, or a person (lenses advice, §8 item 13). Reported to
  Will.
- **Above chance for one:** the path is open for that reader. Its agreement with the other is weaker
  evidence.
- **At chance:** the path is not shown open. This is weak evidence of absence. Set B's pamphlets fall in
  a narrow window; Route 1's essays span about six months. A reader that recognises a famous text from
  memory would also show here, which is part of the same path.

The probe never enters a placement: guesses are separate calls, and no placement call sees them.

### A.4 For Will (plain words; the head's pick)

*Applied after review (F3):* the cost is stated in full.

> While the readers measure how blurry they are, should they also do three things:
> - count whether the writers' stands, from one dated essay to the next, really move toward fitting the
>   Constitution and toward concrete claims, as our motion rule says. If they move away as often as
>   toward, the drawing cannot be decided this way, and the precision work should wait for this count.
>   It needs the conversion fixed first, and the measurement done on the essays (about 1,100 to 3,700
>   calls instead of 600 to 2,000; about 1,900 to 6,500 with 16 comparisons per paragraph). The three
>   writers we would start with probably have too few essays to tell, so it will likely need more essays
>   read once each, a few hundred calls more. The essays read for it can count in the later motion test
>   only if we first fix which writers and subjects count, which essays are looks, where subjects end,
>   and which date counts (*recheck R2*);
> - measure the blur in height and in fit with the Constitution separately, including whether the two
>   errors go together, at no extra calls;
> - ask each reader to guess the month each passage was written, one call per passage per reader (about
>   40 to 150 each). If they can, two readers agreeing would not protect us from a shared drift.
>
> The head's pick: run all three with the study, and count the direction of the stands' moves first.

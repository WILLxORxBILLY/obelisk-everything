# Review: ident run v4 results (tracker #29)

Reviewer: starscream. Reviewed on branch `claude/flow-test-run-f86d00` at 8afb1d9. I worked only in this worktree and kept scratch scripts outside the repo. Inputs: PROTOCOL.md v4 (§1, §3, §5–§9, §16), lik.py c94086e7cf8a, and this folder's RESULTS.md, report.json/.md, state.json.gz, out/ (1,956 files), run.log, START.txt, run-stdout.txt and the driver. For the budget I also used the v3 attempt's run.log and RESULTS.md.

**Verdict: pass with changes.** The outcome COMPLETE follows §8.5. I reproduced jobs bit for bit, and every number I recomputed from out/ matches report.json and RESULTS (616 of 616 cells). Four statements in RESULTS have to be corrected (R1–R4). One of them is false as worded, and three present a zero-blur or construction effect as a blur result, or understate time. None of them changes the headline, the checks or the outcome.

## Required errata (owner applies)

**R1. "Its n = 5 error (36%) exceeds chance on the default starts" is false.** Chance is 66.7% (RESULTS says so itself under the headline). No clock_dep cell in the whole record exceeds 2/3. The largest is 58.0% (G, σ = 0.1, n = 5, all trials). Per start, exactly one D start in one (σ, n) cell is above 2/3 (σ = 0.05, n = 5). The §7.2 row should read roughly as follows. The speed-law arm errs more than the clock arm at every σ (yes). "Worse than chance in places" was seen at the level of a single start only: 1 of 200 default starts, at blur 0.05 with five windows. No reported cell is worse than chance.

**R2. A zero-blur floor is reported as a small-blur result (standing check: what follows from the construction).** At σ = 0 (report.json, cells `D|0.0|…`):
- clock_dep already errs on 149 of 600 D worlds (24.8%). The "25% even at σ = 0.001" is therefore the mis-specified speed law's deterministic error, not an effect of blur. It is the expected consequence of predicting with `gradient_x_departure` on worlds generated under `gradient`.
- The landing arm already errs on 30 of 600 D worlds (5.0%, with 53 exact ties) and on 18 of 75 G worlds (24%, 28 ties). These are starts whose three landing places coincide at the floor's rim (§5.5 item 7). Its "5.6% at 0.001" is therefore mostly this floor.

In the §7.2 table and under "Established" ("fails badly (25% even at tiny blur)"; "the landing place alone carries a few percent of error at small blur"), state the σ = 0 values beside the small-blur ones and say where they come from. §6 asks for σ = 0 to be reported, and F1(ii) says the unseparated windows are "reported". RESULTS currently omits both.

**R3. "Low and far grid starts, and starts on the floor or the surface, carry most of the error" does not match the per-start counts.** G, clock, n = 1, σ = 0.01, errors out of 144 per start:
- Height 0.1: 93, 83, 69, 72 and 95 at departures 0.05, 0.2, 0.5, 1.0 and 2.0.
- Departure 0.05: 93, 69, 63, 57 and 52 at heights 0.1 to 0.9.
- Far starts above the floor: departure 2.0 has 0 errors at heights 0.5, 0.7 and 0.9.

So the error sits with low starts (any departure) and with starts close to the surface, not with far ones. Reword the bullet to that. Name its basis, the G stratum at σ = 0.01 (I checked only that σ). Alternatively, give the per-start table it rests on.

**R4. Uncounted wall time is about 40 s, not "a few seconds per attempt".** The driver's clock stopped at 15:54:23. `report.write` then ran until about 15:55:03 (mtimes of report.json 15:54:59, report.md 15:55:02, run-stdout.txt 15:55:03). START.txt and `RUN start` are both at 15:28:33. The v4 process therefore took about 1,590 s of wall time against 1,550 s on the driver's clock. Its report-writing CPU (about 40 s) is also outside the 2.05 core-hours. Restate the total as "at least about 1,750 s (v3 ≥ 157 s, v4 about 1,590 s process wall) of 7,200 s". The conclusion stands: about 24% of Will's two hours, with the side computations still uncounted as already stated.

## Advisory

- **A1 (null control and the last §7.2 expectation).** The counts RESULTS quotes include ties broken at random (739 and 604 of 1,200), and that dilutes the lean. Among non-tied decisions at σ = 0.01, the route arm decided tent 0, sector 231 and sweep 230. At the other blurs it chose the tent 0–16 times, against 200–300 for the sector or the sweep. The clock arm decided 125 / 251 / 220. Quote the non-tied split. The expectation's second half was not reported. It held: in all-trials rows at n = 5 the tent's error exceeds the sector's by more than the informative rows show. For example, D route σ = 0.01 is 13.9% against 4.9% over all trials and 0.9% against 0.4% on informative trials; G clock σ = 0.01 is 20.9% against 15.8%, and 0% against 0.7%. One exception: G clock at σ = 0.03 over all trials has the sector above the tent (33.6% against 31.4%).
- **A2.** The route/route_dep disagreement mechanism ("many routes start near the surface …") is stated as fact but was not tested. Near-tied scores at large blur, flipped by step-error differences, would explain it equally well. Label it a conjecture.
- **A3.** "About 100 times larger at blur 0.003" rests on 6 clock errors (99% interval 0.011–0.109%), so the ratio lies anywhere between about 36 and 370. Say "one to two orders of magnitude".
- **A4.** The k_look plateau at large blur is "consistent with" §5.5 item 1, not "anticipated" in the sense of being shown. Nothing here separates the plug-in bias from per-start effects.
- **A5.** "clock_dep falls with n: no" holds over all trials (25.3% → 36.1% at σ = 0.01). On informative-prefix trials it falls (25.3% → 11.1%). State both. The rise comes from the non-informative windows.
- **A6.** "Error falls with n … more slowly than √n: yes". The fall is verified. The √n comparison was not made. Either make it or drop the clause.
- **A7.** For completeness, the disclosure could also cite the v4 pilot (§12): it scored blurred records of seeds 0–39 and all G starts, outcome-blind, under other keys and without forming any decision.

## What I reproduced

1. **Jobs, bit for bit.** I rebuilt payloads with my own code: keys `ident27|D|22|0.01|j` and similar, truths from state.json.gz, my own salt for trial ids, and trials sorted by id. I called the driver's `score_job` and `look_job` against the run's grid (blob 5ec09901ab51, as logged), then matched results to out/ by (truth, draw) through the stored maps.
   - score-D-22-0.01 (the worst D start): 72 of 72 trials identical in every arm, every n, the three-way and two-way decisions and the tie flags; 28 clock errors, as RESULTS says.
   - score-G-4-0.003 (a floor-riding start): 144 of 144 identical.
   - look-G-12-0.01 and look-G-4-0.003: 2,400 of 2,400 score triples equal as floats.
   - `truth_job` for D 22 and G 4 reproduces the stored worlds exactly.
   - `run_ident.py check`: pins, interpreter, resolution and gate OK.
2. **From out/, with my own aggregator** (my own Clopper–Pearson, by bisection on the binomial tail). All 616 report cells match on trials, errors, ties, confusion and two-way counts. Also confirmed:
   - the headline table;
   - every-arm n = 1 rows;
   - D clock n = 1 confusions and two-way errors at every σ;
   - ties (0 at σ ≤ 0.01; 6, 15 and 120 above);
   - S1: 6 and 275 of 14,400, 99% intervals 0.0107–0.1087% and 1.628–2.223%, no stop;
   - G clock n = 1 (informative 2,736 and all 3,600);
   - the E2 n_world table, every row, point and 95% bound;
   - k_look pooled at all six σ, including per-start at σ = 0.01 (starts 0 and 2 not by 100; 1 and 5 first at 100);
   - route/route_dep agreement;
   - informative counts (D 200/183/142/107/70; G 19/11/7/5/3; the loose definition identical);
   - 9 decision-side forecasts not landed (G σ = 0.05: 6, σ = 0.1: 3); 0 generating exclusions; 0 outside cover; 0 bound exhausted;
   - 82 D starts with an error at σ = 0.01 (worst 22, 197, 157);
   - the null-control counts.
3. **Checks.** F1 recomputed from the σ = 0 files: 10,800 bounds, 8,088 separated, 0 violations. The worst true-drawing route rms is 1.14e-3 (bound 2e-3). F2: noise-free record 0 is identical across drawings in 225 of 225 worlds, and the canary agrees across truths in every draw of all 1,575 scoring jobs. All 1,956 jobs are DONE. The longest jobs (scoring 23.2 s, truth 13.4 s, look 12.0 s) are as stated. With F3 asserted in-job and no failure logged, COMPLETE follows §8.5.
4. **Budget.** Driver wall 1,550 s and 157 s; cap 7,043 = 7,200 − 157; CPU 89 + 7,279 s = 2.05 core-hours; v3 0.16. These match. See R4 for the uncounted part.
5. **Scope of claims.** RESULTS calls the plug-in rule an upper estimate and says nothing about real systems, nothing adopted and no drawing preferred. It leaves Will's blur and speed questions open (no blur singled out; clocked and untimed both reported), keeps activation off and stays with lone cells. I found no leakage or promotion beyond R1–R3.

## What I did not check

- I did not rebuild the sector grid or rerun V1(a)–(d). My reproductions use the run's own grid, so they confirm the jobs, not the grid.
- I did not rerun the whole run, and I formed no decisions on new blurred records. Only the four jobs above were reproduced, exactly as the driver defines them.
- I did not review `ident_report.py`'s code or report.md's rendering beyond agreement of report.json with my aggregation.
- I did not check per-start k_look at σ other than 0.01, or the per-start D table beyond σ = 0.01.
- I did not re-judge the v4 route rule's merits (review-v4.md) or the gate evidence beyond `check`.

Scratch scripts (outside the repo): `repro.py`, `agg.py`, `agg2.py` and `agg3.py` in `/private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-flow-test-run-f86d00/650e5314-4adb-4ba2-8987-5976323edf64/scratchpad/`.

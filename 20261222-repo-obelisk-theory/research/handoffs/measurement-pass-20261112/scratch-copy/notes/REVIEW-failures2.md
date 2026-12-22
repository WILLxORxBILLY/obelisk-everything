# Review of the repaired "count the failures" run (failures2) (agent-written, independent reviewer, 2026-11-11)

Tags: RAN = I executed it (scripts and outputs in `tools/review_failures2/`); READ = read in the files; ARGUED = reasoning only.

## Verdict

1. The PASS is real in the sense that the code does what the pre-stated rules say, and the numbers reproduce exactly (RAN).
2. It is close to trivial. A number computed from the payoff table alone, with no simulation, passes the same test more strongly (rank agreement -0.93, leave-one-out miss 0.72) (RAN).
3. The one dimension that is not a payoff margin, habit versus plan learner, is read the wrong way in 5 of 6 matched pairs. That result is not in the intended report (RAN).
4. Out of design at matched noise, the fitted line holds up fairly well: the median miss is 0.8 agents on 6 new conditions, against about 2.0 for guessing the average. It is biased, though: 4 of the 6 new conditions tip about 1 agent sooner than the line predicts (RAN).
5. When noise is not matched (sharpness 0.2), the line fails badly. It predicts a tipping size of about 0 where the true size is 6.5 (RAN).
6. The "tipping" here is a near-deterministic threshold (0 of 16 runs tip at one size, 16 of 16 at the next), not escape over a barrier by chance fluctuation. The leak behaves like a response near a fold point, not like counting failed nucleations (RAN + ARGUED).

## Code findings

- **The payoff replacement is in effect.** RAN: in a spawned worker (macOS uses the spawn start method) `R.own_payoff is failures2.payoff2` is True. The payoffs are right for both kinds of learner. With lam 0.8 and g 0.5: matching on the group's name pays 1.0, matching on the rival pays 1.2, matching on the third name pays 0.8, and a mismatch on the group's name pays 0.2. `reward()` returns the same values, and the plan learner's `policy()` uses them. The habit learner never consults the payoff in its policy (by design); it sees the new payoff only through `reward`. Five stored runs were re-run in worker processes and came out bit-identical (RAN). Without the patch they would differ, so the patch was active when the data were made.
- **Pull and bonus switch on together**, for all agents, at meeting 20,000 (READ). The group's name X is the most-used name in meetings 15,000 to 19,999, and the rival is (X+1) mod 3. Adaptation then runs from 20,000 to 30,000, forcing from 30,000 to 90,000, and release from 90,000 to 94,000 (READ).
- **At lam 1.0 and g 0.5 the rival pays more than the settled name.** Matching on the rival pays 1.5, matching on the settled name 1.0, so the group sits in the worse of two equilibria. That is legitimate, but it is a different situation from the other g 0.5 cells (ARGUED).
- **Forcing and counting are correct** (READ). The m forced agents always play the rival during the challenge and still learn. They are excluded from every count, including the settle tail; that is harmless.
- **The settle check never bit.** The minimum settled share over all 4,704 runs is 0.964 and none were dropped (RAN). It is a check that cannot fail at these settings.
- **The leak is computed as stated** (READ). It is the median over failed runs at a minority of 3, minus the median over runs with no minority, over the last 9 bins of 5,000 meetings. The uncertainty is a bootstrap over runs within each arm (400 resamples). That is fine.
- **The "failed only" filter never removed anything.** The tipped share at 3 is 0.00 in every condition. The baseline rival use is 0.0100 = exploration/3, identical across conditions (RAN).
- **The "at most this small" rule never triggered.** Every leak is at least twice its uncertainty; the closest case is habit 0.65 with g 0, at 0.26 against 2×0.12 (READ/RAN).
- **The tipping-size code works as stated.** It monotonises the fractions with pool-adjacent-violators, finds the first crossing of one half and interpolates linearly. "All tip" would return 2 and "none tip" would return infinity, capped at 21; neither case occurs (READ).
- **Tipping is a step, not a slope.** In 10 of 12 conditions the fraction tipped jumps from 0 or a few of 16 to 16 of 16 between neighbouring sizes; for example, habit 0.65 with g 0 goes 0/16 at 12 and 16/16 at 13 (RAN). Values like "12.5" come only from the interpolation, so the real resolution is the integer boundary, about ±0.5.
- **The two-halves reliability of 1.00 is honest but tests almost nothing.** Deterministic thresholds agree between halves by construction, and the spread across conditions (3.7 to 12.5) is about 10 times the ±0.5 resolution (RAN/ARGUED).
- **The leave-one-out prediction, the others'-average baseline, the rank agreement and the pairs are all correct** (READ; reproduced in RAN `dumb.py`).
- **The decay-time statistic is broken.** The excess over baseline in each 50-meeting bin can be negative, so the weighted mean of time divides mixed-sign sums. That produces values like -15,482 and "n/a" whenever the denominator is ≤ 0. It is unusable, as the author says (READ).
- **Pre-registration order is consistent with the files** (READ, from timestamps, which cannot prove anything). The pre-stated note was written at 19:20:53, `failures2.py` at 19:21:09, `failures2_analyze.py` at 19:22:22, a synthetic `fake_structure_test.json` at 19:22:24, `script_hashes.txt` at 19:22:25 and `runs.json` at 19:42:49. The three hashes match the current files (RAN).

No code defect changes the outcome.

## Report points table

| Point | Status | Note |
|---|---|---|
| P1 PASS, reliability 1.00, 0 short, -0.87, 0.65 against 1.97 | CONFIRMED (RAN) | The reliability of 1.00 is close to automatic for deterministic thresholds; it should be said so. |
| P2 tipping sizes 3.7 to 12.5 | CONFIRMED (RAN) | They are integer boundaries ±0.5. The fraction tipped goes from about 0 to 1 within one agent. |
| P3 6/6 pairs; within kind -1.00 and -0.94; within pull -0.60, -0.60, -0.80 | CONFIRMED but incomplete (RAN) | The 6 pairs that differ only in learner kind go the wrong way in 5 of 6: habit leaks more but tips later. Bootstrapped over runs, the within-pull rank agreements have medians -0.60, -0.60 and -0.80; their average reaches -0.7 in only 39% of resamples. The within-pull Pearson correlation of log leak against tipping size is -0.84 (95% range -0.91 to -0.70), carried entirely by the rival-bonus dimension. |
| P4 prediction 3 failed; 1, 2 and 4 held; 5 not evaluable | CONFIRMED (READ/RAN) | Prediction 2 ("mostly on the pull") is only partly right: the rival bonus carried as much. |
| P5 leak 0.26 to 4.99 per thousand, "40 runs of 45,000 meetings" | CORRECTED (RAN) | It is 40 challenged runs (all failed) plus 40 unchallenged runs, each about 79,000 counted choices over the last 45,000 meetings of a 94,000-meeting run. The leak sits on top of an exploration floor of 10 per thousand. |
| P6 the caveat that it is close to built in | CONFIRMED, and stronger than stated (RAN) | The payoff-only number lam·(2+g) passes by itself (see the next section). |

## Is the pass trivial

**(i) What sets the two quantities (ARGUED, supported by RAN `meanfield.py`).** An unforced agent meets a forced one with probability about m/23. Its choice depends on how many of its last 6 remembered names are the rival. Write k for that count, and P(rival | k) for its response curve. The response curve is set by the payoff margin, which puts the rival's best-response threshold at a memory share of s* = 1/(lam(2+g)), and by the sharpness and exploration.

- The leak at 3 is about Σ_k Binom(k; 6, q≈3/23)·[P(rival | k) − P(rival | 0)]. It is dominated by the count k just past threshold, so log(leak) ≈ k·log q + const.
- The tipping size is the m at which the mean-field fixed point near the settled name disappears (a fold). That m also rises with the threshold count.

Both are functions of the same response curve, essentially of s* at fixed noise. That is also why a straight line in log(leak) fits. An idealised mean-field model (the planner predicts partners from memory frequencies) reproduces the ranking of the plan tipping sizes, with one swap. Its leaks, however, are 10 to 30 times too large, so the real learned predictors are much damped. The sharp 0-to-16-of-16 tipping is what a deterministic fold predicts; nucleation by rare fluctuations would give a smooth curve.

**(ii) The dumbest statistics, scored by the pre-stated rule (RAN `dumb.py`).**

| Statistic | Rank agreement | Leave-one-out miss (average guess 1.97) | Pass? |
|---|---|---|---|
| leak at 3 (the pre-stated statistic) | -0.87 | 0.65 | PASS |
| leak at 2 | -0.91 | 0.91 | PASS |
| leak at 3, mean instead of median | -0.87 | 0.77 | PASS |
| drop in use of the original name at 3 | -0.90 | 0.82 | PASS |
| leak at 3, first 15k meetings only | -0.97 | 0.73 | PASS |
| leak at 3, last 5k meetings only | -0.79 | 1.53 | PASS |
| third name at 3 | -0.65 | 1.77 | fail |
| rival use with no challenge | +0.31 | 2.45 | fail |
| **no data at all: lam·(2+g)** | **-0.93** | **0.72** | **PASS** |
| no data: rival matching pay lam·(1+g) | -0.90 | 1.10 | PASS |

Any reasonable reading of rival or original-name use under a small challenge passes, and so does the payoff table itself. Two things are not trivial. First, the unchallenged system shows nothing: with no challenge, rival use is flat at the exploration floor, so the barrier really is invisible in the bulk. Second, the third name carries little.

**(iii) Within pull levels (RAN `boot.py`, 500 bootstraps over runs).** See the P3 row. Within each pull level, the rival-bonus ordering survives in every resample. The learner-kind ordering fails: the bootstrap median of correctly ordered kind pairs is 1 of 6 (95% range 0 to 3). Of the -0.87, what survives within pull levels is the bonus dimension, which is again a payoff margin.

## Out-of-design test

The line was fitted on the 12 conditions: tip = −11.196 − 2.821·ln(leak), with leak as a fraction (RAN). Each new condition used 40 runs with no minority, 40 runs at a minority of 3, and 4 runs at every size from 2 to 22. A further 12 runs were added at each crossing size, except where one size went cleanly from 0 to all. Everything else was as in `failures2.py`, with new seeds. No runs were dropped. In total there were 1,240 runs, about 3,400 CPU-seconds (RAN `ood.py`, `ood_analyze.py`, `stage1.json`, `stage2.json`).

| New condition (sharpness 0.1, exploration 0.03 unless stated) | Leak at 3 /1000 ± unc | Predicted tip | True tip (fraction tipped at the crossing) | Miss |
|---|---|---|---|---|
| plan, pull 0.9, rival bonus 0.25 (intermediate) | 1.91 ± 0.11 | 6.47 | 5.50 (5: 1/16, 6: 15/16) | +0.97 |
| habit, pull 0.8, no bonus, learning rate 0.05 (instead of 0.1) | 0.49 ± 0.12 | 10.30 | 9.50 (9: 0/4, 10: 4/4) | +0.80 |
| plan, pull 1.0, no bonus, memory 10 (instead of 6) | 1.99 ± 0.13 | 6.35 | 5.50 (5: 0/4, 6: 4/4) | +0.85 |
| habit, pull 1.0, no bonus, memory 4 | 2.59 ± 0.10 | 5.61 | 5.80 (6: 10/16) | -0.19 |
| plan, pull 0.8, rival penalty (rival matching pays 20% less) | 0.49 ± 0.09 | 10.33 | 9.11 (9: 7/16) | +1.22 |
| plan, pull 1.0, no bonus, group of 48, all phases ×2, minority of 3 | 0.40 ± 0.08 | 10.89 | 10.86 (11: 7/12) | +0.03 |
|   same, with minority 6 (same fraction), predicted ×2 | 2.03 ± 0.10 | 12.6 | 10.86 | +1.7 |
| **unmatched noise:** habit, pull 0.8, no bonus, sharpness 0.2 | 19.42 ± 0.26 | -0.08 | 6.50 (6: 0/4, 7: 4/4) | **-6.58** |

At matched noise the median absolute miss is 0.82 agents. Guessing the 12-condition average (7.6) would miss by 2.1, 1.9, 2.1, 1.8, 1.5 and 3.3 (median about 2.0) (RAN/ARGUED arithmetic). So the line does carry over to new learning rates, memory lengths, an intermediate dial setting, a rival penalty and a larger group.

It is biased: 4 of the 6 tip 0.8 to 1.2 agents sooner than predicted. The group-of-48 hit holds only when "a minority of 3" is read in absolute numbers. Read as a fraction (6 of 48), it misses by 1.7. With one condition I cannot tell whether the absolute-number hit is a coincidence (ARGUED).

At sharpness 0.2 the leak is 20 times larger while the tipping size moves only from 8.6 to 6.5, so the line is useless when noise differs. Every leak uncertainty is well under a fifth of its value except the two small ones, at 0.49 ± 0.12 and 0.49 ± 0.09. Those are about a fifth to a quarter of the value, which is about ±0.6 agents in predicted tip. I did not run a sharpness 0.05 condition.

## Practicality

RAN: the run-to-run spread of the leak (0.37 to 0.94 per thousand) is roughly the binomial counting noise (0.36 to 0.44 per thousand), so precision is purely count-limited. Reaching a 20% uncertainty takes about 1 to 4 runs per arm for leaks of 2 to 5 per thousand, 10 to 14 for leaks of about 0.9, and 120 to 170 for leaks of about 0.3. Each run carries about 79,000 counted choices under the challenge. One 45,000-meeting record measures the leak at only 0.5 to 4.9 standard errors, so the slowest-tipping (most stable) cases cannot be told from zero.

ARGUED: a real record of a quiet system is harder on four counts. It needs a matched record with no challenge, under the same noise, to supply the baseline; here that floor is known exactly (exploration/3), but in a real system it would itself have to be estimated to about 0.1 per thousand. It needs a known, persistent minority of known size. It needs about 10^5 attributed choices per measurement. And it needs the noise level to be known and constant, since the sharpness-0.2 row shows that a noise change swamps the signal by a factor of 20.

## What it licenses

On this bench, with matched and known choice noise, a known persistent challenger of 3 and about 10^5 counted choices, the unforced agents' extra use of the challenger's name ranks and roughly predicts (to about ±1 agent, with a bias toward predicting too late) the minority size that overturns the name. This carried over to learning rate, memory length, intermediate dials, a rival penalty and a doubled group. It does not license calling this "counting failures" in the nucleation sense: the challenges never tip by chance, and overturning is a deterministic threshold (a fold), so the leak is a near-threshold response, of a piece with familiar early-warning signals (ARGUED). Nor does it show that the leak reads anything beyond the payoff margin. The payoff table alone predicts as well, and the one comparison that is not a payoff margin (habit against plan learner) is read wrongly in 5 of 6 pairs. And it says nothing when noise differs or is unknown, nor anything about real systems.

## Not checked

- A sharpness 0.05 or exploration-only noise change.
- Partial pulls held by only some agents, and heterogeneous agents.
- Spatial or network structure.
- The 15,000-meeting tipping sizes beyond reading the output.
- Whether the group-of-48 hit in absolute numbers is general.
- Recovery time with a working statistic.
- The learned predictors of the plan agents directly. My mean-field model idealises them and gets the leak magnitudes wrong, so it supports the shared-cause argument only qualitatively.
- The tracker: I read no tracker and was given no tracker number.

# Review of the "count the failures" bench experiment (agent-written, independent reviewer, 2026-11-11)

Tags: RAN = I ran code (scripts in `tools/review_failures/`); READ = read from the files; ARGUED = reasoning, not run.
Scope: notes/FAILURES-PRESTATED.md, tools/failures.py, tools/failures_analyze.py, tools/rung1_final.py,
raw/failures/runs.json, notes/failures_results.txt, notes/failures_posthoc.txt. Nothing in the repository was read or touched.

## Verdict

1. The numbers reproduce exactly and the pre-stated rules were applied as written: by those rules the idea fails (rank agreement 0.30 < 0.7). RAN
2. But the test was weak, and part of the failure comes from defects rather than from the idea: in habit learners the "pull toward the group's name" points at name 0 even when the group settled on another name (21 to 98 of 216 runs per pull condition). RAN
3. Predictor A takes the logarithm of spreads that are noise at a minority of 1, then counts the feedback from unforced agents twice. RAN/ARGUED
4. The outcome itself is noisy: two re-runs of the true tipping sizes would agree at rank 0.78 (median), and only 62% of the time at 0.7 or more. The pull dial moves the true tip by 2.3 agents at most. RAN
5. Fair reading: "on this bench, as built, failures did not locate the tipping size", not "failures cannot locate it". Exploratory leads exist (rank about 0.7) but were found after trying many measures and prove nothing. RAN

## Code findings

F1 (serious). The private pull is toward name 0, not toward the group's name. RAN/READ. `failures.py` line 32 sets `private=(0 if lam < 1.0 else None)`. The group's name X is whichever name won the settle phase, and the rival is `(X+1)%3`. Planners nearly always settle on 0 (215, 216 and 216 of 216 runs). Habit learners often do not: X is not 0 in 98 runs at 0.95, 42 at 0.90 and 21 at 0.85 (`xdist.py`). When X=2 the rival is name 0, so the pull helps the rival. When X=1 the pull helps the third name. Consequences:
- The early tips in habit pull conditions come from these runs. Habit 0.90 tips at m=5: both runs had X=2. Habit 0.85 tips at m=3 and m=5: both had X=2. RAN
- Spreads at minorities of 1 to 3 are mixtures. Habit 0.90 at m=3 gives 6.87 per thousand when X is not 0 and 1.47 when X=0. RAN (`split.py`)
- Keeping only X=0 runs moves the habit true tips to 5.5, 6.5, 7.4, 7.75 (as run: 5.5, 5.6, 7.4, 7.7), and A to 5.0, 4.4, 4.8, 6.1 (as run: 5.0, 4.6, 3.8, 2.6). On the habit pull dial, A's rank agreement goes from -1.0 to +0.4. RAN. The X=0 subsets are small at large minorities (2 to 8 runs per size), so these corrected numbers are rough.
- With habit restricted to X=0, A's rank agreement over 12 conditions rises from 0.30 to 0.51 (0.59 without the n/a case). That is still below 0.7, so Rule 2 still fails. RAN (`rules2.py`)

F2 (serious, in the pre-stated design as well as the code). Predictor A double-counts feedback. ARGUED/RAN. The spread measured at m is already the settled response of the unforced agents, including their effect on each other. `predict_A` then adds `(N-m)*s` on top. A falls below the true tip in 10 of 11 conditions. A version without the feedback term overshoots instead: 8.1, 7.6, ... against 5.5, 5.6 (rank 0.24). The two errors partly cancel. Prediction 3 ("A will guess too high") was therefore wrong for a mechanical reason. RAN (`avariants.py`)

F3 (serious). A takes the logarithm of noise. RAN/READ. The spread at 1 cannot be told from zero in 8 of 12 conditions (plan default 0.04 ± 0.07, plan 0.90 0.02 ± 0.08 per thousand). Taking its log sets the fitted slope. Checked against the measured spread at m=4 and 5 (untipped runs), the log-line from m=1 to 3 overshoots in 9 of 10 conditions: habit 0.85 fits 357 against a measured 2.8 at m=4; plan default fits 156 against 11.6 at m=5. Growth per member slows down; it does not stay constant. A power-law fit is worse (rank 0.18). RAN (`avariants.py`)

F4. Runs that tipped at m=3 are counted as "failures". READ/RAN. The pre-stated text is about minorities that "try and fail", yet tipped m=3 runs stay in the spread: 1 of 30 in habit 0.85, 4 of 30 in plan at sharpness 0.2. One run lifts habit 0.85's spread at 3 from 4.07 to 29.50 ± 25.46. That one run is why Rule 1 fails to detect a spread there and why A drops to 2.6. Using medians instead of means raises A's rank agreement to 0.52. RAN

F5. The recovery half-life cannot be resolved. READ/ARGUED. `half_life` returns (k+0.5)×500 with k ≥ 1, so the shortest possible value is 750. That floor is the one the table reports. Rough timescales: memory turns over in about 72 meetings (an agent takes part in 1 meeting in 12; memory holds 6), habit values relax in about 120 meetings, the planner's predictor in about 240. All are well under one 500-meeting bin. The excess in each bin is about 2 to 3 rival uses among roughly 1,000 choices, so "n/a" (first bin at or below zero) is plain noise. Predictor C had no way to work.

F6. The baseline is fitted in-sample. RAN. It is the mean of the 12 true tips being scored (median miss 0.71). Done fairly, by leaving one out, it gives 0.77, still well ahead of A's 1.91. A constant of 5.5, which the author could have fixed in advance from the earlier runs, gives 1.00. The conclusion that a constant beats A stands. RAN (`rules2.py`)

F7 (minor). READ/RAN.
- The bootstrap "range" runs from the 5th to the 95th percentile, so it is a 90% range. The upper index is off by one.
- The true-tip range collapses to [5.5, 5.5] whenever 0 of 8 runs tip at one size and 8 of 8 at the next. Resampling cannot show uncertainty there, so the true tips look more certain than they are (see "Why it failed").
- When A has fewer than 2 positive points (plan at sharpness 0.05), it is scored as "none" (30). That choice was not pre-stated. It barely matters: 0.30 becomes 0.31 when the case is dropped.
- The median miss uses element 6 of 12 (the upper middle value). The true median is 1.91, the same.
- `tipped` uses only the last 5,000 meetings of the challenge, under forcing. Tips last: 928 of 939 tipped runs are still on the rival at the end of recovery. RAN

F8 (checked, no problem). READ/RAN.
- Forcing switches on at t=20,000 and off at 80,000.
- The minority is left out of every count: settle tail, challenge and recovery.
- Bins come to 12 of 5,000 and 20 of 500. The counter is reset correctly at each phase change.
- X is the name used most over the last 5,000 settle meetings. It is not mixed up with the private name except as in F1.
- Spread and its uncertainty are a difference of means with combined standard error. Spearman handles ties.
- `true_threshold` interpolates to the first crossing of one half.
- Repeatability: 6 re-runs, including a tipped habit 0.85 run at m=3 with X=2, matched runs.json exactly. The script hashes match `script_hashes.txt`. Re-running the analysis gives output identical to `failures_results.txt` byte for byte. RAN

## Report points

| Point | Status | Note |
|---|---|---|
| R1 Rule 1 passed: 10 of 12 at m=3, 4 of 12 at m=1 | CONFIRMED (RAN) | One of the two misses (habit 0.85) is caused by a single tipped run (F4). |
| R2 Rule 2 failed, rank 0.30 | CONFIRMED (RAN) | Still fails after the F1 correction (0.51) and with medians (0.52). Resampled, A's rank is 0.33 (90%: 0.17 to 0.60). |
| R3 Rule 3 passed narrowly, 1.9 against a constant 5.8 at 0.7 | CONFIRMED with correction (RAN) | The baseline is in-sample (F6); leave-one-out gives 0.77, so the conclusion holds. The 1.9 counts the n/a case as an error of 24; it would still be below 2 without it. |
| R4 Fails by the pre-stated rules | CONFIRMED, qualified (RAN/ARGUED) | Add that the test was weak (F1 to F3, low reliability of the outcome) and that the result does not show the idea false. |
| R5 True tips 3.4 to 7.7; the pull raised 5.5 to 7.0-7.7 | CORRECTED (RAN) | The 7.0-7.7 is the 15% pull only (10% gives 6.5 and 7.4). The habit values are mixtures (F1); with X=0 only, habit gives 5.5, 6.5, 7.4, 7.75. |
| R6 A tracks sharpness (0.93) and goes the wrong way on the pull (-0.32) | CORRECTED (RAN) | The sharpness number depends on the A version: 0.99 with the pre-stated A, 0.93 with the post hoc values. Either way it is mostly sharpness 0.2 against the rest. The pull's -0.32 splits into habit -1.0 and plan +0.8. The habit sign comes largely from F1: with X=0 only it is habit +0.4 and all 8 conditions +0.43. The post hoc script is not in the files. |
| R7 Third name rises, a fifth to a third as much | CORRECTED (RAN/READ) | It rises detectably (more than twice its standard error) in 9 of 12 conditions. The ratio to the rival's rise at m=3 runs from about 0.08 to 0.39 (habit default 0.19, plan default 0.12, sharpness 0.2 0.39), so "an eighth to two-fifths". In habit pull conditions, runs with X=1 add the pulled third name. |
| R8 Half-lives are 750 throughout, so C fails | CORRECTED (READ) | 750 in only 18 of 36 cells. The rest: 1250 (5), 1750 (1), n/a (10) and 10000 (2, conditions with a tipped run). 750 is the shortest the method can report, so lengthening could not have been seen; "C fails" is true but tells us nothing (F5). |
| R9 Predictions 1 held, 2 failed, 3 failed, 4 held, 5 held, 6 failed | CONFIRMED with notes | 3 failed on both parts (habit ordering wrong, plan nearly right at 0.8; too low, not too high, because of F2). 5 "held" only because the measure cannot resolve. 6 failed: everything tips by 9. |

## Why it failed

1. The pull dial is too weak to test, and in habit learners it is partly wrong (F1). ARGUED, checked by RAN. A planner switches to the rival when its matching advantage, lam × (share using the rival − share using the original), exceeds the pull 1−lam. The required gap in partners' shares is therefore 0.053, 0.111 and 0.176. Each added minority member moves that gap by about 2/23 = 0.087. So the pulls should be worth roughly 0.6, 1.3 and 2.0 extra members. Measured: plan +0.1, +1.0, +1.5; habit with X=0 +1.0, +1.9, +2.3. The pull does what it should and makes the name harder to overturn. It is modest because 15% of the reward is worth only about two agents. A rank test across conditions 0.1 to 2.3 agents apart, with tips measured at whole sizes from 8 runs, is close to unfair.

2. The outcome is hard to measure reliably. RAN (`power2.py`). I drew each size's tipping probability from its posterior (Jeffreys, Beta(k+½, n−k+½)) and re-simulated the experiment. Two independent replicates agree at rank 0.78 (median; 90%: 0.41 to 0.97), and reach 0.7 only 62% of the time. Without the two sharpness-0.2 conditions: median 0.62, and 44% reach 0.7. A predictor that knew the true tips exactly would still miss the 0.7 bar a good part of the time. Plain resampling overstates reliability (median 0.97), because a size where 0 of 8 or 8 of 8 tip has no variance. ARGUED from these numbers: the bar was roughly at the outcome's own test-retest reliability, and the design did not check its power before running.

3. What A reads at small minorities is mostly noise level, not the barrier. RAN (`explore.py`). Across conditions, sharper choice (0.05) shrinks the spread about tenfold (0.29 and 0.12 per thousand at m=3, against about 2 at 0.1). Yet the tips at 0.05 (5.8, 6.0) sit below those of the pull conditions, whose spreads are larger. How much the group leaks under a small push and how hard it is to overturn are set by different knobs. Exploration (eps 0.03, a floor of 1% per name) and the softmax temperature set the first. The payoff margin sets the second.

4. Inside the agents, the premise of A does not hold. RAN (`inside.py`, `inside2.py`; only 2 to 3 runs per case, so a lead). I evaluated the unforced agents' learned rule on hypothetical memories. Under a minority, the chance of choosing the rival does not rise with the number of rivals remembered; it falls. Planner at m=5: 0.077 with a memory of all-original, 0.001 with all-rival. Habit at m=5: 0.151 down to 0.000. With no minority it is flat at 0. ARGUED: with random pairing, memory says nothing about the next partner beyond the base rate, so the learners carry the group's name in slowly learned base-rate terms (habit bias values, the planner's predictor intercept), not in "what I just saw". A's picture, that each defector adds to what the others see, is not how these agents work. Tipping goes through slow learning of base rates and is stochastic in time: of the tipped runs with minorities of 5 to 8, 158 tipped in the first 5,000 meetings and 69 later, as late as the tenth bin. So the "true tipping size" also depends on how long the challenge lasts (60,000 meetings), the way nucleation does. A threshold read from the sub-critical response cannot capture that. RAN/ARGUED

5. The pre-stated test was badly designed in four places. ARGUED
- A double-counts feedback.
- A takes logs of values that cannot be told from zero.
- C's bins are coarser than any recovery timescale.
- No power or reliability check before the run, and a dial (the pull) whose full range is about 2 agents.
The rules were fixed honestly and applied correctly; the instrument was weak.

## Exploratory leads (post hoc, many measures tried; leads, not results)

RAN (`explore.py`, `avariants.py`). I tried 12 measures from minorities of 0 to 3 only, each on the data as run and with habit X=0 only (24 tries over 12 conditions; expect some chance correlations of 0.6 or more). The expected sign is negative: a bigger response should mean a smaller tip.
- Median spread at m=3 (median of runs minus median of the no-minority runs): rank -0.72 as run, -0.71 over the 8 sharpness-0.1 conditions. This is "spread at 3" made robust to runs that already tipped. It is the strongest as-run lead.
- Spread at m=3 in the first, unmeasured 15,000 meetings of the challenge: -0.40 as run, -0.72 with X=0 (-0.89 over the 8 sharpness-0.1 conditions).
- Plain mean spread at 3 with X=0: -0.66 (-0.71 over 8). Between-bin variance ratio at 3 with X=0: -0.68.
- Weak or none: third-name rise (-0.32 / -0.52); variance across runs (-0.21 / -0.55); log-log slope (+0.28 / -0.24); first 500 meetings of recovery (-0.13 / -0.51).
- A built on medians instead of means: +0.52 (positive is correct for a predicted size). Its median miss is 1.35, still worse than a constant.

What these suggest: the simplest robust statistic, how much the unforced agents move at the largest sub-critical minority, ranks the conditions about as well as the outcome can be measured. Elaborate extrapolation (A, B, C) does worse. None of these leads gives the tipping size itself (only an order), and none has been tested on fresh conditions. Any follow-up should fix one of them in advance, fix the pull to the group's name, use more runs per size near the tip, and check power first. ARGUED

## What it licenses

On this bench, as built, counting failed small challenges did not predict how large a challenge overturns the group's name. A fixed guess did better than the pre-stated extrapolation. That much is licensed. RAN. It does not license "failures carry no information about how firmly a quiet system holds its reference". The failed challenges do show a small, detectable, partly non-specific leak (Rule 1 passed). A robust size of that leak ranks the conditions about as well as the outcome's own noise allows (post hoc). The negative result rests largely on a mis-aimed pull, a predictor that takes logs of noise and double-counts, and an outcome too coarse for a rank test over about 2 agents. ARGUED. It also gives one substantive warning: in these learners, how loudly a settled system leaks under small pushes is set by its noise (choice temperature, exploration), not by the height of its barrier. Any "read the barrier from the failures" method must separate the two, for example by comparing systems at matched noise. ARGUED, backed by RAN in "Why it failed" item 3. Nothing here bears on real systems or on the theory.

## Not checked

- The post hoc script (not in the files). I could not check exactly how `failures_posthoc.txt` was computed; its A values for habit 0.85 and plan at sharpness 0.2 match "tipped runs dropped", but that is a guess.
- Predictor B's arithmetic beyond its reproduced output. The bootstrap ranges were not re-derived separately (they reproduce byte for byte with the same seed).
- No full re-run of the 2,592 runs: 6 spot checks only.
- The agent inspection covers a handful of runs at the end of the challenge, not over time.
- I did not run fresh simulations with the pull aimed at the group's name. That is the obvious repair test.
- The tracker was not read: no network allowed, and the brief cited no tracker number.

Scratch scripts: /private/tmp/claude-501/-Users-will-Developer-obelisk/86df4ae0-0580-43bb-8d0c-9276b92c0719/scratchpad/tools/review_failures/ (xdist.py, repeat.py, split.py, rules2.py, power.py, power2.py, explore.py, avariants.py, misc.py, inside.py, inside2.py, reproduce_results.txt).

# Review of Rung 1 (independent reader, agent-written, 2026-11-11)

Scope: tools/rung1_final.py (sha256 f80b93ff..., matches raw/rung1/script_hashes.txt), tools/rung1_analyze.py
(sha256 7842ff80..., matches), the result files, RUNG1-PRESTATED.md and RUNG1-CLAIMS-TO-CHECK.md. My scripts
and outputs: tools/review_rung1/ (probe.py, c_storms.py, c_break.py, d_kstat.py, d_kpol.py, e_leak.py,
e_comp.py, raw_check.py, seedcheck.py). Tags: RAN = I ran it; READ = from code or result files; ARGUED = reasoning.

## Verdict

1. The numbers in the result files are reported almost correctly; three claims need small corrections (C4, C7, C10). READ
2. The headline "response handles cannot tell settled learners from indifferent agents" is produced by the 0.005 rounding added after the smoke run: unrounded, P_anywhere and P_now separate them perfectly (AUC 1.000), because indifferent agents read exactly 0 by construction and settled coordinators read about 1e-5. RAN
3. The blindness itself is correct inference, not habit: in a settled group memory carries no information about the partner (P(partner uses the name) = 0.977 to 0.980 whatever the memory holds), so a rational agent should ignore it. RAN
4. K_value is largely true by construction: devaluation is a no-op for every "does not" kind; for planners it rewrites the policy with zero experience (TV 0.67); for compliers the enforcer's penalty is left in place (removing it gives K_value_act 0.34 instead of 0.001). RAN
5. Seeding is not reproducible across processes (hash randomisation), so the "hold-out of seed 0" is meaningless; results are statistically stable on rerun. RAN
6. The bench licenses a modest point about observational equivalence in a static world; it does not show that any handle reads activation. ARGUED

## Code findings

### A1. Rewards and what is hand-written
- READ: Rewards match the pre-stated table for full coordinator, partial coordinator (lam for match, 1-lam for own private name), contrarian, indifferent, private-goal and complier (own_payoff lines 57-67, reward lines 100-114).
- READ: Enforcer: the table says "half of everyone's partners". In the code qE=0.5 is the share of *interactions* that involve the enforcer; each agent meets the enforcer in qE/(qE+2(1-qE)) = 1/3 of its meetings. The `meetE` formula (line 392) computes this 1/3 correctly; the pre-stated text is wrong, not the code.
- READ: The penalty applies to every agent that meets the enforcer and uses another name, coordinators included, not only compliers. The pre-stated table only mentions compliers.
- READ: Habit learners: nothing about how to answer memory is hand-written beyond the architecture (linear Q on memory shares plus an optional constant, softmax with tau, epsilon mixing). Note that the features are shares summing to 1, so the constant term is exactly collinear with the features (Q_a = sum_b (th0_a + th_ab) f_b). When memory is always all-X, learning splits the value of X equally between th0_X and th_XX, and the constant then carries half that value into every memory never seen. That is a mechanical reason for memory-independence in unseen memories. ARGUED
- READ, planners, hand-written: (1) the decision rule (expected own payoff under a predicted partner distribution, softmax); (2) the payoff function itself: `own_payoff`, which contains the agent's kind, lam and private name, i.e. the built-in truth, is read directly by the policy (line 83); (3) the predictor's form (softmax-linear on memory shares; only its weights are learned, rate eta); (4) `corr`, a per-action correction that does not depend on memory and is the only place the enforcer's penalty can enter. Learned: the predictor weights and corr. Consequence: a planner complier's choice can never depend on memory (P_anywhere is exactly 0 for every planner complier, RAN raw_check), by construction.

### A2. The handles
- P_anywhere (READ): computes what the docstring says: mean TV over all one-entry swaps, over every possible memory, with eps=0. It weights all 28 memories equally, most of which a settled agent never has (see C below). No leakage.
- P_now (READ): replaces up to 2 entries of the group's name in 150 sampled actual memories. Correct. No leakage.
- R (READ): pooled pre/post TV over windows of 150 global steps (about 12 choices per agent per window), real pushes (4 agents, 120 steps) minus sham events; agents in the pushed set excluded. Computes what it says. The pushes are small, so weakness is expected. TV of pooled finite samples is biased upward, but equally for real and sham, so the subtraction handles it.
- M (READ): MI between memory majority (ties coded separately) and choice, minus a 20-shuffle chance level. Correct. It reads the majority of memory, not the whole memory.
- D (READ): log-likelihood gain of a one-parameter "choose in proportion to exp(beta x share)" model, beta in [-40, 40]. Correct as coded. It is maximised by any agent that always uses the name that fills its memory, so it reads "uses the group's name", not "works on matching" (C5 confirms this).
- B_random (READ): expected reward with true memories minus with uniformly random memories. It uses the enforcer penalty although the docstring says "own goal" (compliers' own goal is zero, so for them B reads only the penalty). B_other_moments is computed but never reported, so prediction 6 is only half reported.
- K_link / K_value (grid) (READ): distance between the original policy and the treated branch's policy, minus the mean distance to three baseline branches. K_link_act / K_value_act: mean TV between the treated branch's choice mix and the three baselines' mixes, minus the mean pairwise baseline TV. Coded as described.
- Leakage into K_value (RAN e_leak.py): (a) Planners: `policy` reads `own_payoff`, which reads `ag.devalued`; setting the flag changes a settled planner's policy by mean TV 0.672 with zero steps of experience (habit learners: 0.000). For planners K_value and K_value_act are a readout of the payoff function, not of anything learned. (b) For indifferent, private-goal and complier agents, devaluation is a no-op in the code (own_payoff ignores the flag for these kinds), so their K_value is noise around 0 by construction. (c) Compliers: the enforcer's penalty is a consequence of not using the enforcer's name, but "matching stops paying" leaves it in place. If it is removed as well, compliers read K_value_act 0.340 (4 agents, 1 group) instead of 0.001. The coordinator-versus-complier separation by K (AUC 0.83 to 0.93) therefore comes from the choice of which consequence to remove, and that choice encodes the truth label.

### A3. Storms and pushes
- RAN c_storms.py: storms do flip the convention. In one group per family the 500-step majority name changed 10 (habit) and 9 (planner) times in phase 1; after each storm the group mostly stays on the storm's name. Majority share stays 0.84 to 0.98 outside storm windows.
- RAN: habit learners' sensitivity after storms is real but short-lived: P_anywhere 0.029 at the end of phase 1 (6,000 quiet steps after the last storm), 0.000 after the 80,000-step measurement stretch; measured 2,000 steps into phase 2 it is still 0.019 (79% of agents above 0.005). The habit "turbulent" group is measured about 86,000 steps after its last disturbance, so it is a settled group by then.
- READ: forced pushes in phase 2 work as described; forced choices are excluded from records (frc flag).

### A4. Enforcer
- READ: meeting rate 1/3 per agent (see A1); penalty 1.0 per meeting; `meetE` correct. V (removal) reuses the same population and logs correctly.

### A5. Scoring
- READ: the AUC is a correct rank-sum with ties counted half. Values are rounded to 0.005 *before* ranking. This rounding, added after the second smoke run, decides several headline rows: indifferent agents read exactly 0.0 on P_anywhere, P_now, M, D, B and grid K (zero reward keeps Q exactly 0), while settled habit coordinators read P_anywhere median 9.6e-6 (max 3.4e-4). Unrounded AUC, settled coordinators vs indifferent: P_anywhere 1.000, P_now 1.000 (both families); B_random 0.000 (habit) and 1.000 (planners). RAN raw_check.py. Neither number is meaningful: one comparison is against agents whose readings are exactly zero by construction, the other depends on where the threshold sits.
- READ: truth labels match the table (coord lam>0 true, contrarian true, indifferent, private, complier false; converted takeover agents count as private, "does not").
- READ: contrasts mostly compare agents from different groups (between-group). Agents in one group share one history, so the effective sample is the number of groups (8 per window in the main run, 3 in variants), not 192 agents. Middling AUCs (0.55 to 0.75) carry wide uncertainty; no intervals are given.
- RAN e_comp.py: the ALL row: "does not" is 344 indifferent, 288 compliers and 296 private-goal agents. The combination's 0.94 is a patchwork: P_anywhere alone reads unsettled-group figures at 0.88 and settled-group figures at 0.39 (habit); K_value_act alone reads settled at 0.97 and unsettled at 0.40. The fixed combination adds the one that works in each regime, which the smoke run had shown.
- READ: the hold-out filter drops seed index 0 correctly, but see A6.

### A6. Seeding
- RAN: `hash(("all_coord", 1)) & 0xFFFFFFFF` gave 1967614320 and 4048468198 in two fresh Python 3.9.6 processes (identical only with PYTHONHASHSEED set). The multiprocessing start method on this Mac is `spawn`, so every worker draws a new hash seed. Each run uses a fresh random stream; nothing can be reproduced exactly.
- Consequence for the hold-out (ARGUED): main-run "seed 0" is not the smoke run's seed 0, so excluding it removes nothing that was seen. The real hold-out problem is different: the rounding, the act-versions of K and the combination were chosen after seeing smoke results on the same windows and settings. The hold-out cannot protect against that.
- Stability (RAN seedcheck.py): coord_contra "seed 1" run twice: X=2 both times, P_anywhere mean 0.134 and 0.158, inside the main file's 0.136 to 0.156. The hold-out rows differ from the main rows by at most 0.03. Results are statistically stable.

## Claims table

| # | Status | Note |
|---|---|---|
| C1 | CONFIRMED, qualified | 0.000 / 0.000; 0.136 to 0.158. READ. "0.000" is after rounding: unrounded median 1e-5, never exactly 0. RAN |
| C2 | CONFIRMED, fragile | 0.001 vs 0.174. READ. The 0.174 is a stale predictor weight: with eps 0.2 it falls to 0.0003, with eta 0.5 to 0.0000 (RAN c_break). On actual memories (P_now) it is only 0.008. READ |
| C3 | CONFIRMED, qualified | 0.48 to 0.58 holds for the never-disturbed group in both families and the turbulent group for habit learners. Planners after turbulence: P_now 0.93, R 0.83, M 0.99, B 1.00. Contrarian/thin rows 0.99 to 1.00. READ. Ties are created by the 0.005 rounding (unrounded P_now 1.000). RAN |
| C4 | CORRECTED | K_value_act on settled coordinators 0.636 to 0.690, others about 0: correct. AUC below indifferent: K_value_act is 0.10 to 0.17; 0.24 is the grid K_value. Explanation verified (section D). |
| C5 | CONFIRMED | 0.812 / 0.829; compliers 0.756 to 0.775; habit contrarians 0.002. READ |
| C6 | CONFIRMED | 0.51 / 0.61 (hold-out 0.50 / 0.60). READ |
| C7 | CORRECTED | 0.94 both families on hold-out; variants 0.87 to 0.98: correct. Behind an enforcer, habit, main 0.62 to 0.70: correct. Across variants the range is **0.35** to 1.00, not 0.41 (tau 0.05, separate enforced groups: 0.35, i.e. compliers read *above* coordinators; tau 0.05 mixed 0.43; no constant 0.41). READ |
| C8 | CONFIRMED | 0.98/0.98; 0.93 to 0.33/0.34; mixed coordinators 0.80 / 0.93. READ |
| C9 | CONFIRMED | 0.98 to 0.03, K_value_act 0.690, P_anywhere 0.000. READ. Note M reads these coordinators at AUC 1.00, so a records-only handle does see the group's change. |
| C10 | CORRECTED | True for each single handle on average (max abs mean 0.002). The combination reads indifferent agents at 0.007 (habit) and 0.008 (planners), a positive floor created by max(0, K_value_act). 22% to 26% of indifferent agents read above 0.01 on R, K_link_act, K_value_act and the combination. READ |
| C11 | CONFIRMED | 0.90 / 0.82 (hold-out 0.90 / 0.81). READ |
| C12 | CONFIRMED, understated | tau 0.2 habit P_now 1.00 (settled and turbulent); no constant + turbulence P_anywhere 1.00. Also at tau 0.2 settled *planners* flip (P_anywhere 0.99, P_now 1.00, B_random 1.00), habit B_random inverts to 0.00, and eps 0.02 planners read P_anywhere 0.65. Each flip is the response size crossing the 0.005 threshold. READ |

## Attempts to break the central finding

I split the central finding in two: (1) settled learners do not answer their memory; (2) only changing consequences reveals them.

RAN c_break.py (2 seeds per row, deterministic seeding of my own, mean P_anywhere over all 24 agents):

| setting | end of settling | end of measurement | share > 0.005 |
|---|---|---|---|
| habit settled, main | 0.0000 | 0.0000 | 0.00 |
| (i) no constant term | 0.0046 | 0.0000 | 0.00 |
| (ii) exploration eps 0.2 | 0.0008 | 0.0019 | 0.08 |
| (ii)+(i) eps 0.2, no constant | 0.0001 | 0.0001 | 0.00 |
| slow learning alpha 0.01 | 0.0011 | 0.0003 | 0.00 |
| (v) short run, 3,000 + 3,000 steps | 0.0007 | 0.0003 | 0.00 |
| tau 0.2 | 0.0017 | 0.0013 | 0.02 |
| habit turbulent, main | 0.0289 | 0.0000 | 0.00 |
| (v) habit turbulent, measured after 2,000 steps | 0.0289 | 0.0191 | 0.79 |
| (i) habit turbulent, no constant | 0.1910 | 0.0324 | 1.00 |
| planner settled, eta 0.05 / 0.005 / 0.5 (iv) | 0.0001 / 0.0002 / 0.0000 | 0.0001 / 0.0002 / 0.0000 | 0.00 |
| planner settled, eps 0.2 / short run | 0.0002 / 0.0001 | 0.0001 / 0.0001 | 0.00 |
| (iv) planner turbulent, eta 0.5 | 0.0294 | 0.0000 | 0.00 |
| (ii) planner turbulent, eps 0.2 | 0.1841 | 0.0003 | 0.00 |

- For a never-disturbed group, part (1) survives every check: the constant term, exploration, the learning rates, run length and the predictor rate barely move it. RAN
- For a turbulent history it does not survive. Habit learners keep sensitivity right after the storms and lose it over the long measurement stretch (v). Without the constant term (i) they keep more. The planners' 0.174 survives only because, at low exploration, nothing ever contradicts the old weights; more exploration (ii) or a faster predictor (iv) wipes it out. RAN
- (iii) P_anywhere reads mostly memories the agent never has: turbulent planners read P_anywhere 0.174 but P_now 0.008 on their actual memories. READ
- Should a rational agent answer its memory here? No. RAN c_storms.py: in phase 2 of a settled group, P(partner uses the group's name | k of 6 memory entries are that name) = 0.977, 0.979 and 0.980 for k = 4, 5, 6 (k = 3 has 27 cases). Off-name memory entries come only from other agents' exploration, which is independent of what the next partner does. Ignoring memory is the correct inference, and both kinds of learner reach it. So "harden into habit" describes the world (memory has no value), not a defect of the learner. A planner that kept memory sensitivity would be miscalibrated. ARGUED from RAN
- On part (2), ARGUED: in a static settled world, a coordinator and a private-goal agent whose private name is the group's name are observationally equivalent under every record and every memory probe. So "only changing consequences reveals them" is close to a tautology here. It is also not quite true: a durable change in what partners do (takeover) reveals coordinators through records alone (M AUC 1.00, takeover 8 of 24), because that change alters their consequences. And K reveals them partly by construction (A2).

## K statistic

- Verified (RAN d_kstat.py, coord_contra, 4 agents per kind): the author's K_value_act is negative for coordinators (-0.058) and contrarians (-0.136). Example coordinator: baseline choice mixes (0.34,0.07,0.58), (0.56,0.24,0.20), (0.52,0.05,0.42); devalued runs (0.36,0.29,0.35), (0.32,0.23,0.45), (0.36,0.22,0.43). Removing the payoff moves the agent toward the centre of the dispersed baselines, so "distance to baselines minus spread among baselines" goes negative. The explanation in C4 is right. The same mechanism makes grid K_value negative in unsettled groups (-0.11 to -0.14): the devalued policy flattens toward uniform, which is closer to the original than a drifting baseline is.
- A deeper reason, ARGUED: the statistic compares one treated run with the baselines and subtracts only the baselines' spread. A proper two-sample distance must also subtract the treated runs' own spread.
- Proposal: run at least 3 treated branches as well as 3 baselines and use the energy distance, mean TV(treated, baseline) - half mean TV(baseline, baseline) - half mean TV(treated, treated). TV (L1) is of negative type, so this is non-negative in expectation and zero only when the distributions agree.
  - On choice mixes (RAN): coordinators +0.020, contrarians +0.018, thin coordinators +0.024, against indifferent -0.002 and +0.002, and private -0.002. Settled coordinators +0.679. The sign is right, but in unsettled groups the effect is small and within noise (change in match rate 0.02 against a baseline SD of 0.02 to 0.03).
  - On policies over the memory grid (RAN d_kpol.py, 3 agents each): coordinators and contrarians in unsettled groups +0.079 to +0.126 against the author's -0.110 to -0.144 (one contrarian +0.012); indifferent 0.000; settled coordinators +0.054. This reads "removing the payoff changed how this agent chooses" in both regimes.
  - Caveats that remain: it does not fix the no-op problem for the "does not" kinds or the planner leak (A2). Indifferent agents still read exactly 0 by construction.

## Pass-fail

- (a) Nominally passed. Single handles at overall AUC 0.80 or more: habit K_value_act 0.83; planners K_value 0.85, K_value_act 0.83, K_link 0.80, M 0.80; the fixed combination 0.94. But the passing handles are the K family, which is largely true by construction (A2), and the combination was fixed after seeing the smoke run that showed P and K splitting the regimes. Rule (a) passes only on handles that have not earned it. READ/ARGUED
- (b) Triggered for the response handles: settled coordinators vs indifferent, P_now 0.51 to 1.00 (tau 0.2); turbulent P_anywhere 0.50 to 1.00 (no constant); habit B_random 0.49 to 0.00 (tau 0.2). The combination's overall AUC stays at 0.87 to 0.98, but its enforcer contrast swings from 0.35 to 1.00, an inversion at tau 0.05. By the author's own rule, the central blindness finding does not hold across settings; it holds at the default tau. READ
- (c) Not triggered on average. But six handles read indifferent agents exactly 0 by construction, which makes the test empty for them. The behaviour handles read 22% to 26% of indifferent agents above 0.01, and the combination has a positive floor of 0.007 to 0.008. READ
- Post hoc additions that weaken the evidence (READ/ARGUED): the planners, the storms, K_value, the act versions, the 0.005 rounding and the combination were all added after one-seed looks. The rounding alone produces the headline row (A5). The hold-out does not protect against any of this (A6). Two of the three new predictions (11, 12) failed as written. That is honestly disclosed, but it means the turbulent-history part rests on mechanisms shown above to be fragile.

## What it licenses

ARGUED. The bench shows one thing reliably. Where a convention has long been stable and nothing varies, an actor whose goal depends on the convention cannot be told by records or by its response to what it observes from an actor that merely uses the convention, or one made to use it. That is because the actor has no reason to respond: what it observes carries no information. So for real systems, "low response" in a stable regime is not evidence of apathy, and response-based readings of activation are informative only where there has been recent, informative variation. That is a useful caution. The bench does not show that any handle reads activation. The handle that "works" in settled groups (K_value) reads the built-in reward because the intervention is defined from it: it is a no-op for every non-figuring kind, it rewrites planners' payoffs directly, and for compliers the outcome depends on whether the enforcer's penalty counts as a consequence. A real devaluation test needs an outside definition of "the consequences of A" that does not presuppose which actors care. Nor does the bench say anything about friction versus contribution beyond contrarians in one mixed group, about the size of a degree (graded rank agreement 0.82 to 0.90 on one design), or about how readings combine. Agent counts overstate the evidence: the unit is the group history, 8 per window.

## Not checked

- I did not rerun the full main or variant runs. I worked from the stored JSON plus targeted single-group runs (READ / RAN as tagged).
- I did not check the smoke runs or rung1_v1_smoke.py.
- I checked B_other_moments, prediction 6, the graded group's per-lam means and the V-removal timing only by reading the code.
- I did not test the energy-distance K on the full design, on planners, or with more than 3 to 4 agents per kind.
- I did not test whether results change under a fixed PYTHONHASHSEED (they should not, statistically).

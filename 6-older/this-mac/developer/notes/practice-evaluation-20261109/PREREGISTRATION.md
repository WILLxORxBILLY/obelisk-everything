# Pre-registration: the repaired Unified Law on the five practice movements, daily (agent-written, 2026-11-09)

Billy's order of 19:57 CST is recorded verbatim in `../reconciliation-20261107/DECISIONS.md`. Everything his words fix is marked **[Billy]**. Everything they leave open, and which an agent had to choose, is marked **[agent]** and is his to change. This file was written at about 20:15 CST, after reading the training window only (2017–2022, `ml_pipeline/`), and before any model was fitted or any validation day was scored. Its sha256 is recorded in `results/freeze.json` at the freeze (§9).

Held-out movements: `climate`, `labour`, `lgbtq`, `anti_asian`, `womens_rights` are not named in any code, and no file of theirs is opened. The only inputs are the five practice files in `../empirical-prep-20261109/data/`. No `git commit`.

## 1. Data and split [Billy]

- Inputs (read-only): `daily_blm.csv`, `daily_gun.csv`, `daily_abortion.csv`, `daily_immigration.csv`, `daily_israel_palestine.csv`; columns `date, M, K, Trig, Inst, Trig_all`; 3,278 days, 2017-01-01 to 2025-12-22.
- **Train:** 2017-01-01 to 2022-12-31 (2,191 days). Every parameter, dispersion, capacity and threshold is set on these days only.
- **Validate:** 2023-01-01 to 2025-12-22 (1,087 days). Scored once, after the freeze.
- `Trig_all` is not used **[agent]**: it holds rulings already in `Inst`, so using both would count a ruling twice.

## 2. What is forecast [agent]

- **Targets:** the daily counts `M` (primary) and `K` (secondary).
- `Trig` and `Inst` are dated chronology events (3 to 75 per movement in nine years). No model here can say when the next shooting or ruling happens, so they are **inputs**, observed up to the forecast origin, not targets. After the origin they are unknown and set to 0 in multi-step forecasts, for every model.
- **One-step:** the forecast for day t + 1 uses everything up to and including day t. A trigger on day t + 1 is not known when day t + 1 is forecast.
- **Multi-step:** from every validation origin t, days t + 1 to t + 14, with nothing after t known.

## 3. Benchmarks [Billy; details agent]

- **B1 stays-put.** Tomorrow's mean is today's count: μ_{t+1} = y_t; for k days ahead, y_t. For the log score the mean is floored at 0.5 **[agent]** (a count of 0 would otherwise give any later event probability 0); MSE uses y_t itself. Negative-binomial dispersion fitted on train.
- **B2 NegBin AR(1).** log μ_{t+1} = a + b·log(1 + y_t), a, b and dispersion by maximum likelihood on train. Multi-step: the mean recursion iterated (plug-in).
- **B2p Poisson AR(1).** Same mean form, Poisson likelihood; reported for the log score as the Poisson benchmark.
- **County-by-week model** (`../social-physics-20261109/spatial/ml_pipeline/`). Its numbers are read from its record, not rerun: full law L3 against stays-put, CRPS of the national weekly count, horizons 1–12 weeks, forecast origins 2022-01-03 to 2024-09-30 — BLM 0.92, gun 1.25, abortion 0.96, immigration 51.9, Israel–Palestine 2.96. **Not like-for-like** (weekly against daily, CRPS against MSE, a different window), so the comparison is of the ratio to stays-put only. This evaluation also reports the one-step CRPS ratio to stays-put for M, the nearest daily counterpart.

## 4. The candidate: the Unified Law on the four compass channels

### 4.1 Placement [Billy]
Outer (0°, quadrant E) `Trig`; Output (90°, O) `M`; Inner (180°, I) `Inst`; Input (270°, S) `K`. The declared quadrants are E = cells {21…2}, O = {3…8}, I = {9…14}, S = {15…20} (`field_law.quadrant_cells`), so in increasing cell index the poles run E → O → I → S → E. Cell i takes w_f from i + 1 and w_b from i − 1: M takes w_f from Inst and w_b from Trig; K takes w_f from Trig and w_b from Inst. The fitted sign of β·w_K is therefore the direction reading on Billy's placement (A1 in the empirical-prep report): positive is the loop Inst → M → Trig → K → Inst.

### 4.2 Why a mean-field form [agent]
The law is a ring of 24 binary cells. The data are counts in the hundreds or thousands a day, in four channels. The exact route (§7.5, the quadrant particle filter) needs a ruling on what one cell is (§8.1 item 2, not made), counts of at most 6 per quadrant per moment, and thousands of particles per record. So the law is put on the data as the **four-pole mean field of the ring**: each quadrant's six cells share one firing share, and every term of §5 is averaged over the quadrant's cells. Each simplification is listed in §4.5. The law's own code is used wherever it applies: `kinetic_ising.pi_update` (the persuadability step), `kinetic_ising.sig`/`softplus`, `clock_gate` constants (`KAPPA`, `S_MAX`, `TAU_F_CAL`, `LAM_CAL`), `field_law.quadrant_cells`.

### 4.3 The law, day by day (a calendar day is one window of the clock)

Shares: a_E = min(1, Trig_t), a_I = min(1, Inst_t), a_O = min(1, M_t / C_M), a_S = min(1, K_t / C_K). C_M and C_K are the **capacities**: how many events one fully lit quadrant-day stands for (the unit of a cell, §8.1 item 2) **[agent]**. Outside events: amplitude 2.0 (the declared trigger, §5.9) per `Trig` event at E and per `Inst` event at I.

State at the end of day t: π_q (persuadability of each pole), h_q (fatigue trace), the moment index S, the clock's accumulator, events waiting, and every deposit made so far.

**Window t** (the order of `GatedClock.window`, **[Billy]** `calendar_relax=True, k0=0, kappa=0.25, S_max=6`):
1. Events of day t join the waiting list.
2. Uptake U_t = Σ_q a_q(t−1)·(10π_q² + π_qπ_{q+1} + π_qπ_{q−1}) + Σ_waiting π_q·2.0 — the mean field of §5.8's U over the quadrant's 6 cells (10 inner link-ends, 2 boundary link-ends), with w_f + w_b = 2w_S = 2.
3. Moments: m_t from the accumulator fed κ·U_t, capped at S_max (the clock's `mode="deterministic"`; k₀ = 0). If m_t = 0, nothing ticks, nothing is read, nothing waiting is delivered, and fatigue does not decay by moments.
4. For each of the m_t moments: π ← `pi_update(π, pi_law, lit, new_all/m_t, ext, h_own, φ)` with lit_q = (5/3)a_q + (1/6)(a_{q+1} + a_{q−1}), ext = waiting events at the first moment, declared slow law π₀ = 0.3, α = 3, κ_π = 0.1, γ = λ = 0.05, `close_then_open`, `multiplicative`, φ = 0.15 **[agent: §5.9's declared values; γ·φ is not identified, π-E4]**.
5. Deposits a_q(t) at moment S_end(t); a deposit reaches pole p at S_end(t) + d, d = 0 (own), 6 (adjacent quadrant), 12 (opposite), and is newly read in the window whose moments [S_end(t−1), S_end(t)) contain that arrival (§5.2).
6. Fatigue: h_q ← h_q·(1 − 1/τ_F)^{m_t} + a_q(t), τ_F = 100.
7. **Calendar relaxation (Ruling 1):** h_q ← h_q·(1 − 1/τ_F^cal), π_q ← π₀ + (1 − λ^cal)(π_q − π₀), τ_F^cal = 100, λ^cal = 0.05, every day, whether or not any moment ticked.

**Forecast of day t + 1**, from the state at the end of day t:
- Predicted uptake Û_{t+1}: as step 2 with events of day t + 1 unknown (only those still waiting).
- Firing ceiling c_{t+1} = E[⌈min(S_max, N)/(R + 1)⌉], N ~ Poisson(κÛ_{t+1}), R = 3: the refractory cap (C9) of a cell's firings in a window, in expectation over the Poisson clock. Between 0 and 2.
- Reads n_all, n_M, n_K at the pole: deposits arriving in [S_end(t), S_end(t) + E[min(S_max, N)]).
- Margin features (the mean field of `kinetic_ising.features`, quadrant baselines and symmetric poles on):
  - M (pole O): x = ((5/3)π_O²a_O + (1/6)(g⁺a_I + g⁻a_E), (1/6)(g⁺a_I − g⁻a_E), [1 for O], π_O·n_all, π_O·n_K, −h_O), g⁺ = π_Oπ_I, g⁻ = π_Oπ_E.
  - K (pole S): x = ((5/3)π_S²a_S + (1/6)(g⁺a_E + g⁻a_I), (1/6)(g⁺a_E − g⁻a_I), [1 for S], 0, π_S·n_M, −h_S), g⁺ = π_Sπ_E, g⁻ = π_Sπ_I.
  - Natural parameters θ = (β·w_S, β·w_K, β(G−θ)_O, β(G−θ)_S, β·κ_E, β·κ_K, β·φ): 7, κ_MK = κ_K shared (Ruling 2). The trigger parameter is absent: triggers are the outer pole's activity and reach M and K by exchange and the order.
- Mean: **μ_X = ν_X + C_X·c_{t+1}·σ(θ·x_X)**, X ∈ {M, K}. Bounded above by ν_X + 2C_X: the saturation Q2 asks about.
- ν_X is a routine floor **outside the law** **[agent]**: under k₀ = 0 a dark ring ticks no moment and fires nothing (C7), so the law alone gives probability 0 to any event after a fully dark day. ν is fitted on train and reported, so the share of each forecast the law carries is visible.
- Count model: negative binomial with mean μ_X and dispersion r_X.

### 4.4 Fitting [Billy: on train; method agent]
- Per movement, maximum likelihood on the 2,191 training days, M and K together: θ (7), log ν_M, log ν_K, log r_M, log r_K. L-BFGS-B, bounds β·w_S, β·κ_E, β·κ_K, β·φ ≥ 0, every |component| ≤ 50. Two starts: the declared law's natural parameters at β = 6 (`kinetic_ising.natural_params(6, 0.5, 0.3)` without the trigger) and all zeros; the better kept.
- Capacities by grid on train: C_M ∈ max_train(M)·{0.25, 0.5, 1, 2}, C_K ∈ max_train(K)·{0.25, 0.5, 1, 2} (max floored at 1); the pair with the best training log-likelihood.
- **L, the candidate:** this fit per movement. **Lp (secondary):** one θ shared by the five movements, with each movement's own C, ν and r (C fixed at L's choice), fitted on the five training windows together.
- **Ablations (secondary, each refitted the same way):** A-cal `calendar_relax=False` (the clock before Ruling 1); A-poles `symmetric_poles=False` (no n_K in M's margin); A-quad one shared baseline for O and S.

## 5. Scores [agent]

- One-step, validation: **MSE** of the mean; **mean log score** (negative-binomial log-likelihood per day; Poisson for B2p); **CRPS** of the forecast distribution (M only, for the county comparison). Ratios to B1.
- Two day sets: **all validation days**, and **active-episode days**: an onset is a day with M above the training 95th percentile of that movement's daily M, after 7 days at or below it; its window is onset − 3 to onset + 14; the union of windows inside the validation period.
- Multi-step, validation: MSE at horizons 1, 3, 7 and 14 days, over all origins and over origins inside active-episode windows.

## 6. The three questions and their declared rules

**Q1 (beating baselines).** For each movement, M, validation, active-episode days: the law **wins** if its MSE is below both B1's and B2's **and** its mean log score is above both. The law beats the baselines on the practice movements if it wins in at least 4 of 5 (the rule of the county-by-week test). All-days results and K are reported alongside, without a rule.

**Q2 (no blow-up).** On immigration and Israel–Palestine, in the training year 2022 (in-sample) and in the validation window: a **blow-up day** is one whose forecast mean exceeds both 10 × max(observed, 1) and the training maximum of that channel. **Pass** if the law has zero blow-up days in one-step and in 14-day forecasts in both periods, **and** its validation MSE ratio to B1 is below 2 at every horizon (the county model's was 52 on immigration). The same counts are reported for B2 and for all five movements.

**Q3 (re-ignition after quiet).** Declared pairs, in the training window (so in-sample; stated as such): gun, Parkland 2018-02-14 then Uvalde 2022-05-24; abortion, SB 8 2021-09-01 then the Dobbs leak 2022-05-02 (Dobbs 2022-06-24 reported too). First window: first date to +60 days; second window: second date − 3 to + 30 days. Measured for L and for A-cal:
- (a) fatigue h_O the day before the second date, over its maximum in the first window;
- (b) one-step mean log score of M over the second window;
- (c) 14-day forecast sums from the second date, and from the first, against what was observed.
- **Q3 yes** if, for both pairs, (a) is below 0.2 under L and below A-cal's, and (b) is higher under L than under A-cal.
- Validation-window repeats (onsets by §5's rule, with the gap since the previous onset) are reported, with (a) and (b), without a rule.

## 7. Figures [Billy: forecast vs actuals, error distributions vs stays-put]
`figures/`: per movement, M observed against L, B1 and B2 one-step forecasts over the validation window; squared-error ratio distributions (L/B1, B2/B1); MSE ratio by horizon; Q2 forecast/observed traces for immigration and Israel–Palestine; Q3 fatigue and forecast traces for the declared pairs.

## 8. What would count against the law, stated now
- Losing Q1 in 2 or more movements.
- Any blow-up day, or a large ratio to stays-put, on immigration or Israel–Palestine.
- No difference between L and A-cal at the declared pairs: calendar relaxation would then not be what carries a second surge in these data.
- A routine floor ν carrying nearly all of the forecast: the law would then be absent from ordinary days, which is what k₀ = 0 says, and the score would be the floor's.

## 9. Freeze and run
1. Code is written and run on the **training window only** (fits, in-sample checks, the `04_` figure). No validation day is scored.
2. Then `results/freeze.json` records the sha256 of this file, `py/evaluate.py`, the five data files and the model files imported.
3. Then the validation stage runs once. Any change to code after the freeze is listed as an amendment below, with its reason, and the frozen run's outputs are kept.

## Amendments

**Amendment 1 (before the freeze, after the first training fits; no validation day seen).** The first training run (two starts) left several fits at parameter bounds and the arms at visibly different optima. Added: at each arm's chosen capacities, 10 further starts drawn with a fixed seed (free components uniform on [−10, 10], non-negative ones on [0, 10]), the best kept; the same for A-poles and A-quad. Effect on training log-likelihood: abortion L −4,939.6 → −4,920.6, Israel–Palestine L −2,485.6 → −2,485.3, A-poles gun −4,699.6 → −4,637.7; every other fit unchanged. The `inputs` stage (the 04 figure before any fit, capacities at the training maxima) was also added before Gate B.

**Amendment 2 (after the freeze; about 20:16 CST).** The first validation run stopped with an error before writing any score or figure: B2's 14-day plug-in mean, μ ← exp(a + b·log(1 + μ)), overflowed. Its fitted slope b on M is above 1 for gun (1.99), abortion (1.70) and BLM (1.03), so iterating it from a large day explodes. Changed: an overflow now gives an infinite forecast, which is counted (as a blow-up in Q2, and as an infinite MSE in the multi-step table), not capped. Nothing else changed. The first freeze is kept as `results/freeze_1_before_amendment2.json`; `results/freeze.json` is the re-freeze.

# Pre-registration: a spatial self-exciting law of protest, tested on movements it has never seen (agent-written 2026-11-09; Gate A approved 2026-11-09)

Billy, 2026-11-09: "open your mind. you're clearly operating with really important blind spots here. this calls for a genuine reorientation and research pass. deep. use emergent mind api. you're trying to model the dynamics of social physics." Then, asked "Withdraw the frozen test and pre-register the new spatial model?": "Yes, both".

Design source: research pass 7 (`../pass7-social-physics/SYNTHESIS.md`, strands P1-P6, verification V). The withdrawn predecessor is `../persistence/PREREGISTRATION.md`.

**STOPPED BEFORE GATE C (2026-11-09, about 17:50 CST).** Billy chose "Finish practice only" after being told this is a county-by-week contagion model, not the cone model of `../../model-update-20261109/UNIFIED-MODEL-20261109.md`. The practice stage finished: the full law beat the county rival in 2 of the 5 practice movements, where 4 of 5 were needed (results: `ml_pipeline/PIPELINE.md`, "Development results"). Gate C was not approved, no sealed run was written or run, and the five sealed movements (climate, labour, LGBTQ, anti-Asian hate, women's rights) remain unopened. Agent-written.

**Status and overlaps.** Gate A approved by Billy, 2026-11-09, after being told in plain words that the handoff session has its own model rebuild and has not chosen a test, and that this runs as a separate track (his answer: "yes"). Overlaps recorded, not resolved by this approval: the handoff package's BG-2, BG-7 (this work now lives outside the frozen model folders, in `notes/social-physics-20261109/`), BG-8 (the four movements are used only as development data, never re-scored as a test), and the measurement map's open choices (`../../model-update-20261109/MEASUREMENT-MAP.md` §5), which this test fixes for itself only. Billy's principle that the dynamics run across moments of an index, not definitionally across time: here the index is the calendar week, a choice for this test, not a ruling on the model.

**What the author has seen.** BLM and the four earlier movements (gun, abortion, immigration, Israel-Palestine) in full, through earlier tests. Of the five sealed movements (climate, labour, LGBTQ, anti-Asian hate, women's rights): their total event counts, their five largest national weeks with a sample of claims (the step 0 check of the withdrawn test), their blind chronologies' row counts, and their Google Trends pulls as saved (not analysed). Nothing at county level; no model has been run on them.

Nothing below may change once Gate A is approved. Bugs found after it go in a written amendment, and both versions are reported.

## 1. The question

Does one law of collective action, fitted on five movements, forecast five other movements better than strong simple baselines? The law: protest in a place depends on a national drive from dated triggers, on the place's own recent protest scaled by its standing organisations, and on protest imported from other places, with coverage and coding changes modelled as measurement.

## 2. Data, all on disk (no downloads)

- **Events:** Crowd Counting Consortium, the three files already used. Unit: county (FIPS code; present on 99.8% or more of events) by week (Monday start). Online events and events without a county code are dropped and counted.
- **Movements:** development = BLM, gun, abortion, immigration, Israel-Palestine; confirmation (sealed) = climate, labour, LGBTQ, anti-Asian hate, women's rights.
- **Movement events:** the declared claims pattern and its exclusions (development: BLM `MOVE` from `dynamics-test/ml_pipeline/01_eda.py` and the amended patterns of `generalization/PREREGISTRATION.md` Amendment 1; sealed: `persistence/ml_pipeline/02_prep.py`), valence 0 or 1. Opposing events: same pattern, valence 2.
- **Multi-issue events are shared:** an event that matches several movements counts for each. **Omnibus events** (more than three demands, the step 0 rule of the withdrawn test) count for no movement; their weekly county count is kept as a covariate (section 3).
- **Triggers:** the blind chronologies (development: `dynamics-test/chronology/triggers.csv` for BLM, `generalization/chronology/` for the four; sealed: `persistence/chronology/`, with the six labour strike starts retyped as protest waves). Qualifying: trigger types, status established, at least one independent-chronology listing.
- **Not used in the primary test:** Google Trends (a censored, self-normalised index; strand P3) and NGO counts named at protests as a stand-alone input (circular; strand P4). Trends enters only an exploratory BLM analysis.

## 3. Variables, all causal (only data before the forecast week)

For movement m, county i, week t:
- Y_it: movement events (count). O_it: opposing events. Z_it: omnibus events.
- **Coverage:** S_t = log mean weekly CCC events on all other issues over weeks t−52..t−1, nationally; c_it = log(1 + CCC events on all other issues in county i over weeks t−52..t−1); a step indicator for each CCC coding phase (from 2021-01-04 and from 2025-01-06).
- **Standing organisations:** K_it = number of distinct named organisations (not generic crowd labels; the `ngo_activity.py` rule) with this movement's events in county i in at least 4 distinct weeks among weeks t−26..t−1.
- **National trigger drive:** D_t = Σ_k exp(−(t − t_k)/2) over qualifying triggers dated in weeks ≤ t−1 (2-week memory, declared), plus the trigger's own week entering at forecast origin only if dated before the origin.
- **Calendar:** A_t = 1 if the movement's national count in week t−52 exceeded its 95th percentile over the training period (anniversaries and annual days of action); annual sine and cosine terms.
- **Distance:** county centroid = mean lat/lon of all CCC events in the county (2017-2021). Neighbour weights w_ji = (1 + d_ji/50 km)^(−ρ) over each county's 25 nearest counties, normalised to sum to 1, mixed with a flat national term: (1 − ξ)·w + ξ/N.

## 4. Models, nested, all fitted by maximum likelihood (negative binomial, county-specific means, one dispersion per movement)

- **B1 stays-put:** each county's mean = last week's count; dispersion from training residuals.
- **B2 damped persistence:** national total mean = m̄ + ϕ·(y_{t−1} − m̄), fitted on training.
- **B3 county count autoregression (the rival):** μ_it = exp(α + δ·c_it + η·S_t + phase + season) + λ·Y_i,t−1.
- **L1 = B3 + trigger drive and calendar** in the endemic part: exp(… + β·D_t + κ·A_t).
- **L2 = L1 + import:** + φ · Σ_j w_ji Y_j,t−1 (ρ and ξ estimated).
- **L3 = L2 + standing organisations and cross-issue spillover** in the local part: λ_it = λ₀ · exp(a₁·log(1 + K_it) + a₂·log(1 + Z_i,t−1)).
- **L4 = L3 + countermovement** (exploratory only, because opposing counts are sparse in most movements): bivariate, with cross-terms ψ_MO·O_i,t−1 in the movement mean and ψ_OM·Y_i,t−1 in the opposing mean.

**The law** is L3. Its order parameter is the spectral radius ρ(A) of the excitation matrix A = diag(λ_it) + φ·Wᵀ, evaluated at the training mean of K and Z, reported with an interval. The slowest eigenmode and its loadings on organised versus unorganised counties are reported as the persistence structure.

## 5. Periods and procedure

- **Training:** 2018-01-01 to 2021-12-27 (2017 is used only to build the 52-week lags). **Forecast test:** rolling weekly origins 2022-01-03 to 2024-09-30, horizons 1 to 12 weeks (all targets by 2024-12-23; 2025 and its coding break are left out).
- **Forecasts** are predictive distributions simulated forward from the origin (500 paths), with parameters fixed from training, using only data up to the origin; triggers after the origin are unknown.
- **Hierarchy (what "law" means):** each development movement is fitted separately; the law's parameters (β, κ, φ, ρ, ξ, λ₀, a₁, a₂) are then pooled by random-effects meta-analysis into a mean and a between-movement spread. Each sealed movement is fitted on its own training period with a Gaussian penalty pulling its parameters toward the pooled mean, with the pooled spread as the penalty's scale (empirical-Bayes partial pooling). Nothing from a sealed movement's test period enters any fit.
- **Development choices** allowed only from this list, chosen by mean development score with leave-one-movement-out: the neighbour count (10 or 25), and whether the flat national term is included. Nothing else is tuned.
- **Identifiability first:** before the sealed run, simulate from L3 at the pooled development estimates on each development movement's real county set and calendar, refit 50 times, and record whether φ, a₁ and ρ(A) are recovered (true value inside the 95% interval in at least 90% of runs). A term that fails is reported as not identifiable and drops out of the decision rule.

## 6. Scoring and the decision rule

- **Primary score:** ranked probability score (RPS) of the national weekly count, averaged over horizons 1-12 and test origins. **Secondary:** county-level one-week log score; calibration (PIT histograms) reported for every model.
- **Comparison:** per sealed movement, the mean score difference between L3 and each baseline (B1, B2, B3), with a moving-block bootstrap over origins (12-week blocks) for its standard error; the five movements are combined by random-effects meta-analysis; one-sided, Holm-corrected across the three baselines.
- **The law generalizes if all of:**
  1. L3 beats B1, B2 and B3 on the pooled sealed movements (Holm-corrected p < 0.05 for each);
  2. L3 beats B3 in at least 4 of the 5 sealed movements;
  3. the structural signs hold in at least 4 of 5 sealed movements, for each identifiable term: import φ > 0, standing organisations a₁ > 0, and ρ(A) < 1.
- **Also reported, not tested:** the nested ablations (which term carries the skill: L1 vs B3, L2 vs L1, L3 vs L2); every result per movement; the persistence question of pass 7 §3 (decay within organised vs unorganised counties after the largest trigger in each movement); L4; the exploratory BLM Trends analysis.
- **Expected honestly:** pass 7 found that unrest forecasting rarely beats simple baselines by much. A failure of rule 1 is a likely and legitimate result, and will be reported as plainly as a pass.

## 7. Order of work, with Billy's gates

1. **Gate A (this document).** No downloads or installs are needed (numpy, pandas and scipy are already in the boyd-jeff environment).
2. Build the county-week tables for all ten movements, then the step 0 check: the 5 largest weeks and the 10 largest counties of each movement, beside its chronology. Pattern corrections only for a top week or county that is plainly another movement's. Data frozen.
3. **Gate B:** the fitting plan and code shown before any fit.
4. Development fits, leave-one-movement-out choices, pooling, the identifiability simulation.
5. **Gate C:** development results shown; then the sealed run, once.
6. Gate D: report, with failures stated plainly; the 3D page then shows the fitted excitation matrix's eigenmodes and the map of persistent counties.

## Amendment 1 (2026-11-09, after the data were built, before any model was fitted; submitted with Gate B)

The calendar input A_t as declared (week t−52 above the movement's training 95th percentile) turned into a level indicator for movements that grew after training: it is on in most 2023-2025 weeks for abortion and Israel-Palestine (figure 04 of the first build). Replaced by: A_t = 1 if the national count in week t−52 exceeded the 95th percentile of weeks t−104..t−53, i.e. last year's peak relative to its own year. It is now on in 3-15% of weeks in every development movement, training and test alike. Nothing else changes.

## Amendment 2 (2026-11-09, during development, before any sealed data were touched; approved by Billy: "Approve and rerun")

**What development showed.** In L3 as declared, standing organisations multiply local self-excitation: λ_it = λ0·exp(a1·log(1+K_it) + a2·log(1+Z_i,t−1)). Fitted on BLM (2018-2021), a1 = 0.79, so the four most organised counties get λ up to 2.4 (each event begets more than two the next week). One-week-ahead fitting tolerates this, but 12-week forecasts explode: from the first 2022 origin the simulated national mean reaches about 11,000 a week against an observed 60-85, and BLM's leave-one-out forecast scored about 19,600 times worse than stays-put. The development run was stopped at that point (only BLM and gun had been scored, in one configuration; nothing was saved as a result).

**Why, and the fix.** Strand P4 of pass 7 predicted this: standing groups (weekly vigils) emit at routine rates, an additive floor, not as a gain on self-excitation; a gain fed by organisation counts has no ceiling and goes supercritical. Proposed change to L3 only: standing organisations move into the endemic (routine) part, ν_it = exp(… + a1·log(1+K_it)), and λ_it = λ0·exp(a2·log(1+Z_i,t−1)). Everything else (other models, inputs, scoring, decision rule, the sign test "a1 > 0") is unchanged; a1 now reads "standing organisations raise a county's routine level of protest". The development stage then reruns from the start.

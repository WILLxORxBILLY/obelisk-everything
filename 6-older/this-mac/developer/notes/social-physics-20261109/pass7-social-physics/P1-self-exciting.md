# P1. Self-exciting and branching dynamics of protest (agent-written, 2026-11-09)

Strand P1 of research pass 7. Question: self-exciting and branching dynamics of protest and collective action. Is post-trigger persistence a sign of near-critical self-excitation rather than a separate slow reservoir? How do tension and the countermovement enter? What is the right likelihood and test on Crowd Counting Consortium (CCC) counts?

Read-only looks at the data: BLM and the four earlier movements only (gun, abortion, immigration, Israel-Palestine), using the CCC files in `dynamics-test/ml_pipeline/raw/ccc/` and the movement filters already in `dynamics-test/ml_pipeline/01_eda.py` and `generalization/ml_pipeline/run_test.py`. Nothing was fitted. The five held-out movements were not opened. The scripts are in the session scratchpad, not in the repo. Emergent Mind calls used: 22 of 40.

---

## 1. The answer

1. Hawkes-type self-exciting point processes and their count-data versions are the right family for protest timing. In this family, each event raises the short-term rate of further events. The overall loop gain is the branching ratio n: the mean number of events each event triggers, directly or indirectly through the kernel. Activity stays finite only when n < 1, and n is also the share of events that are endogenous (triggered by earlier events).
2. The theory does predict long, slow, power-law relaxation after a shock when n is near 1. With a bare kernel 1/t^(1+θ), the dressed response decays as 1/t^(1−θ). But this holds only up to a crossover time t* = c·(nΓ(1−θ)/(1−n))^(1/θ). After t*, decay steepens to 1/t^(1+θ) (Helmstetter and Sornette 2002). No stationary subcritical Hawkes process produces a floor that stops decaying.
3. On the data on hand, the BLM tail after Floyd falls by a roughly constant factor per doubling of time for about seven months. That shape is power-law-like, with local exponent about 0.65, which fits n ≳ 0.8 if θ ≈ 0.3. Then the curve flattens into a floor about 8 to 10 times the 2019 level, which lasts for years. The flattening coincides with the CCC file and coding break at 2021-01-01, so the shape cannot settle the question.
4. Self-excitation cannot be told apart from a stepped-up or slowly drifting baseline using aggregate counts. Filimonov and Sornette show that a Hawkes fit to regime-switching Poisson data, where the true n is 0, returns n ≈ 1. A 40% difference in background rate between two halves moves an estimated n from 0.5 to 0.9. Persistence therefore cannot be read as near-criticality from national weekly counts. Both explanations (branching versus reservoir) must be put in one model and separated by finer data.
5. The model that does this exists. It is the discrete-time Hawkes process with a latent, history-independent background (a Hawkes–Cox process; Mohler 2013). In crime and terror data it assigns 12% to 55% of events to contagion and the rest to a slowly varying background. Its weekly-count, multi-region relative, the endemic–epidemic negative-binomial model "hhh4" (Held, Paul, Meyer), is the right likelihood and test machinery for CCC counts.
6. Tension has two distinct ways to enter, and they are testable against each other. It can raise the background (more spontaneous events). Or it can raise the branching ratio (each event triggers more): this is the "criticality shift" in Berestycki–Nadal–Rodríguez, where tension multiplies the self-excitation term. Bonnasse-Gahot et al. use a third form: tension sets the size of a finite susceptible pool.
7. The countermovement enters as an off-diagonal cross-kernel in a two-type Hawkes model, with lags estimated rather than declared. It needs a common-shock term, because the abortion data show same-day co-movement after Dobbs, which a cross-kernel would wrongly read as excitation.
8. Direct evidence on protest is thin. Euromaidan (Bahid et al. 2024) shows self-excitation that strengthens during the protests, repression that raises later protest, and spread along political affinity rather than distance. The 2005 French riots (Bonnasse-Gahot et al. 2018) show a finite-pool contagion wave with a ~2.4 to 4 day decay time. A COVID-era ACLED disorder study (Campedelli and D'Orsogna 2021) reports n = 0.79 to 0.97 with sub-day memory, but it assumed a constant background over a pandemic year, the setting that inflates n. No published Hawkes fit to CCC data was found.
9. The data also show that bursts come in different classes, which may be why BLM-tuned laws failed on the four other movements.
   - Floyd had no build-up beforehand (an exogenous shock).
   - March for Our Lives, Families Belong Together and Bans Off were one-day scheduled national spikes with almost no aftermath (exogenous and subcritical).
   - Israel-Palestine after 7 October 2023 is a plateau held up by continuing outside news, not a relaxation.

## 2. What our approach missed

- **No branching null.** The law treated persistence as a property of a slow cell (organisational capacity K, resources M). It never compared that with the standard alternative: events beget events with a kernel and loop gain n. The persistence-test regression that beat the law (week-0 level plus lagged NGO activity plus lagged search attention, error 0.738) is close to an endemic–epidemic autoregression without a count likelihood. The established version of what already worked is hhh4 or a discrete Hawkes model.
- **Wrong time scale.** Hawkes memory times estimated for disorder are sub-day to days: 0.4 to 1.5 days in most ACLED clusters, with one longest cluster at 6.9 days (Campedelli and D'Orsogna). The French riots relaxed with 1/ω ≈ 2.4 days (département fit, ω = 0.41) to 4 days (municipality fit, ω = 0.26). Weekly bins are coarser than the kernel. Kirchner shows that this "distributional error" assigns within-bin triggering to the background or to earlier bins. Daily counts, or event times, are needed to see the kernel.
- **One undifferentiated "trigger" class.** Scheduled national days of action are coordination, not contagion. They belong in the background as known pulses. If they are not modelled there, they read as excitation and push n upward. The same holds for sustained outside forcing, such as a war in the news every day.
- **Regime shifts treated as dynamics.** The CCC files change at 2021-01-01 and 2025-01-01. All-issue CCC counts rise from 11,420 events (2019) to 37,677 (2022). Coding and coverage changes like these are exactly the shifts that produce apparent criticality.
- **Two different processes merged into one series.** After Floyd, spatial spread (new places joining) and local repetition (places that keep going) behave very differently; section 5 gives the numbers. National counts merge them.
- **Marks ignored.** Crowd size decays far faster than event counts. A count-only state misses that the tail is many small events in a small core of places.
- **Observation process taken as state.** CCC is news-coded, and news coverage is itself self-exciting. A fitted n mixes protest contagion with coverage contagion unless coverage is modelled.
- **Countermovement as a fixed-lag cell** rather than an estimated cross-kernel with common-shock control.

## 3. Established results

**Theory of shocks in systems with memory (Sornette school)**
- Sornette and Helmstetter 2003 (full): the response to an exogenous shock is A0·K(t), with K the dressed kernel. The response to an endogenous burst is ∝ ∫K(t+u)K(u)du, and the precursory build-up has the same time shape as the relaxation. For K ∝ 1/t^(1−θ), endogenous relaxation goes as 1/t^(1−2θ) and exogenous as 1/t^(1−θ). Exponential and 1/t kernels cannot tell endogenous from exogenous shocks.
- Helmstetter and Sornette 2002 (section):
  - With bare kernel K/(t+c)^(1+θ) and branching ratio n < 1, the dressed rate goes as 1/t^(1−θ) for t < t* and 1/t^(1+θ) for t > t*, with t* = c·(nΓ(1−θ)/|1−n|)^(1/θ).
  - For n > 1, decay turns into exponential growth after t*.
  - With an exponential bare kernel there is no global Omori power law: the tail is exponential.
  - Worked numbers (t* in units of c): for θ = 0.3, t* ≈ 2.4c at n = 0.5, 40c at n = 0.7, 242c at n = 0.8, 3,600c at n = 0.9.
- Crane and Sornette 2008, YouTube, ~5 million series (full):
  - About 90% of series are Poisson-like.
  - Bursts sorted by the share F of views on the peak day show relaxation exponents clustering at about 1.4 (exo-subcritical, F ≥ 80%), 0.6 (exo-critical, 20% < F < 80%) and 0.2 (endo-critical, F ≤ 20%).
  - These are consistent with 1+θ, 1−θ and 1−2θ for a single θ = 0.4 ± 0.1.
  - The endo class shows symmetric precursory growth; the exo classes show almost none.

**The trap: apparent criticality**
- Filimonov and Sornette 2015 (section):
  - Concatenating Hawkes segments with n1 = 0.5 and n2 = 0.2 gives an estimated n of 1.
  - Equal n = 0.5 but backgrounds differing by 40% gives n̂ = 0.9; a 60% difference gives n̂ = 1.
  - Day-by-day Poisson intensities taken from real data give n̂ hovering near 1, where the truth is 0.
  - Residual analysis does not reject these wrong models.
  - Power-law kernels are pushed up by outliers: 0.17% outliers can drive n̂ to about 1.
- Hardiman and Bouchaud 2014 (full): n ≈ 1 − √(mean/variance) of counts in windows much longer than the kernel. For long-memory processes the estimate drifts with window size as 1 − ñ ∼ W^(−ε). Long memory and slow non-stationarity both push the estimate toward 1.

**Count-data equivalents**
- Kirchner 2017 (section) and Kirchner 2016:
  - Bin counts of a Hawkes process converge to an INAR(∞) process (an integer-valued autoregression) as the bin width shrinks.
  - Given the past, X_n ~ Poisson(α0 + Σ_k α_k X_{n−k}), with α_k ≈ Δ·h(kΔ). The branching estimate is Σ_k α_k.
  - Three errors are named: distributional (triggering inside a bin), discretisation, and cut-off (support too short).
  - The multivariate version gives a cross-excitation matrix.
- Mohler 2013 (full):
  - Model: λ_i = e^{x_i} + Σ_{j<i} θ(1−b)·b^{i−j}·y_j, where x is a latent Gaussian AR(1), Ornstein–Uhlenbeck process (OU).
  - Share of events attributed to contagion, with timescales (Cox; Hawkes):

    | Data set | Contagion share | Cox timescale | Hawkes timescale |
    |---|---|---|---|
    | Chicago property crime | 55% (±7) | 1.7 wk | 4.8 wk |
    | Chicago violent crime | 52% (±7) | 1.5 wk | 3.9 wk |
    | Northern Ireland attacks | 50% (±5) | 1.7 wk | 9.3 wk |
    | Israel attacks | 12% (±7) | 2.8 wk | 5.7 wk |
    | Fallujah casualties | 23% (±13) | 36 wk | 4.9 wk |

  - On simulated pure Cox data (no contagion), the Hawkes part still takes up to 1/6 of the rate at peaks.
- Meyer, Held and Höhle 2017 (section):
  - hhh4 model: Y_it | past ~ NegBin with mean e_it·ν_it + λ_it·Y_{i,t−1} + φ_it·Σ_j w_ji·Y_{j,t−1}, with log-linear predictors in each component and power-law weights w_ji = o_ji^(−d) by adjacency order.
  - The dominant eigenvalue of the epidemic matrix is the epidemic share: 0.72 in the measles example.
  - Covariates can enter the endemic or the epidemic predictor, and AIC chooses between them: the susceptible share fit better in the endemic part.
  - Models are compared by one-step-ahead log score, ranked probability score (RPS) and Dawid–Sebastiani score (DSS), with a permutation test and PIT calibration checks. The simplest model won the rolling one-week-ahead test.

**Riots and unrest**
- Berestycki, Nadal and Rodríguez 2015 (section):
  - dλ/dt = −ω(λ−λ_b) + r(α)G(λ), and dα/dt = Σ A_i δ(t−t_i) − h(λ)α + θα_b.
  - r is a sigmoid of tension α around a critical tension a. Tension multiplies self-reinforcement and decays slowly, slower still while rioting goes on (h decreasing in λ).
  - Regimes: slow or fast relaxation, a delayed burst (a sub-threshold first shock primes, a second one fires), and two bursts.
  - High background tension α_b gives bistability and hysteresis, a first-order transition.
- Bonnasse-Gahot et al. 2018 (section; 853 municipalities, 44 days of police data):
  - dλ_k/dt = −ωλ_k + σ_k·Ψ(Σ_j W_kj λ_j), and dσ_k/dt = −σ_k·Ψ(·).
  - σ_k(0) is proportional to the number of males aged 16 to 24 out of school with no diploma.
  - Fitted ω = 0.26/day (Paris municipalities) and 0.41/day (départements). The distance kernel is power-law with δ = 0.67, or exponential with d0 = 36 km plus a global term ξ = 0.06.
  - The riot needs R0 = βσ0/ω > 1. It ends by depletion of the susceptible pool, with no rebounds. A model on proportions instead of numbers fits much worse.
- Braha 2012 (full): 170 countries, 1919–2008. A forest-fire model fits annual unrest-count distributions per region with two free parameters: short-range infectiousness and long-range link probability. Stress accumulates slowly and is released fast. The model needs no external causes to reproduce the distributions, but it is fitted to annual totals, not timing.
- Bahid et al. 2024 (full text read via fetch; equations were images):
  - Data: 6,627 Ukrainian protest events in 2013, daily by oblast.
  - Model: exponential-kernel Hawkes with oblast baseline, injury and negative-response terms, and exogenous δ-pulses at listed events.
  - Best model: N_sec = 102.6, T_ex = 5.8 days, N_exo = 7.22, injuries entering to power p = 2.
  - Voting-affinity coupling beat distance coupling.
  - In a SARIMA benchmark, each negative-response event goes with 1.19 more events and each injury with 1.03 more.
  - No branching ratio is reported.
- Campedelli and D'Orsogna 2021 (full text read via fetch):
  - Data: ACLED COVID disorder, January to December 2020.
  - Constant-background exponential Hawkes, with n constrained below 1.
  - Country-wide n = 0.95 (India), 0.97 (Israel), 0.79 (Mexico), with 1/β ≈ 0.4 to 0.5 days. Cluster-level n runs 0.54 to 0.97.
  - Hawkes beat Poisson on AIC everywhere. The Israel country-wide fit failed a KS test.
  - The constant background makes these n values upper-biased (Filimonov–Sornette).
- Wu et al. 2021, "Say Their Names" (section): after Floyd, the average post-spike relative frequency of victims' names declined by only 33%. After the late-2014 spike it decayed by an order of magnitude, and after Castile/Sterling by 59%. 186 victims' names gained attention, more than twice any earlier BLM spike. This is a resurgence of a stored reservoir of names, which supports a memory or reservoir component alongside branching.
- Biggs 2005 (abstract): strike waves in Chicago 1881–86 follow power-law size distributions over two to three orders of magnitude ("forest fires").

**Read-only looks at the data on hand (illustration, not fits)**

| Look | Finding |
|---|---|
| BLM daily counts, 14 days before 25 May 2020 | 0 to 3 per day: no precursory growth, so an exogenous shock |
| BLM excess over the 2019 mean (1.84/day), by doubling bins after the 6 June 2020 peak | 185 (days 7–13), 85, 49, 35, 21 (112–223), 19 (224–447), 11.5 (448–895) per day. Constant ratio of about 0.6 per doubling for 5 doublings (local exponent ≈ 0.65), then flattening exactly where the 2021 file begins |
| New localities joining the BLM wave, weekly from 25 May 2020 | 883, 1,499, 328, 127, 67, 35, 29, 23 … Cumulative 1,125 by day 7, 2,439 by day 14, 2,842 by day 28, 3,186 by day 220. 79% had no BLM event 2017 to May 2020. Spatial spread saturates in about 3 weeks: finite pool, Bonnasse-Gahot type |
| The 2,772 places active in the first 3 weeks | Only 14% to 24% had any BLM event in any later window (days 21–42 through 672–1,344). The share is roughly constant for years: a small persistent core |
| Reported crowd size per day (sum of size_mean) | 137,943 (days 0–14) → 21,432 (14–42) → 2,587 (42–120) → 851 (120–365) → 511 (365–730). Participation falls about 50-fold by month 3; event counts fall about 10-fold |
| Countermovement ("blue lives", "back the blue"), weekly April–September 2020 | 0 until the Floyd wave, then 2, 3, 16, 32, 13 … peaking 2 to 3 weeks after the movement peak |
| Gun, Parkland 2018 | Peak 4,538 events on the 14 March walkout. Next 4-day bin averages 2.8 excess per day. Bins containing scheduled days (24 March march, 20 April walkout) rise to ~100/day, then nothing after day 112 |
| Immigration, June 2018 | 751 on 30 June (Families Belong Together); the next bin averages 1.9 excess per day |
| Abortion, Dobbs leak and ruling 2022 | Spikes on 3 May (190), 14 May (414, Bans Off) and 24 June (441). The countermovement is up about 46/day in the first 3 days after the ruling: same-day co-movement |
| Israel-Palestine, after 7 October 2023 | Excess of about 32 to 92/day in every doubling bin out to 447 days: no relaxation. Countermovement excess roughly constant at 3 to 5/day |
| BLM dispersion, 2017–19 | Variance/mean of 89 to 101 at every window from 1 to 91 days: single giant macro-days dominate |
| BLM dispersion, 2022–23 | Variance/mean grows with window (6, 12, 28, 75 for 1, 7, 28, 91 days). The naive Hardiman–Bouchaud estimate would rise from 0.6 to 0.88 with window size: the textbook apparent-criticality pattern. It cannot be read as n |
| BLM same-place repeats, 2022–23 | Median gap between consecutive events in the same locality is 1 day; 55% are within 1 day. Standing or recurring events ("repeaters" in CCC) look like self-excitation in a count model |

## 4. The law(s) proposed

**L1. Discrete-time multivariate endemic–epidemic (Hawkes–INAR) law.** For movement m (and countermovement m̄), unit i (state or metro area), day t:

  Y_{m,i,t} | past ~ NegBin(mean μ_{m,i,t}, overdispersion ψ_m)

  μ_{m,i,t} = e_i·ν_{m,i,t} + Σ_{k=1..K} g_m(k)·[ λ_m·Y_{m,i,t−k} + φ_m·Σ_j w_ji·Y_{m,j,t−k} ] + Σ_k g_×(k)·κ_{m←m̄}·Y_{m̄,i,t−k}

  log ν_{m,i,t} = α_m + β_m·z_t + Σ_s A_s·1[t = scheduled day s] + Σ_r a_{m,r}·trigger-pulse_r(t) + coding-break steps

Terms:
- e_i: exposure (population).
- ν: background, which absorbs scheduled days of action, trigger pulses, seasonality, coding breaks and slow covariates.
- g(k): a lag distribution summing to 1. Exponential or a discretised power law (c + k)^(−1−θ); the choice between them is part of the test.
- λ: within-place branching.
- φ, w_ji = o_ji^(−d) or affinity weights: between-place branching.
- κ: cross-excitation from the countermovement, and back.

Branching matrix: B = blockdiag over types of (λI + φW) plus the off-diagonal blocks κ. Its spectral radius ρ(B) is the criticality index: the endogenous share of events, if ρ < 1.

Predictions:
- With an exponential g, a shock decays exponentially at rate set by (1 − ρ) and the kernel scale.
- With a power-law g, the decay is 1/t^(1−θ) until t*, then 1/t^(1+θ).
- A lasting floor appears only through ν (background), never through B.
- Spatial spread follows W.
- Scheduled days produce one-day spikes whose aftermath measures ρ directly: a natural experiment, since their timing is exogenous.

**L2. Tension as criticality shift versus tension as fuel.** Two nested alternatives with a slow tension index T_t (the earlier slow-priming-plus-economic-load measure, or Trends):
- (a) log ν = … + γ_ν·T_t: tension raises spontaneous events.
- (b) log λ_t = α_λ + γ_λ·T_t: tension raises the branching ratio (Berestycki–Nadal–Rodríguez; in hhh4 terms, a covariate in the epidemic predictor).

(b) predicts that the same trigger produces longer, larger cascades when tension is high, and that quiet periods show longer local clustering. (a) predicts more scattered events but the same decay shape. As ρ(B) approaches 1, (b) also predicts critical slowing: longer aftermaths and a rising variance-to-mean ratio of counts before large waves.

**L3. Hawkes–Cox (reservoir versus branching in one model).** Replace ν with exp(x_t + …), where x_t is a latent OU process with mean reversion ω1 (Mohler 2013). The persistence question becomes three measurable quantities: the share of events in the epidemic part versus the Cox part, and the two timescales. The slow organisational reservoir is x_t. Lagged NGO activity, the variable that helped in the persistence test, can be offered as a predictor of x_t rather than as a separate cell.

**L4. Finite-pool spread (SIR–Hawkes; Bonnasse-Gahot).** For the wave of new places: dλ_k/dt = −ωλ_k + σ_k·Ψ(Σ_j W_kj λ_j), and dσ_k/dt = −σ_k·Ψ. σ_k(0) is set by a covariate: local Black population, campus presence, or prior BLM activity. This predicts the 3-week saturation of new localities. L1 alone cannot, because Hawkes has no depletion; SIR-Hawkes (Rizoiu et al. 2018) is the bridge between the two.

**Where these sit in the cone model's terms:**
- Outside cell E and the dated trigger pushes → the background ν and the trigger pulses.
- The loop E→S→I→O→E → the branching matrix B. Its spectral radius is the loop gain. The Wilson–Cowan network is a deterministic mean-field version of a multivariate Hawkes process, and Berestycki et al. draw the same analogy to neural fields with synaptic depression.
- Fatigue → depletion of σ (L4), or a negative lobe in g.
- Countermovement cell C → the second type, with cross-kernel κ.
- A (activation) → the intensity μ.
- "Standing" has no counterpart in L1. Its only candidate home is the Cox latent x_t in L3: a slow, history-independent level.

The five-cell structure, with its hand-set connections, is not derived by any of these laws. The laws instead identify B from data. If B turns out low-rank, its leading eigenvector is the empirical version of "the loop".

## 5. How to test it on the data on hand

**Observable.**
- CCC events by movement × state (or core-based statistical area, CBSA) × day, 2017–2025, using the frozen movement filters.
- Kept separately: (i) the count of new localities per day, the spread process; (ii) log crowd size as a mark; (iii) CCC's macroevent and repeater flags, used to put scheduled days and standing events into ν rather than B.
- Weekly national totals stay as the scoring target, for comparability with earlier tests.

**Likelihood.**
- Negative-binomial conditional likelihood of L1 (hhh4 form), with discretised lag distributions g over a support of K = 28 days.
- L3 adds the latent OU baseline (posterior by MCMC, as in Mohler).
- Choose the bin width as small as daily coverage allows (Kirchner).

**Baselines.**
- Stays put (the random walk).
- NB-AR(1) on the national weekly series.
- The persistence-test linear regression.
- L1 with B = 0 (a pure background or Cox model, no contagion).
- The cone law.

**Scoring.**
- Rolling-origin one-step and k-step forecasts (k = 1, 4, 12 weeks, and from trigger origins), scored by log score and RPS of the full predictive distribution, plus DSS.
- PIT histograms and the Wei–Held calibration test.
- Paired permutation tests on score differences.

**Specific tests.**
- T1, contagion exists: L1 beats L1 with B = 0 out of sample.
- T2, kernel shape: power-law versus exponential g, decided by held-out log score.
- T3, tension route: L2(a) versus L2(b).
- T4, cross-excitation: κ > 0 for countermovement ← movement after common-shock pulses on trigger days.
- T5, the fluctuation–dissipation check from Crane–Sornette: the kernel estimated only from quiet periods (no trigger within ±60 days) must predict the relaxation after big triggers. If it fails, big shocks are not linear responses of the same branching system.
- T6, robustness: estimated ρ with and without coding-break steps and scheduled-day pulses. A large fall in ρ when these are modelled marks the earlier "near-critical" reading as an artefact.

**Unit of generalization.** The movement. Use a hierarchical model with movement-level (λ_m, φ_m, θ_m, ψ_m) drawn from shared hyper-distributions, trained on BLM plus the four earlier movements. Then predict the five held-out movements from the hyper-distribution: prior-predictive for ρ and kernel shape, with only ν estimated on each new movement's pre-trigger history.

**Sizes.**
- BLM filter: 38,675 events in 2017–2025 (14,553 in 2020); 469 weeks; about 3,300 days.
- 51 states × 3,287 days ≈ 168,000 state-days per movement.
- 3,186 localities in the 2020 wave.
- 142 earlier-movement episodes and 97 held-out episodes are already chronicled.

**Pre-registration would fix:**
- movement filters
- unit and bin
- lag support K
- kernel families
- the rule for scheduled days and repeaters
- coding-break dates
- priors
- scores, horizons and origins
- the T1–T6 decision thresholds (for example, a log-score gain with a permutation p below 0.05, Holm-corrected)
- that the five held-out movements are touched once.

All of this needs Billy's gate approvals before any fitting.

## 6. What would make it wrong

- **No contagion.** If L1 with B = 0 (background or Cox only) scores as well out of sample as the full model, "events beget events" is not supported at the resolution of the data, and persistence is a baseline matter.
- **Criticality is an artefact.** If ρ drops from near 1 to clearly below 1 once coding breaks, scheduled days and repeaters enter ν, the near-critical reading was the Filimonov–Sornette artefact.
- **No common kernel.** If the kernel learned from quiet periods fails to predict post-trigger decays (T5), or decay exponents vary without pattern across triggers and movements, the linear branching picture with a shared kernel is wrong. Nonlinear (state-dependent) excitation or thresholds (Berestycki et al.) would then be required.
- **Spread is depletion.** If spread is fully explained by susceptible depletion (L4) and the local tail by a few standing groups, Hawkes contagion is a minor term. The "slow reservoir" is then real, though it lives in a small set of places and organisations rather than a national cell.
- **The tail is coverage.** If news-coverage intensity explains the clustering (media attention raising detection), the measured n is about reporting, not protest. Separating the two needs an independent coverage series.
- **The floor is the data.** If the post-2020 floor vanishes once the 2021 coding change is controlled, the "years-long persistence" fact itself was mostly an observation artefact.

## 7. Sources

| Source | What it gave | Read |
|---|---|---|
| Crane & Sornette, "Robust dynamic classes revealed by measuring the response function of a social system", PNAS 105:15649 (2008), arXiv 0803.2189 | endo/exo × critical/subcritical classes; exponents 1.4/0.6/0.2, θ = 0.4 ± 0.1 | full |
| Sornette & Helmstetter, "Endogeneous versus exogeneous shocks in systems with memory", Physica A 318:577 (2003), arXiv cond-mat/0206047 | exo response A0·K(t); endo ∝ ∫K(t+u)K(u)du; 1−θ vs 1−2θ | full |
| Helmstetter & Sornette, "Subcritical and supercritical regimes in epidemic models of earthquake aftershocks", JGR 107 (2002), arXiv cond-mat/0109318 | t* formula; 1−θ to 1+θ crossover; exponential kernels give no Omori law | section |
| Filimonov & Sornette, "Apparent criticality and calibration issues in the Hawkes self-excited point process model", arXiv 1308.6756 (journal venue from memory: Quant. Finance 2015) | regime shifts and Poisson mixtures give n̂ ≈ 1; outlier bias | section |
| Hardiman & Bouchaud, "Branching ratio approximation for the self-exciting Hawkes process", PRE (2014), arXiv 1403.5227 | n ≈ 1 − √(mean/var); window drift | full |
| Hardiman, Bercot & Bouchaud, "Critical reflexivity in financial markets", EPJB 86 (2013), arXiv 1302.1405 | claim of n ≈ 1 with power-law kernel (disputed above) | abstract |
| Kirchner, "An estimation procedure for the Hawkes process", Quant. Finance (2017), arXiv 1509.02017; Kirchner, "Hawkes and INAR(∞) processes", SPA (2016), arXiv 1509.02007 | bin counts → INAR(p); CLS estimator; three error types; bin-size advice | section; abstract |
| Mohler, "Modeling and estimation of multi-source clustering in crime and security data", Ann. Appl. Stat. 7:1525 (2013), arXiv 1311.7279 | Hawkes–Cox model; contagion shares 12–55% | full |
| Mohler et al., "Self-exciting point process modeling of crime", JASA 106:100 (2011) | crime Hawkes | memory (cited in Mohler 2013) |
| Lewis, Mohler, Brantingham & Bertozzi, "Self-exciting point process models of civilian deaths in Iraq", Security Journal 25:244 (2012) | Iraq violence Hawkes | memory (cited in Mohler 2013) |
| Meyer, Held & Höhle, "Spatio-temporal analysis of epidemic phenomena using the R package surveillance", JSS (2017), arXiv 1411.0416 | hhh4 equation; epidemic eigenvalue; scoring, PIT and calibration tests | section |
| Czado, Gneiting & Held, "Predictive model assessment for count data", Biometrics (2009) | proper scores and PIT for counts | memory (cited in Meyer et al.) |
| Berestycki, Nadal & Rodríguez, "A model of riots dynamics: shocks, diffusion and thresholds", NHM 10:443 (2015), arXiv 1502.04725 | tension multiplies self-excitation; regimes; bistability | section |
| Bonnasse-Gahot et al., "Epidemiological modelling of the 2005 French riots", Sci. Rep. (2018), doi 10.1038/s41598-017-18093-4, arXiv 1701.07479 | finite-pool metapopulation SIR; ω = 0.26 and 0.41; distance kernels | section |
| Braha, "Global civil unrest: contagion, self-organization, and prediction", PLoS ONE 7:e48596 (2012), arXiv 1207.0739 | forest-fire model of annual unrest counts | full (parameter values not extractable) |
| Bahid, Kutsenko, Rodríguez & White, "The statistical and dynamic modeling of the first part of the 2013–2014 Euromaidan protests", PLoS ONE (2024), doi 10.1371/journal.pone.0301639 | protest Hawkes; repression raises protest; affinity beats distance | full (via fetch, first ~90%) |
| Campedelli & D'Orsogna, "Temporal clustering of disorder events during the COVID-19 pandemic", PLoS ONE (2021), doi 10.1371/journal.pone.0250433 | ACLED Hawkes, n = 0.79–0.97, 1/β ≈ 0.4–0.5 days | full (via fetch, first ~80%) |
| Wu et al., "Say Their Names", arXiv 2106.10281 (2021) | post-Floyd resurgence of names; decline only 33% | section |
| Rizoiu et al., "SIR-Hawkes", WWW (2018), doi 10.1145/3178876.3186108 | link between finite-population SIR and Hawkes | abstract |
| Biggs, "Strikes as forest fires", AJS 110 (2005), doi 10.1086/427675 | power-law strike-wave sizes | abstract |
| Lindström, Lindgren & Sainudiin, "Statistical hypothesis testing and modelling of peoples' power: a causal study of the #BlackLivesMatter movement via Hawkes processes on social and mass media" (2024), doi 10.1007/978-3-031-68919-2_5 | a BLM Hawkes study on media; not read | title only |
| Omi, Hirata & Aihara, Hawkes with time-dependent background, arXiv 1702.04443 | log-linear time-varying background | abstract |
| Linderman & Adams, "Discovering latent network structure in point process data", arXiv 1402.0914 | network (cross-kernel) Hawkes | abstract |
| Candia et al., "The universal decay of collective memory and attention", Nat. Hum. Behav. (2019), doi 10.1038/s41562-018-0474-5 | biexponential (fast plus slow memory) decay, a two-reservoir alternative to power law | title; content from memory |
| Myers, "The diffusion of collective violence", AJS (2000) | riot infectiousness decays over time; media networks | memory (also in survey 02) |
| CCC files on hand, read-only | all numbers in the data-look table | data |

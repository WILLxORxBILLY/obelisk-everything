# P2. Spatial and network contagion of protest: is the national weekly count the wrong state variable?

Agent-written 2026-11-09 (strand P2 of research pass 7). Literature search: Emergent Mind API (13 calls), alphaXiv full text, OpenAlex, web. Data: read-only descriptive looks at CCC events for BLM and the four earlier movements (gun, abortion, immigration, Israel-Palestine). Nothing was fitted. The five held-out movements' series and CCC rows were not opened. Scratch scripts are in the session scratchpad, not in the repo.

---

## 1. The answer

The national weekly count is not wrong. It is a lossy sum, and what it loses is where the persistence lives. In the CCC data the log national weekly count and the log number of distinct active localities correlate at 0.98 to 0.998 in all five movements, so the national count is almost entirely a measure of breadth: how many places protested that week. The two kinds of dynamics behave differently. Breadth rises and collapses fast: after Floyd, active localities fell to 17% of peak by week 4 and 5% by week 12. Persistence sits in a small set of cities that already had organised activity before the trigger. Of the 2,841 localities that protested in the Floyd month, the 17% with BLM events in the prior two years made up about 72% of those still active in 5 or more of the following 48 weeks. The established literature agrees on three things. First, cities differ in their intrinsic propensity and in their responsiveness to others' protest (Myers 2000). Second, contagion between places runs through media and social-tie kernels that decay with distance, with a one-week to three-day memory (Andrews & Biggs 2006; Myers 2000; Flückiger & Ludwig 2025). Third, organisations and cadres seed local onset and recurrence (Andrews & Biggs 2006; Aidt et al. 2021; Bursztyn et al. 2021). So the state that carries the dynamics is city × week activity, split into a common national drive, an import term from other cities, and a local self-excitation whose strength depends on local organisation. The fraction of cities active is a useful derived observable, not the state itself. How fast a wave spreads does not by itself predict how long it lasts. Floyd and the 7 October wave both spread over two to three weeks, yet 7% versus 55% of their cities kept protesting, because the second had an ongoing driver and a dense organisational base. The right test is an endemic-epidemic negative-binomial model on locality-week counts (the hhh4 family). Its city forecasts are summed to the nation and scored against national-only models with the log score.

## 2. What our approach missed

- **It modelled one well-mixed population.** The five-cell law treats the United States as one excitable unit. The data say the national series mixes two populations with different time constants. One is a broad, fast, trigger-driven wave of first-time localities (median first event on day 8 after Floyd, 90% by day 17). The other is a few hundred organised localities with long memory. A single unit with a single fatigue constant cannot fit both. That may be why the fitted readout gain went negative and the activation "barely moves": the breadth wave dominates the variance, and the persistent part is a different process.
- **It ignored the organisational seeding of local recurrence.** K entered as a national aggregate (distinct organisations nationally). The mechanism in the literature and in our data is local: a city with prior activity or cadre keeps going after a wave, and a city without one does not. Within the same early intensity (4 or more events in the first 28 days), P(active in 5 or more later weeks) was 0.52 with prior BLM activity versus 0.16 without.
- **It did not separate scheduled national days of action from contagion.** Several "trigger" waves are not contagion at all. On a single day, 77% (Parkland, the 14 March 2018 walkout), 72% (family separation, 30 June 2018) and 93% (June 2025, the 14 June day) of wave localities held their first event. Floyd (13%), the Daunte Wright and Chauvin period (16%) and 7 October (8%) spread over days. A law that treats both kinds the same, pushing cell E for one week, conflates a coordinated organisational act with a cascade. Coordinated days are the organisations' doing. Their persistence was low: 2.6% of cities after the family-separation day.
- **It had no observation model for space.** News-based coding over-reports large, media-rich cities. This is the same asymmetry Myers found in how contagion travels (hub to satellite). National counts therefore weight hubs twice. Repeaters compound it: one locality (Wooster, OH) contributes 1,304 BLM-pattern events, and the top 10 localities supply 45% of BLM events in weeks 26 to 52 after Floyd. Standing weekly vigils make the national tail look persistent when it is a handful of organisations.
- **Small bug noted in passing.** The immigration pattern in `generalization/ml_pipeline/run_test.py` uses `ice\b`, which matches "police", "justice" and "office". Without the fix, 80,739 events match against 33,988 with `\bice\b`. `run_test_amended.py` already uses `\bice\b` and excludes "police", so this is only a note that the original run was contaminated. I did not check which run the reported results used.

## 3. Established results

**Riot and sit-in diffusion (event-history era).**
- Spilerman (1970): the 1960s riot frequency of US cities was predicted mainly by nonwhite population size. Local conditions added little. This is the "intrinsic propensity" baseline. (memory; DOI verified)
- Myers (2000, *AJS*), riots 1964-71, heterogeneous diffusion event-history model (Strang & Tuma 1993). Riots are not independent events. Infectiousness is the summed severity of prior riots, with a one-week window or 1/age decay over a week. Cities with larger Black populations have higher intrinsic propensity but are *less* susceptible to contagion. Contagion travels through television broadcast networks (60-mile station radius). It flows asymmetrically from media-rich hubs to satellites, and riots in cities without stations are nearly invisible to others. Myers (1997) also found the long-run effect of prior riots reverses in the second half of the wave, which he links to repression. (full text, extracted from PDF; no coefficients transcribed here)
- Andrews & Biggs (2006, *ASR*), 1960 sit-ins: daily event history of 334 Southern cities, 1 February to 14 April 1960; 66 cities initiated sit-ins. The daily onset hazard is very low (66/18,990 = .0035; baseline .0022 for a typical city). Prior sit-ins count for seven days, after testing alternatives, with an inverse-distance term. One more sit-in 10 miles away nearly quadruples the hazard (to .0082). At 100 miles it raises the hazard by a third (.0029). The median inter-city distance was about 500 miles, where the effect is nil. A newspaper published in the sit-in city that circulated to the target county gives an odds ratio of 2.99 within three days. Same-athletic-conference ties had no effect (social networks between cities weak). A CORE chapter gives an odds ratio of 2.9; NAACP membership had no effect. Raising Black college students from 16 to 425 increases the hazard almost nine-fold. Earlier events (more than 7 days old) retain a smaller lasting effect. (full text, extracted from PDF)
- Biggs (2003, 2005): strike waves show positive feedback, and strike sizes are heavy-tailed, read as forest-fire / self-organised-criticality dynamics (Chicago and Paris, late 19th century). (memory; DOIs verified)
- Aidt, León & Satchell (2021, *J. Politics*), Swing riots 1830-31: diffusion was significant and travelled through personal and trade networks, *not* transport or mass-media networks. Information about repression did not drive it, and local organisers mattered. (abstract)
- García-Jimeno, Iglesias & Yıldırım (2022, *AER*), Temperance Crusade 1873-74, 29 states: railroad accidents give exogenous variation in network links. Diffusion is driven by information about neighbouring activity via rail and telegraph, local newspaper coverage is a key channel, and the two networks are complements. (abstract)

**Modern spatial-contagion models fitted to event data.**
- Bonnasse-Gahot et al. (2018, *Sci. Rep.*), 2005 French riots, daily police counts, 44 days. Metapopulation SIR per site: dλ_k/dt = −ωλ_k + σ_k Ψ(Σ_j W_kj λ_j), dσ_k/dt = −σ_k Ψ(·). σ_k(0) comes from one census variable (young males without diploma). W_kj is a power law (Île-de-France, municipality scale: δ = 0.67, ω = 0.26) or exponential plus a constant national term (département scale: d0 = 36 km, ξ = 0.06, ω = 0.41). A distance-independent W (the "media only" null) produces no wave and gets the amplitudes wrong too: ΔAIC = −438 in favour of distance. Ψ is non-linear, with a threshold-like Λc = 0.06 and exponent γ = 1.27. The fitted distance exponents (0.67 to 0.80) are much flatter than the 1 to 2 typical of social interaction, which the authors read as evidence for a long-range component. (full text read for the key sections)
- Davies et al. (2013), Baudains, Johnson & Braithwaite (2013), London 2011: space-time clustering and target choice with distance decay. (earlier survey; abstract)
- Braha (2012, *PLoS ONE*): 170 countries, 1919-2008, yearly counts of demonstrations, riots and strikes (from newspaper reports). A grid forest-fire model: susceptibility rate p, spontaneous-outburst rate f ≪ p, short-range contagion probability, and long-range random links with probability q. It reproduces regional count *distributions*, both power-law-with-cutoff and single-scale. The claim is that exogenous causes are "not necessary" to explain the distributions. This is a weak test: it matches distributions only, with no timing or out-of-sample forecasts. (full text; the fitted parameter values were lost in extraction)
- Campedelli & D'Orsogna (2021, arXiv 2101.06458): COVID-era disorder events in India, Israel and Mexico show Hawkes self-excitation, and the national pattern is "the convergence of meso-scale patterns of self-excitation" in subnational clusters. The most compact country with coordinated protest (Israel) had the strongest nationwide synchrony and the shortest memory. (abstract)
- Bahid et al. (2024), Euromaidan: Hawkes self-excitation, and political alignment beat geography as the kernel. (earlier survey)

**BLM 2020 and the Arab Spring.**
- Flückiger & Ludwig (2025, *J. Public Econ.*), CCC, county-day, Floyd wave. A one-percentage-point rise in protest exposure within the Facebook social-connectedness network raises the home county's protest probability by 0.65 pp the next day and 0.34 pp the day after (OLS with county and date fixed effects). This survives controlling for distance-weighted exposure and a 2SLS instrument (Facebook "stability"; joint first-stage F = 45). The memory is about two days at the daily scale. (one section read; the PDF largely failed to extract)
- Williamson, Trump & Einstein (2018, *Persp. Politics*): police-caused deaths predict local BLM protest 2014-15. The 2014-15 data on hand come from them. (abstract via title; memory)
- Steinert-Threlkeld (2017, *APSR*): daily protests in 16 MENA countries over 14 months. Changes in protest are driven by the network *periphery*, not core accounts. (abstract)
- Gonzalez-Bailón et al. (2011, *Sci. Rep.*), Spain 15-M, 87,569 Twitter users. Empirical thresholds k_a/k_in are roughly uniform with peaks at 0 (seeds) and 0.5. Moderate-threshold users who respond to "recruitment bursts" (many neighbours activating in a short window) are the critical mass. Media coverage after 15 May did not shift the threshold distribution, so local pressure still mattered. Global message cascades are rare. (full text)
- Larson et al. (2019, *AJPS*): protest participants' networks were denser and more peripheral-to-each-other ties than non-participants'. (memory; DOI verified)
- Beissinger (2007) and Hale (2013): modular and cascade diffusion. Later adopters act on the *example* of earlier ones with weaker structural conditions, so the success and durability of later cases fall. (abstracts; memory for the mechanism)
- Lang & De Sterck (2014): compartmental ODE for the Arab Spring (memory; not read).

**Contagion theory, thresholds, tipping.**
- Granovetter (1978) and Watts (2002): the cascade window, covered in the earlier survey. The new point is at the *city* level: a national cascade needs either a common shock large enough to cross many local thresholds at once (Floyd) or an inter-city import strength above an invasion threshold.
- Colizza & Vespignani (2007, *PRL*): in metapopulations a second threshold exists, the global invasion threshold R* > 1. It depends on mobility (coupling) × local outbreak size × network heterogeneity, and not on local R0 alone. (memory of the form; DOI verified)
- Centola & Macy (2007), Centola (2010) and Centola et al. (2018), covered in the earlier survey. Cencetti et al. (2023, *PRL*) give a method to distinguish simple from complex contagion from observed spread order on networks. (title and abstract)
- Bursztyn et al. (2021, *AER: Insights*), Hong Kong, field experiment. A one-time incentive to attend a protest raised *later* attendance only when a sufficient fraction of the person's network was also incentivised. This is persistence through local social reinforcement, a complex-contagion mechanism at the micro level. (abstract)

**Space-time count models (the testing toolkit).**
- Held, Höhle & Hofmann (2005) and Meyer & Held (2014, *Ann. Appl. Stat.*, arXiv 1308.5115): the endemic-epidemic multivariate count model, with Y_it | past ~ NegBin(μ_it, ψ) and μ_it = ν_it e_it + λ_it Y_i,t−1 + φ_it Σ_{j≠i} w_ji Y_j,t−1. The weights are a power law of neighbourhood order, w_ji = o_ji^−d (row-normalised), with d estimated jointly; for influenza in southern Germany d̂ = 1.80. Forecasts are compared with proper scoring rules (log score, RPS). Implemented in the R package `surveillance` (Meyer, Held & Höhle). (full text read for the model and scoring sections)
- Gneiting & Raftery (2007): proper scoring rules. Mohler et al. (2011): Hawkes for crime. (memory; DOIs verified)

**Read-only looks at the CCC data on hand (illustration only; no fitting).** These use the claims patterns of the earlier runs, with word boundaries tightened for `ice`, `roe`, `gun`, `nra` and `2a`. No multi-issue or omnibus exclusion was applied. Locality is resolved_locality + resolved_state. The window is 2017-01-02 to 2025-12-22.

| | BLM | gun | abortion | immigration | Isr-Pal |
|---|---|---|---|---|---|
| events | 38,653 | 17,312 | 14,996 | 21,715 | 38,474 |
| distinct localities | 3,783 | 4,605 | 2,282 | 3,662 | 1,396 |
| corr(log weekly count, log weekly active localities) | 0.991 | 0.995 | 0.987 | 0.979 | 0.998 |
| events per active locality-week | 1.81 | 1.36 | 1.29 | 1.24 | 1.77 |
| share of events in top 1% of localities | 0.52 | 0.25 | 0.27 | 0.32 | 0.26 |
| localities active in only 1 week | 0.52 | 0.55 | 0.46 | 0.36 | 0.41 |
| active locality-weeks also active the week before | 0.43 | 0.12 | 0.35 | 0.19 | 0.73 |

The waves below run from day 0 for 28 days. "Persist" is the share of wave localities active in 5 or more of weeks 5 to 52. "Prior" means an event of the same movement in that locality in the previous 2 years.

| wave | wave localities | median first-event day | single-day onset share | active-locality ratio wk4 / wk12 / wk26 of peak | persist | persist with prior / without prior |
|---|---|---|---|---|---|---|
| Floyd 2020 | 2,841 | 8 | 0.13 | 0.17 / 0.05 / 0.03 | 0.070 | 0.295 (n 484) / 0.024 (n 2,357) |
| Wright/Chauvin 2021 | 357 | 8 | 0.16 | 0.18 / 0.28 / 0.26 | 0.232 | 0.274 (303) / 0.000 (54) |
| 7 Oct 2023 | 439 | 7 | 0.08 | 1.08 / 0.69 / 0.99 | 0.549 | 0.885 (104) / 0.445 (335) |
| Dobbs leak 2022 | 631 | 8 | 0.39 | 0.05 / 0.13 / 0.13 | 0.228 | 0.343 (394) / 0.038 (237) |
| Parkland 2018 | 270 | 7 | 0.77 (walkout day) | scheduled days in wk 4-5 | 0.170 | 0.508 (59) / 0.076 (211) |
| Family separation 2018 | 803 | 16 | 0.72 (30 June) | 0.02 / 0.02 / 0.02 | 0.026 | 0.075 (279) / 0.000 (524) |
| June 2025 ICE raids | 1,987 | 8 | 0.93 (14 June) | 0.03 / 0.43 / 0.03 | 0.040 | 0.069 (1,104) / 0.003 (883) |

Floyd wave details:
- New localities by day 0 to 13: 7, 19, 67, 183, 497, 882, 1,124, 1,353, 1,554, 1,740, 1,918, 2,198, 2,381, 2,438.
- Spearman correlation of a locality's first-event day with its distance from Minneapolis: +0.02 (p 0.26), so there was no geographic wave at this resolution and the spread was national.
- Spearman correlation of later persistence with: prior events +0.48; distinct prior organisation strings +0.48; events in the first 28 days +0.52; first-event day −0.39 (later joiners persisted less, Beissinger's pattern).

## 4. The law(s) proposed

**L1. City-level endemic-epidemic law (the core proposal).** For locality i and week t:

Y_it | past ~ NegBin(μ_it, ψ), Var = μ(1 + ψμ),

μ_it = e_i · exp(α_0 + β·s_t + γ·x_t) + λ_i,t · Y_i,t−1 + φ · Σ_{j≠i} w_ji Y_j,t−1

- e_i · exp(...) is the **endemic and common-drive term**. e_i is a size offset (population, or a media-coverage index for the observation process). s_t is the national trigger signal: a dated chronology pulse or national attention, the same for all cities that week. x_t holds slow national covariates (tension, economic load). This term carries the media-broadcast channel that reaches everyone at once.
- λ_i,t · Y_i,t−1 is **local self-excitation**: city memory and recurrence, with logit or log λ_i,t = a_0 + a_1 log(1 + K_i,t−1) + a_2 log pop_i. Here K_i,t−1 is *local* organisational capacity, the distinct named organisations at that city's prior-52-week events, lagged. This is where organisations seed recurrence (Andrews & Biggs; Aidt et al.; Bursztyn et al.). Myers's result predicts a_2 < 0 for responsiveness even though big cities have more endemic activity.
- φ Σ w_ji Y_j,t−1 is **import from other cities**. w_ji is a mixture: (1−ξ) · power law (o_ji + 1)^−d, or great-circle distance, plus ξ · a flat national term. Alternative kernels: CCC-free media-market adjacency (Myers, Andrews & Biggs) or Facebook social connectedness (Flückiger & Ludwig).

What L1 predicts:
- *Stationarity and persistence.* Let A = diag(λ) + φW^T. If its dominant eigenvalue ρ(A) < 1, every pulse decays. The decay rate of the slowest mode is set by ρ(A), and it sits near 1 when organised cities have λ_i near 1. Cities with λ_i ≈ 0 contribute only to the trigger-driven breadth wave.
- *Aggregate decay shape from heterogeneity.* Suppose the import term is negligible after the wave and local branching ratios across cities are spread, say λ ~ Beta(a, b). Then the national count after a pulse decays as E[λ^t] = B(a+t, b)/B(a, b) ∝ t^−b for large t. That is power-law relaxation without any single near-critical unit. Floyd's active-locality ratios (0.17 at week 4, 0.03 at week 26) give a two-point log-log slope of about −0.9. That is descriptive, not a fit, but it is the shape this mixture produces. This competes directly with the "near-critical self-excitation" (Sornette) reading in the brief, and the city-level data can tell them apart. Under a mixture, the per-city decay is geometric and the power law is an aggregation artefact. Under criticality, the per-city decay is itself slow.
- *Wave extent.* A national cascade beyond the trigger's direct reach needs φ · ρ(W) · (typical outbreak size) above an invasion threshold, the analogue of Colizza and Vespignani's R*. Below it, breadth equals what the common drive s_t directly produces.
- *Spread speed.* With w distance-decaying, onset time grows with distance from the origin, as in France 2005. With w flat, or the common term dominating, onset time does not depend on distance, as in Floyd 2020 (ρ = 0.02).

**L2. Depletion inside a wave (Bonnasse-Gahot form).** Add a city susceptible reservoir σ_i that is drawn down by participation and slowly refilled: σ_i,t+1 = σ_i,t + r(σ_i^max − σ_i,t) − c·Y_it/e_i, with the epidemic terms multiplied by σ_i,t/σ_i^max. This gives a fast within-city rise and fall over 2 to 4 weeks. It is the "fatigue" of the cone law, but per city and identifiable from city curves.

**L3. Simple versus complex contagion at the city scale.** Replace the linear import with a threshold function, φ · Ψ(Σ w_ji Y_j,t−1) with Ψ(u) = u^γ/(u^γ + u_c^γ). Here γ > 1 and u_c > 0 is the city-level analogue of Granovetter, Watts and Centola: a city joins only after enough nearby or connected cities have. Bonnasse-Gahot's fitted Ψ was mildly super-linear (γ = 1.27). Linear Ψ is simple contagion. This is a nested test.

**L4. Countermovement as a second type.** Run a bivariate version with Y^c_it and cross-excitation terms κ · Y_i,t−ℓ in the counter mean. The BLM countermovement lag that held 5 of 5 times becomes a city-level cross-excitation with a measurable lag kernel.

**How this sits in the cone model's terms.**
- Cell E is s_t, the common national drive.
- Cell S is the import term: protest elsewhere, seen through media and network kernels.
- Cell I is the local self-excitation λ_i, driven by local K.
- Cell O is Y_it.
- The loop E→S→I→O→E closes when national attention s_t responds to Σ_i Y_it, an endogenous attention equation that would be added.
- The law's "activation A" corresponds to ρ(A), the spectral radius, and "standing" corresponds to the set of cities with λ_i near 1.

Said plainly, the five-cell network is the one-city, mean-field collapse of L1, and the collapse is exactly what throws away the heterogeneity in λ_i that produces persistence. L1 does not need hand-set cell couplings. Every term is a regression-like parameter with a likelihood.

## 5. How to test it on the data on hand

- **Observable.** Counts Y_it of movement events per locality-week, from CCC 2017 to 2025, with locality = resolved_locality + resolved_state. Counties via fips_code are a robustness unit. Optionally a second observable is log(1 + summed size_mean), with missing sizes modelled. The risk set is localities with at least one event of any movement in CCC, which keeps out the structural zeros of places CCC never covers. For BLM that is about 3,800 localities × 469 weeks, mostly zeros; NegBin handles them, and a hurdle variant is the robustness check. Derived observables: the national sum and the fraction of localities active.
- **Inputs.**
  - e_i: locality population. Census population is not on hand, which would need Billy's yes. As a stand-in, use the locality's all-movement event count in 2017 to 2019, which also proxies media coverage.
  - K_i,t−1: distinct named organisations in that locality's prior 52 weeks for that movement, using the existing GENERIC filter.
  - s_t: dated trigger chronology plus national Trends.
  - w: great-circle distances from lat/lon. Media-market or SCI matrices are not on hand and would also be a new download.
- **Likelihood and scoring.**
  - Conditional NegBin likelihood (hhh4 penalised likelihood).
  - Out-of-sample rolling one-step to 12-step forecasts, scored by the log score and RPS at the city level.
  - The decisive comparison: simulate city paths forward, *sum to the nation*, and score the national count with the log score. Do the same for the same horizons used in the persistence test. Report PIT histograms.
- **Baselines (all scored identically).**
  1. Stays-put.
  2. National NegBin autoregression on the national count with the same s_t and x_t.
  3. The per-lag linear regression that scored 0.738 in the persistence test, converted to a predictive distribution.
  4. L1 with φ = 0 (no import).
  5. L1 with λ_i constant (no local K).
  6. L1 with flat w (ξ = 1) versus distance w.
  7. Linear versus threshold Ψ (L3).

  Nested comparisons answer each sub-question:
  - Does space carry information? (4) and (6) against full L1.
  - Do local organisations seed recurrence? (5) against L1.
  - Is the national count the wrong state? (2) and (3) against the summed L1.
- **Spread versus persistence.** As a secondary pre-registered analysis, per wave, regress each locality's later persistence (weeks 5 to 52 active) on onset day, early intensity, prior activity and K. Separately, regress wave-level persistence on spread duration (days from 10% to 90% of localities), with scheduled-day waves flagged by single-day onset share above 0.5. These are descriptive models with a fixed specification, and they need the gate.
- **Unit of generalization.** Fit on BLM plus the four earlier movements together as a hierarchical model: movement-level (a_0, a_1, φ, d, ξ, ψ) drawn from shared hyper-distributions. Then test once on the five held-out movements. The episode is not the unit; the city-week is, nested in movements. With five training movements the hyper-variances are weakly identified, so pre-register partial pooling with stated priors.
- **Pre-registration must fix:**
  - the claims patterns, with the word-boundary fix;
  - the locality definition and risk set;
  - the K window, lag and GENERIC filter;
  - the kernel families and the choice of distance;
  - the treatment of repeaters (included, or flagged and excluded as a sensitivity run);
  - the 2021 and 2025 coding-change dummies in the endemic term;
  - the forecast horizons, scoring rule and decision margin (for example, the summed L1 must beat the best national baseline by a stated log-score difference with a block-bootstrap interval excluding 0);
  - that the five held-out movements are touched once.

## 6. What would make it wrong

- If the summed city-level forecast does **not** beat national-only models on the national log score, the national count is an adequate state for forecasting. City heterogeneity would then be real but not predictive at the horizons that matter.
- If φ ≈ 0 and the distance kernel adds nothing over a flat national term, all synchronisation is via the common drive (media broadcast). Space would matter only through which cities have high λ_i or e_i. Floyd's distance-free onset hints at this for the US today, unlike France in 2005 or the 1960 South.
- If K's coefficient a_1 vanishes once a locality fixed effect or prior-activity count is included, "organisations seed recurrence" reduces to "some cities are protest-prone", a fixed propensity. In that case K is a marker, not a mechanism. The ideal discriminator is time variation in K within a city, not between cities.
- If per-city decay is itself slow (λ_i ≈ 1 in many cities, not a mixture), the power-law tail is genuine near-criticality and L1's heterogeneity story is wrong about the cause.
- If repeaters (standing weekly vigils) account for most of the persistent cities, "persistence" is an artefact of a few organisations' calendars. It would need its own regular-schedule term, not a contagion law.
- If coverage bias drives the result (small cities' later events simply go unreported), the persistence-prior relation could be partly observational. A check is whether it survives restricting to localities with high baseline coverage.

## 7. Sources

| Source | What it gives | Read |
|---|---|---|
| Myers 2000, *AJS* 106:173, doi:10.1086/303110 | severity-weighted, 1-week contagion; susceptibility falls with Black population; TV hub-to-satellite network | full (PDF text) |
| Myers 1997, *ASR*, doi:10.2307/2657454 | local conditions; prior-riot effect reverses late in wave | memory |
| Spilerman 1970, *ASR*, doi:10.2307/2093941 | nonwhite population predicts riot frequency | memory |
| Andrews & Biggs 2006, *ASR* 71:752 | 334 cities, 66 onsets; 7-day inverse-distance kernel; newspaper OR 2.99; CORE OR 2.9; students ×9 | full (PDF text) |
| Strang & Tuma 1993, *AJS*, doi:10.1086/230318 | heterogeneous diffusion event-history models | memory |
| Biggs 2003, *Theory & Society*, doi:10.1023/a:1023905019461; Biggs 2005, *AJS*, doi:10.1086/427675 | positive feedback; strikes as forest fires | memory |
| Aidt, León & Satchell 2021, *J. Politics* 84:209, doi:10.1086/714784 | Swing riots: personal and trade networks, organisers | abstract |
| García-Jimeno, Iglesias & Yıldırım 2022, *AER* 112:41, doi:10.1257/aer.20180124 | rail and telegraph information networks drive diffusion | abstract |
| Bonnasse-Gahot et al. 2018, *Sci. Rep.*, arXiv 1701.07479 | metapopulation SIR, distance kernel parameters, ΔAIC −438 vs flat | full (key sections) |
| Braha 2012, *PLoS ONE*, arXiv 1207.0739 | forest-fire contagion reproduces unrest count distributions | full |
| Campedelli & D'Orsogna 2021, arXiv 2101.06458 | Hawkes; national = meso-scale self-excitation | abstract |
| Bahid et al. 2024, *PLoS ONE* (doi per earlier survey; not resolved in OpenAlex today) | Euromaidan Hawkes; alignment beats geography | earlier survey |
| Davies et al. 2013, *Sci. Rep.*; Baudains, Johnson & Braithwaite 2013, *Appl. Geogr.*, doi:10.1016/j.apgeog.2013.09.010 | London 2011 spatial diffusion | earlier survey / title |
| Flückiger & Ludwig 2025, *J. Public Econ.*, doi:10.1016/j.jpubeco.2025.105373 | CCC county-day; SCI exposure +0.65 pp (day 1), +0.34 pp (day 2) | section |
| Williamson, Trump & Einstein 2018, *Persp. Politics*, doi:10.1017/s1537592717004273 | police killings predict local BLM protest | memory |
| Steinert-Threlkeld 2017, *APSR*, doi:10.1017/s0003055416000769 | periphery drives Arab Spring protest | abstract |
| Gonzalez-Bailón et al. 2011, *Sci. Rep.*, arXiv 1111.5595 | empirical thresholds; recruitment bursts; critical mass | full |
| Larson et al. 2019, *AJPS*, doi:10.1111/ajps.12436 | network structure of protest participants | memory |
| Beissinger 2007, *Persp. Politics*, doi:10.1017/s1537592707070776; Hale 2013, *ARPS*, doi:10.1146/annurev-polisci-032211-212204 | modular / cascade diffusion; weaker late adopters | abstract / memory |
| Lang & De Sterck 2014, *Math. Soc. Sci.*, doi:10.1016/j.mathsocsci.2014.01.004 | Arab Spring compartmental model | not read |
| Granovetter 1978; Watts 2002, *PNAS*, doi:10.1073/pnas.082090499; Centola & Macy 2007; Centola 2010, *Science*, doi:10.1126/science.1185231; Centola et al. 2018, *Science*, doi:10.1126/science.aas8827 | thresholds, cascade window, complex contagion, 25% tipping | earlier survey / memory |
| Cencetti et al. 2023, *PRL*, doi:10.1103/physrevlett.130.247401 | distinguishing simple and complex contagion | abstract |
| Bursztyn et al. 2021, *AER: Insights*, doi:10.1257/aeri.20200261 | persistence needs network-level mobilisation | abstract |
| Colizza & Vespignani 2007, *PRL*, doi:10.1103/physrevlett.99.148701 | global invasion threshold in metapopulations | memory |
| Held, Höhle & Hofmann 2005, *Stat. Model.*, doi:10.1191/1471082x05st098oa; Meyer & Held 2014, *Ann. Appl. Stat.*, arXiv 1308.5115 | endemic-epidemic NegBin model; power-law weights (d̂ = 1.80, influenza); logS and RPS | full (model and scoring sections) |
| Gneiting & Raftery 2007, *JASA*, doi:10.1198/016214506000001437 | proper scoring rules | memory |
| Mohler et al. 2011, *JASA*, doi:10.1198/jasa.2011.ap09546 | Hawkes for urban events | memory |
| Oliver & Myers 2003 (OUP chapter), doi:10.1093/0199251789.003.0008 | networks, diffusion, cycles | memory |
| CCC event files on hand (BLM and four earlier movements only) | the descriptive tables in section 3 | read-only look |

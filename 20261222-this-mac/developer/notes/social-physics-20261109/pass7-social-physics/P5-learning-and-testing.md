# P5: How to discover the law from data and test whether it generalizes (agent-written 2026-11-09)

Strand P5 of research pass 7 (`BRIEF.md`). Question: how should the law be discovered from data, and its generalization tested correctly? Read before writing: `BRIEF.md`, `../persistence/PREREGISTRATION.md`, `../persistence/ml_pipeline/PIPELINE.md`, the first part of `../../cone-model/PROOF-DYNAMICS.md`. Searches: 35 Emergent Mind calls, plus alphaXiv full text, PMC, web search. No data for the five held-out movements was opened. No fitting was done on real data. Section 3.7 has two small simulations on simulated data, and some read-only moments of the BLM series. Those are marked exploratory.

---

## 1. The answer

1. With one to ten movements of about 450 noisy weekly counts each, the methods that can work are small ones: a **latent state-space model** with two to four hidden states, a **count likelihood** (negative binomial), dated trigger inputs, and **partial pooling** across movements. The methods sold as "law discovery" mostly cannot work here. Neural ODEs, reservoir computing and wide SINDy libraries need long, clean, densely sampled trajectories, and we have short, overdispersed, irregularly forced ones.
2. Billy's eigenvectors and eigenvalues are reachable, but only the right way. A linear latent law x(t+1) = A·x(t) + B·u(t) is a Koopman/DMD model. A's eigenvalues are the movement's decay rates (half-lives) and cycles (periods), and its eigenvectors are the modes ("which cells move together").
3. Estimated naively from the counts, those eigenvalues come out badly biased. In a simulation built to look like our data (section 3.7), plain DMD on log counts read a true 23-week half-life as about 10 weeks and a 1.4-week half-life as about 0.7 weeks. Pooling five series narrowed the interval but kept the bias. The eigenvalues have to be estimated inside a filter (Kalman or particle) that separates measurement noise from the state.
4. The BLM series already says a latent state is needed. Week-to-week changes have a lag-1 autocorrelation of −0.26, the fingerprint of measurement noise on a smooth state. Read with a local-level model, roughly half the variance of weekly changes is noise that no law can predict. And the autocorrelation of the level alone implies that damped persistence beats stays-put by about 13%. That is most of the plain regression's 18% advantage on BLM, so one slow eigenvalue, not a five-cell network, is the thing to beat.
5. The right unit of generalization is the **movement**, and the right formal object is a **hierarchical model**. Shared law parameters φ (the form, signs, coupling structure, the distribution of half-lives) sit above movement-level parameters θ_m drawn from p(θ | φ).
6. "The law generalizes" then means three checkable things:
   - a new movement's weekly forecasts are better than strong baselines under a proper scoring rule, both zero-shot (θ from the population) and few-shot (θ learned causally from that movement's own past);
   - the spread of θ_m across movements is small next to their estimation error, or at least the signs and the ordering of the modes agree;
   - a shared-parameter panel model is not much worse in held-out likelihood than separate per-movement models.
7. The civil-unrest forecasting record sets expectations. Independently scored systems (EMBERS) earned their skill mainly from **announced, planned protests** and history, and missed the onsets of the biggest surprises. The VIEWS escalation competition found that most models lost to "no change". In social prediction generally, the best models explain under half the variance (Twitter cascades, R² ≤ 0.48), and in the Fragile Families challenge 160 teams barely beat a four-variable benchmark.
8. Realistic success is therefore a modest, honestly measured gain over damped persistence, seasonality and a count autoregression. Beating stays-put on the training set (2%) is not success.
9. The next pre-registration should look different from the current one:
   - score full predictive distributions of raw counts (log score and ranked probability score), not the mean squared error of log counts;
   - use weekly rolling origins with time-series-robust tests, combined across movements by meta-analysis, rather than episode sign tests that treat overlapping episodes as independent;
   - include a seasonal and a count-autoregressive baseline, and a placebo-trigger control;
   - fix in advance what counts as a structural result (eigenvalues, signs) as well as what counts as a forecast result.
10. Interpretability is kept by building the law so that its parameters *are* the cone's terms. Each latent dimension is a cell, each observed channel (search attention, organisations, protest, opposing protest) loads on one cell, the sparsity pattern of A is the loop, and the eigen-decomposition of the fitted A is reported as the result. Then "is there a loop?" and "is persistence a slow mode?" become tests rather than declarations.

---

## 2. What our approach missed

1. **No latent state, no measurement model.** The law ran on hand-set activations and read protest out through a single gain G, fitted last. The observation noise visible in the data (section 3.7) went into the error unmodelled. A latent-state model would also have exposed the negative gain at once, as a sign-constrained loading that would not fit, instead of letting it pass silently into a forecast that reads the law upside down.
2. **Top-down form, then a tiny grid.** Four parameters were searched on 192 grid points, and the grid was flat (top 5 within 0.002). A flat likelihood surface means the data do not identify those parameters. The literature's answer is to choose a model whose parameters *are* identifiable at this data size (few states, linear or mildly nonlinear) and to check identifiability (profile likelihood, sloppiness) before claiming anything (Auger-Méthé et al. 2021; Transtrum-style sloppiness, Tönsing et al. 2016 abstract).
3. **Transplant instead of pooling.** Freezing BLM constants and applying them to other movements tests "is BLM typical?", not "is there a shared law?". In a hierarchical model the BLM fit would be one draw from the population. The test movements would get movement-level parameters, either from the population distribution (zero-shot) or learned causally from their own history (few-shot, which a filter does automatically).
4. **Wrong scoring.** The mean squared error of log(1+x) is not a proper score for a count distribution and says nothing about calibration. Every serious forecasting programme reviewed here scores the whole predictive distribution: the VIEWS challenge uses CRPS, log score and interval scores; the COVID forecast hubs use the weighted interval score; EMBERS used a Brier-type confidence score.
5. **Weak baselines, and the strong baselines left out.** Stays-put is the weakest sensible baseline for a mean-reverting series. Missing:
   - damped persistence or a local-level (Kalman) model;
   - a count autoregression (INGARCH / NB-ARX: lagged counts, lagged intensity and covariates, essentially a discrete-time Hawkes process);
   - seasonality and calendar: Pride in June, May Day, Women's March anniversaries, Earth Day and scheduled climate strikes. The step 0 notes already show the LGBTQ peak is Pride month;
   - a "climatology" baseline: the empirical distribution of the past 52 weeks, VIEWS's "conflictology".
6. **Pseudo-replication in the tests.** Episodes within a movement overlap and share a state. Treating 97 episodes as independent draws in a sign test overstates the evidence. Weekly origins are also autocorrelated. The unit for the claim "the law generalizes" is the movement, and there are five; "same direction in 4 of 5" has a one-sided binomial p of 0.19 under a coin flip.
7. **Peeking versus ex-ante was never separated.** Every forecast starts from observed week 0. Martin et al. (2016) separate "peeking" predictions (X will be big because it is big now) from ex-ante predictions (X will be big because of its features). Peeking gets most of the available accuracy. Our question, persistence after a trigger, is a peeking question, which is fine, but then the bar is a damped peeking baseline, not stays-put. The truly ex-ante question (which triggers ignite?) is a separate and much harder test, and it was never posed.
8. **No predictability ceiling.** We never asked how well a perfect model could do. Martin et al. bound it by simulation from the fitted generative model. Our measurement-noise share (section 3.7) gives a first rough ceiling.
9. **Movements treated as independent.** The omnibus 2025 protests show coupled issues. A multi-movement latent model (or DMD on the panel of movement series) would find a common "protest climate" mode, which may be most of what any single-movement law is capturing.

---

## 3. Established results

### 3.1 Equation discovery (SINDy family)
- **SINDy** (Brunton, Proctor, Kutz 2016; abstract/memory) picks a few terms from a library of candidate terms by sparse regression of estimated derivatives on the library. It needs derivative estimates, and noise in counts makes these poor.
- **Weak SINDy** (Messenger & Bortz 2021; abstract) integrates against test functions instead of differentiating, which makes it far more noise-robust. **Ensemble-SINDy** (Fasel, Kutz, Brunton & Brunton 2022; title and abstract via search, details memory) bootstraps the data and the library and reports **inclusion probabilities** per term, the right output for a low-data claim ("the K→protest term appears in 85% of bootstraps"). The hybrid weak-form ecology paper (2405.20591; abstract) handles boom-and-bust populations with sparse, intermittent data and long-term discrete updates, which is the closest analogue to episodic protest.
- **Stochastic SINDy** (Boninsegna, Nüske & Clementi 2018; abstract): drift and diffusion of an SDE by sparse regression. Correct in the infinite-data limit, and cross-validation is needed to set sparsity.
- **Model selection** (Mangan et al. 2017; abstract): run SINDy to a Pareto front, then compare with AIC/BIC; "strong / weak / no support" categories.
- **EKF-SINDy** (2404.07536; title only): wraps SINDy inside an extended Kalman filter, so the state is filtered, not differenced. This is the variant that fits our measurement problem.
- **Data needs.** With L candidate terms and d state variables the regression has d·L unknowns. A quadratic library in three variables (protest, organisations, attention) has 10 terms per equation, 30 in all. With about 450 noisy weekly points and fewer than 40 trigger episodes per movement, only a small, theory-restricted library (about 4 to 8 terms per equation) is realistic, and only with ensembling and a filter.

### 3.2 Koopman operator and DMD (the eigenvectors and eigenvalues)
- Koopman theory represents a nonlinear system by a linear operator on observables. DMD estimates it by least squares over snapshot pairs. Its eigenvalues λ give growth or decay (|λ|) and frequency (arg λ), and its eigenvectors give the modes (Brunton, Budišić, Kaiser & Kutz 2022 "Modern Koopman theory", title; Williams, Kevrekidis & Rowley 2015 EDMD, title; memory for content).
- **DMD with control** (Proctor, Brunton & Kutz 2016; abstract): separates the system's own dynamics from the effect of inputs. Without it, "the dynamics and the modes will be corrupted by external forcing". Our triggers are exactly such inputs.
- **Noise bias** (Dawson et al. 2016, abstract; Hemati et al. 2017, abstract): plain DMD is analytically biased by sensor noise. The fixes are forward-backward averaging, total least squares, or bias correction with the known noise. **BOP-DMD** (Sashidhar & Kutz 2022; abstract) adds bagging, which gives uncertainty on the eigenvalues. Our simulation (3.7) reproduces the bias at our data size.
- **Stochastic Koopman** (subspace DMD, 1705.04908, title): for noisy, stochastic systems the object is the expectation operator. A linear-Gaussian state-space model fitted by Kalman filtering or EM is its likelihood-based estimate.

### 3.3 Neural ODEs, universal differential equations, reservoir computing
- **Universal differential equations** (Rackauckas et al. 2020; abstract, details memory) embed a small neural network for an unknown term inside a mechanistic equation, then distil the network into a formula with SINDy. This is the principled form of "learn the law with a neural net". It still needs enough data to pin down the network. At our size, the residual network would have to be tiny and heavily regularized, with the mechanistic part carrying the load.
- **Reservoir computing**, for example "Attractor reconstruction by machine learning" (1805.03362, title), forecasts chaotic, autonomous, low-noise systems well from long training runs (memory: thousands of steps). Our system is driven by exogenous triggers, noisy and nonstationary. Not suitable as a law-finder. At best it is a black-box baseline, and it would have to beat the simple ones.
- **Deep versus simple forecasters**: tuned gradient boosting matched or beat most deep forecasting models on nine benchmarks (Elsayed et al. 2021; abstract). In the VIEWS escalation competition "most (but not all) of the models … are beaten … by a basic 'no-change' model" (VIEWS 2023/24 challenge paper, full).

### 3.4 Latent state-space models for counts
- **Ecological state-space models** (Auger-Méthé et al. 2021, Ecological Monographs; abstract) separate process noise from observation error, handle count observations, and catalogue the hidden estimation problems: the two variances are hard to identify, likelihoods are flat, and there are boundary estimates. This is the closest methodological home for our data.
- **Poisson-gamma dynamical systems** (Schein, Zhou & Wallach 2016; abstract): a latent dynamical system for multivariate counts, with shrinkage priors that avoid overfitting, interpretable latent structure, and better prediction than alternatives on real count data. Latent Gaussian count time series (Jia et al. 2021; abstract): particle filtering for count series with any marginal, including the negative binomial.
- **Switching and recurrent switching linear dynamical systems** (Fox et al. 2011, abstract; Linderman et al. 2017, abstract): the series is cut into segments, each governed by its own linear law, and in the recurrent version the switching depends on the continuous state. That is a threshold: an excitable cell is a recurrent switch from "rest" to "lit" when the state crosses a boundary. This is the statistical form of the cone's excitability premise P8.
- **Panel mechanistic models** (Bretó, Ionides & King 2020, JASA; abstract): "a collection of independent stochastic processes, generally linked through shared parameters while also having unit-specific parameters", for arbitrary nonlinear partially observed models, by iterated filtering, which needs the model only as a simulator. This is exactly the hierarchical "shared law, movement-level parameters" design. The software is pomp and panelPomp (King et al. 2016; abstract). The canonical analogue is measles across UK cities: one TSIR-type law, city-level parameters (He, Ionides & King 2010; memory).

### 3.5 Multi-environment learning of dynamics
- **LEADS** (Yin et al. 2021, NeurIPS; abstract): f_e = f + g_e, a shared dynamics plus environment-specific terms kept as small as possible. The authors prove lower sample complexity than either one pooled model or separate per-environment models, shown for linear dynamics.
- **CoDA** (Kirchmeyer, Yin et al. 2022, ICML; full text read in part: intro, method, setup): environment parameters θ_e = θ_c + W·ξ_e. The shared W spans a low-dimensional subspace, and ξ_e is a context vector of dimension at most 2. A new environment is fitted by learning only ξ_e from **one trajectory**, and the learned ξ_e maps onto the true physical parameters "with minimal supervision". It was tested on simulated ODEs and PDEs with many training trajectories per environment, far richer than our data.
- The statistical version of both is the hierarchical model: θ_m = θ_0 + W·ξ_m with ξ_m ~ N(0, I), or θ_m ~ N(θ_0, Σ). With 5 to 10 movements, Σ can be estimated only in one or two directions, so a low-rank structure is forced on us anyway. CoDA's d_ξ ≤ 2 is the same conclusion reached from the machine-learning side.
- **Context-aware dynamics, HyperDynamics, Meta-SGD** (titles only): the same idea in reinforcement learning. Gradient-based meta-learning is "known to overfit when little data is available for adaptation" (CoDA, full).

### 3.6 Evaluation, predictability limits, and civil-unrest forecasting results

**Proper scoring for counts.**
- Use log score, ranked probability score (CRPS for counts) and Dawid-Sebastiani, with calibration checked by the non-randomized PIT histogram and marginal calibration (Czado, Gneiting & Held 2009; memory, cited by the VIEWS paper, full). Gneiting & Raftery 2007 define propriety (memory).
- **The forecaster's dilemma** (Lerch et al. 2017; abstract): scoring only on extreme outcomes, for example only on episodes after big triggers, "is bound to discredit skillful forecasts". Use threshold-weighted proper scores instead.
- This bears on our episode-only scoring: scoring at all weekly origins and reporting episode weeks as a weighted score is safer.
- Comparing two forecasters over time uses Diebold-Mariano, or Giacomini-White when the models are estimated, with HAC errors (memory).
- Ensembles of models beat individual ones. In the US COVID-19 mortality hub, the ensemble was the most consistently accurate, and about two-thirds of 27 models beat the naive baseline (Cramer et al. 2022, PNAS; abstract via repository summaries).

**Predictability limits.**
- Martin, Hofman, Sharma, Anderson & Watts (2016; full):
  - the best Twitter cascade-size model reaches R² 0.48, and a single feature, the seed user's past success, does almost as well;
  - in simulation, even perfect knowledge of a homogeneous system bounds R² at about 0.93 to 0.965, and quality varying by only 15% across items drops the ceiling to 0.60;
  - they distinguish "peeking" from ex-ante prediction;
  - they insist on evaluation "only with respect to the most relevant baseline".
- Salganik et al. 2020, Fragile Families (PNAS; via PMC, section): 160 teams; the best holdout R² was about 0.2 for GPA and material hardship and about 0.05 for the other four outcomes; and "the simple benchmark model with only a few predictors was only slightly worse than the most accurate submission" (four variables: three birth-time covariates plus the outcome's own earlier measure).
- Hofman, Sharma & Watts 2017 (Science) and Hofman et al. 2021 (Nature) (memory) argue for integrative modelling: explanatory models must be scored on out-of-sample prediction against standard benchmarks, and stated predictability limits are themselves results.
- Permutation-entropy predictability (Garland, James & Bradley 2014; abstract): a model-free estimate of how much predictive structure a series has, across 120 series. Useful as a cheap ceiling check per movement.

**Civil-unrest forecasting practice: EMBERS, IARPA Open Source Indicators (OSI) programme** (Ramakrishnan et al. 2014, abstract; Muthiah et al. 2016, full):
- **Setup.** City-day forecasts for 10 Latin American countries, scored independently by MITRE against a human-coded record. Five models: planned-protest detection, dynamic query expansion on Twitter, a volume-based LASSO on many sources, cascade regression, and a base-rate model.
- **Results** (months 12/24/36): lead time 3.9/7.5/9.8 days, recall 0.80/0.65/0.79, precision 0.59/0.94/0.87, quality score 2.57/3.1/3.4 out of 4 (target 3.5 by month 36, not met). About double the base-rate model's perfect matches in 2013.
- **What predicts.** About 68% of Brazilian Spring alerts came from the **planned-protest** model, which reads announcements of dates and places. Social media mainly bought recall; traditional news bought lead time. Removing social media cost 14% recall, and lead time went *up* 30%.
- **Misses.** The onset of the Brazilian Spring; the magnitude of the Brazil 2015 surge (traced to a broken date tagger, an observation-process failure); Mexico 1 December 2014, a symbolic anniversary date the system could not read.
- **The authors' own taxonomy** is cause × timing:
  - planned events (forecastable);
  - recurring events (forecastable);
  - spontaneous events (cause known, timing not; the hard core);
  - black swans (not forecastable; momentum is forecastable once started).
- **ACLED CAST** (web, monthly reports): six-month forecasts of organised political violence, not protests. Monthly aggregate errors range from about 1% to 18% of event counts, with under-prediction in the largest deviations. No protest-specific accuracy report was found.
- **VIEWS** (2023/24 challenge paper, full): the target is the full predictive distribution of fatalities, scored by CRPS, log score and mean interval score. Benchmarks are "exactly zero", "last historical" with Poisson draws, and **"conflictology"**: the empirical distribution of the unit's own past 12 months, "long … a common practice in meteorology". Its predecessor's lesson was that no-change beat most models.
- Braha 2012 (PLoS ONE; abstract): yearly unrest counts in 170 countries, 1919-2008, have distributions reproduced by one spatially extended contagion model. This is "universal law" evidence at the level of distributions, not forecasts.

### 3.7 Read-only facts about BLM and two small simulations (exploratory)

**BLM weekly series** (`persistence/ml_pipeline/series/blm.csv`, 469 weeks, moments only, nothing fitted):
- Raw weekly counts: median 34, mean 57, variance/mean ratio **666**, which is extreme overdispersion. A Poisson likelihood is wrong; at least a negative binomial with a time-varying mean is needed.
- Autocorrelation of log counts at lags 1, 4, 12, 26 and 52 weeks: 0.91, 0.81, 0.66, 0.52, 0.33. That is far slower than a single AR(1) would give (0.91¹² = 0.31 at lag 12), so there are several timescales, a trend, or near-critical persistence. Equivalent independent sample size for the mean: about 23 weeks.
- Lag-1 autocorrelation of weekly *changes*: **−0.26**. Under a local-level model (state plus noise), this implies a measurement-noise variance of about 0.08 (sd about 0.28 log points) against a state innovation variance of about 0.14 per week. Roughly **half the variance of weekly changes is measurement noise**. Poisson sampling alone at 34 events would give about 0.03, so most of the noise is news coverage, coding, or overdispersion.
- From the autocorrelation function alone, over horizons 1 to 12, damped persistence toward the series mean has an implied mean squared error of 0.688 against 0.793 for stays-put, **13% lower** (in-sample, whole series). On the 377 origins, the declared plain regression was 18% better than stays-put. Most of that edge is plausibly regression to the mean, which is one slow eigenvalue.

**Simulation 1: DMD eigenvalues at our data size** (`/private/tmp/claude-501/-Users-wrm--claude-spares-spare-W8gIFK/f489dab1-33f4-4db4-b41c-c77a80e26479/scratchpad/p5sim/sim.py` (temporary scratch; not kept), simulated data only, 300 replicates):
- **Setup.** A 2-cell latent linear law with true |λ| = 0.97 (half-life 23 weeks) and 0.60 (1.4 weeks), about 9 trigger pulses per 450-week series, negative-binomial counts with dispersion 2 around exp(3.5 + x₁).

| Data used | Slow mode: median [90% range] | Fast mode: median [90% range] |
|---|---|---|
| The latent state itself, one series | 0.984 [0.967, 0.991] | 0.592 [0.525, 0.658] |
| Log counts, 2-delay embedding, one series | **0.933 [0.874, 0.964]** | **0.384 [0.319, 0.461]** |
| The same, five series pooled | 0.938 [0.917, 0.953] | 0.388 [0.356, 0.417] |

- **Reading.** Measurement noise shrinks the eigenvalues: the slow half-life reads as about 10 weeks instead of 23, and the fast mode as about half its true value. Pooling five movements cuts the spread by about half but does not touch the bias. The eigenvalues must be estimated with a measurement model (Kalman or particle filter, total-least-squares DMD, or forward-backward DMD), which the DMD-noise literature predicts.

**Simulation 2: the eigenstructure of the cone's own loop** (closed form, checked numerically):
- **Setup.** Four cells E→S→I→O→E, each keeping a share d of its activation per week, each passing a share w to the next cell.
- **Eigenvalues.** λ = d + w·{1, i, −1, −i}, since the loop matrix is circulant (Theorem 1 of PROOF-DYNAMICS, discrete-time form).
- **Example.** With d = 0.7 and w = 0.25:
  - slow real mode 0.95 (half-life 13.5 weeks);
  - complex pair 0.7 ± 0.25i, modulus 0.74 (half-life 2.3 weeks), period 18 weeks;
  - fast mode 0.45.
- **Consequence.** The loop's reinforcement is what makes the slowest mode slow: persistence approaches criticality as d + w → 1. The loop's cycle is heavily damped whenever d is well below 1, so in noisy weekly data the loop's visible signature is the **slow real mode, not an oscillation**.
- This ties three of the brief's hypotheses together: loop reinforcement, a slow reservoir, and near-critical self-excitation are one eigenvalue near 1 seen three ways. With 450 noisy weeks, a damped 18-week cycle with a 2.3-week half-life is not detectable; a 13-week slow mode is.

---

## 4. The law(s) proposed

This strand proposes a *form for learning*, not a finished law. It is written so that its parameters are the cone's terms.

### 4.1 Hierarchical latent count law (the main proposal)

State, one per cell (a sparse subset of the cone's cells, d = 2 to 4): x_m(t) = (attention / outside E, organisations / inside S or I, protest / output O, countermovement C).

**Law of motion**

x_m(t+1) = A_m·x_m(t) + B_m·u_m(t) + s_m(t) + w_m(t),   w ~ N(0, Q_m)

- u_m(t) is the dated trigger events from the blind chronologies, entering cell E (and C).
- s_m(t) is a declared calendar input (anniversaries, Pride, May Day, Earth Day, scheduled strikes), which is the EMBERS lesson that planned and recurring events carry the skill.

**Observation**

y_{m,c}(t) ~ NegBin(mean = exp(a_{m,c} + C_c·x_m(t)), dispersion r_c), for channels c ∈ {protest events, opposing events, distinct organisations, search attention}.
- Each channel loads on its own cell, with the loading's sign fixed positive.
- Search attention could take a Gaussian log observation instead.
- Coding breaks enter as known shifts in a_{m,c} at 2021-01-01 and 2025-01-01, instead of dropping the episodes.

**Structure (the loop)**
- A has nonzero diagonal (self-retention) plus the loop entries A_{S←E}, A_{I←S}, A_{O←I}, A_{E←O}, plus A_{C←O} and A_{O←C} for the countermovement.
- Every other entry is zero under H_loop and free under the alternative.

**Hierarchy (what "law" means)**

θ_m = (diag(A_m), loop weights, B_m) = θ_0 + W·ξ_m, with ξ_m ~ N(0, I), rank of W ≤ 2.

The law is (form, θ_0, W) and the noise scales. The movement-level quantities are ξ_m, the baselines a_{m,c} and the dispersions.

**What it predicts**
- **Decay after a trigger** is a sum of exponentials with half-lives −ln 2 / ln|λ_k(A_m)|. The slow real mode near 1 is persistence. Whether it is organisational (its eigenvector loads on S or I) or attentional (loads on E) is read off the eigenvector, not declared.
- **Thresholds**, if needed, enter via the recurrent-switching extension (4.2).
- **Cycles** are complex eigenvalue pairs, with periods 2π/arg λ. The prediction from Simulation 2 is that they will be heavily damped.
- **Spread** is outside this form unless the state is made spatial (states by region). That belongs to another strand.

**Where it sits in the cone model**
- The cells are the latent dimensions.
- The loop is A's sparsity pattern and the sign of its loop weights.
- The Helmholtz split is A's symmetric and antisymmetric parts.
- A is the fixed point, x* = (I − A)⁻¹ times the mean input.
- The compass directions are A's eigenvectors exactly when A is circulant (PROOF-DYNAMICS Theorem 1). If the fitted A is far from circulant, that theorem's premise (P3, identical rates) is refuted by data. That is a result worth having.
- Standing has no counterpart here.

### 4.2 Two alternatives to keep in the comparison
- **Count autoregression / discrete Hawkes (INGARCH-X)**: λ_t = ω + Σ α_i·y_{t−i} + β·λ_{t−1} + γ·u_t + δ·(lagged organisations, attention). Persistence is α + β near 1 (near-critical), with no hidden reservoir. Distinguishing this from a slow latent mode is a likelihood comparison. With 450 weeks it may not resolve power-law from two-exponential relaxation; say so in advance.
- **Recurrent switching LDS**: two or three regimes (abeyance, mobilisation, countermobilisation), each with its own A, with switch probabilities depending on x. This is the statistical form of excitability. Use it only if 4.1 leaves structured residuals at onsets, because each regime multiplies the parameters.

### 4.3 How a learned law stays interpretable
- Report **eigenvalues with intervals** (bagged or posterior), the **eigenvector loadings on named cells**, and the **inclusion probability of each structural term** (ensemble or posterior), not a black box.
- Use a library or sparsity pattern made of terms the cone names. Anything extra must earn its place in held-out score, the E-SINDy / UDE logic: learn a small residual, then distil it into a named term or drop it.
- Fix the signs of observation loadings and the direction of the loop (P1) as constraints. Then the "negative gain" failure cannot happen, and a constrained model losing to an unconstrained one is itself a refutation of the constraint.

---

## 5. How to test it on the data on hand

**What can work at this size** (about 450 weeks, 15 to 40 episodes, 1 to 10 movements):

| Method | Verdict | Why |
|---|---|---|
| Linear-Gaussian or negative-binomial latent state model, d ≤ 4, Kalman or particle filter | **Yes** | Few parameters (about 10 to 25 shared plus a few per movement), handles noise and inputs, gives eigenvalues directly |
| Panel POMP / hierarchical Bayesian version of the above | **Yes (main tool)** | Built for shared plus unit-specific parameters, count data, simulation-based |
| INGARCH-X / negative-binomial ARX | **Yes (baseline and rival)** | Strong, cheap, interpretable as near-criticality |
| DMD with control, total-least-squares or bagged, on log counts | Exploratory only | Biased by noise (3.7); good for a first look at modes across the panel of 10 movements |
| Ensemble or weak SINDy on filtered states, library ≤ 8 terms per equation | Maybe, as a structure check | Inclusion probabilities across movements test "same form" |
| Switching / recurrent switching LDS | Maybe, pooled | Regime switches number about 20 to 60 per movement |
| CoDA- or LEADS-style neural, neural ODE, UDE with a large network | No | Too few trajectories; the published successes use many clean simulated ones |
| Reservoir computing, deep forecasters | No, except as a black-box baseline | Need long autonomous runs; lose to simple baselines in benchmarks |

**The observable**
- Primary: weekly raw counts of movement-coded CCC events, national, with the existing pattern rules and the omnibus exclusion.
- Secondary channels: opposing events, distinct named organisations (same week, as an *observation* of the organisation cell, not an input, which removes the circularity problem: organisations counted at protests are a noisy reading of the latent capacity, not a cause entering the forecast), search attention, and a size-weighted count as a robustness check.

**The likelihood and scoring rule**
- Negative-binomial observation likelihood for fitting.
- For evaluation, the full predictive distribution at horizons 1, 2, 4, 8 and 12 weeks, scored by:
  - **log score** (primary);
  - **ranked probability score** (secondary);
  - **PIT histograms** for calibration;
  - **skill** = 1 − score/score(baseline).
- Episode weeks are reported with a threshold-weighted score, to avoid the forecaster's dilemma.

**Baselines (all probabilistic)**
- B1: stays-put, a random walk on log counts with the empirical spread.
- B2: climatology, the empirical distribution of the movement's past 52 weeks.
- B3: seasonal climatology, same calendar week in past years plus level.
- B4: local level / damped persistence (Kalman).
- B5: INGARCH-X / negative-binomial ARX with lagged counts, lagged organisations, attention and triggers. This is the probabilistic successor of the declared plain regression, the number to beat.
- B6: an equal-weight ensemble of B1 to B5. EMBERS, the COVID hubs and VIEWS all found ensembles hard to beat.

**The unit of generalization and the three levels**
- **G0, temporal**: same movement, later years. A rolling origin with the model refitted only on the past.
- **G1, zero-shot movement**: a new movement with ξ_m set to 0 (the population law) and only the baselines a_{m,c} learned causally.
- **G2, few-shot movement**: a new movement with ξ_m learned causally from its own past weeks (the filter does this online). This is CoDA's adaptation, and the realistic use case.
- **G-form, structural**: run the same model selection independently on each training movement; the law's form generalizes if the same terms are selected (inclusion probability ≥ 0.8) in most movements and the slow eigenvalue's interval overlaps across them.

**Training and test split**
- Train: BLM plus gun, abortion, immigration, Israel-Palestine (five movements; their outcomes are already seen, so they can only be training data).
- Test: the five held-out movements, once.
- With 5 + 5 movements, leave-one-movement-out cross-validation *within the training five* chooses model size (d, rank of W, library), before the test is touched.

**Sample sizes and power, stated in advance**
- Per movement there are about 450 rolling origins × 5 horizons, but they are strongly autocorrelated. Test each movement's mean score difference with a Diebold-Mariano / Giacomini-White test using Newey-West HAC errors (lag 12).
- Combine the five held-out movements' skill estimates with a **random-effects meta-analysis** and report the pooled skill, its 95% interval, and the between-movement variance τ².
- The pre-registration should admit that a movement-level claim with n = 5 can only be weak. 5 of 5 positive has p = 0.031 one-sided by sign; 4 of 5 has p = 0.19.

**What "the law generalizes" means, fixed in advance**

All three must hold:
- (i) The pooled G2 log-score skill over B5 *and* over B6 is above 0 with a 95% interval excluding 0, at horizons 4 to 12 weeks.
- (ii) τ² of that skill does not swamp it: at least 4 of 5 movements show positive point estimates.
- (iii) The panel model with shared θ_0 and W is within a pre-declared margin of separate per-movement models in held-out log likelihood, for example less than 2 nats per 100 weeks worse.

Reported but not tested: G1 (zero-shot), which is expected to be weaker.

**Structural claims fixed in advance, each with its refutation**
- **The slow mode.** The largest eigenvalue of A_m has a 90% interval inside (0.85, 0.995) in at least 4 of 5 test movements, *and its eigenvector loads mainly on the organisation cell* (the persistence-is-organisational hypothesis) rather than on attention.
- **The loop.** The loop-constrained A is not worse in held-out score than an unconstrained A by more than a declared margin, and all four loop weights are positive with posterior probability above 0.9.
- **The countermovement.** A_{C←O} > 0 with a declared lag structure (the one BLM result that held, 5 of 5).

**Controls**
- **Placebo triggers**: the same model with trigger dates shifted by a random 8 to 26 weeks must score worse; otherwise the triggers are not doing the work.
- **Ceiling**: simulate from the fitted model, re-forecast, and report the skill a perfect model would get. If the real skill is near the ceiling, the remaining error is noise, which is itself a result.
- **Permutation entropy** per movement as a model-free predictability check.

**What the pre-registration would also fix**
- The data rules (as now).
- The coding-break handling (shifts, not exclusion).
- The model sizes allowed (d ≤ 4, rank W ≤ 2).
- The fitting method (panel iterated filtering or Bayesian, with declared priors).
- Every baseline, horizon and score.
- The calendar input list, written by agents who do not see the series, like the trigger chronologies.
- Steps run in order, with Billy's gates: an identifiability check on simulated data from the declared model at our sizes (Simulation 1, done properly) *before* any real fit.

---

## 6. What would make it wrong
- **The slow eigenvalue is not shared.** If the five held-out movements' slow-mode intervals do not overlap, or the eigenvector loads on different cells in different movements, there is no common law of persistence at this level. Each movement then has its own dynamics, and the hierarchy reduces to separate models (τ² large).
- **The skill is calendar plus persistence.** If B5 or B6 (count autoregression, seasonal climatology) matches the latent law on held-out log score, the dynamics add nothing beyond persistence and calendar. That would echo the current BLM result (law 0.880 against regression 0.738) and the Fragile Families and VIEWS lessons.
- **Placebo triggers do as well.** Then triggers carry no forecasting information past week 0, and the excitable-cell premise has no observable consequence at weekly national resolution.
- **The loop constraint costs.** If the unconstrained A beats the loop-constrained A clearly, or the loop weights come out with mixed signs, the directed loop E→S→I→O→E is not in these data. PROOF-DYNAMICS P1 would then be a stipulation with no empirical support at this resolution.
- **Identifiability fails on simulation.** If the declared model, simulated at our sizes, cannot recover its own slow eigenvalue to ±0.03 or its loop signs, then no real fit can be interpreted, and the state must be enriched first (space, size, events) before any test. This check is cheap and should come first.
- **Measurement dominates.** If the observation-noise share is so large that the simulated ceiling skill over B4 is under about 5%, then weekly national counts cannot discriminate laws at all. The observable, not the law, has to change, toward city-level or event-level data, as other strands propose.

---

## 7. Sources

| Source | Used for | Read |
|---|---|---|
| Martin, Hofman, Sharma, Anderson, Watts 2016, "Exploring limits to prediction in complex social systems", WWW (arXiv 1602.01013) | R² ≤ 0.48; ceilings 0.93-0.965, 0.60 with 15% variation; peeking vs ex-ante; relevant baseline | full (intro, empirical results, simulation results) |
| Salganik et al. 2020, "Measuring the predictability of life outcomes with a scientific mass collaboration", PNAS (PMC7165437) | 160 teams; best R² about 0.2 / about 0.05; four-variable benchmark nearly as good | section (via PMC fetch) |
| Hofman, Sharma, Watts 2017, "Prediction and explanation in social systems", Science; Hofman et al. 2021, "Integrating explanation and prediction in computational social science", Nature | Integrative modelling, standard benchmarks | memory |
| Muthiah et al. 2016, "EMBERS at 4 years" (arXiv 1604.00033) | OSI metrics, planned-protest share, ablation, misses, taxonomy | full |
| Ramakrishnan et al. 2014, "'Beating the news' with EMBERS", KDD (arXiv 1402.7035) | System design, independent scoring | abstract |
| VIEWS 2023/24 Prediction Challenge paper (arXiv 2407.11045; JPR 2025) | No-change beats most models; CRPS, log score, MIS; conflictology benchmark | full (sections on aims, metrics, benchmarks) |
| ACLED CAST monthly reports (acleddata.com) | CAST scope and monthly errors 1-18% | web summaries (section) |
| Braha 2012, "A universal model of global civil unrest", PLoS ONE (arXiv 1207.0739) | Universal distribution-level law | abstract |
| Cramer et al. 2022, PNAS, COVID-19 mortality forecasts | Ensemble best; about two-thirds of 27 models beat baseline | abstract (repository summaries) |
| Czado, Gneiting, Held 2009, "Predictive model assessment for count data", Biometrics; Gneiting & Raftery 2007, JASA | Proper scores and PIT for counts | memory (Czado cited in VIEWS paper) |
| Lerch, Thorarinsdottir, Ravazzolo, Gneiting 2017, "Forecaster's dilemma" (arXiv 1512.09244) | Do not score only on extremes | abstract |
| Diebold & Mariano 1995; Giacomini & White 2006 | Comparing forecasts over time | memory |
| Garland, James, Bradley 2014, "Model-free quantification of time-series predictability" (arXiv 1404.6823) | Permutation-entropy ceiling | abstract |
| Brunton, Proctor, Kutz 2016, SINDy (arXiv 1509.03580) | Sparse identification | title / memory |
| Messenger & Bortz 2021, Weak SINDy (arXiv 2005.04339) | Noise-robust weak form | title / memory |
| Fasel, Kutz, Brunton, Brunton 2022, Ensemble-SINDy (arXiv 2111.10992) | Inclusion probabilities, low data | title / memory |
| Boninsegna, Nüske, Clementi 2018, "Sparse learning of stochastic dynamic equations" (arXiv 1712.02432) | Stochastic SINDy | abstract |
| Mangan et al. 2017, "Model selection for dynamical systems via sparse regression and information criteria" (arXiv 1701.01773) | AIC support categories | abstract |
| EKF-SINDy (arXiv 2404.07536); Weak-form hybrid ecology (arXiv 2405.20591) | Filter plus SINDy; boom-bust populations | title; abstract |
| Brunton, Budišić, Kaiser, Kutz 2022, "Modern Koopman theory" (arXiv 2102.12086); Williams, Kevrekidis, Rowley 2015, EDMD (arXiv 1408.4408) | Koopman, DMD eigenvalues and modes | title / memory |
| Proctor, Brunton, Kutz 2016, DMD with control (arXiv 1409.6358) | Separating inputs from dynamics | abstract |
| Dawson et al. 2016 (arXiv 1507.02264); Hemati et al. 2017 (arXiv 1502.03854); Sashidhar & Kutz 2022 BOP-DMD (arXiv 2107.10878) | Noise bias in DMD and fixes; bagged UQ | abstract |
| Rackauckas et al. 2020, "Universal differential equations for scientific machine learning" (arXiv 2001.04385) | UDE, distil with SINDy | title / memory |
| Elsayed et al. 2021, "Do we really need deep learning models for time series forecasting?" (arXiv 2101.02118) | Simple models match deep ones | abstract |
| Auger-Méthé et al. 2021, "A guide to state-space modeling of ecological time series", Ecol. Monogr. (arXiv 2002.02001) | Process vs observation error, identifiability | abstract |
| Schein, Zhou, Wallach 2016, Poisson-gamma dynamical systems (arXiv 1701.05573) | Latent count dynamics | abstract |
| Jia, Kechagias, Livsey, Lund, Pipiras 2021, "Latent Gaussian count time series" (arXiv 1811.00203) | Particle filtering of NB series | abstract |
| Fox et al. 2011 (arXiv 1003.3829); Linderman et al. 2017, rSLDS (arXiv 1610.08466) | Switching and threshold dynamics | abstract |
| Bretó, Ionides, King 2020, "Panel data analysis via mechanistic models", JASA (arXiv 1801.05695); King, Nguyen, Ionides 2016, pomp (arXiv 1509.00503) | Shared plus unit-specific parameters, iterated filtering | abstract |
| He, Ionides, King 2010, measles in large and small populations, J. R. Soc. Interface | One law, city-level parameters | memory |
| Yin et al. 2021, LEADS, NeurIPS (arXiv 2106.04546) | Shared plus environment-specific dynamics | abstract |
| Kirchmeyer, Yin et al. 2022, CoDA, ICML (arXiv 2202.01889) | Low-rank context adaptation, one-trajectory adaptation | full (intro, method, setup) |
| Tönsing et al. 2016, sloppy systems (arXiv 1602.05135) | Unidentifiable parameters | abstract |
| BLM series `persistence/ml_pipeline/series/blm.csv` | Overdispersion, autocorrelations, noise share | read-only moments, this strand |
| Simulations `/private/tmp/claude-501/-Users-wrm--claude-spares-spare-W8gIFK/f489dab1-33f4-4db4-b41c-c77a80e26479/scratchpad/p5sim/sim.py` (temporary scratch; not kept) and the loop eigenvalue check | DMD bias at our size; loop eigenstructure | this strand, simulated data only |

Not found or not read: protest-specific accuracy for ACLED CAST; exact per-outcome R² values in Salganik et al. (figure only); the full ViEWS escalation-competition paper (Vesco et al. 2022; its main finding is quoted from the 2023/24 paper).

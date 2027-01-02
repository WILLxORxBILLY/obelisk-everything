# P6: the sociophysics canon, and where this project's framing is structurally wrong (red team)

Agent-written 2026-11-09, strand P6 of research pass 7 (`BRIEF.md`). Read-only: no fitting, no new downloads, and the five held-out movements were not opened. Emergent Mind API: 21 calls. Small computations are in the scratchpad: a descriptive look at the BLM rows of CCC, a pulse response of a linear Hawkes process with stated parameters, and the declared law's response to the pre-registered trigger. Every source is marked full, section, abstract or memory in §7.

## 1. The answer

1. Across fifty years, the canon describes a collective in three main layers:
   - a **fast self-exciting cascade**: an action raises the chance of more actions nearby and soon after (branching, Hawkes, SIR, Granovetter thresholds);
   - a **slow field**, a mood, tension or opinion share that sets how excitable the cascade is;
   - **heterogeneous thresholds**, which together with coupling decide whether the response to a smooth push is smooth or a jump with hysteresis (the random-field Ising model, RFIM).

   A fourth layer, **competition for finite attention**, couples issues to each other. The order parameters are the branching ratio n (how many follow-on actions one action causes) and a mean opinion or mobilisation m. The control parameters are coupling J, heterogeneity σ, noise T and an external field F.
2. No canonical law is a directed ring of agentic cells that excite each other in a fixed order. Phase-oscillator (Kuramoto) synchrony applies inside a gathering (clapping, ritual arousal), not to a national movement, which has no intrinsic period.
3. The canon's own reviewers say the field is far stronger in theory than in data. Castellano, Fortunato & Loreto (2009) describe "a striking unbalance between empirical evidence and theoretical modelization". Sobkowicz (2009) and Flache et al. (2017) say the same, and the models that have been validated are few: Friedkin–Johnsen, the noisy voter model, complex contagion, the riot SIR, Hawkes fits, and RFIM scaling.
4. Where social physics has worked, it predicts shapes and distributions, not individual trajectories:
   - power-law relaxation exponents (Crane & Sornette 2008, about 500,000 YouTube series, θ ≈ 0.4);
   - the h ∼ w^(−2/3) height–width relation at a collective transition (Michard & Bouchaud; birth rates, mobile phones, applause);
   - unrest-count distributions (Braha 2012);
   - spatial riot waves (Bonnasse-Gahot et al. 2018).
5. On individual outcomes the limits are hard. Kuran (1991, 1995) argues that revolutions must surprise even the people taking part, because private thresholds cannot be observed. Martin et al. (2016) find R² below 0.5 for cascade sizes even with huge data, and show that small uncertainty about "quality" collapses predictability even in a perfect model world.
6. Measured against this, the project's law got its state, its observable, its loss function and its unit of generalization wrong, not only its parameters:
   - it reads a hand-set five-cell excitable ring through one scalar gain on national weekly log counts, scored by squared error;
   - it transplants constants tuned on one movement to others.
7. A concrete defect explains the negative fitted gain. With the declared parameters, the pre-registered trigger (E pushed with size 4 for one week) never lights the network. Output activation then creeps up by about 0.006 over 12 weeks, so the readout is a monotone ramp. After a trigger week, protest falls, so least squares can only make G negative. This is a property of the construction, not a finding about movements.
8. The cone ontology should not constrain the law. Derive the law from the established mathematics and the event data first, then map it onto the cone as interpretation where it fits, and say plainly where it does not.

## 2. What our approach missed

**The state variable.** The canon's state is the per-site intensity of a point process (events per locality per day, marked by size), plus one or two slow fields. It is not four or five abstract cells.
- On the data on hand, Floyd's peak week (2020-06-01) had 3,590 BLM-matched CCC events in 1,784 localities across 52 states and territories. A week later it was 1,472 events in 770 localities.
- The national weekly count throws away the spatial spread through which self-excitation (Bonnasse-Gahot 2018; Braha 2012) and coupling are identified.

**Size.** The top 1% of BLM-matched events with a known size carry 50% of all reported participants (median 90, 99th percentile 3,000, maximum 250,000). Size is known for only 36% of events. Counting events treats a 250,000-person march and a vigil of 20 alike.

**The observation process.** All CCC events per year went from 10,873 (2017) to 21,554 (2018), 37,677 (2022) and 40,367 (2024).
- Over 2018–2019 (about 30 to 80 weeks before Floyd), the BLM series averaged 5.8 events per week; over 2022–2024 it averaged 81.3.
- Even as a share of all CCC events, BLM went from about 4% (2017–18) to 12–14% (2022–23).
- Part of the "persistence after 2020" that the law was rebuilt to explain may be coverage and pattern breadth. "justice for" or "racism" occur in 75–90% of matched events in most years.

Event data from news are a measurement with selection (Earl et al. 2004). Nothing in the project models it. Crane & Sornette's method works because it compares exponents, which are scale-free, not levels.

**The loss function.** The weekly change in log count has kurtosis 19.9, and daily counts in 2018–19 have a Fano factor (variance over mean) of 111.
- Squared error on log(1+count) is not a likelihood for such data and rewards hedging toward the median.
- A count likelihood (negative binomial) scored with a proper rule (log score, CRPS; Gneiting & Raftery 2007) is the standard.

**Self-excitation and criticality.**
- The descriptive Floyd decay is 0.41, 0.265, 0.145 and 0.075 of the peak at 1, 2, 4 and 8 weeks, then 0.03 to 0.05 out to 52 weeks. That is not exponential: the per-week log decline slows from 0.44 to 0.17. It sits between the pulse responses of a near-critical power-law Hawkes process and an exponential-kernel one (§4.1).
- A raised long tail can come either from n near 1 or from a raised background rate. These are separable only with event-level data and a coverage model.
- The law has neither a branching ratio nor a background rate. Its "tension" (§13 of PROOF-DYNAMICS) is a hand-built proxy for the slow field. The canon's version modulates the branching ratio (Berestycki et al. 2015; Bouchaud 2013 §IV).

**Coupled issues.** In 2019, 52% of BLM-matched events also matched other issue words (immigration, Trump, climate, guns and so on), and in 2024, 29%. The pre-registration excludes multi-issue events, which throws away the evidence of a shared attention and mobilisation budget (Hilgartner & Bosk 1988; Weng et al. 2012).

**Generalization.** Thresholds and coupling are not transferable constants: Centola et al. (2018) found about 25%; Andreoni et al. (2021) found a threshold that varies with payoffs; Ehret et al. (2022) found that identity cues abolish tipping. Martin et al. show that heterogeneity across "products", here movements, destroys predictability even for a correct model. The canon pools across units hierarchically; it does not freeze one unit's constants.

**Ambition.** Kuran and Martin et al. imply that the timing and size of the next wave are largely unpredictable from aggregates. What can be measured is susceptibility (n, J/σ, distance from a fold) and conditional shapes. Beating "stays put" on 12-week point forecasts of national counts is close to the hardest target there is, and the least informative about mechanism.

## 3. Established results

**3.1 Review and framework.**
- **Castellano, Fortunato & Loreto 2009** (section):
  - opinion, cultural, language and crowd dynamics, and spreading;
  - sociodynamics (Weidlich, Helbing): write transition rates between macro-states, form the master equation dP(m,t)/dt = Σ[W(m′→m)P(m′) − W(m→m′)P(m)], and reduce it to mean equations when P is unimodal;
  - the master equation "contains too much information in comparison to available empirical data";
  - the voter model has absorbing consensus, with consensus time growing with N;
  - Axelrod's model "has not yet been shown to describe at least semi-quantitatively any concrete situation";
  - empirical success is named in traffic and pedestrian dynamics, not in opinion dynamics.
- **Helbing, *Quantitative Sociodynamics* (2010)** (memory): master and Boltzmann-like equations for behavioural transitions, with gain–loss rates driven by utility differences and imitation.

**3.2 The RFIM, Ising–Weidlich and Galam** (Bouchaud 2013, section, §§I–V read).
- **The model.** Agent i chooses S_i = ±1 on the incentive U_i = f_i + F(t) + Σ_j J_ij S_j. Here f_i is idiosyncratic with spread σ, F is public information (a field) and J is imitation. Choices follow a logit rule with noise 1/β.
- **Mean field.** With homogeneous agents this is the Weidlich model, dN₊ = F(φ)dt + Σ(φ)dW: a Langevin equation for the share φ.
- **Bistability.** Above J_c (relative to σ and T) the m(F) curve folds: two stable states, hysteresis, and jumps.
  - A collapse at −F_c is undone only when F returns beyond +F_c.
  - Near the fold, avalanches follow a Galton–Watson branching process with ratio n = Nρ(−F − Jm*)·2J/N, and sizes have a −3/2 power law when n is near 1.
- **A testable signature.** Near criticality, the peak height and width of the adoption speed satisfy h ∼ w^(−2/3), against h ∼ w^(−1) for a non-interacting "moving equilibrium".
  - Measured exponents: −0.71 ± 0.11 (European birth-rate drops), −0.62 ± 0.07 (mobile phones), −0.64 ± 0.07 (17 applause endings) and 0.55 ± 0.16 (soap sales).
  - Crime across US states had too little cross-state variation to test.
- **Bouchaud's caveats:**
  - "More data would be needed";
  - all current models assume detailed balance, and decision rules that violate it are an open problem;
  - spatial effects matter;
  - timescales to reach equilibria can be extremely long.
- **Galam** (abstract, arXiv 0803.1800): local majority rule with inflexibles and contrarians. A committed minority above a threshold flips the majority; the models are qualitative.

**3.3 Thresholds, Schelling, voter and bounded confidence** (P2 strand notes, `ontology-cube/research/02-sociophysics-models.md`; memory for the classics).
- Granovetter's equilibria are the fixed points of r(t+1) = F(r(t)). Schelling tips from mild preferences.
- Hegselmann–Krause and Deffuant give consensus, polarisation or fragmentation as the confidence bound ε falls. Flache et al. report that this clustering is fragile to small noise and that the micro-assumption has weak experimental support.
- The noisy voter model with commuting reproduces US vote-share correlations (Fernández-Gracia et al. 2014).
- Friedkin–Johnsen is the one opinion model fitted to small groups with measured networks.

**3.4 Self-exciting processes and criticality.**
- **Crane & Sornette 2008** (full) model views as λ(t) = V(t) + Σ μ_i φ(t − t_i), with a bare kernel φ ∼ t^(−(1+θ)).
  - Exogenous subcritical bursts relax as t^(−(1+θ)), exogenous critical (⟨μ⟩ near 1) as t^(−(1−θ)), and endogenous critical as |t|^(−(1−2θ)), with symmetric precursory growth.
  - About 90% of videos were Poisson-like. About 500,000 bursts clustered at p ≈ 1.4, 0.6 and 0.2, consistent with θ = 0.4 ± 0.1.
  - The class can be read from the relaxation exponent, without knowing the level.
- **Sornette & Helmstetter 2003** (memory): the theory of endogenous versus exogenous shocks.
- **Braha 2012** (full): 170 countries, 1919–2008 (demonstrations, riots, strikes), on a grid of sites.
  - Stress accumulates slowly, outbursts are spontaneous and contagion is fast and short- and long-range, with a timescale separation (outburst rate much smaller than susceptibility rate).
  - Two free parameters per region, fitted to count distributions (weighted KS below 0.3 for all regions). The fits are to distributions, not to forecasts.
  - Braha's claim is that exogenous causes "are not necessary" to explain the distributions, and that searching for predictors of when unrest occurs "may be illusory".
- **Bonnasse-Gahot et al. 2018; Berestycki et al. 2015** (P2 notes): metapopulation SIR with a slow tension or susceptible reservoir.
  - Fitted to daily counts in 853 municipalities over 44 days; it reproduces the spatial wave.
- **Hawkes fits to conflict and protest** (Mohler 2011; Johnson et al. 2017; Bahid et al. 2024, from P2 notes, abstract) give branching ratios below 1.

**3.5 Limits to prediction.**
- **Martin, Hofman, Sharma, Anderson & Watts 2016** (section):
  - the best of 8 feature sets on 852 million tweets reaches R² 0.42–0.48, and past user success alone does almost as well;
  - in an SIR model world with perfect knowledge, R² is about 0.93 when every product has R₀ = 0.2–0.3, falls to 0.60 with 15% spread in R₀, and falls from 0.8 to below 0.6 when the error in estimated R₀ grows from 20% to 30%.
- **Kuran 1991, 1995** (memory; both verified in OpenAlex): preference falsification hides private thresholds, so cascades are unforeseeable ex ante and look inevitable ex post.

**3.6 Synchrony and collective effervescence.**
- Durkheim's effervescence has been operationalised as perceived emotional synchrony:
  - Páez et al. 2015 (abstract): four studies; it mediates gains in identity fusion, collective efficacy and positive social beliefs, after both marches and protests;
  - Pizarro et al. 2022 (abstract): meta-analysis, k = 50, N = 182,738; in demonstrations, effervescence goes with group identity (r = 0.52), collective efficacy (0.37) and self-transcendent emotions (0.58);
  - Rimé et al. 2023 (abstract): review; support comes mostly from experiments;
  - Konvalinka, Xygalatas et al. 2011 (memory): heart-rate synchrony in a fire-walking ritual;
  - Mogan, Fischer & Bulbulia 2017 (memory): meta-analysis of synchrony's effects.
- These effects are inside a gathering, over minutes to days, and they feed the slow variables (identity, efficacy): they are a mechanism for raising J or lowering thresholds after participation.
- Kuramoto-type opinion models exist (Pluchino et al.; via Castellano §III.G). None is validated on movement data, and national protest shows no intrinsic period (PROOF-DYNAMICS prediction 3).

**3.7 Active inference and collective consciousness.**
- **Kaufmann, Gupta & Taylor 2021** (section): two agents on a one-dimensional ring with a food search.
  - Theory of Mind (parameter α) and Goal Alignment (γ) lower the free energy of the system;
  - "these models and simulations are designed to be generative, not to test hypotheses";
  - nothing is fitted to data;
  - the paper reads the slower, larger scale as performing inference only in a proposed extension.
- **Friston et al. 2023, "Federated inference and belief sharing"** (memory, verified) is a formal treatment of shared generative models.
- **Aguilera et al. 2022** (via PROOF-DYNAMICS sources): critique of the FEP's generality.
- The lesson: free energy can be a language for a collective, but no published active-inference model of a collective has been estimated from population event data. It adds interpretation, not identification.

**3.8 Collective motion** (Vicsek & Zafeiris 2012, abstract and memory).
- Order parameter: mean alignment (polarisation). Alignment coupling competes with noise, giving an ordering transition.
- The analogy that carries over is the template: one order parameter, coupling against noise, a transition, and finite-size fluctuations.
- The geometry of ordering in a physical plane does not carry over.

**3.9 Attention.**
- Weng et al. 2012 (memory): competition among memes under limited attention produces heavy-tailed popularity without quality differences.
- Candia et al. 2019 (memory): a universal two-phase decay of collective memory and attention.
- Wu et al. 2021 (section): after Floyd, attention to the names of past victims declined by only 33% after the spike, against an order of magnitude after late 2014. 186 names gained attention, 72% of which had none in the prior 30 days.

**3.10 Critics' agenda** (Sobkowicz 2009, section; Flache et al. 2017, section).
- Calibrate micro-assumptions and validate macro-predictions in specific settings.
- Prefer simple models whose parameters mean something.
- State in advance whether a model aims at insight or at matching a pattern.
- Small changes in assumptions can flip predictions.

## 4. The reorientations proposed (laws and what they imply)

### 4.1 Law 1, the fast layer: a marked spatio-temporal self-exciting process with an observation model

For locality c and day t:

λ_c(t) = μ_c(t) + Σ_{events j before t} κ(size_j) · g(t − t_j) · h(dist(c, c_j)) + Σ_{triggers k} ψ_k · g_x(t − t_k)
y_c(t) ~ NegBin(mean s(t)·λ_c(t), dispersion r)

- μ_c(t) is the background rate, set by the slow field of Law 2 and by local covariates.
- g is the memory kernel, either power-law g ∼ t^(−(1+θ)) or exponential.
- h is spatial decay, by distance or by a media or organisation network.
- κ is excitation by event size.
- ψ_k and g_x are the response to dated exogenous triggers.
- s(t) is observation coverage: total CCC events, or a coverage index, with the 2021 and 2025 coding breaks as change-points.
- **The branching ratio** n = E[κ]·∫g·∫h is the order parameter of the collective's self-excitation.

**What it predicts** (Crane & Sornette; Sornette & Helmstetter):
- after an exogenous trigger, relaxation ∼ t^(−(1+θ)) if n is well below 1, and ∼ t^(−(1−θ)) if n is near 1;
- an endogenous wave has symmetric precursory growth;
- total response over peak grows as 1/(1 − n);
- spread follows h;
- cascade sizes are heavy-tailed with a cutoff that grows as n approaches 1.

**Pulse responses, stated parameters, not fitted** (weekly bins, response at lag L over week 0):

| Kernel | n | 1 | 2 | 4 | 8 | 26 | 52 | Total/peak |
|---|---|---|---|---|---|---|---|---|
| power, θ 0.4 | 0.7 | 0.154 | 0.111 | 0.075 | 0.048 | 0.021 | 0.012 | 3.0 |
| power, θ 0.4 | 0.9 | 0.198 | 0.152 | 0.112 | 0.082 | 0.049 | 0.038 | 5.9 |
| power, θ 0.4 | 0.97 | 0.214 | 0.167 | 0.127 | 0.097 | 0.066 | 0.058 | 8.0 |
| exp, 1.5 weeks | 0.7 | 0.341 | 0.291 | 0.212 | 0.113 | 0.007 | 0.000 | 3.3 |
| exp, 1.5 weeks | 0.9 | 0.438 | 0.417 | 0.377 | 0.309 | 0.126 | 0.034 | 10.0 |
| **Floyd, observed (descriptive)** | | 0.410 | 0.265 | 0.145 | 0.075 | 0.029 | 0.047 | |

- No single kernel matches: the observed drop is fast early and slow late.
- That shape is what a near-critical process with a mix of fast (exogenous, first-generation) and slow (cascade) components gives. It is equally what a raised background μ would give (Law 2), or a coverage rise.
- The point is diagnostic. These hypotheses make different event-level predictions: precursors, spatial spread, the size of the follow-on events, and the share of the tail that survives normalising by coverage. National weekly counts cannot separate them.

### 4.2 Law 2, the slow layer: a mean-field field with hysteresis (Weidlich, RFIM, Berestycki tension)

τ_m · dm/dt = −m + tanh(β [J·m + F(t) + Σ_k η_k·δ(t − t_k)]),   μ(t) = μ₀·e^(a·m),   n(t) = n₀ + b·m

- m is the latent mobilisation potential in [−1, 1]: the share willing to act, or the "tension".
- F is the external field: economic load, policy shocks and coverage. Triggers kick m.
- J is the coupling that participation creates: effervescence raises identity and efficacy (§3.6).

**What it predicts:**
- for J/σ below critical: a smooth response, critical slowing and amplification near the threshold, and h ∼ w^(−2/3) across units;
- above critical: bistability, jumps and hysteresis. A raised post-wave baseline persists until F falls well below its value at ignition: the "ratchet" of PROOF-DYNAMICS §7 and the "raised after 2020" finding;
- a timescale separation, with τ_m in months to years against kernel memory in days to weeks;
- the tension correlation found for BLM (Spearman +0.56) is the prediction that the post-trigger tail grows with m at the trigger.

### 4.3 Law 3, the coupling across issues: a finite attention and mobilisation budget

For issues i sharing a budget B:
- the background of each issue is μ_i(t) ∝ B·w_i(t)/Σ_j w_j(t);
- an issue's salience w_i grows with its own events and decays;
- cross-excitation α_ij can be positive (omnibus mobilisation, shared organisations) or negative (displacement).

The countermovement is one more process, with cross-kernels α_CM (movement exciting countermovement) and α_MC. Their signs and lags are estimable; they are not declared.

### 4.4 Generalization: a hierarchical model

- Movement-level parameters (n_m, θ_m, a_m, b_m, the kernel scales, the response to triggers) are drawn from shared hyperpriors.
- "Shared laws" means the shared functional form and hyperparameters, not shared constants.
- The unit of generalization is the movement: leave one movement out, then the five held-out movements.

### 4.5 How this sits in the cone model's terms

- **A loop reading exists, but it is weak:**
  - E (outside) is the exogenous trigger term ψ and the field F;
  - the slow field m is "inside";
  - events λ are "output";
  - feedback from events to m to n closes a loop.
- **This is not the directed four- or five-cell excitable ring.**
  - Order is not stipulated. It appears only as the causal structure of kernels, and its signs are estimated.
  - The data have already rejected the stipulated direction: the undirected network beat the directed one, and the countermovement lag failed out of sample.
- **Cells** in the sense of THE-SPACE P7 (attractors that return when disturbed) correspond, if anywhere, to the stable branches of Law 2's fold: an "agentic" collective is a system in its bistable phase.
- **Standing, height and the cone's finite speed** have no counterpart that national or local protest counts can identify. Propagation in Law 1 is bounded by the kernel h, but that is spatial distance, not lean on the compass.
- **Recommendation:** treat the cone as an interpretive map of facts, layered on afterwards. Do not let it constrain the law of collective action. PROOF-DYNAMICS §3 is right that a coherent cycle cannot live in four-part probability (Barato & Seifert). That theorem is a reason to doubt the cycle, not to invent a network to rescue it.

### 4.6 A minimal "collective consciousness" model, and what the data on hand can identify

| Ingredient | In Laws 1–3 | Identifiable from CCC + Trends + FRED? |
|---|---|---|
| Order parameter | n(t), the branching ratio; m(t), the mobilisation share | n: yes, from event timing and spacing (≈37,000 BLM events); m: only as a latent state, through μ and n, and partly through polls (not on hand) |
| Field | F(t): triggers, economic load, coverage s(t) | Triggers: dated chronologies. Load: FRED. Coverage: total CCC volume. These are confounded unless coverage enters as an offset |
| Coupling | J (imitation; set by effervescence), h (spatial), α_ij (cross-issue) | h and α_ij: yes, from spatial and cross-series timing. J versus σ: not from one aggregate series; it needs cross-unit scaling (h–w across movements, states or cities, as Michard & Bouchaud did) |
| Noise | Decision noise T; NB dispersion r | r: yes, from overdispersion (Fano 111 in quiet 2018–19). T is confounded with σ |
| Timescale separation | Kernel memory (days–weeks) against τ_m (months–years) | Yes, if the series is long enough: 9 years against a kernel of weeks; one Floyd-size wave limits τ_m to roughly one effective observation per movement, which is why pooling is needed |

## 5. How to test it on the data on hand (a proposal; any fitting needs Billy's gates)

- **Observable:** CCC events per locality (or county) per day, marked by reported size where known. Size missing in 64% of events is modelled as missing, not as zero.
- **Likelihood:** the point-process likelihood of Law 1 with the negative-binomial observation layer. Coverage s(t) is an offset: log of total CCC events that week, with step changes at 2021-01-01 and 2025-01-01.
- **Scoring:** the log predictive score of weekly counts (or the national total) at horizons 1–12 weeks, plus CRPS and PIT calibration. Squared error is reported only for continuity.
- **Baselines:**
  - stays-put;
  - seasonal naive;
  - the frozen plain regression B2;
  - a negative-binomial autoregression with the same covariates;
  - Law 1 with n = 0 (pure background plus triggers: "the collective is only reactive").
- **Separate shape tests** (no forecasting):
  - relaxation exponents after dated triggers, by movement, against the Crane–Sornette classes;
  - precursory growth before endogenous peaks;
  - h ∼ w^(−2/3) across states for one wave.
- **Development:** BLM plus the four earlier movements (gun, abortion, immigration, Israel–Palestine), with leave-one-movement-out cross-validation.
- **Confirmation:** the five held-out movements once, with the pre-registered decision rule.
- **Sample sizes:**
  - ≈37,000 BLM events over 9 years (an order of magnitude more data points than 377 weekly origins);
  - the four earlier movements are each in the thousands (not counted here);
  - 142 plus 97 dated episodes for the trigger response.
- **What a pre-registration must fix in advance:**
  - the kernel family (power-law and exponential, both reported);
  - priors on n (for example Beta(2, 2)) and θ;
  - the spatial unit and the form of h;
  - the coverage offset and break dates;
  - how multi-issue events are handled (shared, not dropped);
  - the scoring rule and its horizon;
  - the hierarchy;
  - the decision rule ("Law 1 generalizes if its pooled log score beats every baseline on the held-out movements, and the estimated n is positive in at least 4 of 5").

## 6. What would make it wrong

- **The estimated branching ratio is near 0** in every movement once triggers and coverage are modelled. Then the collective is reactive, and the dynamics live in the triggers and the field, not in self-excitation.
- **Relaxation exponents after triggers do not cluster** around 1 ± θ for one θ per movement, or the precursors do not separate endogenous from exogenous peaks.
- **Excitation shows no decay with distance or network distance**; that is, national media alone explain spread.
- **The coverage-normalised series shows no raised post-2020 baseline for BLM.** Then the "persistence" to be explained was measurement.
- **The hierarchical model does not beat stays-put and the negative-binomial autoregression on log score** for the held-out movements. That outcome is entirely possible given Martin et al. and Kuran, and would be the honest result.
- **There is no hysteresis:** baselines return symmetrically when the field falls.

## 7. Ranked reorientations

1. **Change the state and the observable.** Move from national weekly log counts to an event-level, spatial, size-marked point process. Give it an explicit observation model (coverage offset, coding breaks) and a count likelihood scored by a proper rule. This one change makes self-excitation, spatial coupling and coverage separately identifiable. None of them is identifiable now.
2. **Replace the hand-set excitable ring with the canon's two-layer law.** That is a self-exciting cascade (Hawkes or branching, order parameter n) whose excitability and background are set by a slow mean-field variable with possible hysteresis (Weidlich, RFIM, Berestycki tension). Estimate the signs and lags of countermovement and cross-issue excitation instead of declaring them. The current law's negative gain is an artefact: the pre-registered trigger never crosses threshold, so the readout is a 0.006 ramp.
3. **Generalize hierarchically, and model issues as coupled.** Use movement-level parameters under shared hyperpriors, validate by leaving one movement out, and treat multi-issue events as evidence of a shared attention and mobilisation budget rather than dropping them.
4. **Let the law be derived, and map the cone afterwards.** The cone's stipulations (directed loop order, cells as excitable units, finite speed on the compass) have no identifiable counterpart in protest data, and two of them have already failed. Map the estimated law onto the cone as interpretation where it fits, and say where it does not.
5. **Recalibrate what counts as success.** Measure the collective's susceptibility (n, distance from the fold) and conditional shapes (relaxation classes, size distributions, hysteresis), and forecast probabilistically. Kuran and Martin et al. give strong reasons to expect point forecasts of the next wave to stay near stays-put.

## 8. Sources

| Source | What it gave | Read |
|---|---|---|
| Castellano, Fortunato & Loreto, Rev. Mod. Phys. 81:591 (2009), arXiv 0710.3256 | The canon; the master equation; the imbalance between theory and data; the outlook | section (intro, §II.C, §III.B, §III.H, §XI) |
| Bouchaud, "Crises and collective socio-economic phenomena", J. Stat. Phys. (2013), arXiv 1209.0453 | RFIM, Weidlich, fold and hysteresis, branching avalanches, h ∼ w^(−2/3) evidence, caveats | section (§§I–V) |
| Michard & Bouchaud, Eur. Phys. J. B (2005), doi 10.1140/epjb/e2005-00307-0 | The original h–w test | via Bouchaud 2013; existence verified |
| Crane & Sornette, PNAS 105 (2008), arXiv 0803.2189 | Endogenous and exogenous classes, exponents, θ = 0.4 | full |
| Sornette & Helmstetter, Physica A 318 (2003) | Theory of endogenous versus exogenous shocks | memory; verified |
| Braha, PLoS ONE (2012), arXiv 1207.0739 | Spatial unrest contagion; timescale separation; fits to distributions | full |
| Martin, Hofman, Sharma, Anderson & Watts, WWW 2016, arXiv 1602.01013 | Limits to prediction: R² < 0.5; sensitivity in a model world | section (most of the paper) |
| Kuran, World Politics (1991) doi 10.2307/2010422; AJS 100 (1995) doi 10.1086/230671 | Unpredictability of revolutions | memory; verified |
| Kaufmann, Gupta & Taylor, Entropy (2021), arXiv 2104.01066 | Active-inference collective model; not fitted | section |
| Friston et al., "Federated inference and belief sharing", Neurosci. Biobehav. Rev. (2023) | Shared generative models | memory; verified |
| Flache et al., JASSS 20(4):2 (2017) | Critique; agenda; noise fragility | section (first ~60%) |
| Sobkowicz, JASSS 12(1):11 (2009) | Call for empirical grounding | section |
| Wu et al., "Say Their Names" (2021), arXiv 2106.10281 | Post-Floyd attention: a 33% decline against tenfold before | section |
| Páez et al., JPSP (2015); Pizarro et al., Front. Psychol. (2022); Rimé et al., Persp. Psych. Sci. (2023) | Effervescence operationalised; meta-analytic r | abstract |
| Konvalinka, Xygalatas et al., PNAS (2011); Mogan, Fischer & Bulbulia, JESP (2017) | Synchrony within gatherings | memory; verified |
| Helbing, *Quantitative Sociodynamics* (2010) | Master equations | memory; verified |
| Galam, IJMPC (2008), arXiv 0803.1800 | Majority rule, inflexibles | abstract |
| Vicsek & Zafeiris, Phys. Rep. (2012) | Collective motion template | abstract and memory; verified |
| Weng et al., Sci. Rep. (2012); Candia et al., Nat. Hum. Behav. (2019); Hilgartner & Bosk, AJS (1988) | Finite attention; decay of collective memory | memory; verified |
| Earl, Martin, McCarthy & Soule, Annu. Rev. Sociol. (2004) | Biases in newspaper event data | memory; verified |
| Gneiting & Raftery, JASA (2007) | Proper scoring rules | memory; verified |
| Granovetter 1978; Schelling 1971; Hegselmann–Krause 2002; Deffuant 2000; Friedkin–Johnsen 1990; Fernández-Gracia 2014; Centola 2018; Andreoni 2021; Ehret 2022; Bonnasse-Gahot 2018; Berestycki 2015; Mohler 2011; Johnson 2017; Bahid 2024 (PLoS ONE, doi 10.1371/journal.pone.0301639; not found in OpenAlex by title this session) | Thresholds, bounded confidence, the voter model, tipping, the riot SIR, Hawkes fits | as marked in `ontology-cube/research/02-sociophysics-models.md` |
| Project data (CCC rows matched by the BLM pattern; `py/dynamics.py`) | Floyd decay, coverage growth, size concentration, overdispersion, multi-issue shares; the law's response to the trigger | computed here, read-only |

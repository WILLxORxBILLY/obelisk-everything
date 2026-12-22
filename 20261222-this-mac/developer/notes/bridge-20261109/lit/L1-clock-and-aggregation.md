# L1: the clock and calendar aggregation, what the literature says

Agent-written 2026-11-09, strand L1.

Scope: prior art for the three working theorems in the brief (the calendar covariance split, bucket exposure tending to noisy-OR, onset linear in cumulative moments) and the five topics. No data file was opened. Searches: 85 Emergent Mind queries (all logged under strand L1 in `em-calls.jsonl`), plus OpenAlex reference checks, alphaXiv full text and one PMC page.

How each source was read:
- [full]: I read the paper's text.
- [section]: I read the relevant part.
- [abstract]: abstract only.
- [memory]: from my own knowledge, not checked against the paper this session. Treat [memory] items as leads to verify, not as citations.

---

## 1. The answer in plain words

- **Theorem 1 is well known in substance, in three fields.**
  - The step "a common fluctuating rate adds positive covariance" is the law of total covariance applied to a doubly stochastic (Cox) process.
  - Neuroscience: a refractory neuron has a Fano factor below 1. Rate modulation pushes the measured count variance up (Goris, Movshon & Simoncelli 2014; Churchland et al. 2011).
  - Finance: regime shifts in the background rate make fitted Hawkes branching ratios come out spuriously near 1, even when the true value is 0 (Filimonov & Sornette 2013).
- **There is an exact formula for how a bursty clock is misread as branching.** Hardiman & Bouchaud (2014) estimate the branching ratio from window counts as n ≈ 1 − √(mean/variance). Put your variance split into it: any clock variance r²Var(N) raises n̂. A refractory process has variance below its mean, so in moment time n̂ < 0 (inhibition). Calendar bucketing can flip that sign. This is the cleanest citable form of Theorem 1.
- **"Clock-induced versus contagion-induced clustering" has been modelled directly.** Mohler (2013) fits a Hawkes process whose background rate is a log-Gaussian Cox process, and splits contagion from history-independent correlation in crime and terror data. It is the closest statistical ancestor of what you propose. But his latent rate is exogenous, not driven by the process's own activity.
- **Your clock is endogenous: U_t is the process's own activity.** Clark (1973), Ané & Geman (2000) and the time-rescaling theorem all assume the clock is independent of the process it directs, or is its own compensator. Under an endogenous clock the identity Cov = E[Cov|N] + r²Cov(N_t, N_t+1) still holds as algebra. But two of its ingredients are no longer clean:
  - E[Y|N] = rN is not guaranteed;
  - the "within-clock" term is no longer the moment-time covariance.
  This is the main condition Theorem 1 needs.
- **Binned Hawkes estimation is a mature topic.**
  - Kirchner (2016, 2017): bin counts of a Hawkes process are approximately INAR(p), and converge as the bin width goes to 0.
  - Cheysson & Lang (2022, *Ann. Stat.*): Whittle estimation from counts is consistent.
  - Koyama (2025, *Entropy*): "coarse-grained Hawkes processes".
  - All of these assume calendar-stationary Hawkes dynamics. None treats a refractory process under an activity-driven clock.
- **Theorem 2 needs a condition, and the literature mostly warns in the opposite direction.**
  - St-Onge et al. (2021) show that heterogeneous exposure plus a minimal infective dose produces a nonlinear, threshold-like kernel out of simple per-contact rules.
  - Hébert-Dufresne, Scarpino & Young (2020) show that interacting simple contagions are mathematically equivalent to complex contagion in well-mixed aggregate data.
  - So coarse data can manufacture apparent synergy, as well as hide real synergy. Your 1/N washing-out argument holds only if single-neighbour transmission is positive. With a pure threshold (p₁ = 0), the bucket curve goes to zero, not to noisy-OR.
- **Discrete-time updating biases contagion estimates.** Fennell, Melnik & Gleeson (2016) show it, which supports the spirit of Theorem 2. Same-bucket ("simultaneous") adoption also brings a reflection problem: the focal place's own firing can cause the neighbour firings counted as its exposure.
- **Theorem 3 is a direct consequence of any time change, and it is known in spirit.**
  - Brockmann & Helbing (2013): arrival time is linear in "effective distance", not geographic distance.
  - Gauvin et al. (2013): arrival-time patterns become robust when each node is given its own activity clock instead of wall-clock time.
  - Neither uses a global persuasion-driven clock. Neither treats the speed cap S_max that turns fronts into same-week ties.
- **Inferring the hidden clock has exact tools.**
  - Uniformization (Jensen 1953): your C4/C5 identity E[P^N] = exp(Δ(P − I)) is this.
  - Rao & Teh (2013): MCMC over latent "virtual jumps", which samples the number of steps per window.
  - Kalbfleisch & Lawless (1985): Markov panel data.
  - The embedding problem: Kingman 1962; Israel, Rosenthal & Wei 2001.
- **Identifiability caveat for the clock.** exp(Δ(P − I)) is unchanged under Δ → cΔ, P → I + (P − I)/c whenever the second matrix is still stochastic. So the clock is identified only up to scale unless the per-moment law is pinned. The hard refractory period R (in moments) and the one-cell-per-moment speed limit are what pin it. State this explicitly; I found no paper that states it for this setting.
- **Novelty: mostly known.** The parts are known: the variance split, spurious branching under a fluctuating rate, binned Hawkes, time change, activity clocks, effective distance. The combination looks unpublished: an excitable (refractory, threshold) lattice wave observed through an endogenous, activity-driven clock, with all three signatures (lull, synergy, front) analysed together and restored by clock inference. I found no paper doing that.

---

## 2. Topic by topic

### Topic 1. Aggregating point processes; spurious self-excitation

**Established results**

- **Hawkes second-order structure** (Hawkes 1971 [memory]; restated in Hardiman & Bouchaud 2014 [full]). For a stationary Hawkes process with rate Λ = μ/(1 − n) and n = ∫φ, the covariance density ν satisfies ν̂(ω) = Λ/|1 − φ̂(ω)|². At ω = 0, ∫ν = Λ/(1 − n)².
- **Mean–variance branching estimator** (Hardiman & Bouchaud 2014, arXiv 1403.5227 [full]). For windows W much longer than the correlation time: n ≈ 1 − √(μ_W/σ²_W).
  - The authors say: "When the variance is equal to the event rate, the process is obeying Poisson statistics and n = 0. Any increase in the variance above the event rate indicates … within a Hawkes framework, a positive branching ratio."
  - The estimator is biased low for finite W. Its finite-sample mean is −∞, so they report medians.
  - When long-range rate variation is allowed into W, the estimate goes to n → 1. The authors say this holds only "if one believes that Hawkes processes provide an exact representation".
- **Apparent criticality** (Filimonov & Sornette, arXiv 1308.6756 [abstract]). "Calibration of the Hawkes process on mixtures of pure Poisson process with changes of regime leads to completely spurious apparent critical values for the branching ratio (n~1) while the true value is actually n=0". Regime shifts "systematically lead to a significant upward bias".
- **Rejecting criticality** (Wheatley, Wehrli & Sornette, *Quant. Finance* 2019, DOI 10.1080/14697688.2018.1550266 [title verified only]). They argue that allowing a time-varying exogenous rate removes the near-critical n. I did not read the text.
- **Hawkes ↔ INAR(∞)** (Kirchner, arXiv 1509.02007 [abstract]). Bin-count families built on INAR(∞) converge to the Hawkes process.
- **Estimation from bin counts** (Kirchner, arXiv 1509.02017 [abstract]). Bin counts are approximated by INAR(p), estimated as a VAR(p) by conditional least squares, then rescaled by the bin width to recover the Hawkes kernel. That the kernel is recovered as Δ → 0 is [memory].
- **Whittle estimation from counts** (Cheysson & Lang 2022, *Ann. Stat.*, DOI 10.1214/22-AOS2173 [abstract]). Consistent and asymptotically normal for linear stationary Hawkes observed only as counts in fixed intervals.
- **Coarse-grained Hawkes** (Koyama 2025, *Entropy* 27:555 [abstract]). A model that matches the second-order statistics of bin counts of multivariate Hawkes processes.
- **Binned Hawkes by Monte Carlo EM** (Shlomovich et al., aggregated or binned Hawkes, about 2021–22 [memory]). **Not verified.** OpenAlex found no match for the title I tried, and Emergent Mind did not return it. Do not cite it until checked.
- **Hawkes plus Cox** (Mohler, arXiv 1311.7279 [abstract]). A Hawkes process "with background rate driven by a log Gaussian Cox process", with MALA inference, applied to Chicago crime, Northern Ireland and Israel terror, and Iraq casualties. It quantifies "contagion vs. history independent correlation".
- **Time-dependent background** (Omi et al., arXiv 1702.04443 [abstract; authors from memory]). Without a time-varying background, fitted Hawkes models mis-attribute exogenous bursts to excitation.

**Against the working theorems**

- **Theorem 1: supports, and the result is known.** Combining the total-variance split with Hardiman–Bouchaud gives a citable formula. Write the moment-time Fano factor as F₀ = E[Var|N]/E[Y]; refractory means F₀ < 1. The calendar estimator becomes n̂_cal = 1 − (F₀ + r²Var(N)/E[Y])^(−1/2). So the calendar sign is positive once r²Var(N)/E[Y] > 1 − F₀. This algebra is mine, from their Eq. 7; check it.
- **Theorem 1: refines.** Every result above assumes an exogenous rate. Under your endogenous clock the right comparison is Mohler-style joint modelling, not a post-hoc correction.

### Topic 2. Time change and operational time

**Established results**

- **Random time change.** Papangelou (1972), *Trans. AMS* 165, DOI 10.1090/S0002-9947-1972-0314102-9 [title verified]: a point process time-changed by its compensator is a unit-rate Poisson process [memory for the statement].
- **Time-rescaling theorem** (Brown, Barbieri, Ventura, Kass & Frank 2002, *Neural Comput.* 14:325, DOI 10.1162/08997660252741149 [memory for content]). With τ_k = ∫ from t_{k−1} to t_k of λ(u|H_u) du, the τ_k are iid Exp(1). Used for KS goodness-of-fit.
- **Subordination** (Clark 1973, *Econometrica* 41:135, DOI 10.2307/1913889 [memory for content]). Price changes are a process directed by a random operational time (volume), which explains fat tails. This builds on Mandelbrot & Taylor 1967, *Oper. Res.*, DOI 10.1287/opre.15.6.1057.
- **Transaction clock** (Ané & Geman 2000, *J. Finance* 55:2259, DOI 10.1111/0022-1082.00286 [memory]). Returns are close to Gaussian in a transaction clock. The moments of the time change can be backed out from return moments. This assumes the clock is independent of the Brownian motion.
- **Uniformization** (Jensen 1953, *Scand. Actuar. J.*, DOI 10.1080/03461238.1953.10419459 [memory for content]). exp(tQ) = Σ_n e^{−λt}(λt)^n/n! · Pⁿ, with P = I + Q/λ. Your LAW-AS-NETWORK §3 C4/C5 is exactly this identity, read backwards.
- **Temporal networks.**
  - Krings, Karsai, Bernhardsson, Blondel & Saramäki 2012, *EPJ Data Sci.*, DOI 10.1140/epjds4 [abstract]: the aggregated network's structure depends on window size and placement.
  - Karsai et al., "Small but slow world", arXiv 1006.2125 [abstract]: burstiness slows SI spreading.
  - Takaguchi, Masuda & Holme, arXiv 1206.2097 [abstract]: bursty contacts speed up threshold-model spreading. The sign depends on the mechanism.
  - Karimi & Holme, arXiv 1403.1177 [abstract]: threshold models with time-window memory on temporal networks.
- **Activity clocks** (Gauvin, Panisson, Cattuto & Barrat, arXiv 1306.4626 [abstract; authors from memory]). "Abandoning the notion of wall-clock time in favour of node-specific clocks based on activity exposes robust statistical patterns in the arrival times."
- **Bursty dynamics review** (Karsai, Jo & Kaski, arXiv 1803.02580 [abstract; authors from memory]).

**Against the working theorems**

- **Theorem 3: supports, and the result is known in spirit** (Gauvin et al.).
- **Theorem 1: refines.** The classical subordination results need the clock to be independent of the directed process. Yours is not.

### Topic 3. Complex versus simple contagion in observed data

**Established results**

- **The definition** (Centola & Macy 2007, *AJS* 113:702, DOI 10.1086/521848 [memory for content]). Adoption needs multiple sources of exposure.
- **Interacting contagions mimic complex contagion** (Hébert-Dufresne, Scarpino & Young 2020, *Nat. Phys.*, DOI 10.1038/s41567-020-0791-2 [section, PMC full text via fetch]).
  - In well-mixed populations, interacting simple contagions are mathematically equivalent to complex contagion. Even perfect single-pathogen incidence data "cannot be used to identify the true spreading mechanism".
  - On clustered networks, neighbour statistics at infection separate simple from interacting-or-complex, but cannot separate interacting from complex.
- **Nonlinear kernel from heterogeneous exposure** (St-Onge, Sun, Allard, Hébert-Dufresne & Bianconi, arXiv 2101.07229 [abstract; authors from memory]). "Combining heterogeneous exposure with the concept of minimal infective dose induces a universal nonlinear relationship between infected contacts and infection risk."
- **Discriminating mechanisms from one spreading instance** (Cencetti et al., arXiv 2301.09407 [abstract; authors from memory]). Use the order of infection and its correlation with local topology. This is a test that does not need fine timing, only order. It is relevant once the clock is inferred.
- **Exposure-response curves.**
  - Romero, Meeder & Kleinberg 2011, WWW, DOI 10.1145/1963405.1963503 [memory]: hashtag exposure curves.
  - Hodas & Lerman, arXiv 1308.5015 [abstract]: the apparent response to repeated exposure is shaped by visibility and attention.
  - Mønsted, Sapieżyński, Ferrara & Lehmann, arXiv 1703.06027 [abstract]: a bot experiment favouring complex contagion.
  - Sprague & House 2017, *PLoS ONE*, DOI 10.1371/journal.pone.0180802 [title verified]: observational evidence for complex contagion. That they account for exposure-curve biases is [memory].
- **Discrete-time bias** (Fennell, Melnik & Gleeson, arXiv 1603.01132 [abstract]). "Synchronous-type updating schemes can bias discrete-time formalisms when compared against continuous-time formalisms". Discretization shifts the epidemic threshold.
- **Homophily confound** (Shalizi & Thomas, arXiv 1004.4704 [abstract]). Homophily and contagion are generically confounded in observational network data.

**Against the working theorems**

- **Theorem 2: refines, with a condition.**
  - Take per-moment transmission with single-neighbour probability p₁ > 0 plus a synergy term that needs coincident neighbours in the same moment. If k neighbour firings are spread over N moments, the chance that two coincide is about O(k²/N). So the synergy term washes out like 1/N, and the bucket curve tends to 1 − (1 − p₁)^k (noisy-OR).
  - If p₁ = 0 (a pure threshold), the bucket curve tends to zero, not to noisy-OR.
  - This is my derivation, not from a paper.
- **Theorem 2: contradicts its use as a one-sided story.** St-Onge et al. and Hébert-Dufresne et al. show that coarse or heterogeneous data can create apparent synergy. Bucket-level evidence can be biased either way.
- **Theorem 2: within-bucket reverse causation.** If the focal place fires early in a week and causes its neighbours to fire later that same week, those firings are counted as its exposure. That inflates apparent dose-response. This is the reflection or simultaneity problem (Manski 1993, *Rev. Econ. Stud.* [memory, not verified]).

### Topic 4. Refractoriness versus self-excitation

**Established results**

- **Hawkes with inhibition.**
  - Costa, Graham, Marsalle & Tran, arXiv 1801.04645 [abstract]: signed reproduction functions, with renewal structure.
  - Bonnet, Herrera & Sangnier, arXiv 2103.05299 [abstract]: maximum likelihood for self-exciting or inhibiting Hawkes.
  - Brémaud & Massoulié 1996: stability of nonlinear Hawkes [memory].
  - Zhu, arXiv 1304.7531 [abstract]: nonlinear Hawkes.
- **Spike-history GLMs** (Truccolo et al. 2005 [memory]; Weber & Pillow, arXiv 1602.07389 [abstract]). Refractoriness is a negative history filter.
- **Refractoriness lowers count variance** (Berry & Meister 1998, *J. Neurosci.* 18:2200, DOI 10.1523/JNEUROSCI.18-06-02200.1998 [title verified; content memory]).
- **Modulated Poisson** (Goris, Movshon & Simoncelli 2014, *Nat. Neurosci.*, DOI 10.1038/nn.3711 [memory for formula]). Var(N) = μ + σ_G²μ². The gain-fluctuation term is the same object as your r²Var(N) term.
- **Variance as a signature** (Churchland et al. 2011, *Neuron*, DOI 10.1016/j.neuron.2010.12.037 [title verified]). They decompose count variance into a point-process part plus the variance of the rate.
- **Operational time in spike trains** (Nawrot et al. 2008, *J. Neurosci. Methods*, DOI 10.1016/j.jneumeth.2007.10.013 [memory for content]). They demodulate spike trains into operational time. For a renewal process FF ≈ CV² there, and a gap between FF and CV² flags rate nonstationarity. This is the closest prior art to "infer the clock and the lull comes back".
- **Riots and unrest.**
  - Bonnasse-Gahot et al., arXiv 1701.07479 [abstract]: a spreading wave in the 2005 French riots, with daily police data and contagion both within and between cities. Their model includes exhaustion, so activity in a city declines [memory for that detail].
  - Davies, Fry, Wilson & Bishop 2013, *Sci. Rep.* 3:1303, DOI 10.1038/srep01303 [title verified].
  - Myers 2000, *AJS* 106:173, DOI 10.1086/303110 [title verified]: "The Diffusion of Collective Violence". He found riot-to-riot contagion that decays quickly. The saturation and refractory reading is [memory].
  - Braha 2012, *PLoS ONE*, DOI 10.1371/journal.pone.0048596 [title verified].
- **Crime: boost versus flag.**
  - Johnson 2008, *J. Exp. Criminol.*, DOI 10.1007/s11292-008-9055-3 [title verified].
  - Short, D'Orsogna, Brantingham & Tita 2009, *J. Quant. Criminol.*, DOI 10.1007/s10940-009-9068-8 [title verified]. As I recall, they separate event-dependence ("boost") from heterogeneity ("flag") using the shape of repeat-time distributions [memory].
  - Mohler et al. 2011, *JASA*, DOI 10.1198/jasa.2011.ap09546.
  - The flag confound is the static cousin of your dynamic clock confound.

**Against the working theorems**

- **Theorem 1: supports.** The neuroscience literature is the closest exact analogue. Refractoriness gives FF < 1. Rate fluctuation adds σ²μ². Rescaling to operational time recovers the refractory signature.
- **Excitable wave versus branching cascade.** I found no paper that tests excitable-medium waves against branching cascades in coarsely binned spatio-temporal event data. Bonnasse-Gahot is the nearest: a wave, but daily data with no clock.

### Topic 5. Inferring a latent clock

**Established results**

- **Embedding problem.**
  - Kingman 1962, DOI 10.1007/BF00531768 [title verified].
  - Israel, Rosenthal & Wei 2001, *Math. Finance*, DOI 10.1111/1467-9965.00114 [title verified]: finding generators from empirical credit-rating matrices; often no valid generator exists.
  - Davies, arXiv 1001.1693 "Embeddable Markov matrices" [abstract]: eigenvalues of embeddable matrices lie in a restricted region.
- **Markov panel data** (Kalbfleisch & Lawless 1985, *JASA*, DOI 10.1080/01621459.1985.10478195 [title verified]). Maximum likelihood for a continuous-time chain observed at discrete times.
- **Uniformization MCMC** (Rao & Teh, arXiv 1208.4818 [abstract]; *JMLR* 2013 [memory]). An auxiliary-variable Gibbs sampler that samples latent virtual jumps between observations. It is directly usable to sample N_t given window-level observations.
- **Network panel data** (Snijders, Koskinen & Schweinberger, arXiv 1011.1753 [abstract; authors from memory]). Maximum likelihood for network panel data as discrete snapshots of a continuous-time chain, with latent numbers of micro-steps between waves. This is a close analogue of "number of hidden moments per window".
- **Time-changed Lévy inference** (Belomestny, arXiv 1003.0275 [abstract]). Semi-parametric inference of a Lévy process from low-frequency observations under an independent random time change.
- **Trade-clock recovery** (Ané & Geman 2000 [memory]). The moments of the time change are recovered from return moments.
- **Front arrival and wave speed.**
  - Brockmann & Helbing 2013, *Science*, DOI 10.1126/science.1245200 [memory for content]: arrival time is linear in effective distance, with a constant effective speed.
  - Gauvin et al. 2013: the activity clock above.
  - I found no paper estimating front speed under an activity-driven sampling clock with a moment cap.

**Against the working theorems**

- **Clock inference: needs a condition** (my statement, derived from Jensen's identity). exp(Δ(P − I)) = exp(cΔ(P_c − I)) with P_c = I + (P − I)/c, for any c ≥ 1 that keeps P_c stochastic. So κ and the per-moment law trade off. Hard refractoriness R and the one-cell-per-moment speed limit fix c = 1, because a lazier P_c lets a cell refire, or a front move, at a different rate per tick. Show this in the proof, or the restored "moments" are defined only up to scale.

---

## 3. What I got wrong or missed (working theorems against the literature)

1. **Theorem 1 needs E[Y_t | clock] = r·N_t (linear), an exogenous or independent clock, and moment-time stationarity.**
   - Your clock U_t is endogenous. The decomposition is still an identity, but E[Cov|N] is then not "the refractory covariance", and r is not a constant.
   - The records are near-binary (97–99.5% zeros). The natural observable is 1{fired in week t}, for which E[Y|N] ≈ 1 − (1 − r)^N is concave, not linear.
   - Restate the theorem either for counts, or with g(N) = E[Y|N] in place of rN.
2. **Theorem 1 is also known under other names:** "Cox / doubly stochastic overdispersion"; the "modulated Poisson / gain fluctuation" variance split (Goris 2014); the "endo–exo problem" (Filimonov–Sornette, Wheatley et al.); and "contagion vs history-independent correlation" (Mohler 2013). Cite these. Do not present the variance split itself as new.
3. **Theorem 1, the threshold.** Calendar self-excitation appears only when clock variance beats the refractory deficit: r²Var(N)/E[Y] > 1 − F₀, from Hardiman–Bouchaud's estimator (my algebra). Within a single window, refractoriness still suppresses repeats. The flip happens across windows, through Cov(N_t, N_t+1) > 0, which needs an autocorrelated clock. A Poisson(κU_t) clock with slowly varying U_t gives that. An iid clock would not.
4. **Theorem 2 is false without p₁ > 0.** With a pure threshold, coarse buckets do not tend to noisy-OR: they tend to no response.
5. **Theorem 2 also misses two biases that push the other way:**
   - heterogeneous exposure and interacting contagions manufacture apparent synergy (St-Onge 2021; Hébert-Dufresne 2020);
   - within-bucket reverse causation (simultaneity).
   - So "coarse data lean noisy-OR" is one of several competing biases, not the only one.
6. **Theorem 3 is a corollary of any time change** (front position = v·S_t). It is close to Brockmann–Helbing's effective distance and to Gauvin's activity clocks.
   - What is specific to you: under a cap, first-fire weeks are the inverse of S_t, a first-passage time. A large ΔS_t (up to S_max cells) produces ties, the "simultaneous jumps", rather than a smear.
   - The observed onset is therefore linear in S_t only up to ±1 window. The error is about v·ΔS_t cells.
7. **Clock-scale non-identifiability** (Topic 5). Without R or the speed limit, the inferred "moments" are defined only up to a factor.
8. **Uniformization.** C4/C5 in LAW-AS-NETWORK §3 is Jensen's (1953) uniformization identity. Cite it as such.

## 4. Is it new?

- **Theorem 1 (calendar covariance split; bursty clock makes refractory look self-exciting).**
  - The decomposition is **known**: law of total covariance; Goris 2014; Churchland 2011.
  - The consequence "a nonstationary rate gives spurious excitation" is **known in finance and crime**: Filimonov & Sornette 2013; Hardiman & Bouchaud 2014; Mohler 2013.
  - The specific sign flip, refractory to apparently self-exciting under an *endogenous* activity clock in sparse spatial counts, looks **unpublished as a stated result** as far as I found.
  - Closest papers: Filimonov & Sornette (arXiv 1308.6756), and Nawrot et al. 2008 for the operational-time restoration.
- **Theorem 2 (bucket exposure tends to noisy-OR at rate 1/N).**
  - **Apparently new as stated**, but it needs p₁ > 0. It sits against known results that point the other way.
  - Closest papers: Fennell, Melnik & Gleeson 2016 (discrete-time bias); St-Onge et al. 2021 and Hébert-Dufresne et al. 2020 (aggregation creates apparent nonlinearity).
- **Theorem 3 (onset linear in cumulative moments).**
  - **Known in spirit in another field**: Brockmann & Helbing 2013 (effective distance); Gauvin et al. 2013 (activity clocks).
  - New elements: the global persuasion clock, and the S_max cap producing ties.
- **Clock inference.** The tools are **known**: uniformization MCMC (Rao & Teh); panel Markov likelihood; network panel models (Snijders et al.).
  - The scale-identification argument through refractoriness and the speed limit: I found **no prior statement**.

## 5. Sources

Verified against OpenAlex (title, authors, year, venue, DOI) this session:
- Papangelou F. 1972. Integrability of expected increments of point processes and a related random change of scale. *Trans. AMS* 165. 10.1090/S0002-9947-1972-0314102-9
- Clark P.K. 1973. A subordinated stochastic process model with finite variance for speculative prices. *Econometrica*. 10.2307/1913889
- Mandelbrot B., Taylor H.M. 1967. On the distribution of stock price differences. *Oper. Res.* 10.1287/opre.15.6.1057
- Ané T., Geman H. 2000. Order flow, transaction clock, and normality of asset returns. *J. Finance*. 10.1111/0022-1082.00286
- Brown E.N., Barbieri R., Ventura V., Kass R.E., Frank L.M. 2002. The time-rescaling theorem and its application to neural spike train data analysis. *Neural Comput.* 10.1162/08997660252741149
- Jensen A. 1953. Markoff chains as an aid in the study of Markoff processes. *Scand. Actuar. J.* 10.1080/03461238.1953.10419459
- Kingman J.F.C. 1962. The imbedding problem for finite Markov chains. *Z. Wahrsch.* (Probab. Theory Relat. Fields). 10.1007/BF00531768
- Israel R.B., Rosenthal J.S., Wei J.Z. 2001. Finding generators for Markov chains via empirical transition matrices. *Math. Finance*. 10.1111/1467-9965.00114
- Kalbfleisch J.D., Lawless J.F. 1985. The analysis of panel data under a Markov assumption. *JASA*. 10.1080/01621459.1985.10478195
- Hébert-Dufresne L., Scarpino S.V., Young J.-G. 2020. Macroscopic patterns of interacting contagions are indistinguishable from social reinforcement. *Nat. Phys.* 10.1038/s41567-020-0791-2
- Centola D., Macy M. 2007. Complex contagions and the weakness of long ties. *AJS*. 10.1086/521848
- Sprague D.A., House T. 2017. Evidence for complex contagion models of social contagion from observational data. *PLoS ONE*. 10.1371/journal.pone.0180802
- Romero D.M., Meeder B., Kleinberg J. 2011. Differences in the mechanics of information diffusion across topics. WWW. 10.1145/1963405.1963503
- Brockmann D., Helbing D. 2013. The hidden geometry of complex, network-driven contagion phenomena. *Science*. 10.1126/science.1245200
- Krings G., Karsai M., Bernhardsson S., Blondel V.D., Saramäki J. 2012. Effects of time window size and placement on the structure of an aggregated communication network. *EPJ Data Sci.* 10.1140/epjds4
- Goris R.L.T., Movshon J.A., Simoncelli E.P. 2014. Partitioning neuronal variability. *Nat. Neurosci.* 10.1038/nn.3711
- Churchland A.K. et al. 2011. Variance as a signature of neural computations during decision making. *Neuron*. 10.1016/j.neuron.2010.12.037
- Nawrot M.P. et al. 2008 (online 2007). Measurement of variability dynamics in cortical spike trains. *J. Neurosci. Methods*. 10.1016/j.jneumeth.2007.10.013
- Berry M.J., Meister M. 1998. Refractoriness and neural precision. *J. Neurosci.* 10.1523/JNEUROSCI.18-06-02200.1998
- Koyama S., Kass R.E. 2008. Spike train probability models for stimulus-driven leaky integrate-and-fire neurons. *Neural Comput.* 10.1162/neco.2008.06-07-540
- Hardiman S.J., Bercot N., Bouchaud J.-P. 2013. Critical reflexivity in financial markets: a Hawkes process analysis. *EPJ B*. 10.1140/epjb/e2013-40107-3 (arXiv 1302.1405)
- Wheatley S., Wehrli A., Sornette D. 2019 (online 2018). The endo–exo problem in high frequency financial price fluctuations and rejecting criticality. *Quant. Finance*. 10.1080/14697688.2018.1550266
- Cheysson F., Lang G. 2022. Spectral estimation of Hawkes processes from count data. *Ann. Stat.* 10.1214/22-AOS2173
- Koyama S. 2025. Coarse-grained Hawkes processes. *Entropy* 27:555. 10.3390/e27060555
- Mohler G., Short M.B., Brantingham P.J., Schoenberg F.P., Tita G. 2011. Self-exciting point process modeling of crime. *JASA*. 10.1198/jasa.2011.ap09546
- Short M.B., D'Orsogna M.R., Brantingham P.J., Tita G. 2009. Measuring and modeling repeat and near-repeat burglary effects. *J. Quant. Criminol.* 10.1007/s10940-009-9068-8
- Johnson S.D. 2008. Repeat burglary victimisation: a tale of two theories. *J. Exp. Criminol.* 10.1007/s11292-008-9055-3
- Davies T.P., Fry H.M., Wilson A.G., Bishop S.R. 2013. A mathematical model of the London riots and their policing. *Sci. Rep.* 10.1038/srep01303
- Myers D.J. 2000. The diffusion of collective violence: infectiousness, susceptibility, and mass media networks. *AJS*. 10.1086/303110
- Braha D. 2012. Global civil unrest: contagion, self-organization, and prediction. *PLoS ONE*. 10.1371/journal.pone.0048596

arXiv records, from the Emergent Mind API (id, title and year from the API; authors and venues marked [memory] where not shown):
- 1403.5227 Hardiman & Bouchaud 2014, Branching ratio approximation for the self-exciting Hawkes process [full]
- 1308.6756 Filimonov & Sornette 2013, Apparent criticality and calibration issues in the Hawkes self-excited point process model
- 1201.3572 Filimonov & Sornette 2012, Quantifying reflexivity in financial markets (*Phys. Rev. E* 85:056108, cited in 1403.5227)
- 1509.02007 Kirchner 2015, Hawkes and INAR(∞) processes
- 1509.02017 Kirchner 2015, An estimation procedure for the Hawkes process
- 1311.7279 (Mohler [memory]) 2013, Modeling and estimation of multi-source clustering in crime and security data
- 1702.04443 2017, Hawkes process model with a time-dependent background rate…
- 1801.04645 2018, Renewal in Hawkes processes with self-excitation and inhibition
- 2103.05299 2021, Maximum likelihood estimation for Hawkes processes with self-excitation or inhibition
- 1304.7531 2013, Nonlinear Hawkes processes
- 1306.4626 2013, Activity clocks: spreading dynamics on temporal networks of human contact
- 1006.2125 2010, Small but slow world
- 1206.2097 2012, Bursty communication patterns facilitate spreading in a threshold-based epidemic dynamics
- 1403.1177 2014, Effects of temporal correlations on cascades: threshold models on temporal networks
- 1803.02580 2018, Bursty human dynamics
- 2101.07229 2021, Universal nonlinear infection kernel from heterogeneous exposure on higher-order networks
- 2301.09407 2023, Distinguishing simple and complex contagion processes on networks
- 1308.5015 2013, The simple rules of social contagion
- 1703.06027 2017, Evidence of complex contagion of information in social media: an experiment using Twitter bots
- 1603.01132 2016, The limitations of discrete-time approaches to continuous-time contagion dynamics
- 1004.4704 2010, Homophily and contagion are generically confounded in observational social network studies
- 1701.07479 2017, Epidemiological modeling of the 2005 French riots: a spreading wave and the role of contagion
- 1602.07389 2016, Capturing the dynamical repertoire of single neurons with generalized linear models
- 1208.4818 2012, Fast MCMC sampling for Markov jump processes and extensions
- 1001.1693 2010, Embeddable Markov matrices
- 1011.1753 2010, Maximum likelihood estimation for social network dynamics
- 1003.0275 2010, Statistical inference for time-changed Lévy processes via composite characteristic function estimation

**Could not verify:**
- Shlomovich et al., binned or aggregated Hawkes by Monte Carlo EM: not found under the title I tried.
- Manski 1993, the reflection problem: not checked.
- Truccolo et al. 2005, and Brémaud & Massoulié 1996: not checked.
- Formula statements tagged [memory] for Brown 2002, Goris 2014, Nawrot 2008, Ané & Geman 2000, Clark 1973 and Brockmann & Helbing 2013 were not reread this session.

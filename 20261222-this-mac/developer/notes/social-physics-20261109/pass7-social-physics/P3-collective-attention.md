# P3. Collective attention and competition among issues

Agent-written 2026-11-09, strand P3 of research pass 7 (brief: `BRIEF.md` in this folder). Literature search used 27 Emergent Mind calls (limit 40), plus alphaXiv full text, Europe PMC full text, OpenAlex reference checks and web search. The look at the data was read-only: BLM Google Trends and the BLM weekly protest series only. Nothing was fitted, and none of the five held-out movements' files were opened.

---

## 1. The answer

1. **What happens to attention after a trigger.** It is not one exponential decay. Across very different systems the response is heavy-tailed, and one law with a shared memory exponent θ fits it well: a self-exciting (Hawkes) process with a power-law memory kernel, φ(t) ∝ t^−(1+θ).
   - It predicts three post-peak decays: t^−(1+θ) when nobody passes it on ("exogenous subcritical"), t^−(1−θ) when a shock lands on a ripe network ("exogenous critical"), and |t|^−(1−2θ) with a mirror-image rise before the peak ("endogenous critical").
   - Measured θ is 0.4 ± 0.1 on about 500,000 YouTube bursts and about 0.3 in stock-market volatility.
2. **Power law or two timescales? Both, at different ranges.**
   - Over minutes to hours, novelty fades as a stretched exponential (Wu & Huberman: e^(−0.4 t^0.4)).
   - Over years, decay is biexponential: a fast "communicative" channel (talk, news, search) leaks into a slow "cultural" channel (records, institutions) (Candia et al.).
   - A near-critical Hawkes process is itself two-regime. It decays as t^−(1−θ) up to a crossover time t* ≈ c(1−n)^(−1/θ), then as t^−(1+θ). So the distance from criticality (1−n, where n is the branching ratio) sets how long a burst lasts.
3. **Does the shape tell persistent movements apart?** In principle yes. Three numbers do it: the precursor before the peak, the share of attention in the peak week, and the late exponent.
   - With our data we cannot read the late tail. Weekly Trends is rounded to whole percent of each window's own peak.
   - After June 2020 the BLM series in the 2017–2021 window sits at 1 for 131 of its 261 weeks, and 76 weeks are blank. Beyond about 20 weeks after the peak, the shape is rounding noise.
4. **What our data does show: the 2020 BLM burst looks exogenous, and protest outlasted search attention.**
   - There is no precursor in the weekly series: 1, 1, 1, 15, 100.
   - Weekly falls are not constant, so it is not exponential.
   - The local power-law exponent is about 0.6–0.9 over weeks 1–16. That sits between 1−θ and 1+θ, so the burst is plausibly exogenous and near-critical, but this is untested.
   - Relative to their own peaks, protest fell faster at first (40% of peak in week 1, against 57% for search). It then held a plateau, and from about week 24 it stays at or above search: 2.6% against 2% at weeks 24 and 48; yearly means in 2022–2025 of 1.7% to 0.5% for protest against 0.8% to 0.4% for search (spliced).
5. **Issues compete for a finite capacity of attention.**
   - A user's breadth of attention stays constant however many memes are about (Weng et al.).
   - Competition alone puts meme popularity at a critical branching point, with heavy tails and no need for quality differences (Gleeson et al.).
   - Lotka–Volterra competition plus exhaustion reproduces faster and faster topic turnover (Lorenz-Spreen et al.: average time in Twitter's top 50 fell from 17.5 h in 2013 to 11.9 h in 2016).
   - Agenda research says the same in other words: a zero-sum agenda (Zhu), carrying capacity (Hilgartner & Bosk), and news pressure crowding out coverage (Oliver & Maney; Eisensee & Strömberg; Durante & Zhuravskaya).
6. **Bundled "omnibus" protests do not break this; they are its other side.**
   - Issues compete for the news hole and for search attention.
   - They cooperate in the street: shared organisations, multi-issue participants (Heaney & Rojas; Fisher et al.; Wang, Piazza & Soule).
   - So the right state is a vector across issues: a competition matrix for attention and a coalition matrix for mobilization, not independent movements.
7. **How to treat a Trends series normalised to its own peak.** It is a censored, rounded, rescaled observation of a hidden search volume, not a state:
   - y_t = round(100·V_t / max over the window of V).
   - Values below 0.5% of the window peak come back as blank or 0.
   - Splices between windows carry about ±15% scale error. In our BLM overlap the ratio ranges from 0.033 to 0.051.
   - It needs an interval-censored likelihood and anchor calibration (G-TAB), not a running-maximum covariate.
8. **Attention is a coupled population, not a driver and not a mere readout.**
   - Protests are followed by order-of-magnitude search spikes that spread to related terms (Dunivin et al.).
   - News and search Granger-cause each other in both directions more often than in one direction alone (Kwak et al.).
   - Exogenous promotion enters as an input to an endogenous response (Rizoiu et al.).
   - The fitted model should be a multivariate self-exciting process with a cross-excitation matrix across attention, protest, organisations and countermovement. It should also carry a cross-issue competition term.

## 2. What our approach missed

- **One timescale per cell.** Wilson–Cowan cells with exponential fatigue give exponential relaxation, or damped oscillation in the loop. Every body of evidence here shows power-law or stretched-exponential relaxation. With a handful of exponential timescales the law cannot produce the heavy tail, so it puts the tail into "stays put" and loses to it.
- **Self-excitation and the outside drive were not separated.** The law pushed cell E for one week at each dated trigger and let the network do the rest. The literature measures both the input (an exogenous rate) and the gain (branching ratio n), and the ratio between them sets the shape.
  - Crane & Sornette and Fujita et al. warn that a slowly varying outside rate is easily mistaken for self-excitation.
  - Wehrli et al., as cited by Marcaccioli et al., argue that much apparent near-criticality in markets is really a time-varying outside rate.
- **Persistence was looked for in the wrong place.** In this literature persistence comes from either:
  - the distance from criticality (1−n), giving a long t^−(1−θ) tail; or
  - transfer from a fast channel into a slow store, the rate r in Candia's model, much like NGO capacity K.

  The law had neither as a measured quantity. The persistence test added K by hand, which is the second mechanism. That is probably why the plain regression on lagged NGO activity beat the law.
- **No competition between issues.** Each movement was modelled alone. The finite-attention literature and the agenda literature say a movement's attention falls when other issues fill the agenda, even with its own drive unchanged. A trigger in one issue displaces the others.
  - Oliver & Maney: protest coverage is crowded out by legislative sessions.
  - Eisensee & Strömberg; Durante & Zhuravskaya: news pressure shifts coverage, and even the timing of military action.
  - BLM-tuned constants carried to gun, abortion, immigration or Israel-Palestine ignore that those movements run in different crowding conditions.
- **Trends was used as a state, not an observation.** The persistence pre-registration divides by the series' running maximum, so the attention value depends on that series' history.
  - After a record peak, every later value is squashed toward the rounding floor. For BLM after June 2020 that floor is 1.
  - Windows normalised separately are joined on overlaps of a few integer values.
  - There is no rounding or censoring likelihood.
- **The wrong resolution for shape.** The classes in the literature are told apart by the precursor and the first days after the peak, at daily resolution. Weekly bins merge the peak with its first week of decay. For example, the share in the peak week (0.24 for BLM 2020) is not Crane & Sornette's peak-day share F.
- **No bundling.** Protest events carry several claims, and 2025 events carried many. One movement label per event discards the coalition structure that carries attention from one issue to another.

## 3. Established results

**A. Dynamical classes after a burst**
- **Crane & Sornette 2008, PNAS (full).** About 5 million YouTube daily view series. About 90% are Poisson or quiet.
  - Of the roughly 500,000 bursty series, classes by peak-day share F: F ≥ 80%, 20–80%, ≤ 20%.
  - The relaxation exponents cluster at p ≈ 1.4, 0.6 and 0.2. These match 1+θ, 1−θ and 1−2θ with θ = 0.4 ± 0.1.
  - The endogenous class shows a precursor growth before the peak.
  - Mechanism: a Hawkes process λ(t) = V(t) + Σ μ_i φ(t−t_i), with φ ∝ t^−(1+θ). The theory is from Sornette & Helmstetter 2003 (abstract).
- **Marcaccioli, Bouchaud & Benzaquen 2021 (full).** 300 NYSE stocks, news-tagged price jumps.
  - Exogenous (news-tagged) jumps relax with p ≈ 0.68; endogenous ones relax more slowly, p ≈ 0.40, with a precursor.
  - Both fit θ = 0.3 through 1−θ and 1−2θ.
  - Classifying a single event from its fitted shape alone reaches AUC 0.72 out of sample. Shape is informative but noisy, even with minute-level data.
  - They report the near-critical crossover: t^(θ−1) up to t ≈ (1−n)^(−1/θ), then t^(−θ−1).
- **Lehmann, Gonçalves, Ramasco & Cattuto 2012, WWW (full).** 402 popular hashtags; 115 isolated peaks over a ±7-day window.
  - A Gaussian mixture on the shares (before, at, after the peak) gives 4 clusters: anticipatory, reactive (unexpected events), symmetric, and peak-only.
  - Adoption per exposure β ≈ 0.02 in every class.
  - Their conclusion: epidemic spreading plays a minor role; exogenous drive dominates.
- **Sano et al. 2013 (full).** 1.8 billion Japanese blog entries.
  - Growth and decay around peaks are power laws with exponents from 0.1 to 2.5. The mean after-peak exponent is 1.13 ± 0.21; news words average 1.09 ± 0.45.
  - High-impact news decays more slowly: "tsunami" in 2011 had α = 0.67 in blogs and 0.75 on Twitter, and was still ten times baseline a year later. Repeated aftershock news (funerals, anniversaries) flattens the tail.
- **De Domenico & Altmann 2020 (full).** Minute-scale spikes inside big events come mostly from social response to well-connected accounts: heavy-tailed degree plus preferential attention. This is a sub-hour effect and is not visible in weekly data.

**B. Novelty decay and long memory**
- **Wu & Huberman 2007, PNAS (full).** 29,864 Digg stories.
  - Final popularity is log-normal: the mean of log N is 6.546, the standard deviation 0.663.
  - The novelty factor r_t decays as e^(−0.4 t^0.4), with t in minutes and a half-life of 69 minutes. That is slower than exponential and faster than a power law, which they read as a mixture of many timescales.
- **Candia, Jara-Figueroa, Rodriguez-Sickert, Barabási & Hidalgo 2019, Nat. Hum. Behav. (full, author manuscript).**
  - Model: du/dt = −(p+r)u and dv/dt = ru − qv, with S = u + v. Then S(t) = N/(p+r−q)·[(p−q)e^(−(p+r)t) + r·e^(−qt)].
  - Crossover time: t_c = (1/(p+r−q))·log[(p+r)(p−q)/(rq)].
  - It beats log-normal and exponential decay by AICc and R² on 485,105 APS papers and 1,681,690 patents, and on songs, movies and athlete biographies.
  - p ≫ q. t_c is 5–10 years for music, movies and papers, and 15–30 years for biographies. Music stays in communicative memory about 5.6 years.
- **Lorenz-Spreen, Mønsted, Hövel & Lehmann 2019, Nat. Commun. (full).**
  - Top-50 hashtags, about 43 billion tweets. Average stay in the top 50 fell from 17.5 h (2013) to 11.9 h (2016).
  - Relative gains and losses broadened, while peak heights stayed stable. The same holds for books, movies, Google, Reddit; not for citations or Wikipedia.
  - Model: dL_i/dt = r_p L_i [1 − (r_c/K)∫e^(−α(t−t′))L_i(t′)dt′ − c Σ_{j≠i} L_j]. The three terms are imitation, exhaustion with memory 1/α, and competition c.
  - Fit settings: α = 0.005, c = 2.4, N = 300, r = 9–12. Faster production and consumption give steeper, more frequent and shorter bursts at the same peak height.

**C. Finite attention and competition**
- **Weng, Flammini, Vespignani & Menczer 2012, Sci. Rep. (full).**
  - Average user entropy of attention stays essentially constant while system entropy varies.
  - An agent model with a finite screen and memory, a novelty rate p_n, retweet probability p_r and memory p_m reproduces heavy-tailed meme lifetime, popularity and activity, with no intrinsic quality differences.
  - It needs the real heterogeneous network: an Erdős–Rényi network fails.
- **Gleeson, Ward, O'Sullivan & Lee 2014, PRL (full).**
  - Competition for screen space makes births and deaths of each meme exactly balance, so each meme follows a critical branching process.
  - Popularity follows q_n ∼ n^(−3/2) e^(−n/κ), with κ = 2(f″(1)+2z)/(μ²(z+1)²). The cutoff goes to infinity as innovation μ → 0. On heavy-tailed networks q_n ∼ n^(−γ/(γ−1)).
  - Mean popularity of old memes saturates at 1/μ.
  - Gleeson et al. 2016, PRX (abstract): network structure and user memory time play separate roles.
- **Notarmuzi et al. 2022, Nat. Commun. / arXiv 2109.00116 (full).** About 0.9 billion events on six platforms.
  - Avalanches have τ ≈ 2.25, α ≈ 2.5, γ ≈ 1.2: the mean-field random-field Ising class (complex contagion), not the simple-branching τ = 3/2.
  - About 20% of series are within 5% of criticality, and they carry 53% of events.
  - Political and controversial hashtags lean toward complex contagion.
- **Agenda capacity (abstract or memory).**
  - Zhu 1992: issues compete in a zero-sum agenda.
  - McCombs & Zhu 1995: the capacity of the public agenda stayed roughly stable from 1954 to 1994, while diversity and volatility changed.
  - Hilgartner & Bosk 1988: "public arenas" with carrying capacities, in which social problems compete.
- **News pressure (memory).**
  - Eisensee & Strömberg 2007 (QJE): disasters that coincide with other big news get less coverage and less US relief.
  - Durante & Zhuravskaya 2018 (JPE): Israeli attacks were more likely on days before predictable high-pressure US news.
  - Oliver & Maney 2000 (AJS; checked in OpenAlex): newspaper coverage of local protest depends on the political calendar, including the legislative session.

**D. Issue-attention cycle and punctuated agendas**
- **Downs 1972 (memory; not found in OpenAlex).** Five stages: pre-problem, alarmed discovery and euphoric enthusiasm, realising the cost of progress, gradual decline of intense interest, post-problem. In the post-problem stage the issue sits at a higher baseline than before, because institutions created in the surge persist. That is Candia's slow compartment in other words.
- **Jones, Sulkin & Larsen 2003, APSR (full).** All 15 change distributions are leptokurtic, and kurtosis rises with institutional friction:
  - Input distributions average 6.37 (NYT stories 10.18, elections 3.7–5.9, Dow 7.63).
  - Policy processes average 22.84 (House hearings 29.28, statutes 23.81, CQ stories 23.54, executive orders 9.75).
  - Budgets average 72.42 (budget authority 85.29).
  - All but budgets are best fit by a double exponential (Laplace); budgets are Paretian.
  - Jones et al. 2009, AJPS (checked; not read): the same law holds across countries.
  - Implication: friction converts smooth inputs into rare large jumps. Agenda change is punctuated, not proportional.

**E. Media, attention and protest**
- **Dunivin, Yan, Ince & Rojas 2022, PNAS (full).**
  - Data: 41 BLM-related search terms, 2014–2020, with Google, news, Twitter and Wikipedia.
  - Protest periods are followed by search volume "often an order of magnitude or more" above the prior period.
  - Co-activation of the 41 terms spikes at four protest waves: late 2014, July 2016, August 2017 (Charlottesville) and 2020. Spikes broaden over time to policy terms such as prison abolition and redlining.
  - Seasonal school-calendar cycles are visible in the baseline.
- **Kwak et al. 2018, WWW (full).** 193 countries, news against Google Trends, 14 months.
  - Granger tests: media → public in 2,594 country pairs, public → media in 5,817, and both directions in 6,698.
  - Coupling, not one-way driving, is the norm.
- **Rizoiu et al. 2017, WWW (full).** Hawkes intensity process ξ(t) = μ s(t) + C ∫ ξ(t−τ)(τ+c)^(−(1+θ)) dτ.
  - The exogenous promotion series s(t) drives an endogenous response with total gain A = 1/(1−n), where the branching ratio is n = C/(θc^θ).
  - Forecasting with known promotion cut percentile error by 28.6% against popularity-history regression.
- **Fujita et al. 2018 (full).** λ(t) = exp(γ(t) + α Σ h(t−t_k)), with a smoothness prior on the outside drive γ(t), chosen by empirical Bayes. It separates exogenous from endogenous rates. On #bitcoin, the recovered outside rate tracked original tweets.
- **Sociology of protest and media (checked in OpenAlex; content from memory).**
  - Myers 2000 (AJS): riot contagion 1964–71 ran through media-market networks, and infectiousness decays quickly.
  - Andrews & Biggs 2006 (ASR): diffusion of the 1960 sit-ins ran through organisations, networks and news.
  - Koopmans 2004 (Theory & Society): movements compete for scarce visibility, and selection by media is evolutionary.
  - Oliver & Myers 2003: cycles of protest arise from diffusion on networks.
- **Bundling (checked in OpenAlex; content from memory).**
  - Heaney & Rojas 2014 (AJS): "hybrid" organisations bridge movements and anti-war mobilization.
  - Fisher, Dow & Ray 2017 (Sci. Adv.): Women's March 2017 participants reported many motivating issues.
  - Wang, Piazza & Soule 2018 (Ann. Rev. Soc.): movements span boundaries through shared organisations and activists.

**F. Trends as a measurement**
- **West 2020, CIKM (full).**
  - Each request is scaled to 0–100 by its own maximum and rounded to integers. Queries far below the maximum become all zeros.
  - G-TAB chains anchor queries at ratio about 1/e and calibrates any query with a binary search averaging about 2 requests. The worst-case bound ratio is under 1.55 across seven orders of magnitude.
  - The rounding interval [m − 0.5, m + 0.5] gives explicit upper and lower bounds.
- **Mellon 2014 (checked; not read).** Assesses Trends as a measure of issue salience against survey "most important problem" data.

**G. What the BLM data on hand shows (read-only, no fitting)**
- **Windows.**
  - The 2012–17 window peaks the week of 2016-07-10.
  - The 2017–21 window peaks 2020-05-31; of its 261 weeks, 76 are blank and 131 equal 1.
  - The 2021–25 window peaks the week of 2021-01-03.
  - Scale ratio of 2017–21 to 2021–25 over the 14 overlap weeks with value ≥ 2: mean 0.043, range 0.033–0.051.
- **Precursor and peak share.**
  - 2020: weekly values 1, 1, 1, 15, 100, then 57. Over ±26 weeks the peak week holds 0.24 of the volume, before-peak 0.05, after-peak 0.71.
  - 2016: 3, 66, 100, 44. Shares are 0.17 at the peak, 0.33 before, 0.50 after.
  - BLM protest counts in 2020 peak in the week of 2020-06-01: 0.29 at the peak, 0.13 before, 0.58 after.
- **Decay after the 2020 peak, in % of each series' own peak.**

  | Week | 1 | 2 | 4 | 8 | 12 | 16 | 24 | 32 | 48 | 78 |
  |---|---|---|---|---|---|---|---|---|---|---|
  | Search | 57 | 34 | 22 | 12 | 11 | 8 | 2 | 3 | 2 | 1 |
  | Protest | 40 | 20 | 12.8 | 6.6 | 7.4 | 5.7 | 2.6 | 2.8 | 2.6 | 1.8 |

  - Weekly log-falls of search in the first 10 weeks: 0.56, 0.52, 0.35, 0.09, 0.00, 0.38, … They are not constant, so the decay is not exponential.
  - Local power-law exponents over weeks 1–2, 2–4, 4–8 and 8–16: search 0.75, 0.63, 0.87, 0.58; protest 1.0, 0.64, 0.96, 0.23. The weeks 16–32 value is rounding noise.
- **Long run (spliced, so ±15%).**
  - Search yearly mean, in % of the 2020 peak: 2022 0.78, 2023 0.51, 2024 0.37, 2025 0.36.
  - Protest yearly mean, in % of the 2020 peak: 2021 2.62, 2022 1.67, 2023 1.36, 2024 1.07, 2025 0.51.
- **Countermovement attention.**
  - "blue lives matter" searches peak in the same week as BLM (2020-05-31).
  - "back the blue" peaks 9 weeks later (2020-08-02).
  - Countermovement protest counts also peak in the week of 2020-06-01.
  - In 2016 both counter terms peak within a week of BLM.

## 4. The laws proposed

**Law 1. Coupled multivariate Hawkes intensity with power-law memory.** One per movement m, with the vector x = (attention a, protest p, organisations k, countermovement c):

  ξ_x(t) = μ_x s_x(t) + Σ_y C_xy ∫₀^t ξ_y(t−τ) (τ + c_xy)^(−(1+θ_xy)) dτ

- **Terms.**
  - s_x(t) is the dated outside input: trigger chronologies, with an unknown slowly varying background as in Fujita et al.
  - C_xy is the excitation of x by y. For example, C_ap is protest raising search, and C_pa is search raising protest.
  - θ sets memory length.
  - The branching matrix N_xy = C_xy/(θ_xy c_xy^θ_xy). Its spectral radius ρ(N) is the loop gain.
- **Predictions.**
  - If ρ < 1 and an impulse hits one cell, every cell relaxes as t^−(1−θ) until t* ≈ c(1−ρ)^(−1/θ), then as t^−(1+θ). Persistence time grows as (1−ρ)^(−1/θ): with θ = 0.4, halving 1−ρ multiplies t* by about 5.7.
  - The total response to a unit trigger is (I − N)^(−1). With ρ near 1 a small trigger gives a long, large response; that is the endogenous class, with a precursor.
  - A precursor before the peak marks drive from inside.
  - The lead–lag between cells is set by the c and θ of each link, not by a fixed loop order.
- **In cone-model terms.**
  - The directed loop E→S→I→O→E becomes a sparsity pattern in N: allowed entries N_SE, N_IS, N_OI, N_EO.
  - The loop's gain is ρ(N), the product of those four entries to the power 1/4 if they are the only links.
  - Fatigue becomes the negative or self-limiting part (Law 2). The threshold becomes a nonlinear link (Law 1′ below).
  - A, the balance the loop returns to, is the system's background state μ·s with N acting on it. A is the fixed point if ρ < 1, and it does not exist if ρ ≥ 1.
  - The compass eigenbasis survives only for the circulant special case. With a fitted, non-circulant N the eigenvectors are whatever the data give.
  - I found no counterpart in this literature for "standing".

**Law 1′. Threshold or complex-contagion version.** If one exposure is not enough (Notarmuzi et al. find this for political topics), replace the linear form by λ = exp(γ(t) + Σ α h(·)), as in Fujita et al., or a random-field Ising response. It predicts a sharper onset and a burst-size exponent near 2.25 rather than 1.5. The threshold of the excitable cell is a crude version of this.

**Law 2. Finite attention and cross-issue competition.** Attention to issue i, for i in a fixed basket of issues:

  dL_i/dt = r L_i [1 − (r/K) ∫ e^(−α(t−t′)) L_i(t′) dt′ − c Σ_{j≠i} L_j] + μ_i s_i(t)

This is Lorenz-Spreen et al. with an added outside drive. An equivalent observational form is a share: a_i = exp(h_i)/Σ_j exp(h_j) with total capacity K.
- **Terms.** Exhaustion with memory 1/α is "boredom". c is the overlap of contexts between issues. K is agenda capacity.
- **Predictions.**
  - Single isolated topic: L(t) is a logistic derivative (a symmetric bump).
  - A big trigger on issue j lowers attention to i by about c·ΔL_j. Displacement is testable.
  - Total attention across issues is roughly conserved over weeks.
  - Faster media gives shorter, steeper bursts at the same height.
- **In cone-model terms.** Law 2 puts a cross-issue inhibitory term on cell E (outside / attention) that no single-movement cone has. The cone of each movement sits inside a shared capacity.

**Law 3. Two-compartment memory (persistence).** For each movement:

  du/dt = −(p + r)u + inputs;  dv/dt = ru − qv

- **Terms.** u is fast attention: news, search, talk. v is the slow store: organisations, standing coalitions, institutions; our K is a candidate measure. Protest draws on both.
- **Predictions.**
  - Biexponential decay after a trigger.
  - Crossover t_c = log[(p+r)(p−q)/(rq)]/(p+r−q).
  - The late plateau's height relative to the peak is about r/(p+r−q). Persistence is set by the transfer r and the slow loss q, not by the size of the peak.
  - Downs's post-problem stage is the v plateau.
  - This also accounts for what our BLM data show: protest fell faster than search at first and then held a plateau above it, the signature of a protest drawing on a slow store.
- **Relation to Law 1.** A power-law kernel is a mixture of exponentials. Law 3 is the two-term truncation of Law 1's memory, with each term given a physical carrier. If v is measured (NGO activity), Law 3 is identifiable on our data; a pure power law with θ is harder to identify at weekly resolution.

**Law 4. Friction at the output (policy).** Policy and agenda outputs follow cumulative inputs with friction. Output changes are Laplace or Paretian, with kurtosis rising from inputs (about 6) to policy (about 23) to budgets (about 72). This is not a dynamic law for protest; it is a constraint on any readout to policy, such as the cone's O cell. A Gaussian readout of the policy response will be wrong.

**Bundling (omnibus protests).** Treat each protest event as carrying a vector of claims b_e ∈ {0,1}^issues. Mobilization cross-excitation C_pp has positive cross-issue entries: coalitions and shared organisations, the observable "boundary-spanning". Attention has negative cross-issue terms (Law 2). Movements thus compete in the news and cooperate in the street, and an omnibus event is a moment when a shared organisational base (v) pools its demand. It predicts:
- bundled events follow shocks that hit several issues at once, such as a new administration's actions;
- bundled-event size scales with the union of the issue bases, not the sum of their attention;
- attention to any one issue during an omnibus wave is lower than its share of the participants would suggest.

## 5. How to test it on the data on hand

None of this is run here. Each step needs Billy's gate approvals.

- **Observables.**
  - Weekly protest event counts per movement and countermovement from CCC, plus participant counts (log size) where coded.
  - Claim vectors for bundling.
  - Lagged distinct-organisation counts (K) per movement.
  - Google Trends as a separate observation stream through an explicit measurement model.
  - FRED EPU, which is newspaper-based, as a proxy for news pressure in Law 2.
- **Likelihoods.**
  - Counts: negative binomial given the latent intensity, with dispersion per movement. Also report a daily-resolution check where CCC dates allow.
  - Trends: interval-censored and rounded. P(y_t = k) = P(k − 0.5 ≤ 100 V_t/M_w < k + 0.5), with M_w the window maximum as a latent scale per window.
    - A blank or 0 is left-censored at 0.5% of M_w.
    - Overlapping windows share V_t, so splice ratios are estimated with uncertainty, not fixed.
    - Pulling Trends through G-TAB anchors would be a new download and needs Billy's yes.
  - Do not divide by a running maximum.
- **Scoring rules.** Logarithmic score and CRPS of the predictive distribution of log(1 + count) at horizons of 1, 4 and 12 weeks after each episode origin. Report MAE only for continuity with 0.880, 0.900 and 0.738.
- **Baselines, all fitted under identical rules.**
  1. Stays put.
  2. The per-lag linear regression that scored 0.738.
  3. A negative-binomial autoregression on its own lags.
  4. A univariate Hawkes model with an exponential kernel (one timescale).
  5. The same with a power-law kernel (Law 1, one cell).
  6. Biexponential with a measured v from K (Law 3).
  7. The full coupled model (Law 1 with attention, protest, K and countermovement).
  8. Model 7 plus the competition term (Law 2).

  The key comparisons are 4 against 5 against 6 (what shape the memory has), 5 against 7 (whether coupling matters) and 7 against 8 (whether competition matters).
- **Tests of class and shape** (descriptive, as Crane & Sornette did, then confirmatory).
  - Average peak-centred, peak-normalised profiles by trigger type: killing or video against court ruling or law against scheduled anniversary.
  - Pre-registered prediction: scheduled or anticipatory triggers show precursors and a fast after-fall (Lehmann's anticipatory class). Unexpected killings and videos show no precursor and slower decay (reactive or exogenous-critical).
  - Pool episodes for the exponent. Single episodes at weekly resolution have about 10–20 usable points above the rounding floor. Marcaccioli et al. reached only AUC 0.72 classifying single events with far more data.
- **Unit of generalisation.**
  - The trigger episode, nested in movement.
  - Hierarchical priors: θ_m, ρ_m, r_m, q_m drawn from shared hyperpriors.
  - Fit on BLM and the four earlier movements (31 + 142 episodes). Score on the five held-out movements (97 episodes), once, with the hyperpriors fixed.
  - Also leave one movement out within the fitting five, to estimate how much movement-level parameters vary before touching the holdout.
- **Competition and displacement test.** Using the five fitting movements' CCC counts and EPU:
  - Prediction: in weeks when another movement in the basket has a top-decile trigger, or EPU is in its top decile, a movement's protest is lower than its own Law 1 forecast.
  - Pre-register the sign (negative) and the basket.
  - The four earlier movements have no Trends on hand, so attention-level displacement can be tested only for BLM against its countermovement unless more Trends is pulled (Billy's yes needed).
- **Bundling test.** Share of multi-claim events per week over time, and whether the size of bundled events tracks the union of organisational bases. The 2025 events fall after a CCC coding change; pre-register handling of that break.
- **What the pre-registration fixes in advance.**
  - Kernel families and priors on θ, centred on 0.3–0.4 with wide spread.
  - The Trends measurement model and splice rule.
  - The episode window (for example −8 to +26 weeks).
  - The issue basket for Law 2 and the news-pressure proxy.
  - Scoring rule and horizons; the coding-break indicators for 2021 and 2025.
  - The single primary comparison: model 8 against the 0.738 regression on the held-out 97 episodes, by log score.

## 6. What would make it wrong

- If an exponential kernel (model 4) scores as well as power-law or biexponential kernels (models 5 and 6) out of sample, heavy-tailed memory adds nothing at weekly resolution. One timescale plus K would then be enough, and Laws 1 and 3 reduce to the persistence-test regression.
- If the fitted ρ is far below 1 for every movement (say < 0.5), self-excitation is minor. Lehmann et al. found this for hashtags, and it would mean protest is mostly driven by outside triggers. Persistence would then have to come from K (Law 3) alone.
- If precursor and decay classes do not line up with trigger type (anticipated against unexpected) in pooled profiles, the shape carries no mechanism information in this data.
- If the cross-issue terms are zero or positive in attention (no displacement in high-pressure weeks), the finite-capacity law is irrelevant at the national weekly scale. That could happen if movements draw on separate publics.
- If the coupled model is no better than search alone or protest alone, the series are not coupled at weekly resolution. That would be the case if C_ap and C_pa are indistinguishable from zero once common triggers are included.
- If the fitted parameters for BLM do not fall inside the hierarchical spread estimated from the other four movements, a shared law with movement-level parameters is not supported, and the "universal θ" claim fails here.
- Measurement can mimic any of these. Trends rounding, CCC coding changes in 2021 and 2025, and news-based selection of protest events are all forms of attention-driven observation. A competition effect could be a coding effect: less news, fewer protests recorded.
  - Pre-register a check that uses only events with non-news sources, or organisation-reported events, if CCC records source type.

## 7. Sources

Read level: full = paper read; section = part read; abstract = abstract or record only; memory = from prior knowledge, not re-read this session. "Checked" means its existence was confirmed in OpenAlex.

| Source | Read | Used for |
|---|---|---|
| Crane & Sornette 2008, PNAS 105:15649 (arXiv 0803.2189) | full | Exponent classes 1±θ, 1−2θ; θ = 0.4 ± 0.1; F thresholds |
| Sornette & Helmstetter 2003, Physica A 318:577 (doi 10.1016/s0378-4371(02)01371-7) | abstract, checked | Theory of exogenous and endogenous response with memory |
| Marcaccioli, Bouchaud & Benzaquen 2021, arXiv 2106.07040 | full | p ≈ 0.68 exo against 0.40 endo; θ = 0.3; crossover; AUC 0.72 |
| Lehmann, Gonçalves, Ramasco & Cattuto 2012, WWW (arXiv 1111.1896) | full | Four classes by (f_b, f_p, f_a); β ≈ 0.02; exogenous dominance |
| Sano et al. 2013 (arXiv 1107.4730) | full | Blog power laws: mean 1.13; tsunami 0.67 |
| De Domenico & Altmann 2020 (arXiv 1903.06588) | full | Minute-scale social spikes |
| Wu & Huberman 2007, PNAS 104:17599 (arXiv 0704.1158) | full | Stretched exponential e^(−0.4 t^0.4); half-life 69 min; log-normal |
| Candia et al. 2019, Nat. Hum. Behav. 3:82 (NSF PAR author manuscript) | full | Biexponential equations, t_c, fits |
| Lorenz-Spreen et al. 2019, Nat. Commun. 10:1759 (PMC6465266) | full | 17.5 h → 11.9 h; Lotka–Volterra competition model |
| Weng et al. 2012, Sci. Rep. 2:335 (PMC3315179) | full | Constant user breadth of attention; limited-attention model |
| Gleeson et al. 2014, PRL (arXiv 1305.4328) | full | Competition-induced criticality; n^(−3/2) |
| Gleeson et al. 2016, PRX 6:021019 (PMC7219474) | abstract | Memory time against network structure |
| Notarmuzi et al. 2022 (arXiv 2109.00116) | full | Near-critical; complex contagion τ ≈ 2.25 |
| Rizoiu et al. 2017, WWW (arXiv 1602.06033) | full | HIP equation; n = C/(θc^θ); 28.6% gain |
| Fujita et al. 2018, PRE (arXiv 1808.00810) | full | Separating outside and inside rates |
| Jones, Sulkin & Larsen 2003, APSR 97:151 | full | Kurtosis table; friction; Laplace against Pareto |
| Jones et al. 2009, AJPS (doi 10.1111/j.1540-5907.2009.00405.x) | checked | Cross-national budget law |
| Downs 1972, The Public Interest 28 | memory (not in OpenAlex) | Issue-attention cycle stages |
| Hilgartner & Bosk 1988, AJS (doi 10.1086/228951) | checked, memory | Public arenas, carrying capacity |
| Zhu 1992, Journalism Quarterly (doi 10.1177/107769909206900403) | checked, memory | Zero-sum agenda |
| McCombs & Zhu 1995, POQ (doi 10.1086/269491) | checked, memory | Agenda capacity, diversity, volatility |
| Oliver & Maney 2000, AJS (doi 10.1086/316964) | checked, memory | Protest coverage and political calendar |
| Myers 2000, AJS (doi 10.1086/303110) | checked, memory | Riot contagion through media markets |
| Andrews & Biggs 2006, ASR (doi 10.1177/000312240607100503) | checked, memory | Sit-in diffusion through organisations, networks, news |
| Koopmans 2004, Theory & Society (doi 10.1023/b:ryso.0000038603.34963.de) | checked, memory | Competition for visibility |
| Oliver & Myers 2003, OUP chapter (doi 10.1093/0199251789.003.0008) | checked, memory | Protest cycles from diffusion |
| Eisensee & Strömberg 2007, QJE | memory, not checked | News pressure crowds out coverage |
| Durante & Zhuravskaya 2018, JPE | memory, not checked | Attack timing and US news pressure |
| Heaney & Rojas 2014, AJS (doi 10.1086/674897) | checked, memory | Hybrid multi-movement organisations |
| Fisher, Dow & Ray 2017, Sci. Adv. (doi 10.1126/sciadv.aao1390) | checked, memory | Many motivating issues at the Women's March |
| Wang, Piazza & Soule 2018, Ann. Rev. Soc. (doi 10.1146/annurev-soc-073117-041258) | checked, memory | Boundary-spanning |
| Dunivin, Yan, Ince & Rojas 2022, PNAS 119(10) (PMC8915973) | section (results) | BLM protest and search spikes; co-activation of 41 terms |
| Kwak et al. 2018, WWW (arXiv 1802.06437) | full | Granger: 2,594 / 5,817 / 6,698 pairs |
| West 2020, CIKM (arXiv 2007.13861) | full | Trends rounding and normalisation; G-TAB |
| Mellon 2014, J. Elections, Public Opinion & Parties (doi 10.1080/17457289.2013.846346) | checked | Trends as a measure of salience |
| BLM Trends files, `dynamics-test/ml_pipeline/raw/trends/` and `event-study/ml_pipeline/raw/trends/`; BLM series `persistence/ml_pipeline/series/blm.csv` | read-only look | §3G numbers |

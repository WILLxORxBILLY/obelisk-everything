# K. How ocean and atmosphere science formalizes memory across moments

Agent-written, 2026-11-08. Nothing in the repo was changed except this file.

Billy's ruling, 2026-11-08, verbatim: "it fucking obviously needs to carry memory across moments. that's how agientic cellspace works in all systems, from cellulalar biology to institutions to the ocean to atmospheric systems."

Sources: Emergent Mind (8 calls), OpenAlex, arXiv and Copernicus pages. "Verified live": id, title and authors checked against a live record today. Equations are from memory unless marked.

## Findings first

1. One idea throughout: **memory is a hidden store**. A process seems to remember when part of its state is unobserved; add the store back and it is Markov again.
2. **The cheapest memory is one parameter**: AR(1) / Ornstein-Uhlenbeck, decay toward a resting value. It nests stay-put (the winner on Billy's data) at decay zero and handles uneven gaps exactly.
3. **Next is two parameters**: the delayed oscillator (a lagged term) or the recharge oscillator (a stored second variable). Eliminating the store yields an exponential memory kernel, so they are one thing written two ways.
4. **Power-law memory (Hurst, fractional derivatives) cannot be fitted on 56 transitions.**
5. **A two-regime hidden Markov model is the literature's form of "quasi-Markovian"**: Markov in a hidden regime, not in what is observed. Minimal versions are at the edge of 56 transitions.

## 1. Hasselmann's stochastic climate model

Hasselmann 1976, "Stochastic climate models Part I. Theory", Tellus 28, DOI 10.3402/tellusa.v28i6.11316 (verified live). Frankignoul and Hasselmann 1977, "Stochastic climate models, Part II", Tellus 29, DOI 10.3402/tellusa.v29i4.11362 (verified live).

Fast weather drives a slow climate variable, which obeys a Langevin equation. Part II's form for sea surface temperature anomaly T:

dT/dt = −λT + F(t),  F white noise of variance σ²,

an Ornstein-Uhlenbeck process with spectrum S(ω) = σ² / (ω² + λ²) (from memory): flat below λ, falling as ω⁻² above. That is the red spectrum; the ocean integrates white weather. With λ = 0 (Part I) T is a random walk.

The ocean remembers because of mixed-layer heat capacity C = ρ c_p h: λ = (air-sea feedback)/C. For h ≈ 50 m and feedback near 20 W m⁻² K⁻¹, 1/λ ≈ 4 months (agent's arithmetic).

**State extension:** none; T is Markov, and remembers past forcing weighted e^{−λk}. Discrete: T_{n+1} = a T_n + ε, a = e^{−λΔ}. **Parameters:** one, plus noise variance.

## 2. ENSO: delayed oscillator and recharge oscillator

Suarez and Schopf 1988, "A Delayed Action Oscillator for ENSO", J. Atmos. Sci., DOI 10.1175/1520-0469(1988)045<3283:ADAOFE>2.0.CO;2 (verified live). Battisti and Hirst 1989, J. Atmos. Sci., DOI 10.1175/1520-0469(1989)046<1687:IVIATA>2.0.CO;2 (verified live). Jin 1997, "An Equatorial Ocean Recharge Paradigm for ENSO. Part I", J. Atmos. Sci., DOI 10.1175/1520-0469(1997)054<0811:AEORPF>2.0.CO;2 (verified live).

- Delayed oscillator (from memory): dT/dt = aT − bT(t − δ) − cT³. Battisti and Hirst reached the same form from a coupled model (from memory). −bT(t − δ) is the reflected ocean wave returning. **This is memory**: the rate depends on an earlier moment.
- Recharge oscillator (from memory): dT/dt = RT + γh, dh/dt = −rh − αT. h is warm water stored in the thermocline. **This is state extension**: the past is carried in h.

Eliminating h gives dT/dt = RT − αγ ∫ e^{−r(t−s)} T(s) ds: one stored variable equals one exponential kernel. Falkena, Quinn, Sieber, Frank and Dijkstra derive ENSO delay equations from Mori-Zwanzig (arXiv 1902.03198, verified live).

**Markov again:** delay needs the history window (T_n, ..., T_{n−k}); recharge needs (T, h). With a one-step lag both are AR(2): T_{n+1} = a₁T_n + a₂T_{n−1} + ε. **Parameters:** two.

## 3. Long-range dependence and fractional memory

Hurst 1951, "Long-Term Storage Capacity of Reservoirs", Trans. ASCE, DOI 10.1061/TACEAT.0006518 (verified live). Koutsoyiannis 2003, "Climate change, the Hurst phenomenon, and hydrological statistics", Hydrol. Sci. J., DOI 10.1623/hysj.48.1.3.43481 (verified live).

Hurst found Nile storage ranges growing like n^H, H ≈ 0.7. Koutsoyiannis reads this as change at all scales, with autocorrelation ρ(k) ≈ H(2H − 1)k^{2H−2} (from memory): power law, not AR(1)'s exponential a^k. Standard model: ARFIMA(0, d, 0), d = H − 1/2.

Lovejoy 2021, "The half-order energy balance equation, Part 1", Earth Syst. Dynam. 12, 469, DOI 10.5194/esd-12-469-2021 (verified live; equation read live): τ^{1/2} D^{1/2} T + T = sF, with a Caputo half-order derivative, kernel (t − u)^{−1/2}; the step response decays as t^{−1/2}. Parameters: s and τ, order fixed at 1/2. Lovejoy, Procyk, Hébert and del Rio Amador 2021, "The fractional energy balance equation", QJRMS, DOI 10.1002/qj.4005 (verified live), frees the order. Fredriksen and Rypdal (arXiv 1701.07355, verified live) get the same persistence from a few exponential boxes.

**Markov again:** no finite extension is exact; a few exponential stores approximate it. **Parameters:** exponent plus scale. **On 56 transitions:** the exponent is not identifiable.

## 4. Mori-Zwanzig and data-driven closure

Chorin, Hald and Kupferman 2002, "Optimal prediction with memory", Physica D, DOI 10.1016/S0167-2789(02)00446-3 (verified live). Gottwald, Crommelin and Franzke, "Stochastic climate theory" (arXiv 1612.07474, verified live), chapter in Nonlinear and Stochastic Climate Dynamics, CUP, DOI 10.1017/9781316339251 (verified live).

Projecting the dynamics onto resolved variables x splits it exactly (from memory):

dx/dt = R(x) + ∫₀ᵗ K(x(t − s), s) ds + F(t)

Markov term, memory integral, noise. Gottwald and coauthors state this split; averaging and homogenization are the limits where memory vanishes. In practice:
- **NARMAX**: x_{n+1} = Φ(x_n, ..., x_{n−p}) + Σ c_j ξ_{n−j} + ξ_{n+1}. Lu, Lin and Chorin, "Data-based stochastic model reduction for the Kuramoto-Sivashinsky equation", Physica D, DOI 10.1016/j.physd.2016.09.007, arXiv 1509.09279 (verified live).
- **Layered hidden variables** (empirical model reduction, multilayer stochastic models): Kondrashov, Chekroun and Ghil, arXiv 1411.4700, DOI 10.1016/j.physd.2014.12.005 (verified live). Each layer is a hidden store; the stack is Markov.
- **Physics-constrained regression**: Majda and Harlim, Nonlinearity 26, DOI 10.1088/0951-7715/26/1/201 (verified live).
- **Delay embedding**: Takens 1981, DOI 10.1007/BFb0091924 (verified live): lagged copies reconstruct the hidden state; AR(p) is the linear case.

**Parameters:** AR(p) on the 8-cell mass vector costs about 56p; shared scalar coefficients cost p.

## 5. Land, ice and snow

Koster and Suarez 2001, "Soil Moisture Memory in Climate Models", J. Hydrometeor., DOI 10.1175/1525-7541(2001)002<0558:SMMICM>2.0.CO;2 (verified live). Lag-one-month soil moisture autocorrelation follows from a bucket water balance: how fast evaporation and runoff drain the store (from memory). Again AR(1), coefficient derived physically. Snow and sea ice are stores with melt thresholds and albedo hysteresis (from memory). Deser, Alexander and Timlin 2003, J. Climate, DOI 10.1175/1520-0442(2003)016<0057:UTPOSS>2.0.CO;2 (verified live): anomalies hide below the summer mixed layer and reemerge next winter; a one-year lag, made Markov by adding the sub-surface store.

## 6. Regimes and hidden Markov structure

Majda, Franzke, Fischer and Crommelin 2006, PNAS, DOI 10.1073/pnas.0602641103 (verified live): persistent regimes despite nearly Gaussian statistics. Franzke, Horenko, Majda and Klein 2009, J. Atmos. Sci., DOI 10.1175/2009JAS2939.1 (verified live): few-state hidden Markov models find metastable regimes in a circulation model. Horenko 2010, J. Atmos. Sci., DOI 10.1175/2010JAS3271.1 (verified live): regime-switching for nonstationary data.

Markov in the hidden regime, not in the observation: exactly "quasi-Markovian". **Markov again:** add the regime label. **Parameters:** K(K − 1) switches plus each regime's dynamics; about four for K = 2.

## 7. What 56 transitions can carry

Rule of thumb (agent-written): about ten transitions per parameter, with only 8 held for validation so far. One or two parameters with confidence, four at most.

## Forms the model could adopt

Notation: q_t is a fact's 8-cell mass at moment t; π is a fixed resting mass (the pooled mean of the record); Δ_t is the gap to the next moment.

1. **Relaxation (Hasselmann, AR(1), Ornstein-Uhlenbeck).** State added: none. Equation: q_{t+1} = π + e^{−λΔ_t}(q_t − π). Parameters: 1 (λ ≥ 0; λ = 0 is stay-put). Stays on the simplex. Fittable on 56: **yes**.
2. **Delayed oscillator, one-moment lag.** State added: the previous moment's mass q_{t−1}. Equation: q_{t+1} − π = a(q_t − π) − b(q_{t−1} − π). Parameters: 2. Needs a positivity check. Fittable on 56: **yes, marginally** (only transitions with a prior moment count).
3. **Recharge oscillator (stored variable).** State added: one hidden store h_t per fact (scalar or per axis). Equation: q_{t+1} = q_t + γ h_t (projected to the simplex), h_{t+1} = (1 − r)h_t − α(q_t − π) along one axis. Parameters: 2 to 3 (γ, r, α). Fittable on 56: **marginal; γ and α trade off.**
4. **Two-regime hidden Markov model.** State added: a hidden label z_t ∈ {settled, mobile}. Equation: z switches with probabilities p₁₂, p₂₁; in each regime apply form 1 with its own λ₁, λ₂. Parameters: 4. Fittable on 56: **marginal**.
5. **Fractional or power-law memory (Hurst, Lovejoy).** State added: the whole past, or several exponential stores. Equation: q_{t+1} − π = Σ_{k≥0} w_k (q_{t−k} − π), w_k ∝ (k + 1)^{d−1}. Parameters: 2 (d and scale). Fittable on 56: **no**; d is not identifiable at this length.
6. **NARMAX or AR(p) on the full mass vector.** State added: p lagged mass vectors. Equation: q_{t+1} = Σ_{j=0}^{p−1} A_j q_{t−j} + noise. Parameters: about 56p. Fittable on 56: **no**.

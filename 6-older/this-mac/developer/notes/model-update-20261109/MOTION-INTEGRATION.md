# Motion and direction: Markov chains, gradients, eigenvectors and Brownian motion, folded into the law

Agent-written 2026-11-09 (CST). It answers Billy's message of 11:24: "and what have you folded in from different approaches to motion and direction? brownian? markov chains? eigenvectors and gradients? these are table stakes and if you haven't been integrating all of this i'm really not sure why."

**Labels**
- **[M]** proved here, or a cited standard theorem;
- **[N]** checked numerically only;
- **[R]** a reading, not a result.

**Correction, 2026-11-09 11:55 CST (agent-written).** The first version said the coherence bound rules out a four-part chain carrying the loop, and that 24 fixed cells relax it to 7.6 radians.
- That holds only if moments are samples of a continuous clock.
- In discrete moments the bound does not bind, even with every transition reversible. A four-part chain stepping forward with probability 0.95 and back with 0.05 turns 14.9 radians per e-fold (MI4b).
- Corrected in §0, §1, §4.3, §7 and §9. Found while drafting `NOISY-FIELD-SIMULATION-PLAN.md`.

**Qualifications from the noisy run, 2026-11-09 12:30 CST (agent-written; `NOISY-FIELD-SIMULATION-RESULT.md`).**
1. **§3.3 and E3.** Irreversibility cannot show direction when the coded states show each cell's excitable cycle. On a coarse four-quadrant coding, which hides that cycle, the undirected law's record broke detailed balance 5 to 20 times less than the directed one's. So there, irreversibility separates directed from undirected, still without a sign.
2. **E2: two cautions.**
   - The direction call's null is not 50/50 when quadrant boundaries sit off-centre from a trigger. The undirected law read "against" in 56–69% of runs at low noise. Compare with the undirected law under the same coding.
   - Count a turn only if |C(τ)| stays well away from zero while the phase is unwrapped. An undirected record's correlation is a standing wave whose unwrapped phase is arbitrary.
3. **Persistence.** Measure it as survival time, not as late activity's share: under load the law both sustains fronts and multiplies them.

**Continued in `LAW-AS-NETWORK.md` (2026-11-09, agent-written, on Billy's message of 12:52):**
- the law read as a kinetic Ising recurrent network, with its exact likelihood where cells are observed;
- persuadability (R7) and the meld (W2-9) in the coupling;
- the blank "moments (of ____)" filled with his words: moments of persuasive uptake.

Checks are in `py/test_motion_integration.py`: 19 tests at the time of writing, all passing (21 since MI18 and MI19 were added for plan 2). The 47 earlier tests still pass. The law's new code is in `py/field_law_stochastic.py` and `py/motion.py`. Nothing was fitted, no data were used, and nothing was downloaded.

## 0. The answer in plain words

**What happened.**
- Version 8 (`../cone-model/PROOF-DYNAMICS.md`, 2026-11-08) had this machinery. Billy ordered it in so many words: "there's a fuck ton of work on gradients and eigenvectors and the like and neural networks. figure it out. stop coming back to me with incomplete models".
- Today's two laws, the minimal law and the field law, dropped all of it. Not one of these words appears in `MINIMAL-LAW.md`, `FIELD-SIMULATION-PLAN.md` or `MEASUREMENT-MAP.md`:
  - Markov, eigen, gradient, Helmholtz, Brownian, diffusion;
  - Hopfield, detailed balance, Barato, Koopman, PCCA, telegraph, persistent, stochastic, noise.
- I rebuilt from the thread's geometry and the wave pass, and treated version 8's dynamics as superseded rather than as a layer to carry forward.
- That was a failure, not a choice. It repeats the failure he named on 11-08.

**What it is now: one law.** The field law run today at 11:13 is the zero-noise limit of a Markov chain over the fixed cells of reality. In that chain:
- **The gradient part** is the symmetric coupling. It has an energy (Hopfield), it is reversible, and on its own it can only settle, never turn.
- **The circulating part** is the chiral coupling. It breaks detailed balance, and it is the only thing that gives the loop a direction.
- **Eigenvectors.** The compass harmonics are the law's eigenvectors. The loop's rotation is the phase of the lean's correlation. Clusters are the slow eigenvectors.
- **Brownian motion.** Noise keeps the cone only if it moves one cell per moment, or carries a heading. Brownian motion appears only as the large-scale limit, never as the law, because it leaks out of every cone.

**What is new beyond version 8:**
1. **Whether four parts can carry the loop depends on what moments are.** Version 8 needed two layers because four parts can turn at most 1 radian per e-fold of decay. That bound (Barato–Seifert) is for continuous time.
   - If moments sample a continuous clock, as version 8 read them, the bound stands for four parts and relaxes to 7.6 radians on 24 fixed cells.
   - If moments are a discrete index, it does not bind at all.
   - Either way, the layer question is now one the data can settle, not a necessity.
2. **Excitability does not give a direction.** It breaks detailed balance whether or not the loop has a direction. So the standard measures of irreversibility (entropy production) cannot test the loop. The lean's correlation phase can.
3. **The deterministic law is a proved limit.** The noisy law reproduces the field law exactly, with a proved error bound. At finite noise it lights up without a trigger, and the spontaneous waves still run in loop order at the speed limit.
4. **Motion and direction.** Direction is part of the state of motion: position alone is not Markov. Family P's phase walk, read every moment, is exactly the classical persistent walk. The two families differ only by interference.

**What a coded record can now be read for.** Six estimators, in §7.

## 1. Inventory: what each law had

| Machinery | Version 8 (11-08) | Minimal law (11-09) | Field law (11-09, run at 11:13) | Now |
|---|---|---|---|---|
| Markov chain | Cloud chain on the cone grid (Metropolis moves plus a loop push) | None | None: deterministic | The field law is the β → ∞ limit of a Markov chain on configurations (§2). Chains are estimated from records (§7). |
| Gradient part (Helmholtz) | Theorem 1's decay; Metropolis moves; W = S + K; Hopfield (Theorem 4) | None | Present but never stated: w_f, w_b = 1 ± χ has symmetric part 1 | Stated and proved: the symmetric part is reversible with respect to an energy, whether cells update one at a time or all at once (MI12, MI12b) |
| Circulating part | Loop push γ; K | None | The chiral term χ, from W2 | χ is the circulating part. Without it there is no direction, for the full law (Proposition 2). With it the flow runs in loop order (MI12, MI12b, MI13, MI17). |
| Compass as eigenbasis | Theorem 1, on four parts | None | None | N fixed cells: Fourier modes (MI3). Rotation invariance labels every eigenvector of the field's chain (MI11). |
| Coherence bound | Theorem 2, which forced two layers | None | None | In continuous time: four parts, 1 radian; 24 cells, 7.6 (MI4). In discrete moments it does not bind (MI4b). |
| Clusters as slow eigenvectors | PCCA+ on the cloud chain | None | None | MI5; applied to estimated chains (E6) |
| Phase | Koopman phase; the cell's excursion phase; complex wave amplitude per cell | None | Family P amplitudes only | The phase of the lean's correlation is the rotation per moment (§4.4); the cell's own cycle is the refractory loop (§3.3) |
| Brownian motion and finite speed | D3: Fokker–Planck leaks; the persistent walk keeps the cone | None | Strict cone, no noise | MI6 to MI10 (§5) |
| Excitable network | Wilson–Cowan with adaptation (§5) | None | Threshold cells with refractoriness and fatigue: the discrete, finite-speed form (W2 showed the instantaneous form breaks the cone) | The same cells, now with noise |
| The clock | P5: moments as operational time, ds = (k₀ + k₁·activation) dt | Moments | Moments, "(of ____)" | Unchanged. The blank is his (§9). |
| Data estimators | Circulation sign; oscillation length | Measurement map, none of these | None | E1 to E6 (§7) |

## 2. The integrated law

**State, at each moment s.**
- For each fixed cell i of the ring of N, and each species X (M, the movement; K, the counter): activity a_X(i) ∈ {0, 1}, a refractory count and a fatigue F.
- The order's record, which only gains and is read retarded, as in `field_law.py`.

**Update.** Every cell that is not refractory has a margin m = u − θ − F, with:

u = w_S·(a(i+1) + a(i−1)) + w_K·(a(i+1) − a(i−1)) + G + (what it newly reads of the order) + (trigger),

where:
- w_S = (w_f + w_b)/2 = 1 is the symmetric part;
- w_K = (w_f − w_b)/2 = χ is the chiral part.

It fires with probability σ(βm), where σ is the logistic curve and β the inverse noise. Everything else is unchanged and deterministic given the firings: refractoriness, fatigue, deposits and the retarded read. So the order stays a fixed function of A and of what reality registers in it, which is P-Det.

**Proposition 1 [M] (the field law is the zero-noise limit).** Let a deterministic run take D firing decisions, the smallest of whose margins is m > 0. The noisy run at β then differs from it with probability at most Σ e^{−β|m_d|} ≤ D·e^{−βm}.
- *Proof.* Up to the first disagreement the two runs coincide, so every decision faces the deterministic margin m_d. It disagrees with probability σ(−β|m_d|) ≤ e^{−β|m_d|}. Take the union over the decisions. ∎
- **Checked.** With β = None, the noisy class reproduces `ThresholdField` exactly (MI14). Over 120 moments the smallest margin is 0.0470. At β = 1035 the bound is below 10⁻¹⁵, and five seeds reproduce the deterministic history exactly (MI15).
- **At finite noise (MI16).** At β = 4 the history differs, and the field lights up with no trigger at all. [R] Noise is one candidate source of surges with no visible trigger.

**Proposition 2 [M] (no direction without the circulating part, for the full law).**
- *Statement.* Suppose χ = 0, and the start and triggers are mirror-symmetric about some cell t. Then at every moment:
  - the ensemble's spatial flow E[Σ_j a_j(s)(a_{j−1}(s+1) − a_{j+1}(s+1))] is exactly 0;
  - the lean correlation E[conj ℓ(s)·ℓ(s+1)] is real.
  This holds deterministic or noisy, with refractoriness, fatigue, load and the order.
- *Proof.* Let R be the reflection j ↦ 2t − j.
  - With χ = 0, every term of the update commutes with R. That includes the order's read, because it depends only on ring distance.
  - So the law of the whole trajectory is R-invariant.
  - The flow changes sign under R, so its mean is zero.
  - The lean satisfies ℓ(Rx) = e^{2iθ_t}·conj ℓ(x), so the correlation equals its own conjugate. ∎
- This is W2's result, now stated for the noisy law and for the ensemble. The converse (χ > 0 gives flow in loop order) is checked case by case below; it is not proved in general.

**Proposition 3 [M] (the coupling's Helmholtz split, at the level of the chain).** Take two-state cells without refractoriness or fatigue.
- **One cell at a time (Glauber 1963).** With symmetric coupling the chain is reversible with respect to e^{−βE}, where E = −w_S Σ a_i a_{i+1} − (G − θ) Σ a_i is the Hopfield energy.
  - *Proof.* The heat-bath probability is σ(−β ΔE). ∎
  - MI12 checks the stationary law against e^{−βE} to 12 places.
- **All cells at once (Little 1974; Peretto 1984).** With symmetric coupling the chain is reversible with respect to π(x) ∝ e^{β(G−θ)Σx_i} Π_i (1 + e^{β(h_i(x) − θ)}).
  - *Proof.* The ratio P(x→y)/P(y→x) has exponent β Σ_i y_i h_i(x) − β Σ_i x_i h_i(y) plus local terms. The cross terms cancel when the coupling is symmetric. ∎
  - MI12b checks this to 12 places.
- **With the chiral part.** Detailed balance breaks and activity flows in loop order. Numbers for six cells:
  - one at a time: entropy production 0.044 per step, flow 0.0073;
  - all at once: detailed-balance violation 0.019, flow 0.046.
- This is version 8's W = S + K and Theorem 4 (Hopfield 1984; Cohen and Grossberg 1983), carried into the fixed-cell field. The symmetric part is the gradient: on its own it settles into attractors. The asymmetric part is what sequences states (Sompolinsky and Kanter 1986; Kleinfeld 1986). It produces moving, chiral states that reciprocal coupling cannot (Fruchart et al. 2021).

## 3. Markov chains: the gradient part and the circulating part

**3.1 Theorem M1 [M] (every chain splits).**
- *Setup.* Let P be irreducible with stationary π, and P* its time reversal: P*_xy = π_y P_yx / π_x.
- *Statement.* Then P = S + A, where:
  1. S = (P + P*)/2 is a reversible chain keeping π;
  2. A = (P − P*)/2 has rows summing to 0, and π_x A_xy = J_xy/2. Here J_xy = π_x P_xy − π_y P_yx is the stationary current.

  So all the current is in A. A = 0 exactly when detailed balance holds, which Kolmogorov (1936) characterises: the product of probabilities round every cycle is equal both ways.
- *Proof.*
  - P* is stochastic and keeps π. Hence S does too, and π_x S_xy = (π_x P_xy + π_y P_yx)/2 is symmetric.
  - The statements about A follow from the definitions. ∎
- **The direction belongs to A.** S is self-adjoint in the π-weighted inner product, so its eigenvalues are real: on its own it only decays, never rotates. A chain whose eigenvalues include a complex pair must therefore have A ≠ 0.
- This is the discrete form of the gradient/solenoidal split of a steady flow that version 8 used (Da Costa, Friston, Heins and Pavliotis 2021).
- **Checked (MI1)** on a random 8-state chain to 12 places: S ≥ 0, both parts keep π, and the current is 2π_x A_xy. A reversible chain has A = 0.

**3.2 Theorem M2 [M] (relative entropy is a Lyapunov function).**
- *Statement.* For every chain, reversible or not, D(pP ‖ π) ≤ D(p ‖ π).
- *Proof.* The data-processing inequality, with πP = π. ∎ So every chain has a gradient-like quantity that never rises.
- **The stationary entropy production**, σ = ½ Σ J_xy ln(π_x P_xy / π_y P_yx), is zero exactly when A = 0 (Schnakenberg 1976). It is the cost of keeping the circulation going.
- **Checked (MI2)** on a circulating ring of 24 cells: 200 moments, with no rise.

**3.3 Excitability breaks detailed balance without giving a direction [M, N].**
- *Statement.* An excitable cell cycles rest → lit → refractory → rest, and lit → refractory has no reverse. So the chain is irreversible (infinite entropy production) whatever the coupling. Yet with χ = 0, Proposition 2 makes the spatial flow zero and the lean correlation real.
- **Checked (MI13)** on five three-state cells, 243 states, solved exactly:

  | Coupling | Detailed-balance violation | Spatial flow | Rotation per step |
  |---|---|---|---|
  | Symmetric | 0.0025 | 0 (−8×10⁻¹⁹) | 0 |
  | Chiral | 0.0026 | +0.0040 | −0.029 cells, in loop order |

- **Why this matters for data.**
  - Broken detailed balance has been measured in active cells (Battle et al. 2016) and in brain imaging (Lynn et al. 2021). It can be inferred even without visible currents (Martínez et al. 2019).
  - On a coded record those measures would come out positive for any excitable collective, so they cannot test the loop.
  - The test of direction is the current round the compass, or the phase of the lean's correlation (§7, E1 and E2).
- [R] The irreversible lit → refractory → rest cycle is each cell's own phase: version 8's "place in its own excursion".

## 4. Eigenvectors

**4.1 Theorem M3 [M] (the compass harmonics are the eigenvectors).**
- *Statement.* Take any law that is the same at every cell of the ring (circulant). Its eigenvectors are the Fourier modes e^{2πikj/N}.
- **Mode k = 1 is the lean.** For the ring chain, λ₁ = (1 − p_l − p_b) + p_l e^{−2πi/N} + p_b e^{2πi/N}.
  - It is real exactly when p_l = p_b, that is, when there is no circulating part.
  - Its imaginary part is negative (a turn toward lower angle, which is loop order) exactly when p_l > p_b.
- This extends version 8's Theorem 1 from four parts to N cells.
- **Checked (MI3)** for N = 4 and 24, all modes, to 12 places.

**4.2 The same holds for the many-cell field [M].**
- *Statement.* The field's chain is a chain on configurations, with 2^N of them. It commutes with turning the ring by one cell, so its eigenvectors can be chosen as eigenvectors of that turn too. Every mode of the field therefore carries a compass harmonic k. This is Bloch's theorem on the ring.
- **Checked (MI11)** on six cells, 64 states, to rounding: the chain is unchanged by the turn.

**4.3 The coherence bound, and what it changes [M].**
- **The bound.**
  - For a continuous-time jump process on a ring of N states, the slowest rotating mode turns at most cot(π/N)·tanh(𝒜/2N) radians per e-fold of decay, where 𝒜 is the loop's driving.
  - It is exact for uniform rings, as checked in MI4.
  - Barato and Seifert (2017) conjecture it for all networks, "based on strong numerical evidence".
- **Four parts.** At most 1 radian per e-fold. A full turn keeps at most e^{−2π} = 0.002 of the lean.
- **24 fixed cells.** At most 7.6 radians per e-fold. A full turn keeps up to 0.437 of the lean.
- **It holds only in continuous time.** In discrete moments it does not bind, even when every transition is reversible.
  - A four-part chain that steps forward with probability p and back with q = 1 − p turns a quarter per moment and decays by p − q = tanh(𝒜/8) per moment.
  - At p = 0.95 that is 14.9 radians per e-fold, against a continuous-time ceiling of 0.90 for the same driving (MI4b).
  - One certain step per moment (β = ∞) is the extreme case, with |λ₁| = 1 and no decay at all (MI4).
  - The field law updates once per moment, so the bound constrains it only if moments sample a continuous clock. Even then, its 2^N configurations put 2^N in place of N, which says nothing.
- **What this changes.**
  - Version 8 concluded that "a movement that goes recognisably round its loop cannot be the probability of facts flowing between four cells", hence two layers.
  - That conclusion needs moments to sample a continuous clock, which is how version 8 read them (P5, ds = (k₀ + k₁·activation) dt). On that reading, four parts are limited to 1 radian per e-fold, and 24 fixed cells to 7.6.
  - If moments are a discrete index, the bound says nothing, and even four parts can carry a coherent turn.
  - So whether the probability of facts can carry the loop turns on the blank in "moments (of ____)", which is his. Either way it is no longer a necessity. A record can show whether its turn needs more memory than a four-part chain holds (E2 and E4, §7).

**4.4 The phase of the lean's correlation is the rotation [M].**
- *Definitions.* Let ℓ(s) = Σ_{active j} e^{2πij/N} be the lean of the activity at moment s, and C(τ) = E[conj ℓ(s)·ℓ(s+τ)] its correlation over τ moments.
- *Statement.* For a single walker on the ring chain, ℓ is the k = 1 eigenvector, so C(τ) = λ₁^τ exactly. So:
  - arg C(τ)/τ is the rotation per moment;
  - −ln|C(τ)|/τ is the decay per moment;
  - their ratio is the coherence of §4.3, read directly from a record.
- For the many-cell field, ℓ lies in the k = 1 sector of §4.2. At long lags its phase per moment tends to that of the slowest k = 1 mode. That is the asymptotic (Koopman) phase of a noisy oscillator, which version 8 used (Thomas and Lindner 2014).
- **Checked:**
  - MI12: symmetric six-cell chain, Im C(1) = 0 to 12 places; chiral, arg C(1) = −0.063 cells per update step, in loop order.
  - MI17, on the noisy field law itself (β = 6, no trigger, 20 runs of 400 moments). The thresholds were declared in the test before it ran:

    | Coupling | Firings | arg C(1), cells per moment | Declared threshold |
    |---|---|---|---|
    | χ = 0.5 | 5,781 | −1.040, in loop order at the speed limit | within half a cell of −1 |
    | χ = 0 | 3,467 | −0.036 | within a quarter cell of 0 |

  The spontaneous waves turn the loop in the right direction at one cell per moment. The undirected field does not turn; its −0.036 is sampling noise, since Proposition 2 makes the mean exactly 0.

**4.5 Clusters are the slow eigenvectors [M].**
- In a reversible chain with two wells, outer and inner, the second eigenvector changes sign exactly twice, at the barriers near output and input. Its sign pattern is the two metastable sets. This is the idea of PCCA+ (Deuflhard and Weber 2005), which version 8 used for its agentic cells.
- **Checked (MI5).** The sign changes are within one cell of 90° and 270°.

## 5. Motion at finite speed: Brownian motion, heading, and the phase walk's classical shadow

**5.1 Theorem M4 [M] (nearest-neighbour noise keeps the cone; Brownian motion is its limit).**
- *Statement.* If each moment moves at most one cell, the support grows by at most one cell per moment. The variance grows linearly: 0.5 per moment when each side has probability 0.25.
- So Brownian motion is the scaling limit at x ~ √s, far inside the cone's edge x = s. It appears there, and is never the law.
- **Checked (MI6)** over 200 moments, exactly.

**5.2 Theorem M5 [M] (continuous-time noise leaks out of every cone).**
- *Statement.* For any irreducible continuous-time chain, e^{tL} > 0 everywhere for every t > 0.
- *Proof.* Uniformization writes e^{tL} = Σ_m e^{−qt}(qt)^m R^m/m!, and some power of the one-jump kernel R reaches each state. ∎
- The Brownian heat kernel is likewise positive everywhere at once.
- **Checked (MI7).** After half an expected jump, every cell of a 24-ring holds mass, including the far side, and 4.4% lies beyond one cell. The kernel matches the exact Skellam law to 14 places.
- Version 8's D3 found that the Fokker–Planck form leaks 61% after one relaxation time.
- **The relativistic literature reaches the same place.** A Markov process that respects a light cone must carry velocity in its state (Dudley 1966; reviewed by Dunkel and Hänggi 2009).

**5.3 Theorem M6 [M] (the persistent walk: direction as part of the state).** This is Goldstein (1951) and Kac (1974).
- *The walk.* A walker carries a heading h = ±1. Each moment the heading flips (probability r₊ from +, r₋ from −), and then the walker moves one cell along it.
  1. **The cone is strict:** |x| ≤ s.
  2. **Spread.** With equal flips r and ρ = 1 − 2r, the variance is Var(s) = s(1+ρ)/(1−ρ) − 2ρ(1−ρ^s)/(1−ρ)², exactly. That is ballistic at first and then diffusive, with Var/s → (1 − r)/r.
  3. **Drift.** With unequal flips there is a drift of (r₋ − r₊)/(r₊ + r₋) cells per moment, exactly. That is a direction of travel round the ring.
  4. **Continuum limit.** It is the telegraph equation, which keeps a strict cone.
- *Proof.* The headings form a two-state chain with correlation ρ^m at lag m. Sum the covariances. The drift is the stationary heading's mean. ∎
- **Checked (MI8)** to 8 places for every moment up to 400. Var(5)/25 > 0.8, and Var(400)/400 is within 0.6 of 19.

**5.4 Position alone is not Markov [M, N].**
- *Statement.* P(next step continues | last step) = 1 − r, but P(next step continues | step before reversed) = r. So the sequence of positions needs its heading. Direction is a state variable, not a derived quantity.
- **Checked (MI9),** with the Anderson–Goodman (1957) test of first-order against second-order dependence on a sampled path round 24 cells:

  | Path | G² | Degrees of freedom | 99.9% point |
  |---|---|---|---|
  | Persistent walk | 2,090 | 24 | 51.3 |
  | Memoryless chain with the same steps | 17.4 | 24 | 51.3 |

**5.5 Family P read every moment is the persistent walk [M].**
- *Statement.* Take the Dirac walk's coin (cos θ₀ on the diagonal, −i sin θ₀ off it). If its heading is read each moment, the cross terms vanish and the walk becomes exactly the persistent walk with r = sin²θ₀.
- Gaveau, Jacobson, Kac and Schulman (1984) connect the Dirac equation to Kac's telegraph process in the same way.
- **Checked (MI10)** at θ₀ = 0.2, to 12 places over 400 moments:
  - kept coherent, Var/s² stays above 0.5 at 100, 200 and 400 moments: ballistic at every scale;
  - read every moment, it falls below 0.1 by 400: diffusive.
- [R] So the two families of the wave pass are one classical motion, with or without interference. That puts W3's open question about phase onto one dial.
  - Spread alone does not turn that dial: deterministic threshold fronts are ballistic too.
  - What separates them are W3's interference tests.

## 6. The machinery in one picture [R]

| Piece | In the law | In a record |
|---|---|---|
| Markov chain | The noisy field, over moments | The estimated transition matrix between coded cells or quadrants |
| Gradient part | Symmetric coupling: an energy, attractors, settling | The reversible part S of the estimated chain |
| Circulating part | Chiral coupling: direction | The current J; the phase of C(τ) |
| Eigenvectors | Compass harmonics; slow modes as clusters | The eigenvalues and slow eigenvectors of the estimated chain |
| Brownian motion | Large-scale limit only; noise steps one cell or carries a heading | Spread exponent; Markov order |
| Determinism | β → ∞; the order deterministic throughout (P-Det) | β, to be estimated |

## 7. What a coded record can be read for

All six need a record coded by cell or quadrant per moment. Estimating them on real data is scoring. That goes through the ml-pipeline gates with Billy's word at each gate, and needs his go-ahead on downloads (BG-2). The code for each is in `py/motion.py`.

| # | Estimator | What it reads | What would count against the law | Note |
|---|---|---|---|---|
| E1 | Net current round the compass (`net_ring_current`), and the A part of the estimated chain (`hodge_split`) | Direction | Current against loop order | Version 8 sized it: about 4/(2f − 1)² adjacent steps, 16 at a forward share of 0.75 |
| E2 | Lean correlation C(τ) (`lean_correlation_series`) | Phase: rotation per moment; with its decay, the coherence | Phase running the wrong way, or none | For coherence, compare the record's retention of the lean through one full turn with what the first-order chain fitted to the same coding implies. More retention than that chain allows means the turn needs memory the four-part state does not hold. The Barato–Seifert ceiling applies only if moments sample a continuous clock (§4.3). The coding must be finer than a half turn per moment, or the direction cannot be read. |
| E3 | Entropy production; detailed-balance violation | Irreversibility | A time-reversible record would count against both excitability and the loop | It cannot show direction (§3.3) |
| E4 | Markov order, G² (`markov_order_G2`) | Whether motion carries a heading | — | It separates heading-carried motion (§5.4) from memoryless steps |
| E5 | Spread of activity after a trigger, against moments | Ballistic or diffusive | Purely diffusive spread would count against fronts | Spread alone cannot separate phase from threshold fronts (§5.5) |
| E6 | Slow eigenvectors of the estimated chain over cells | Clusters and their membership | — | PCCA+ (§4.5) |

## 8. Checks, and what I got wrong while checking

| Test | What it checks | Result |
|---|---|---|
| MI1, MI2 | Split of any chain; relative entropy | 12 places; no rise in 200 moments |
| MI3, MI11 | Compass harmonics as eigenvectors; turning symmetry of the field's chain | 12 places; unchanged by the turn |
| MI4, MI4b | Coherence bound for 4 and 24; deterministic step exempt; discrete moments not bound | Exact for uniform rings; 14.9 radians per e-fold in discrete moments |
| MI5 | Clusters from the slow eigenvector | Two sign changes, near 90° and 270° |
| MI6 to MI10 | Finite speed; leakage; persistent walk; Markov order; Family P read every moment | As in §5 |
| MI12, MI12b, MI13 | The coupling's split, one at a time and all at once; excitability | As in §§2–3 |
| MI14 to MI17 | Zero-noise limit, the bound, ignition, direction read from a noisy record | As in §§2, 4.4 |

**What I got wrong while checking:**
1. My first version of the zero-noise check asserted σ(100) > 1 − 10⁻⁴⁰. That fails in floating point, because σ(100) rounds to exactly 1, so it proved nothing. It is replaced by Proposition 1's proved bound and an exact comparison of histories.
2. I expected 8% of the mass beyond one cell in MI7. It is 4.4%, because two jumps can cancel. The test now checks the kernel against the exact Skellam law instead of my guess.
3. MI11 first compared floating-point sums with exact equality. The sums agree to 14 places, and the difference is only the order of summation.
4. **A substantive error.** I first wrote that the coherence bound rules out four parts carrying the loop, with a test on records built on that. The bound holds only in continuous time; in discrete moments a four-part chain exceeds it by far (MI4b). Corrected at 11:55, as at the top of this note.

## 9. What this does not settle

- **The parameters.**
  - The noise β, the coupling and the clock are set by hand.
  - Only the pipeline can estimate them.
- **Whether facts keep a probability layer of their own** beside the activation field. Version 8 had one (§4 there). §4.3 shows the four-part reason for it is gone, but not whether it is needed for another reason.
- **The name of the moment index, "(of ____)".**
  - It is his blank.
  - Version 8's P5 read moments as operational time driven by activation, from his ruling of 11-08. I do not fill the blank.
- **The general coherence bound.** It is a conjecture (Barato and Seifert 2017), exact only for uniform rings. It applies only if moments sample a continuous clock, so its force on the model turns on his blank.
- **That χ > 0 gives flow in loop order in the full law.** This is checked in the cases above (MI12, MI12b, MI13, MI17), not proved in general. The converse, no direction without χ, is proved (Proposition 2).
- **The data tests.** They still need:
  - the inner quadrant coded;
  - new episodes;
  - his go-ahead on downloads (BG-2).

## 10. Sources

All 26 below were matched exactly against OpenAlex on 2026-11-09. The Barato–Seifert quote was read from the arXiv abstract (1701.05848).

**Markov chains, reversibility and entropy production**
- Kolmogoroff 1936, *Math. Ann.* 112:155.
- Anderson & Goodman 1957, *Ann. Math. Stat.* 28:89.
- Schnakenberg 1976, *Rev. Mod. Phys.* 48:571.
- Battle et al. 2016, *Science* 352:604.
- Martínez, Bisker, Horowitz & Parrondo 2019, *Nat. Commun.* 10:3542.
- Lynn, Cornblath, Papadopoulos, Bertolero & Bassett 2021, *PNAS* 118.
- Da Costa, Friston, Heins & Pavliotis 2021, *Proc. R. Soc. A* 477:20210518.

**Coherence, phase and clusters**
- Barato & Seifert 2017, *Phys. Rev. E* 95:062409.
- Thomas & Lindner 2014, *Phys. Rev. Lett.* 113:254101.
- Deuflhard & Weber 2005, *Linear Algebra Appl.* 398:161.

**Networks: energy, asymmetry and excitable media**
- Glauber 1963, *J. Math. Phys.* 4:294.
- Little 1974, *Math. Biosci.* 19:101.
- Peretto 1984, *Biol. Cybern.* 50:51.
- Hopfield 1982, *PNAS* 79:2554.
- Hopfield 1984, *PNAS* 81:3088.
- Cohen & Grossberg 1983, *IEEE Trans. SMC* 13:815.
- Sompolinsky & Kanter 1986, *Phys. Rev. Lett.* 57:2861.
- Kleinfeld 1986, *PNAS* 83:9469.
- Wilson & Cowan 1972, *Biophys. J.* 12:1.
- Greenberg & Hastings 1978, *SIAM J. Appl. Math.* 34:515.
- Fruchart, Hanai, Littlewood & Vitelli 2021, *Nature* 592:363.

**Finite speed, Brownian motion and the telegraph process**
- Goldstein 1951, *Q. J. Mech. Appl. Math.* 4:129.
- Kac 1974, *Rocky Mountain J. Math.* 4:497.
- Gaveau, Jacobson, Kac & Schulman 1984, *Phys. Rev. Lett.* 53:419.
- Dudley 1966, *Ark. Mat.* 6:241.
- Dunkel & Hänggi 2009, *Phys. Rep.* 471:1.

## 11. Files

- **This note**, `MOTION-INTEGRATION.md`.
- **`py/motion.py`**: the chain, its split and its eigen-structure, the finite-speed walks, and the estimators.
- **`py/field_law_stochastic.py`**: the noisy field law. `field_law.py`, which produced the frozen run, is unchanged.
- **`py/test_motion_integration.py`**: MI1 to MI17, MI4b and MI12b, 19 tests.

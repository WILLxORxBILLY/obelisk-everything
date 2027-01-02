# D2: spectral cells, cycles and phase in a Markov dynamics on the cone

Agent-written 2026-11-08, strand D2 of research pass 5 (brief: `BRIEF.md` in this folder). Model read: `THE-SPACE.md` version 8 and `PROOF-HORIZONTAL-PLANE.md`. Nothing in this report is fitted to data. Every number comes from a small simulation of a law I wrote down, with the parameters stated in §3.4.

Tags, as in THE-SPACE: **[M]** a standard theorem or something checked here; **[I]** interpretation; **[P]** proposal, not ruled.

---

## 1. Answer

1. Put the space on a grid of cells (depth level × ring of lean × compass sector, all inside the cone) and let probability hop between neighbouring cells. Hops have two parts: a downhill pull toward reference states, and a steady push around the loop in the order E → S → I → O. The result is a non-reversible Markov chain.
2. **Agentic cells** are its metastable sets. These are groups of states that probability leaves slowly and settles inside quickly. They show up as a gap in the spectrum: a few eigenvalues close to 1, then a clear drop. PCCA+ turns the eigenvectors for those eigenvalues into soft memberships. Each cell's reference state is its attractor: the bottom of its well, which is also a PCCA+ vertex. This matches Obelisk's definition ("returns to it when disturbed") exactly. The return is the fast relaxation inside a cell; the cell's identity is the slow escape from it.
3. **The movement's cycle** is the net flow of probability around the compass. It can exist only if detailed balance is broken, which means a strictly positive entropy production. Its signature is a complex pair of eigenvalues λ = |λ|e^{±iω}:
   - ω is how far the cycle turns per step (phase velocity), so the period is 2π/ω steps;
   - −1/ln|λ| is how long the cycle's coherence lasts.
4. **Phase** is the argument of the complex right eigenvector, the Koopman eigenfunction φ. Each state x gets arg φ(x), its place in the cycle, and on average that place advances by exactly ω per step. In the toy run the four cells' reference states get phases exactly 90° apart in loop order.
5. **A cell's "wave amplitude"**: the density is a sum of modes, p_t = Σ_k a_k λ_k^t ψ_k. Cell J holds a complex amplitude W_{J,k} = a_k⟨ψ_k, χ_J⟩ for each mode. Its modulus says how strongly the cell takes part in the mode; its argument is the cell's place in the cycle. These are coefficients of a real probability cloud, not quantum amplitudes.
6. **The main new result is a trade-off between cells and cycle** (§3.3). A cycle that passes through N cells can stay coherent for at most cot(π/N) radians per e-fold of decay. With four cells, one per pole, that is at most about 0.16 cycles before the phase is forgotten. So "four agentic cells" and "a movement that goes round its loop many times" cannot both hold. Recurring cycles need either more cells around the loop or a continuous ring attractor with no cells along it.
7. The law also predicts that **"stays put" wins at short lags**, which is what was found on the Black Lives Matter record. In a metastable chain, the chance of staying in a cell over one observation interval is close to 1 whenever the interval is short compared with the cell's exit time. That earlier result is therefore consistent with this law, not evidence against it.

---

## 2. Established results that bear on it

### 2.1 Metastability and spectral clustering

- **[M] Reversible chains: low eigenvalues are exit rates from metastable sets.**
  - Bovier, Eckhoff, Gayrard and Klein (2001, 2002) showed this for reversible Markov chains with metastable sets. The k slowest non-trivial eigenvalues of the generator are, to leading order, the inverse mean exit times from k metastable sets. Those exit times are set by capacities, and the eigenvectors are nearly constant on each set.
  - Schütte, Fischer, Huisinga and Deuflhard (1999) made this the basis of "conformation dynamics": the almost-invariant sets of the transfer operator are the conformations.
  - Sources: memory; existence verified.
- **[M] PCCA+.**
  - Deuflhard and Weber (2005) and Röblitz and Weber (2013): take the matrix X of the n_c dominant eigenvectors (n × n_c, first column constant). Memberships are then χ = XA, where A is an n_c × n_c matrix chosen so that every χ is non-negative, each row sums to 1, and the memberships are as crisp as possible.
  - The starting guess for A comes from an "inner simplex" step: pick the n_c states farthest apart in eigenvector space as vertices. This is what I implemented. I did not implement the optimisation step.
  - The size of the spectral gap controls how well-defined the clusters are.
  - Sources: memory; existence verified.
- **[M] Markov state models in practice.**
  - Prinz et al. (2011): validate a model by checking that implied timescales t_k = −τ/ln|λ_k(τ)| do not change with the lag τ, and by the Chapman–Kolmogorov test.
  - Noé and Nüske (2013): a variational principle for the slow eigenfunctions.
  - Sources: memory; existence verified.
- **[M] Transfer and Koopman operators.**
  - Koopman (1931) and Mezić (2005): the Koopman operator acts on observables. An eigenfunction satisfies E[φ(X_{t+1}) | X_t = x] = λφ(x). For a Markov chain it is a right eigenvector of P, and the left eigenvectors are density modes.
  - Klus et al. (2018) set out the duality of Perron–Frobenius and Koopman operators and the data-driven estimators: EDMD, TICA, VAMP.
  - Mauroy and Mezić (2012): isochrons (sets of equal phase) are the level sets of the argument of the Koopman eigenfunction whose eigenvalue is iω.
  - Sources: memory; existence verified.
- **[M] Phase for noisy oscillators.**
  - Thomas and Lindner (2014) defined the asymptotic phase of a stochastic oscillator as the argument of the slowest-decaying complex eigenfunction of the backward Kolmogorov operator. This is exactly proposal (3), and it is established.
  - Pérez-Cervera, Lindner and Thomas (2021) added isostables: the modulus of the eigenfunction measures how far the state is from the cycle.
  - Sources: memory; existence verified.
- **[M] Non-reversible chains: cycles and Schur vectors.**
  - Without detailed balance, P is not similar to a symmetric matrix, so its eigenvalues can be complex. Cyclic structure lives in their imaginary parts.
  - Conrad, Weber and Schütte (2016), "Finding dominant structures of nonreversible Markov processes", and Fackeldey, Sikorski and Weber (2018), "Spectral clustering for non-reversible Markov chains", replace eigenvectors with a real Schur basis. That basis spans the same invariant subspace as the pair (Re φ, Im φ), which lets PCCA+ (as "GenPCCA") also find cycles and coherent sets.
  - Djurdjevac Conrad, Banisch and Schütte (2015) decompose directed networks into cycles.
  - Froyland (2013) defines coherent sets for time-dependent flows.
  - Sources: memory; all existence-verified. I did not read their method sections, so the description of GenPCCA is from memory.
- **[M] Cycles need driving.**
  - Schnakenberg (1976): a stationary Markov process is reversible if and only if every cycle affinity A_C = ln Π(forward rates)/Π(backward rates) is zero. The entropy production rate is ½Σ_{ij}(π_iQ_ij − π_jQ_ji) ln(π_iQ_ij/π_jQ_ji), which is zero if and only if the process is reversible.
  - Source: memory; existence verified.
- **[M] Coherence bound.**
  - Barato and Seifert (2017) conjectured, with strong numerical support, that the number of coherent oscillations of a Markov network is bounded by its number of states N and its driving affinity A: |Im μ|/|Re μ| ≤ cot(π/N)·tanh(A/2N).
  - For a uniform N-state ring with forward rate a and backward rate b, the slowest mode is exactly μ = −(a+b)(1−cos 2π/N) ± i(a−b) sin 2π/N. Its ratio is tanh(A/2N)·cot(π/N), with A = N ln(a/b). I derived this here, so the bound is attained by the ring.
  - Source: memory; existence verified.

### 2.2 Attractor networks

- **[M] Hopfield (1982, 1984).**
  - With symmetric weights, the energy E = −½Σ w_ij s_i s_j (or its graded-response version) decreases along the dynamics, so the only attractors are fixed points: the stored patterns.
  - Glauber (stochastic) dynamics on a symmetric Hopfield net satisfies detailed balance with respect to e^{−βE}. It is therefore a reversible chain with a real spectrum: cells without a cycle.
  - Source: memory; existence verified.
- **[M] Asymmetric weights give sequences and cycles.**
  - Sompolinsky and Kanter (1986) and Kleinfeld (1986): a delayed asymmetric term Σ_μ ξ^{μ+1}ξ^μ makes the network step from pattern μ to μ+1, giving cyclic sequences of attractors.
  - In Markov terms this is broken detailed balance with circulation through the metastable patterns. It is the same structure as the toy in §3.
  - Source: memory; existence verified.
- **[M] Continuous attractors and neural fields.**
  - Amari (1977): lateral-inhibition fields have localised bumps and travelling fronts and waves. Their speed is set by connection range and time constant, so they have a finite propagation speed.
  - Ben-Yishai, Bar-Or and Sompolinsky (1995): ring attractors, with a continuum of equivalent states on a circle.
  - Wilson and Cowan (1972): coupled excitatory and inhibitory populations have limit cycles.
  - The ring attractor is the "no cells along the loop" limit of §3.3.
  - Source: memory; existence verified.
- **[M] Modern Hopfield networks.**
  - Krotov and Hopfield (2016): dense associative memory, with capacity growing as N^{n−1} for polynomial energies.
  - Ramsauer et al. (2021, ICLR): the energy E = −β^{−1} log Σ_i exp(βx_iᵀξ) + ½ξᵀξ, with update ξ ← X softmax(βXᵀξ). That update is transformer attention.
  - Ramsauer et al. show that when several stored patterns are similar to each other and well separated from the rest, a metastable state forms near them. Iterations started near that group, including at any one of its patterns, converge to that metastable state.
  - That is almost word for word Obelisk's agent: a cluster of content with one attractor that it returns to.
  - Sources: Ramsauer, section-level (the passage was read via Lune). Krotov–Hopfield 2016 is from memory: the Crossref check failed because NeurIPS papers have no DOI, but three papers retrieved via Lune cite it as described.

### 2.3 Consensus and opinion dynamics as linear operators

- **[M] DeGroot (1974).**
  - x(t+1) = W x(t) with W row-stochastic. If W is primitive, x(t) → (πᵀx(0))·1, where π is W's left Perron eigenvector: each agent's influence weight.
  - Convergence is geometric at rate |λ₂|. A spectral gap here means fast consensus, not cells. DeGroot has one attractor and no reference state.
  - Source: memory; existence verified.
- **[M] Friedkin–Johnsen (1990; 1999 from memory, not verified).**
  - x(t+1) = ΛW x(t) + (I−Λ)x(0). Λ is diagonal susceptibility; I−Λ is stubbornness, the anchoring to each agent's initial opinion (its "prejudice").
  - The equilibrium is x* = (I−ΛW)^{−1}(I−Λ)x(0). After a disturbance, x returns to x*.
  - The anchor is literally a reference state with a restoring force.
  - Proskurnikov and Tempo (2017) review DeGroot and FJ.
  - Sources: 1990 and the tutorial verified; 1999 memory only (Crossref could not match it).
- **[M] Kuramoto (1975); Sakaguchi and Kuramoto (1986).**
  - dθ_i/dt = ω_i + (K/N)Σ_j sin(θ_j − θ_i − α). The order parameter r e^{iψ} = N^{−1}Σ_j e^{iθ_j} gives the amount of synchrony (r) and the collective phase (ψ).
  - A phase lag α ≠ 0 shifts the collective frequency.
  - Strogatz (2000) reviews it.
  - This is where phase as "position in a cycle" comes from. Kuramoto oscillators have no reference state, so they supply phase but not cells.
  - Source: memory; existence verified.
- **[M] Hegselmann–Krause (2002, JASSS; memory, not verifiable via Crossref).**
  - Each agent averages only over agents within confidence radius ε. Opinions freeze into clusters separated by more than ε.
  - The finite radius limits how far one interaction can move an opinion: a per-step speed limit. Clusters here are absorbing end states, not metastable cells.

### 2.4 Which of these is an agentic cell (Obelisk)

| Candidate | Cluster of content? | Reference state as attractor? | Returns when disturbed? | Can carry a cycle? |
|---|---|---|---|---|
| Metastable set / PCCA+ of a chain | yes (a set of states) | yes (well bottom or vertex) | yes (fast intra-cell relaxation) | yes, if non-reversible |
| Hopfield attractor (symmetric) | yes (basin) | yes (stored pattern) | yes | no (energy = Lyapunov) |
| Asymmetric Hopfield sequence | yes | yes, while it lasts | yes, then moves on | yes (μ → μ+1) |
| Modern Hopfield metastable state | yes: similar patterns pooled | yes | yes | not by itself |
| Friedkin–Johnsen agent | one agent, not a cluster | yes (its anchor x(0)) | yes | no (linear, contracting) |
| DeGroot / HK cluster | yes (HK) | no or absorbing | no restoring | no |
| Kuramoto oscillator | no | no | phase only | yes (phase) |

**[I]** The match is a metastable set of a non-reversible Markov operator. That is the asymmetric-Hopfield picture written as a probability flow. Friedkin–Johnsen supplies the restoring force toward a reference, and Kuramoto and Thomas–Lindner supply the meaning of phase.

---

## 3. The law proposed, and what it does

### 3.1 The law [P]

**States.** The cells of a grid inside A's cone:
- level j = 0..L, at depth D_j = 2j/L, so y = 1 − D;
- ring r = 0..j, with drawn lean ρ = r/L ≤ cD_j for c = ½, so the cone constraint holds by construction;
- sector k = 0..N_θ−1, at θ_k = 2πk/N_θ.

Only states inside the cone exist, so no probability can ever sit outside. That is THE-SPACE Theorem 2.2 imposed on the dynamics. A is state (0, 0, 0).

**Generator** Q = Q_grad + Q_circ on nearest-neighbour moves only. The moves are one ring in or out, one sector round, or one level up or down where the cone allows.

- Q_grad(x→x′) = κ_m exp(−[U(x′) − U(x)]/2). This is reversible with respect to e^{−U}: a downhill pull, the discrete Fokker–Planck drift −∇U with diffusion. κ_m depends only on the kind of move.
  - U(x) = α ρ² + u_y (y − y₀)² − β Σ_cells exp(−|lean(x) − w_J|²/2s²).
  - The first term pulls toward A's balance, the second sets a preferred depth, and the third gives one well per agentic cell J with reference lean w_J.
- Q_circ(x → next sector in loop order) += γ·r. This term breaks detailed balance and supplies the circulation.
  - Loop order is E(0°) → S(270°) → I(180°) → O(90°), so the push is toward decreasing θ.
  - It grows with lean, and is zero at the balance.
- Discrete time: P = I + Δt·Q, with Δt = 0.9 / (largest exit rate).

**The continuum form** on the cone, for comparison:

  ∂_t p = ∇·(𝔇∇p + p∇U) − ∂_θ(p Ω(ρ)), with Ω(ρ) < 0 (loop direction).

The circulation term preserves e^{−U} only when U is rotationally symmetric. With wells it does not, but the half-turn symmetry still holds; see below.

**What each term means in the model [I].**
- U's wells are the cells' reference states (Obelisk's attractors).
- αρ² is A as the balance the loop keeps.
- γ is the loop's driving: the system's exchange with outside, E → S → I → O, made into a probability current.
- The cycle affinity per loop is A_C = Σ ln(forward/backward), and the entropy production is its cost.

**Symmetry gives A's balance [M].** Suppose U is invariant under the half-turn θ → θ + π (true for wells at all four poles) and γ does not depend on θ. Then P commutes with the half-turn, so the unique stationary density π does too, and the mean lean Σ π(x)·lean(x) = 0.
- The stationary state is centred on A's balance. This is Theorem 3 of PROOF-HORIZONTAL-PLANE carried over to the dynamics.
- Checked: the mean lean is within 10^{−15} of zero in every run.
- Caveat for the coordinator's hypothesis: "the stationary state is A's balance" holds for its centre of mass only. The stationary mass at A itself is 0.003 in the well runs. The probability cloud surrounds A; it does not sit on A.

**Finite speed [M], with a caveat.**
- In discrete time with nearest-neighbour moves, probability starting at A reaches at most one cell further per step. Checked: after 1, 2, 3 and 4 steps the support reaches depth level 1, 2, 3, 3 and ring 0, 1, 1, 2.
- In continuous time (the generator, or Fokker–Planck) support becomes the whole grid immediately, with exponentially small tails. Diffusion is parabolic and has no strict speed limit.
- So the light-cone speed is strict only for a discrete-time chain with bounded jumps, or a hyperbolic (telegraph) equation. This is the same objection the survey raised against the free Schrödinger wave.
- Note that THE-SPACE's Reach constrains where facts can be relative to A (depth versus lean). A per-step speed limit on how fast a fact moves in time is a separate, additional assumption.

### 3.2 Cells, cycle, phase and amplitude in the toy (four wells at the poles)

Parameters (all stated, none fitted):

| Parameter | Value |
|---|---|
| L | 3 |
| N_θ | 8 |
| number of states | 52 |
| wells | 4, at ring 2 (ρ = 2/3), sectors 0, 2, 4, 6 (E, O, I, S) |
| β | 6 |
| s | 0.25 |
| α | 0 |
| u_y, y₀ | 0.3, −1/3 |
| κ (vertical moves) | 5 |
| κ (other moves) | 1 |
| move from centre to a ring-1 sector | rate ÷ 8 |
| Δt | ≈ 0.04 |
| γ | swept |

Eigenvalues were computed with my own Hessenberg + shifted complex QR solver; eigenvectors by inverse iteration.

**Spectrum.** Implied timescales t = −1/ln|λ| are in steps.

| γ | λ₂ | λ₃ | λ₄ | λ₅ (after the slow block) | Entropy production | Cycle quality ω/(−ln|λ|) |
|---|---|---|---|---|---|---|
| 0 (reversible) | 0.99508 (t=203) | 0.99508 (t=203) | 0.99098 (t=110) | 0.96069 (t=25), then 0.902 (t=9.7) | 0 | none: all real |
| 0.3 | 0.98526 ± 0.01034i (t=67.6, arg ±0.601°) | (pair) | 0.97037 (t=33.3) | 0.96115 (t=25.2), then 0.904 (t=9.9) | 0.56 | 0.71 rad per e-fold |
| 1.0 | 0.96470 ± 0.03458i (t=28.3, arg ±2.05°) | (pair) | 0.96237 (t=26.1) | 0.920 (t=12.0) | 2.96 | 1.02 |
| 3.0 | 0.96604 (real, t=28.9) | 0.91813 ± 0.09488i (t=12.5, arg ±5.9°) | | 0.919 | 12.2 | 1.29 |

- **Spectral gap.**
  - At γ = 0 the three slow non-trivial modes (t = 203, 203, 110) are separated from the fast ones by a factor of 4.4 to 8 in timescale, so four cells are well defined.
  - One intermediate mode sits at t ≈ 25 in every run. I did not identify it. It is most likely exchange between the vertical axis and the wells.
  - As γ grows, the gap closes: drive competes with metastability.
- **Cells, γ = 0.3.** PCCA+ (inner simplex) on the basis {1, Re φ, Im φ, φ₄}:
  - It found four cells. Their vertices and reference states are exactly the four well bottoms (level 2, ring 2, sectors E, S, I, O).
  - Each cell holds stationary mass 0.245 to 0.265. The π-weighted mean membership is 0.905 to 0.957, and the most negative membership is −0.008, so the cells are essentially crisp and nearly feasible.
  - At γ = 0 the result is the same: memberships 0.935 to 0.991.
  - At γ ≥ 1 the unoptimised inner-simplex step breaks down (a spurious cell on the axis, memberships down to −0.87). Either full PCCA+ optimisation or a Schur basis (GenPCCA) is needed there.
- **Cycle, γ = 0.3.**
  - λ = 0.98526 + 0.01034i.
  - Rotation per step 0.601°, so a period of 599 steps (20.2 time units).
  - Coherence e-folds in 67.6 steps, giving 0.11 cycles per e-fold.
  - The stationary current around ring 2 runs in loop order: +0.53 at γ = 0.3, +1.71 at γ = 1, exactly 0 at γ = 0.
- **Phase per state** (arg of the Koopman eigenfunction, γ = 0.3, level 2 ring 2):
  - k0 −90.0°, k7 −44.2°, k6 0.0°, k5 +45.8°, k4 +90.0°, k3 +135.8°, k2 ±180°, k1 −134.2°.
  - The reference states get E −90°, S 0°, I +90°, O 180°. Going round the loop in order E → S → I → O, phase rises by 90° per cell and about 45° per sector.
  - Expected phase advances by +0.601° per step, in the same direction.
  - Phase is undefined at A (|φ(A)| = 0). The balance is the phaseless point, the centre of the isochrons, as for any oscillator.
- **Return after disturbance, γ = 0.3.**
  - Start: all mass at (level 3, ring 3, sector 1): the floor, maximal lean, between E and O.
  - By t = 20 the most probable state is E's reference state (2, 2, 0), with p = 0.225, and it stays so until t ≈ 80. That is the return to the attractor.
  - Meanwhile the cells' occupations leak round the loop in order. E's falls from 0.553 to 0.361 by t = 80. S gains first (0 → 0.264) and I gains last (0 → 0.144).
  - Everything is uniform (0.25 each) by t = 400.
  - So there are two timescales: about 20 steps to return to the reference state, and about 70 or more steps to leave the cell.
- **Wave amplitude per cell, γ = 0.3, same start.**
  - The cycle mode's coefficient is a_c = −0.131 − 0.017i.
  - For each cell, 2a_c⟨ψ_c, χ_J⟩ has modulus 0.359 (equal for all four, by symmetry). Its arguments are E −39.6°, S −129.6°, I +140.4°, O +50.4°: 90° apart.
  - The occupation term 2Re(W_J λ^t) therefore peaks at t ≈ 66 (E), 216 (S), 366 (I), 516 (O), which is in loop order.
  - These numbers do not depend on how the eigenvectors are normalised (biorthonormal left/right pair).
  - Reconstructing p_80 from the four slow modes alone has L1 error 7×10^{−3}.

### 3.3 Prediction: the cells–cycle trade-off, and a continuous ring

In the ring regime there are no angular wells. U = 0.3(y+1/3)² + 18β(ρ − 2/3)² with β = 2 confines lean to ring 2, and otherwise the setup is as above. Results:

| Setup | Slowest complex pair | Quality (rad per e-fold) | Cycles per e-fold | Phase per sector |
|---|---|---|---|---|
| 8 sectors, γ = 0 | none; spectrum 0.982 (×2), 0.945, 0.939, … with no gap | | | |
| 8 sectors, γ = 1 | 0.96350 ± 0.03995i | 1.14 | 0.18 | 45° |
| 8 sectors, γ = 3 | 0.91889 ± 0.12354i | 1.77 | 0.28 | exactly −45.0° each |
| 16 sectors, γ = 8 (100 states) | 0.94704 ± 0.18344i | 5.31 | 0.85 | |

**[M]/[I] What this shows.**
- **Cells need slow hopping between cells compared with relaxation inside them.** That is what makes the spectral gap.
- **A coherent cycle needs the opposite:** drive that dominates, and many states along the loop. For an N-cell ring the quality is ≤ cot(π/N)·tanh(A/2N). For N = 4 that is ≤ 1 radian per e-fold, which is ≤ 0.16 cycles.
  - The toy is not a pure 4-state ring, so it slightly exceeds that figure (1.02 and 1.29) as states inside the cells take part.
- **Consequence for Black Lives Matter.** Suppose the movement has four agentic cells, one per pole, and the cycle runs through them. Then any single cycle is mostly forgotten within one pass.
  - Seeing the cycle recur coherently over several turns (for example a 2014 → 2016 → 2020 → … rhythm that keeps its timing) would require either more cells around the loop or a ring attractor.
  - A ring attractor is a continuous phase with no cells along the loop: cells, if any, would then lie in depth or in content, not in compass direction.
  - This is a testable fork; see §4.

### 3.4 Reproduction

- The script is `sim.py` in my session scratchpad: `/private/tmp/claude-501/-Users-wrm--claude-spares-spare-W8gIFK/f489dab1-33f4-4db4-b41c-c77a80e26479/scratchpad/d2/sim.py`. It is temporary and was not copied into the repository, because the brief limits me to this one file.
- Invocation: `python3 -I sim.py γ β α s N_θ [ring]`. The runs above are:
  - wells: `0 6 0 0.25`, `0.3 6 0 0.25`, `1 6 0 0.25`, `3 6 0 0.25`;
  - ring: `γ 2 0 0.25 8 ring` with γ = 0, 1, 3, and `8 2 0 0.25 16 ring`.
- The law in §3.1 together with the parameter table in §3.2 is enough to rebuild it. It uses only the standard library and needs no fitting.

---

## 4. How it would be tested on data

All of these come after the cloud-to-cell discretisation, and any estimation of P needs Billy's gate approvals. Tests 1 to 3 and 6 are counts and sign tests, not fits.

1. **Circulation (the cycle exists).**
   - Count transitions between adjacent compass cells, separating loop order (n₊) from reverse order (n₋).
   - Without circulation, n₊ − n₋ has mean 0 and standard deviation about √m, where m = n₊ + n₋.
   - With a true forward share f, 2σ detection needs m ≥ 4/(2f − 1)²:

     | Forward share f | Inter-cell moves m needed |
     |---|---|
     | 0.75 | 16 |
     | 0.65 | 44 |
     | 0.60 | 100 |
     | 0.55 | 400 |

   - The Black Lives Matter record has about 40 transitions, and "stays put" won, so most of them are stays. It can detect only a strong circulation, f ≳ 0.8.
2. **Detailed balance on triangles.** For each closed triple of cells, compare the ratio of clockwise to anticlockwise transition counts with 1. This gives Schnakenberg affinities with no model fitted. A non-zero affinity is required for a cycle.
3. **Metastability and cells.**
   - Dwell times in a candidate cell should be roughly exponential (memoryless exit).
   - The observed "stays put" rate per interval Δt should be about exp(−Δt/t_exit).
   - The law predicts "stays put" beats fitted rules whenever Δt ≪ t_exit.
   - With 9 moments over 12 years (Δt ≈ 1.5 years), that holds if cells last much longer than 1.5 years.
4. **Spectral gap and Markovianity (gated, because it needs estimation).**
   - Implied timescales should stay constant across at least 3 lags (Prinz et al. 2011), and a gap t_k/t_{k+1} ≳ 3 should appear after the number of cells.
   - MSM practice needs many transitions per cell pair at each lag. For 4 cells, roughly ≥ 10 inter-cell events per pair, so a few hundred events in all. That is an order of magnitude beyond the current record.
5. **Phase (gated).**
   - Estimate the slowest complex pair and check that arg φ orders the cells in loop order. With 4 cells, chance gives probability 2/4! = 1/12 for a cyclic order that holds in either direction.
   - Check that the phase velocity is the same in several separate passes. That needs at least 3 observed passes.
6. **Coherence fork (§3.3).** Count how many full turns keep their timing (the interval between successive peaks at the same pole). If there are 2 or more coherent turns with only 4 identified cells, the four-cell reading is wrong; use more cells or a ring.

---

## 5. What would make it wrong

- **No net circulation** once m is large enough (test 1), and zero triangle affinities. Then the chain is reversible, its spectrum is real, there is no cycle, and phase means nothing. Cells could survive, as a symmetric Hopfield picture.
- **No spectral gap.** Implied timescales are spread continuously, or depend on the lag, so there are no metastable cells. If circulation exists, the ring-attractor reading remains.
- **Chapman–Kolmogorov fails at every lag.** The process is not Markov on these cells. A hidden state (memory, or an outside driver) is needed, for example input from outside the local system that is not modelled as part of the loop.
- **Stationary mean lean ≠ 0** (half-turn asymmetry). Then A is not the balance of the dynamics, or the system is not a balanced loop, which contradicts premise P3 of the horizontal proof as a dynamical claim.
- **Jumps of more than one cell per interval** that persist at finer time resolution. Then the per-step speed limit fails.
- **Reference states that are not where a cell's density peaks, or disturbances that do not return.** Then cells are not attractors and Obelisk's definition does not apply.
- **A coherent multi-turn cycle with four cells** (contradicts the bound in §3.3).
- **A known limit of the toy:** the wells, γ and the sector count are chosen, not derived. The simulation shows the mechanism exists and is internally consistent. It does not show that this is the movement's law.

---

## 6. Sources

"Verified" means the reference was matched in Crossref by `check_references` on 2026-11-08. The content descriptions are from memory unless marked otherwise.

| Source | Used for | Status |
|---|---|---|
| Deuflhard & Weber 2005, Lin. Alg. Appl. 398:161 | PCCA+ | memory; verified |
| Röblitz & Weber 2013, Adv. Data Anal. Classif. 7:147 | PCCA+ memberships | memory; verified |
| Bovier, Eckhoff, Gayrard, Klein 2001, PTRF 119:99 | metastability | memory; verified |
| Bovier, Eckhoff, Gayrard, Klein 2002, CMP 228:219 | low-lying spectra = exit rates | memory; verified |
| Schütte, Fischer, Huisinga, Deuflhard 1999, J. Comput. Phys. 151:146 | conformation dynamics | memory; verified |
| Prinz et al. 2011, J. Chem. Phys. 134:174105 | MSM validation, implied timescales | memory; verified |
| Noé & Nüske 2013, MMS 11:635 | variational slow modes | memory; verified |
| Koopman 1931, PNAS 17:315 | Koopman operator | memory; verified |
| Mezić 2005, Nonlinear Dyn. 41:309 | Koopman spectral decomposition | memory; verified |
| Klus et al. 2018, J. Nonlinear Sci. 28:985 | transfer/Koopman estimation | memory; verified |
| Mauroy & Mezić 2012, Chaos 22:033112 | isochrons from eigenfunction phase | memory; verified |
| Thomas & Lindner 2014, PRL 113:254101 | stochastic asymptotic phase = arg of slowest complex eigenfunction | memory; verified |
| Pérez-Cervera, Lindner, Thomas 2021, PRL 127:254101 | stochastic isostables | memory; verified |
| Conrad, Weber, Schütte 2016, MMS 14:1319 | non-reversible dominant structures | memory; verified |
| Fackeldey, Sikorski, Weber 2018, Comput. Appl. Math. 37:6376 | GenPCCA / Schur | memory; verified |
| Djurdjevac Conrad, Banisch, Schütte 2015, J. Comput. Dyn. 2:1 | cycle decomposition | memory; verified |
| Froyland 2013, Physica D 250:1 | coherent sets | memory; verified |
| Schnakenberg 1976, Rev. Mod. Phys. 48:571 | cycle affinities, entropy production | memory; verified |
| Barato & Seifert 2017, PRE 95:062409 | coherence bound | memory; verified; ring formula derived here |
| Hopfield 1982, PNAS 79:2554; 1984, PNAS 81:3088 | energy, fixed points | memory; verified |
| Sompolinsky & Kanter 1986, PRL 57:2861 | asymmetric sequences | memory; verified |
| Kleinfeld 1986, PNAS 83:9469 | sequential states | memory; verified |
| Amari 1977, Biol. Cybern. 27:77 | neural fields, waves | memory; verified |
| Wilson & Cowan 1972, Biophys. J. 12:1 | E–I limit cycles | memory; verified |
| Ben-Yishai, Bar-Or, Sompolinsky 1995, PNAS 92:3844 | ring attractor | memory; verified |
| Krotov & Hopfield 2016, NeurIPS 29 | dense associative memory | memory; Crossref failed (no DOI), corroborated by three citing papers via Lune |
| Ramsauer et al. 2021, ICLR | modern Hopfield = attention; metastable states | section (Lune passage) |
| DeGroot 1974, JASA 69:118 | consensus, Perron vector | memory; verified |
| Friedkin & Johnsen 1990, J. Math. Sociol. 15:193 | anchoring / stubbornness | memory; verified |
| Friedkin & Johnsen 1999, Adv. Group Processes 16 | same | memory; NOT verified |
| Proskurnikov & Tempo 2017, Annu. Rev. Control 43:65 (erratum 2021) | DeGroot/FJ review | memory; verified |
| Hegselmann & Krause 2002, JASSS 5(3) | bounded confidence | memory; NOT verified (no DOI) |
| Kuramoto 1975, Lect. Notes Phys. 39:420 | phase synchronisation | memory; verified |
| Sakaguchi & Kuramoto 1986, Prog. Theor. Phys. 76:576 | phase lag | memory; verified |
| Strogatz 2000, Physica D 143:1 | Kuramoto review | memory; verified |

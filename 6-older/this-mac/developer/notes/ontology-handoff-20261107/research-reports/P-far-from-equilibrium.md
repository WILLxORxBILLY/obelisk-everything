# P. Far from equilibrium: stochastic thermodynamics applied to the collective

Agent-written 2026-11-08. Research only; nothing in `cone-model/` was edited. Billy's orders, 2026-11-08, verbatim: "let's also endeavor to apply schrodinger's "far from equillibrium" conjecture about systems here" and "Do an emergent mind and deep research pass on these". Sources marked "verified live" (checked today on arXiv, Emergent Mind or OpenAlex) or "from memory".

## Findings first

1. **Activation as dissipation fits a firing excitable cell, not a merely lit one.** Entropy production is zero for any process with detailed balance, however high its level. By the model's Theorem 4, a symmetric network resting in a lit attractor dissipates nothing. A cell going round its excursion (rest, rising, lit, tiring, rest) traces a cycle in the plane of activation a and recovery v, and a cycle is irreversible. So local dissipation measures how hard a cell is driven round, not how high it sits. It is a scalar, direction-free and agentless, matching Billy's 2026-11-01 "activation, which says nothing of the direction", but it is nonzero only because something runs in a direction.
2. **The closest precedent is the brain.** Lynn, Cornblath, Papadopoulos, Bertolero and Bassett (arXiv 2005.02526, PNAS 2021; verified live): the brain "nearly obeys detailed balance when at rest" and breaks it strongly in demanding tasks. In a dynamic Ising model this came from fine-scale asymmetric couplings, the model's directed part K.
3. **The quiet training years should look nearly reversible.** The pipeline's lead-lag peak is 0.15. With 157 weeks one correlation has standard error about 1/√157 ≈ 0.08, so 0.15 is about two standard errors; the difference between lags +k and −k is noisier still. A near-null on training weeks agrees with the brain-at-rest result and with "stays put".
4. **Non-stationarity is the trap.** Lacasa and Flanagan (arXiv 1510.01318, PRE 2015; verified live): non-stationary signals are irreversible by definition. An estimator run across the June 2020 step measures the step and the CCC phase change, not the loop. Use stationary stretches or detrended changes.
5. **No social precedent for this data.** I found no study measuring entropy production or irreversibility in protest or police-violence series (Emergent Mind, 12 queries; OpenAlex; Lune). Financial series have been tested; crowd physics does not report this kind of dissipation.
6. **Correction to IDEA-far-from-equilibrium.md.** PROOF-DYNAMICS Theorem 2 is Barato and Seifert's 2017 coherence bound for oscillations, a relative of the 2015 uncertainty relation, not its ring form.

## 1. Schrödinger and Prigogine

Schrödinger, *What is Life?* (1944), ch. 6 (from memory): an organism avoids decay to equilibrium by "feeding on negative entropy", and shows "order from order" from an aperiodic crystal. He later said free energy was the better term; the crystal anticipated DNA. Negentropy is accounting: it says what must be exported, not how order arises. Perutz (Nature 1987, from memory) judged the chapter added little to biology.

Prigogine (from memory: Glansdorff and Prigogine 1971; Nicolis and Prigogine 1977, *Self-Organization in Nonequilibrium Systems*). Near equilibrium, with linear flux-force laws and Onsager reciprocity, the steady state minimises entropy production (1947). Far from equilibrium that fails; the Glansdorff-Prigogine criterion only says the force-driven part of the production change is non-positive and defines no potential (disputed by Keizer and Fox, PNAS 1974, from memory). Past a critical drive the reference branch loses stability and bifurcates into ordered states. What held is the bifurcation analysis; no general variational principle for the far regime survived. For the model: no extremum principle to borrow, but the structure carries over: a control parameter (the strength of K), a reference branch (A), and a bifurcation past a threshold.

## 2. Markov networks

**Current times affinity.** Schnakenberg, Rev. Mod. Phys. 48, 571 (1976), DOI 10.1103/RevModPhys.48.571 (from memory). With stationary probabilities p_i and rates w_ij,

σ = ½ Σ_ij (p_i w_ij − p_j w_ji) ln[(p_i w_ij)/(p_j w_ji)] ≥ 0 = Σ_C J_C 𝒜_C,

over a cycle basis C, with affinity 𝒜_C = ln(Π forward rates / Π backward rates) and net cycle current J_C. σ = 0 exactly when all affinities vanish. Seifert, Rep. Prog. Phys. 75, 126001 (2012), arXiv 1205.4176 (verified live): along one jump i → j the stochastic entropy produced is ln[(p_i w_ij)/(p_j w_ji)], negative on some steps, non-negative on average.

**Uncertainty relation.** Barato and Seifert, PRL 114, 158101 (2015), arXiv 1502.05944 (verified live): for a current J_T over time T, Var(J_T)/⟨J_T⟩² ≥ 2/(σT). Horowitz and Gingrich, Nat. Phys. 16, 15 (2020), review (from memory; existence confirmed live through a published comment, arXiv 2003.10747).

**Non-reciprocity.** Fruchart, Hanai, Littlewood and Vitelli, Nature 592, 363 (2021), arXiv 2003.13176 (verified live): non-reciprocal couplings give time-dependent phases where broken symmetries are "dynamically restored", with transitions at exceptional points. Avni, Fruchart, Martin, Seara and Vitelli, PRL 134, 117103 (2025), arXiv 2311.05471 (verified live): the non-reciprocal Ising model has disordered, ordered and rotating "swap" phases. This is the physics of K and of the countermovement's predator-prey link, and it supplies Prigogine's bifurcation: raising the antisymmetric share of W crosses an exceptional point from settling to rotating. Nartallo-Kaluarachchi, Asllani, Deco, Kringelbach and Goriely, PRE 110, 034313 (2024), arXiv 2402.19157 (verified live): a network's directedness tracks its entropy production across 97 empirical networks, with a method to infer both from multivariate time series.

## 3. Estimating dissipation from data

- Roldán and Parrondo, PRL 105, 150607 (2010), arXiv 1004.2831, and the discrete form arXiv 1201.5613 (both verified live): the Kullback-Leibler divergence between forward and time-reversed statistics of a stationary series is a lower bound on entropy production, detectable "even when there are no measurable flows". For blocks of length m on n states the data must far exceed n^m; plug-in bias is roughly (occupied cells)/(2N) (from memory).
- Li, Horowitz, Gingrich and Fakhri, Nat. Commun. 10, 1666 (2019), arXiv 1809.02118 (verified live): inferring currents "requires prohibitive amounts of data in high-dimensional systems"; uncertainty-relation bounds partly mitigate this.
- Lynn et al. 2021 reduced brain signals to a few components and a handful of clustered states, pooling Human Connectome subjects: on the order of 10⁵ to 10⁶ time points (from memory, order of magnitude only).
- Lynn, Holmes, Bialek and Schwab, arXiv 2112.14721 (verified live; PRL 2022 from memory) and arXiv 2203.01916 (verified live): entropy production splits into each element's own term plus non-negative pair, triplet and higher terms; in the retina, pairs dominated. This is the "local" in local dissipation.
- Lacasa, Núñez, Roldán, Parrondo and Luque, EPJB 2012, arXiv 1108.1691 (verified live): visibility-graph divergence on real-valued series, no symbolisation. Zanin et al., Entropy 2018 (verified live): permutation patterns.

**What 157 weeks allow.** 156 transitions. One channel at 3 states: 9 pair cells, about 17 each, feasible against surrogates. Two channels at 2 states: 16 cells, about 10 each, marginal. Three channels at 2 states: 64 cells, about 2.4 each, not feasible. A 3-channel linear Gaussian fit (15 parameters) is feasible, but kurtosis 22.9 makes it an index, not a calibrated rate. Weekly sampling hides sub-week cycles, so every estimate is a lower bound.

## 4. Dissipative adaptation and the ratchet

England, arXiv 1209.1179 (verified live) bounds replication by heat output. Perunov, Marsland and England, PRX 6, 021036 (2016), arXiv 1412.1875 (verified live), from a Crooks-type relation for transitions I → II:

β⟨ΔQ⟩_{I→II} + ln[π(II→I)/π(I→II)] + ΔS_int ≥ 0.

Outcomes reached by absorbing and dissipating much work are exponentially hard to reverse, giving a "general tendency" toward states formed by reliable dissipation. Kachman, Owen and England, PRL 119, 038001 (2017) (from memory; not found today): driven chemical networks settle into configurations resonant with the drive. Is the ratchet its prediction? Partly. It predicts persistence, the ratchet's one-way direction (PROOF-DYNAMICS §7). It says nothing about what rests on what, which is what height counts. And it is a tendency argued term by term, not a theorem.

## 5. Social and collective readings

- **Asymmetric interactions.** Contrarian-conformist oscillators (Hong and Strogatz, PRL 106, 054102, 2011, from memory) and the non-reciprocal Ising model rotate where reciprocal models settle. Most opinion models, including Friedkin-Johnsen, are reciprocal or signed-symmetric and settle.
- **Crowds.** Bain and Bartolo, Science 363, 46 (2019) (from memory): marathon corrals respond as a polarised active fluid carrying linear waves; hydrodynamics, not a dissipation measurement.
- **Measured irreversibility.** Financial series fail reversibility tests (Lacasa et al. 2012; Zanin et al. 2018; Flanagan and Lacasa, Phys. Lett. A 2016, from memory). Nothing found on protest or online attention; doing it on these channels would be new.

## 6. The proposal

The literature supports activation := local dissipation rate, with three qualifications.
1. It measures driven circulation: "firing" and "dissipating" coincide, "high" and "dissipating" do not.
2. It is a rate over a stretch, or a noisy per-step increment, not an instant's state.
3. Activation also drives the model's clock (P5). To avoid circularity, use the computed dissipation as the observable the network's a_J must match, not as a replacement for a_J.

Computation per channel: s_J(t) = ln[P_J(x_t → x_{t+1}) / P_J(x_{t+1} → x_t)], with P_J and tertile states set on training weeks, smoothed over a few weeks. Its training mean is the rate; pair terms (Lynn 2022) give each loop link's share.

## Measures the model could adopt

1. **Lag asymmetry.** Q_ij(τ) = C_ij(τ) − C_ji(τ). Zero for a stationary reversible process; sign says which channel leads. Detecting 0.1 needs a few hundred weeks. 157 weeks: yes, low power.
2. **Per-channel irreversibility.** D_J = Σ_ab P(a→b) ln[P(a→b)/P(b→a)], 3 states. The channel's own dissipation, a lower bound. Needs N ≫ 9 plus reversal and shuffle surrogates. 157: yes.
3. **Loop current and affinity.** Code each week by the channel most above its training median (3 states). J = (n₁₂ + n₂₃ + n₃₁ − n₂₁ − n₃₂ − n₁₃)/T; 𝒜 = ln(Π forward counts / Π backward counts); σ_loop = J·𝒜. The directed part K in data, with a sign prediction. Needs about 4/(2f − 1)² cycle steps (16 at forward share f = 0.75, 100 at 0.6). 157: yes, if enough weeks change state.
4. **Linear Gaussian entropy production.** Fit dx = −Bx dt + noise (diffusion D); C solves BC + CBᵀ = 2D; σ = tr[(B − DC⁻¹)ᵀ D⁻¹ (B − DC⁻¹) C], zero iff BC = CBᵀ. The whole collective's distance from equilibrium. Needs N ≳ 100. 157: yes, as an index.
5. **Uncertainty-relation floor.** σ ≥ 2⟨J_T⟩²/(T·Var J_T) for the loop current. Model-free lower bound. Needs many independent blocks. 157: no.
6. **Local activation.** s_J(t) smoothed. Per-week, direction-free activation of cell J. Same data as measure 2. 157: yes, noisy.
7. **Decomposition.** σ = Σ_J σ_J + Σ_{J<K} σ_JK + ... Which links carry the irreversibility. Needs thousands of transitions for 8 joint states. 157: pairs marginal, triples no.
8. **Visibility-graph divergence.** Kullback-Leibler divergence between in- and out-degree distributions of the horizontal visibility graph. Symbolisation-free per-channel test. 157: yes, low power, with surrogates.

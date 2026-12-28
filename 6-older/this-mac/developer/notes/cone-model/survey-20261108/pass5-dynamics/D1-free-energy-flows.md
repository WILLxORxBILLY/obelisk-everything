# D1: free-energy flows on a Markov-blanket partition, and the law of motion they give the compass

Agent-written 2026-11-08 (strand D1 of research pass 5). Question: what rule of motion does the free-energy-principle / active-inference literature give for a system partitioned E (outer), S (input), I (inner), O (output) with loop E→S→I→O→E, and does it put A at the attractor and the loop as a circulation?

Tags as in THE-SPACE: [M] proved here or a cited theorem; [D] a declared choice; [I] an interpretation; [E] a simulation of a stated law with stated parameters (nothing fitted). Simulation scripts are in the scratchpad (`d1/sim.py`, `d1/neg.py`, `d1/power.py`), not in the repo; every number below comes from them.

## 1. Answer

The literature gives one rule of motion, and the model can use it as it stands: a drift-diffusion whose drift at stationarity always splits (the Helmholtz decomposition) into a gradient part that climbs log p*, the stationary density, and a solenoidal part that circulates along p*'s contours. In symbols f = (Γ + Q)∇log p*, with Γ the symmetric diffusion and Q antisymmetric. In the model's coordinates this law does put A at the attractor. A fact's lean is exactly the first Fourier mode of its four shares around the compass. So any law that treats the loop symmetrically drives the lean to 0, A's balance, and if the law commutes with the half-turn the stationary density has mean lean 0. That is Theorem 3 of `PROOF-HORIZONTAL-PLANE.md`, carried over to densities. The loop is a circulation when Q ≠ 0, and a measurable one: the mean rate at which the lean sweeps area on the compass equals −(Q_ES + Q_SI + Q_IO + Q_OE). That is minus the net solenoidal coupling along the loop's four links; the two diagonals E–I and S–O drop out. The direction is not a theorem of the blanket. Sparsity leaves the signs of Q free, and the reflections that swap only I with E, or only S with O, reverse Q. With Friston's directed blanket and all couplings excitatory, 89% of random systems turn E→S→I→O (clockwise). With mixed signs, 47% do. So the direction is an empirical fact about a movement, to be measured, or a premise to be ruled. A sobering result: on four cells, a loop can turn at most one radian per e-folding of its decay. That is fewer than 0.16 recognisable cycles (Barato & Seifert 2017), so a coherent repeating "cycle of a movement" needs either a finely divided compass driven hard, or a negative-feedback link. The critiques stand (Aguilera et al. 2022; Biehl et al. 2021). Blanket sparsity in the flow does not give an exact blanket in p*, so the inference reading of FEP is not needed and not used here. Only the Helmholtz form is used, and it holds for every stationary diffusion.

## 2. Established results that bear on it

### 2.1 The Helmholtz (SDE) decomposition [M, standard]
For any diffusion dx = f dt + ς dW with smooth stationary density p* > 0, p* is stationary if and only if
  f = Γ∇log p* + ∇·Γ + Q∇log p* + ∇·Q,  Γ = ςςᵀ/2, Q = −Qᵀ
(Da Costa, Friston, Heins & Pavliotis 2021, Appendix B, Lemma B.1, proved there via time reversal; origin Graham 1977, Ao 2004, Qian 2013).
- The Γ part is time-reversible: it flows toward the modes of p* and balances the noise.
- The Q part changes sign under time reversal and flows along the level sets of p*.

Friston 2019 (arXiv 1906.10184, eq. 1.7–1.8, with ℑ = −log p* the surprisal) writes it as f = (Q − Γ)∇ℑ. He calls it "the key result upon which most of this monograph rests". The stationary current is j = Q∇p*, so "the only remaining probability current is solenoidal" (p. 11). He assumes Q is constant and the noise is isotropic (his footnote 5). Aguilera et al. 2022 (Condition 2) note that this form requires Γ and Q to be constant, which they are in linear systems.

### 2.2 The linear (Ornstein–Uhlenbeck) case [M]
Take dx = −Bx dt + ς dW, with stationary covariance Σ solving BΣ + ΣBᵀ = 2Γ, and precision Π = Σ⁻¹. Then:
- B = (Γ + Q)Π, with Q = BΣ − Γ (Da Costa et al. 2021, eq. 3.2; Aguilera et al. 2022, eq. 30, in their sign convention J = −B).
- The flow is f = −(Γ + Q)Πx = (Γ + Q)∇log p*.
- The stationary current is J(x) = −QΠx p*(x).
- The entropy production rate is e_p = ∫ Jᵀ Γ⁻¹ J / p* = tr(Γ⁻¹ Q Π Qᵀ).
- Rotation: the eigenvalues of B are complex only if Q ≠ 0 (if Q = 0, B = ΓΠ is similar to a symmetric positive matrix, so its spectrum is real). Q ≠ 0 does not by itself guarantee complex eigenvalues. The 2-D isotropic case below always rotates.
- A result derived here, used throughout: E[x fᵀ] = −ΣBᵀ = −(Γ − Q). So the mean area rate in the (i, j) plane, ½E[x_i ẋ_j − x_j ẋ_i], is exactly Q_ij. The Itô correction cancels because Γ is symmetric. So Q is directly observable: it is the mean signed area that trajectories sweep per unit time in each pair of coordinates, a lead-lag asymmetry. This is the quantity behind the "area enclosing rate" detection metric (Gonzalez, Neu & Teitsworth 2019) and behind the phase-space flux loops of Battle et al. 2016.

### 2.3 What the blanket does and does not constrain [M, from the papers]
- **Friston 2019, p. 17.** The partition is defined by influence: "External states cause sensory states that influence – but are not influenced by – internal states, while internal states cause active states that influence – but are not influenced by – external states." The resulting "circular causality" is the action-perception cycle. In flow terms (Aguilera et al. 2022, Condition 1, eq. 2): f_E(E,S,O), f_S(E,S,O), f_O(S,O,I), f_I(S,O,I). So the Jacobian has zeros at (S←I), (E←I), (O←E) and (I←E).
- **Da Costa et al. 2021.** For a Gaussian p*, the blanket condition (I ⊥ E | S,O) is a zero in the precision, Π_IE = 0 (eq. 2.2). Their Remark 3.1 gives an explicit OU system with Π_IE = 0 whose drift still couples I and E reciprocally. Conversely, "the absence of reciprocal coupling ... in the drift in some instances, though not always, leads to conditional independence".
- **Friston 2019, Appendix B, Markov blanket corollary.** The flow of I is independent of E only if p* has the blanket and, in addition, Q_IE = 0.
- **Aguilera et al. 2022.** They examine linear weakly coupled systems. Under the canonical (directed) flow constraint, Π_IE vanishes only to first order. At second order Π_IE = −(ς⁻²/4)(C_ES C_IS + C_EO C_IO) (their eq. 29), so "Markov blankets will emerge only for particular combinations of parameters". The exceptions are "circular loops" and two-layer blankets. The no-solenoidal-coupling requirement also fails for most systems. Their conclusion: the conditions hold only for a "very narrow space of parameters", requiring "fully symmetric agent-environment interaction". They also show that the step from average flow to inference about E fails in general.
- **Biehl, Pollock & Kanai 2021.** They show technical errors in the 2019 derivation that internal flow is a free-energy gradient (memory of content; existence verified).
- **Consequence for this strand.** The law proposed here uses only §2.1, which needs no blanket, and treats the blanket as a sparsity pattern on the flow, which is exactly what P1 states as influence. It makes no claim that inner states infer outer ones.

### 2.4 Coherence of a loop on finitely many cells [M, Barato & Seifert 2017, read]
Take a unicyclic Markov chain on N states with total affinity 𝒜 = ln Π(k⁺/k⁻). Its first non-trivial eigenvalue λ = −X_R ± iX_I obeys R = X_I/X_R ≤ cot(π/N) tanh(𝒜/2N) (their eq. 6), with equality for uniform rates. The number of coherent oscillations is R/2π. For a multicyclic network, the best single cycle bounds R, and R ≤ 𝒜*/2π (their eq. 7). This bound is the reason a four-cell compass cannot cycle coherently (§3.2).

### 2.5 Detecting circulation in data [section/abstract]
- **Battle et al. 2016 (Science).** Broken detailed balance shows up as net probability currents in a 2-D projection of mesoscopic coordinates (flagellar beating, primary cilia). It is estimated by coarse-grained "probability flux analysis", with errors from trajectory bootstrapping (method as described in Lynn et al.; details memory).
- **Lynn, Cornblath, Papadopoulos, Bertolero & Bassett 2021** (read: arXiv 2005.02526v4, Appendix A, E, F, H).
  - Flux between cells is ω_ij = (n_ij − n_ji)/t_tot. Flux vectors on a 2-D principal-component grid use linear interpolation for non-adjacent steps.
  - The noise floor comes from shuffled bootstraps, which destroy temporal order. Phase-randomised surrogates are explicitly unsuitable.
  - Entropy production is Ṡ = Σ P_ij log(P_ij/P_ji). It is a lower bound that rises with hierarchical refinement.
  - They chose k = 8 cells as the largest k for which all k² transitions were observed at least once in every task.
  - Per subject, with 176 frames, only k = 3 was feasible.
  - Rest is near detailed balance; tasks break it.
- **Gnesotto et al. 2018 (Rep. Prog. Phys.).** Review of these methods, including the caveat that coarse-graining can hide currents (memory of content).
- **Zia & Schmittmann 2007.** Stationary probability currents, not the density alone, are what characterise a non-equilibrium steady state: two NESS can share p* and differ in J (memory of content; existence verified). This is the Q-freedom of §2.1.

### 2.6 Collective and social active inference: what each paper actually models
- **Kaufmann, Gupta & Taylor 2021 (Entropy 23:830; read).** Two agents on a 1-D ring of 60 cells, 180 runs per condition. One has strong chemical-sensor "perceptiveness" (0.99) and the other weak (0.05). The design is 2×2: Theory of Mind (alterity α = 0.2 for the weak agent) × Goal Alignment (γ = 1). Collective intelligence is operationalised as a system-level free energy. Each capability lowers it, and both together lower it most. It is an agent-based search task with no NESS flow, no blanket partition of a collective, and no cycle. The authors call the results "illustrative" and "exploratory".
- **Veissière, Constant, Ramstead, Friston & Kirmayer 2020 (BBS 43:e90; memory, existence verified).** A conceptual account: "thinking through other minds", shared expectations, regimes of attention, cultural affordances. There is no law of motion and no simulation of collective dynamics.
- **Friston & Frith 2015, "A duet for one" (Conscious. Cogn. 36:390; memory, existence verified).** Two simulated songbirds, each with a chaotic, Lorenz-type generative model, hear each other and settle into generalised synchrony: a shared narrative. This is the closest to a collective dynamic. The coupled pair is itself a NESS whose synchronisation manifold is the attractor. Two agents only.
- **Albarracin, Pitliya, St. Clere Smithe, Friston & Ramstead, "Shared protentions in multi-agent active inference" (Entropy 26:303).** The brief's "2022" is wrong: the checker places it in 2024. It formalises shared anticipations of the future (Husserlian protention) with category theory (sheaves) over a team's generative models (memory of content). No flow law, no cycle.
- **Net.** None of these gives a law of motion for a collective on a blanket compass. The only quantitative collective law available is the single-system Helmholtz flow applied at the collective's own scale. The "multiscale" licence for that is Friston 2019 Part One (recursive blankets) and Kaufmann et al.'s two-scale construction.

## 3. The proposed law, in the model's coordinates

### 3.1 The four-cell version: exact, and the lean is a Fourier mode [M]
Let a(t) = (a_E, a_S, a_I, a_O) be how the movement's activation is spread over the four parts (a Markov trace: where activity is now). Let it hop along the loop with forward rate k⁺ (E→S→I→O→E) and back rate k⁻. There are no direct E↔I or S↔O hops, which is the blanket's sparsity. Put the compass angles θ_E = 0°, θ_S = −90°, θ_I = −180°, θ_O = −270° (= 90°), so that ℓ = Σ a_j e^{iθ_j} = (a_E − a_I) + i(a_O − a_S) is exactly the model's lean, x + iz. Then the master equation gives, with no approximation,
  dℓ/dt = −[(k⁺ + k⁻) + i(k⁺ − k⁻)] ℓ.
- **The lean is the first Fourier mode of the shares around the loop.** It evolves alone: ℓ(t) = ℓ₀ e^{−(k⁺+k⁻)t} e^{−i(k⁺−k⁻)t}.
- **A is the attractor.** The stationary state is a = (¼, ¼, ¼, ¼), with ℓ = 0.
- **The loop is the rotation.** It turns clockwise, in the order E→S→I→O, at angular speed k⁺ − k⁻. The period is 2π/(k⁺ − k⁻), the decay time is 1/(k⁺ + k⁻), and the entropy production is (k⁺ − k⁻) ln(k⁺/k⁻).
- **The second mode.** a_E + a_I − a_S − a_O ("bulk versus boundary") decays at 2(k⁺ + k⁻) and does not rotate.
- **With unequal rates** the lean couples to that second mode, but the sense of rotation still equals the sign of the cycle affinity. [E] For 3,000 random rate sets, the sign of the current equalled the sign of the affinity 3000/3000 times, and the bound R ≤ tanh(|𝒜|/8) was never violated.

[E] Run with k⁺ = 1, k⁻ = 0.25, starting all on E. The lean turns −32°, −65°, −97°, −129°, −161° at t = 0.75, 1.5, 2.25, 3.0, 3.75, while |ℓ| = e^{−1.25t} (0.392, 0.153, 0.060, 0.024, 0.009). The integration matches the closed form to 4 decimals.

### 3.2 The coherence ceiling [M]
On four cells, R = (k⁺ − k⁻)/(k⁺ + k⁻) < 1. The movement turns less than one radian per e-fold, which is fewer than 1/(2π) ≈ 0.16 coherent cycles, however hard it is driven. That is Barato & Seifert's bound at N = 4.

[E] With N cells around the compass, uniform rates and total affinity 𝒜 = 20 per loop, the number of coherent cycles is:

| N | coherent cycles |
|---|---|
| 4 | 0.16 |
| 8 | 0.33 |
| 16 | 0.44 |
| 64 | 0.50 |

The limit is 𝒜/2π² ≈ 0.51. At 𝒜 = 4, every N gives at most 0.10.

So "the cycle of the movement", if it is real and repeats, needs two things:
- a finely resolved direction on the compass, not four boxes;
- a large driving affinity, that is strongly irreversible links.

Or it needs negative feedback, which a linear continuous system allows. [E] Take a directed ring E→S→I→O→E with unit decay, gain g, and the O→E link inhibitory, as in "output provokes a backlash that suppresses the outer driver". At g = 0.9, max |Im λ/Re λ| = 1.75. At g = 1.3, it is 11.4, close to instability. With all links excitatory, stability forces g < 1, so R = g < 1: the same four-cell ceiling.

### 3.3 The blanket-sparse 4-D OU: is the direction a theorem? [M + E]
In the activation coordinates x = (E, S, I, O), the compass lean is ℓ = Px with rows x = e_E − e_I and z = e_O − e_S. By §2.2 the compass area rate is
  Ω_c = (PQPᵀ)_xz = Q_EO − Q_ES − Q_IO + Q_IS = −(Q_ES + Q_SI + Q_IO + Q_OE).
This is a theorem [M]. Clockwise (E→S→I→O) means Ω_c < 0, and the diagonal couplings Q_EI and Q_SO never enter.

**Symmetry argument [M].** The half-turn H (E↔I, S↔O; ℓ → −ℓ) commutes with any rotation, so it allows Q ≠ 0. Each separate swap (only I↔E: x → −x; or only S↔O: z → −z) is a reflection R. Reflections reverse rotation (RJR = −J), so a law invariant under them must have Ω_c = 0. Three things follow:
- Circulation exists only if the law breaks the separate swaps.
- Friston's directed partition does break them, because "S is not driven by I" maps under I↔E to "S is not driven by E". The half-turn, by contrast, preserves the directed pattern.
- So the directed loop permits a circulation, but nothing in P1 to P3 fixes its sign or size.

A refinement for `PROOF-HORIZONTAL-PLANE.md` Proposition 2: the separate swaps preserve the undirected separation of inside from outside, but they reverse the loop's direction.

[E] I drew random stable B matrices: unit self-decay, couplings uniform on [0, 0.9] on every link the directed blanket allows, zeros at (S←I), (E←I), (O←E) and (I←E), and Γ = 0.5·I. For each I solved the Lyapunov equation and set Q = BΣ − Γ. With n = 600 per row:

| couplings | compass clockwise | all four loop links Q > 0 | mixed link signs | complex eigenvalues | median \|partial corr(I, E)\| |
|---|---|---|---|---|---|
| all excitatory | 533 (89%) | 61 | 539 | 328 | 0.086 |
| signs random | 280 (47%) | 31 (40 all reversed) | 529 | 549 | 0.051 |

Three things to take from the table:
- **Direction.** Directed sparsity plus excitation makes clockwise likely, not certain. With random signs, the direction is a coin.
- **Rotation.** The eigenvalues are complex, a damped rotation, in about half the excitatory cases and in most of the mixed ones.
- **Exact blankets are rare,** confirming Aguilera et al.: Π_IE ≠ 0 generically. The exception they name, the pure circular loop, is exact. With a pure directed ring at gain g, Q_ES = Q_SI = Q_IO = Q_OE = g/4, Ω_c = −g, Π_IE = 0, and the eigenvalues are −1 ± g, −1 ± ig. For g = 0.3, Q = 0.075 per link, Ω_c = −0.300 and Π_IE = −0.0000.

**Answer to "theorem or choice".** The loop's existence as the only route (no E–I path) is forced by the blanket. Its direction is forced only by an extra premise: either (a) activation is transported along the loop and its net transport runs forward (the master equation of §3.1, where the sign of the affinity is the sign of the rotation, a theorem), or (b) every coupling is excitatory, which is likely but not certain (89%). Otherwise it is an empirical quantity.

### 3.4 The continuous law on the compass [D, with its consequences M]
State: a fact's (or the movement's active expression's) height y ∈ [−1, 1] and lean ℓ = (x, z), with density p(y, ℓ, t). The law is the Fokker–Planck equation
  ∂_t p = −∇·(f p) + ∇·(Γ∇p),  f = (Γ + Q)∇log p* (+ ∇·Q if Q varies),
with these declared ingredients:
- **Stationary density** p*(y, ℓ) = p*_y(y) · 𝒩(ℓ; 0, s(y)² I), restricted to A's cone K = {ρ ≤ c(1 − y)}, with a reflecting wall at the surface. A natural choice is s(y) = κc(1 − y) with κ ≈ 1/3, so that the surface is a 3σ wall. The density is round because the cone is round (Theorem 5); its centre is the axis, A's balance.
- **Γ** = diag(γ_ℓ, γ_y, γ_ℓ) in (x, y, z): the reversible mobility. γ_ℓ is how fast leans relax back toward balance. γ_y ≪ γ_ℓ, because what much rests on moves slowly. This is a timescale separation, declared, not derived.
- **Q** has only an x–z block: Q_xz = −ω, Q_zx = +ω. ω > 0 is clockwise, E→S→I→O. It is the movement's net loop drive, the antisymmetric (irreversible) part: by §3.3, ω = Q_ES + Q_SI + Q_IO + Q_OE, read on the compass.
- **A in the law.** A is not a force term. It is the stationary density's centre: the common fixed point ℓ = 0 of the drift at every height, and the apex y = 1, the top of the depth axis. ∇log p* points toward the axis everywhere. If the law commutes with the half-turn and p* is unique, then p* is half-turn symmetric and E_{p*}[ℓ] = 0 [M]. That is Theorem 3, lifted from points to densities.

**Lean dynamics at height y** (drawn units):
  dℓ = −(1/s(y)²)·(γ_ℓ x − ω z, ω x + γ_ℓ z) dt + √(2γ_ℓ) dW.
In polar form, the deterministic part has dρ/dt = −(γ_ℓ/s²) ρ and dθ/dt = −ω/s². So:
- the eigenvalues are −(γ_ℓ ± iω)/s²;
- the period is T(y) = 2π s(y)²/ω;
- the decay time is s(y)²/γ_ℓ;
- turns per e-fold = ω/(2πγ_ℓ), the same at every height;
- the probability current J = −QΠℓ p* is a pure swirl around the axis, tangent to p*'s circles. So the solenoidal flow never carries probability across the cone surface: the round cone and the rotation are compatible by construction;
- the entropy production at height y is 2ω²/(γ_ℓ s²).

A consequence of the constant-Q choice, to be tested: facts near the apex (small s) both turn and relax faster. Scaling Q ∝ s² instead gives a height-independent period. Which holds is [D], and data decides it.

**What it predicts for a movement.** A disturbance, such as a killing captured on video, is a jolt to the outer pole. It then shows up as a damped rotation of the movement's active lean around A, in the order E (the event in the world) → S (reports, footage, coming in) → I (organising, deliberation, identity) → O (protest, demands, going out) → back to E (policy and world change). It spirals into the balance. The period, decay and turns per e-fold are those above. Persistence between jolts is the noise √(2γ). Nothing in the law makes the cycle self-sustaining: a damped linear system needs repeated jolts or a nonlinear limit cycle. On the 7-fact, ~40-transition record, "stays put" beating every fitted rule is what this law predicts if the record samples slower than the decay time (§4).

[E] Compass law with γ_ℓ = 0.2, ω = 1.0, s = 0.25 (Π = 16):
- Theory: eigenvalues −3.2 ± 16.0i, period 0.393, decay time 0.313, turns per e-fold 0.80, entropy production 160.
- Noise-free mean path from ℓ = (0.4, 0): angles 0°, −69°, −137°, +154°, +85°, +17°, −52° at steps of 0.075, so clockwise, with |ℓ| shrinking as e^{−3.2t}.
- Stochastic run (4×10⁵ Euler steps, dt = 10⁻³): var x = 0.0653 and var z = 0.0654 against s² = 0.0625 (the 4% excess is Euler discretisation bias); covariance 0.0000; mean Lévy-area rate −1.047 against the theory −ω = −1.
- Radial histogram matches the Rayleigh law bin by bin within 0.013, e.g. 0.263 against 0.276, and 0.280 against 0.282.

## 4. How to test it on data
The unit of data is a time-stamped sequence of where the movement's activation sits: for each period, the four shares a_E, a_S, a_I, a_O, or a finer compass angle. Four tests, in order:
1. **Circulation.** Is the mean area rate on the compass, the mean of ½(x_t z_{t+1} − z_t x_{t+1}), negative (clockwise)? Equivalently, for cells, is the net transition count around the loop non-zero (the Lynn et al. ω_ij), against a time-shuffled noise floor (Lynn et al. Appendix A), with block or trajectory bootstraps? Phase-randomised surrogates are unsuitable.
2. **Attractor at A.** Is the time-averaged lean ≈ 0? Is it half-turn symmetric? Does it relax toward 0 after a jolt?
3. **Rotation.** Do the lagged cross-covariances show complex eigenvalues of the one-step operator? Is R = |Im λ|/|Re λ| under the bound for the number of cells used?
4. **Height.** Do period and decay scale with s(y)²?

**Sample sizes** [E, power of the stated law; no fitting]. This is the chance of detecting clockwise circulation at one-sided z < −1.645 from N transitions (500 repetitions; false-positive rate at ω = 0 and N = 40 was 0.044):

| turns per e-fold ω/γ | sampling | N = 10 | 40 | 100 | 400 | 1000 |
|---|---|---|---|---|---|---|
| 5.0 | 4 per period | 0.96 | 1.00 | 1.00 | 1.00 | 1.00 |
| 1.0 | 4 per period | 0.23 | 0.58 | 0.91 | 1.00 | 1.00 |
| 0.3 | 4 per period | 0.09 | 0.07 | 0.05 | 0.05 | 0.09 |
| 0.3 | 40 per period | – | 0.26 | 0.47 | 0.93 | 1.00 |
| 1.0 | 40 per period | – | 0.68 | 0.96 | 1.00 | 1.00 |

What the table means:
- The sampling interval matters more than N. If the movement decays faster than it is observed, circulation is invisible at any N.
- The Black Lives Matter record (9 moments over 12 years, ~40 transitions) can detect only a strongly coherent cycle, at least one radian per e-fold, and only if the moments are closer together than its decay time. Detecting a four-cell loop near the coherence ceiling needs on the order of 100 transitions.
- Entropy production on k cells needs all k² transitions observed at least once (Lynn et al.'s rule): k = 4 needs well over 16 transitions, and k = 8 (as in Lynn et al.) needs hundreds or more.
- A finer compass, with a continuous angle from scored shares, avoids the k² problem: the area-rate statistic uses all transitions at once.

## 5. What would make it wrong
- **No circulation.** The mean area rate is indistinguishable from 0 with adequate N and fast enough sampling. Then Q = 0, the movement is reversible on the compass, and there is no cycle, only relaxation to A.
- **Wrong direction.** Robust counter-clockwise circulation (E→O→I→S). That is allowed by the FEP law, but it contradicts the influence-order premise (a) in §3.3.
- **A not the attractor.** The time-averaged lean sits stably away from 0, or is not half-turn symmetric. Then A is a stored setpoint (an inner fact), not the balance, and Theorem 3's premise P3 fails, as `PROOF-HORIZONTAL-PLANE.md` already warns.
- **Too coherent for four cells.** Observed R > 1 on a four-cell coarse-graining violates the Barato–Seifert bound for any Markov chain on those cells. So the four-cell dynamics would not be Markov, with hidden memory, and the chain would be the wrong state space.
- **Not Markov at all.** History dependence that the Markov law cannot carry, which is Aguilera et al.'s point about average flow versus the dynamics of averages. Test it: does the one-step operator predict two-step transitions (Chapman–Kolmogorov)?
- **Height scaling.** Period and decay do not track s(y)², and Q ∝ s² fails too. Then the coupling of height to lean is not through p* alone.
- **Exact blanket.** If anyone needs the exact blanket in p* (Π_IE = 0) for the inference reading, Aguilera et al. show it is generically absent. This law does not need it, and nothing above relies on it.

## 6. Sources

| Source | Used for | Read |
|---|---|---|
| Friston K. 2019, A free energy principle for a particular physics, arXiv 1906.10184 | Helmholtz form f = (Q−Γ)∇ℑ, solenoidal current, partition by influence, blanket corollary requiring Q_IE = 0 | section (pp. 1, 11–12, 17–18, 84–86, 125–129) |
| Da Costa L, Friston K, Heins C, Pavliotis GA 2021, Bayesian mechanics for stationary processes, Proc R Soc A 477:20210518 (verified) | OU form B = (Γ+Q)Π; blanket ⇔ Π_IE = 0; Remark 3.1 (blanket with reciprocal drift coupling); Lemma B.1 proof; solenoidal flow speeds convergence, gives damped winding | section |
| Aguilera M, Millidge B, Tschantz A, Buckley CL 2022, How particular is the physics of the FEP?, Phys Life Rev 40:24–50 (verified) | Conditions 1–3; Q from JQ + QJᵀ = JΓ − ΓJᵀ; Π_IE ≠ 0 at second order (eq. 29); narrow parameter space; average-flow critique | section |
| Biehl M, Pollock FA, Kanai R 2021, A technical critique of some parts of the FEP, Entropy 23:293 (verified) | errors in the 2019 free-energy-gradient derivation | memory |
| Friston K, Da Costa L, Sakthivadivel DAR, Heins C, Pavliotis GA, Ramstead M, Parr T 2023, Path integrals, particular kinds, and strange things, Phys Life Rev 47:35–62 (verified) | path-based restatement; kinds of particle by sparse coupling | memory (not used for any result) |
| Parr T, Da Costa L, Friston K 2020 (online 2019), Markov blankets, information geometry and stochastic thermodynamics, Phil Trans R Soc A 378:20190159 (verified) | background on the information geometry of blankets | memory (not used for any result) |
| Barato AC, Seifert U 2017, Coherence of biochemical oscillations is bounded by driving force and network topology, Phys Rev E 95:062409 (verified) | R ≤ cot(π/N)tanh(𝒜/2N); uniform-rate eigenvalues; multicyclic bound | full (arXiv 1701.05848) |
| Battle C et al. 2016, Broken detailed balance at mesoscopic scales in active biological systems, Science 352:604 (verified) | phase-space probability flux in 2-D projections | memory, via Lynn et al.'s description |
| Gnesotto FS, Mura F, Gladrow J, Broedersz CP 2018, Rep Prog Phys 81:066601 (verified) | review of detection methods and coarse-graining caveat | memory |
| Lynn CW, Cornblath EJ, Papadopoulos L, Bertolero MA, Bassett DS 2021, Broken detailed balance and entropy production in the human brain, PNAS 118(47):e2109889118 (PNAS details from memory; the checker did not find it, so it is cited from arXiv 2005.02526v4) | flux estimator, bootstraps, noise floor, k² rule, k = 8 cells, k = 3 per subject | section |
| Zia RKP, Schmittmann B 2007, J Stat Mech P07012 (verified) | currents, not the density, characterise a NESS | memory |
| Gonzalez JP, Neu JC, Teitsworth SW 2019, Experimental metrics for detection of detailed balance violation, Phys Rev E 99:022143 (verified) | area-enclosing-rate metric | memory |
| Kaufmann R, Gupta P, Taylor J 2021, An active inference model of collective intelligence, Entropy 23:830 (verified) | what it models (two agents, ToM × alignment, 60 cells, 180 runs) | section (arXiv 2104.01066) |
| Veissière SPL, Constant A, Ramstead MJD, Friston KJ, Kirmayer LJ 2020 (online 2019), Thinking through other minds, BBS 43:e90 (verified) | conceptual; no dynamics law | memory |
| Friston K, Frith C 2015, A duet for one, Conscious Cogn 36:390–405 (verified) | two-bird generalised synchrony | memory |
| Albarracin M, Pitliya RJ, St. Clere Smithe T, Friston K, Ramstead M 2024 (the brief says 2022), Shared protentions in multi-agent active inference, Entropy 26:303 (verified) | shared anticipation, category-theoretic; no flow law | memory |
| Friston K 2013, Life as we know it, J R Soc Interface 10:20130475 (verified) | the original blanket partition, as cited in P1 | memory |

Checked with check_references (Crossref and Semantic Scholar):
- Found: the entries marked "verified".
- Friston 2019 is arXiv-only, so the checker could not match it; it was read directly.
- Lynn et al. was not found by the checker.
- One reference I first considered (a 2016 EPL paper on "probability angular momentum") came back as likely not real, so it is not cited.

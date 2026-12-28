# D3. Finite-speed waves: a law of motion for the probability clouds that respects the cone

Agent-written, 2026-11-08 (strand D3 of research pass 5). Findings, not decisions; Billy decides. Brief: `pass5-dynamics/BRIEF.md`. Model: `THE-SPACE.md` version 8 (light-cone reading). Pass 1 S5 found the free Schrödinger wave decorative; this report says what replaces it.

Search note: Firecrawl was out of credits for this strand. Sources were checked with check_references (Crossref/Semantic Scholar), OpenAlex and Emergent Mind (one call). Every simulation below runs a stated law with stated parameters. Nothing is fitted to data.

## 1. Answer

1. Diffusion (Fokker–Planck) cannot be the law. Its kernel is positive everywhere from the first instant, so started at A it puts mass outside A's cone at every time. With a diffusion constant matched to the cone, the mass outside is erfc(√(λt/2)) in one dimension and e^(−λt/2) on the compass: 61% at λt = 1. That contradicts Theorem 2.2, which says facts of A's system are inside.
2. The finite-speed replacement is the Goldstein–Kac persistent walk. A fact's lean moves at speed c in a heading that it keeps for random runs. Its density obeys a kinetic (Boltzmann-type) equation. In one dimension this equation is exactly the telegrapher's equation, and on the plane its absolutely continuous part solves the damped wave equation (Kolesnik & Orsingher 2005). Its support is exactly the light cone: in simulation, zero mass ever leaves |r| ≤ ct.
3. A enters as the law's attractor through one stated term: runs that lean away from A's balance end sooner. That makes the stationary cloud centred on A. In one dimension the closed form is a Laplace profile of width c/(a−b).
4. The movement's cycle enters through one more term: runs that go around the loop in Obelisk's order (outer → input → inner → output) last longer. That gives a circulating stationary state. Its complex eigenmodes are a classical wave with a real phase, and the phase is literally where the cloud stands around the exchange loop.
5. On the light-cone reading, the cone-native form of the law lets the direction of descent wander on the unit level, which is a hyperbolic plane. Position is the integral of that direction. Every path is then inside the cone automatically: this is relativistic Brownian motion (Dudley 1966; Dunkel & Hänggi 2009).
6. A quantum (Lindblad) wave adds exactly one thing over this: coherences between cells, which show up only as interference when an intermediate measurement is made. Under strong dephasing it collapses onto the classical chain. The simulation matches to 3 decimals at dephasing rate γ = 50 J. Coherent hopping alone cannot even produce a directed cycle; the direction has to come from the classical, irreversible part.
7. So the defensible "wave function" is the classical eigenmode of the transport law (amplitude and phase) together with √p as a display amplitude. A quantum amplitude is justified only after an order or intermediate-measurement test that the present record cannot supply.
8. Two things are needed from Billy: which clock the moments are (depth, proper time, or event steps), and whether the pull toward A and the loop bias are ruled premises.

## 2. Established results that bear on it

### 2.1 Diffusion violates the cone; persistent motion does not

- **Infinite speed of the heat kernel.** For ∂p/∂t = D∇²p the fundamental solution is positive at every point for every t > 0. This is the textbook result; Masoliver & Weiss 1996 open their review with it.
  - Under the light-cone reading, any Fokker–Planck law started at A, with depth or proper time as the clock, assigns positive probability to facts outside K. That contradicts Theorem 2.2.
  - With any other clock, it contradicts the per-step reach the brief assumes.
  - Adding a drift toward A does not help, because the drift moves the mass but does not cut the tails.
- **Goldstein 1951; Kac 1974.** A particle moves at speed ±c and reverses at Poisson rate λ. Its density p obeys the telegrapher's equation
  ∂²p/∂t² + 2λ ∂p/∂t = c² ∂²p/∂x².
  The density is supported on |x| ≤ ct. Mass e^(−λt) rides the front, and the rest is a smooth part inside. In Kac's limit (c, λ → ∞ with c²/2λ = D fixed) it becomes diffusion. Cattaneo's relaxed flux law, τ ∂J/∂t + J = −D ∇p, gives the same equation. Masoliver & Weiss 1996 review it as "finite-velocity diffusion".
- **Planar version (Kolesnik & Orsingher 2005, abstract).** A particle moves at speed c in the plane and picks a new uniformly random direction at Poisson times. The absolutely continuous part of its density is the fundamental solution of the planar damped wave equation, and under Kac's condition it tends to planar Brownian motion. This is exactly the compass case.
- **On hyperbolic space (Orsingher & De Gregorio 2007).** Finite-velocity random motions on hyperbolic space are worked out there. Existence verified; content from memory.
- **Simulation 1** (one dimension, c = 0.5, λ = 2, 20,000 paths, seed 20261108). Fokker–Planck mass outside the cone: 0.655, 0.317, 0.157, 0.046 and 0.002 at t = 0.1, 0.5, 1, 2 and 5. Telegraph mass outside: 0.0000 at every t, with max |x|/(ct) = 1.0000 (the front).

### 2.2 Relativistic diffusion: the noise lives on the hyperboloid

- **Dudley 1966** (memory; existence verified). There is no non-trivial Lorentz-invariant Markov process in position alone. Lorentz-invariant diffusions exist in phase space: the velocity diffuses on the mass hyperboloid, which is the hyperbolic plane in 2+1 dimensions, and position is its integral.
- **Debbasch, Mallick & Rivet 1997** (memory; verified). The relativistic Ornstein–Uhlenbeck process: friction plus noise on the velocity hyperboloid, whose stationary velocity law is the Jüttner distribution ∝ exp(−β cosh η).
- **Dunkel & Hänggi 2009** (memory; verified). Review of both, and of the clock problem: whether the noise is indexed by coordinate time or proper time changes the process.
- **Bearing on the model.** In THE-SPACE §3, the level τ = 1 is the hyperboloid of unit timelike vectors from A. So the space of directions of descent is reality's unit level. A relativistic diffusion here means the direction of descent wanders on a hyperbolic level. That is the reading of "levels are hyperboloids" that is native to the light-cone ruling.

### 2.3 Lattice analogue: Lieb–Robinson bounds

- **Lieb & Robinson 1972; Nachtergaele & Sims 2006** (memory; verified). For local quantum lattice dynamics, commutators outside an effective light cone |x| ≤ v t are exponentially small. The cone is effective: tails exist and decay exponentially.
- **The classical analogue, a consequence for the brief's hypothesis.** It is standard (Poisson tail; agent derivation):
  - A discrete-time chain with nearest-cell moves has a strict cone, |Δcell| ≤ number of steps.
  - A continuous-time Markov chain on cells, even with only nearest-neighbour rates, has a Lieb–Robinson-type cone only: P(more than k jumps by time t) is positive for every k.
  
  So "finite steps give the light-cone speed limit" holds only for discrete time or for persistent (velocity) dynamics. A continuous-time master equation on cells leaks like diffusion, with exponentially small tails.
- **Network light cones.** Brockmann & Helbing 2013 (abstract, via S5) show that contagion fronts travel at constant speed once distance is effective distance. I did not find an information light cone in opinion-dynamics networks within this strand's budget (Firecrawl out). Not searched further.

### 2.4 Waves and amplitudes in open-system models of decision

- **Lindblad 1976** (memory; verified). The general Markovian quantum generator is
  dρ/dt = −i[H, ρ] + Σ_k (L_k ρ L_k† − ½{L_k†L_k, ρ}).
  The diagonal of ρ is the probability over cells, and the off-diagonals (coherences) carry phase.
- **Whitfield, Rodríguez-Rosario & Aspuru-Guzik 2010** (memory; verified via OpenAlex). Quantum stochastic walks multiply the commutator by (1−ω) and the jump part by ω, with L_ij = √(M_ij)|i⟩⟨j| built from a classical rate matrix M. At ω = 1 this is exactly the classical random walk; at ω = 0 it is the quantum walk.
- **Martínez-Martínez & Sánchez-Burillo 2016** (abstract). Choice probabilities arise as the unique stationary distribution of a quantum stochastic walk on a network built from Luce's response probabilities. The length of the decision process measures how much unitary and irreversible dynamics interplay.
  - Bearing: a wave can have A's balance as its stationary state, if the jump part carries A.
- **Asano, Ohya, Tanaka, Basieva & Khrennikov 2011** (memory; verified). Decision as decoherence: a Lindblad evolution whose stationary state is a classical mixture.
- **Kvam, Busemeyer & Pleskac 2021, Sci. Rep. 11:8169** (abstract). In two experiments, mean preference strength oscillated over time, and eliciting an early choice changed the later oscillation. An open-system model that merges Markov and quantum walks accounts for both.
- **Busemeyer, Kvam & Pleskac 2020, WIREs Cogn Sci 11:e1526** (memory; verified; S5 read the 2019 version in full). Matched Markov and quantum models are compared; the quantum model wins on interference from an intermediate choice.
- **Wang & Busemeyer 2013; Wang, Solloway, Shiffrin & Busemeyer 2014 PNAS** (memory; verified). The QQ equality, an a priori, parameter-free prediction for question-order effects. It held across about 70 national surveys (memory for the count).
- **Simulation 4** (4-cell loop; nearest-cell hopping J = 1; dephasing γ in the cell basis; start in cell 0; read at t₁ = 0.6 and t₂ = 1.2).
  - Interference, the largest |P(cell at t₂) − P(cell at t₂ given a measurement at t₁)|, is 0.316, 0.216, 0.023 and 0.0014 for γ = 0.1, 1, 10 and 50.
  - At γ = 50 and T = 10, the Lindblad populations [0.525, 0.199, 0.076, 0.199] equal the classical chain with rate 2J²/γ, [0.525, 0.200, 0.076, 0.200].
  - The populations of cells 1 and 3 are always equal, even with a flux phase on the hopping. A unitary hop from a cell-localised start cannot pick a direction around the loop (reflection combined with conjugation is a symmetry of H). The cycle's direction must come from asymmetric jump rates, which is the classical irreversible part.
- **When the classical limit is correct.** It is correct when dephasing is much faster than hopping (γ ≫ J). Interference then falls roughly as (J/γ)² (simulation: a factor of 16 for a factor of 5 in γ), and the effective rate is 2J²/γ. The classical limit is also exact whenever no intermediate measurement is made and only one-time marginals are recorded at slices where phases are reset. That is the model's Stipulation 6C.2 (S5).

### 2.5 Classical complex modes: a real wave in a non-equilibrium chain

- **Spectral form.** For a generator Q that does not satisfy detailed balance, p(s) = Σ_k a_k φ_k e^(λ_k s), and the λ_k can be complex. Cycle currents are the non-equilibrium content (Schnakenberg 1976; memory, verified).
- **Barato & Seifert 2017, PRE 95:062409** (abstract). The number of coherent oscillations of any Markov network is bounded by the driving affinity and by the network's topology.
  - Exact for the uniform ring (agent derivation, checked in Simulation 3): Im λ₁/|Re λ₁| = tanh(𝒜/2N)·cot(π/N), where 𝒜 = N ln(k₊/k₋) is the cycle affinity.
  - For N = 4 cells (the four parts of the loop) the ratio is at most 1. In one e-folding time the phase advances at most 1 radian, which is less than a sixth of a cycle.
  - Simulation 3: N = 4 gives ratios 0, 0.333, 0.818 and 1.000 as k₊/k₋ goes 1, 2, 10, ∞. N = 16 gives up to 5.027.
- **Fokker–Planck to Schrödinger (Risken 1989, memory).** For a reversible Fokker–Planck law with stationary state p_ss, the substitution p = √p_ss·ψ turns the generator into −H, a Schrödinger operator in imaginary time. Its ground state is ψ₀ = √p_ss.
  - So p = ψ₀ψ, not |ψ|², except at steady state, where p_ss = ψ₀².
  - The mapping needs detailed balance, so it fails exactly when there is a cycle.
  - It is a change of variables, not a wave with phase: the "time" is imaginary and nothing oscillates.

### 2.6 Hyperbolic levels

- **Spectral gap.** On H² of curvature −1 the Laplacian's spectrum starts at 1/4. Heat spreads with a linear drift of hyperbolic distance (escape speed 1/2 for Brownian motion with generator ½Δ; S5's check). The spreading is a property of the curvature, not evidence for any law (S5).
- **Krioukov et al. 2010** (memory; verified). They give the network reading of the levels.
- **Under the light-cone reading,** a level τ has curvature −1/τ² (THE-SPACE Theorem 3.2). A density "on a level" is a density over facts of equal light-time from A, which is the Lorentz-invariant notion of a moment. That is the precise sense in which levels are the natural surfaces for the density, if Billy's moments are proper time.

## 3. The laws proposed

Notation. Drawn lean r = (X, Z) on the compass, with ρ = |r| and direction θ = atan2(Z, X). A's balance is r = 0. Reach speed c = 1/2 in drawn units. The heading e_φ = (cos φ, sin φ) is the direction in which the lean is currently moving. r̂ is the outward unit vector. t̂_loop = (Z, −X)/ρ is the clockwise tangent, the loop's order (outer 0° → input 270° → inner 180° → output 90°). The clock s is discussed in 3.4.

### 3.1 Law P (probability): persistent transport with A as attractor and the loop as current

A fact's cloud is f(r, φ, s), its density over where it leans and which way it is moving. The fact's probability cloud is p(r, s) = ∫ f dφ.

  ∂f/∂s + c e_φ·∇_r f = −λ(r, φ) f + (1/2π) ∫ λ(r, φ′) f(r, φ′, s) dφ′,
  λ(r, φ) = λ₀ [1 + β (e_φ·r̂) − α (e_φ·t̂_loop)],  with |β| + |α| < 1.

What each term means in the model:
- **c e_φ·∇f**: the lean changes at exactly speed c. This is Reach as a law of motion.
- **λ₀**: how often a fact's lean changes direction (its persistence time is 1/λ₀).
- **β > 0 (A as attractor)**: a run that leans away from A's balance ends sooner than a run back toward it. This is the only place A enters. It is Obelisk's "returns to it when disturbed" written as a rate.
- **α > 0 (the cycle)**: runs that go around the exchange loop in its own order last longer than runs against it. α = 0 is a reversible process (no cycle). α ≠ 0 breaks detailed balance, which is the movement's cycle as a probability current.

The vertical coordinate y is not moved by Law P. It is either the clock (3.4a) or a slower second variable whose law is not proposed here.

Predictions:
- **Strict cone.** Started at r₀, supp p(·, s) ⊂ {|r − r₀| ≤ c s} for all s. This is exact, not asymptotic.
- **Attractor at A.** For β > 0 the stationary p_∞ has mean lean 0. The law is invariant under rotations about A, so under the half-turn of THE-SPACE Theorem 3; the steady state respects A's balance.
  - One-dimensional closed form (outward run-end rate a, inward b): p_∞(x) ∝ exp(−(a−b)|x|/c), with mean |x| = c/(a−b).
- **Cycle.** For α > 0 the stationary state carries a clockwise angular current. Its mean angular velocity ω̄ gives a period 2π/|ω̄|.
- **Diffusion limit.** For λ₀ → ∞ with c²/2λ₀ fixed, Law P becomes a drift–diffusion law with drift toward A and a rotational drift. That limit breaks the cone, which is why the limit is not taken.

Simulations (seed 20261108; 2,000 clouds sampled as paths; dt = 0.01; c = 0.5; λ₀ = 2; β = 0.9; all paths start at A):

| clock s | 4 | 16 | 48 |
|---|---|---|---|
| α = 0: mean lean | (+0.004, +0.002) | (+0.029, −0.009) | (−0.007, +0.005) |
| α = 0: mean ρ | 0.463 | 0.548 | 0.556 |
| α = 0.6: mean lean | (−0.001, −0.007) | (+0.005, −0.007) | (+0.017, +0.007) |
| α = 0.6: mean ρ | 0.503 | 0.615 | 0.624 |
| max ρ/(c s), both | 1.0000 | 1.0000 | 1.0000 |
| Fokker–Planck leak at matched D | 0.018 | 0.000 | 0.000 |

- Stationary mean angular velocity of the lean (s ≥ 16): −0.0003 rad per unit clock for α = 0 (no cycle), and −0.336 for α = 0.6. The negative sign is clockwise, the loop's own order, and the period is about 18.7 clock units.
- One-dimensional check (a = 3, b = 1, s = 20, 20,000 paths): mean |x| = 0.2507 against the closed form 0.2500.
- A negative result worth keeping: rotating the heading at a constant chirality ω = −2 (heading rotation instead of the α term) gave no net circulation of the lean, −0.0005 rad per unit. The cycle has to be in the run-ending rule, not in a spin of the heading.

### 3.2 Law L (cone-native): the direction of descent wanders on a hyperbolic level

In metric coordinates (THE-SPACE §1), a fact's descent is a path x^μ(τ) with dx^μ/dτ = u^μ. Here u is a unit timelike vector, a point of the unit level H². Write u = (√(1+|w|²), w) and

  dw = −γ w dτ + √(2D_v) dB_τ   (a stated simplification).

The Lorentz-covariant version replaces this with the relativistic Ornstein–Uhlenbeck process, whose stationary direction law is ∝ exp(−β cosh η).

- Because u is always timelike, every path stays strictly inside A's cone, for any noise level. Reach becomes a property of the state space rather than a tuned bound.
- A enters as the friction toward w = 0, the direction straight down the axis (balance).
- The levels τ = const are where the cloud is read, so τ is the internal clock (Billy: moments need not be calendar time).
- Simulation 5 (γ = 1, D_v = 0.5, dτ = 0.01, 2,000 paths):
  - outside-cone count 0 at every step;
  - the mean position rapidity falls 0.443 → 0.363 → 0.274 → 0.200 at τ = 1, 5, 10, 20, so facts settle toward the axis's direction;
  - the mean velocity rapidity is stationary at about 0.76;
  - the mean lean stays within noise of 0.
- Law L is the depth-wise (structural) counterpart of Law P. Law P read with clock = depth is its non-relativistic version, with |dr/dD| = c exactly instead of < c.

### 3.3 Law W (wave, conditional): an open-system walk on cells

Discretise the compass into N cells around A (and rings, if wanted). The state is a density matrix ρ over cells:

  dρ/ds = −(1−ω) i[H, ρ] + ω Σ_{ij} (L_ij ρ L_ij† − ½{L_ij†L_ij, ρ}),
  L_ij = √(k_ij)|i⟩⟨j|.

- **The rates k_ij** are Law P discretised: nearest cells only, outward hops slowed by β, clockwise hops favoured by α.
- **A in H**: the energy of a cell is its distance from balance, ε_i = κ ρ_i², and hopping J connects neighbouring cells.
- **Cone**: with nearest-cell jumps, Law W has a Lieb–Robinson cone (exponential tails). It has a strict cone only in discrete time (a coined or collision-model step).
- **Probability** is diag ρ. **Phase** is arg ρ_ij between cells; it is real only if an intermediate measurement can expose it.
- **Stationary state**: for ω near 1 it is the classical p_∞ of Law P (diagonal), so A is still the attractor. Martínez-Martínez & Sánchez-Burillo 2016 give a construction in which the stationary state is the target distribution exactly.
- **What it predicts beyond Law P**:
  - order and intermediate-measurement effects (interference up to 0.2–0.3 at γ ≲ J in Simulation 4);
  - oscillation quality above the Barato–Seifert ring value for the same cells.

### 3.4 Clock

This is a decision for Billy, stated plainly: what is a "moment"?

- **(a) Depth D (descent).** Started at A, Law P's support is exactly K: Reach and Theorem 2.2 become consequences of the law.
  - But the cube's floor is at D = 2. Over the whole descent a cloud makes only about 2λ₀ = 4 changes of direction, and it reaches mean ρ = 0.41 at the floor, against 0.556 stationary.
  - Relaxation to A as a steady state therefore needs unbounded depth, the open "material floor" question of THE-SPACE §8.
- **(b) Proper time τ (levels).** This is Law L. It is the Lorentz-invariant choice, and its moments are the hyperbolic levels.
- **(c) Event or calendar moments.** Law P with s = moment index. Here c is a new premise, a maximum change of lean per moment, which Reach alone does not give. Reach constrains downstream relations, not change over time. Billy would have to rule it.

### 3.5 What the picture may show, so that nothing is decorative

- **Probability**: p(r, s) from Law P (or Law L), drawn as a shaded cloud per fact. No points.
- **Classical wave**: the leading complex mode of Law P's generator, φ₁(r)e^((−γ₁ + iω₁)s).
  - With rotational symmetry φ₁ = g(ρ)e^(−iθ), so its phase is θ − ω₁s: where in the loop cycle the cloud is, rotating at the cycle frequency.
  - Show it as hue = phase and brightness = |φ₁|.
  - It exists only if α ≠ 0. If the process is reversible, every λ_k is real and there is no phase to show.
- **Display amplitude**: ψ = √p, whose square is the probability by construction, with no Born-rule claim. This is also exactly ψ₀ in Risken's mapping at steady state.
- **Not to show**: quantum coherences, until Law W passes the interference test in §4.

## 4. How it would be tested (no fitting here; designs and sample sizes)

| # | Test | What it needs | Sample size |
|---|---|---|---|
| T1 | Cone: every step satisfies \|Δr\| ≤ c·Δclock | measured leans on successive moments or along downstream links, with measurement error | one clean violation (beyond error) falsifies strict Law P; a Lieb–Robinson version tolerates an exponentially rare excess |
| T2 | Attractor at A: after a displacement, the lean returns toward balance | pairs of moments | sign test on "moved toward A" versus "away": detecting 65% versus 50% at one-sided α = 0.05 with 80% power needs about 67 displaced steps (85 two-sided) |
| T3 | Cycle: clockwise versus counter-clockwise moves between adjacent loop quadrants | transitions between neighbouring quadrants | same numbers: about 67 adjacent moves for 65:35, 152 for 60:40, 36 for 70:30. The 7-fact BLM record has about 40 transitions in all, so it is underpowered for anything but a 70:30 cycle |
| T4 | Wave quality: Im λ₁/\|Re λ₁\| against cot(π/N) for N resolved cells | a long series of moments | with ratio ≤ 1 (N = 4), the autocorrelation at a quarter period is at most e^(−π/2) ≈ 0.21. Telling it from 0 at 2 standard errors needs at least about 93 moments, against 9 in the record |
| T5 | Quantum versus classical (Law W versus Law P) | an intermediate-measurement design: ask or elicit at t₁ for half the units and not the other half (Kvam et al. 2021), or a question-order manipulation and the QQ equality (Wang & Busemeyer 2013) | an interference of 0.05 in a proportion near 0.5 needs about 1,570 per arm at α = 0.05 and 80% power. Wang et al. 2014 used national surveys of comparable size (memory). An archival record of the movement contains no such manipulation, so it cannot test T5 |
| T6 | Persistence against "stays put" | the comparison set already frozen in S5 | MASE against stays-put with Diebold–Mariano. Law P must beat stays-put before it is more than an illustration |

T1 to T3 need only counting, not fitting. T4 and T6 involve estimation and need Billy's gate approvals.

## 5. What would make it wrong

- **A clean step beyond c.** A change of lean larger than c in one clock unit, beyond measurement error, refutes strict Law P under that clock. Law P survives only if a larger c is ruled, or as a Lieb–Robinson-type cone with rare jumps.
- **A cloud that does not centre on A.** A persistent nonzero mean lean refutes β as the attractor: either A is not the reference state, or the half-turn premise of the horizontal proof fails for this system.
- **No cycle.** If clockwise and counter-clockwise moves balance (T3 null), α = 0 and the process is reversible. Then every eigenvalue is real and the phase is meaningless; the "wave" reduces to √p.
- **Too much coherence.** Oscillation quality above tanh(𝒜/2N)cot(π/N) for the resolved cells means the cells hide sub-states, or there is genuine coherence (Law W). Either way, Law P on these cells is incomplete.
- **A null interference test.** A null T5 at adequate power retires Law W. A positive T5 retires the classical sufficiency of Law P.
- **Stays put wins.** If stays-put keeps beating Law P (T6), as it beat every fitted rule on the present record, Law P is a well-posed picture without evidential support.
- **The wrong clock.** If moments are calendar time and Billy does not rule a per-moment speed, Law P's c is unanchored. Then only Law L (depth or proper time) inherits the cone from the model itself.

## 6. Sources

| Source | Used for | Read |
|---|---|---|
| Goldstein 1951, Q. J. Mech. Appl. Math. 4:129, doi 10.1093/qjmam/4.2.129 | persistent walk, telegraph equation | memory (existence verified, Crossref) |
| Kac 1974, Rocky Mountain J. Math. 4:497, doi 10.1216/rmj-1974-4-3-497 | telegraph process, Kac limit | memory (verified) |
| Masoliver & Weiss 1996, Eur. J. Phys. 17:190, doi 10.1088/0143-0807/17/4/008 | finite-velocity diffusion review | memory (verified) |
| Kolesnik & Orsingher 2005, J. Appl. Prob. 42:1168 (OpenAlex doi 10.1017/s0021900200001182) | planar finite-speed motion solves the damped wave equation | abstract |
| Orsingher & De Gregorio 2007, Adv. Appl. Prob. 39:588, doi 10.1239/aap/1183667625 | finite-velocity motion on hyperbolic space | memory (verified) |
| Dunkel & Hänggi 2009, Phys. Rep. 471:1, doi 10.1016/j.physrep.2008.12.001 | relativistic Brownian motion review | memory (verified) |
| Dudley 1966, Ark. Mat. 6:241, doi 10.1007/bf02592032 | no position-only Lorentz-invariant diffusion; velocity on hyperboloid | memory (verified) |
| Debbasch, Mallick & Rivet 1997, J. Stat. Phys. 88:945 | relativistic Ornstein–Uhlenbeck, Jüttner | memory (verified) |
| Lieb & Robinson 1972, CMP 28:251, doi 10.1007/bf01645779 | lattice light cone | memory (verified) |
| Nachtergaele & Sims 2006, CMP 265:119, doi 10.1007/s00220-006-1556-1 | Lieb–Robinson bounds | memory (verified) |
| Brockmann & Helbing 2013, Science 342:1337, doi 10.1126/science.1245200 | effective-distance wavefronts | abstract (via S5; verified) |
| Lindblad 1976, CMP 48:119, doi 10.1007/bf01608499 | generator form | memory (verified) |
| Whitfield, Rodríguez-Rosario & Aspuru-Guzik 2010, PRA 81:022323, doi 10.1103/physreva.81.022323 | quantum stochastic walks interpolation | memory (verified, OpenAlex) |
| Martínez-Martínez & Sánchez-Burillo 2016, Sci. Rep. 6:23812, doi 10.1038/srep23812 | stationary state of a QSW = choice probabilities | abstract |
| Asano, Ohya, Tanaka, Basieva & Khrennikov 2011, J. Theor. Biol. 281:56, doi 10.1016/j.jtbi.2011.04.022 | decision from decoherence | memory (verified) |
| Kvam, Busemeyer & Pleskac 2021, Sci. Rep. 11:8169, doi 10.1038/s41598-021-87659-0 | oscillations in preference strength; open-system model | abstract |
| Busemeyer, Kvam & Pleskac 2020, WIREs Cogn. Sci. 11:e1526, doi 10.1002/wcs.1526 | Markov versus quantum comparison | memory (verified; S5 read the 2019 version in full) |
| Wang & Busemeyer 2013, Top. Cogn. Sci. 5:689, doi 10.1111/tops.12040 | QQ equality | memory (verified) |
| Wang, Solloway, Shiffrin & Busemeyer 2014, PNAS 111:9431, doi 10.1073/pnas.1407756111 | question-order effects across surveys | memory (verified, OpenAlex) |
| Barato & Seifert 2017, PRE 95:062409, doi 10.1103/physreve.95.062409 (arXiv 1701.05848) | bound on coherent oscillations by affinity and topology | abstract |
| Schnakenberg 1976, Rev. Mod. Phys. 48:571, doi 10.1103/revmodphys.48.571 | cycle currents of master equations | memory (verified) |
| Risken 1989, The Fokker–Planck Equation, 2nd ed., Springer | Fokker–Planck to imaginary-time Schrödinger | memory |
| Krioukov et al. 2010, PRE 82:036106, doi 10.1103/physreve.82.036106 | hyperbolic geometry of networks | memory (verified) |
| Cattaneo 1948, Atti Sem. Mat. Fis. Univ. Modena 3:83 | relaxed flux law | memory (not verified) |
| McKean 1970, J. Diff. Geom. 4:359 | spectral bottom 1/4 on H² | memory (not verified) |
| THE-SPACE.md v8; SYNTHESIS.md; S5-waves-dynamics.md; BRIEF.md | the model and prior findings | full (THE-SPACE, SYNTHESIS, BRIEF); section (S5) |

Agent derivations, checked in simulation: Fokker–Planck leak formulas; the one-dimensional Laplace steady state; the uniform-ring ratio tanh(𝒜/2N)cot(π/N); the symmetry argument that unitary hopping cannot pick the loop's direction; the sample sizes.

## Appendix: the simulation code (python3 -I, standard library; seed 20261108)

Run as written. Simulations 1, 1b, 3 and the Simulation 4 figures in §2.4 are reproduced exactly by File 1. The Simulation 5 figures in §3.2 came from an earlier run of the same code with Simulation 2 at β = 0.6, ω = −1, dt = 0.005, n = 3000, so the random stream differs and File 1 reproduces them only to sampling noise. File 1 (Simulations 1, 1b, 3, 4 and 5; Simulation 2 there is the chirality-only variant, with β = 0.9, ω = −2 and flux φ = π/8 in Simulation 4):

```python
# D3 simulations: stated laws, stated parameters, no fitting. Standard library only.
import random, math, cmath
random.seed(20261108)
c = 0.5  # drawn-unit reach (THE-SPACE §1)

print("== Sim 1: 1D, diffusion vs telegraph (Kac), start at A (x=0) ==")
lam = 2.0                 # direction switches per unit clock
Dif = c*c/(2*lam)         # diffusion constant of the Kac limit
for t in (0.1, 0.5, 1.0, 2.0, 5.0):
    leak_fp = math.erfc(c*t/math.sqrt(4*Dif*t))   # P(|x|>ct) under Fokker-Planck
    n=20000; out=0; mx=0.0
    for _ in range(n):
        x=0.0; v=c if random.random()<.5 else -c; s=0.0
        while True:
            dt=random.expovariate(lam)
            if s+dt>=t: x+=v*(t-s); break
            x+=v*dt; s+=dt; v=-v
        if abs(x)>c*t+1e-12: out+=1
        mx=max(mx,abs(x)/(c*t))
    print(f"t={t:4}: FP mass outside cone={leak_fp:.3f}   telegraph outside={out/n:.4f}  max|x|/(ct)={mx:.4f}")

print("== Sim 1b: 1D telegraph with pull toward A: outward-moving switch rate a, inward b ==")
a,b=3.0,1.0
n=20000; T=20.0; acc=0.0; out=0
for _ in range(n):
    x=0.0; v=c if random.random()<.5 else -c; s=0.0
    while s<T:
        rate=a if x*v>0 else b
        dt=random.expovariate(rate)
        # if crossing x=0 while moving inward, the rate changes at the crossing
        if x*v<0 and abs(x)/c<dt and s+abs(x)/c<T:
            s+=abs(x)/c; x=0.0+ (1e-12 if v>0 else -1e-12); continue
        dt=min(dt,T-s); x+=v*dt; s+=dt
        if s<T: v=-v
    acc+=abs(x)
print(f"stationary mean |x| sim={acc/n:.4f}  theory c/(a-b)={c/(a-b):.4f}  (cone radius at T: {c*T})")

print("== Sim 2: 2D compass, run-and-tumble at speed c, pull to A, loop chirality ==")
lam0=2.0; beta=0.9; omega=-2.0   # omega<0: clockwise = outer->input->inner->output (poles 0,270,180,90 deg)
dt=0.01; n=2000
checkpoints=[0.5,1,2,4,8,16,32,48]
rs=[[0.0,0.0,random.uniform(0,2*math.pi)] for _ in range(n)]
t=0.0; k=0; maxratio=0.0
L_acc=0.0; L_cnt=0
while k<len(checkpoints):
    for p in rs:
        x,z,ph=p
        r=math.hypot(x,z)
        out=(x*math.cos(ph)+z*math.sin(ph))/r if r>0 else 0.0
        if random.random()<lam0*(1+beta*out)*dt: ph=random.uniform(0,2*math.pi)
        ph+=omega*dt
        p[0]=x+c*math.cos(ph)*dt; p[1]=z+c*math.sin(ph)*dt; p[2]=ph
    t+=dt
    for p in rs:
        maxratio=max(maxratio,math.hypot(p[0],p[1])/(c*t))
    if t>=8:
        for p in rs:
            r2=p[0]**2+p[1]**2
            if r2>1e-9: L_acc+=(p[0]*c*math.sin(p[2])-p[1]*c*math.cos(p[2]))/r2; L_cnt+=1
    if t>=checkpoints[k]-1e-9:
        mx=sum(p[0] for p in rs)/n; mz=sum(p[1] for p in rs)/n
        mr=sum(math.hypot(p[0],p[1]) for p in rs)/n
        fpleak=math.exp(-lam0*t/2)
        print(f"t={checkpoints[k]:5}: mean lean=({mx:+.3f},{mz:+.3f}) mean|r|={mr:.3f} cone radius={c*t:.2f} max|r|/(ct)={maxratio:.4f}  FP-equivalent leak={fpleak:.3f}")
        k+=1
print(f"stationary mean angular velocity of the lean, dtheta/dt (t>=8) = {L_acc/L_cnt:+.4f}  (negative = clockwise = around the loop in Obelisk's order)")

print("== Sim 3: N-cell ring Markov chain, leading complex eigenvalue ==")
for N in (4,8,16):
    for kp,km in ((1,1),(2,1),(10,1),(1,0)):
        lam1=kp*(cmath.exp(-2j*math.pi/N)-1)+km*(cmath.exp(2j*math.pi/N)-1)
        R=abs(lam1.imag)/abs(lam1.real)
        A= N*math.log(kp/km) if km>0 else float('inf')
        print(f"N={N:2} k+={kp:2} k-={km}: lambda1={lam1.real:+.3f}{lam1.imag:+.3f}i  Im/|Re|={R:.3f}  cot(pi/N)={1/math.tan(math.pi/N):.3f}  affinity={A:.2f}")

print("== Sim 4: 4-cell loop as Lindblad (quantum stochastic walk) vs classical chain ==")
def mm(A,B): return [[sum(A[i][k]*B[k][j] for k in range(4)) for j in range(4)] for i in range(4)]
def add(A,B,s=1): return [[A[i][j]+s*B[i][j] for j in range(4)] for i in range(4)]
def sc(A,s): return [[s*A[i][j] for j in range(4)] for i in range(4)]
J=1.0; phi=math.pi/8   # hopping around the loop with flux phi (gives direction)
H=[[0j]*4 for _ in range(4)]
for i in range(4):
    j=(i+1)%4; H[j][i]+=J*cmath.exp(1j*phi); H[i][j]+=J*cmath.exp(-1j*phi)
def lind(rho,g):
    # dephasing in the cell basis: L_i = sqrt(g)|i><i|  -> off-diagonals decay at rate g
    comm=add(mm(H,rho),mm(rho,H),-1)
    d=sc(comm,-1j)
    for i in range(4):
        for j in range(4):
            if i!=j: d[i][j]-=g*rho[i][j]
    return d
def evolve(rho,g,T,h=0.002):
    for _ in range(int(round(T/h))):
        k1=lind(rho,g); k2=lind(add(rho,sc(k1,h/2)),g); k3=lind(add(rho,sc(k2,h/2)),g); k4=lind(add(rho,sc(k3,h)),g)
        rho=add(rho,sc(add(add(k1,sc(k2,2)),add(sc(k3,2),k4)),h/6))
    return rho
def basis(i):
    r=[[0j]*4 for _ in range(4)]; r[i][i]=1; return r
for g in (0.1,1.0,10.0,50.0):
    t1,t2=0.6,1.2
    r1=evolve(basis(0),g,t1)
    r2=evolve(r1,g,t2-t1)
    # with an intermediate measurement of the cell at t1
    pm=[0.0]*4
    for jj in range(4):
        pj=r1[jj][jj].real
        if pj<1e-12: continue
        rj=evolve(basis(jj),g,t2-t1)
        for kk in range(4): pm[kk]+=pj*rj[kk][kk].real
    interf=max(abs(r2[kk][kk].real-pm[kk]) for kk in range(4))
    coh=max(abs(r1[i][j]) for i in range(4) for j in range(4) if i!=j)
    # classical twin: rates 2J^2/g between neighbours (strong-dephasing limit)
    kcl=2*J*J/g
    print(f"gamma={g:5}: P(cells at t2)={[round(r2[i][i].real,3) for i in range(4)]}  max coherence at t1={coh:.3f}  interference |P - P_measured| max={interf:.4f}  classical rate 2J^2/g={kcl:.3f}")
# classical-limit check: compare to the Markov chain at large gamma
g=50.0; kcl=2*J*J/g; T=10.0
p=[1.0,0,0,0]; h=0.001
for _ in range(int(T/h)):
    dp=[kcl*(p[(i-1)%4]+p[(i+1)%4]-2*p[i]) for i in range(4)]
    p=[p[i]+h*dp[i] for i in range(4)]
rq=evolve(basis(0),g,T,h=0.0005)
print(f"gamma=50, T=10: Lindblad populations={[round(rq[i][i].real,3) for i in range(4)]}  classical chain={[round(x,3) for x in p]}")

print("== Sim 5: cone-native law on the levels: descent direction diffuses on the unit level (H^2), position integrated in proper time ==")
gam=1.0; Dv=0.5; n=2000; dtau=0.01
pts=[[0.0,0.0,0.0,0.0,0.0] for _ in range(n)]  # D, X', Z', wx, wz  (metric coords)
viol=0; tau=0.0
for step in range(1,2001):
    tau+=dtau
    s=math.sqrt(2*Dv*dtau)
    for p in pts:
        D,X,Z,wx,wz=p
        u0=math.sqrt(1+wx*wx+wz*wz)
        p[0]=D+u0*dtau; p[1]=X+wx*dtau; p[2]=Z+wz*dtau
        p[3]=wx-gam*wx*dtau+s*random.gauss(0,1); p[4]=wz-gam*wz*dtau+s*random.gauss(0,1)
        if math.hypot(p[1],p[2])>=p[0]: viol+=1
    if step in (100,500,1000,2000):
        eta=sum(math.atanh(math.hypot(p[1],p[2])/p[0]) for p in pts)/n
        etav=sum(math.asinh(math.hypot(p[3],p[4])) for p in pts)/n
        mx=sum(p[1] for p in pts)/n; mz=sum(p[2] for p in pts)/n
        print(f"tau={tau:5.1f}: outside-cone count={viol}  mean position rapidity={eta:.3f}  mean velocity rapidity={etav:.3f}  mean lean=({mx:+.3f},{mz:+.3f})")
```

File 2 (Law P with the loop term, §3.1):

```python
# Sim 2b: compass run-and-tumble; tumble rate lowered for runs that go clockwise around A (the loop order), raised for outward runs.
import random, math
random.seed(20261108)
c=0.5; lam0=2.0; beta=0.9; alpha=0.6; dt=0.01; n=2000
for alpha in (0.0,0.6):
    random.seed(20261108)
    rs=[[0.0,0.0,random.uniform(0,2*math.pi)] for _ in range(n)]
    t=0.0; maxratio=0.0; W=0.0; Wn=0; cps=[4,16,48]; k=0
    hist=[0]*8
    while k<len(cps):
        for p in rs:
            x,z,ph=p; r=math.hypot(x,z)
            vx,vz=math.cos(ph),math.sin(ph)
            out=(x*vx+z*vz)/r if r>0 else 0.0
            cw=(z*vx-x*vz)/r if r>0 else 0.0   # +1 when moving clockwise (decreasing theta)
            if random.random()<lam0*(1+beta*out-alpha*cw)*dt: ph=random.uniform(0,2*math.pi)
            p[0]=x+c*math.cos(ph)*dt; p[1]=z+c*math.sin(ph)*dt; p[2]=ph
        t+=dt
        for p in rs: maxratio=max(maxratio,math.hypot(p[0],p[1])/(c*t))
        if t>=16:
            for p in rs:
                r2=p[0]**2+p[1]**2
                if r2>1e-6: W+=(p[0]*c*math.sin(p[2])-p[1]*c*math.cos(p[2]))/r2; Wn+=1
        if t>=cps[k]-1e-9:
            mx=sum(p[0] for p in rs)/n; mz=sum(p[1] for p in rs)/n; mr=sum(math.hypot(p[0],p[1]) for p in rs)/n
            print(f"alpha={alpha} t={cps[k]:3}: mean lean=({mx:+.3f},{mz:+.3f}) mean|r|={mr:.3f} max|r|/(ct)={maxratio:.4f}")
            k+=1
    print(f"alpha={alpha}: stationary mean dtheta/dt of the lean (t>=16) = {W/Wn:+.4f} rad per unit clock; cycle period ~ {2*math.pi/abs(W/Wn) if W else float('inf'):.1f}")
```

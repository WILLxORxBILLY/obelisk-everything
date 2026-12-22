# W1. Relativistic wave equations as the law of the expression space

Agent-written 2026-11-09 (CST). Strand W1 of the wave pass. Brief: `wave-pass/BRIEF.md`. Findings, not decisions; Billy decides.

**The question.** Do finite-speed wave equations akin to electron waves (Klein-Gordon, Dirac, the telegraph or damped wave equation, and their discrete forms, quantum walks and quantum cellular automata with strict light cones) give a law for reality, the outside of the cone, that meets Q1 to Q12? Candidate by candidate, prove or refute.

**Checks.** Standard library only, run as `python3 -E -s -B` from `wave-pass/code/W1/`. Outputs are saved beside them as `out_*.txt`.

| File | What it checks |
|---|---|
| `walk.py` | The 1+1 Dirac quantum walk, with a gauge phase on the shift and an optional local or self-induced coin angle (module, no output) |
| `check1_lightcone_continuum.py` | Strict light cone, unitarity, causal current, convergence to the Dirac equation, dispersion |
| `check2_aharonov_bohm_ring.py` | Aharonov-Bohm on a ring: no effect before the wave has gone round both sides; periodicity; the dot model feels nothing; spectrum |
| `check2b_persistent_circulation.py` | Which waves circulate because of the enclosed total |
| `check3_clusters.py` | Spreading, confinement by a mass kink, self-trapping by a nonlinearity, a moving trapped cluster, light cone of the nonlinear walk |
| `check4_kg_holevo_desitter.py` | Klein-Gordon density sign; persuasion bounds for amplitudes (Holevo); the quarter turn on a de Sitter level; dispersal on an exponentially growing annulus |
| `scan_selftrap.py` | Exploration, labelled as such: where self-trapping occurs (used to pick the parameters of check 3(c)) |

Nothing was fitted, no data were used, nothing else was edited or committed.

---

## 1. Answer

1. **Klein-Gordon is refuted as the law.** Its conserved density is a charge that takes both signs (W-1(b), check 4(a): 40% of points negative in a valid solution). So no probability can be read from it (Q10 fails), and a single amplitude per cell does not determine its evolution (it needs the time derivative too).
2. **The telegraph (damped wave) equation is refuted as the wave Billy asked for, though it is a sound law for a density.** It keeps a strict cone (D3 already showed this) and gives a positive density. But it carries no phase, so it fails Q3 and the magnetic half of Q8, and as a dissipative law it loses information (R5(c)).
3. **The Dirac equation and its discrete form, the Dirac quantum walk, meet Q1, Q3, Q5, Q6 and Q10 by proof.** The walk has a strict lattice light cone (zero amplitude outside, check 1(a)), is unitary (check 1(b)), has a positive density whose current never outruns light (|j¹| ≤ j⁰, check 1(c)), and converges to the Dirac equation at first order in the lattice spacing (error halves as the spacing halves, check 1(d)). Unitarity is information preservation, which is the premise R5(b) and R6(a) need.
4. **The linear walk fails Q2.** Every free cluster spreads, ballistically: width 4 → 136 sites in 300 steps (check 3(a)). What keeps a cluster together is proved only in two forms: a confining structure (a mass kink binds a mode forever, check 3(b), Jackiw and Rebbi 1976) or a self-coupling nonlinearity (Gross-Neveu or Thirring type). With a scalar self-coupling the walk keeps 78% of a cluster within 10 sites after 600 steps, against 3% free, and the trapped cluster moves as one (check 3(c), (c2)). Stability of moving nonlinear clusters is proved only for special continuum cases (section 2, W-4). On the walk it is numerical.
5. **On reality's de Sitter level, used as spacetime with its own causal structure, no wave can turn the loop.** Light on the level advances at most ∫₀^∞ sech t dt = π/2 round the compass (check 4(c)). That is Theorem C again, from the level's own metric. So a wave law can turn the loop only if it runs in reality's own time (P-Sig′), with the level as space, as DECISION-FIXED-CELLS already concluded.
6. **The order can act on a wave in reality with no contact in two ways, and the second is out of reach of every dot model.**
   - (a) Electric (R8): the order's charge Q makes a Gauss field in reality, and a charged wave feels it as a force by minimal coupling.
   - (b) Magnetic, Aharonov-Bohm: if the order holds a flux Φ and the wave carries a charge q, then every loop in reality carries the phase exp(iqΦ), by Stokes, even where the field in reality is zero. Everything observable depends on Φ only through qΦ mod 2π (check 2(b)).
   - **Proved: no point-occupancy model whose rules are local and gauge invariant feels Φ at all** (W-6(c)). Numerically the walk read site by site each step is unchanged by Φ to 5×10⁻¹⁶ (check 2(c)).
7. **The holonomy respects the finite speed.** On a ring of 64 sites, every site probability is the same for every Φ until step 32, when the two halves of the wave first meet round the order; it differs from step 33 on (check 2(a)). The order's total reaches a wave only through the wave's own going round, so the effect carries no signal.
8. **Aharonov-Bohm applies to reality's annulus only under a named premise.** R8 as written is Maxwell's: the order's content is a charge, which gives an electric field and no enclosed flux. AB needs the order to hold a flux. One premise gives this for free: if reality's gauge field has a Chern-Simons term (level κ), Gauss's law becomes κB = ρ. The order's Gauss charge Q then is a flux Q/κ, the field in reality is exactly zero, and the only effect of the order's total on reality is the holonomy exp(iqQ/κ) (W-6(d)). That is "first order" and "the edges never meet" in the strongest form: a global, exact effect with no field at all where reality is.
9. **The loop turns as a circulating mode, and the enclosed total chooses its sense, but only for waves that settle low.** A rotation-invariant unitary law conserves angular momentum, so a circulating mode persists without loss (Noether). With Φ ≠ 0 mod π/q the two senses split, and the lowest mode carries a current whose sign follows the sign of qΦ (check 2b(a), (b)). A wave spread equally over all modes gets no net circulation from Φ (check 2(e)); the current survives only below a temperature of about the level spacing (check 2b(c)) and falls as the loop grows (check 2b(d)). So "the loop turns, in a direction set by the order" needs one more premise: some process that settles waves into low modes.
10. **Persuasion carries over to amplitudes with its bounds intact.** The information a signal state carries about the factspace is bounded by the Holevo quantity χ; χ = 0 for a constant signal (noise); χ never rises through any channel; scaling or rephasing an amplitude changes nothing (check 4(b)). R7(a) to (c) hold with quantum mutual information. R7(d) stays as it was.
11. **A nonlinear wave cannot be a single-particle probability amplitude with readout.** Nonlinear single-particle quantum mechanics with measurement permits faster-than-light signalling (Gisin 1990; Polchinski 1991). So the self-trapping walk of item 4 must be read as a mean field: the activation amplitude of many units, with "probability" meaning share of weight. Read that way it keeps a strict light cone (check 3(d)).
12. **Verdict.** One member of the family meets all twelve requirements, and only under named premises: a gauge-coupled Dirac quantum walk with a scalar self-coupling, read as a mean-field activation amplitude, running in reality's own time on the annulus. The premises are listed in section 5. Klein-Gordon and the telegraph equation are refuted as the wave law; the linear Dirac walk is refuted on Q2 alone. The decisive proved difference from the present law: a field with phase can be moved by the order's enclosed total with zero field in reality, and no dot model can.

---

## 2. Theorems and derivations

Notation. In 1+1 dimensions the Dirac Hamiltonian is H = σ_z p + m σ_x, with p = −i∂ₓ, c = 1, and spinor ψ = (R, L): R moves right, L moves left. The density is j⁰ = |R|² + |L|² and the current j¹ = |R|² − |L|². In 2+1 the same holds with H = α·p + βm.

### W-1. Finite speed and conservation in the continuum

**Statement.**
- (a) **Dirac.** j^μ = ψ̄γ^μψ satisfies ∂_μ j^μ = 0, j⁰ ≥ 0, and |j| ≤ j⁰. So if ψ vanishes on a ball B(x₀, R) at time 0, it vanishes on B(x₀, R − t) at time t (domain of dependence). Probability is readable (Born) and never flows faster than light.
- (b) **Klein-Gordon.** The conserved density j⁰ = i(φ*∂ₜφ − φ∂ₜφ*) (sign fixed so e^{−iωt} gives +) is not of one sign. Finite speed holds (the energy density is positive and the same cone argument applies to energy), but no probability is readable.
- (c) **Telegraph / damped wave.** Finite speed holds (D3, Goldstein-Kac), the density is positive, and there is no phase.

**Proof.**
- (a) For the Dirac equation, ∂ₜ(ψ†ψ) + ∇·(ψ†αψ) = 0 because H is Hermitian and first order. The matrices αᵢ, and so n·α for a unit vector n, have eigenvalues ±1, so |ψ†(n·α)ψ| ≤ ψ†ψ. Integrate the conservation law over the truncated cone {|x − x₀| ≤ R − t, 0 ≤ t ≤ T}. The flux through the slanted side is ∫(j⁰ + n·j) ≥ 0, outward. So ∫_{B(R−T)} j⁰(T) ≤ ∫_{B(R)} j⁰(0) = 0. This is the standard energy argument for symmetric hyperbolic systems (Thaller 1992, ch. 1; for general symmetric hyperbolic systems, the domain-of-dependence theorem as in John's or Evans's PDE texts, memory).
- (b) For a superposition φ = a e^{i(k₁x−ω₁t)} + b e^{i(k₂x+ω₂t)} of a positive and a negative frequency: j⁰ = 2ω₁a² − 2ω₂b² − 2ab(ω₂ − ω₁)cos(Δ), which changes sign when |ω₁a² − ω₂b²| < ab(ω₂ − ω₁). Finite speed: the energy density ½(|∂ₜφ|² + |∇φ|² + m²|φ|²) dominates the energy flux, and the same truncated-cone argument applies.
- (c) D3 §2.1. ∎

**Checks.**
- Check 1(c): over 150 steps of the walk, max of |j¹| − j⁰ is 0 (never positive).
- Check 4(a): KG solution with k₁ = 0.7, k₂ = −3, a = 1, b = 0.55: j⁰ ranges from −1.608 to 2.652, negative at 40% of points. The sign convention is checked: a pure e^{−iωt} gives 2ω|a|² = 2.441.

### W-2. The discrete form: Dirac quantum walk and quantum cellular automata

**Setting.** One step: the coin exp(−iθσ_x) at each cell, then R moves one cell right and L one cell left (Meyer 1996; Bialynicki-Birula 1994; Strauch 2006). With spacing ε and θ = mε.

**Statement.**
- (a) **Strict light cone.** From data supported on one cell, after t steps the state is exactly zero outside |x| ≤ t.
- (b) **Unitarity.** Σ(|R|² + |L|²) is constant.
- (c) **Continuum limit.** The walk converges to the Dirac equation i∂ₜψ = (σ_z p + mσ_x)ψ, with error O(ε) at fixed time for smooth data (proved with rates by Arrighi, Nesme and Forets 2014, abstract read; their result covers the Dirac equation in higher dimensions and symmetric hyperbolic systems in general).
- (d) **Dispersion.** The eigenphases obey cos ω = cos θ cos k, so ω² = k² + θ² + O(4th order): the Dirac relation.
- (e) **General QCA.** A unitary, translation-invariant cellular automaton with a bounded neighbourhood is causal in the strict sense, and conversely a causal unitary global map can be written as a finite-depth circuit of local unitaries (Schumacher and Werner 2004; Arrighi, Nesme and Werner 2011, "Unitarity plus causality implies localizability"). So the strict light cone is not special to the walk: it is equivalent to locality for unitary cellular automata.

**Proof.**
- (a) By induction: one step moves amplitude at most one cell.
- (b) The coin is unitary and the shift permutes cells.
- (d) In momentum space one step is U(k) = diag(e^{−ik}, e^{ik})·exp(−iθσ_x). Its trace is 2 cos θ cos k and its determinant is 1, so its eigenvalues are e^{∓iω} with cos ω = cos θ cos k. Expand for small k and θ.
- (c) First-order expansion: U = 1 − iε(kσ_z + mσ_x) + O(ε²) per step of length ε, so ε⁻¹ steps of U approximate exp(−iHt) with error O(ε) for smooth data (Lie-Trotter), and the cited theorem makes this rigorous. (e) Cited. ∎

**Checks** (`out_check1.txt`).
- (a) Largest amplitude outside |x| ≤ t over 150 steps: 0.000.
- (b) Largest |norm − 1|: 1.6×10⁻¹⁴.
- (c) Walk against the exact Dirac evolution (computed spectrally), Gaussian packet, t = 8, m = 1:

  | ε | steps | L² error |
  |---|---|---|
  | 0.4 | 20 | 0.264 |
  | 0.2 | 40 | 0.109 |
  | 0.1 | 80 | 0.0512 |
  | 0.05 | 160 | 0.0252 |

  Error ratios as ε halves: 2.43, 2.12, 2.03. First-order convergence, as stated.
- (d) Largest relative gap between the walk's ω² and k² + θ² for k, θ ≤ 0.05: 4.2×10⁻⁴.

### W-3. Which geometry the wave can run on (Q5, Q7, Q12)

**Statement.**
- (a) **The level as spacetime fails Q7.** On a level of reality, (σ sinh t, σ cosh t·u) with t ≥ 0, the induced metric is σ²(−dt² + cosh²t dθ²). A wave obeying this metric's causal structure, started at A's level (t = 0), reaches at most π/2 round the compass, and never π/2 itself.
- (b) **The level as space, with its own room, disperses every free wave toward the material.** Take reality's own time s (P-Sig′) and the level as a space with the metric dt² + cosh²t dθ² (premise P-Room: circumference 2π cosh t, growing exponentially, Q12). For angular mode m, with f = u/√(cosh t), −Δ becomes −∂ₜ² + ¼ + (m² + ¼) sech²t on L²(dt). The potential is positive, so there is no bound state, and every wave leaves each bounded region as s grows.

**Proof.**
- (a) Null curves have dθ/dt = ±1/cosh t, so Δθ ≤ ∫₀^∞ sech t dt = 2 arctan(tanh(t/2))|₀^∞ = π/2. This is Theorem C (b)'s quarter-turn bound obtained from the level's own metric, which is a consistency check on both.
- (b) For a metric dt² + a(t)²dθ², Δf = a⁻¹∂ₜ(a∂ₜf) + a⁻²∂_θ²f. With f = a^{−1/2}u the first-derivative term cancels, leaving V = (a″/2a) − (a′/a)²/4 + m²/a². With a = cosh t this is ½ − ¼tanh²t + m² sech²t = ¼ + (m² + ¼)sech²t > 0. A Schrödinger or wave operator with a potential that is positive and decays exponentially has no eigenvalues (none below ¼ by positivity, none embedded by Kato's theorem, memory), so its spectrum is purely continuous and the RAGE theorem gives local decay (Reed and Simon, memory). ∎

**Checks** (`out_check4.txt`).
- (a) ∫₀^40 sech t dt = 1.57079633 = π/2 to 8 places.
- (b) Wave equation on the funnel, m = 1, a packet at t ≈ 1 with reflecting edge at A's level. Share of energy in t < 3: 1.000, 0.282, 0.0016, 0.0000 at s = 0, 5, 10, 20, with total energy kept to 0.994 (discretization).

**What it settles.**
- With the level's own causal structure, no wave turns the loop. The wave must run in reality's own time.
- In an exponentially growing room, activation that nothing holds drains toward the material. Q2 therefore needs a holding mechanism (W-4) in every geometry considered, and more urgently in the one Q12 names.

### W-4. Clusters (Q2)

**Statement.**
- (a) **Free waves spread.** For the free Dirac equation (and the walk), every packet's width grows linearly at long times, and the probability in any fixed bounded region tends to zero. (Absolutely continuous spectrum plus RAGE; for the walk, the stationary-phase decay t^{−1/2} of the amplitude in 1D, memory.)
- (b) **A confining structure holds a cluster forever.** If the mass changes sign across a point (a kink), the Dirac equation has a normalisable zero mode localised at the kink (Jackiw and Rebbi 1976). Its weight never leaves.
- (c) **A self-coupling can hold a cluster without any structure.** The massive Thirring model (vector coupling) is integrable with moving solitons (Kuznetsov and Mikhailov 1977, memory, not found in OpenAlex), and Lee, Kurzyński and Nha 2015 (abstract read) show that a nonlinear quantum walk simulates the Gross-Neveu (scalar) and Thirring (vector) nonlinear Dirac equations and exhibits soliton behaviour. For the Soler (Gross-Neveu type) equation, spectral stability of small-amplitude solitary waves is proved (Boussaïd and Comech, memory; not resolved in OpenAlex). **Not proved anywhere I read:** orbital stability of moving clusters for the walk itself.

**Checks** (`out_check3.txt`).
- (a) Free walk, θ = 0.2, Gaussian width 4: width 4.0, 45.6, 90.7, 135.9 at t = 0, 100, 200, 300.
- (b) Fraction within 10 sites of the centre at t = 100, 200, 300: uniform coin 0.103, 0.051, 0.034; mass kink 0.471, 0.471, 0.471.
- (c) Scalar self-coupling θₓ = θ₀ − g·ψ̄ψ, with ψ̄ψ = 2 Re(R̄L), θ₀ = 0.2, width 5, total weight 1:

  | g | kept at t = 100 | 300 | 600 | width at 600 |
  |---|---|---|---|---|
  | 0 | 0.171 | 0.056 | 0.028 | 226.5 |
  | 1 | 0.383 | 0.447 | 0.438 | 106.5 |
  | 2 | 0.811 | 0.757 | 0.779 | 92.1 |

  The width still grows at g = 2 because a part of the weight is shed at the start; the core stays.
- (c2) With momentum 0.05 per site: free, the peak keeps 0.207, 0.070, 0.036 of the weight within 10 sites at t = 100, 300, 600; with g = 2 it keeps 0.791, 0.746, 0.774 while the peak moves 23 → 71 → 141 sites. **A cluster that forms and moves** (Billy's words: "waves and clusters of activation").
- (d) The nonlinear walk keeps the strict light cone (amplitude outside |x| ≤ t: 0) and the norm (2×10⁻¹⁵).
- The exploration `scan_selftrap.py` shows trapping depends on g times the cluster's weight and on its width: small or thin clusters disperse (for example θ₀ = 0.05, width 2: no trapping for any g tried). That threshold is itself a testable prediction.

**What it settles.** Q2 is not met by any linear member of the family; it is met by a confining structure or by a self-coupling. The self-coupling version is the one that gives clusters that both form and move.

### W-5. The loop turning (Q7)

**Statement.** On an annulus (reality's level, R4(c)) with a rotation-invariant law:
- (a) **A circulating mode persists.** Modes ψ ∝ e^{imθ} carry angular momentum m; for a unitary rotation-invariant law, angular momentum is conserved (Noether), so circulation does not decay. For the dissipative telegraph law it decays unless driven (D3 §1 item 4 needed an explicit loop bias).
- (b) **Without an enclosed flux, nothing picks a sense.** The modes m and −m are degenerate, by reflection symmetry.
- (c) **An enclosed flux picks the sense.** With link phase qΦ/N, the levels become E_n(Φ) = E((2πn + qΦ)/N): the degeneracy splits, and the lowest level carries the current I = −∂E₀/∂Φ, odd in Φ and periodic with period 2π/q (Byers and Yang 1961; Büttiker, Imry and Landauer 1983, both resolved, content from memory).
- (d) **Only low-lying waves circulate.** A wave with equal weight on every mode has Σ_n v(k_n + qΦ/N) = 0 (the group velocity integrates to zero over the band), so it gets no net circulation. The current survives only while the occupation resolves the level spacing.
- (e) **"Cycles of cycles."** A wave made of several m has a carrier (phase velocity) and an envelope (group velocity) that turn at different rates, so it shows a fast cycle inside a slow one. [READING] This is one exact object for "mini cycles and super cycles"; it is not claimed as his meaning.

**Checks** (`out_check2b.txt`, `out_check2.txt`).
- (c) Tight-binding ring, N = 64: I = −2.4×10⁻⁴, −7.3×10⁻⁴, −1.46×10⁻³ at Φ = 0.5, 1.5, 3.0; it jumps from −1.53×10⁻³ to +1.53×10⁻³ across Φ = π; I(Φ + 2π) = I(Φ); I(−Φ) = −I(Φ).
- Dirac walk: the lowest positive mode's chirality current equals its group velocity exactly (for example −0.05045 at Φ = 1) and changes sign with Φ.
- (d) Thermal current at Φ = 1: −4.8×10⁻⁴ at β = 1000, −6.4×10⁻⁷ at β = 100, and zero to rounding at β = 10 and 1. A wave started at one site: time-averaged circulation ≤ 1.4×10⁻⁴ for every Φ (check 2(e)).
- Size: N²·I → −π at Φ = π/2 (N = 16 to 1024): the ground current falls as 1/N² at a quadratic band bottom (as 1/N for a linear band).

**What it settles.**
- A wave law can carry a lasting turn round the loop; a dot law under P-Sig cannot (Theorem C).
- The order can set the sense of the turn with no contact, through the enclosed flux, but only for waves that some process settles into low modes.
- [READING, a conditional prediction] On an annulus whose circumference grows exponentially toward the material (Q12), the flux-driven turn is strong near A's level and fades toward the material.

### W-6. The order acting with no contact (Q8)

**Premises, named.**
- **P-U1.** Reality's wave carries a conserved U(1) charge q and couples minimally: p → p − qa, i∂ₜ → i∂ₜ − qa₀.
- **P-Flux.** The order holds a flux Φ = ∫_K b (b the magnetic field on the slice, a scalar in 2+1), with b = 0 in reality.
- **P-CS** (alternative to P-Flux). Reality's gauge field has a Chern-Simons term at level κ.

**Statement.**
- (a) **Electric route (R8).** Under P-U1 the order's charge Q enters as a₀, with ∇·E = ρ, so in 2+1 the wave feels the force of E = (Q/2πr) r̂ + …. On a circle round the order a₀ is constant, so this route gives a force, not a loop phase. Content is unchanged from R8.
- (b) **Magnetic route, Aharonov-Bohm.** Under P-U1 and P-Flux, for every closed loop γ in reality winding once round the order, ∮_γ a = Φ (Stokes). The wave's evolution in reality depends on Φ, and only through exp(iqΦ). Two parts of a wave that pass on either side of the order and recombine differ in phase by qΦ; on a ring, the spectrum depends on qΦ mod 2π.
- (c) **No dot model can show this.** Any dynamics of point positions (or of a density over positions) whose rule at a point depends on the gauge field only through gauge-invariant quantities at that point is independent of Φ.
- (d) **Chern-Simons makes R8's charge the flux.** Under P-CS with no Maxwell term, the field equations are (κ/2)ε^{μνλ}f_{νλ} = j^μ. The time component reads κb = ρ. So in reality, where ρ = 0 and j = 0, the field strength vanishes entirely, and every loop enclosing the order has holonomy exp(iqQ/κ), with Q the order's Gauss charge. The order's total acts on reality by holonomy alone, exactly, and nothing crosses.
- (e) **No signal.** The holonomy on γ changes only when charge crosses γ: under P-CS, d/dt ∮_γ a = −∮_γ e·dl = −(1/κ)·(current across γ), the analogue of R8(c). Under Maxwell, Faraday's law gives the same: the flux through γ changes only through the field on γ, which is fixed by data and sources in reality (R8(d)). By P-Det the order's own part has nothing that can be set.
- (f) **Finite speed of the effect itself.** A wave cannot feel Φ until it has gone round both sides of the order: before that, its support lies in a simply connected part of reality, where a can be gauged to zero.

**Proof.**
- (b) In reality b = 0, so on any simply connected patch a = ∇χ with χ = Φθ/2π. The gauge transformation ψ → e^{−iqχ}ψ removes a locally, but χ is multivalued: going round once changes it by Φ. So the map is single-valued only when qΦ ∈ 2πZ. For other Φ the problem with flux is not equivalent to the problem without it, and the difference is exactly the boundary condition ψ(θ + 2π) = e^{iqΦ}ψ(θ) in the gauge a = 0 (Aharonov and Bohm 1959; Wu and Yang 1975 for the holonomy formulation, abstracts and memory).
- (c) A local gauge-invariant function of a and its derivatives at a point is a function of the field strength and its derivatives there (memory: the standard result that local gauge invariants are built from curvature). The field strength is zero throughout reality, so each step of such a rule is the same as for Φ = 0, and so is every trajectory or density built from those steps. The Lorentz force q(E + v×B) is the classical case. What a wave has and a dot does not is a phase that is compared between different paths round the hole: the holonomy is gauge invariant but not local.
- (d) Vary the Chern-Simons action (κ/2)ε^{μνλ}a_μ∂_νa_λ − a_μj^μ (Deser, Jackiw and Templeton 1982; Dunne, "Aspects of Chern-Simons theory", 1999; abstracts and memory). This is also how flux is attached to charge to make anyons (Wilczek 1982).
- (e) As stated. (f) The walk's support after t steps from one cell is an arc of 2t + 1 cells; it is simply connected while 2t + 1 ≤ N − 1 on a ring of N cells. ∎

**Checks** (`out_check2.txt`). Dirac walk on a ring, N = 64, θ = 0.3, link phase qΦ/N.
- (f) For Φ = 0.5, 1, π/2, 2: the largest difference in any site probability from Φ = 0 is ≤ 1.2×10⁻¹⁵ for t < 32, and the first difference above 10⁻⁹ is at step 33. For Φ = π, at step 34 (the first meeting site carries a parity cancellation).
- (b) Periodicity: q = 1, Φ against Φ + 2π: max difference 4×10⁻¹⁵; q = 2, Φ against Φ + π: 1.1×10⁻¹⁴; q = 1, Φ against Φ + π: 0.144 (not a period). Time-averaged probability at the far site: 0.0193 at Φ = 0, 0.0154 at π/2, 0.0120 at π, back to 0.0193 at 2π.
- (c) The dot model: the same walk with the position read at every step (each site keeps its 2×2 coin state; coherences between sites are erased). Largest difference between Φ = 0 and Φ = 1.3 over 200 steps: 5×10⁻¹⁶.
- Spectrum: the quasi-energy sets at Φ = 0.3 and 0.3 + 2π are identical; the n = ±3 pair splits by 6.4×10⁻³ at Φ = 0.3 (0 at Φ = 0).

**What it settles, exactly.**
- AB applies to reality's annulus with the order's content as the enclosed flux **if and only if** the content couples as flux (P-Flux), which follows from R8's charge under P-CS. Under Maxwell alone (R8 as written) the order's charge gives the electric route only.
- It predicts that everything reality's waves show depends on the order's enclosed total only through qΦ mod 2π: interference shifts, level splittings, and the sense of the lowest circulation, with no field in reality.
- A point-occupancy model with local gauge-invariant rules cannot produce any of it. A dot model can imitate the effect only by adding a term whose value is the loop total, placed on the dots by hand; such a term acts at once on dots that have not gone round, which (f) rules out for the wave. That difference is testable (section 4).
- Experimental standing in physics: Tonomura et al. 1986 (abstract) observed the AB phase with the magnetic field fully shielded from the electron wave.

### W-7. Persuasion with amplitudes (Q9)

**Statement.** Let a cell's signal be a state ρ_f depending on the factspace value f, drawn with probability p_f.
- (a) The information any reading of the signal can give about F is at most χ = S(Σp_fρ_f) − Σp_f S(ρ_f) (Holevo, memory; 1973 paper not found in OpenAlex).
- (b) χ does not increase under any channel (monotonicity of relative entropy under completely positive maps; Lindblad 1975, resolved, memory). So R7(a) holds: what a cell passes on is at most what it took in.
- (c) If ρ_f does not depend on f, χ = 0: a constant signal is noise, however large its amplitude (R7(a), (b)). Scaling and rephasing an amplitude leave ρ unchanged.
- (d) R7(c) (two-way flow needs both persuadable) and R7(d) (perceived persuadability, Bayes) carry over unchanged; nothing in the wave picture adds or removes them.

**Checks** (`out_check4.txt`): χ = 0 for a constant signal; 1 bit for orthogonal states; 0.601 for |0⟩, |+⟩. Under dephasing 0.3, 0.6, 0.9: χ = 0.407, 0.339, 0.313; under depolarising: 0.205, 0.060, 0.004. ρ unchanged by multiplying the amplitude by 5e^{1.1i} and renormalising (10⁻¹⁶). Best projective reading of |0⟩, |+⟩: 0.399 bits ≤ χ.

**What is new.** Two signals that each carry information can cancel when combined coherently (interference). So in a wave picture persuasion is not additive. That is a difference from a density picture, and a test of it is the interference test of section 4.

### W-8. Memory and information (Q6, and the open premise of R5 and R6)

**Statement.** A unitary law (linear walk, any unitary QCA) is a bijection on states, so it preserves all information: R5(b)'s "inevitable complexity" and R6(a)'s "the inside never forgets" hold for it. The walk's two components carry the direction of motion from one moment to the next (the quantum analogue of the Goldstein-Kac persistent walk), which is memory across moments. The nonlinear walk of W-4(c) is invertible step by step (the coin angle at a site depends only on |ψ| there, which the coin does not change for ψ†ψ coupling; for the ψ̄ψ coupling invertibility is not proved here). The telegraph law is dissipative and forgets.

**Proof.** Unitarity. For the ψ†ψ coupling: the coin preserves |R|² + |L|² at each site, so the angle can be recomputed after the inverse shift. ∎

---

## 3. Candidates against Q1 to Q12

C1 Klein-Gordon. C2 telegraph / damped wave (classical density, D3). C3 linear Dirac equation / Dirac quantum walk, gauge coupled. C4 nonlinear (scalar self-coupled) Dirac walk, gauge coupled, read as a mean-field activation amplitude. "Met" means proved or checked here, with the premise named where there is one.

| Q | C1 Klein-Gordon | C2 Telegraph | C3 Linear Dirac walk | C4 Nonlinear Dirac walk |
|---|---|---|---|---|
| Q1 no dots | Met: a field | Met: a field | Met | Met |
| Q2 clusters form and move | Fails: free packets spread (as W-4(a)) | Fails without drive: diffuses inside its cone | **Fails** (W-4(a), check 3(a)); held only by a built-in structure (W-4(b)) | **Met numerically** (check 3(c), (c2)); proved only for special continuum cases |
| Q3 each cell holds an amplitude | Partly: needs φ and ∂ₜφ per cell | **Fails**: density and flux, no phase | Met: a two-component amplitude per cell | Met |
| Q4 waves outside, order acts by constraint only | Met with a boundary condition at the edge of the order | Met with a boundary condition | Met with a boundary condition (P-Edge, below); the order enters only as a₀ and holonomy | Same as C3 |
| Q5 finite speed in reality's own time | Met (W-1(b)) | Met (D3) | Met: strict cone (W-2(a)); not on the level's own metric (W-3(a)) | Met (check 3(d)) |
| Q6 memory | Met: second order in time | Partial: persistence of heading, but forgets (dissipative) | Met: unitary (W-8) | Met for ψ†ψ coupling; open for ψ̄ψ |
| Q7 the loop turns | Circulating modes persist; sense needs flux and settling | Only with an imposed bias (D3) | Circulation conserved (W-5(a)); sense set by flux for low modes (W-5(c), (d)) | Same as C3; whether clusters circulate as units is untested |
| Q8 first-order action, no contact | Electric route met; AB met under P-U1 + P-Flux or P-CS | Electric route only; **AB impossible** (no phase, W-6(c)) | Both routes (W-6) under P-U1 and P-Flux or P-CS | Same as C3 (gauge coupling is unaffected by the self-coupling) |
| Q9 persuasion bounds | Compatible | R7 as is | Met in Holevo form (W-7) | Met as for C3, for the mean-field reading |
| Q10 probability readable | **Fails**: density of both signs (W-1(b)) | Met: a density | Met: Born density, causal current | Met as share of weight; not as single-particle Born probability (Gisin 1990) |
| Q11 ML-testable | Testable but no likelihood (no probability) | Met: a likelihood | Met: Born likelihood; parameters θ, q, Φ; the fully read walk is a nested classical model (check 2(c)) | Met: same, plus g |
| Q12 de Sitter levels, exponential room | Geometry is an input, not produced | Same | Same; on the level's own metric Q7 fails (W-3(a)); on the exponential room free waves drain to the material (W-3(b)) | Same; the self-coupling is what holds clusters against that drain |

**Premise P-Edge (needed for Q4 in every column).** The wave must not enter the order, except as R2(b) and R8(b) allow (reality's content enters and is registered). Two exact options: a reflecting edge (for Dirac, the MIT-bag condition, which makes the normal current zero at the edge, memory), or a one-way absorbing edge, where weight that reaches the order is registered there and never returns. The holonomy results of W-6 hold for either. Which one is his to rule.

---

## 4. What a test on data would have to show

**Test A, the holonomy test: separates every phase-bearing candidate (C3, C4) from every density or dot model (C2, the present law).** It needs:
1. a loop-shaped population (states arranged round the exchange loop), with a quantity that plays the role of the order's enclosed total;
2. a response that depends on that total **periodically**, with the same response at total Φ and Φ + 2π/q;
3. **onset timing:** the dependence must be absent until activity has had time to go round both sides of the loop, and present after (W-6(f), check 2(a)). A density or dot model can mimic a loop-total effect only by a term that acts on each dot at once (W-6(c)); such a term shows up before the wave could have gone round. Absence before and presence after, with periodicity, is a signature no local dot model has.

**Test B, interference: separates C3/C4 from C2.** The law of total probability fails when an intermediate state is not read: P(B) ≠ Σ_a P(a)P(B | a). Sharper versions:
- Sorkin's hierarchy (Sorkin 1994): second-order interference non-zero and third-order zero is the quantum signature; a density has zero second-order interference.
- Leggett-Garg (1985): a combination K₃ of two-time correlations exceeds 1 only if the system is not a classical density read without disturbance.

**Test C, clusters: separates C4 from C3.** Clusters whose width stays bounded while they move, with a size threshold below which they disperse (W-4, `scan_selftrap.py`). A linear wave predicts spreading for every cluster.

**Test D, probabilities: separates C1 from the rest.** C1 gives no probabilities to fit.

**Can social or cognitive data show A or B?**
- **B, partly, and it is contested.** Question-order effects satisfy a parameter-free equality predicted by quantum projection models (Wang, Solloway, Shiffrin and Busemeyer 2014, abstract read). Leggett-Garg violations have been reported in bistable perception (Zhan, Khrennikov and Zhu 2024, abstract read; proposed by Atmanspacher and Filk 2010, abstract). The standing objection is that people cannot be read without being disturbed, and a classical Markov model with disturbance can produce the same violations (D3 §2.4 and S5 found the same). So B in human data does not by itself prove amplitudes.
- **A, not that I found.** No data set I know of places a population on a loop and varies an enclosed total. Test A could be designed: its onset-timing clause is what makes it immune to the disturbance objection, because a dot model's imitation term would act before activity could have gone round.

---

## 5. Verdict for the family

**Proved.**
- Klein-Gordon cannot be the wave: no readable probability (Q10).
- The telegraph equation cannot be the wave Billy asked for: no amplitude (Q3) and no holonomy (Q8b).
- The linear Dirac walk meets Q1, Q3, Q5, Q6, Q10, Q11 and both halves of Q8 (the second under a premise), and fails Q2.
- No wave on the level's own de Sitter causal structure turns the loop (Q7); a wave can carry a lasting turn when it runs in reality's own time.
- **No point-occupancy law with local gauge-invariant rules can be moved by the order's enclosed total; a phase-bearing wave can, with zero field in reality and with no effect until it has gone round.** This is the exact sense in which "waves, not dots" is not decoration: it is the only family in which the order acts at first order through Stokes alone.

**Conditional.** One candidate meets all twelve: **C4, a gauge-coupled Dirac quantum walk with a scalar self-coupling, read as a mean-field activation amplitude, running in reality's own time on the annulus**, on these premises:
1. **P-Sig′** (already proposed in DECISION-FIXED-CELLS): influence in reality runs in its own time.
2. **P-U1**: activation carries a conserved charge and couples minimally.
3. **P-Flux or P-CS**: the order's content couples as enclosed flux. P-CS derives this from R8's Gauss charge.
4. **P-Edge**: reflecting or one-way absorbing edge at the order.
5. **P-Room**: the space metric on the level (W-3(b) used dt² + cosh²t dθ²).
6. **P-Settle**, only for the order to choose the sense of the turn: a process that settles waves into low modes.
7. **The mean-field reading** of the amplitude (forced by Gisin 1990 for any nonlinear member).

**Not proved, and open.**
- Stability of moving self-trapped clusters on the walk (numerics only).
- Whether self-trapped clusters themselves circulate round the annulus.
- Whether any data can show Test A.

**What this does not settle.** Whether reality is in fact like this. That is Test A or B on data, through the ml-pipeline gates.

---

## 6. Sources

DOIs and arXiv ids were resolved live in OpenAlex on 2026-11-09 (resolve_references; exact match unless noted). "Abstract" means the OpenAlex abstract was read this session. "Memory" means the content was not checked this session.

| Source | Id | Read |
|---|---|---|
| D. A. Meyer, "From quantum cellular automata to quantum lattice gases", J. Stat. Phys. 85 (1996) 551 | 10.1007/BF02199356 | memory (resolved) |
| I. Bialynicki-Birula, "Weyl, Dirac, and Maxwell equations on a lattice as unitary cellular automata", Phys. Rev. D 49 (1994) 6920 | 10.1103/PhysRevD.49.6920 | memory (resolved) |
| F. W. Strauch, "Relativistic quantum walks", Phys. Rev. A 73 (2006) 054302 | 10.1103/PhysRevA.73.054302 | memory (resolved) |
| P. Arrighi, V. Nesme, M. Forets, "The Dirac equation as a quantum walk: higher dimensions, observational convergence", J. Phys. A 47 (2014) 465302 | 10.1088/1751-8113/47/46/465302 | abstract |
| A. Bisio, G. M. D'Ariano, A. Tosini, "Quantum field as a quantum cellular automaton: the Dirac free evolution in one dimension", Ann. Phys. 354 (2015) 244 | 10.1016/j.aop.2014.12.016 | memory (resolved) |
| B. Schumacher, R. F. Werner, "Reversible quantum cellular automata" (2004) | arXiv:quant-ph/0405174 | memory (resolved) |
| P. Arrighi, V. Nesme, R. Werner, "Unitarity plus causality implies localizability", J. Comput. Syst. Sci. 77 (2011) 372 | 10.1016/j.jcss.2010.05.004 | memory (resolved) |
| T. Farrelly, "A review of quantum cellular automata", Quantum 4 (2020) 368 | 10.22331/q-2020-11-30-368 | memory (resolved) |
| P. Arnault, F. Debbasch, "Quantum walks and discrete gauge theories", Phys. Rev. A 93 (2016) 052301 | 10.1103/PhysRevA.93.052301 | memory (resolved) |
| B. Thaller, *The Dirac Equation*, Springer 1992 | 10.1007/978-3-662-02753-0 | memory (resolved) |
| Y. Aharonov, D. Bohm, "Significance of electromagnetic potentials in the quantum theory", Phys. Rev. 115 (1959) 485 | 10.1103/PhysRev.115.485 | memory (resolved) |
| T. T. Wu, C. N. Yang, "Concept of nonintegrable phase factors and global formulation of gauge fields", Phys. Rev. D 12 (1975) 3845 | 10.1103/PhysRevD.12.3845 | memory (resolved) |
| A. Tonomura et al., "Evidence for Aharonov-Bohm effect with magnetic field completely shielded from electron wave", PRL 56 (1986) 792 | 10.1103/PhysRevLett.56.792 | title and record (resolved); content memory |
| N. Byers, C. N. Yang, PRL 7 (1961) 46 | 10.1103/PhysRevLett.7.46 | memory (resolved) |
| M. Büttiker, Y. Imry, R. Landauer, "Josephson behavior in small normal one-dimensional rings", Phys. Lett. A 96 (1983) 365 | 10.1016/0375-9601(83)90011-7 | memory (resolved) |
| S. Deser, R. Jackiw, S. Templeton, "Topologically massive gauge theories", Ann. Phys. 140 (1982) 372 | 10.1016/0003-4916(82)90164-6 | memory (resolved) |
| G. V. Dunne, "Aspects of Chern-Simons theory" (Les Houches 1998) | arXiv:hep-th/9902115 | memory (OpenAlex match "uncertain", to a Springer chapter whose open copy is this arXiv id) |
| F. Wilczek, "Quantum mechanics of fractional-spin particles", PRL 49 (1982) 957 | 10.1103/PhysRevLett.49.957 | memory (resolved) |
| R. Jackiw, C. Rebbi, "Solitons with fermion number ½", Phys. Rev. D 13 (1976) 3398 | 10.1103/PhysRevD.13.3398 | memory (resolved) |
| C.-W. Lee, P. Kurzyński, H. Nha, "Quantum walk as a simulator of nonlinear dynamics: nonlinear Dirac equation and solitons", Phys. Rev. A 92 (2015) 052336 | 10.1103/PhysRevA.92.052336 | abstract |
| C. Navarrete-Benlloch, A. Pérez, E. Roldán, "Nonlinear optical Galton board", Phys. Rev. A 75 (2007) 062333 | 10.1103/PhysRevA.75.062333 | memory (resolved) |
| E. A. Kuznetsov, A. V. Mikhailov, integrability of the classical massive Thirring model, Theor. Math. Phys. (1977) | not found in OpenAlex | memory |
| N. Boussaïd, A. Comech, *Nonlinear Dirac Equation: Spectral Stability of Solitary Waves*, AMS (2019) | not found in OpenAlex | memory |
| N. Gisin, "Weinberg's non-linear quantum mechanics and supraluminal communications", Phys. Lett. A 143 (1990) 1 | 10.1016/0375-9601(90)90786-N | memory (resolved) |
| J. Polchinski, "Weinberg's nonlinear quantum mechanics and the Einstein-Podolsky-Rosen paradox", PRL 66 (1991) 397 | 10.1103/PhysRevLett.66.397 | memory (resolved) |
| G. Lindblad, "Completely positive maps and entropy inequalities", Commun. Math. Phys. 40 (1975) 147 | 10.1007/BF01609396 | memory (resolved) |
| A. S. Holevo, bound on transmitted information (1973) | not found in OpenAlex | memory |
| R. D. Sorkin, "Quantum mechanics as quantum measure theory", Mod. Phys. Lett. A 9 (1994) 3119 | 10.1142/S021773239400294X | memory (resolved) |
| A. J. Leggett, A. Garg, "Quantum mechanics versus macroscopic realism: is the flux there when nobody looks?", PRL 54 (1985) 857 | 10.1103/PhysRevLett.54.857 | memory (resolved) |
| Z. Wang, T. Solloway, R. M. Shiffrin, J. R. Busemeyer, "Context effects produced by question orders reveal quantum nature of human judgments", PNAS 111 (2014) 9431 | 10.1073/pnas.1407756111 | abstract (via S5 and D3); resolved |
| H. Atmanspacher, T. Filk, "A proposed test of temporal nonlocality in bistable perception", J. Math. Psych. 54 (2010) 314 | 10.1016/j.jmp.2009.12.001 | memory (resolved) |
| L. Zhan, A. Khrennikov, Y. Zhu, "Violation of Leggett-Garg inequality in perceiving cup-like objects and cognitive contextuality", Entropy 26 (2024) 950 | 10.3390/e26110950 | abstract |
| Domain-of-dependence theorem for symmetric hyperbolic systems; Kato's theorem on embedded eigenvalues; the RAGE theorem; "local gauge invariants are functions of curvature" | textbook results | memory |
| Within this repo: THE-THREAD-PROVED.md, DECISION-FIXED-CELLS.md, SIMULATION-RESULT.md, THE-SPACE.md §1–3, D3-finite-speed-waves.md §1–2, SYNTHESIS.md item 8 | local files | full (THE-THREAD-PROVED, DECISION, SIMULATION-RESULT); relevant sections (the rest) |

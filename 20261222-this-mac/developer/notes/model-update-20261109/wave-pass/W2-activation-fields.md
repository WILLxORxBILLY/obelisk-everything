# W2. Classical activation fields as the law of the expression space

Agent-written 2026-11-09 (CST), strand W2 of the wave pass. Brief: `notes/model-update-20261109/wave-pass/BRIEF.md`, including its section 4 (H-M), added 10:48 CST.

**The question.** Do classical activation fields, meaning waves and clusters of activation that carry no phase, give a law for reality (the outside of the cone) that meets Q1 to Q12? Each candidate is proved or refuted below.

**Checks.** All checks are in `notes/model-update-20261109/wave-pass/code/W2/`. They use the standard library only and run as `python3 -E -s -B <file>`. Each output is saved beside its script as `<file>.out`. They are:
- `check_speed.py`;
- `check_wave_reduction.py`;
- `check_reentry_gh.py`;
- `check_barkley_ring.py`;
- `check_bump_memory.py`;
- `check_ab.py`;
- `check_threshold_contagion.py`;
- `check_meld.py`.

Nothing was fitted, no data set was used, and nothing was committed. One paper PDF (Bressloff's accepted manuscript, from the Imperial College repository) was saved to the scratchpad so it could be read; it is not in the repository.

## 1. Answer

1. **There is a classical activation field that meets Q1, Q2, Q4, Q5, Q6, Q7, Q8 (by the Gauss route), Q9 and Q11.** It is the neural field with distance-dependent propagation delay (Bressloff 2012, eq. 2.50), or its discrete form, the threshold (excitable) cellular automaton. It is placed on reality's annulus round the cone and driven by the order's Gauss field.
2. **The standard neural fields fail Q5** (Amari 1977, Wilson and Cowan 1973). Their kernels act at once, so a change anywhere is felt at once everywhere the kernel reaches (Theorem W2-1). Even a kernel of compact support gives only a soft, leaky cone. The front speed of the Amari field, c = (σ/2κ)(1 − 2κ), has no upper bound as the threshold κ goes to 0.
3. **A propagation delay d(x, y)/v gives an exact, strict light cone of speed v on any domain with a distance.** That includes the flat annulus and the hyperbolic funnel (Theorem W2-2).
   - In one space dimension the delayed field is exactly a damped wave equation of speed v (Theorem W2-3).
   - In two dimensions the Jirsa and Haken style wave equation is only a long-wavelength approximation. Its own cone has speed √(3/2)·v, about 22% faster than the delay it approximates. So in two dimensions the delay equation itself, not the wave equation, is the form that keeps the cone.
4. **Diffusive excitable media keep no strict cone.** These are the FitzHugh-Nagumo and Barkley reaction-diffusion models. The discrete excitable medium (Greenberg and Hastings 1978) keeps one exactly, at one cell per step.
5. **The loop can turn (Q7), under exact conditions.**
   - On a ring of circumference L, a pulse circulates for ever if and only if L is at least the wavelength λ, the speed times the time a cell stays unavailable. Its period is then L/c. This is Wiener and Rosenblueth's condition, proved exactly here for the discrete medium (Theorem W2-4).
   - Round a hole in a two-dimensional sheet, the period is max(hole loop, λ)/c. Checked: the period equals the hole's loop length whenever that is at least λ = 14, and is λ when the loop is shorter.
   - In the continuous Barkley model the threshold lies between L = 8.75 and 9, and the speed falls as the period shortens, from 3.70 to 2.81.
6. **"Cycles of cycles" are not automatic.**
   - m pulses on one ring give only harmonics, with period L/(mc), and need gaps of at least λ.
   - Slower super-cycles come from loops of different length, such as different levels or depths, with different periods. Coupled strongly, the fastest source takes over: checked, a funnel whose waist is 12 settled at the minimal period 8. So distinct cycles of cycles need weak coupling between levels, or a meandering spiral, which has two frequencies (Barkley 1994).
7. **The direction of turning is not set by any of these laws.** Each law is symmetric under reflection, so both directions solve it. The order of the compass (outer, input, inner, output) needs one of two things:
   - a chiral term in the law, such as an offset kernel (Zhang 1996);
   - a lean in the order's Gauss field that itself turns. Checked: a lean of strength 0.3 or 0.6 turning 30° per step carries a cluster all the way round, and one of strength 0.1 does not.
8. **Q8 by constraint: yes. Aharonov-Bohm: no.**
   - A classical field can feel the order's content through R8's Gauss field, which is itself classical. The total Q is the uniform term on every loop: it changes the medium's excitability and so whether the loop can turn at all. The lean p places and moves clusters.
   - A phaseless field cannot feel an Aharonov-Bohm flux, one that leaves no field strength in reality (Theorem W2-5). Checked: a phase-bearing wave on a ring with half a flux quantum gives exactly zero at the far side (0.000000), the same in two gauges. The best real-valued attempt gives answers that differ between two gauges carrying the same flux (difference 3.9×10⁻³), so it reads the gauge, not the flux.
9. **Memory (Q6) is a theorem for bumps.** A bump on the loop has a zero eigenvalue, from translation invariance (Bressloff eq. 4.13), so it holds its place with no input. Checked: unchanged for 40 time units. Delays and refractoriness add more memory, of the recent past.
10. **The family fails Q10 in the strong sense, and Q3 if "amplitude" means a complex amplitude.**
    - Probability is readable only by a stated readout, such as normalised activity, or as the law of a stochastic neural field. It is never the square of an amplitude, and there is no interference.
    - Q12 is met only after a premise on the domain (P-Dom, §2.6). A wave that uses a de Sitter level's own light cones covers less than 90° in all its future, which is Theorem C again. So the field must run in reality's own clock on a Riemannian annulus. On the hyperbolic funnel the room grows exponentially, as Q12 says.
11. **H-M (imitation travels as waves and clusters) is proved conditional.**
    - Imitation by threshold is exactly a Heaviside neural field on the contact graph with a one-step delay (Theorem W2-6). It carries travelling fronts at a strict finite speed, and pulses when cells tire.
    - It does so only when four conditions hold:
      - (a) the seed exceeds a minimum: a 3×3 seed spreads and a 2×2 seed does not;
      - (b) contacts are clustered and low-dimensional: on a random graph of the same degree, the same local seed dies (Centola and Macy 2007);
      - (c) cells stay lit long enough: pulses need at least 3 steps lit at threshold 3;
      - (d) room does not grow exponentially in the direction of travel (Morris 2000). Checked: in the funnel it spreads only toward the waist, never toward more room.
    - Stationary clusters need inhibition at long range as well as imitation at short range.
    - Copying of units (memetics, simple contagion) gives pulled fronts that any seed starts and that long ties speed up. On a random graph that is not a wave in any low-dimensional space.
    - A data test tells the two readings apart (§4).
12. **Moments, not time (brief §5).** Every speed and rate here is per moment of the unnamed index: v is cells (or lengths) per moment, and periods are counted in moments. Speeds in calendar units are data that a stated moment index would convert. One result turns on whether moments are continuous or discrete. With discrete moments, even an instantaneous kernel of compact support has a strict cone, of one kernel radius per moment (W2-1(b) needs the limit dt → 0). With discrete moments, the threshold medium C5 is exact as it stands.
13. **Levin's "mind meld" is a second mode of coupling in this family, distinct from persuasion (W2-9).**
    - It is diffusive (gap-junction, cable) coupling: each cell feels the sum of its differences from its neighbours, with no sender label.
    - A cluster melds into one unit when every transverse mode of the coupling is stable (Pecora and Carroll 1998). That bounds the size of a melded cluster on a chain or ring by an eigenratio (Barahona and Pecora 2002, eq. 1). Checked: chaotic cells on a ring meld up to 5 and never at 6. The cited Rössler figure gives up to 19.
    - Inside a melded unit, the fact that something happened is kept, and grows, while who did it is erased at a computable rate. Checked: the ratio falls by 0.461 per moment, to 3×10⁻¹⁰ after 30 moments.
    - With continuous moments the cable term has no strict cone. So the meld meets Q5 only with discrete moments or with a delay.

## 2. Theorems and derivations

Notation: u(x, t) is activation; F is the firing-rate function (sigmoid, or Heaviside H(u − κ) with threshold κ); w is the connection kernel; d is the distance on the domain.

### W2-1. Fields with instantaneous kernels have no finite speed

**Statement.** Take u_t = −u + ∫ w(x − y) F(u(y, t)) dy + I(x, t), with F strictly increasing and w continuous. Let two solutions start from data that differ only on a set B, with ũ₀ ≥ u₀ and strict inequality on B.
- (a) At any x where w(x − ·) is single-signed and nonzero on B, δ = ũ − u satisfies ∂_t δ(x, 0) ≠ 0, so δ(x, t) ≠ 0 for all small t > 0, however far x is from B. For exponential, Gaussian or Mexican-hat kernels this holds at every x.
- (b) If w has compact support of radius s and F is analytic, then at distance between (n−1)s and ns, δ(x, t) has the leading term C tⁿ/n!, which is generically nonzero. So δ is nonzero at every t > 0 except isolated times. There is no strict cone, only an effective cone with super-exponentially small leakage, as in Lieb-Robinson bounds.
- (c) For the Heaviside field with w = (1/2σ)e^(−|x|/σ), the front speed is c = (σ/2κ)(1 − 2κ) for κ < 1/2 (Bressloff 2012, eq. 3.6). It is unbounded as κ → 0, so the law fixes no speed limit.

**Proof.**
- (a) Differentiate at t = 0: ∂_t δ(x, 0) = −δ(x, 0) + ∫_B w(x − y)[F(ũ₀) − F(u₀)] dy. The first term is 0 off B; the integral is nonzero by the sign assumptions.
- (b) δ solves a linear Volterra equation whose kernel spreads support by s per iteration. The n-th Picard term is the first that reaches distance ns, with coefficient tⁿ/n! times an n-fold convolution, which is generically nonzero.
- (c) Bressloff 2012 §3.1, eqs. 3.3 to 3.6 (read in full).
∎

**Check** (`check_speed.out`). Ring of circumference 20, kick at one site, difference measured at distance 5:
- exponential kernel: nonzero at the first step (t = 0.05 with dt = 0.05; t = 0.02 with dt = 0.02), size about 10⁻⁸;
- compact kernel of radius 1: arrival at 5 to 6 Euler steps, that is at t = 0.25, 0.10 and 0.06 as dt shrinks. The "speed" is an artefact of the time step and goes to infinity as dt → 0;
- front speed c(κ) = 0.25, 1.5, 4, 49 and 499 at κ = 0.4, 0.2, 0.1, 0.01 and 0.001.

### W2-2. A propagation delay gives a strict light cone

**Statement.** The field is u_t(x, t) = −u + ∫ w(x, y) F(u(y, t − d(x, y)/v)) dy + I(x, t) (Bressloff eq. 2.50 with d = |x − y|). It is posed on any domain with a distance d obeying the triangle inequality, with F Lipschitz and w integrable. Suppose two solutions:
- share their history for t < 0;
- differ at t = 0 only on a set B;
- have inputs that differ only inside J⁺(B) = {(x, t) : t ≥ d(x, B)/v}.

Then they are identical outside J⁺(B). Influence travels at speed at most v, strictly.

**Proof.**
- Let Ω = {(x, t) : 0 ≤ t < d(x, B)/v}. For (x, t) ∈ Ω, every point the integral reads, (y, t − d(x, y)/v), lies in Ω or in the shared past. Suppose instead t − d(x, y)/v ≥ d(y, B)/v. Then t ≥ (d(x, y) + d(y, B))/v ≥ d(x, B)/v, a contradiction.
- So on Ω, δ obeys δ_t = −δ + ∫ w [F(ũ) − F(u)] dy, a closed system with zero data.
- Put m(t) = sup{|δ(x, s)| : (x, s) ∈ Ω, s ≤ t}. Then m(t) ≤ (1 + L_F‖w‖₁) ∫₀ᵗ m, so m ≡ 0 by Gronwall.
- The local term −u reaches no other place. A diffusion term would break the proof, because the Laplacian has no cone.
∎

**Consequence.** Any front or pulse of the delayed field moves at speed at most v. Reality's own clock and the speed v are the two primitives that P-Sig′ asks for (DECISION-FIXED-CELLS §2.3).

**Check** (`check_speed.out`, part (c)). Delay with v = 2:
- the difference first appears at distance 5 at t = 2.55 (dt = 0.05) and 2.52 (dt = 0.02), against the cone's 2.50;
- over the whole run, the number of site-steps with a difference outside the cone is 0.

A first version of the check had a bug: the kick was placed in the shared past. It showed 4,720 violations, and the proof's hypothesis, a shared history, located the bug.

### W2-3. The delayed field as a damped wave equation, exact in 1D, approximate in 2D

**Statement.**
- **(a) 1D.** The kernel is G(x, t) = (1/2σ) e^(−|x|/σ) δ(t − |x|/v). Its Fourier-Laplace transform is γ(γ + s)/((γ + s)² + v²k²), with γ = v/σ. So φ = G ∗ F(u) obeys exactly (∂_t + γ)²φ − v²∂_xx φ = γ(γ + ∂_t)F(u). This is a damped wave (telegraph-type) equation with characteristic speed exactly v.
- **(b) 2D.** With w(r) = e^(−r/σ)/2π, the transform is A/(A² + k²)^(3/2), with A = 1/σ + s/v (Bressloff eq. 2.60). This is not a polynomial in k, so there is no exact local equation.
  - The long-wavelength equation [(1/σ + ∂_t/v)² − (3/2)∇²] φ = F (Bressloff eq. 2.61, after Jirsa and Haken 1996) is hyperbolic. Its principal part is (1/v²)∂_tt − (3/2)∇², so its cone has speed √(3/2)·v.
  - It keeps a strict cone, but the wrong one.

**Proof.**
- (a) ∫ e^(−ikx) e^(−|x|(1/σ + s/v)) dx/(2σ) = (1/σ)·a/(a² + k²), with a = (γ + s)/v. Multiply out.
- (b) The transform is in Bressloff §2.5; the speed is read off the principal symbol.
∎

**Check** (`check_wave_reduction.out`):
- the 1D identity holds by quadrature at 12 values of (k, s), including complex s, to within 4.2×10⁻¹⁰;
- the 2D identity holds to 6 places at 6 values;
- the speed ratio is 1.2247.

### W2-4. Circulation round a hole: the Wiener-Rosenblueth condition, exactly

**Statement**, for the discrete excitable medium. States: 0 at rest, 1 excited, 2 to R+1 refractory. A resting cell is excited when a neighbour is excited.
- (a) On a ring of n cells, one pulse with a refractory wake circulates for ever if and only if n ≥ R + 2 = λ. Its period at every cell is n steps.
- (b) m pulses circulate if and only if every gap is at least λ, and the period at a cell is then n/m.
- (c) The rule is local and acts one step per time step, so all influence keeps a strict cone of one cell per step.

**Proof.**
- (a) The cell behind the pulse is refractory, so the pulse can only move forward, one cell per step. It returns to cell 0 at step n.
  - Cell 0 fired at step 0, is in states 2 to R+1 at steps 1 to R, and is at rest at step R+1.
  - So it can be excited at step n if and only if it is at rest at step n − 1, that is, if and only if n − 1 ≥ R + 1.
- (b) The same argument, applied to each gap.
- (c) This is W2-2 with distance measured in steps on the graph.
∎

**Literature.** Wiener and Rosenblueth 1946 state the continuous form: circulation round an obstacle needs its perimeter to exceed the wavelength, the speed times the refractory period (memory; the record was checked, its text was not read). Mines 1913 observed it in rings of heart muscle (memory).
- With restitution and dispersion, the speed depends on the period, so the period solves T = L/c(T). Near the minimal length the circulation becomes unstable (Courtemanche, Glass and Keener 1993, abstract). That their instability is a slow oscillation of the period, a cycle of cycles, is from memory.
- Spirals pinned to obstacles: Davidenko et al. 1992 (memory). Lim et al. 2006 (abstract) found that for obstacles of 0.6 to 2.6 mm the reentry cycle length "did not correlate significantly with obstacle size". That is the small-hole regime of the check below.

**Checks.**
- `check_reentry_gh.out`, with R = 6, so λ = 8:
  - rings of 4 to 7 cells die and rings of 8 to 12 circulate, with period equal to n;
  - on a ring of 30, m = 1, 2 and 3 pulses give periods 30, 15 and 10;
  - m = 4 (gaps of 7, under λ) loses pulses and settles at period 30, and m = 5 dies.
- Square annulus 41×41 with an h×h hole:
  - with λ = 8, the period at the hole's edge equals the hugging loop 4(h+1) for h = 1 to 13 (8, 16, …, 56);
  - with λ = 14, h = 1 (loop 8) gives period 14, which is λ, and h = 3, 5 and 9 give 16, 24 and 40. **The period is max(loop, λ).**
- Funnel (rings of n₀·2ᵏ cells):
  - waist 4 < λ dies;
  - waist 8 circulates with period 8, and the outer ring of 128 cells has period 8 too: **the waist sets the clock**;
  - waist 12 settles at period 8 = λ. A source at the fastest possible rate formed and entrained the waist.
- `check_barkley_ring.out`, the continuous Barkley model (a = 0.75, b = 0.06, ε = 0.02):
  - L = 40, 20, 12, 10 and 9 circulate, with periods 10.80, 5.55, 3.79, 3.40 and 3.20 and speeds 3.70, 3.60, 3.17, 2.94 and 2.81;
  - L ≤ 8.75 does not circulate, from this initial condition.
  - The fall in speed is the dispersion that makes T = L/c(T).

### W2-5. A field without phase cannot feel an Aharonov-Bohm flux

**Statement.** A real scalar field whose law is local and gauge invariant evolves identically for every flux Φ through the hole, provided the field strength vanishes everywhere in reality.

**Proof.**
- U(1) has no nontrivial continuous one-dimensional real representation. So a real field carries charge 0, and the coupling (∂ − iqA)u is unavailable to it.
- Any local, gauge-invariant dependence on A goes through the field strength F and its derivatives, which vanish in reality.
- The flux Φ = ∮A is a nonlocal invariant, so a local law cannot read it.
- The step goes through for a field with two real components forming a phase: that is a complex field, W1's family, or a classical field of oscillator phases (gauge-coupled oscillators). **So the dividing line is phase against no phase, not quantum against classical.**
∎

**Check** (`check_ab.out`). Ring of 24 cells, started opposite the flux:

| Φ | Phase field at the far cell | Phase field, gauge A vs B | Real cos(a)-coupled field, gauge A vs B |
|---|---|---|---|
| 0 | 0.152537 | equal | equal |
| π/2 | 0.076269 | ≤ 6×10⁻¹⁶ | 1.0×10⁻³ |
| π | 0.000000 | ≤ 6×10⁻¹⁶ | 3.9×10⁻³ |

At half a flux quantum the two routes round the hole cancel exactly at the far cell.

**What this means for Q8.** R8's channel needs only E, a field strength: the flux through every loop. A classical field can be coupled to it locally. So Q8, as R8 states it, does not require phase. Only an Aharonov-Bohm style coupling would, and R8 does not use one.

### W2-6. Imitation by threshold is a classical activation field (H-M)

**Statement.** Let a contact graph have adjacency A. A resting cell i lights at t+1 when Σ_j A_ij s_j(t) ≥ θ_i, where s_j = 1 means lit. Define u_i(t+1) = Σ_j A_ij s_j(t) and s_i = H(u_i − θ_i + ½). This is exactly Amari's field with Heaviside rate, kernel A and a delay of one step per hop.
- Adding "lit for E steps, then tired for R" gives the excitable medium of W2-4. Granovetter 1978 gives the threshold rule; Watts 2002 gives its cascade on random graphs.

**Consequences, each proved or cited.**
- **(a) Strict cone.** By W2-2, nothing spreads faster than one hop per step.
- **(b) Minimum seed.**
  - A cell next to the side of a filled k×k block in the 8-neighbour lattice has min(k, 3) lit neighbours. So at threshold 3, a block with k ≥ 3 grows and a 2×2 block cannot.
  - The general results: Morris 2000 (abstract) characterises when behaviour played by a finite set can spread to everyone. Gleeson and Cahalane 2007 show that seed size strongly changes cascades on random networks (record checked, content from memory).
- **(c) Clustering.** On a random 8-regular graph a node's neighbours share almost no other neighbours. So the cells next to a seed ball see about 1 lit neighbour each, and threshold-3 contagion dies. These are Centola and Macy's "complex contagions" (2007, memory): long ties do not carry them. Simple contagion (θ = 1) on the same random graph reaches everyone in about log n steps. That is spread, but not a wave in any low-dimensional space; it may be one in a network metric (Brockmann and Helbing 2013).
- **(d) Pulses need persistence.** With a single lit step, a threshold-3 pulse dies at once. The four cells it lights are isolated, and each has fewer than 3 lit neighbours.
- **(e) Growing room blocks spread toward more room.**
  - In the funnel, a cell in ring k+1 has one neighbour in ring k. So a fully lit ring can never light the next ring out at threshold 2. The cells in ring k−1 each have two lit children, so they light.
  - This is Morris's "low neighbour growth" condition (abstract: maximal contagion needs that the number reachable in k steps "does not grow exponentially in k").
- **(f) Stationary clusters need inhibition.** Without inhibition, threshold contagion ends in all or nothing. With excitation at short range and inhibition at long range, Amari's bumps exist when W(2Δ) = κ, and are stable when w(2Δ) < 0 (Bressloff eqs. 4.6 and 4.13).
  - [READING] In Girard's terms this is imitation of the near and rivalry with the far. It is a reading of a mechanism, not a result about Girard.

**Check** (`check_threshold_contagion.out`), lattice 61×61 against a random 8-regular graph with n = 3,721:

| Rule and seed | Cells lit after 5, 10, 20 and 30 steps |
|---|---|
| θ = 1, lattice | 121, 441, 1681, 3721 (a square front, 1 cell per step) |
| θ = 1, random graph, one node | 3714 after 5 steps |
| θ = 3, lattice, 1×1 seed | 1, 1, 1, 1 |
| θ = 3, lattice, 2×2 seed | 4, 4, 4, 4 |
| θ = 3, lattice, 3×3 seed | 49, 121, 369, 749 |
| θ = 3, random graph, node and its 8 neighbours | 9, 9, 9, 9 |

- For θ = 3 with a 3×3 seed, the front's Chebyshev radius grows one cell every two steps (2, 2, 3, 3, 4, …), so its speed is ½.
- Pulses at θ = 3, by lit period E:
  - E = 1: die in 2 to 3 steps;
  - E = 2: die by step 6;
  - E = 3: an expanding ring, still travelling at step 60.
- On the random graph with E = 3, the pulse dies in 3 steps.
- Funnel against flat cylinder at θ = 2, seed ring 3:
  - funnel: lit cells per ring 8, 16, 32, 64, 0, 0, 0, so it spreads inward only;
  - flat cylinder of degree 4: stalls in both directions.

### W2-7. On a de Sitter level the level's own light cones cannot turn the loop; a domain premise is needed

**Statement.**
- (a) Reality's level (σ sinh t, σ cosh t·u(φ)) has the induced metric σ²(−dt² + cosh²t dφ²). Its light rays obey dφ/dt = ±1/cosh t. The angle a ray covers from t₀ ≥ 0 onward is ∫_{t₀}^∞ sech t dt = π/2 − gd(t₀), which is less than 90°.
- (b) So a field whose influence follows the level's own causal structure meets Theorem C again: it cannot turn the loop.
- (c) The Riemannian form σ²(dt² + cosh²t dφ²) has Gaussian curvature −(cosh t)″/cosh t = −1. It is a hyperbolic funnel whose loop at t has length 2πσ cosh t, growing exponentially toward the material. Its waist is 2πσ.

**Proof.** (a) Substitute and integrate: ∫ sech = gd. (c) Curvature of dt² + G(t)² dφ² is −G″/G. ∎

**The premise this leaves.** P-Sig′ already says influence runs in reality's own time. W2-7 shows that the space it runs over must be given a Riemannian metric. Two readings are open. Under either, W2-2 and W2-4 apply unchanged, with d the distance of that domain.
- **P-Dom(i), the flat slice.** The slice Σ_D minus the order's disc, an annulus whose hole has radius D in metric units. This is the slice R8 uses. Its loop period is max(2πD, λ)/v, which grows with depth. Its room grows only linearly, so it does not meet Q12's "exponentially".
- **P-Dom(ii), the funnel.** The Wick-rotated level of (c). It meets Q12. Its loop period is max(2πσ, λ)/v, and by (e) of W2-6, threshold contagion runs only inward on it.

Neural fields on hyperbolic domains exist:
- Chossat and Faugeras 2009 pose a Wilson-Cowan or Amari field on the whole Poincaré disc, with a kernel depending on hyperbolic distance, and find "H-planforms" by bifurcation under Fuchsian groups (read in part);
- Faye, Rankin and Lloyd 2013 find radial bumps on the Poincaré disc, linearly stable in a smaller parameter region than in Euclidean geometry (abstract).

I found no neural field or excitable medium posed on de Sitter space, from OpenAlex searches, keyword and semantic. That absence is a finding.

### W2-8. What the order's Gauss field can and cannot do to a cluster

**Statement.** On a loop round the hole, R8's far field has two parts, the uniform part q (from the total Q) and the lean part p·cos(θ − θ_p).
- (a) A law driven by q alone is unchanged under rotation and reflection. So it cannot choose a direction for a cluster, nor a sense of turning. If u(θ, t) solves it, so do u(θ + α, t) and u(−θ, t).
- (b) q does change the medium's excitability, and with it λ, and so whether the loop can turn at all (W2-4).
- (c) The lean places a cluster at θ_p. A lean that turns drags the cluster round once the pull exceeds the lattice's pinning.

**Proof.** (a) is the symmetry argument stated. (b) λ depends on the threshold and the input through the front speed, as in W2-1(c). (c) is computed. ∎

**Check** (`check_bump_memory.out`):
- a cue at 90° makes a bump of 47 cells; 40 time units after the cue is removed it is still centred at 90.0° with 45 cells (Q6);
- the uniform input q = 0.1 leaves the centre at 90.0°;
- a lean of 0.1 toward 200° moves it to 144.5°;
- a turning lean (30° per 10 time units):
  - strength 0.1: stalls near 185°;
  - strength 0.3: tracks it all the way round (207, 233, …, 349, 18, …, 168);
  - strength 0.6: tracks it too.

### W2-9. The meld: coupling without attribution, and when a cluster becomes one unit

**Setting.** Billy's words (brief §5): "i wonder if Levin's "mind meld" should also be invoked here? also remember that we're modeling across moments (of ____) rather than definitionally across time".
- The coordinator checked Levin 2022 (TAME) in full: gap-junction signals carry "no metadata on that signal marking its origin". This "wiping of ownership information" enables "a partial "mind meld"". I did not read Levin's text myself.
- In this family the meld is the cable (gap-junction) term. In continuous moments it is u_i′ = … + g Σ_j A_ij (u_j − u_i), which is g·(Lu)_i with L the graph Laplacian, and D∇²u in the continuum. Its discrete-moment form is check 8's map lattice.

**Statement.**
- **(a) No attribution.** The meld input to cell i is a symmetric function of its neighbours' states: it is unchanged when they are permuted, and it depends only on their sum. So cell i cannot tell which neighbour changed. R7's channel instead carries a sender, and perceived persuadability can gate uptake by sender (R7(d)). The meld has no sender to gate.
- **(b) A uniform signal is invisible to it.** L·1 = 0, so a drive common to every cell of a cluster produces no meld current. This is R7's "a constant signal is noise" in an exact algebraic form.
- **(c) One unit.** The cluster acts as one unit when the synchronous state is stable. By the master stability function (Pecora and Carroll 1998), stability holds when g·λ_k lies in the region where the function is negative, for every nonzero eigenvalue λ_k of L. For a function negative on (α₁, α₂), Barahona and Pecora 2002 state the network is synchronizable if λ_max/λ₁ < α₂/α₁ ≡ β (their eq. 1). They give β ≈ 37.85 for x-coupled Rössler oscillators, and 5 to 100 for a variety of oscillators (read in full in the relevant passage).
- **(d) Clusters have a largest size, and so an edge.**
  - On a nearest-neighbour ring or chain of n cells, λ₁ = 2(1 − cos(2π/n)) and λ_max ≤ 4. The eigenratio grows like n²/π², so melding needs n < π√β.
  - For Rössler (β = 37.85) that is n ≤ 19. For chaotic logistic cells (β = 3, exact for maps) it is n ≤ 5.
  - A longer stretch cannot be one unit. It breaks into melded patches with edges between them: the meld itself sets where a cluster ends.
  - Long-range shortcuts raise λ₁ and allow larger melds (Barahona and Pecora 2002).
- **(e) Shared memory without ownership.** Linearise about the melded state.
  - A nudge at cell i splits into a common-mode part δ/N, the same whichever cell was nudged, and transverse parts.
  - The transverse parts are multiplied each moment by f′(x)(1 − ελ_k); the common part by f′(x).
  - So the record that something happened stays in the unit, as shared memory, and is amplified when the cells are chaotic. The record of who did it decays by max_k |1 − ελ_k| per moment.
- **(f) Q5.** In continuous moments, e^{tgL} = Σ (tg)ⁿLⁿ/n!, with (Lⁿ)_ij ≠ 0 once n ≥ dist(i, j), so every cell feels every change at once: no strict cone (the same as W2-1(b)). With discrete moments, or a delay per link, the meld moves one hop per moment.

**Proof.**
- (a) and (b) follow from the form of the term.
- (c) is the cited result.
- (d) is the eigenvalue algebra of the circulant L, with λ_max = 4 for even n.
- (e) is the block-diagonalisation of the linearised map: the master stability step (Pecora and Carroll 1998), in exact form for maps.
- (f) follows from the series.
∎

**Check** (`check_meld.py`, `check_meld.out`). Logistic cells f(x) = 4x(1 − x), with Lyapunov exponent ln 2 per moment, coupled diffusively on a ring.
- Eigenratio and window:
  - N = 3: 1.000, window 0.3333 < ε < 1;
  - N = 4: 2.000, window 0.5 < ε < 0.75;
  - N = 5: 2.618, window 0.7236 < ε < 0.8292;
  - N = 6: 4.000, empty window: impossible, and likewise for N = 7, 8, 9.
- Simulation over 400 moments:
  - N = 5, ε = 0.78: spread 0.00 (melded);
  - N = 4, ε = 0.6: spread 0.00 (melded);
  - N = 6, ε = 0.7: spread 0.56 (not melded);
  - N = 6, ε = 0.8: spread 0.042 (not melded).
- Ownership, with nudges of 10⁻¹² at cell 1 or cell 3 of a melded ring of 5:

  | Moment | Nudged against un-nudged | Nudged at 1 against nudged at 3 | Ratio |
  |---|---|---|---|
  | 0 | 1.0×10⁻¹² | 1.0×10⁻¹² | 1 |
  | 10 | 9.5×10⁻¹⁰ | 1.7×10⁻¹² | 1.8×10⁻³ |
  | 20 | 1.2×10⁻⁶ | 8.2×10⁻¹³ | 7.1×10⁻⁷ |
  | 30 | 8.6×10⁻⁴ | 2.6×10⁻¹³ | 3.0×10⁻¹⁰ |

  The predicted factor is 0.461 per moment, and 0.461³⁰ = 8×10⁻¹¹. That matches the observed 3×10⁻¹⁰ up to factors that are not exponential.

**What it means for the model.**
- **Two modes of coupling.**
  - Persuasion (R7) is attributed and gated: it acts through threshold or sigmoid uptake of signals from known senders.
  - The meld is unattributed and ungated: it acts through the cable term.
  - A cluster held together by the meld is one unit with one shared state, and inside it persuasion has nothing to act on: the cells' pictures are the same picture.
- **Persuasion acts between melded units.** Its partners are the clusters whose edges (d) sets.
- **Memory.** A melded unit keeps events and forgets their authors.
- **Edges.** Melds have a largest size set by the coupling's eigenratio. Beyond it, edges form. Shortcuts move the edge outward.
- [READING] This is a reading of Levin's meld through Billy's words, not a result about Levin's experiments.

## 3. Candidates against Q1 to Q12

Key: **M** meets, **F** fails, **C** conditional on the named premise.

| | C1 Amari or Wilson-Cowan field, instantaneous | C2 delayed field (eq. 2.50) on reality's annulus | C3 brain-wave equation (Jirsa and Haken, Nunez) | C4 diffusive excitable medium (FitzHugh-Nagumo, Barkley) | C5 discrete excitable or threshold medium (Greenberg and Hastings; imitation by threshold) |
|---|---|---|---|---|---|
| Q1, no dots | M: a field over space | M | M | M | M: a field over sites, with no bodies with identity |
| Q2, waves and clusters | M: bumps, fronts, pulses (with adaptation), spirals (Bressloff §§3, 4) | M: the same solutions, with speeds ≤ v | C: linear waves only, unless coupled back to a nonlinear u | M: pulses and spirals, but no stationary bumps without inhibition | M: fronts, pulses, spirals and growing clusters; stationary clusters need inhibition (W2-6(f)) |
| Q3, a wave amplitude per cell | C: a real amplitude, not a complex one | C | C | C | C: binary or graded, never complex |
| Q4, outside the cone, with the order acting by constraint | M: posed on the annulus, input from E | M | M | M | M |
| Q5, finite speed | **F** with continuous moments (W2-1); with discrete moments a compact kernel gives a cone of one radius per moment | **M**, strict, speed v (W2-2) | M in 1D (speed v); in 2D a cone of √1.5·v, not v (W2-3) | **F**, strictly: diffusion leaks | **M**, strict, one hop per step |
| Q6, memory | M: bump memory (eq. 4.13) | M: bumps, plus the delay history | M: second order in time | M: the recovery variable | M: refractory states; no stationary memory without inhibition |
| Q7, the loop turns | C: a reentrant pulse needs adaptation; the direction needs chirality | C: as in C1, with the period max(loop, λ)/v | F alone: a linear wave does not sustain itself | M: Wiener and Rosenblueth; the direction comes from the initial condition | M exactly (W2-4); the direction needs chirality (§1.7) |
| Q8, first order with no meeting | M by the Gauss route; F for Aharonov-Bohm (W2-5) | M, F | M, F | M, F | M, F |
| Q9, persuasion | M [READING]: a refractory or saturated cell has F′ = 0, so I(X; S) = 0 however active it is; a constant input carries 0 bits (R7) | M, the same | C: linear, so no saturation | M | M: a refractory cell is unpersuadable while lit |
| Q10, probability readable | C: only by a readout rule, or as a stochastic field (Bressloff 2009); never the square of an amplitude | C | C | C | C: the probability that a cell is lit, under a noisy threshold |
| Q11, testable by ML | M: a delay-recurrent network on a mesh | M | M | M | M: a cellular automaton or graph network |
| Q12, de Sitter geometry | C: needs P-Dom; hyperbolic fields exist | C: P-Dom(ii) meets it | C | C | C: under P-Dom(ii), complex contagion runs only toward the waist (W2-6(e)) |

**Summary of the table.** C2 and C5 meet everything except Q10 in the strong sense and Q3 in the complex sense. For Q12 they need P-Dom; for the direction of Q7 they need a chiral premise. C1 and C4 fail Q5. C3 is a tool for C2 in 1D, not a separate law.

## 4. What data must show

1. **Delayed against instantaneous (C2 or C5 against C1).**
   - Under C2 and C5 the onset latency against distance has a hard edge: zero response before d/v, with no precursor (W2-2).
   - Under C1 small responses appear at once and fall off with distance.
   - Under C4 there is an exponentially small precursor ahead of the front.
   - Test: perturb at one place and look for any response before d/v_max at a distance d. Any reliable response there refutes C2 and C5.
2. **Turning round the hole (all candidates).**
   - The rotation period at a level must equal max(loop length, λ)/c (W2-4). Under P-Dom(i) it grows linearly with depth; under P-Dom(ii) it is the same at every depth of a level and is set by σ.
   - A loop shorter than λ must show period λ, independent of its size, as Lim et al. found for small obstacles.
3. **A classical activation field against a phase-bearing wave (W1).** Only a phase-bearing wave can pass these.
   - **(a) A holonomy test.** Vary a quantity enclosed by the hole that leaves no field strength in reality.
     - A phase-bearing wave's response at the far side is periodic in it, with zeros at half a period (W2-5 check: exactly 0 at Φ = π).
     - Every classical activation field's response is unchanged to all orders.
   - **(b) Two-route suppression.** Open a second route round the hole.
     - Suppose the coupling is excitatory only (w ≥ 0, F increasing). By the comparison principle for cooperative systems, the far-side activation cannot fall below the one-route value (Kamke-type comparison; memory).
     - A phase-bearing wave can fall to zero.
     - Caveat: a classical field with inhibition, or excitable collision, can also reduce activity. So (b) separates the families only when the coupling is known to be excitatory. (a) separates them without that condition.
4. **H-M: imitation (Girard) against copying of units (memetics).**
   - **Exposure curve.** Under complex contagion (threshold imitation), adoption probability against the number of adopting contacts k is S-shaped, with a jump near θ. Under simple contagion (meme copying), it rises from the first exposure, like 1 − (1 − p)^k. This is the design of Romero, Meeder and Kleinberg 2011 (memory).
   - **Network structure.** Complex contagion spreads farther on clustered, lattice-like networks than on random ones; simple contagion does the opposite. This is Centola 2010's randomized design (memory).
   - **Seeds.** Complex contagion needs a minimum seed. Simple contagion starts from one.
   - **Wave or not.**
     - H-M's "travelling waves" claim is refuted if first-adoption times are not linear in distance in any metric: neither geography, nor contact hops, nor Brockmann and Helbing's effective distance −ln(flow fraction).
     - Its "clusters" claim is refuted if adoption fills regions without bounded clusters, which is all-or-nothing behaviour with no lateral inhibition.
     - A front whose speed rises with long ties is memetic (simple). A front that stalls or dies when long ties replace local ones is mimetic (threshold).
   - **The decisive single test is randomized rewiring at a fixed degree.** Only threshold imitation passes it by slowing down.

## 5. Verdict for the family

**Proved, conditionally.** A classical activation field is a law for reality that meets Q1, Q2, Q4, Q5, Q6, Q7, Q8 (by the Gauss route), Q9 and Q11. It must be:
- with propagation delay (C2), or discrete and threshold-based (C5);
- posed on reality's annulus;
- driven by the order's Gauss field.

Its conditions are named:
- **P-Dom** for Q12, the flat slice or the hyperbolic funnel; only the funnel gives exponential room;
- **a chiral term**, or a turning lean, for the direction of Q7;
- **weak coupling between levels**, for cycles of cycles distinct from harmonics;
- **discrete moments, or a delay**, if the meld (cable) coupling of W2-9 is used.

The meld is a second, unattributed mode of coupling. It makes clusters into single units up to a size set by an eigenratio, which gives clusters edges, and it keeps shared memory without ownership.

**Refuted for the standard forms.** Instantaneous neural fields (C1) and diffusive excitable media (C4) fail Q5 strictly.

**Refuted for these.** No classical activation field can:
- carry probability as the square of an amplitude (the strong reading of Q10 and of "like electrons" in Q1);
- feel an enclosed flux that leaves no field strength (W2-5).

If the model needs either, the family is insufficient and W1's phase-bearing family is required. That is the only place where this family loses to W1 on the requirements as written.

**H-M.** It is proved that imitation by threshold is an activation field with strict-speed fronts and pulses. That it produces waves and clusters is conditional on four things:
- a seed above a minimum;
- clustered, low-dimensional contacts;
- persistence;
- inhibition at long range, for stationary clusters.

On a funnel with exponential room, it runs only inward. The memetic (simple-contagion) reading spreads unconditionally, but on random networks not as a wave in space. A rewiring test separates the two.

## 6. Sources

DOIs were resolved live against OpenAlex on 2026-11-09, and all resolved exactly unless noted.

**Marks used.**
- "full": read in full or in its relevant sections this session.
- "partial": a part of the text was read.
- "abstract": only the abstract or summary was read.
- "memory": not checked this session beyond the record's existence.

| Source | DOI | Used for | Read |
|---|---|---|---|
| P. C. Bressloff, "Spatiotemporal dynamics of continuum neural fields", J. Phys. A 45 (2012) 033001 | 10.1088/1751-8113/45/3/033001 | eqs. 2.50, 2.57 to 2.61, 3.1 to 3.6, 3.31, §3.6, eqs. 4.1 to 4.13, continuous attractors | full (relevant sections, accepted manuscript from the Imperial College repository) |
| S. Amari, Biol. Cybern. 27 (1977) 77 | 10.1007/bf00337259 | bumps, fronts | memory; content via Bressloff §§3.1, 4.1 (full) |
| H. R. Wilson, J. D. Cowan, Biophys. J. 12 (1972) 1 | 10.1016/s0006-3495(72)86068-5 | rate model | memory |
| H. R. Wilson, J. D. Cowan, Kybernetik 13 (1973) 55 | 10.1007/bf00288786 | field model | memory |
| G. B. Ermentrout, J. D. Cowan, Biol. Cybern. 34 (1979) 137 | 10.1007/bf00336965 | patterns | memory |
| G. B. Ermentrout, J. B. McLeod, Proc. Roy. Soc. Edinburgh A 123 (1993) 461 | 10.1017/s030821050002583x | existence and uniqueness of fronts | memory |
| D. J. Pinto, G. B. Ermentrout, SIAM J. Appl. Math. 62 (2001) 206 | 10.1137/s0036139900346453 | pulses with adaptation | memory; via Bressloff §3.3 |
| S. Coombes, Biol. Cybern. 93 (2005) 91 | 10.1007/s00422-005-0574-y | review | memory (the PDF returned 403) |
| V. K. Jirsa, H. Haken, Phys. Rev. Lett. 77 (1996) 960 | 10.1103/physrevlett.77.960 | wave equation | memory; via Bressloff eq. 2.61 |
| V. K. Jirsa, H. Haken, Physica D 99 (1997) 503 | 10.1016/s0167-2789(96)00166-2 | derivation | memory |
| P. L. Nunez, Math. Biosci. 21 (1974) 279 | 10.1016/0025-5564(74)90020-0 | brain-wave equation | memory |
| F. M. Atay, A. Hutt, SIAM J. Appl. Math. 65 (2004/5) 644 | 10.1137/s0036139903430884 | delays (OpenAlex dates it 2004) | memory |
| A. Hutt, M. Bestehorn, T. Wennekers, Network 14 (2003) 351 | 10.1088/0954-898x_14_2_310 | delays | memory |
| S. Visser, R. Nicks, O. Faugeras, S. Coombes, Physica D 349 (2017) 27 | 10.1016/j.physd.2017.02.017 | delayed field on a sphere | memory |
| P. Chossat, O. Faugeras, PLoS Comput. Biol. 5 (2009) e1000625 | 10.1371/journal.pcbi.1000625 | field on the Poincaré disc, H-planforms | partial (the first 100k characters of the page) |
| G. Faye, J. Rankin, D. J. B. Lloyd, Nonlinearity 26 (2013) 437 | 10.1088/0951-7715/26/2/437 | bumps on the Poincaré disc | abstract |
| G. Faye, P. Chossat, O. Faugeras, J. Math. Neurosci. 1 (2011) 4 | 10.1186/2190-8567-1-4 | hyperbolic texture model | memory |
| P. C. Bressloff, SIAM J. Appl. Math. 70 (2009) 1488 | 10.1137/090756971 | stochastic neural field (Q10) | memory |
| R. Ben-Yishai, R. L. Bar-Or, H. Sompolinsky, PNAS 92 (1995) 3844 | 10.1073/pnas.92.9.3844 | ring model | memory |
| K. Zhang, J. Neurosci. 16 (1996) 2112 | 10.1523/jneurosci.16-06-02112.1996 | chiral (offset) kernel, ring attractor | memory |
| N. Wiener, A. Rosenblueth, Arch. Inst. Cardiol. Méx. 16 (1946) 205 | none (OpenAlex W2273697055) | circulation condition | memory |
| G. R. Mines, J. Physiol. 46 (1913) 349 | 10.1113/jphysiol.1913.sp001596 | ring reentry | memory |
| M. Courtemanche, L. Glass, J. P. Keener, Phys. Rev. Lett. 70 (1993) 2182 | 10.1103/physrevlett.70.2182 | ring instability | abstract |
| J. M. Greenberg, S. P. Hastings, SIAM J. Appl. Math. 34 (1978) 515 | 10.1137/0134040 | discrete excitable medium | memory |
| D. Barkley, Physica D 49 (1991) 61 | 10.1016/0167-2789(91)90194-e | model used in the check | memory |
| D. Barkley, Phys. Rev. Lett. 72 (1994) 164 | 10.1103/physrevlett.72.164 | meandering, two frequencies | memory |
| J. M. Davidenko et al., Nature 355 (1992) 349 | 10.1038/355349a0 | spirals | memory |
| Z. Y. Lim et al., Circulation 114 (2006) 2113 | 10.1161/circulationaha.105.598631 | pinned spirals | abstract |
| V. S. Zykov, S. C. Müller, Physica D (1996) | 10.1016/0167-2789(96)00145-5 | spirals on bounded domains | title only |
| E. J. Crampin et al., Bull. Math. Biol. (1999) | 10.1006/bulm.1999.0131 | growing domains | title only |
| Y. Aharonov, D. Bohm, Phys. Rev. 115 (1959) 485 | 10.1103/physrev.115.485 | AB effect | memory |
| M. Granovetter, Am. J. Sociol. 83 (1978) 1420 | 10.1086/226707 | threshold model | memory |
| D. J. Watts, PNAS 99 (2002) 5766 | 10.1073/pnas.082090499 | cascades | memory |
| D. Centola, M. Macy, Am. J. Sociol. 113 (2007) 702 | 10.1086/521848 | complex contagion | memory |
| D. Centola, Science 329 (2010) 1194 | 10.1126/science.1185231 | rewiring experiment | memory |
| D. M. Romero, B. Meeder, J. Kleinberg, WWW 2011 | 10.1145/1963405.1963503 | exposure curves | memory |
| S. Morris, Rev. Econ. Stud. 67 (2000) 57 | 10.1111/1467-937x.00121 | contagion and neighbour growth | abstract (found by DOI; the title search failed) |
| J. P. Gleeson, D. J. Cahalane, Phys. Rev. E 75 (2007) 056103 | 10.1103/physreve.75.056103 | seed size | memory |
| H. G. E. Meijer, S. Coombes, J. Math. Biol. (2013) | 10.1007/s00285-013-0670-x | neural field with refractoriness | title only (found by semantic search; the free-text resolve failed) |
| W. van Saarloos, Phys. Rep. 386 (2003) 29 | 10.1016/j.physrep.2003.08.001 | pulled fronts (memetic reading) | memory |
| D. Brockmann, D. Helbing, Science 342 (2013) 1337 | 10.1126/science.1245200 | effective distance | memory |
| M. Levin, "Technological Approach to Mind Everywhere", Front. Syst. Neurosci. (2022) | 10.3389/fnsys.2022.768201 | the mind meld (quotes) | memory for me; the quotes are from the coordinator's full-text check (brief §5) |
| L. M. Pecora, T. L. Carroll, Phys. Rev. Lett. 80 (1998) 2109 | 10.1103/physrevlett.80.2109 | master stability function | memory; its criterion as restated in Barahona and Pecora 2002 (full) |
| M. Barahona, L. M. Pecora, Phys. Rev. Lett. 89 (2002) 054101 | 10.1103/physrevlett.89.054101 | eigenratio condition (eq. 1), β ≈ 37.85, ring Laplacian | full (arXiv nlin/0112023, relevant passages) |
| J. F. Heagy, T. L. Carroll, L. M. Pecora, Phys. Rev. E 50 (1994) 1874 | 10.1103/physreve.50.1874 | synchronization in rings, size limit | memory |
| K. Kaneko, Prog. Theor. Phys. 72 (1984) 480 | 10.1143/ptp.72.480 | coupled map lattices | memory |
| R. Girard, mimetic theory (e.g. *Deceit, Desire and the Novel*, 1961) | book; not resolved | the imitation reading | memory |
| R. Dawkins, *The Selfish Gene* (1976), "meme" | book; not resolved | the copying reading | memory |

**Not found.** No neural field or excitable medium posed on de Sitter space, from OpenAlex searches, keyword and semantic.

**Tools.**
- Firecrawl was out of credits.
- Lune returned only machine-learning venues on these topics.
- Emergent Mind and Perplexity were not used.

# M. Wave functions on hyperbolic space, and memory in quantum dynamics

Agent-written, 2026-11-08. Findings only; what is folded where is Billy's decision.

Billy's rulings (verbatim): 2026-11-07, on what each cell holds: "Wave amplitude". 2026-11-08: "should be wave functions like electrons if anything"; "wait the wavespace is on the outside though right?"; "it fucking obviously needs to carry memory across moments. that's how agientic cellspace works in all systems, from cellulalar biology to institutions to the ocean to atmospheric systems. do a deep research pass on all of this including the wave functions of expression space".

**Sources.** arXiv API, Crossref, Emergent Mind (16 calls), Lune.

**Labels.**
- **Verified live:** the id, title and venue were confirmed this session. The results the paper states are from memory unless its abstract was read.
- **Agent check:** a computation run this session (pure Python, finite differences).

## Findings

1. **A free expression wave cannot stay near the cone.** On ρ ≥ D the spectrum of −Δ is [1/4, ∞) with no bound state, so every free wave leaves its fact (agent check, §1).
2. **The outside is a known surface.** With t = ρ − D, f_D = D cosh t + sinh t.
   - D > 1: f_D = √(D² − 1) cosh(t + t₀), with tanh t₀ = 1/D. This is the funnel end of a hyperbolic cylinder whose core geodesic, of length 2π√(D² − 1), lies inside the cone.
   - D < 1: the outer part of a hyperbolic cone of angle 2π√(1 − D²).
   - D = 1: f = eᵗ.

   The algebra is the agent's. Funnel theory: Borthwick, *Spectral Theory of Infinite-Area Hyperbolic Surfaces*, from memory.
3. **Theorem 6C.6's loss comes from zeroing phases, not from recording masses.** In its example, impose the masses (½, ½) but keep the phase of (1/√2)(1, −i). The state is unchanged, and the second half-step completes the transfer.
4. **A wave carried forward already has memory.** If ψ is never re-initialised and only pₖ = |ψ(sₖ)|² is compared with the record, then pₖ is not Markov in p. What remains to model is how much each record disturbs the wave.
5. **The numerical wall adds memory the model does not have** (see Checks).
6. **No source found treats an embedding as a complex wave on hyperbolic space.** Densities on hyperbolic space are standard. Complex embeddings are flat.

## 1. The free particle on H²

- **Spectrum.** The spectrum of −Δ on H² (curvature −1) starts at 1/4 (McKean; Helgason, *Groups and Geometric Analysis*, 1984, from memory).
- **Spherical functions.** φ_λ = P_{−1/2+iλ}(cosh ρ), with −Δφ_λ = (1/4 + λ²)φ_λ. For large ρ, φ_λ ≈ c(λ)e^{(iλ−1/2)ρ} + c.c., and |c(λ)|⁻² = πλ tanh πλ (from memory).
- **Energy and speed.** Under −½Δ, E = ½(1/4 + λ²) ≥ 1/8, and the radial speed is λ.
- **The factor e^{−ρ/2}** is area dilution: the probability per shell, |u|²f, stays of order one.

**Heat kernel.** Davies and Mandouvalos, Proc. LMS 57 (1988) 182, DOI 10.1112/plms/s3-57.1.182 (verified live). The bound, from memory:

p_t(ρ) ≍ t⁻¹(1 + ρ)(1 + ρ + t)^{−1/2} exp(−t/4 − ρ/2 − ρ²/4t).

Mandouvalos 2012 gives the Schrödinger kernel, DOI 10.1017/s0305004112000035 (verified live).

**Dispersion.** These papers are verified live:
- Anker and Pierfelice, arXiv 0801.3523, Ann. IHP (C) 26 (2009) 1853.
- Ionescu and Staffilani, arXiv 0801.2957.
- Banica, arXiv math/0406058.

From memory, the kernel of e^{isΔ/2} is bounded by |s|^{−n/2} for small s and by |s|^{−3/2} for large s. On H² this is faster than the flat |s|⁻¹. Agent inference: the probability left beside the cone falls at least like s⁻³.

**Agent check: no bound states.** The test used Neumann at ρ = D, a Dirichlet wall 40 units out, and m = 0. The lowest eigenvalue is 0.2557, 0.2556, 0.2555 and 0.2554 at D = 0.3, 1, 2 and 8, always above 1/4.

With v = √f u, the operator becomes

−Δ ↦ −v″ + [1/2 − (f′/f)²/4 + m²/f²]v.

For D > 1 the bracket is 1/4 + 1/(4cosh²(t + t₀)) + m²/f². That is above 1/4 everywhere, a barrier that pushes waves off the surface.

**Boundary conditions.**
- Dirichlet and Neumann conserve the norm and add no bound state.
- Robin, ∂ψ/∂ρ = −βψ, does add one. In the agent's check, the lowest eigenvalue is:
  - 0.229 at D = 2, β = 0.5;
  - −0.206 at D = 2, β = 1;
  - 0.168 at D = 8, β = 0.5;
  - −0.282 at D = 0.3, β = 2.

  The threshold is near β ≈ 1/(2D). Such a surface state does not disperse.

## 2. A wave outside a disc

One cone's outside is rotationally symmetric (m is conserved) and non-trapping (f′ > 0). So it has no closed geodesics, no chaos, and no Selberg trace formula.

Balazs and Voros, Phys. Rep. 143 (1986) 109, DOI 10.1016/0370-1573(86)90159-6 (verified live), concerns compact quotients. Chaos would need two or more cones on a slice, which gives multi-disc scattering with a fractal trapped set (Guillopé, Lin, Zworski 2004, from memory). For one disc, late decay is set by the funnel's resonances (from memory, not computed).

## 3. Memory in open quantum systems

- **Reviews.** Breuer, Laine, Piilo, Vacchini, arXiv 1505.01385, RMP 88, 021002. De Vega and Alonso, arXiv 1511.06994, RMP 89, 015001. Both verified live.
- **Information backflow.** The trace distance between two evolving states rises for a while (Breuer, Laine, Piilo, PRL 103, 210401, verified live).
- **Time-convolutionless equation.** Breuer, Kappler, Petruccione, Ann. Phys. 2001, DOI 10.1006/aphy.2001.6152 (verified live):

  dρ/ds = −i[H, ρ] + γ(s)(LρL† − ½{L†L, ρ}).

  Memory appears as γ(s) < 0.
- **Nakajima–Zwanzig.** dρ/ds = −i[H, ρ] + ∫₀ˢ K(s − s′)ρ(s′)ds′. An exponential K is one extra damped mode (from memory).
- **Collision model.** Ciccarello, Palma, Giovannetti, arXiv 1207.6554, PRA 87, 040103(R) (verified live, abstract read). Collisions between successive ancillas carry memory, from Markovian to strongly non-Markovian. Its discrete steps match recorded moments.
- **Process tensor.** Pollock et al., arXiv 1512.00589, PRA 97, 012127 (verified live, abstract read). It is complete, but it grows exponentially in the number of steps and needs interventions. It serves as a test for memory, not a model to fit.

**Fewest parameters matched to slices:** the collision model (2) and TCL (2 to 3).

## 4. Quantum walks with memory; hyperbolic lattices

**Walks with memory.**
- McGettrick, arXiv 0911.1653, QIC 10 (2010) 509: the coin depends on the last two moves.
- Rohde, Brennen, Gilchrist, arXiv 1212.4540, PRA 87, 052302: r steps of memory use r recycled coins.

Both are verified live. The cost, from memory: on a graph of degree q, the state grows from N·q to N·q^r amplitudes, which on Q₃ is 24 for one step and 72 for two. A whole-past "elephant" walk is superballistic, σ ∝ t^{3/2} (arXiv 1709.09464, abstract read).

**Hyperbolic lattices** (all verified live):
- Kollár, Fitzpatrick, Houck, arXiv 1802.09549, Nature 571.
- Boettcher et al., arXiv 1910.12318, PRA 102, 032208. That the lattices approach the H² Laplacian is from memory.
- Maciejko and Rayan, arXiv 2008.05489, Sci. Adv. 7, eabe9170.

A {7, 3} patch outside the cone would be a discrete walk space.

## 5. Continuous measurement instead of re-measurement

Sources: Jacobs and Steck, arXiv quant-ph/0611067, Contemp. Phys. 47, 279 (verified live), and Wiseman and Milburn, *Quantum Measurement and Control*, CUP 2009 (from memory). The equation, from memory:

dψ = [−iH − k(X − ⟨X⟩)²]ψ ds + √(2k)(X − ⟨X⟩)ψ dW, with record dy = ⟨X⟩ds + dW/√(8k).

At slices, ψ ↦ M_yψ/‖M_yψ‖ with M_y ∝ exp(−γ(X − y)²/4). Interference survives for small γ. As γ → ∞ this becomes collapse, the regime of Stipulation 6C.2.

Is it defensible? Partly. It is a Bayesian filter whose classical limit is the hidden Markov filter. But the records are population densities, not single-system outcomes, so "weak measurement" is a modelling reading. Finding 3 is the zero-parameter version. It is nonlinear, so it is not a quantum operation.

## 6. Hyperbolic embeddings

- **Points.** Nickel and Kiela, arXiv 1705.08039. Ganea, Bécigneul, Hofmann, arXiv 1804.01882 (corrected 2026-11-08 from 1805.09112, per the Three-axis session's survey).
- **Densities.** The wrapped normal (Nagano et al., arXiv 1902.02992). The Poincaré VAE (Mathieu et al., arXiv 1901.06033). Heat-kernel densities at several diffusion times (Lin, Coifman, Mishne, Talmon, arXiv 2305.18962), the nearest thing to a wave.
- **Complex embeddings.** Flat ones only (Wang et al., arXiv 1912.12333).
- **Platonic Representation Hypothesis.** Huh et al., arXiv 2405.07987, compares kernels.

All of the above are verified live.

**Reading.** This is agent-written and unpublished. An expression is a normalised complex field ψ outside the cone:
- its Born density is a hyperbolic density embedding;
- its phase is a degree of freedom no embedding uses;
- ⟨ψ_a, ψ_b⟩ is the kernel the hypothesis compares.

## Forms the expression wave could adopt

All forms need a readout from the wave to recorded quantities, for example a fact's next departure Δ(c) and angle. No ruling covers that readout yet. Memory also needs runs of at least three consecutive slices among the 56 transitions.

| # | Form | State added | Equation | Parameters | Testable on 56 |
|---|---|---|---|---|---|
| 1 | Carried wave, phase-kept records | none | free evolution, then \|ψᵢ\| ↦ √qᵢ at each slice with arg ψᵢ kept | 0 (1 with a blend) | yes |
| 2 | Weak-measurement filter | none | ψ ↦ M_yψ/‖M_yψ‖ at each slice | 1 (γ) | yes |
| 3 | Robin surface state | none (adds a bound state) | i∂ψ/∂s = −½Δψ, with ∂ψ/∂ρ = −βψ at ρ = D | 1 (β) | yes |
| 4 | Collision model | one ancilla (the state becomes a density matrix) | U_SA(θ), then a partial swap Aₙ ↔ Aₙ₊₁ of strength p, then discard Aₙ | 2 | yes, low power |
| 5 | TCL dephasing | ρ(x, x′) | §3 with L = X and γ(s) = γ₀e^{−s/τ}cos Ωs | 3 | marginal |
| 6 | Spinor wave | a second component | i∂Ψ/∂s = [−½Δ ⊗ I + gσₓ]Ψ | 1 | yes |
| 7 | Klein–Gordon | ∂ψ/∂s | ∂²ψ/∂s² = Δψ − (1/4 + μ²)ψ | 1 | yes |
| 8 | Walk with memory on Q₃ or a {7, 3} patch | a coin of size q^r | Uₖ = S·C on position ⊗ coin^r | 0 (Grover coin) to 8 | yes if the coin is fixed |
| 9 | Process tensor | the full multi-time operator | none fitted | exponential | no (a test only) |

- Form 3 gives persistence near the cone, not a history.
- Form 7: on H², Huygens' principle fails, so waves leave tails (from memory; Anker, Pierfelice, Vallarino, arXiv 1104.0177, abstract read).

## Checks on the version 7 build

- **−½Δ with no curvature term: qualified.** DeWitt's quantisation adds a term proportional to ħ²R (RMP 29 (1957) 377, from memory). On ρ ≥ D, R = −2 is constant, so the term is a global phase.
- **Reflecting boundary: qualified.** It is Neumann: norm-conserving, with zero flux. It is still one choice among several. Dirichlet would put a node at the surface where Neumann has a maximum, and Robin adds a bound state.
- **The numerical wall: the build's handling is contradicted.**
  - The wall makes the spectrum discrete: λₙ ≈ 1/4 + (nπ/10)², plus a constant mode at λ = 0 that the true outside does not have. Agent check at D = 1: 0, 0.349, 0.645.
  - Echoes return 2·10/k ≈ 4 to 7 units of s after release (k ≈ 3). After the flag at s ≈ 2 (deviation 6), what is drawn near the cone therefore contains false memory.
  - Standard fixes are an absorbing layer, a complex absorbing potential, or a transparent condition. In the v form the problem is a half-line, where these are routine.
  - With any of them, the readout reports escaped probability instead of norm = 1.
- **No bound states: correct.** Staying near the cone needs form 3 or a potential.
- **Brightness relative to the maximum of |ψ|²: qualified.** It shows density per area, which falls like e^{−ρ} where the probability per shell does not. Outer waves therefore look fainter than their share.
- **A new release at every change (deviation 4): the Markov choice.** Forms 1 and 2 are the smallest departures from it.

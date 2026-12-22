# O. The variational (Euler-Lagrange) formulation of the law of motion

Agent-written, 2026-11-08. Findings only; folding is Billy's decision.

Billy's order, 2026-11-08 (verbatim): "What about Euler Lagrange? Do an emergent mind and deep research pass on these".

Sources: Emergent Mind (17 calls), OpenAlex (16 references). "Verified live": id, title and venue confirmed this session; claims are from memory unless the abstract was read. "Agent check": algebra done by hand today.

## Findings

1. **The lean law is exactly variational.** Theorem 1, dℓ/ds = −(Γ + iω)ℓ with Γ = k⁺ + k⁻, ω = k⁺ − k⁻ and ℓ = a + ib, is the damped oscillator ä + 2Γȧ + (Γ² + ω²)a = 0. Its Lagrangian is L = ½ȧ² − ½(Γ² + ω²)a², with Rayleigh dissipation F = Γȧ² (agent check). The rotation alone is Hamiltonian, H = ½ω(a² + b²), and conserves |ℓ|².
2. **The model's Helmholtz split is the metriplectic split, with one potential.** With U = ½|ℓ|², (ȧ, ḃ) = −(ΓI + ωJ)∇U, where J is the quarter-turn. The antisymmetric part is the reversible (Poisson) bracket and the symmetric part the irreversible one (agent check).
3. **The Hopfield part obeys Onsager's variational principle exactly.** With symmetric weights and no recovery, the network is a gradient flow of the Hopfield energy E. It minimises R = Σ_J τ_J ȧ_J²/(2σ′(u_J)) + dE/dt.
4. **The full network has no ordinary Lagrangian.** The directed weights K and the recovery v make the drift non-gradient; non-reciprocal couplings have no free energy. The standard remedy is a path action, whose minimisers are the most probable paths.
5. **The cone is where the cloud chain's action is finite:** a non-neighbour move has rate 0, hence infinite action.
6. **The law has no momentum; that is what "stays put" means.** It is first order, so nothing coasts once the drive stops. An inertial Lagrangian predicts drift after a wave ends; the data can tell them apart.
7. **The Minkowski cone is a structure on positions, not the light cone of the law.** Depth is not the law's clock (P5), and only the ratchet moves depth, raising facts toward A: in Minkowski terms, motion into a fact's own past. The law's finite speed is a lattice bound in (moment, cell) that picks out A's frame and is not Lorentz invariant.
8. **Noether gives little for the law.** The Lorentz group fixing A is a symmetry of standing (Theorem 4.4b), not of the law, which pins height and builds its grid on A's axis. The remaining four-fold loop symmetry is discrete: it gives selection rules (Theorem 1's Fourier modes), not conserved quantities.

## 1. The candidates

**(a) Geodesics.** S = −m∫√(−⟨ẋ, ẋ⟩) dλ, minus the proper light-time. Its Euler-Lagrange equation gives straight timelike lines.
- A free fact from A keeps its rapidity η and direction θ while τ grows: free stays-put.
- On a level, the metric τ²(dη² + sinh²η dθ²) has as geodesics the cuts by planes through A. So every expression's dividing line (Theorem 4.2) is a level geodesic.
- Noether for free motion: momentum p = m·dx/dτ, with p_D = m cosh η and p_ρ′ = m sinh η. The three Lorentz charges x ∧ p (one rotation, two boosts) vanish on any path through A. They measure how far a path misses A (agent check).

**(b) Hamilton with Rayleigh dissipation.** Exact for the lean law (Finding 1). Galley's doubled action S = ∫[L(q₁) − L(q₂) + K(q₁, q₂)] dt covers general non-conservative forces as an initial-value problem (arXiv 1210.2745, verified live).

**(c) Onsager-Machlup and Freidlin-Wentzell.** For da = f dt + √(2D) dW:

S[a] = ¼∫(ȧ − f)ᵀD⁻¹(ȧ − f) dt + ½∫∇·f dt.

The second term drops in weak noise. The minimum from an attractor is the quasi-potential, for non-gradient drifts too (generally not smooth: Graham and Tél). For the network it yields the most likely trigger path past threshold and a ranking of the cells' stability.
- Sources: Onsager and Machlup 1953, DOI 10.1103/PhysRev.91.1505; Graham and Tél, DOI 10.1103/PhysRevLett.52.9; the landscape review arXiv 1206.2311 (all verified live). Freidlin and Wentzell's book is from memory.

**(d) Martin-Siggia-Rose and Doi-Peliti.** Path integrals for Langevin and master equations. For the cloud chain, the useful output is the eikonal Hamiltonian H(x, p) = Σ_moves k(e^{p·Δ} − 1), whose Hamilton equations give the most probable cloud paths.

Its rigorous form is the level-2.5 rate function I(μ, Q) = Σ_xy[Q_xy ln(Q_xy/μ_x k_xy) − Q_xy + μ_x k_xy]. Its time-antisymmetric part is the entropy production that `IDEA-far-from-equilibrium.md` proposes to measure.

Sources, all verified live: Martin, Siggia and Rose 1973, DOI 10.1103/PhysRevA.8.423; Doi 1976, DOI 10.1088/0305-4470/9/9/008; Peliti 1985, DOI 10.1051/jphys:019850046090146900; Weber and Frey, arXiv 1609.02849; arXiv 1210.2004; arXiv 1408.5033.

**(e) GENERIC and metriplectic.** ż = L∇E + M∇S, with L antisymmetric, M symmetric positive semidefinite, and the degeneracies L∇S = 0 and M∇E = 0.
- The model's f = −(Γ + Q)∇U (Ao 2004; Friston; Da Costa et al.) is the one-potential case: the rotation conserves U and the gradient part lowers it.
- So the solenoidal/gradient split is the reversible/irreversible split. Two generators would add a second conserved quantity, which the model does not name.
- Sources, all verified live: Grmela and Öttinger 1997, DOI 10.1103/PhysRevE.56.6620; Morrison 1986, DOI 10.1016/0167-2789(86)90209-5; Ao 2004, DOI 10.1088/0305-4470/37/3/L01; learnable brackets, arXiv 2106.12619.

**(f) Port-Hamiltonian.** ẋ = (J − R)∇H + Bu and y = Bᵀ∇H. The power balance is dH/dt = −∇HᵀR∇H + yᵀu ≤ yᵀu.
- Input u is outside acting on inside, output y is inside acting on outside, the state x with its store H is the inner, and the environment at the port is the outer: the compass's four parts.
- Exact for the lean law with J = ωJ, R = ΓI, H = U, and the outer events as u.
- Passivity is "quiet means stays put" as an inequality.
- Sources, all verified live: van der Schaft and Jeltsema 2014, DOI 10.1561/2600000002; port-Hamiltonian systems on graphs, arXiv 1107.2006; irreversible boundary ports, arXiv 2104.13459; GENERIC to port-Hamiltonian, arXiv 1804.04064.

## 2. Variational principles for steady states

- **Onsager's least dissipation (1931, from memory)** is exact for linear gradient flows; it is Finding 3.
- **Prigogine's minimum entropy production** holds only near equilibrium, with constant coefficients. Jaynes 1980 (DOI 10.1146/annurev.pc.31.100180.003051, verified live) explains why it is not general. For jump chains, entropy production can be made arbitrarily small by raising activity; at fixed activity it is bounded by a graph Wasserstein distance (arXiv 2110.01141, verified live). That is a dissipation speed limit that suits the cone grid.
- **Maximum entropy production:** Dewar 2003 (DOI 10.1088/0305-4470/36/3/303); review, Martyushev and Seleznev 2006 (DOI 10.1016/j.physrep.2005.12.001); its restrictions, arXiv 1311.2068; Endres, arXiv 1710.02600, "all else being equal" (all verified live). Dewar's derivation was disputed (Grinstein and Linsker 2007, from memory).
- Far from equilibrium, no extremum principle selects the steady state; the path actions of (c) and (d) are what holds.

## 3. Neural and opinion dynamics

- Hopfield's energy is a Lyapunov function for symmetric weights (1982, DOI 10.1073/pnas.79.8.2554; 1984, DOI 10.1073/pnas.81.10.3088). Asymmetric networks produce ordered sequences, Proposition 5's peaks in loop order (Sompolinsky and Kanter 1986, DOI 10.1103/PhysRevLett.57.2861). Non-reciprocal systems have no free energy (arXiv 2003.13176). All verified live.
- **Lagrangian and Hamiltonian neural networks** (Cranmer et al., arXiv 2003.04630; Greydanus et al., arXiv 1906.01563; both verified live) build in energy conservation, which is wrong for a driven, dissipative law. Gruver et al. (arXiv 2202.04836, verified live) found that their gains come from modelling acceleration, not from conservation.
- **Can a learned Lagrangian find the rules from about 470 weeks?** No:
  - hundreds of weights against one trajectory with a few excursions;
  - Lagrangians are not unique (L, cL and L + dF/dt give the same law; Douglas 1941, from memory);
  - a first-order dissipative law has no standard Lagrangian in its own variables.

  A structured fit with a few parameters, in a form from §1, is the honest version.

## 4. What the Euler-Lagrange reading adds

- **Conserved quantities.** Free motion conserves (η, θ) and the Lorentz charges. The law conserves only probability; it spends |ℓ|² at rate 2Γ|ℓ|².
- **A fact's momentum.** In the cone: lean per unit of descent, tanh η = ρ′/D, in direction θ. Under the law: not an independent variable (Finding 6); the only inertia is the recovery v, and (interpretation) the countermovement is that momentum turning back.
- **Finite speed.** Reach has the causal order of a Lorentz-invariant action; the law's limit is a lattice cone (Finding 7). Lorentz-invariant finite-speed laws exist: Goldstein-Kac and relativistic diffusion (D3).

## 5. Honest assessment

Variational as it stands: free paths and expression lines (geodesics), the lean law (Rayleigh, GENERIC and port-Hamiltonian, all exact), and the symmetric network (Onsager, Hopfield). Not variational, with the standard remedy for each:
- the directed weights K: a quasi-potential plus a path action;
- the excitable threshold and recovery: Freidlin-Wentzell trigger paths, or Galley doubling;
- the cloud chain with the loop push: a level-2.5 or Doi-Peliti action;
- the ratchet in height: no remedy; it is not motion in the cone's time and stays a counting rule.

## What the model could adopt

| Candidate | Type | Equation | Yields | Parameters | Testable on about 470 weeks |
|---|---|---|---|---|---|
| Proper light-time | Action | S = −m∫dτ | Expression lines as geodesics; Lorentz charges | 0 | No |
| Damped-oscillator lean | Action plus Rayleigh | L = ½ȧ² − ½(Γ² + ω²)a², F = Γȧ² | Turn and decay as one law | 2, plus 2 for the clock | Yes: the sign of ω in a complex AR(1) fit |
| Port-Hamiltonian lean | Principle | ẋ = −(ΓI + ωJ)∇U + Bu | Passivity, dU/ds ≤ yᵀu | 3 to 6 | Yes: \|ℓ\| never rises in event-free weeks |
| Onsager's Rayleighian | Principle | minimise Στȧ²/2σ′ + dE/dt | The symmetric null model | about 7 | Yes, as the null the directed law must beat |
| Freidlin-Wentzell or Onsager-Machlup | Action | S = ¼∫\|ȧ − f\|²_{D⁻¹} dt | Path likelihood and trigger paths | about 20 | Likelihood yes; landscape no |
| Level-2.5 cloud action | Action | I = Σ[Q ln(Q/μk) − Q + μk] | Finite action only inside the cone; entropy production | 6 | Yes: current sign, irreversibility |
| Inertial alternative | Action | L = ½\|ℓ̇\|² − V(ℓ) | Drift after the drive stops | 2 or more | Yes: tests Finding 6 |
| Minimum or maximum entropy production | Principle | extremise J·𝒜 | No reliable selection | 0 | No |
| Lagrangian or Hamiltonian neural network | Learned action | L_θ(q, q̇) | An energy-conserving fit | hundreds | No |

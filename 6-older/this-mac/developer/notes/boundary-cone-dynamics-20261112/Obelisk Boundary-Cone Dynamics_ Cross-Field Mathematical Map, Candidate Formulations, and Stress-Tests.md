# Obelisk Boundary-Cone Dynamics: Cross-Field Mathematical Map, Candidate Formulations, and Stress-Tests

The cleanest exact skeleton for the boundary-cone model is an integral-operator system. Outer intensities u_i(t) are fixed-site masses. They drive surface irradiance through a medium kernel K. The surface splits that irradiance into reflected and absorbed parts. The absorbed part feeds a slow structure field σ(s,t) that sets the reflectance. In this system the reflected return to the lattice is exactly R = A·𝒦u, where 𝒦_ij = ∫ K(x_i,s) ρ_A(s) K(x_j,s) dμ(s) is a positive semi-definite kernel. That makes "coalition overlap" literally a Gram matrix. Most of the model reduces to known mathematics: radiosity/Fredholm theory, cost-sharing potential games, Fisher-Rao/replicator flows, fast-slow systems. Two results matter most for design. (1) As specified, the structure–coalition loop is mutually excitatory. It produces lock-in and hysteresis but no cycles. Sustained cycles need an added slow inhibitor or non-reciprocal coupling. (2) With linear reflection, coalition benefit is a pure externality. It produces free-riding, not coalitions, unless the return is nonlinear in irradiance.

## TL;DR

- **Skeleton.** Fixed-lattice intensities u_i, a Beer-Lambert/geometric kernel K, opaque-surface conservation ρ_A + α = 1, and a decaying structure field σ with ρ_A = f(σ) give a well-posed system. The return matrix is a PSD surface-overlap kernel 𝒦 (a random-feature construction). Its linear-relaxation steady state is exactly kernel ridge regression with λ = per-node dissipation rate. HMM/Baum-Welch composes with this as the temporal model of hidden interior structure. It is not equivalent to it.
- **Dynamics.** Fixed aim with symmetric coupling is a gradient (potential) system: phase transitions and hysteresis, no circulation. Steerable aim adds XY/Kuramoto/attention-type dynamics: sharper coalitions, but rank-collapse and gauge artefacts. Cycles, dormancy, and regime shifts need one added ingredient: a slow inhibitory variable (node fatigue, cost drift), non-reciprocal 4-pole coupling, or performative target drift.
- **Traps.** The top risks, in order: (i) area dominance of the base, since a fraction η² of the surface lies within normalized apex-distance η, so the upper half of the height holds only 25% of the area; (ii) free-riding under linear reflection; (iii) kernel rank collapse for far or weakly attenuated nodes; (iv) non-identifiability of interior structure from reflection, which has at best logarithmic stability (Calderón-type); (v) energy and units accounting, plus degeneracy if ∂A is literally a null cone. Runaway ρ_A → 1 is not a freezing absorbing state when structure decays.

## 0. Scope, Tags, and Assumptions

Tags on every mathematical claim: **[EL]** = [Established Literature]; **[FCB]** = [Formal Candidate Bridge]; **[AB]** = [Analogy / Where It Breaks].

ASSUMPTIONS — verify against local file. THE-SPACE.md, OBELISK-WHAT-IT-IS.md and W-083 were not available.

- **A1 (geometry).** ∂A is the lateral surface of a right circular cone, half-angle 45°, apex radius 0, base radius R. η ∈ [0,1] is normalized axial distance from the apex: η = 0 apex (constitutive), η = 1 base (material). The brief's y ∈ [-1,1] maps as η = (1−y)/2. The brief's "2πy" is read as circumference 2πRη = πR(1−y). If THE-SPACE.md defines y differently, every measure below must be re-derived.
- **A2 (levels τ).** "Hyperbolic levels τ" is read as the Milne parameter τ = √(t² − r²), with the cone axis time-like.
- **A3 (4-pole loop).** Four azimuthal sectors (+x, +z, −x, −z) with possibly directed coupling in cyclic order.
- **A4 (W-083).** No symbol carries domain-specific units beyond energy, length, time.

Notation: nodes i = 1..N at fixed x_i outside the cone; intensity u_i(t) ≥ 0 [W]; departure d_i = dist(x_i, ∂A) [m]; surface point s = (η, φ); reflectance ρ_A(s,t) ∈ [0,1); absorptance α = 1 − ρ_A (opaque, no transmission); structure σ(s,t) [J m⁻²].

## 1. Master Cross-Field Map

### 1.1 Geometry of the cone and its interior/exterior

**Surface measure [EL].** On a 45° cone, slant length ℓ = √2·(axial distance) and radius = axial distance. With axial distance Rη: dμ(s) = √2 R² η dη dφ. Total area √2πR² matches the textbook lateral area πRℓ with ℓ = √2R. In y: dμ = (√2/2)πR²(1−y) dy after integrating φ.

**Base dominance [FCB].** The area fraction within apex-distance η is η². The upper half of the height (y > 0) holds 25% of the area; the upper 10% holds 1%. Any area-weighted rule favors the material base quadratically (fixes in Section 3, Q5).

**Milne/hyperbolic slicing [EL].** Inside the future light cone t > r of Minkowski space, ds² = −dτ² + τ² dH²_d; level sets τ = const are hyperboloids. The exterior r > t is foliated by de Sitter slices, ds² = dξ² + ξ² ds²_dS. de Boer and Solodukhin (2003, Nucl. Phys. B 665, 545) used this split to propose Minkowski holography as a family of Euclidean AdS (inside) and dS (outside) problems.

**Where it breaks [AB].** If ∂A is literally the null cone t = r, its induced metric is degenerate and its Lorentzian area is zero. All of ∂A sits at τ = 0; the τ-levels are asymptotic to it but never meet it. So (1) the Euclidean measure dμ must be imposed by fiat; (2) τ cannot be a coordinate on the surface; (3) interior structure on τ-levels couples to the surface only through a singular limit τ → 0. Decision for human review: Euclidean 45° cone with Lorentzian decoration, or a genuine null surface.

### 1.2 Holography, bulk–boundary maps, and DtN

**AdS bulk-to-boundary propagator [EL].** Witten (1998, Adv. Theor. Math. Phys. 2, 253); Gubser, Klebanov, Polyakov (1998, Phys. Lett. B 428, 105). In Poincaré coordinates on AdS_{d+1}: K_Δ(z,x;x′) = c_Δ [z/(z² + |x−x′|²)]^Δ, c_Δ = Γ(Δ)/(π^{d/2}Γ(Δ − d/2)), Δ(Δ − d) = m²L². The bulk field is φ(z,x) = ∫K_Δ φ₀ dx′, and the on-shell action gives ⟨OO⟩ ∝ |x−x′|^{−2Δ}.

**Holographic renormalization [EL].** de Haro, Skenderis, Solodukhin (2001, Commun. Math. Phys. 217, 595); Skenderis (2002, Class. Quant. Grav. 19, 5849). The response ⟨O⟩ is the renormalized radial canonical momentum: a DtN-type map.

**dS/CFT [EL].** Strominger (2001, JHEP 10, 034); Maldacena (2003, JHEP 05, 013), Ψ[φ₀] ≈ Z_CFT[φ₀]. Conjectural, not theorems.

**Boundary CFT [EL].** Cardy (1984, Nucl. Phys. B 240, 514; 1989, Nucl. Phys. B 324, 581): conformal boundary conditions are boundary states; bulk one-point functions ⟨O(x)⟩ ∝ x_⊥^{−Δ}.

**Calderón problem / DtN [EL].** Λ_γ: f ↦ γ∂_n u|_∂Ω with ∇·(γ∇u) = 0, u|_∂Ω = f. Uniqueness: Sylvester–Uhlmann (1987, Ann. Math. 125, 153), n ≥ 3; Astala–Päivärinta (2006, Ann. Math. 163, 265), L^∞ in 2D. Stability is only logarithmic (Alessandrini 1988, Appl. Anal. 27, 153), optimal by Mandache's exponential instability (2001, Inverse Problems 17, 1435).\[1\]\[2\]

**Caffarelli–Silvestre [EL].** (2007, Comm. PDE 32, 1245): (−Δ)^s on ℝⁿ is the DtN map of ∇·(y^{1−2s}∇U) = 0 on ℝⁿ × ℝ₊.\[3\] A nonlocal boundary operator is exactly a local bulk problem one dimension up.\[4\]\[5\]

**Bridge [FCB].** The interior acts on the surface only through a response operator Λ_int: incident boundary data ↦ boundary flux/re-emission. If the interior is a linear medium with coefficient γ(σ), Λ_int = Λ_{γ(σ)} is a DtN map. Then a local interior PDE induces a nonlocal surface operator, and recovering σ from surface data is a Calderón problem: severely ill-posed.

**Where it breaks [AB].** AdS/CFT needs a conformal boundary at infinite distance and large-N gauge duals. Only the propagator/DtN structure transfers, not the duality claims.

### 1.3 Open systems, dissipation, collective coherence

**Schwinger–Keldysh [EL].** Schwinger (1961, J. Math. Phys. 2, 407); Keldysh (1964, Zh. Eksp. Teor. Fiz. 47, 1515). Closed-time-contour in-in functional with fields ψ±; retarded responses and noise kernels separate.

**Feynman–Vernon / Caldeira–Leggett [EL].** Feynman–Vernon (1963, Ann. Phys. 24, 118); Caldeira–Leggett (1983, Physica A 121, 587). A system q coupled linearly to an oscillator bath with spectral density J(ω) obeys M q̈ + ∫₀^t γ(t−t′) q̇(t′) dt′ + V′(q) = ξ(t), with γ(t) = (2/πM)∫ J(ω)/ω cos ωt dω and classical noise ⟨ξ(t)ξ(t′)⟩ = M k_B T γ(t−t′). Ohmic J = Mγ₀ω gives memoryless friction.

**Bridge [FCB].** Treat the medium as a bath. The "departure tax" is then an effective friction on each node, computable from J(ω) and node–surface coupling. Fluctuation-dissipation forces matched noise: dissipation without noise is inconsistent at finite temperature.

**Dicke superradiance [EL].** Dicke (1954, Phys. Rev. 93, 99): N emitters on one mode radiate with intensity ∝ N².\[6\] Equilibrium transition: Hepp–Lieb (1973, Ann. Phys. 76, 360); Wang–Hioe (1973, Phys. Rev. A 7, 831).\[7\] For H = ω_c a†a + ω_z S_z + (2λ/√N)(a+a†)S_x, λ_c = √(ω_c ω_z)/2 at zero temperature; the factor depends on normalization and counter-rotating terms (Kirton, Roses, Keeling, Dalla Torre 2019, Adv. Quantum Technol. 2, 1800043).\[6\] No-go: Rzążewski, Wódkiewicz, Żakowicz (1975, Phys. Rev. Lett. 35, 432) showed the A² term with Thomas–Reiche–Kuhn strength (D ≥ Ω₀²/ω_eg) removes the equilibrium transition;\[6\]\[7\] Kirton et al. note its validity "is still debated."\[6\] Driven-dissipative versions show nonequilibrium transitions.

**Bridge and break [AB].** Many emitters on one shared mode gaining collectively (return ∝ N², cost ∝ N) is the closest physical template for the coalition free lunch. It breaks because (1) Dicke gain needs phase-locked emitters, whereas u_i are incoherent powers that add linearly; (2) the A² no-go shows a naive coupling term can create a spurious transition that full energy accounting removes. An Obelisk coalition gain must survive a complete energy budget (Q5, trap v).

**Lindblad and dissipative transitions [EL].** Lindblad (1976, Commun. Math. Phys. 48, 119): ρ̇ = −i[H,ρ] + Σ_k(L_kρL_k† − ½{L_k†L_k,ρ}). Dissipative phase transitions are steady-state non-analyticities tied to closing of the Liouvillian gap (Minganti, Biella, Bartolo, Ciuti 2018, Phys. Rev. A 98, 042118; Kessler et al. 2012, Phys. Rev. A 86, 012116).\[8\] Non-reciprocal transitions are controlled by exceptional points and produce time-dependent chiral phases (Fruchart, Hanai, Littlewood, Vitelli 2021, Nature 592, 363).\[9\]

**Bridge [FCB].** Linearize any formulation at a steady state: coalition onset is a real eigenvalue crossing zero; circulation onset is a Hopf pair or exceptional-point coalescence. The Jacobian spectrum is the order-parameter diagnostic.

### 1.4 Radiative transfer and thermodynamics

**Radiative transfer [EL].** Chandrasekhar (1950, *Radiative Transfer*); Modest, *Radiative Heat Transfer*; Howell–Siegel–Mengüç, *Thermal Radiation Heat Transfer*. (1/c)∂_tI + Ω̂·∇I = −(κ_a + κ_s)I + κ_aI_b + (κ_s/4π)∫p I dΩ′. Beer–Lambert: I = I₀exp(−∫κ dℓ). Diffusion (P1): −∇·(D∇Φ) + κ_aΦ = S, D = [3(κ_a + κ_s′)]⁻¹, point-source Green function e^{−μ_eff d}/(4πDd), μ_eff = √(κ_a/D).

**View factors [EL].** dF = cosθ₁cosθ₂ dA₂/(πd²); reciprocity A_iF_ij = A_jF_ji; Σ_jF_ij ≤ 1. A convex surface has zero self-view factor, so the cone's lateral surface does not irradiate itself.

**Radiosity / rendering [EL].** J(s) = Φ(s) + ρ(s)∫F(s,s′)J(s′)dA′ is a Fredholm equation of the second kind; its Neumann series converges when ‖ρF‖ < 1.\[10\] Gebhart's absorption-factor method (1961, Int. J. Heat Mass Transfer 3, 341) sums all multiple reflections.\[7\] Kajiya's rendering equation (1986, ACM SIGGRAPH Comput. Graph. 20(4), 143) is the directional generalization.\[7\]

**Kirchhoff [EL].** α_λ,θ = ε_λ,θ for a surface in local thermodynamic equilibrium. For an opaque surface ρ + α = 1 is energy conservation and always holds. α = ε fails for non-thermal (luminescent, pumped) emission.

**Bridge [FCB].** Obelisk's reflect/absorb split is exactly ρ_A + α = 1, which always holds. Kirchhoff binds the cone's emission Φ_A only if it is thermal; then highly reflective patches also emit less. A designed "constitutive field" makes ∂A a pumped boundary, and Φ_A is a free function.

**Prigogine [EL].** Minimum entropy production holds only in the linear near-equilibrium regime with Onsager reciprocity (Prigogine 1947; Glansdorff & Prigogine 1971). Far from equilibrium no general extremum principle is established; Turing (1952, Phil. Trans. R. Soc. B 237, 37) is the canonical pattern mechanism.

**Where it breaks [AB].** "Absorbed flux builds persistent structure" cannot be derived from an entropy extremum. It must be posited: ∂_tσ = χ·(absorbed power) − decay.

**Physical analogues [EL].** Optical bistability (Gibbs 1985, *Optical Bistability*); saturable absorbers α(I) = α₀/(1 + I/I_sat); phase-change materials switching amorphous ↔ crystalline with large reflectance contrast (Wuttig & Yamada 2007, Nature Materials 6, 824); the photorefractive effect.

**Bridge [FCB].** Phase-change media are the best template for "absorbed work raises reflectance, with memory": bistable, history-dependent, threshold-switched, reset by a different pulse. They give a physical precedent for a hysteretic ρ_A(σ).

### 1.5 Kernels, RKHS, attention

**Induced kernel is PSD [FCB on EL].** For 𝒦(x,x′) = ∫ K(x,s)ρ_A(s)K(x′,s)dμ(s): Σc_ic_j𝒦(x_i,x_j) = ∫ρ_A[Σ_ic_iK(x_i,s)]²dμ ≥ 0, provided ρ_A ≥ 0 μ-a.e. and K(x,·) ∈ L²(ρ_Aμ). The feature map φ(x) = √ρ_A·K(x,·) gives Mercer's construction (Mercer 1909) and an RKHS (Aronszajn 1950, Trans. AMS 68, 337). Monte Carlo over s gives random features (Rahimi & Recht 2007, NIPS). Bochner's theorem applies only to shift-invariant kernels; the cone breaks translation invariance, so Fourier features exist only in φ. rank 𝒦 ≤ min(N, resolved surface modes). A sign-indefinite "net return" ρ_A − c would break PSD.

**Physical meaning [FCB].** With Lambertian reflection, Helmholtz reciprocity, K = irradiance at s per watt cast from x, and receiving aperture A_i, the power returned to node i is R_i = A_iΣ_j𝒦_iju_j. Diagonal terms are self-return; off-diagonal terms are exactly coalition overlap return. "Relations replace coordinates" is literal: dynamics depends on positions only through 𝒦.

**Kernel ridge regression [EL].** Representer theorem: Kimeldorf–Wahba (1971); Schölkopf, Herbrich, Smola (2001, COLT). f̂ = Σα_i𝒦(·,x_i), α = (𝒦 + λI)⁻¹y, equal to the GP posterior mean with noise variance σ_n² = λ (Rasmussen & Williams 2006). Tikhonov filter 1/(κ_k + λ) on eigenvalues; effective dimension d_eff = tr 𝒦(𝒦 + λI)⁻¹.

**Where "dissipation = λ" is exact [FCB].** If intensities relax linearly, u̇ = f − (λI + 𝒦)u with λ [s⁻¹] per-node dissipation, the unique stable steady state u* = (𝒦 + λI)⁻¹f is exactly the ridge solution with target f. λ is equally exactly a damping term in a resolvent (𝒦 − ω − iλ)⁻¹. **Where only analogy [AB]:** in the nonlinear saturating/replicator dynamics below, λ is not a ridge parameter, and "noise filtering" is exact only in the Gaussian GP reading.

**Nadaraya–Watson → attention [EL].** f̂(q) = Σ_ik(q,x_i)v_i/Σ_jk(q,x_j). Softmax attention is this smoother with the non-PSD kernel exp(q·k/√d); Tsai, Bai, Yamada, Morency, Salakhutdinov (2019, EMNLP) state attention "can be seen as applying kernel smoother over the inputs with the kernel scores being the similarities between inputs."\[11\] Modern Hopfield networks (Ramsauer et al. 2020, arXiv:2008.02217): E = −β⁻¹log Σ_iexp(βx_iᵀξ) + ½ξᵀξ + const; the CCCP update ξ_new = X softmax(βXᵀξ) is attention, converges globally to stationary points, with storage exponential in dimension, building on Krotov–Hopfield (2016, NIPS) and Demircigil et al. (2017, J. Stat. Phys. 168, 288).\[12\]\[13\] In-context learning as implicit regression/gradient descent: von Oswald et al. (2023, ICML); Akyürek et al. (2023, ICLR).

**Bridge [FCB].** Outer node = query; surface patches = keys/values; return = read-out. Softmax normalization Σ_sw_is = 1 is a fixed per-node budget spread over patches: the steerable-aim case (Q2b). β is aim sharpness; large β is a pencil beam and a metastable-to-winner-take-all transition, as in Ramsauer's head analysis.

**Where it breaks [AB].** Attention is row-normalized and lossless; the physical cast is attenuated (∫K dμ < 1) and the return is not normalized. The Hopfield energy is a Lyapunov function only for the budgeted-aim idealization, not the physical energy.

### 1.6 HMM, EM, inference at an opaque boundary

**Foundations [EL].** Baum, Petrie, Soules, Weiss (1970, Ann. Math. Stat. 41, 164): Baum-Welch monotonically increases likelihood. Dempster, Laird, Rubin (1977, JRSS-B 39, 1); Wu (1983, Ann. Stat. 11, 95): convergence only to stationary points. Viterbi (1967, IEEE Trans. IT 13, 260); Rabiner (1989, Proc. IEEE 77, 257); Kalman (1960, J. Basic Eng. 82, 35); Kalman–Bucy (1961); Hamilton (1989, Econometrica 57, 357).

**Identifiability [EL].** Petrie (1969, Ann. Math. Stat. 40, 97); Allman, Matias, Rhodes (2009, Ann. Stat. 37, 3099), generic identifiability up to label permutation; Hsu, Kakade, Zhang (2012, J. Comput. Syst. Sci. 78, 1460), spectral learning under rank conditions.

**Controlled and kernel models [EL].** Input-output HMMs (Bengio & Frasconi 1995, NIPS); POMDPs (Kaelbling, Littman, Cassandra 1998, Artif. Intell. 101, 99); dual control (Feldbaum 1960–61); predictive state representations (Littman, Sutton, Singh 2002). Song, Boots, Siddiqi, Gordon, Smola (2010, ICML) give a nonparametric RKHS-embedded HMM with a local-minimum-free spectral algorithm; kernel Bayes' rule (Fukumizu, Song, Gretton, arXiv:1009.5736); Hilbert-space POMDPs (Nishiyama et al. 2012, UAI).\[14\]\[15\]\[16\]

**Free energy principle [EL].** Friston (2010, Nat. Rev. Neurosci. 11, 127). Critiques: Biehl, Pollock, Kanai (2021, Entropy 23, 293); Aguilera, Millidge, Tschantz, Buckley (2022, Phys. Life Rev. 40, 24), showing the state-based FEP is uninformative about many linear-diffusion systems; Bruineberg, Dołęga, Dewhurst, Baltieri (2022, Behav. Brain Sci. 45, e183), separating instrumental "Pearl blankets" from realist "Friston blankets."\[17\]\[18\]\[19\]

**Bridge [FCB].** A Markov blanket is a conditional-independence boundary; the cone surface is a physical boundary with a transfer operator. They coincide only if all interior–exterior coupling passes through a fully observed surface state (ρ_A, Φ_A). **Where it breaks [AB]:** with σ hidden and only reflections observed, ∂A is a noisy channel, not a blanket; calling it one imports the realist-blanket problems.

**Renaissance Technologies.** Documented: Zuckerman (2019, *The Man Who Solved the Market*) reports Simons recruited Leonard Baum from IDA; Alexander Lipton's review of the book (2021, Quantitative Finance 21(7), 1077–1081) states that Simons and Baum co-authored an IDA paper, "Probabilistic Models for and Prediction of Stock Market Behavior," which "proposed a trading method that could generate annual gains of at least 50 percent" and "is still classified"; IBM speech researchers Robert Mercer and Peter Brown joined later. Anecdote: that Medallion's edge "is" HMM/Baum-Welch. Renaissance has never published its models.\[20\]

### 1.7 Information geometry, transport, Platonic representations, performativity

**Fisher–Rao [EL].** On the simplex, g_ij = δ_ij/p_i is by Chentsov's theorem the unique metric (up to scale) invariant under sufficient statistics (Chentsov 1972). Natural gradient θ̇ = −G⁻¹∇L (Amari 1998, Neural Comput. 10, 251). Replicator dynamics u̇_i = u_i(f_i − f̄) is the Shahshahani gradient flow of the potential in potential games (Shahshahani 1979; Hofbauer & Sigmund 1998).

**Unbalanced transport [EL].** Wasserstein–Fisher–Rao / Hellinger–Kantorovich: ∂_tμ + ∇·(μv) = μα with cost ∫∫(|v|² + α²/4)dμ dt (Chizat, Peyré, Schmitzer, Vialard 2018, Found. Comput. Math.; Liero, Mielke, Savaré 2018, Invent. Math. 211, 969; Kondratyev, Monsaingeon, Vorotnikov 2016, Adv. Differential Equations).\[21\]\[22\] Wasserstein gradient flows: Jordan, Kinderlehrer, Otto (1998, SIAM J. Math. Anal. 29, 1); Otto (2001, Comm. PDE 26, 101); Ambrosio, Gigli, Savaré (2005).

**Bridge [FCB].** On a fixed lattice only masses u_i change. The correct geometry is the pure reaction (Fisher–Rao/Hellinger) part: with metric Σδu_i²/u_i, the gradient flow of Φ is u̇_i = u_i∂_iΦ. Pure Wasserstein transport is wrong because it moves mass between sites. WFR matters only if mass flows between nodes (e.g. recruitment).

**Platonic Representation Hypothesis [EL].** Huh, Cheung, Wang, Isola (2024, arXiv:2405.07987, ICML) measure alignment by mutual k-NN overlap (k = 10) on 1024 samples from the Wikipedia Image-Text dataset (WIT-1024), plus CKA variants (Kornblith et al. 2019, ICML). They note one cross-modal alignment rises only to 0.16 of a maximum 1 and leave open whether that is strong. Critiques: Gröger et al. (2026, arXiv:2602.14486) find global spectral convergence largely confounded by width and depth after calibration, while local-neighborhood agreement survives ("Aristotelian" hypothesis), though Koepke et al. reply that this neighborhood size (k ≈ n/100) is coarse and that "when probing genuinely fine-grained neighborhoods (k ≪ n/100), local agreement collapses"; "Back into Plato's Cave" (Koepke, Zverev, Ginosar, Efros, arXiv:2604.18572) finds that for DINOv2-base versus OpenLlama-3B, mutual kNN scores of 0.135 (k = 10) and 0.058 (k = 1) on WIT-1024 drop to 0.008 and 0.001 on LAION-15M.

**Bridge and break [AB].** PRH is fixed-target convergence. Obelisk's target ∂A shifts with learners' absorbed work: performative, not Platonic. The defensible import: compare learners by kernel or neighborhood alignment, and prefer local-neighbor measures over global geometry.

**Wheeler and Tegmark [AB, philosophy].** "It from Bit" (Wheeler 1990) and the Mathematical Universe Hypothesis (Tegmark 2008, Found. Phys. 38, 101) are metaphysics. Standard criticisms: no testable predictions, a measure problem, Gödel/computability concerns. They supply no equations.

**Performative prediction [EL].** Perdomo, Zrnic, Mendler-Dünner, Hardt (2020, ICML): θ_PS ∈ argmin_θ E_{Z∼D(θ_PS)}ℓ(θ;Z). Repeated risk minimization converges linearly to a unique stable point if ℓ is γ-strongly convex, β-smooth, and the distribution map is ε-sensitive (W₁) with ε < γ/β; strong convexity is necessary.\[23\]\[24\]\[25\] Stateful D_t = Tr(D_{t−1},θ_t): Brown, Hod, Kalemaj (2022, AISTATS).\[26\]\[27\] Lineage: Lucas critique (1976), Soros reflexivity (1987), Goodhart (1975), Muth rational expectations (1961, Econometrica 29, 315).

**Bridge [FCB].** θ = lattice configuration u; D(θ) = surface state (ρ_A, σ). Coalitions aligning to a surface their work reshapes is stateful performative prediction. ε < γ/β (ε = sensitivity of ρ_A to u) is a checkable settle-vs-drift criterion.

### 1.8 Sociophysics, games, mean-field games

**Landau–Ginzburg [EL].** F[φ] = ∫[½|∇φ|² + ½rφ² + (g/4!)φ⁴ − hφ]. Model A: ∂_tφ = −ΓδF/δφ + ξ; Model B: ∂_tφ = Γ∇²δF/δφ + ξ (Hohenberg & Halperin 1977, Rev. Mod. Phys. 49, 435). u_i are non-conserved, so Model A applies; Model B only under a global budget Σu_i = const.

**Random-field Ising and social models [EL].** Imry–Ma (1975, Phys. Rev. Lett. 35, 1399); hysteresis and avalanches (Sethna et al. 1993, Phys. Rev. Lett. 70, 3347; Sethna, Dahmen, Myers 2001, Nature 410, 242); Bouchaud (2013, J. Stat. Phys. 151, 567); Brock & Durlauf (2001, Rev. Econ. Stud. 68, 235); review Castellano, Fortunato, Loreto (2009, Rev. Mod. Phys. 81, 591), covering voter, Sznajd, Deffuant and Hegselmann–Krause models.

**Synchronization [EL].** Kuramoto θ̇_i = ω_i + (K/N)Σsin(θ_j − θ_i) (Strogatz 2000, Physica D 143, 1; Acebrón et al. 2005, Rev. Mod. Phys. 77, 137); Sakaguchi–Kuramoto (1986, Prog. Theor. Phys. 76, 576); chimeras (Abrams & Strogatz 2004, Phys. Rev. Lett. 93, 174102).

**Glasses and memory [EL].** Sherrington–Kirkpatrick (1975, Phys. Rev. Lett. 35, 1792); Parisi (1979); Hopfield (1982, PNAS 79, 2554), capacity ≈ 0.138N (Amit, Gutfreund, Sompolinsky 1985, Phys. Rev. Lett. 55, 1530).

**Mean-field games [EL].** Lasry & Lions (2007, Jpn. J. Math. 2, 229); Huang, Malhamé, Caines (2006, Commun. Inf. Syst. 6, 221); Carmona & Delarue (2018). −∂_tv − νΔv + H(x,∇v) = F(x,m); ∂_tm − νΔm − ∇·(m∂_pH) = 0. In potential MFGs, F = δℱ/δm and equilibria are critical points of a variational problem.

**Games [EL].** Congestion/potential games (Rosenthal 1973, Int. J. Game Theory 2, 65; Monderer & Shapley 1996, Games Econ. Behav. 14, 124). Shapley fair-cost network design always has a pure Nash equilibrium with price of stability ≤ H(k) = Σ_{j≤k}1/j, tight in directed networks (Anshelevich, Dasgupta, Kleinberg, Tardos, Wexler, Roughgarden 2008, SIAM J. Comput. 38, 1602).\[28\]\[29\]\[30\] Supermodular games (Topkis 1979; Milgrom & Roberts 1990, Econometrica 58, 1255); club goods (Buchanan 1965, Economica 32, 1); Tiebout (1956); Schelling (1971); Granovetter thresholds (1978, Am. J. Sociol. 83, 1420); hedonic games (Bogomolnaia & Jackson 2002).

**Bridge [FCB].** "A lit patch costs work shared by co-casters" is the Shapley fair-cost game: patch = facility with cost c_s split equally among users. Equilibria exist; price of stability ≤ H(k). **Where it breaks [AB]:** Obelisk's sharing is physical; whether co-casters lower marginal cost depends on nonlinearity (Section 2.1, A6).

## 2. Candidate Mathematical Formulations

### 2.1 Formulation (A): Minimal replicator/gradient flow with surface conservation

**(A1) Kernel [FCB on EL].** K(x,s) = a(θ_x;β_ap)·V(x,s)·cos⁺θ_s·e^{−κ|x−s|}/(π|x−s|²) [m⁻²]. a = aperture profile, half-angle β_ap, ∫a dΩ = 1; V = visibility; κ = extinction [m⁻¹]. In a scattering medium use e^{−μ_eff d}/(4πDd).

**(A2) Irradiance and return [FCB].** E(s,t) = Σ_iK(x_i,s)u_i [W m⁻²]; reflected ρ_AE; absorbed (1 − ρ_A)E; R_i = A_i∫K(x_i,s)ρ_AE dμ = A_iΣ_j𝒦_iju_j.

**(A3) Structure [FCB].** ∂_tσ = χ(1 − ρ_A(σ))E − σ/T_d + D_σΔ_{∂A}σ; χ ∈ (0,1] conversion efficiency (rest is heat); T_d depreciation time [s]; D_σ [m² s⁻¹]; Δ_{∂A} Laplace–Beltrami on the cone.

**(A4) Reflectance [FCB].** ρ_A(σ) = ρ_min + (ρ_max − ρ_min)σⁿ/(σⁿ + σ_*ⁿ), 0 ≤ ρ_min < ρ_max < 1.

**(A5) Nodes, common-interest version [FCB].** u̇_i = u_i[∂_iΦ − c_i − γu_i] + ν, with Φ(u,σ) = b∫ρ_AG(E)dμ, ∂_iΦ = b∫K(x_i,s)ρ_Ag(E)dμ, g = G′; c_i marginal cost; γ effort penalty; ν ≥ 0 noise floor preventing absorbing extinction.

**(A6) Free-riding result [FCB].** For selfish payoff U_i = R_i − c_iu_i with linear g, ∂U_i/∂u_i = A_i𝒦_ii − c_i, independent of all u_j. Linear overlap is a pure externality: co-casters raise i's return but never change i's incentive, so no rational coalition forms. Strategic complementarity needs convex g (a detection threshold E_th or sigmoidal return): ∂²U_i/∂u_i∂u_j ∝ ∫K_iK_jρ_Ag″dμ > 0 (supermodularity), or explicit Shapley sharing of a per-patch maintenance cost. Common-interest Φ (exact potential game) versus selfish payoffs (generally not potential) is a decision for human review.

**Scaling [FCB].** Round-trip return per watt from departure d scales as A_ie^{−2κd}/d⁴, so registering return R_min needs u ≳ R_min d⁴e^{2κd}/A_i: the departure tax is exponential. A node's footprint radius on ∂A is ≈ d tan β_ap; the fraction of its cast landing on the band η < η₀ is ≈ min{1, (Rη₀)²/(d tan β_ap)²}. Constitutive-end work needs d ≲ Rη₀/tan β_ap: "sitting tight against the cone," quantified.

**Conservation [FCB].** Per patch, incident = reflected + absorbed exactly. Absorbed goes to structure (χ) or heat (1 − χ); structure decays to heat at σ/T_d; the medium absorbs 1 − ∫K dμ inbound and again on return. The global budget closes only with all three sinks booked and without counting returned power as incident unless re-cast.

**Steady structure [FCB].** For fixed E (no diffusion), χ(1 − ρ_A(σ*))E = σ*/T_d has a unique stable root, since the left side decreases and the right increases; ρ_A(σ*) < ρ_max and σ* ≤ χT_dE. The surface alone neither runs away nor is bistable when ρ_A is monotone; bistability needs non-monotone (hysteretic) ρ_A or coupling through u.

**Loop sign [FCB].** σ↑ → ρ_A↑ → ∂Φ↑ → u↑ → E↑; absorbed power changes by (1 − ρ_A)dE − Edρ_A. The loop is positive at low reflectance and self-limiting as ρ_A → ρ_max. Result: multistability, hysteresis, lock-in, no intrinsic oscillation.

**Phenomena [FCB].** Coalitions: yes, with convex g. First-order transitions, hysteresis, saturation: yes. Limit cycles: no — with symmetric 𝒦 and common Φ the u-flow is a gradient flow, and the u–σ loop is cooperative (monotone systems: Hirsch; Smith 1995, *Monotone Dynamical Systems*). Fronts along the cone: only with D_σ > 0 and bistability. Freezing: the default.

### 2.2 Formulation (B): Radiosity/Gebhart operator with slow structure

**Fast layer [FCB on EL].** Over all surfaces (outer cones and ∂A): J = Φ + P𝔽J, so J = (I − P𝔽)⁻¹Φ. P = diag(reflectances); 𝔽 = view factors × transmissivity e^{−κd} plus in-scattering; Φ = node casts u_i and the cone field Φ_A(s;σ). The Neumann series converges since ‖P𝔽‖ ≤ ρ_max·(max row sum) < 1 when the medium absorbs. Gebhart factors 𝒢 = (I − 𝔽P)⁻¹𝔽(I − P) give the fraction of j's emission finally absorbed at i. Reciprocity A_i𝔽_ij = A_j𝔽_ji constrains kernels.

**Slow layer [FCB].** ∂_tσ = χq_abs[J](s) − σ/T_d + ∇_{∂A}·(D_σ∇σ) + 𝓡(σ), with q_abs = (1 − ρ_A)·(incident flux) from the fast layer. Interior variant on Milne levels τ: ∂_tσ(τ,·) = ∇·(D∇σ) − σ/T_d, absorbed flux as Neumann data. **[AB]:** if ∂A is null the τ-boundary is singular; use a Euclidean interior or cutoff τ = τ₀ > 0.

**Fast–slow [EL].** With ε = transit time/T_d ≪ 1, Tikhonov–Fenichel theory applies (Fenichel 1979, J. Differential Equations 31, 53): the fast layer slaves to J*(σ); relaxation oscillations arise at folds of an S-shaped critical manifold.

**Adds over (A) [FCB].** Multiple reflections including node-to-node bounces; exact Gebhart bookkeeping; nonlocal σ coupling through 𝔽, so single-field nonlocal patterns, not only two-species Turing. **Cannot [FCB]:** interference, diffraction, phase coherence (Dicke-type N² gain). Free functions: ρ_A(σ), Φ_A(σ), χ, T_d, D_σ, 𝓡, κ(x), phase function.

### 2.3 Formulation (C): Wave/Helmholtz exterior with dynamic impedance boundary

**Exterior field [FCB on EL].** ∂_t²ψ + Γ∂_tψ − c²∇²ψ = Σ_iu_i^{1/2}S_i(x;n_i): amplitude sources with intensity ∝ u_i, aim n_i. In frequency space (∇² + k²(1 + iΓ/ω))ψ = −f; complex k gives Beer–Lambert decay.

**Boundary [FCB].** ∂_nψ = −ikZ(s;σ)⁻¹ψ + Λ_int[σ]ψ. Normal-incidence reflection r = (Z − Z₀)/(Z + Z₀); a passive surface (Re Z ≥ 0) gives |r|² + absorbed fraction = 1. Structure: ∂_tσ = χ·(absorbed flux) − σ/T_d.

**Bath [EL → FCB].** Integrating out the medium (Caldeira–Leggett/Keldysh) gives retarded friction and matched noise on boundary modes. A Lindblad treatment of collective surface modes gives Dicke-type thresholds, subject to the A² caveat.

**Well-posedness [EL].** Exterior Helmholtz with passive Robin data on a Lipschitz boundary plus the Sommerfeld condition is uniquely solvable (Colton & Kress, *Inverse Acoustic and Electromagnetic Scattering Theory*). A cone apex is Lipschitz; near it solutions behave like r^ν with ν from cross-section Laplace–Beltrami eigenvalues (Kondrat'ev 1967, Trans. Moscow Math. Soc. 16, 227), so gradients can be singular. Waves striking the apex produce a diffracted spherical wave (Sommerfeld 1896 for the wedge; Cheeger & Taylor 1982, Comm. Pure Appl. Math. 35, 275 and 487; Melrose & Wunsch 2004, Invent. Math. 156, 235).\[31\]\[32\]\[33\]

**Adds [FCB].** Coherence, interference, apex diffraction, exact DtN response, FDT-consistent noise, azimuthal standing modes, slant travelling waves, N²-type gain for phase-locked casts. **Costs:** most free functions — Z(σ), interior coefficients, S_i, Γ, J(ω) — and the worst inverse problem (Calderón instability).

### 2.4 Comparison

| Criterion | (A) Minimal replicator | (B) Radiosity/Gebhart + slow σ | (C) Wave/impedance + DtN + bath |
|---|---|---|---|
| Free functions | K, ρ_A(σ), g, c, γ, χ, T_d (≈7) | (A) + Φ_A, 𝔽, 𝓡, D_σ (≈10) | (B) + Z(σ), interior γ(σ), J(ω), S_i, phases (≈14+) |
| Surface energy conservation | Exact per patch; global if sinks booked | Exact incl. multiple reflections | Exact flux balance for passive Z; FDT-consistent |
| Apex η → 0 | Measure → 0 (η²); apex starves | Same; apex sees nodes at grazing angles | Diffraction; r^ν fields; needs regularization length |
| Large d | Return ∝ e^{−2κd}/d⁴; footprint ∝ d tan β_ap | Plus diffusion e^{−μ_eff d}/d | Coherent decay e^{−Im k·d}/d; speckle |
| Existence/uniqueness | Lipschitz ODE/PDE → global solutions | Fredholm 2nd kind solvable (‖P𝔽‖ < 1) | Passive Robin–Helmholtz well-posed; nonlinear σ coupling open |
| Coalitions | Yes (convex g or cost sharing) | Yes | Yes, plus coherent (N²) |
| Transitions / hysteresis | Yes (saddle-node) | Yes | Yes, plus Liouvillian-gap type |
| Limit cycles | No without added ingredient | Only at folds with slow inhibitor | Possible via non-reciprocity / exceptional points |
| Waves along cone | Fronts if D_σ > 0 and bistable | Fronts, nonlocal patterns | Fronts plus genuine wave modes |
| Freezing | Default | Default | Default if passive and reciprocal |

## 3. Answers to the Five Hard Questions

### Q1. Unified mathematical skeleton

[FCB] Common skeleton, refined by (A)–(C):
1. **Lattice:** u̇_i = 𝔉_i(u, R(u,σ)), Fisher–Rao/replicator form on fixed sites.
2. **Transfer:** E = 𝕂u, (𝕂u)(s) = Σ_iK(x_i,s)u_i.
3. **Surface split:** reflected ρ_A(σ)E; absorbed (1 − ρ_A(σ))E; ρ_A + α = 1 exactly.
4. **Return:** R = A𝕂*ρ_A𝕂u = A𝒦(σ)u, 𝒦 PSD, the coalition Gram matrix.
5. **Interior:** ∂_tσ = χ(1 − ρ_A(σ))E − σ/T_d + 𝓛σ, 𝓛 = surface diffusion or interior DtN/Milne operator.
6. **Emitted field:** Φ_A(s;σ), thermal (Kirchhoff ε = 1 − ρ_A) or designed (pumped).
7. **Measure:** dμ = √2R²η dη dφ, i.e. (√2/2)πR²(1−y)dy; circumference 2πRη = πR(1−y) is the brief's "2πy" under A1.

Conservation is exact per patch and closes globally once medium, surface-heat and decay sinks are included.

### Q2. Fixed-aim kernel vs steerable orientation

**(a) Fixed kernel.** [EL → FCB] With symmetric 𝒦 and common Φ, u̇ = u ⊙ ∇Φ is a Shahshahani gradient flow: Φ increases, trajectories converge to equilibria, periodic orbits are impossible. Transitions are saddle-nodes, first order with hysteresis for sigmoidal g. Coalition sharpness is capped by the kernel's correlation length on ∂A. Artefacts: replicator extinction (u_i = 0 invariant unless ν > 0); near-degenerate equilibrium manifolds when 𝒦 is near low-rank.

**(b) Steerable aim.** [FCB] Add aim n_i ∈ S²: K(x_i,s;n_i) = a(n_i·ŝ_i(s))×(geometry), ṅ_i = Π_{n_i⊥}∇_{n_i}U_i + noise. Azimuthal symmetry makes aim around the axis an XY/Kuramoto variable. [EL] Mermin–Wagner (1966, Phys. Rev. Lett. 17, 1133) forbids long-range continuous order in 2D with short-range coupling at finite noise; BKT quasi-order follows (Kosterlitz & Thouless 1973, J. Phys. C 6, 1181). [FCB] Coupling through one shared surface is effectively all-to-all, so the system is mean-field, Mermin–Wagner does not apply, and Kuramoto-type transitions exist. [EL] Attention-type dynamics cluster: Geshkovski, Letrouit, Polyanskiy, Rigollet (2023, NeurIPS; 2025, Bull. AMS 62(3), 427–479) prove tokens cluster toward limiting objects and, in 1D, the attention matrix converges to a low-rank Boolean matrix;\[34\]\[35\] Dong, Cordonnier, Loukas (2021, ICML; arXiv:2103.03404) show that without skip connections or MLPs the output of pure attention "converges doubly exponentially to a rank-1 matrix," while skip connections and MLPs prevent this degeneration. [FCB] Artefacts: all nodes aim at one patch (winner-take-all); gauge freedom of global axial rotation; aim–intensity redundancy (tilting away mimics lowering u); aims converging on the singular, measure-zero apex.

**Trade-off [FCB].** (b) gives sharper coalitions, symmetry breaking, and — with Sakaguchi lag or non-reciprocal azimuthal coupling — rotating waves around the cone. It needs an aim temperature β⁻¹, a per-node budget, and an apex cutoff. (a) is robust and analyzable but cannot circulate without added non-reciprocity. No recommendation is locked in.

### Q3. Why doesn't it freeze forever?

[FCB] In (A) as specified, it freezes: the u–σ loop is cooperative and the u-flow is gradient, so trajectories converge to one of several hysteretic coalition states. ρ_A → 1 is not itself the freeze when T_d < ∞: a fully reflecting patch absorbs nothing and its structure decays. Freezing comes from the cooperative loop.

| Mechanism | Required ingredient | Where | Literature |
|---|---|---|---|
| Relaxation oscillation | Slow inhibitor h_i (fatigue), ḣ_i = ε(u_i − h_i), cost c_i(h_i) increasing; fast u bistable | (A), (B) | FitzHugh (1961, Biophys. J. 1, 445); Nagumo et al. (1962); van der Pol (1926) [EL] |
| Depreciation alone | Insufficient: σ decay gives a stable fixed point without a fold plus inhibitor | (A) | Fenichel (1979) [EL] |
| Non-reciprocal 4-pole curl | Directed azimuthal coupling J_{q→q+1} ≠ J_{q+1→q} (A3) | (A) antisymmetric 𝒦 part; (C) | Fruchart et al. 2021 [EL]\[36\] |
| Cyclic dominance | Sector q's structure suppresses q+1's reflectance | (A), (B) | May & Leonard (1975, SIAM J. Appl. Math. 29, 243); Kerr et al. (2002, Nature 418, 171) [EL] |
| Predator–prey | Reflection wears structure (−δρ_AEσ term) | (A), (B) | Lotka (1925); Volterra (1926); Goodwin (1967) [EL] |
| Excitable media | Refractory period after lighting; threshold re-ignition | (B) with D_σ | Wiener & Rosenblueth (1946) [EL] |
| Performative drift | ε > γ/β, so repeated best response fails to converge | (A) discrete updates | Perdomo et al. 2020; Brown et al. 2022 [EL]; Minsky analogy [AB] |
| Self-organized criticality | Slow drive, threshold release, open boundaries; universality contested | (B) lattice | Bak, Tang, Wiesenfeld (1987, Phys. Rev. Lett. 59, 381) [EL]; limits [AB] |
| Opposite risk: glassy aging | Quenched disorder in K plus frustration → many metastable states | all | SK 1975; Bouchaud (1992, J. Phys. I) [EL] |

**Minimal Hopf ingredient [FCB].** Reduce a patch to fast coalition intensity U, slow structure σ, slow fatigue h: εU̇ = −U + S(wρ_A(σ)U − θ − h); σ̇ = χ(1 − ρ_A(σ))kU − σ/T_d; ḣ = (U − h)/T_h. Without h the (U,σ) Jacobian sign pattern gives bistability only. With h the system has FitzHugh–Nagumo structure (fast activator, slow inhibitor); a Hopf bifurcation occurs when the fast-branch slope exceeds 1/w and T_h is long enough. One added slow inhibitor — fatigue, cost drift, return novelty decay, or an antisymmetric coupling block — is the minimal addition.

### Q4. The boundary-inference bridge

The layers compose; they are not equivalent.
1. **Observation operator (static) [FCB].** Given σ, casts map linearly to returns, R = A𝒦(σ)u. KRR/GP and attention are one-step linear smoothers on this fixed kernel — KRR with PSD 𝒦, attention with a normalized non-PSD exponential kernel valid only for budgeted aim.
2. **Hidden dynamics (temporal) [FCB].** σ(t), or a discretized regime z_t, evolves by the structure equation; returns R_t are emissions. Discretized, this is an IOHMM with P(z_{t+1}|z_t,u_t); linearized and continuous, a Kalman–Bucy filter. Baum-Welch/EM estimates parameters; forward-backward or Kalman gives the posterior over σ.
3. **Composition [EL → FCB].** Kernel embeddings of HMMs (Song et al. 2010) and kernel Bayes' rule (Fukumizu et al.) represent emission and transition operators as conditional-embedding operators in an RKHS; Hilbert-space POMDPs (Nishiyama et al. 2012) add actions. "Kernel = emission operator, HMM = interior dynamics" is rigorous. "Attention = Baum-Welch" is not.
4. **Self-reference [EL → AB].** EM guarantees monotone likelihood only under a fixed generative model (Wu 1983: stationary points). Here casts u_t are chosen from the current estimate and alter σ, so the data distribution depends on the estimator. This is a POMDP with dual control (Feldbaum): the separation principle holds for linear-Gaussian-quadratic problems and fails under dual effect. Equivalently it is stateful performative prediction; monotonicity is lost and convergence needs an ε < γ/β-type contraction or game analysis. Active inference offers vocabulary, not a convergence theorem, and its generality is disputed (Aguilera et al. 2022).

### Q5. Failure modes: what breaks first

**(i) Area dominance and apex starvation [FCB].** Area within apex-distance η is η²; with footprint reach (Rη₀)²/(d tan β_ap)², area-weighted objectives send energy to the base, and the constitutive end is double-starved. Options (not chosen): (a) per-height measure dμ/(2πRη) ∝ dη; (b) log-height dη/η, divergent at the apex, needs η_min; (c) per-level budgets ∫_{level}E dφ = B(η); (d) height weight w(η) in Φ. Each choice changes which coalitions form and is a governing-law decision.

**(ii) Runaway and absorbing states [FCB].** ρ_A → 1 freezes only if T_d = ∞ or ρ_A(σ) is hysteretic with memory; otherwise a reflecting patch starves its own maintenance. The true absorbing states are u_i = 0 under replicator flow, unrecoverable without ν > 0. Lock-in among hysteretic states breaks ergodicity.

**(iii) Kernel collapse [FCB].** Small κ and far nodes (d ≫ R) make all K(x_i,·) alike: 𝒦 → rank-1 ∝ 𝟙𝟙ᵀ, one indistinguishable mega-coalition. Large κ makes 𝒦 near-diagonal: no overlap. Coalitions need the kernel correlation length on ∂A comparable to footprint spacing. Diagnostics: eigenvalue decay of 𝒦 and d_eff(λ). The steerable analogue is attention rank collapse.

**(iv) Non-identifiability [EL → FCB].** N fixed nodes give at most N(N+1)/2 numbers 𝒦_ij = ∫K_iK_jρ_Adμ: a finite moment problem; every component of ρ_A orthogonal to span{K_iK_j} is invisible. Recovering interior σ via a DtN map has at best logarithmic stability (Alessandrini 1988), which is optimal (Mandache 2001). HMM parameters are identifiable only up to label permutation and under rank conditions. Finite-dimensional parametrization of σ restores Lipschitz stability; otherwise strong priors are needed.

**(v) Energy and units [FCB].** Do not count returned power as both reward and re-incident cast. Book sinks (medium absorption, heat 1 − χ, decay σ/T_d) and sources (node supply, Φ_A). Reciprocity-violating kernels encode hidden non-reciprocity; allowed for the 4-pole loop only if explicit. Kirchhoff binds Φ_A only if thermal. σ is in J m⁻², rates in W m⁻²; utility weights b, c break W-083 domain independence unless dimensionless. K ∝ d⁻² diverges at contact, so impose d ≥ d_min. The apex has zero measure, r^ν fields in (C), and diffraction.

**Additional traps [FCB].** (vi) Free-riding under linear reflection (A6). (vii) Null-cone degeneracy: zero area, τ-levels never meet ∂A (Section 1.1). (viii) Dicke-type spurious transitions: a coalition gain that exists only because a compensating energy term (the A² analogue) was omitted.

## 4. Novelty Audit

| Claimed ingredient | Reduces to (and limit) | Residual |
|---|---|---|
| Reflect/absorb conservation; absorbed work builds reflective structure | ρ + α = 1 [EL]; phase-change/saturable/photorefractive media [EL]; niche-construction feedbacks [AB] | Small: a modeling choice, not new mathematics |
| Cone area scaling 2πRη, base → apex | Weighted measure on a surface of revolution [FCB] | Moderate: the joint effect of quadratic area dominance and footprint reach (d tan β_ap) on which levels can host coalitions is not a named phenomenon in the reviewed literature |
| Departure dissipation | Beer–Lambert/diffusion Green function [EL]; distance-decay gravity models [AB] | None |
| Fixed lattice, two-way coupling to one surface | Shared-resource mean-field coupling (Dicke mode, Kuramoto mean field, MFG) [EL]; radiosity enclosure [EL] | Small: interaction is a Gram matrix 𝒦 = K diag(ρ_Adμ)Kᵀ whose weights are a dynamical field — structured low-rank adaptive interaction, close to attention with learned keys |
| Coalitions from cost sharing | Shapley fair-cost design, PoS ≤ H(k); supermodular games; club goods [EL] | None, once nonlinearity is added |
| Domain-independent coupling | DtN/response-operator formalism [EL]; Markov blankets [AB] | Philosophical, not mathematical |
| Self-referential target | Stateful performative prediction [EL]; reflexivity [AB] | Small: performative loop through a conserved spatial reflectance field |

[FCB] Summary: each piece is known. The residual novelty is the composition — a conserved reflect/absorb split feeding a decaying reflectance field that weights a Gram-structured interaction on a measure with quadratic base dominance — together with its free-riding and apex-starvation consequences.

## 5. Recommended Stress-Tests (for human review; no law chosen)

1. **Linear stability of (A).** Jacobian of (u,σ) at the symmetric equilibrium; conditions on (g″, ∂ρ_A/∂σ, χT_d) for coalition onset; confirm no complex pair without an inhibitor.
2. **Spectrum of 𝒦.** For d ∈ {0.1R, R, 10R} and κR ∈ {0.1, 1, 10}: eigenvalues and d_eff(λ); locate collapse and isolation regimes.
3. **PSD and reciprocity audit.** Verify 𝒦 ⪰ 0 for admissible ρ_A and A_i𝒦_ij = A_j𝒦_ji; decide how non-reciprocity is booked energetically.
4. **Potential-game test.** Check ∂²U_i/∂u_i∂u_j = ∂²U_j/∂u_j∂u_i for selfish payoffs with sigmoidal g; if potential, compute price of stability versus H(k).
5. **Free-riding threshold.** Minimal convexity (E_th) at which strategic complementarity and coalition equilibria appear.
6. **Minimal Hopf.** Locate the Hopf curve in (w, T_h) for the (U,σ,h) reduction; test whether non-reciprocal azimuthal coupling alone yields a rotating wave via an exceptional point.
7. **Apex accessibility.** For each candidate measure, the steady-state fraction of absorbed work at η < 0.25 and the shift in coalition location.
8. **Runaway test.** T_d → ∞ versus finite; confirm ρ_A → ρ_max freezes only when decay-free or hysteretic.
9. **Identifiability.** Rank and null space of ρ_A ↦ {𝒦_ij}; stability constants when σ has M modes.
10. **Performative contraction.** Estimate ε = ‖∂(ρ_A-field)/∂u‖ against γ/β; does repeated best response converge?
11. **Energy closure of (B).** Source power = medium absorption + surface heat + structure decay + escape, with no double counting.
12. **Geometry decision.** Euclidean versus null cone; if null, specify τ₀ and the induced measure and re-derive 1–11.
13. **Steerable-aim regularization.** Aim temperature below which all aims collapse onto one patch; does a per-node budget prevent apex convergence?

## Caveats

- Assumptions A1–A4 (y↔η mapping, "2πy," τ, 4-pole loop) must be checked against THE-SPACE.md and W-083.
- Several PRH critiques are 2026 preprints, not yet peer-reviewed; Huh et al. is peer-reviewed (ICML 2024).\[37\]\[38\]\[39\]
- dS/CFT and Minkowski holography are conjectural.
- The Dicke no-go theorem's applicability to specific realizations remains debated.\[6\]
- Claims that Renaissance's current models use HMMs are unverified; only the hiring history and the Simons–Baum IDA paper are documented.\[20\]\[40\]

## Sources

1. [Electrical impedance tomography and Calderón's problem](https://sites.math.washington.edu//~gunther/publications/Papers/calderoniprevised.pdf)
2. [STABILITY ESTIMATES FOR THE INVERSE FRACTIONAL CONDUCTIVITY PROBLEM](https://arxiv.org/pdf/2210.01875)
3. [Local convergence of the FEM for the integral fractional Laplacian](https://arxiv.org/pdf/2005.14109)
4. [\[PDF\] An Extension Problem Related to the Fractional Laplacian](https://www.semanticscholar.org/paper/An-Extension-Problem-Related-to-the-Fractional-Caffarelli-Silvestre/01cb3497a64e17ea486ba87dc7880b0291e5913f)
5. [Caffarelli–Silvestre Extension Method](https://www.emergentmind.com/topics/caffarelli-silvestre-extension)
6. alphaXiv
7. OpenAlex
8. [\[PDF\] Spectral theory of Liouvillians for dissipative phase transitions](https://www.semanticscholar.org/paper/Spectral-theory-of-Liouvillians-for-dissipative-Minganti-Biella/a48c90f9635922aef3062b50bfcdc15fb4185b09)
9. [Non-reciprocal phase transitions](https://www.nature.com/articles/s41586-021-03375-9)
10. [Solving the radiation equation - ENERGY .concord.org](https://energy.concord.org/energy2d/papers/radiosity_solver.pdf)
11. [Transformer Dissection: A Unified Understanding of Transformer's Attention via the Lens of Kernel](https://arxiv.org/pdf/1908.11775)
12. [Hopfield Networks is All You Need](https://arxiv.org/pdf/2008.02217)
13. [Hopfield Networks is All You Need — Lacuna](https://lacuna.tiptreesystems.com/work/hopfield-networks-is-all-you-need/wrk_de846cbeb2d0a5352c9e01584ace81c2)
14. [Hilbert Space Embeddings of Hidden Markov Models](https://figshare.com/articles/Hilbert_Space_Embeddings_of_Hidden_Markov_Models/6475772)
15. [Kernel Bayes' rule](https://arxiv.org/pdf/1009.5736)
16. [Hilbert space embeddings of POMDPs](https://dl.acm.org/doi/10.5555/3020652.3020720)
17. [Regarding Flows Under the Free Energy Principle: A Comment on "How Particular is the Physics of the Free Energy Principle?" by Aguilera, Millidge, Tschantz, and Buckley](https://arxiv.org/pdf/2205.07793)
18. [arXiv:2204.13576v1 \[cond-mat.stat-mech\] 28 Apr 2022](https://arxiv.org/pdf/2204.13576)
19. [\[PDF\] The Emperor's New Markov Blankets](https://www.semanticscholar.org/paper/The-Emperor's-New-Markov-Blankets-Bruineberg-Do%C5%82%C4%99ga/bae9b60b9f1a6a6ff1f07ccecee0ee8bac4622a1)
20. [When AI Stocks Plunge in a Month, Are You Buying a Pullback or a Crash?](https://90spminvestingeng.substack.com/p/when-ai-stocks-plunge-in-a-month)
21. [\[PDF\] An Interpolating Distance Between Optimal Transport and Fisher–Rao Metrics](https://www.semanticscholar.org/paper/An-Interpolating-Distance-Between-Optimal-Transport-Chizat-Peyr%C3%A9/400d517d1e51c4f292bac4f5f336745b6f8d4ec0)
22. [An Interpolating Distance Between Optimal Transport and Fisher--Rao Metrics](http://angkor.univ-mlv.fr/~vialard/publication/chizat-2018/)
23. [Performative Prediction: Past and Future](https://arxiv.org/html/2310.16608v2)
24. [Performative Prediction Juan C. Perdomo Tijana Zrnic \* 1 unner 1 \* 1](https://proceedings.mlr.press/v119/perdomo20a/perdomo20a.pdf)
25. [Performative Prediction: Theory and Practice Juan Perdomo](https://www2.eecs.berkeley.edu/Pubs/TechRpts/2023/Archive/EECS-2023-80.pdf)
26. [Performative Prediction in a Stateful World](https://mlanthology.org/aistats/2022/brown2022aistats-performative/)
27. [Dissecting Performative Prediction: A Comprehensive Survey](https://arxiv.org/pdf/2602.10176)
28. [(PDF) The Price of Stability for Network Design with Fair Cost Allocation](https://www.researchgate.net/publication/2932242_The_Price_of_Stability_for_Network_Design_with_Fair_Cost_Allocation)
29. [On the Price of Stability of Undirected Multicast Games](https://arxiv.org/pdf/1610.06515)
30. [Designing Network Protocols for Good Equilibria∗ Ho-Lin Chen† Tim Roughgarden‡](https://www.timroughgarden.org/papers/cspos.pdf)
31. [Singularities and the wave equation on conic spaces](https://arxiv.org/html/math/0010129)
32. [Propagation of singularities for the wave equation on conic manifolds](https://arxiv.org/html/math/0111255)
33. [Diffraction of singularities for the wave equation on manifolds with corners](https://arxiv.org/pdf/0903.3208)
34. [NeurIPS Poster The emergence of clusters in self-attention dynamics](https://neurips.cc/virtual/2023/poster/71198)
35. [A MATHEMATICAL PERSPECTIVE ON TRANSFORMERS](https://arxiv.org/pdf/2312.10794)
36. [An exceptional view of phase transitions in non-equilibrium systems](https://www.nature.com/articles/d41586-021-00886-3)
37. [Revisiting the Platonic Representation Hypothesis: An Aristotelian View](https://arxiv.org/html/2602.14486v1)
38. [The Platonic Representation Hypothesis](https://arxiv.org/pdf/2405.07987)
39. [Back into Plato's Cave: Examining Cross-modal Representational Convergence at Scale](https://arxiv.org/pdf/2604.18572)
40. [Full article: The Man Who Solved the Market: How Jim Simons Launched the Quant Revolution](https://www.tandfonline.com/doi/full/10.1080/14697688.2021.1901972)

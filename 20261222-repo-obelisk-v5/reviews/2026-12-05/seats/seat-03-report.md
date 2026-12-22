# Seat 3 report: Lorentzian and modular (2026-12-05)

Marks: **read** (source opened, section given), **computed** (done here with sympy/numpy/mpmath, or by the predecessor seat and re-checked), **recalled** (memory, not opened), **inferred** (my own step).

## 1. Verdict

H4 is right as geometry, but it is the wrong Lorentzian reading for the two-setpoint construction. H4 is the same thing as H1 (the determinant form on 2×2 matrices). In it the arms are one spacelike and one timelike direction, and the mirror is an anti-isometry. The reading the construction actually matches makes the **two arms null**, using the flat metric ±dD·dr + r²dθ² (a null orbifold). In that reading the two setpoints are a cell's radar emission and reception events on Γ. The whole solid cylinder (r ≤ 1, 0 ≤ h ≤ 1) is exactly the domain of dependence ("causal envelope") of the finite interface Γ. The outer wall, the base, the axis and the top plane are its four null edges, and the mirror is a true isometry (parity) of the meridian plane. Modular theory gives exact matches for contraction (the dilation flow of the forward cone) and for the mirror in 1+1 (parity, the flip of a chiral tensor product). The modular conjugation J of a wedge is a false friend. Throughout, the ring weight r is the only thing that breaks the mirror. That is why the fold kernel is always the invariant of whatever metric the transport law uses (x² + y² for heat, y² − x² for the H4 wave, xy for the null wave) and never a signature of the cone.

## 2. Dictionary

Pair coordinates x = D, y = r. "Null reading" means the meridian metric g_N = ±dx·dy, or in 3D g_N = ±dD dr + r² dθ².

| Object here | Established object | Status | Mark |
|---|---|---|---|
| H4: (t, r) = (D, r), metric −dD² + dr² + r²dθ² | 2+1 Minkowski; identical to H1 via −4 det M = r² − D² (Sym₂(ℝ) with det is ℝ^{2,1}, SL(2,ℝ) acts by congruence) | exact | computed; congruence fact recalled |
| Declared volume r dr dθ dh | Lorentz volume of H4 (√\|g\| = τ² sinh χ in Milne, ρ² cosh η in Rindler) **and** of the null metric (√\|g\| = r/2). More generally, Q + r²dθ² for any constant unimodular Q | exact, but it singles out no metric | computed |
| Interior / cells under H4 | Milne: D = τ cosh χ, r = τ sinh χ / Rindler: D = ρ sinh η, r = ρ cosh η, η ≥ 0 | exact | computed |
| Mirror under H4 | (τ, χ)_Milne ↔ (ρ, η)_Rindler with the same numbers; equals −i·Λ(iπ/2), a quarter of the complex boost whose half-turn gives J | exact; it is an **anti-isometry** | computed; boost continuation read (Witten eq. 5.27) |
| Invariants under H4 | invariant: y² − x² = ρ² (= −4 det M). Not invariant: d → d e^{−s} and x + y → (x + y) e^{s} (these are H4's null coordinates); x/y = tanh η; x² + y² = ρ² cosh 2η; the walls. The mirror commutes only with boosts in the point's own meridian | exact | computed |
| Axis and walls under H4 | the cuts r ≤ 1 and D ≤ 1 are the trace norm and the trace (H7), so they fix a frame e (the identity matrix); Euclidean metric = g_L + 2e♭⊗e♭ | exact given the axis vector e | inferred; the g + 2e⊗e construction recalled |
| **Arms (horizontal, vertical)** | **null directions of g_N**; Γ is non-null | exact | computed |
| **Setpoints P_r = (x, x), P_v = (y, y)** | the two null projections of P onto Γ: radar emission and reception events | exact | inferred; radar definition read (Dolby–Gull §2) |
| "Cell iff both setpoints land on the finite cone" | P lies in the causal envelope J⁺(A) ∩ J⁻(R) of the interface segment A → R (R = rim point) | exact | inferred; "causal envelope" read (Dolby–Gull, Conclusion) |
| Solid cylinder r ≤ 1, 0 ≤ h ≤ 1 | domain of dependence of Γ in g_N. Edges: axis and top plane = A's null rays; outer wall and base = R's null rays | exact | inferred; checked by hand |
| Mirror under g_N | parity X → −X about Γ: an isometry of the meridian metric that preserves radar time T = (D + r)/2 | exact in the meridian plane; broken in 3D only by r²dθ² | computed |
| Departure d | round-trip radar time = 2 × radar distance | exact | inferred |
| xy = D·r, x/y | squared proper time from A; e^{−2β} with β the rapidity (Bondi k = e^β). Under the declared volume 2β ~ Exp(1) | exact | computed from the repository's uniform-x/y fact |
| 3D null reading, dD dr + r²dθ² | null (parabolic) orbifold ℝ^{1,2}/⟨null rotation⟩, metric −2dy⁺dy⁻ + (y⁺)²dy², y ~ y + 2π; the axis is its singular null line | exact (Ricci = 0 computed; identification by y⁺ = r, y⁻ = −D/2) | read (Liu–Moore–Seiberg eq. 2.6); computed |
| Γ intrinsically | H4: degenerate (null cone). Null reading: flat plane dx² + x²dθ², **no deficit**. Euclidean: cone with deficit (H11) | exact | computed by hand |
| Contraction | dilation about A = modular group of the forward light cone V⁺ in a conformal net | exact given a conformal net and the vacuum | read (Brunetti–Guido–Longo §1 "The future cone", Thm 2.3(ii)) |
| Cells as a wedge, mirror as J | J_W = CRT: (t, x) → (−t, −x) about the wedge edge; exchanges a wedge with the opposite wedge | **false** as a model of the mirror | read (Witten §5.2, eq. 5.16–5.19) |
| Mirror as a quantum symmetry | in a 1+1 chiral CFT with null coordinates (D, r): parity = flip automorphism of A₊ ⊗ A₋. Unitary, fixes the vacuum, fixes Γ pointwise | exact given that choice (1+1 only) | read (BGL §2, opening paragraph); inferred |
| Cell ↦ boundary arc (v1 `WedgeLorentz`: lform, sep, halfWidth = arccos(D/r), Apart/Crossing/Nested) | pole–polar: a cell is a geodesic of the hyperbolic plane (Klein disk), a point of dS₂ kinematic space; the trichotomy is dS₂ causal separation | exact | read (Czech et al. §2.4, §4.1); inferred from v1's definitions |
| Mirror in Klein picture | sends a cell's geodesic to its foot of perpendicular from the disk centre (the axis). Distance from centre = artanh(x/y) = Rindler η | exact | inferred and checked by hand |

## 3. Theorems that transfer

**T1. Bisognano–Wichmann.** For the vacuum Ω and the algebra of the right wedge U_r = {x > |t|}, Δ_Ω = exp(−2πK) with K the boost generator, and J_Ω = CRT acts as (t, x, ⃗y) → (−t, −x, ⃗y). J exchanges A_r with A_ℓ, so A_r′ = A_ℓ (Haag duality for wedges). Source: Witten, *Notes on some entanglement properties of QFT*, arXiv:1803.04993, §5.2 eqs. 5.10, 5.16–5.19, and §5.3 eq. 5.27, which continues the boost to imaginary rapidity: (t cos 2πb + i x sin 2πb, x cos 2πb + i t sin 2πb). **read.** Hypotheses: a relativistic QFT with positive energy, a Poincaré-invariant vacuum, and a wedge region. Here: no wedge is natural. Under H4 the cells are only the future half of a meridian wedge, cut at r = 1. **What it gives:** J's geometric action is the half-turn of the complex boost (b = 1/2). The mirror is the quarter-turn (b = 1/4) times −i, which does not map real points to real points. So BW explains the relation of the mirror to modular theory as "half of J", but it does not supply the mirror as an operator. **computed.**

**T2. Modular flow of the future cone = dilations (conformal nets).** For a conformal net, Δ_O^{it} = U(Λ^O_t) for every double cone, wedge and light cone O. For V⁺ the flow Λ^{V⁺}_t is the dilation group D(e^t). Source: Brunetti–Guido–Longo, *Modular structure and duality in conformal QFT*, funct-an/9302008, §1 (the three listed regions) and Thm 2.3(ii); the free-field case is Hislop–Longo 1982 (**recalled**, not opened). **read.** Hypotheses: conformal covariance, positive energy, the vacuum. The program would have to choose a conformal law. **What it gives:** contraction toward A is exactly the interior's modular flow, and fixing only A is the fixed-point set of that flow. x/y is invariant under it. **inferred.**

**T3. Double-cone (diamond) flow in 1+1 and the cross-ratio.** By the same theorem, the diamond's flow acts on each null coordinate by a Möbius flow fixing the tips. With null coordinates (x, y) ∈ [0,1]², take f_λ(z) = e^λ z / (1 − z + e^λ z). Acting as (x, y) ↦ (f_λ(x), f_λ(y)), it preserves Γ, A, R, the cell/interior split, both setpoint maps and the mirror. The cross-ratio χ = x(1 − y) / (y(1 − x)) of the four interface points (A, P_r; P_v, R) is invariant (**computed**). χ is the finite-interface version of x/y (send R to infinity). **inferred.**

**T4. Parity in chiral theories.** "For chiral theories ... parity corresponds to the flip automorphism of the tensor product" (BGL §2). **read.** Hypotheses: a 1+1 net that splits as A₊ ⊗ A₋ with isomorphic factors; the null coordinates are D and r. **What it gives:** a rigorous model of "two distinct fields exchanged by an involution that fixes the interface pointwise". It is unitary, not antiunitary, and it exchanges the algebras of the interior and cell half-diamonds. These algebras are **not** commutants of each other: points on the two sides of Γ are causally related. **inferred.**

**T5. Radar coordinates.** τ± are the earliest reception and latest emission times on the worldline; radar time is ½(τ⁺ + τ⁻) and radar distance ½(τ⁺ − τ⁻). Radar time is unique for events in the causal envelope (the future of departure intersected with the past of return). Source: Dolby–Gull, *On radar time and the twin paradox*, gr-qc/0104077, §"Radar time and radar distance" and Conclusion. **read.** Met exactly in the meridian plane with Γ as the worldline. Each cell's (D, r) is its (τ⁻, τ⁺).

**T6. Kinematic space.** For intervals (u, v) on a line, the metric ds² = ∂²S/∂u∂v du dv has u and v null. Nesting is timelike, crossing or disjoint is spacelike, and a shared endpoint is null. For the vacuum, S = (c/3) log sin((v − u)/2) gives dS₂. The volume form is conditional mutual information (CMI). Source: Czech–Lamprou–McCandlish–Sully, arXiv:1505.05515, §2.1, §2.4, §4.1 eqs. 2.4, 2.17, 4.5. **read.** This is the same null structure as g_N, with the opposite sign choice (departure plays the role of time and Γ is the asymptotic past). It makes H5 exact. v1's `WedgeLorentz` trichotomy is this causal trichotomy in the Klein/pole–polar form (**inferred** from v1's definitions lform, sep, halfWidth).

**T7 (new here, computed). Fold kernel = the law's own invariant.** Take any constant mirror-symmetric metric on the meridian, with inverse [[α, β], [β, α]], ring weight y and Laplace–Beltrami law. The fold's hidden term is

xy·(L − L′) = α(xF_y − yF_x) + β(xF_x − yF_y),

and it vanishes exactly on functions of Q = α(x² + y²) − 2βxy. Euclid (β = 0) gives the repository's F_y/y − F_x/x with kernel f(x² + y²). The null wave (α = 0) gives (2/xy)(xF_x − yF_y) with kernel f(Dr). The H4 wave is not mirror-symmetric (its mirror is an anti-isometry). Its natural fold is the sum, with hidden term F_y/y + F_x/x = (1/xy)·(boost generator) and kernel f(y² − x²). **computed**, all three by sympy. **What it gives:** the leak-free patterns record the transport law's metric, not the cone. This confirms, and explains, the repository's finding that cone and cylinder share the fold limit.

**T8 (new here, computed). Domain of dependence for the arm-characteristic law.** The 2+1 null-orbifold wave operator on axisymmetric fields is 4F_xy + 2F_x/y. Its general solution is Φ(x)/√y + g(y), and

u(x, y) = U(y) − y^{−1/2} ∫ₓʸ √s · u_x(s, s) ds,  with U(s) = u(s, s).

So a cell's value is fixed by the interface data between its two setpoints and nowhere else (**computed**: residual 0, formula check 0). Its Riemann function is the elementary √(y/η) (**computed by hand**: it satisfies the adjoint equation and the characteristic conditions). The causal claim carries to 3D because causal curves of dD dr + r²dθ² project to causal curves of the meridian (**inferred**). The classical background is Riemann's method and characteristic initial-value problems (**recalled**: Courant–Hilbert II; Friedlander 1975).

**Euclidean companion (computed).** For the program's actual sealed Euclidean law, contraction is diagonalised by a Mellin transform in the distance R from A. The axisymmetric interior modes regular at A with zero normal derivative on Γ are R^ν P_ν(cos φ), with P_ν′(cos 45°) = 0. The degrees are ν = 4.4053, 8.4471, 12.4633, 16.4719. These are non-integer scaling exponents set by the 45° opening alone. A flat Neumann wall gives integers. For the H4 wave the angular parts would be conical (Mehler–Fock) functions on the H² slice and Legendre functions on dS₂ (**recalled**, DLMF §14.20 not opened). For the null law they are exponentials in rapidity (**computed**: homogeneous solutions τ^s e^{−(s+1)β} and τ^s e^{sβ}).

## 4. False friends

- **J as the mirror.** J is antiunitary and maps a wedge to its causal complement through the edge. Here that edge is A, so J would send cells below A to the region above A on the opposite side, where the object has nothing. The mirror fixes Γ, a codimension-1 set. J fixes only the codimension-2 edge. **read + inferred.**
- **"Swap t and x" as a QFT symmetry.** It sends the forward cone to a wedge, so it reverses the orientation of exactly one light ray. With positive energy an antiunitary must reverse the orientation of both light rays and a unitary must reverse neither. So no vacuum-preserving operator implements it. **inferred**, on the standard positive-energy argument (**recalled**). Hence the H4 mirror has no operator model; the null-reading mirror (parity) does (T4).
- **v5 `swap_breaks_time_order`.** True only because it reads D as time. Under radar time T = (D + r)/2 the swap preserves time exactly. **computed.**
- **Fold result as a Lorentz fact.** x² + y² is invariant under neither H4 boosts nor null boosts. The fold kernel is Euclidean because the law is (T7).
- **H11 holonomy as a property of Γ.** The deficit exists only for the Euclidean induced metric. Γ is degenerate in H4 and flat with no deficit in the null reading. It is a property of the ambient metric, not of the cone as a set. **computed by hand.**
- **Uniform x/y as a Lorentz measure.** Pushed forward, it gives sech²η for the H4 rapidity and Exp(1) for 2β. Neither is boost-invariant. Uniformity is a fact about contraction and the ring weight, not a relativistic one. **computed.**

## 5. Strongest rival to my best finding (the null reading)

**Rival:** any two transverse line fields on a plane define a Lorentzian conformal class with those lines as null directions. So "the arms are null" is a tautology. The flatness and the volume match are not special either: Q + r²dθ² is flat with volume ∝ r for every constant unimodular Q. **I accept this for the kinematics** (**inferred**: a warped product over a flat base with a linear warp function and a circle fibre is flat). Even the domain-of-dependence statement only needs Γ to be some non-characteristic increasing curve from A to R. The 45° slope is needed only for the mirror to fix Γ.

**What survives:** content appears once a **law** is chosen, and then the readings make different, testable predictions.
- Under a law whose characteristics are the arms (T8), each cell's reading is a function of the interface data on [P_r, P_v] alone, and the fold kernel is f(Dr).
- Under the Euclidean heat law there is no domain of dependence and the kernel is f(D² + r²).
- Cone against cylinder: under the null law the cylinder's wall r = 1 is **characteristic**, so data on it cannot serve as Cauchy data; the slope-1 cone surface can. Under any elliptic law every surface is non-characteristic, and the geometry enters only through lower-order terms. This may be why every sealed heat host so far lets the cylinder tie (**inferred**; untested).

## 6. Three next steps

1. **Lean, no Mathlib: discrete arm-characteristic law.** On the integer lattice 0 ≤ i ≤ j ≤ N with the update u(i, j+1) = u(i, j) + u(i+1, j+1) − u(i+1, j), plus a separate statement for each ring-weighted variant, prove for all N that u(i, j) is determined by the diagonal data on [i, j]. Prove too that wall data (the column j = N, which is characteristic) do not determine the interior: exhibit two solutions that agree on the wall. *Counts:* both proofs for all N. Also prove the ring identity behind T7 for general α, β (it is a one-line polynomial identity).
2. **Finite-host experiment.** Under the program's own sealed Euclidean law, refine the sites geometrically toward A and measure the contraction exponent of the slowest interior mode. *Prediction:* ν₁ = 4.405 on the cone. *Rival host:* the cylinder with identical ring weights and seal, whose flat top predicts an integer exponent (2). *Counts:* the fitted exponent separates the hosts beyond the refinement error. That would be the first cone-dependent reading that survives the cylinder rival under the current law.
3. **Founder's choice.** May the law of either field be hyperbolic? If yes, which directions are its characteristics?
   - **(a) The two arms** (null reading). The two setpoints become the propagation feet, and the cylinder is what the interface determines.
   - **(b) Γ itself** (H4). Γ becomes a light cone and the interior is fixed by data on Γ alone, a Goursat problem (**recalled**).
   - **(c) None** (stay elliptic/parabolic). Then no reading of the Lorentzian structure carries physical content.

   Neither (a) nor (b) needs height to be time. In (a) the evolution parameter is (D + r)/2 or d, never h alone. That still sits uneasily with the ruling that moments are not a fourth axis.

## 7. Sources

**Opened:** arXiv:1803.04993 (Witten) §2.6, §3.1, §5.1–5.3, §6.5; funct-an/9302008 (Brunetti–Guido–Longo) Intro, §1, §2; arXiv:1505.05515 (Czech et al.) §1.2, §2.1–2.4, §4; hep-th/0204168 (Liu–Moore–Seiberg) §2.1–2.3; gr-qc/0104077 (Dolby–Gull) §"Radar time", Conclusion; arXiv:1709.05757 (Higuchi et al.) abstract and introduction (predecessor); v1 `WedgeLorentz.lean` (header, definitions); v5 `Obstructions.lean` lines 207–222.

**Recalled, not opened:** Hislop–Longo, CMP 84 (1982); Bisognano–Wichmann (1975–76); Sym₂(ℝ) ≅ ℝ^{2,1} under SL(2,ℝ); g + 2e♭⊗e♭ is Riemannian; the criterion for intersecting hyperbolic lines (Ratcliffe ch. 3); Riemann's method and characteristic initial-value problems (Courant–Hilbert II; Friedlander 1975); DLMF §14.20; the positive-energy constraint on antiunitary symmetries.

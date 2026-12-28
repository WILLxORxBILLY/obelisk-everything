# Seat 12 report: random matrices, reflection groups and Markov functions (2026-12-05)

Marks: **read** (opened at source; location given), **computed** (done here, sympy or by hand, stated), **recalled** (memory, not opened), **inferred** (my own step). Coordinates throughout: physical meridian (x, y) = (D, r); exterior sheet weight y, mirrored interior weight x, both on T = {0 < x < y < 1}; generator L = Δ + ∇log w·∇ (the repository's unit diffusivity).

## 1. Verdict

H8 and H9 are exact, but both hold for the matched cylinder as well as the cone. I proved a classification. The cone's fold fails to be Markov for **every** way of splitting a point between its two partners (the Rogers–Pitman sense), not only for the volume split the repository uses. The obstruction that remains under every split is one named object: the difference of two inverse-square Calogero–Moser potentials, −1/(4r²) on the interior's axis and 0 on the exterior's apex plane, which the mirror exchanges. That difference is unchanged, up to a constant, by every Doob transform of either sheet. The fold is Markov exactly when the two sheets carry equal Calogero couplings k(k−1). In Bessel dimensions that means δ_D = δ_r or δ_D + δ_r = 4. The cone, with δ_D = 1 and δ_r = 2, sits at the self-dual point δ = 2 and fails both. The hidden memory that is lost is one real number per path: the accumulated potential difference A_t = ∫₀ᵗ (x_s⁻² − y_s⁻²) ds. Nothing in this generator-level picture separates the cone from the unsealed cylinder; the seal enters only through boundary terms, characterized below.

## 2. Dictionary

| Here | Established object | Status | Mark |
|---|---|---|---|
| (D, r, θ), volume r dr dθ dh | Sym₂(ℝ) with Frobenius metric; ‖M‖²_F = (D² + r²)/2, metric diag(½, ½, r²/2), Lebesgue Jacobian r/4 | exact (an isometry up to the factor 1/√2) | computed |
| ring weight r | β = 1 Vandermonde \|λ₊ − λ₋\| (H8) | exact; it is the same fact as "cylindrical Jacobian = r" | computed |
| the axis r = 0 | the set where the eigenvalues are equal, codimension 2 (von Neumann–Wigner) | exact | computed / recalled (name) |
| x² + y² | 2 Tr M² = 2‖M‖²_F | exact | computed |
| the mirror | the involution λ₋ ↦ −λ₋; the fold map is M ↦ \|M\| on {Tr M ≥ 0} (H1 calls the mirror \|M\|; \|M\| is idempotent, not an involution) | exact after this correction | computed |
| heat law on one sheet | 3D Brownian motion = (BES(1) in D) × (BES(2) in r); gap of 2×2 GOE Dyson BM = BES(2) | exact | computed; Demni §1 read |
| r-drift (1/r)∂_r | Dunkl/Bessel term with multiplicity k = ½ on root e₂, 0 on e₁ | exact for root system A₁×A₁. **Not** a B₂ multiplicity: Rösler Def. 2.6 requires k constant on W-orbits, and the swap puts e₁, e₂ in one orbit | read + computed |
| stabilizer of weight \|y\| in B₂ | Klein four-group ⟨x↦−x, y↦−y⟩ = A₁×A₁, index 2 | H10's "invariant only under y ↦ −y" is false: \|y\| is also invariant under x ↦ −x | computed |
| fold kernel {φ(x² + y²)} | O(2)-invariants (radial about A), equal to σ(BESQ(3)) | exact. **Not** the B₂ invariants: x²y² is B₂-invariant and leaks, with defect 2(x² − y²) | computed |
| hidden derivative B = (I − P)LΦ | Dynkin defect for the volume kernel Λ = Φ* (the adjoint of lifting in the volume norm) | exact | computed |
| "fold is Markov" | Rogers–Pitman intertwining ΛP_t = Q_tΛ (Pitman–Tang Thm 3.11) | exact; classified in §3 | read + computed |
| fold memory, any split | multiplication by V_I − V_E = ¼(1/y² − 1/x²), with V = Δ√w/√w (the Calogero–Moser potential after the ground-state transform) | exact in the bulk of T | computed; Rösler §3.1 read |
| minimal pathwise Markov extension | (Y_t, A_t); posterior odds of "exterior" = √(y_t/x_t)·e^{−A_t/4} under the √-split prior | exact (Girsanov) | computed |
| finite ranks 9, 35, 135, 527 | n(n+1)/2 − 1 = every nonconstant pattern; no linear compression at the distribution level | exact as arithmetic | computed |
| cylinder rank n(n−1)/2, kernel F_ij = ℓ(p_ip_j) | discrete analogue of φ(x² + y²): span of v(λ)v(λ)ᵀ, v(λ)_i = p_i(λ), λ a root of h (linearization / hypergroup structure of the pᵢ) | exact (follows from the repository's own derivation) | inferred |
| B₂ chambers (H10) | cells = the B₂ Weyl chamber {0 ≤ x ≤ y}; interior = the adjacent chamber; mirror = the reflection in their common wall | exact geometry | computed |
| H2 reading of the mirror | it swaps the apex plane D = 0 (equal priors, traceless M) with the axis r = 0 (identical hypotheses, scalar M) | exact as a map; the reading is analogy | inferred |

## 3. Theorems that transfer, and what I proved with them

**T1. Rogers–Pitman criterion** (read: Pitman & Tang, arXiv:1610.01524, §3.5 Thm 3.11, restating Rogers & Pitman, Ann. Probab. 9 (1981) 573–582; the original was not opened). Hypotheses: a Markov kernel Λ from the image space to the state space with ΛΦ = I, and ΛP_t = Q_tΛ where Q_t = ΛP_tΦ. Conclusion: started from Λ(y, ·), φ(X) is Markov with semigroup Q_t. Dynkin's criterion P_tΦ = ΦQ_t is the special case valid for every initial law. These hypotheses fit this object with Λ supported on mirror partners.

**Classification (computed by sympy; inferred proof).** Let w_E and w_I∘σ be the two sheet weights on T. Write a partner split as α : (1 − α) and set β = (1 − α)/α. Matching first-order terms of L_E(βh) = βL_I h forces β = c·√(w_I/w_E), the amplitude split. The residual then reduces to multiplication by β(V_I − V_E), with V = Δ√w/√w. Hence:

- (a) Dynkin (volume split) holds ⇔ w_E/w_I is constant. Otherwise the kernel is the set of symmetric F constant along gradient lines of ψ = log(w_E/w_I).
- (b) Rogers–Pitman (any split) holds ⇔ V_E = V_I on T.
- For w_E = x^{2a} y^{2b} |x² − y²|^{2c} and its mirror, the residual is (a − b)[(a + b − 1)(x² − y²)² − 8c·x²y²] / [x²y²(x² − y²)]. So the fold is Markov ⇔ a = b (multiplicities invariant under B₂) or (a + b = 1 and c = 0).
- The cone, (a, b, c) = (0, ½, 0), has residual (x² − y²)/(4x²y²) ≠ 0. **No partner split makes its fold Markov.**
- β = 2 (Hermitian, weight r², (a, b) = (0, 1)) gives a residual of exactly 0 under the split ∝ gap. In the bulk of T, \|M\| of Hermitian BM is Markov with the Vandermonde-proportional kernel, though not with the volume kernel. For the repository's B-rank this means a nonzero rank does **not** by itself prove non-Markov.
- The bounded geometry adds boundary conditions. At the x = 0 wall the exterior apex plane is Neumann, while the mirrored axis is Dirichlet in β = 2 and critical in β = 1. At the y = 1 wall Liouville form gives Robin on one side and Neumann on the other. So the β = 2 statement is bulk-only (inferred). The cone's bulk failure is decisive, because compactly supported test functions lie in every domain.

**Doob invariance (computed by hand).** If Lh = λh with h > 0, the transform has weight wh² and V^h = V + λ. No conditioning of either sheet changes V_E − V_I by more than a constant. That includes conditioning λ₋ > 0 (staying inside the cone) and conditioning to stay among the cells. Answer to 3(c): no h-transform makes the mirror exact. Changing β does so only at β = 0 (the flat slice, volume kernel) and β = 2 (gap kernel); β = 1 and β = 4 fail.

**T2. Dunkl operators** (read: Rösler, arXiv:math/0210366, ar5iv). §2.2 Def. 2.6: k is G-invariant. Def. 2.7 defines T_ξ, and Thm 2.13 gives Δ_k = Δ + 2Σ k(α)[⟨∇f, α⟩/⟨α, x⟩ − (f(x) − f(σ_αx))/⟨α, x⟩²]. §2.3 eq. 2.3: w_k = Π\|⟨α, x⟩\|^{2k(α)}. §3.1 gives the Calogero operator Δ − 2Σk(α)(k(α) − 1)/⟨α, x⟩², and w_k^{−1/2} F_k w_k^{1/2} = Δ_k. §4.2 Thm 4.21: the Dunkl heat semigroup is Feller–Markov. What this gives: the cone sheet is the A₁×A₁ Calogero system with coupling k(k − 1) = −¼, the Hardy-critical value, on the axis root. Condition (b) above is exactly "the coupling function k(k − 1) is mirror-invariant", which is weaker than "k is mirror-invariant" because of the duality k ↔ 1 − k.

**T3. Radial Dunkl processes** (read: Demni, arXiv:0707.0367, ar5iv). §1: generator ½Δu + Σk⟨α, ∇u⟩/⟨α, x⟩ with Neumann conditions on the walls. §3: walls are never hit if k ≥ ½; they are hit in finite time if 0 < k < ½ on a simple root. §5.1: radial B_m processes are β-Laguerre/Wishart eigenvalue processes. §1/§5: k = ½ for symmetric BM and k = 1 for Hermitian. What this gives: the cone's k = ½ is exactly the threshold at which the axis is polar. The Markov-fold family (a = b) includes 2×2 real Wishart. In singular-value coordinates that is (k_short, k_long) = (0, ½); a 45° rotation turns it into (½, 0) in (ρ₁, ρ₂) (computed). Concretely: write a real 2×2 matrix as conformal plus anticonformal parts. Right multiplication by a reflection K swaps the two parts, is a Frobenius isometry, and fixes the cone det M = 0 (computed). So the cone's fold is the Sym₂ shadow of an exactly Markov fold on M₂(ℝ). The memory corresponds to the missing skew component, which would give D a second dimension. For comparison, Gram processes GGᵀ are Markov (Bru's Wishart processes, recalled), whereas \|M\| of symmetric BM is not.

**T4. Squared-Bessel additivity** (Shiga–Watanabe 1973; Revuz–Yor XI Thm 1.2; recalled, seen only in a secondary search snippet). BESQ(1) + BESQ(2) = BESQ(3). What this gives: the repository's continuum kernel {φ(x² + y²)} is exactly the σ-algebra of the one Markov function of the fold, the distance from A. Its Rogers–Pitman kernel is Archimedes' uniform measure on spheres about A (recalled: the radial part of BM). The fold therefore remembers everything except the distance from A. This holds for every (a, b) with a ≠ b (computed).

**T5. Bessel duality and Pitman** (recalled; the drift check is computed). h = r^{2−δ} turns BES(δ) into BES(4 − δ). The case δ = 1 → 3 is the mechanism behind Pitman's 2M − X and the Biane–Bougerol–O'Connell Weyl-chamber transforms (BBO abstract read; their h-transform statement recalled). That is the a + b = 1 branch. δ = 2 is the fixed point of the duality, so the cone's r-coordinate is self-dual and no path transform links it to D.

**Minimal Markov extension, answering 3(b)** (computed by Girsanov). With dY = √2 dW + ∇log w dt, the log-likelihood of exterior against interior from the folded path is ½[log(y/x)]₀ᵗ − ¼A_t, where A_t = ∫(x_s⁻² − y_s⁻²) ds ≥ 0. The pair (Y_t, A_t) is Markov and π_t is a strictly monotone function of A_t at fixed (Y₀, Y_t). This is a one-scalar finite-dimensional extension, a Wonham-type filter (recalled) for a constant two-state signal. Information rate: ¼(x⁻² + y⁻²) per unit time, infinite at x = 0. Hitting the apex plane certifies the exterior, because BES(2) is polar. On the interior hypothesis, ∫ds/x² is the azimuthal winding clock: θ_t = W(2∫ds/r²) (inferred). The repository ranks (all nonconstant patterns) count the distribution-level linear state. That count is compatible with a one-scalar pathwise state; the ranks are not the dimension of a Markov extension.

**Half-twist sector** (computed; boundary caveat inferred). On e^{imθ}, the Liouville form of ∂_r² + r⁻¹∂_r − m²/r² is ∂_r² + (¼ − m²)/r². For \|m\| = ½ (real antiperiodic sections, a Möbius "polarity" bundle with a half-flux on the axis, carrying no chirality) both sheets become the flat Laplacian, and the mirror is a flat isometry. The bulk fold memory vanishes identically. What remains is the boundary mismatch: Neumann on the apex plane against Dirichlet on the axis, Robin against Neumann at y = 1, and opposite Robin signs at Γ in amplitude form. This is the bridge to seat 13 (H11). The m = ½ sector is the one sector where the cone's fold is locally exact.

## 4. False friends

- **"Cone = B₂ Dunkl process."** It is not. The weight \|y\| is A₁×A₁ with k = (0, ½); B₂ forces equal short multiplicities.
- **"Fold kernel = invariants of the reflection group."** It is not. The kernel is the O(2) or SO(3)-radial functions, which come from the 3D rotation symmetry of BM. The B₂ invariant x²y² leaks.
- **"Pitman 2M − X / BBO explain fold memory."** They do not. They live at k = 1 (β = 2, BES(3)), the branch where the fold *is* Markov in the bulk. The cone is β = 1, at the self-dual point δ = 2.
- **"Nonzero hidden-derivative rank means non-Markov."** Only for the volume kernel. β = 2 has nonzero rank and a Markov fold.
- **"Change β to restore the mirror."** It works only at β ∈ {0, 2}, and never with the program's own line coordinate D at β = 1.
- **"The minimal extension is huge (rank 527)."** At the path level it is one scalar.

## 5. What is specific to the cone and what the cylinder shares (charge item 4)

Hosts: MatchedCylinder is the same unit solid cylinder, with the same weight and mirror and no seal (read: hosts.py). Every bulk statement above depends only on (weight r, mirror D ↔ r) on the open set T, so the cylinder shares all of them exactly: the defect, the kernel, the Rogers–Pitman impossibility, the Calogero mismatch and A_t (computed).

The reason the seal is invisible: a smooth symmetric F automatically has F_x = F_y on the fixed line of the reflection, so it satisfies the seal's Neumann condition (computed). The seal acts only on the antisymmetric part of LF. Its normal derivative on Γ is ∂_n(F_y/y − F_x/x) = (√2/s)(F_ρ/ρ − F_nn) (sympy-verified; ρ is distance from A along Γ). This vanishes for radial F. Consequences:

- ⟨f, Lᵏf⟩ agree for k ≤ 3; that is the energy form of Lf (inferred).
- The first divergence is a non-analytic boundary-layer term. Its coefficient is ∝ ∫_Γ (∂_n D)², and on scaling it is of relative order t^{3/2} (inferred, not computed).
- At late times only the cone keeps the hidden contrast c_E − c_I = 3∫_T f(y − 2x). For a radial bump inside ρ < 1 this equals (3/√2 − 2)·∫φρ³dρ ≠ 0 (computed). This is the repository's "equilibrium share".
- The finite rank gap of n − 1 (3, 7, 15, 31) is the split-diagonal discretization of the seal. The cylinder's n-dimensional kernel is the faithful discretization of φ(x² + y²).

What is specific to slope 1: the mirror is a flat isometry, so the defect is pure weight (first order, or zeroth order under the amplitude split). At other slopes Δ itself fails to commute.

## 6. Strongest rival reading of the best finding

"This is only 3D Brownian motion in cylindrical coordinates. D and r are independent Bessel processes of dimensions 1 and 2, and the order statistics of two non-identical independent processes are not Markov. The Calogero language renames the drift difference. The cylinder has all of it, so it says nothing about the cone." The first part is correct: the result is a property of the cylinder coordinates and the mirror. What survives the rival is the content:

- an exact iff with a two-branch answer (equal couplings or Bessel-dual);
- an invariant under all Doob changes of measure;
- the conclusion that no partner split works;
- a one-scalar hidden statistic;
- the one angular sector (\|m\| = ½) where the bulk memory vanishes.

None of these follows from "non-identical order statistics" without the calculation.

## 7. Three next steps

1. **Lean, no Mathlib.** State the discrete Rogers–Pitman (weak lumpability, Kemeny–Snell) condition for the partner fold and prove for Cone3D that no positive partner shares satisfy it at any n ≥ 2, while FlatMeridian satisfies it with equal shares. Success: a rational infeasibility certificate, uniform in n, like the square-face proof.
2. **Finite-host experiment.** Build the β = 2 host (ring weight r², same links pattern) and the \|m\| = ½ cone host (one θ-resolved sector with centrifugal term (m² − ¼)/r² in Liouville form). Prediction:
   - in the bulk, the β = 2 host intertwines under the gap split and the \|m\| = ½ cone host has zero bulk hidden derivative;
   - in both, only boundary rows remain;
   - the β = 1 cone and the cylinder keep residual rows proportional to ¼(x⁻² − y⁻²);
   - rival host: the two-rate flat sheets, which should fail under every split.
3. **Founder's choice.** Where the fields touch on Γ, do partners exchange **mass** (volume split, the repository's present P) or **amplitude** (the √-volume split under which the obstruction is the Calogero mismatch), and may the interface field carry the half-twisted polarity sector, the only one in which the cone's fold is locally memoryless? My pick: amplitude exchange, since it is the only split that reduces the memory to a Doob-invariant, coordinate-free potential.

## 8. Sources

Opened:
- Rösler, *Dunkl operators: theory and applications*, https://ar5iv.labs.arxiv.org/html/math/0210366 (§§2.2, 2.3, 3.1, 4.2).
- Pitman & Tang, https://ar5iv.labs.arxiv.org/html/1610.01524 (§3.5, Thm 3.11: Rogers–Pitman restated).
- Demni, https://ar5iv.labs.arxiv.org/html/0707.0367 (§§1, 2 Thm 1, 3, 5.1).
- Biane–Bougerol–O'Connell, https://arxiv.org/abs/math/0403171 (abstract only).
- Repository: `obelisk-v5/Obelisk/Bridges/SmoothFold.lean`, `FoldKernel.lean`; `arena/fold_memory/README.md`, `continuum.md`, `positive-time.md`, `finite-kernel.md`, `polynomial.md`, `forecast.md`; `arena/hosts.py`.
- Search snippets only (not opened): Pitman–Winkel ECP 2018 on BESQ additivity.

Recalled, not opened:
- Rogers–Pitman 1981 original (Project Euclid returned an empty page).
- Shiga–Watanabe 1973; Revuz–Yor ch. XI (additivity, the δ ↔ 4 − δ duality).
- Bru 1991, Wishart processes.
- von Neumann–Wigner 1929.
- Wonham filter (Liptser–Shiryaev).
- Kemeny–Snell lumpability.
- BBO h-transform statement; Bougerol–Jeulin; Rösler–Voit 1998.

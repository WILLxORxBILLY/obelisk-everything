# Seat 5 report: analysis at the apex (cone points, extensions, inverse problems)

Continues the predecessor's checkpoint (cap/band spectra m ≤ 4, s-wave roots, hemisphere check, F(x²+y²) check). Marks: **read** (opened), **computed** (here or by predecessor, said which), **recalled**, **inferred**. Firecrawl was out of credit; sources were opened through WebFetch (ar5iv HTML, arXiv abstracts). Some "read" items are abstracts or search-index summaries; marked so.

## 1. Verdict

The v3 apex realization is right in every checkable claim (one parameter at A, exactly one negative mode for every finite α on the bounded Neumann cone, α ↦ α/c), and it is exactly the Albeverio–Gesztesy–Høegh-Krohn–Holden point interaction with 4π replaced by the solid angle Ω = π(2−√2); but deficiency theory does **not** single A out, because every interior point and every smooth Neumann boundary point carries the same (1,1) family, and as a heat (Markov) law in the declared volume a finite α is impossible. What does single A out is that it is the only point of Γ where the interior and exterior solid angles differ (π(2−√2) against π√2, ratio 1+√2): the two fields, sealed along Γ, can still be joined at A alone by a self-adjoint contact (a U(2) family), and either natural scale-free contact then reflects an s-wave with amplitude ±(√2−1) = ±tan(π/8). That reflection is 0 at every other point of Γ, and it is absent from any host without a cone point. Separately: the "sealed cylinder" control is the same domain as the cone, so its tie is an identity; axisymmetric surface fields on Γ are isospectral to a flat disk; and the cone point does leave heat-trace fingerprints (a log t term with coefficient ≈ −0.0069, a +½ jump for any finite α, and on Γ a holonomy term −(1−1/√2) for fields with a direction), visible only in a window h² ≪ t ≪ 1 and only to θ-resolved or apex-resolved hosts.

## 2. Dictionary

| Here | Established object | Status | Mark |
|---|---|---|---|
| α at A, `u = q/(Ωρ) + p`, `p = αq` | 3D point interaction (AGHH ch. I.1; Berezin–Faddeev), same convention with 4π → Ω; bound state −(αΩ)² for α<0 on the infinite cone | exact | recalled (AGHH); computed (normalization: f=ρu, f′(0)=αΩ f(0), bound state e^{−κρ}, κ=−αΩ) |
| Deficiency at A, interior (cap 0–45°, Neumann) | indicial roots ρ^{−1/2±ν}, ν=√(μ+¼); count μ<¾ | exact: (1,1) | computed: Neumann cap μ = 0, 6 (exact, P₂¹), 16.83, 23.81 … |
| same, interior clamped on Γ (Dirichlet) | — | (0,0): A carries **no** datum | computed: lowest Dirichlet-cap μ = 9.040 |
| Deficiency at A, exterior (band 45–90°) | same count | (1,1) with Neumann on Γ and on the plane h=1; (0,0) if that plane is Dirichlet | computed: N/N lowest nonzero μ = 1.243 (m=1); D90 → 4.570 (m=0) |
| Deficiency at A, both fields sealed on Γ | two-lead star-graph vertex, ψᵢ=√Ωᵢ fᵢ | exact: (2,2), U(2) (real: 3 parameters) | inferred; Kostrykin–Schrader Lemma 2.2 read |
| Deficiency at any other point | interior point (link S²), smooth Neumann boundary point (link hemisphere, μ=0,2,6,…) | exact: (1,1) everywhere | computed (hemisphere) |
| "One negative eigenvalue for finite α" | finite-volume effect for α>0 (E ≈ −3/(Ωα) on the unit sector, −3/(πα) on the full cone); apex-bound only for α<0 | exact | computed (predecessor's s-wave roots, α from −5 to 50: exactly one negative root each) |
| Friedrichs (α=∞) | A is polar: radial part of reflected BM in any cone in R³ is BES(3), never hits 0 | exact | inferred from recalled BES(3) polarity |
| H_α as a heat semigroup in volume r dr dθ dh | not sub-Markov, not L^∞-bounded (§3.4) | false as heat law; true as unitary/damped law (v3 engine) | inferred |
| H6, radial functions Neumann from both sides | yes; they are exactly the s-wave sector about A, the only sector α can touch | exact | computed (predecessor) + inferred |
| Mirror φ ↦ 90°−φ as spectral map | isometry of the meridian wedge (both 2D Neumann spectra ν=4k), not of the 3D links | false in 3D | computed: m=1 lowest μ 6 (cap) vs 1.243 (band); m=0 second 23.81 vs 16.66 |
| Fold Bessel polynomials | order recurrence of modified spherical Bessel functions: ring index i ↔ degree l, x ↔ 1/z | exact identity of recurrences; not 3D geometry about A | inferred (DLMF 10.49, 10.51, recalled) |
| Sealed cylinder twin | cylinder r≤1 cut by the cone = interior ∪ cells | same domain | inferred from `arena/hosts.py` and OPEN.md line 89 |
| H11, orders m√2 on Γ | flat cone of angle β=√2π; scalar orders |m|·2π/β | exact | recalled + computed |
| H11, holonomy | spin-s field: orders |s + m√2|; vector has one order < 1 (√2−1), unoriented axis two (2−√2, 2√2−2) | exact | inferred + computed |

## 3. Theorems that transfer

**3.1 Point interactions.** AGHH Thm I.1.1.4 (recalled): `−Δ_α` in R³, domain `ψ = c/(4π|x|) + αc + o(1)`; negative eigenvalue −(4πα)² iff α<0; scattering length −1/(4πα). Hypotheses met on the infinite cone with Ω for 4π (computed: s-wave reduces to f=ρu on a half-line with Robin f′(0)=αΩ f(0)). Gives: v3's α is a scattering length; on the bounded sector the positive-α "A-mode" is the constant pulled down by O(1/(α·volume)), not a state bound to A.

**3.2 Weighted vertex conditions (Kostrykin–Schrader, "Kirchhoff's rule for quantum wires", 1999, arXiv:math-ph/9806013, §2, Lemma 2.2 and Thm 2.1; read on ar5iv).** Self-adjoint conditions `Aψ(0)+Bψ′(0)=0`, rank(A,B)=n, AB† self-adjoint; `S(k) = −(A+ikB)⁻¹(A−ikB)`. Hypotheses met by the two s-wave channels at A after ψᵢ=√Ωᵢ fᵢ (inferred: the boundary form is Σ(pᵢq̄′ᵢ − qᵢp̄′ᵢ)). Gives (computed):
- Scale-free contacts (commuting with contraction α ↦ α/c) are L = V ⊕ V^⊥: the two decoupled points (Friedrichs both; α=0 both) and a circle `S = 2eeᵀ − 1`, `R = cos 2t`.
- **Isotropic contact** (A is an ordinary point of one field: q₁/Ω₁ = q₂/Ω₂, Ω₁p₁+Ω₂p₂ = 0): R = (Ω₁−Ω₂)/(Ω₁+Ω₂) = −(√2−1). Transmitted flux 4Ω₁Ω₂/(Ω₁+Ω₂)² = 2√2−2 ≈ 0.828.
- **Conductive contact** (q₁ = −q₂, p₁ = p₂, the strong limit of a flux-conserving link): R = +(√2−1), same transmission.
- For a cone of half-angle β with band to 90°, R = ±(1 − 2cos β). At smooth points of Γ, Ω₁ = Ω₂ = 2π and R = 0.
- The isotropic contact is a Walsh-type vertex: a walker leaving A enters the exterior with probability Ωₑ/2π = 1/√2 and the interior with 1−1/√2. That is Archimedes' hat-box partition of the hemisphere (inferred; Walsh BM recalled).

**3.3 Zero capacity (recalled: e.g. Evans–Gariepy §4.7; Rauch–Taylor, J. Funct. Anal. 1975).** In R³ a point, and any set of finite 1-dimensional Hausdorff measure, has zero H¹-capacity. So C_c^∞(Ω∖{A}) is dense in H¹, point evaluation is unbounded on H¹, and shrinking smooth contacts converge to the decoupled problem. Forbids:
- Every H¹ construction (cell spans, pinning) is at α=∞. This is v3's X7, now a theorem.
- "Nothing inside evaluates A": u(A) does not exist for finite-energy fields.
- A contact at A with a fixed, unrenormalized conductance has no effect in the limit. Its effect decays like h, against 1/log(1/h) for a ring contact elsewhere on Γ. In a 2D flat slice both decay logarithmically.

**3.4 Markov obstruction (inferred proof).** e^{−tH_α} maps L² into D(H_α), and q is a graph-continuous, nonzero functional there. The image of L²∩L^∞ is dense in that image, so some bounded φ has q(e^{−tH_α}φ) ≠ 0, which makes e^{−tH_α}φ ~ q/(Ωρ), unbounded at A. Hence no finite α gives a sub-Markov (heat) semigroup in the declared volume. The same holds for the isotropic contact. The conductive contact preserves the constants but not positivity (u ↦ |u| breaks q₁ = −q₂). Recalled: Albeverio–Brasche–Röckner make point interactions Markov only after a ground-state transform, on the measure φ₀² dV. Gives: under a heat law, A can enter only as a reweighting of the declared volume (φ₀² r dr dθ dh), not as a boundary datum on the same measure.

**3.5 Heat trace at the cone point (Bordag–Kirsten–Dowker, CMP 182 (1996), arXiv:hep-th/9602089, §4, eqs. 4.4, 4.6, 4.8; read on ar5iv).**
- The log-t coefficient is A′ = −Res ζ_M(0) = ½ Res ζ_N(−½), with ν² = λ² + (d−1)²/4, and the residue is proportional to the base coefficient A^N_{(d+1)/2}.
- For d=2 the base operator is −Δ_N + ¼. Vassilevich (hep-th/0306138, eq. 5.32; read on ar5iv) gives the Robin a₃: (1/384)(4π)^{−(n−1)/2}∫(96E+16R+8R_anan + 13L_aaL_bb + 2L_abL_ab + …).
- I calibrated the curvature/E combination on the hemisphere, where the cone is a half-space and must give no log. With that calibration only 15∫k_g² survives (inferred).
- Cap and band share only the 45° circle: ∫k_g² = 2π cos²45°/sin45° = π√2. So a_{3/2} = 15√2√π/768 and A′ = −a_{3/2}/(4√π) = −15√2/3072 ≈ −0.0069, the same for the interior and the exterior cone. A cylinder has no log term.
- Mark: formulas read; specialization computed; the calibration step is inferred and should be checked against the full BKD text.
- **Extension jump (computed, FEM check to 4 digits):** on a half-line, Tr(e^{−tL_Robin} − e^{−tL_Dir}) = ½ e^{c²t} erfc(c√t) for f′(0)=c f(0). With c = αΩ, any finite α adds +½ − αΩ√(t/π) + O(t) to the trace. The U(2) contacts add ¼ Tr S(∞) + ½ relative to Friedrichs: 0 for the circle of scale-free contacts, +½ per channel with a finite α (inferred).
- **On Γ itself (2D cone, β=√2π)** (recalled formula, cross-checked on the AB-flux case):
  - The tip term is (c/2)B₂(f) − β/24π with c = 2π/β.
  - Scalar: (1/12)(√2 − 1/√2) = √2/24 ≈ 0.0589.
  - Vector field: 7√2/12 − 1. This is two scalars plus −(1 − 1/√2), i.e. minus the deficit angle over 2π. That is H11's holonomy, as a number.

**3.6 Diffraction (Cheeger–Taylor, CPAM 1982; recalled, via Melrose–Wunsch arXiv:math/0111255 and Yang arXiv:2004.07030, search summaries only).** The tip emits a diffracted front at t = ρ + ρ′, one Sobolev order smoother than the incident wave in 3D. A finite α adds an isotropic s-wave with amplitude −1/(αΩ + ik) (inferred from 3.1). This dominates at low frequency.

**3.7 Inverse problems.**
- **Isakov 2007**, "On uniqueness in the inverse conductivity problem with local data", Inverse Probl. Imaging 1, 95–105 (read at abstract level via search index). In 3D, the DN map on an arbitrary boundary part determines the conductivity or potential when the inaccessible part is planar or spherical. The interior's inaccessible part is the flat base. So drives and responses on Γ alone determine a smooth isotropic interior coefficient, provided the hypotheses survive the Lipschitz apex (check).
- **Lee–Uhlmann** (CPAM 42, 1989; recalled with secondary confirmation) determine boundary Taylor series and real-analytic metrics up to diffeomorphism.
- **Daudé–Kamran–Nicoleau** (arXiv:1901.10467, abstract read): non-uniqueness needs Hölder-only metrics at the measured end, plus harmonic conformal factors without unique continuation. It is not this situation.
- **The program's R2 polynomial** (ψ = h(D²−r²)²(r²−D²/4)) is a density with no field law. It contradicts none of these. Once any second-order elliptic law with known coefficients is declared, Cauchy data on an open patch of Γ fix the field by unique continuation (recalled), with only logarithmic stability. With a declared law, α itself is read from the Krein Q-function of the s-wave response (v3 X7).

## 4. False friends

- **"The only finite-dimensional free datum is at the apex"** (v3 canon table). False as deficiency theory: every point carries (1,1). True only because H_min was chosen to be singular at A alone. A is distinguished by contraction (the unique dilation-fixed point, so α ↦ α/c) and by its solid angles, not by having an extension.
- **H_α as a sealed-heat law.** It is a unitary/damped law only (3.4).
- **Bessel polynomials as 3D spherical evidence.** The recurrence p_{k+1} = (2k+1)x p_k + p_{k−1} is the order recurrence of k_l(1/x), because ring weights 2i+1 equal the multiplicities of degree-i harmonics. The matched cylinder carries the same ring weights.
- **Mirror as spectral isometry.** It is one in 2D meridian wedges only (3D numbers in §2).
- **Sealed-cylinder tie as "the cone is invisible".** The two are the same domain.
- **Axisymmetric fields on Γ.** The m=0 Laplacian on the unrolled cone is the flat disk's (radius √2), so they are blind to the cone.
- **Heat-trace asymptotics on finite hosts.** Finite graphs have entire traces. Tip terms appear only in the window h² ≪ t ≪ 1.

## 5. Strongest rival to the best finding (A as the contact point of the two fields)

The rival says the contact is just another declared point interaction, it could sit anywhere, and finite hosts never see it without renormalization. The rival is right that it must be declared and renormalized (3.3). It is right that ±(√2−1) is not special to 45°: R = 1 − 2cos β vanishes at 60°.

It fails on two counts:
- At every other point of Γ, both natural contacts are reflectionless. The cone point is the only place on the interface where they are not.
- Only at the dilation-fixed point can a scale-free contact commute with contraction.

So "how the two fields touch" splits cleanly. Along smooth Γ the mirror is locally an isometry. At A the fields necessarily meet with unequal solid angle, and the number is fixed by the geometry.

## 6. Three next steps

1. **Lean, no Mathlib.**
   - Statement: for real 2×2 data, the two contacts above are Lagrangian for Σ(pᵢq′ᵢ − qᵢp′ᵢ), and for the isotropic contact R = (Ω₁−Ω₂)/(Ω₁+Ω₂). With Ω₂/Ω₁ = s and s² = 2s + 1, prove R² = 3 − 2√2 and 1 − R² = 2√2 − 2 in ℚ(√2) as pairs of rationals.
   - Counts if both identities check with zero `sorry`.
2. **Finite-host experiment.**
   - On Cone3D at n = 8, 16, 32, 64, open one interior–exterior link of fixed conductance, at the apex diagonal cell or at a mid-Γ cell. Measure transferred heat at fixed time.
   - Prediction: about 1/n at the apex, about 1/log n mid-Γ.
   - Rival hosts: FlatMeridian (both logarithmic) and a truncated-apex cone. The sealed cylinder is not a rival.
   - Counts if the apex rate separates from both rivals.
3. **Founder's choice.** Are the two fields heat (Markov, mass-conserving) or wave/Hamiltonian on the declared volume? A finite α or a contact at A exists only in the second case, or in the first with the volume reweighted by A's ground state. If the interior is clamped on Γ, A carries no datum at all.

## 7. Sources

**Opened:**
- https://arxiv.org/abs/1901.10467 (abstract)
- https://ar5iv.labs.arxiv.org/html/math-ph/9806013 (§2)
- https://ar5iv.labs.arxiv.org/html/hep-th/9602089 (§§2, 4)
- https://ar5iv.labs.arxiv.org/html/hep-th/0306138 (eq. 5.32)
- https://arxiv.org/abs/2605.09706 (abstract)
- Search-index summaries only:
  - Kay–Studer CMP 139 (1991): https://link.springer.com/article/10.1007/BF02102731
  - Isakov 2007: https://soar.wichita.edu/items/845b799d-12da-45ee-9e69-6073a5895102
  - Melrose–Wunsch: https://arxiv.org/pdf/math/0111255
  - Yang: https://arxiv.org/pdf/2004.07030
- Repository: v3 `theory/dynamics/apex-reference-extension.md`, `scale-covariance-of-the-apex-response.md`, `theory/lenses/shannon-binding-and-interior-obstruction.md`; v5 `OPEN.md`, `arena/hosts.py`, `arena/fold_memory/polynomial.md`.

**Recalled:**
- AGHH, *Solvable Models* ch. I.1; Berezin–Faddeev 1961
- Cheeger 1983; Brüning–Seeley 1987; Cheeger–Taylor 1982
- Rauch–Taylor 1975; Evans–Gariepy
- Albeverio–Brasche–Röckner (Dirichlet forms and point interactions); Walsh 1978
- Lee–Uhlmann 1989; Sylvester–Uhlmann 1987
- DLMF §§10.49, 10.51
- The 2D cone tip formula (1/12)(2π/β − β/2π)

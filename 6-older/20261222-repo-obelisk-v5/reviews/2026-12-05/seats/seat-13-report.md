# Seat 13 report: holonomy of the interface and polarity

Marks: **read** (source opened; the URL is given), **computed** (calculated here in one-shot numpy/sympy/mpmath runs), **recalled** (from memory, not opened), **inferred** (my own step). Write α for the cone's half-angle from the axis; 45° is sin α = cos α = 1/√2. The Darboux frame on Γ is e_s (down the generator, away from A), e_θ, and n (the outward normal).

## 1. Verdict

A measurement that depends on the conical geometry exists. It needs something on Γ that carries a direction (a polarity) and is compared between cells by the transport the embedding induces. Carry the polarity once round the axis through a ring of cells and it comes back turned by (2 − √2)π ≈ 1.8403 rad (105.44°), at every depth. On a cylindrical or flat interface it comes back unturned. No reading of an axisymmetric scalar can ever see this, because the m = 0 sector of Γ is exactly the m = 0 sector of a flat disk.

Two axles give the same 105.44° value, and only at slope 1:
- the line from a cell to its mirror partner (the surface normal n);
- the line through the cell's two setpoints (the generator e_s).

One correction to the framing. The repository's "sealed cylinder" is the cone's own 3D domain: the solid cylinder with the 45° surface as an internal seal. Including non-axisymmetric modes will never break that tie, and it is not a rival geometry. The real rivals are interfaces with different intrinsic geometry, and hosts that are free to put arbitrary phases on their bonds.

## 2. Dictionary

| Object here | Established object | Status | Mark |
|---|---|---|---|
| Γ intrinsically | Flat cone of total angle β = 2π sin α = √2π; deficit δ = 2π(1 − sin α) = (2 − √2)π, with all curvature at A | exact | computed (induced metric ds² + s² sin²α dθ²) |
| Polarity on Γ turning about n (tangent director) | Levi-Civita holonomy = δ | exact | computed (discrete transport: 1.84031) |
| Polarity turning about the setpoint line e_s | Spin-redirection (Rytov–Vladimirskii, Berry) phase: the solid angle of C, Ω_C = 2π(1 − cos α) | exact, given the projected connection | computed (−1.84030); prior art read (Tomita–Chiao abstract) |
| Polarity turning about e_θ, about either arm (e_r or e_z), or about the cone's axis | Holonomy 0. The cell's own x,y arms see nothing | exact | computed (5·10⁻⁵ numerical residue) |
| δ = Ω_C | Self-duality: δ is the solid angle of the dual cone C* (the Gauss image of Γ). Equality holds iff α = 45° | exact; new slope-1 characterization | computed / inferred |
| β = √2π | Solid angle of the exterior band (φ from 45° to 90° about A) is 2π cos α; equal to β only at 45° | exact | computed |
| Scalar m-mode on Γ | Bessel order \|m\|/sin α = \|m\|√2 (irrational) | exact (H11 confirmed on Γ) | computed; read (Barroso–Pitelli Eq. 10/15) |
| Scalar m-mode in the 3D solid with a Neumann seal | Integer m; Legendre degrees instead. At 45°: m = 0 → 0, 4.40533; m = 1 → **2 exactly**, 6.33389; m = 2 → 3.63324 | exact; H11's "m√2" is **false in the bulk** | computed (matches the repository's cap spectrum 0, 6, 16.83, 23.81) |
| X·D = r D cos θ | Harmonic, Φ-even, Neumann on Γ iff α = 45° (normal derivative = x cos 2α / sin α); zero m = 1 fold hidden derivative | exact | computed |
| p-atic order on Γ | Frustrated ground state; apex charge q_A = −(1 − sin α) + s₀/p | exact (one-constant, covariant) | read (Zhang–Nelson Eqs. 54–57) |
| Spin-p field on Γ near A | Sectors feeling A: integers m with \|m + p sin α\| < sin α | exact (limit-circle criterion) | computed; criterion recalled |
| H4 light cone | Generators are null rays; transverse polarity carries the solid-angle phase | analogy, made exact by the row above | inferred |
| H11 "axial averaging explains the cylinder tie" | No: the sealed cylinder is the same domain | false | read (`arena/hosts.py`: Cone3D = MatchedCylinder plus diagonal seal) |

## 3. Theorems that transfer, and what was computed

**T1. Darboux split of the holonomy** (computed, elementary). Per unit θ the Darboux frame turns with angular velocity e_z = −cos α e_s + sin α n. A polarity turning about an axle u fixed in that frame is turned by 2π(e_z·u) per circuit (mod 2π). Its unsigned holonomy is 2π(1 − |cos γ|), where γ is the angle between u and the axis. Moving along a generator turns nothing, so the value is the same at every depth and for both setpoints of a cell.

The value by axle:

| Axle | Unsigned holonomy |
|---|---|
| n | 2π(1 − sin α) |
| e_s | 2π(1 − cos α) |
| e_θ, e_r, e_z | 0 |

The cell's geometry places these axles naturally:
- The partner Φ(P) sits on the normal through P. The displacement (−1, 1) in the (r, D) meridian plane is ∝ −n at 45°.
- P_r → P_v runs along e_s.
- So the two diagonals of the cell's arm square are exactly n and e_s.
- For p = 1, cos(2π sin α) = cos(2π cos α) on 0 < α < 90° iff α = 45° (inferred). The other solutions need sin α ± cos α ∈ ℤ, which forces the endpoints.

**T2. Ring frustration, the smallest finite host** (computed; exact formula checked by grid minimization). Place N cells on one ring, each with a p-atic angle ψ_j measured from e_s. The direction e_s comes from A, and no azimuthal pole is needed. Bonds have energy −J cos p(ψ_{j+1} − ψ_j + Δ_j), where Σ_j Δ_j = 2π sin α is the induced connection.

Ground energy: E_N = −NJ cos(2π ε_p/N), with ε_p = dist(p sin α, ℤ). This is unsigned: it is invariant under α-orientation reversal and depends only on |holonomy|.

Smallest host: N = 2. Two antipodal cells are joined by the two geodesics round A, a digon. This exists because β < 2π. Corner angle π(1 − sin α) = 52.72°. Exact energy: E₂ = 2J cos(π/√2) for p = 1.

| Host | N=2, p=1 | N=2, p=2 | N=3, p=1 | N=3, p=2 |
|---|---|---|---|---|
| Cone 45° | −1.2114 | −0.5325 | −2.4530 | −1.9401 |
| Cylinder interface | −2 | −2 | −3 | −3 |
| Flat disk | −2 | −2 | −3 | −3 |
| Cone 30° | 0 | −2 | −1.5 | −3 |
| Cone 60° | −1.8254 | −1.3323 | −2.8826 | −2.5398 |

Loop trace cos(p·h) at 45°:

| p | cos(p·h) | Two-path interference visibility cos²(p h/2) |
|---|---|---|
| 1 | −0.2663 | 0.3669 |
| 2 | −0.8582 | 0.0709 |

On the cylinder and the flat disk both readings are 1.

**T3. Fractional apex charge of p-atics on cones** (read). Source: G. H. Zhang, D. R. Nelson, "Fractional defect charges in p-atic liquid crystals on cones", 2022, arXiv:2201.11201, Eqs. 23–25 and 52–57 (via the ar5iv HTML). With free boundary conditions:
- E₀ = E_core + (2πJ̃p²/sin α) q_A² ln(R/a);
- q_A = −(1 − sin α) + s₀/p, with s₀ = argmin_s |q_A|;
- the frustration comes from parallel transport round the azimuth, total 2π sin α.

Hypotheses: one Frank constant, intrinsic covariant energy, extrinsic couplings dropped (their Sec. VI). These are met if the founder declares the polarity intrinsic.

At 45° (computed from their formula):

| p | q_A | Energy coefficient (J̃ ln) | Apex holds |
|---|---|---|---|
| 1 | −(1 − 1/√2) = −0.2929 | 2π(3/√2 − 2) = 0.7623 | nothing |
| 2 | (√2 − 1)/2 = +0.2071 | 2π(3√2 − 4) = 1.5246 | one +½ disclination (doublet threshold at sin α = ¾, α = 48.59°) |

Flat disk and cylinder: q_A = 0 and zero frustration energy. The charge is a Poincaré–Hopf / Gauss–Bonnet quantity: reversing the surface orientation reverses both the loop and the angle, so it is orientation-free. This makes it admissible under the repository's no-pole result, unlike ν(B) in topological-chiral-polarity.md, which is odd under θ ↦ −θ and shared by a cylinder ring.

**T4. Tangential rim instead of free** (read). Source: F. Vafa, G. H. Zhang, D. R. Nelson, "Defect absorption and emission for p-atic liquid crystals on cones", Phys. Rev. E 106, 024704 (2022), arXiv:2204.06576. Note: the arXiv number 2112.02690 in the charge is a different paper. They write the deficit as 2πχ, χ = 1 − sin β, and the apex has effective charge Q_eff = σ − σ²/2 (Eq. 76). Configuration k (k flank defects) is stable for 2(p−k−1)/(2p−1) ≤ χ < 2(p−k)/(2p−1) (Eq. 87; the extraction was partly garbled, so check against the PDF).

At χ = 0.2929 (computed), the apex holds:

| p | +1/p defects held at the apex |
|---|---|
| 1 | 1 |
| 2 | 1 |
| 3 | 1 |
| 4 | 2 |
| 6 | 2 |

The rest sit on a flank ring. The flat disk keeps all p on a ring (for p = 2 at radius 5^{−1/4}R, recalled; consistent with their Eq. 84). For p = 4, 45° lies barely past the threshold χ_c = 2/7 = 0.2857.

**T5. Scalars and the apex** (read and computed). Source: V. S. Barroso, J. P. M. Pitelli, "Quantum scattering on a cone revisited", arXiv:1706.05318, Secs. III–IV. Metric dr² + α²r²dθ²:
- for m ≠ 0, the modes are J_{|m|/α};
- only m = 0 carries a boundary parameter;
- the topological amplitude is sin ω_c/(cos ω_c − cos θ), with ω_c = π(1/α − 1).

At 45° this gives ω_c = π(√2 − 1) = 74.56°. That equals the unsigned p = 2 holonomy (computed). Kay–Studer (CMP 139, 1991; abstract read via search) give the one-parameter boundary family for scalars on cones.

The check requested against apex-reference-extension.md:
- **Scalars.** "Only the axisymmetric sector feels A" is right both on Γ (|m|√2 < 1 only for m = 0) and in 3D (only μ = 0 < 3/4).
- **Polarity fields on Γ: it fails.** The sectors that feel A are those with |m + p sin α| < sin α (computed):

| p | Sectors | Exponents ν | Self-adjoint family at A |
|---|---|---|---|
| 1 | m = −1 | √2 − 1 = tan(π/8) | m = 0 does not feel A (ν = 1, limit point) |
| 2 | m = −1, −2 | 2 − √2, 2√2 − 2 | U(2) |
| 3 | one sector | 0.1716 | — |
| 4 | one sector | 0.2426 | — |

  These are the sectors that are uniform under parallel transport, not under the frame, and their exponents are irrational.

**T6. Images and spectra** (computed):
- Pairs of cells on a ring are joined by 2 geodesics when their azimuth separation lies in (δ, 2π − δ) = (105.44°, 254.56°), and by 1 otherwise.
- The mean number of geodesics is exactly 1/sin α = √2.
- An antipodal geodesic is 1.2672 ring diameters long.
- Scalar on Γ, harmonic near A, mode m: one cell's two setpoints read u(P_r)/u(P_v) = (x/y)^{|m|√2}, independent of the drive's phase.
- The comparable exponent per unit m is 1 on a flat disk and 1/sin α on another cone. A cylinder interface gives no power law (e^{−|m|z/R}).

**T7. Uniqueness** (inferred, elementary). On a surface of revolution with metric ds² + c(s)²dθ², the Levi-Civita holonomy of the latitude at s is 2π(1 − c′(s)) mod 2π. Gauss–Bonnet makes the difference between two latitudes the curvature between them. So the same holonomy on every latitude near A forces K = 0 there, c′ constant, and a flat cone with all curvature at A. For an embedded surface c′ = sin α, so two latitudes fix the half-angle, up to the aliasing below.

## 4. False friends

- **"Non-axisymmetric modes will break the sealed-cylinder tie."** They will not. That host is the cone (`arena/hosts.py`). The tie is an identity, not a failure of m = 0.
- **"A scalar will not do."** Too strong. A θ-resolved scalar living on Γ reads √2 through its Bessel order and through double images. What fails is every axisymmetric scalar on Γ: the m = 0 operator ½(∂_D² + D⁻¹∂_D) is the flat disk's after s = √2D (computed).
- **"m becomes m√2" in the bulk.** In 3D, m stays an integer and the slope enters through cap degrees. The m = 1 interior Neumann degree is exactly 2 only at 45°. Samples: 3.120 at 30°, 2.275 at 40°, 1.783 at 50°, 1.468 at 60°.
- **The cell's own arms as the axle.** Rotation about the horizontal or vertical arm, or about e_θ, has zero holonomy. Only the diagonals see A.
- **Unsigned holonomy alone does not pin 45°.** For p = 1, sin α = 1 − 1/√2 (α = 17.03°) gives the same |h|. The setpoint-line axle separates them: 0.275 rad versus 1.840 rad.
- **Burgers taper counts** (topological-chiral-polarity.md, Theorem 4). The count m₀ − 1 is the same for a flat disk with m ∝ s. Taper alone does not know the slope; the deficit is the ratio of circumference to slant radius (inferred).
- **Finite meshes.** √2π is not a multiple of π/3 or π/2, so no perfect square or triangular mesh tiles the 45° cone (inferred; Zhang–Nelson used commensurate angles). A host must carry the irrational connection explicitly on its bonds.

## 5. Strongest rival reading

The turning angle is a property of the interface surface alone, plus a declared connection. It does not by itself show the two fields interacting.

Three rivals:
- **A host free to choose bond phases.** This is a lattice gauge field, or a flat sheet with an Aharonov–Bohm flux coupled to polarity. It fakes h on every ring at every depth. It is exposed by the scalar exponent ladder: spacing √2 on the cone, 1 under an AB flux. The exception is a rival that also rescales its angular metric, and that rival is the cone.
- **A smooth cap with total curvature δ.** One example is the unit sphere about A cut by C, whose area is Ω_C = δ at 45°. It fakes one loop, but its holonomy grows with depth. Two depths expose it (T7).
- **The sealed cylinder.** It copies everything because it contains Γ.

So the reading identifies "a flat cone of angle √2π with its apex at A" against every geometric rival. Against free-parameter hosts it identifies it only when the connection is forced by the embedding.

## 6. Three next steps

1. **Lean, without Mathlib (polynomial).** On the cone x² + y² = k²z², ∇(xz)·∇(x² + y² − k²z²) = 2xz(1 − k²). So xz is Neumann on the cone iff k² = 1, and Δ(xz) = 0. Counts if: a kernel-checked m = 1 slope-1 characterization over ℤ or ℚ.
2. **Experiment.** Ring hosts with N = 2, 3, 8 at two depths, p = 1 and 2, induced bond connection, both diagonal axles, free and tangential rims.
   - Rivals: cylinder ring, flat-disk ring, the α = 17.03° cone, the spherical cap with solid angle δ, and a flat ring with an AB flux.
   - Counts if: the cone alone gives E_N = −NJ cos(2π(1 − 1/√2)/N) at both depths, with equal n- and e_s-axle phases. Each rival fails at least one of these three.
3. **Founder's choice.** Which axle the polarity turns about (the partner line, the setpoint line, or the cone's axis, which gives scalar waves); whether it is headed (p = 1) or an unoriented axle (p = 2); and its rim condition. At 45°, p = 2 puts one +½ at A under both the free and the tangential rim conditions; it differs in whether a second defect sits on the flank.

## 7. Sources

**Opened:**
- arXiv:2201.11201 abstract and ar5iv HTML (Zhang–Nelson).
- arXiv:2204.06576 abstract and ar5iv HTML (Vafa–Zhang–Nelson; equations partly garbled in extraction).
- ar5iv 1706.05318 (Barroso–Pitelli).
- arxiv.org/abs/2112.02690: an unrelated paper, so the charge's identifier is wrong.
- Search-result abstracts: Tomita–Chiao, PRL 57, 937 (1986), https://ui.adsabs.harvard.edu/abs/1986PhRvL..57..937T/abstract; Kay–Studer, CMP 139, 103 (1991), https://link.springer.com/article/10.1007/BF02102731; Deser–Jackiw, CMP 118, 495 (1988), https://link.springer.com/doi/10.1007/BF01466729 (abstract only).
- Repository: topological-chiral-polarity.md, apex-reference-extension.md, v5 OPEN.md, first-open-question.md, arena/hosts.py.

**Recalled (not opened):**
- Foucault-pendulum holonomy 2π(1 − sin λ).
- Gauss–Bonnet with cone points.
- The limit-circle criterion ν < 1.
- The nematic disk radius 5^{−1/4}R.
- Chiao–Wu, PRL 57, 933 (1986).

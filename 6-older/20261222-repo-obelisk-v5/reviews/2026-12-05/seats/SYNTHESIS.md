# Research synthesis for the v5 lead (2026-12-05)

Thirteen research seats read established mathematics against Obelisk's four primitives. Their briefs, checkpoints and full reports are in this folder (`seat-NN-report.md`). This page is the reconciled result of all thirteen.

Marks: **checked** = the lead recomputed or opened it; **seat N** = that seat's result, not rechecked here; **mine** = the lead's inference, unreviewed.

## The one-paragraph answer

Every reading of a single cell's two setpoints is a function of the cell's two eigenvalues alone. No such reading can tell the cone from anything else, and every arena test so far has been of this kind. Beyond that, the arena's main rival was the cone itself: `MatchedCylinder` plus the 45° diagonal seal is `Cone3D` (checked in `arena/hosts.py`). The conical geometry shows itself in exactly two places: going round the axis (the surface's deficit angle, seen by any field that carries a direction) and at A (the only point of Γ where the two fields' solid angles differ). Both give exact numbers that no cylinder, flat sheet or other slope reproduces.

## Five findings

### 1. The arena's ties were identities, not tests
- `MatchedCylinder(n)` is the full ring-weighted rectangle; `Cone3D(n)` is that rectangle split on the 45° diagonal and sealed (**checked**, `arena/hosts.py:89–135`). "A cylinder with the same seal reproduces the cone entry for entry" (PR #21, PR #23, OPEN.md) compares the cone with itself.
- Axisymmetric fields on Γ are isospectral to a flat disk of radius √2 (seat 5; seat 13 independently: the m = 0 sector of Γ is the flat disk's). No axisymmetric scalar reading can see the cone angle.
- Both setpoints are spectral (unitarily invariant) functions of a cell. A classical signed-interval table reproduces any single-cell reading (seats 1, 2, 10).
- **Consequence.** Retire "sealed cylinder" as a geometric rival. The rivals that test geometry are: flat slice, cones of other slope, truncated-apex cone, spherical cap of equal total curvature, flat ring with an Aharonov–Bohm flux.

### 2. The measurement that sees the cone: holonomy of the interface (seat 13)
- Carry a direction-carrying field (a "polarity") once round the axis on Γ, cell to cell, by the transport the 3D embedding induces. It returns turned by the deficit angle (2 − √2)π ≈ 1.8403 rad at every depth. On a cylinder or flat interface it returns unturned.
- Unsigned loop traces, invariant under reversing orientation (so the "no pole" theorem does not block them): cos(p·turn) = −0.2663 (headed, p = 1), −0.8582 (unoriented axle, p = 2) on the 45° cone; 1 on cylinder and disk (**checked**).
- **New slope-1 characterization.** Turn about the surface normal (cell to mirror partner): 2π(1 − sin α). Turn about the generator (line through the two setpoints): 2π(1 − cos α). Equal iff α = 45° (**checked**).
- Smallest host: two antipodal cells joined by both geodesics round A, which exists only because the cone angle √2π < 2π. Ground energy 2J cos(π/√2) ≈ −1.2114 J against −2J on a cylinder (**checked**).
- Prior art: fractional defect charge bound at a cone apex for p-atic fields (Zhang–Nelson arXiv:2201.11201; Vafa–Zhang–Nelson arXiv:2204.06576; seat 13 read them, with some equations garbled; recheck the counts).
- Strongest rival: a flat ring with free bond phases (flux) fakes one ring. Exposed by the spacing of scalar exponents (√2 on the cone, 1 under flux) and by reading at two depths.
- Lean target, core only: on x² + y² = k²z², ∇(xz)·∇(cone) = 2xz(1 − k²), so the harmonic xz meets zero flux iff k² = 1 (**checked**).

### 3. A is where the two fields differ (seats 3, 5)
- Solid angle about A: interior π(2 − √2), exterior π√2, ratio 1 + √2 (**checked**). Γ elsewhere is flat to first order; only A sees the difference.
- With the fields sealed along Γ, they can still be joined at A alone by a self-adjoint contact (a U(2) family). Either natural scale-free contact reflects an s-wave with amplitude ±(√2 − 1) = ±tan(π/8) and transmits 2√2 − 2 ≈ 0.828, independent of frequency (seat 5, symbolic; arithmetic **checked**). A walker leaving A through the isotropic contact enters the exterior with probability 1/√2 (**checked**: π√2 / 2π).
- Scaling exponents at A under the sealed Euclidean law: interior 4.40533, 8.44711 (seat 3; **checked** from Legendre functions). Exterior band 3.61178, 7.5586 (**mine**, assumes a sealed equator, provisional). A flat wall gives integers.
- Heat-trace fingerprints of the cone point: a log t coefficient −15√2/3072 (seat 5, rests on Bordag–Kirsten–Dowker and Vassilevich plus an inference); tip term √2/24 on Γ; a direction-carrying field adds −(1 − 1/√2). Visible on finite hosts only for h² ≪ t ≪ 1 and only on hosts that resolve θ or the apex.
- **The v3 apex extension, refereed.** It is the standard 3D point interaction with Ω = π(2 − √2) for 4π: one parameter α, one negative mode for finite α, contraction acts as α ↦ α/c (seat 5). Two framing claims fail: every interior and smooth boundary point carries the same one-parameter family, so A is not special in having it; and finite α is not a heat law in the declared volume (the field becomes unbounded at A), only a unitary or damped one.
- Interior inverse problem: Isakov (2007) applies because the unmeasured base is flat; the drive–response map on Γ determines a smooth isotropic coefficient (seat 5; apex hypotheses unchecked).

### 4. Fold memory, classified (seats 3, 6, 12)
- **General fold theorem** (seat 3): for any mirror-symmetric transport metric on the meridian, the leak-free patterns are exactly functions of that metric's invariant: x² + y² for heat, y² − x² for the Lorentzian wave, xy for the null wave. The fold kernel records the law, not the cone. This is why cone and cylinder share the fold limit.
- **No split makes the cone's fold Markov** (seat 12, Rogers–Pitman sense; seat 6 independently). Residual for weight x^{2a}y^{2b}|x² − y²|^{2c}: (a − b)[(a + b − 1)(x² − y²)² − 8c x²y²]/[x²y²(x² − y²)]. Cone: (x² − y²)/(4x²y²). The obstruction is a difference of inverse-square Calogero–Moser potentials, unchanged by any Doob transform, including conditioning to stay inside the cone.
- **Exactly two ways out**, found by both seats: ring weight r² (Hermitian matrices, β = 2), or half-integer angular order m = ½ on the declared body. After the ground-state transform the potential is (1 − 4m²)/(4r²) for weight r and 0 for weight r² (**checked**, sympy). m = ½ is a sign flip once round the axis: an unoriented axle, i.e. polarity. In that sector only boundary terms keep memory.
- Classical names: the ranks 9, 35, 135, 527 measure distance from Kemeny–Snell lumpability; the Ho–Kalman minimal realization is n(n+1)/2 (seat 6). The pathwise minimal Markov extension is one scalar, the accumulated potential difference (seat 12). The folded heat table is indivisible in Barandes's sense, not merely non-Markov (seat 6, n = 4).
- For reciprocal, linear, passive transport, any port response has a passive reciprocal realization; two hosts with the same operator are indistinguishable at ports (seat 6).
- The Bessel polynomials come from the lattice ring weights 2i + 1 matching spherical-harmonic multiplicities, not from 3D geometry about A; the cylinder carries the same weights (seat 5).

### 5. The dictionary, settled
| Here | Established object | Status | Seats |
|---|---|---|---|
| Solid cone, A, cylinder | Positive cone of real symmetric 2×2 matrices (spin factor), 0, trace-norm unit ball | Exact | 1, 2, 12 |
| Exterior cell | Binary decision problem with 0-1 loss (Helstrom operator) | Exact | 1, 2, 11 |
| Γ | Where measuring and guessing tie (Hunter) | Exact | 2 |
| Departure d | Twice the value of measuring; distance to the cone | Exact | 1, 2 |
| Radial setpoint / vertical setpoint | Trace / eigenvalue spread (= trace norm on cells only) | Exact | 2 |
| Mirror | λ₋ ↦ −λ₋; the absolute value \|M\| is the fold map | Exact | 12 |
| Declared volume, ring weight r | Flat measure on matrices; Vandermonde factor, β = 1 (rebit) | Exact | 1, 2, 12 |
| Uniform x/y | Exp(1) time to indifference under depolarizing noise | Exact | 2 |
| Pair coordinates, two arms | Null coordinates; setpoints are radar emission and reception on Γ | Exact as kinematics | 3 |
| Contraction | Modular (dilation) flow of the forward cone | Exact | 3 |
| Cell measure, band recovery, persistence | One Möbius inversion = Crofton form of kinematic space | Exact, cone-blind | 4 |
| Endpoint-total kernel | Ryser interchanges; quasi-independence on a staircase table (Aoki–Takemura) | Exact | 4, 9 |
| Winding blind to overlaps | Beurling inner factor; Gohberg–Krein index | Exact, shared by cylinder | 8 |

## Contradictions and rulings

- **Seat 4, "half weight has no backing".** Wrong. v1's flat fold law (`TheWall.lean`) holds with half-weight surface cells and is false with whole cells. The zero-departure weight stays three-way.
- **Seat 4, "(n − 1)² interior bands form a basis".** That count is for a square table. On the triangular table the hidden dimension is (n − 1)(n − 2)/2, and the connecting moves are all 2×2 swaps i < i′ ≤ j < j′, C(n + 1, 4) of them (seat 9). Use seat 9.
- **Seat 1, "Helstrom POVM = mirror partner".** Wrong. The optimal measurement is the projector onto the positive eigenvector (a point of Γ); the mirror partner shares that eigenvector but is a different matrix (**checked**).
- **Seat 11, "A is the unique exempt point because d = 0".** Every point of Γ has d = 0. A is where the matrix is zero (trace and trace norm both 0). "d = 0 ⇒ no state" is an interpretation of Will's sentence, not a theorem.
- **Seat 6 versus seat 12 on hidden dimension.** Compatible: n(n+1)/2 is the linear realization dimension of the folded distributions; one scalar is the pathwise Markov extension. Different questions.
- **Seat 10 versus seat 5 on (3 + 2√2).** Seat 10's c∞ = (3 + 2√2)/4 and seat 5's apex reflection R² = 3 − 2√2 satisfy c∞ = 1/(4R²) (**checked**). Seat 10 found no shared mechanism; treat as shared algebra of tan(π/8) until one is shown.
- **H4 (seat 1) versus null reading (seat 3).** Both are exact as kinematics; they belong to different laws (determinant form versus arms as characteristics). Content appears only once a law is chosen.
- **The lead's own notes.** H7: the vertical setpoint is the eigenvalue spread, not the trace norm off cells. H10: fold kernel = rotation invariants about A, not B₂ invariants (x²y² leaks); the drift is A₁×A₁, not B₂. H11: "m → m√2" holds on Γ, not in the bulk; a θ-resolved scalar on Γ does see the cone; "only the axisymmetric sector feels A" fails for polarity fields.

## Drop

- Berry curvature −½ dh∧dθ as Obelisk content (it is the spin-½ curvature pulled back by Archimedes). Winding as cone-specific (the cylinder ring shares it). The one-bit setpoint ledger as cone-specific (it is a general complementarity relation). "45° = self-duality" (order self-duality holds for every such cone; the slope-1 theorem is metric). "Triangular factorization recovers the pairing from pooled data" (seat 8: it returns the same answer whatever the truth). Frauchiger–Renner, PBR, Harrigan–Spekkens, Hoffman as models of the cone (seat 11). c∞ as a geometric constant. The Ising fusion of v3's field swap as a non-invertible symmetry (seat 7). v3's exterior centroid 7/12 (it is 5/8). "Sealed cylinder" as a geometric rival.

## Programme (ranked)

Lean, core only:
1. xz meets zero flux on x² + y² = k²z² iff k² = 1; for a headed direction (p = 1) the two holonomy axles agree iff slope 1 (for p = 2 they also agree near 24.30° and 65.70°).
2. The apex contacts are self-adjoint and R² = 3 − 2√2, in ℚ(√2) as pairs of rationals.
3. No positive partner split makes Cone3D weakly lumpable at any n; equal shares work on FlatMeridian (seats 6, 12: at fibre (0, 1) partners lose heat at rates 4 and 3).
4. Crossings + nestings depend only on the two endpoint lists; crossing − nesting is zero for every product density on the finite staircase (seat 9).
5. The general fold identity: the hidden term is α(xF_y − yF_x) + β(xF_x − yF_y) for inverse metric [[α, β], [β, α]] (seat 3).

Arena, each with its rivals named:
6. Polarity ring at two depths, both axles; rivals: flat disk, cylinder interface, 17.03° cone (same unsigned p = 1 turn), spherical cap of equal curvature, flux ring. Two-cell apex pair as the smallest case.
7. One interior–exterior link at the apex cell versus mid-Γ, n = 8 to 64; prediction 1/n versus 1/log n decay; rivals flat slice and truncated-apex cone.
8. Refine toward A under the sealed law and fit the scaling exponent (4.405 expected); rival: flat wall.
9. Fold in the m = ½ sector against m = 0 and m = 3/2; prediction: residual shrinks with mesh only at m = ½.
10. Crossing − nesting from arrival order of two active cells; rival: factorized host fitted to the same totals. Detects coupling of the two setpoints, not the cone.

Choices that are Will's, stated as tradeoffs:
- **Real or complex (weight r or r²).** r is the declared volume (rebit); r² is the qubit, makes the fold memoryless in the bulk, adds one angular dimension, and is where all of seat 10's acquisition price lives.
- **Do fields carry a direction about the axis, headed or unoriented?** Required for the only cone-specific reading found (finding 2) and for the m = ½ memoryless sector (finding 4). Fits "its just polarity" (v1 `CURRENT-POSITION.md:122`).
- **Heat or wave/Hamiltonian law.** A finite apex parameter or any contact at A needs the latter.
- **Contact at Γ: mass or amplitude exchange; and may the fields be joined at A alone.**
- **Zero-departure weight:** zero (persistence), half (v1 fold law), full (bare table).
- **Measure on interval space:** flat matrix y dx dy, or scale-invariant du dv/(v − u)². They cannot both be fundamental.
- **May an instrument compare across cells** (arrival order, or θ-resolved joint statistics)? Without it no reading separates the cone.
- **Vertical setpoint as a second intensity or as a causality (minimum-phase) datum** (seat 8). Two intensities provably leave the state undetermined.
- **Cone-free mathematics** (the acquisition price programme, pairs versus triples) in v5 or beside it.

## Breakthrough candidates, with standing

1. **Interface holonomy (finding 2).** Computed by seat 13 by explicit transport; matching prior literature read; key arithmetic checked here; no Lean; no finite-host run yet. It is the first reading found whose value is fixed by the 45° cone and differs on every geometric rival.
2. **Apex contact reflection tan(π/8) and solid-angle ratio 1 + √2 (finding 3).** Symbolic by seat 5; arithmetic checked here; it singles out A as the one point where the two fields' geometries differ.
3. **Fold Markov classification (finding 4).** Computed by seats 6 and 12 independently with sympy; proofs inferred; special cases checked here. It says the cone's memory is a Calogero potential difference and names the two sectors where it vanishes.

## Seat 7: non-invertible symmetry

- **The Ising fusion in v3 `PolarBridge.lean` has no content of its own.** The identities hold, but every self-adjoint partial isometry satisfies them. R is the sign of the bridge generator K (numerically ‖R − sgn K‖ ≈ 10⁻¹⁴); η = 2R² − 1 is +1 on the range of K and −1 on its zero modes, a function of the Hamiltonian, not a separate symmetry. The √2 is a normalization (Seiberg–Shao arXiv:2307.02534 §6, read). Gated cells are the zero modes of K. Drop the Ising reading.
- **No field-level mirror is a duality defect.** The swap exchanges the two sides, so it can be folded but not gauged on one side. The fold is the condensation defect 1 + η, twice a projector (TASI arXiv:2308.00747 §6.3.1, read). A half-gauging duality defect from a 0-form Z₂ needs two spacetime dimensions (TASI eq. 6.8), i.e. only the axially averaged meridian plane.
- **Where a non-invertible structure genuinely sits.** The meridian half-plane is the signed plane divided by the half-turn, a Z₂ that is not normal in the order-8 reflection group of the 45° lines. By Bhardwaj–Tachikawa §5.3 (read), the cone-wall reflection then survives only as a two-branch line of quantum dimension 2: at a cell, one branch is the interior partner below A, the other a mirror partner above A. The cut at A is what makes the program's mirror single-valued. If the cone continues above A, every cell has two interior partners and the mirror is non-invertible. The sealed cylinder carries the same group theory; the slope-1 content is only that the reflection is a Euclidean isometry fixing Γ and the axis mirrors to the plane through A.
- **Fold memory in invariant form.** For a smooth, axisymmetric, mirror-symmetric field Φ(s, p) with s = x² + y², p = x²y²: F_y/y − F_x/x = 2(x² − y²)∂_pΦ (**checked** by hand). The fold kernel is functions of s alone; p is invariant and still leaks. This restates v5's `fold_memory/continuum.md` in group-invariant form.
- **The three √2s are unrelated:** the normalization in N (none), sin 45° in the cone angle (real geometry), 2cos(π/4) for the 45° chambers (coincidence).
- **Additional choice for Will:** does the cone continue above A? That is the only route by which the mirror becomes non-invertible.
- **The double-coset count is proved** in `Obelisk/MeridianSymmetry.lean`. `⟨sy⟩` is not normal, its normalizer is the Klein group, the center is the meridian half-turn `{e, c}`, and the three double cosets have sizes 2, 2 and 4. Both indices of the wall coset equal 2. The hidden-derivative factorization remains a Lean target.

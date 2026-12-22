# Forecast: sector hosts, slope rivals, apex exponents and the fold residual

Frozen before any experiment ran. Before this commit I ran only construction checks ([hosts_sector.txt](hosts_sector.txt)) and continuum reference values ([continuum_exponents.txt](continuum_exponents.txt), [fold_reference.txt](fold_reference.txt)). No host response, exponent fit or fold residual has been computed. After this commit the procedures and numbers below do not change; a flawed procedure is reported frozen first, then corrected and labelled.

Labels: PROVED (proof given), COMPUTED (script, output line), READ (source), MINE (my inference).

## Hosts (frozen code: [hosts_sector.py](hosts_sector.py))

- **Sector m.** To the stiffness matrix of any arena host add τ·m²·vol(s)/r̂(s)² on the diagonal, where r̂ = i + ½ is the centre of the site's radius bin in bin units. In host units this is the physical term −m²/r² (host volumes are physical volumes over δ², host conductances are physical).
- **Representative radius.** Every site uses its bin centre. That includes the axis bin (r̂ = ½) and both halves of a split diagonal cell (r̂ = k + ½, matching Cone3D's equal ring weight on the two halves). Why: with this choice the radial stencil annihilates r̂^|m| exactly for m = 0, 1, 2 at every bin including the axis bin (PROVED: (i+1)((i+3/2)^m−(i+½)^m) − i((i+½)^m−(i−½)^m) = m²(i+½)^(m−1) for m = 1, 2; COMPUTED in Fractions, hosts_sector.txt (e), fails for m = 3). The volume average of 1/r² is infinite in the axis bin and would force a Dirichlet axis. Bessel check (COMPUTED, hosts_sector.txt (e)): the lowest Neumann eigenvalue on the unit disk converges at order 2.00 to (j′ₘ₁)² for m = 0, 1, 3/2, 2 and only at order 1.00 for m = ½. The local exponent of the discrete eigenfunction at the first bins is 1.0000 and 2.0000 for m = 1, 2; for m = ½ it is 0.369, 0.437, 0.469, 0.484 at bins 0, 1, 3, 7 (exact 0.5). The calibrated axis radius that would make r^½ exact in the axis row is 0.413, not 0.5. Half-integer sectors are therefore resolved worse near the axis.
- **Slope** (method READ from b1-slope/slope_hosts.py, re-derived and checked here). A cone of half-angle α has τ = cot²α. τ multiplies radial links and the centrifugal term; volumes and depth links are unchanged. Half-angles 30°, 40°, 50°, 60° give τ = 3, 1.4202766, 0.7040880, 1/3 (40° and 50° in floats).
- **Exact checks** (COMPUTED, hosts_sector.txt (a)–(d)):
  - m = 0, τ = 1 gives back Cone3D, Cone3DExactArea, FlatMeridian and MatchedCylinder site for site, with equal geometry hashes. The Cone3D n = 4 hash prefix 932adc0293001f9e equals b1-slope's.
  - The scaled slope sector host equals an independent build from physical bins for m² ∈ {0, ¼, 1, 9/4, 4} and m_s² ∈ {1, 1/3, 3, ¼, 4, 2}.
  - The fast float builder equals the exact host to 2.2e−16.
  - On the interior sheet in sector 1, r̂·x̂ (= r(1−h), the exact 45° cap harmonic with exponent 2) is annihilated exactly everywhere except the base row, including the sealed diagonal halves. It is not seal-compatible at 30°.
  - On the open cylinder, r̂ (m = 1), r̂² (m = 2) and 2x̂²−r̂² (m = 0) are exact discrete harmonics away from the outer wall and base.

  So the integer exponents 2 (interior m = 1) and the half-space values 1 and 2 are carried by exact lattice polynomials. The irrational ones are the real test.

## Experiment 1: apex exponents from cells whose radial setpoint approaches A

**Which family, and why (PROVED).** On the infinite cone the sector-m operator has degree −2 and the measure r dr dh dφ has degree 3, so the static Green function is homogeneous of degree −1: G(sP, sQ) = s⁻¹G(P, Q). A family of cells shrinking to A along a ray moves both setpoints. Its response therefore reads the universal s⁻¹ singular part at leading order, and the apex exponents enter only at relative order s^(1+ν). With the vertical setpoint fixed instead, the field near A is source-free and expands as a + Σ c_ν ρ^ν Θ_ν(45°) along Γ. Neumann eigenfunctions are nonzero on their Neumann boundary, so the leading nonconstant exponent controls the differences of the reading. The primary family is therefore the cells P = (x = bin k, y = bin n/2): their vertical setpoint P_v = (y, y) is fixed at mid-surface and their radial setpoint P_r = (x, x) approaches A as k → 0. A control (1B) runs the literal ray family.

**Procedure (frozen).**
- Hosts, each a sealed sheet:
  - Cone3D sector host, exterior and interior, m = 0, 1, 2.
  - Slope sector hosts at 30°, 40°, 50°, 60°, exterior and interior, m = 0, 1.
  - Open MatchedCylinder sector host, m = 0, 1.
  - FlatMeridian, both sheets, m = 0 only (a flat slice has no axis of revolution).
- Sizes: n ∈ {64, 128, 256, 512, 1024, 2048}.
- Response: **static** (not a resolvent), K u = b with K the sheet's stiffness matrix.
  - Drive: unit heat injection at P_v, the diagonal site of bin k_v = n/2 on that sheet (E half for the exterior, I half for the interior, the single site on the cylinder).
  - For m = 0, add a unit extraction at the rim diagonal site (bin n−1), implemented by grounding it (u = 0 there). A Neumann static problem at m = 0 has the constants in its kernel. A uniform compensating sink would add a ρ² particular solution near A and spoil the m = 0 fit (MINE).
  - For m ≠ 0 there is no extraction, since K is positive definite.
  - Solver: SuperLU (MMD_AT_PLUS_A), one step of iterative refinement, relative residual reported.
- Read: u_k at the diagonal site of bin k on the same sheet, the radial setpoint of cell (k, n/2).
- Fit: D_k = u_{k+1} − u_k for k ∈ W_n = {n/32, …, n/8 − 1}, i.e. setpoint distance ratio ρ_r/ρ_v ∈ [1/16, 1/4]. Ordinary least squares of log|D_k| on log(k+1); ν = 1 + slope. D_k must keep one sign on W_n, or the row is a failed fit.
- Reported alongside, as diagnostics only (no pass/fail): the local exponent at both window ends; the observed order from the three finest meshes; and a first-order Richardson value 2ν(n) − ν(n/2).

**Forecast (ν_f from continuum_exponents.txt; Δν = gap to the next exponent).** Tolerance: |ν(2048) − ν_f| ≤ 0.05·ν_f.

| Host | Sheet | m | ν_f | Δν | Pass band |
|---|---|---:|---:|---:|---|
| Cone 45° | exterior | 0 | 3.611785 | 3.95 | [3.431, 3.792] |
| Cone 45° | interior | 0 | 4.405329 | 4.04 | [4.185, 4.626] |
| Cone 45° | exterior | 1 | 0.721788 | 3.05 | [0.686, 0.758] |
| Cone 45° | interior | 1 | 2 | 4.33 | [1.9, 2.1]; sharper: \|ν−2\| < 0.02 at n ≥ 256 (exact discrete harmonic r̂x̂) |
| Cone 45° | exterior | 2 | 1.775613 | 2.45 | [1.687, 1.864] |
| Cone 45° | interior | 2 | 3.633239 | 4.50 | [3.452, 3.815] |
| Slope 30° | ext / int | 0 | 2.674830 / 6.835398 | 2.92 / — | ±5% |
| Slope 30° | ext / int | 1 | 0.817275 / 3.119597 | 2.15 / 6.59 | ±5% |
| Slope 40° | ext / int | 0 | 3.230013 / 5.012005 | 3.54 / 4.55 | ±5% |
| Slope 40° | ext / int | 1 | 0.749494 / 2.275396 | 2.67 / 4.90 | ±5% |
| Slope 50° | ext / int | 0 | 4.095532 / 3.920704 | 4.45 / 3.63 | ±5% |
| Slope 50° | ext / int | 1 | 0.698036 / 1.783375 | 3.53 / 3.88 | ±5% |
| Slope 60° | ext / int | 0 | 5.567351 / 3.195691 | 5.97 / 3.02 | ±5% |
| Slope 60° | ext / int | 1 | 0.661200 / 1.467987 | 5.00 / 3.19 | ±5% |
| Open cylinder | — | 0 / 1 | 2 / 1 (integers) | 2 / 2 | ±5% |
| FlatMeridian | ext / int | 0 | 4 / 4 | 4 / 4 | ±5% |

**Failure criteria.**
- F1: |ν(2048) − ν_f| > 0.05ν_f fails that row.
- F2: if |ν(n) − ν(n/2)| does not decrease across the three finest meshes, the row is flagged "not converged". That fails the resolution claim even inside the band.
- F3 (discrimination, primary): for each cone sheet and sector, ν(2048) must be closer to its own ν_f than to the half-space value (2, 1, 2 for m = 0, 1, 2), the flat value 4 (m = 0), and the 30° and 60° values for the same sheet and sector.
- F3′ (fine angle): resolving the 40° and 50° values is forecast only where they lie outside the 45° pass band. That holds for exterior m = 0, interior m = 0, 1, 2. It is **not** forecast for exterior m = 1, 2: their 40° and 50° values lie inside the band, and resolving them needs about 1.7% accuracy.
- F4: for each sheet and sector, ν(2048) must be ordered in half-angle as in the continuum table. Exterior increases with angle for m = 0 and decreases for m = 1. Interior decreases for both.

**Experiment 1B (control: the literal ray family).** Cells (k, 3k+1), so ρ_v/ρ_r = 3 exactly at bin centres, for k ∈ {4, 8, 16, 32, 64}, at n = 1024. Hosts: Cone 45° exterior and interior, and the open cylinder, sector 1 only (no sink). Drive at P_v, read at P_r. Forecast: the local log-log slope of u(P_r) against (k+½) between consecutive k lies in [−1.15, −0.85] for every k ≥ 8 on all three hosts. It shows no trace of ν. Failure: any such slope outside the interval.

**Honest expectation (MINE).** Boundary rows of the half-cell scheme have O(1) truncation error, so exponent errors may decay only like 1/n. The window starts n/32 bins from A, so 2048 bins put at least 64 bins between A and the closest read. If a row fails, what would resolve it is a graded (geometric) mesh toward A, or the separated angular ODE (already done in continuum_exponents.py, which is exactly that direct check).

## Experiment 2: the weighted fold residual in sectors ½, 0, 3/2

**Their definition** (READ: seat-06-report.md §3 T1; seat-12-report.md §3 T1 and the classification). Rogers–Pitman: a Markov kernel Λ from the folded space to the two sheets with ΛΦ = I. ΛP_t = Q_tΛ makes the fold Markov from Λ-initial laws. The fibre condition forces Λ(p,·) = α δ_(E,p) + (1−α) δ_(I,p). With β = (1−α)/α, the generator-level condition is L_E(βh) = β L_I h for all h; seat-06 states it as "L preserves ker Λ". Matching first-order terms forces the **amplitude split** β = c√(w_I/w_E) = √(x/y) for c = 1, i.e. exterior : interior odds √(y/x) (seat-06's w/(1−w) = c(y/x)^(k/2), k = 1). The residual is then multiplication by β(m² − ¼)(1/x² − 1/y²) (PROVED here by expanding; it agrees with seat-12's β(V_I − V_E) and with seat-06's (4m²−1)/8 up to their ½Δ normalization and sign convention).

**Discrete implementation (frozen).**
- Host: Cone3D sector host (45°, equal halves, sealed), m ∈ {0, ½, 3/2}.
- Each address p = (a, b), a ≤ b, has exterior site (E, b, a) and interior site (I, a, b). L_S = −diag(vol_S)⁻¹K_S on addresses, and n²L_S is the physical generator.
- β_p = √(vol_I(p)/vol_E(p)), which is √((a+½)/(b+½)) off Γ and 1 on Γ; α_p = 1/(1+β_p).
- R = L_E D_β − D_β L_I. The **Λ-weighted residual** is ε(h) = n² D_α R h = −n² ΛLf with f = (−βh on E, h on I) ∈ ker Λ. Rogers–Pitman with this Λ holds iff R = 0.
- Test functions on addresses: h₁ ≡ 1; h₂ = cos(πx)cos(πy) at bin centres; h₃ = (−1)^(a+b) (lattice-scale data). Also reported: the row ℓ¹ norm of n²D_αR.
- Row classes (x = (a+½)/n, y = (b+½)/n):
  - Γ: a = b.
  - Apex plane / axis: a = 0 < b. The exterior's plane h = 1 through A and the interior's axis are mirror partners and share these rows.
  - Outer wall / base: 0 < a < b = n−1. The exterior's wall r = 1 and the interior's base h = 0.
  - Bulk-all: 0 < a < b < n−1.
  - Bulk-core: x ≥ 1/8, y ≤ 7/8, y − x ≥ 1/8.
  - Boundary cores: the middle half [¼, ¾] of each boundary class.
- Rival: FlatMeridian, m = 0, same definition. Exact Fractions at n = 4, 8, 16; floats at every n.
- Sizes: n ∈ {16, 32, 64, 128, 256, 512, 1024, 2048}. Scaling exponents are OLS slopes of log(max|ε|) on log n over {512, 1024, 2048}.
- Deviation from seat-06: it asked for a transparent Γ and a held plane through A. This job specifies the sealed sector hosts. Bulk rows involve no boundary link, so the bulk forecast does not depend on the choice. The boundary rows are specific to the sealed host.

**Forecasts** (the leading-order stencil expansions are in [fold_reference.py](fold_reference.py); the numbers are in fold_reference.txt; MINE).
- **E2.1** (their forecast, bulk). At m = ½, bulk-core max|ε| for h₁ and h₂ falls with exponent −2 ± 0.2, and n²·max|ε(h₁)| → 114.0 ± 5% at n = 2048. Fail: exponent outside [−2.2, −1.8], or the coefficient outside ±5%.
- **E2.2.** At m = 0 and 3/2, bulk-core max and RMS converge (exponent 0 ± 0.05) to within 2% of:

  | m | max\|ε(h₁)\| | RMS ε(h₁) | max\|ε(h₂)\| | RMS ε(h₂) |
  |---|---:|---:|---:|---:|
  | 0 | 5.213 | 1.717 | 3.663 | 0.7495 |
  | 3/2 | 41.70 | 13.74 | 29.30 | 5.996 |

  Row by row in bulk-core, ε(h₁) at m = 3/2 divided by ε(h₁) at m = 0 equals −8 within 2%. Fail: any of these.
- **E2.3** (rough data; adversarial to E2.1). At **every** m, including ½, bulk-core max|ε(h₃)| and the max row ℓ¹ norm converge to nonzero limits within 2%:

  | m | max\|ε(h₃)\| | max row ℓ¹ |
  |---|---:|---:|
  | 0 | 5.213 | 8.271 |
  | ½ | 10.43 | 13.23 |
  | 3/2 | 52.13 | 53.95 |

  The cancellation at m = ½ is a cancellation of row sums, not of entries: R is an O(1) stencil with off-diagonal entries ±β/(8y²) and ∓β/(8x²). Fail: any m = ½ rough-data residual tending to zero.
- **E2.4** (boundary rows, h₁; every m; none shrinks at m = ½).
  - Γ-core: max|ε| ≈ 4n, exponent 1 ± 0.05.
  - Apex-plane/axis-core: exponent 1.5 ± 0.1; max|ε| within 10% of 1.035, 2.449, 13.76 × n^1.5 for m = 0, ½, 3/2.
  - Outer-wall/base-core: exponent 1 ± 0.05; max|ε| within 10% of 0.2321n.
  - Bulk-all, which includes the rows next to the axis: exponent 1.5 ± 0.15 at every m.
  - Fail: any boundary class shrinking at m = ½, or exponents outside these intervals.
- **E2.5** (rival). FlatMeridian has ε ≡ 0 on every row: exactly zero in Fractions at n = 4, 8, 16, and 0.0 in floats at every n. Fail: any nonzero.

**Verdict rule for the seats' claim** ("shrinks with the mesh only at m = ½, stays O(1) at m = 0 and 3/2"): it is judged on E2.1 and E2.2, bulk only. E2.3 and E2.4 state where it does **not** hold.

**Strongest rival reading (MINE, stated in advance).** By the √r (Liouville) conjugation, sector ½ is the flat Laplacian in the bulk (READ: seat-06 §5). So the m = ½ bulk result, if it passes, is the FlatMeridian result transported through a change of variables. It says nothing cone-specific; the cone enters only through the boundary rows of E2.4.

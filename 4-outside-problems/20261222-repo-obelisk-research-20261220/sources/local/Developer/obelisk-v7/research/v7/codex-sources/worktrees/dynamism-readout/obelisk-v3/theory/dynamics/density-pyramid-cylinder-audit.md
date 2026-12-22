---
title: Cone vs Cylinder Audit of the Density-Gradient Pyramid (Ring Reduction, Generalized Theorem 6, Height-Map Absorption)
status: proved-theorem
layer: dynamics
sources:
  - canon/rulings.jsonl#R-033
  - engine/coherent_bridge/density_pyramid.py
  - engine/coherent_bridge/test_density_pyramid.py
  - lab/density_pyramid_probe/run.py
  - lab/gradient_budget_probe/run.py
  - lab/fem_energy_check/run.py
  - theory/dynamics/coherent-polar-bridge.md
  - chatgpt:6b02e6bd (shared conversation and obelisk_symbiotic_interface bundle, Appendix D and audit Test 5)
breaks_ceilings: []
---

# Cone vs Cylinder Audit of the Density-Gradient Pyramid

**What this note settles.** [`coherent-polar-bridge.md`](coherent-polar-bridge.md) §9 proposed two routes out of the Theorem 6 trap (flat angular-width cells give the same `G` as a cylinder): Route A, equal-area cells with `m(D) ∝ D²` (Theorem 5), and Route B, 3-factor square-root density modes `φ = g(D) α(θ − θ_i) f(r)` anchored to the setpoints and the swap partner (`[R-033]`). This note audits both against a cylinder that carries **the same cells**. Plain-words result: neither route, as built, gives the cone a Gram matrix that a cylinder cannot also produce. Route A ties exactly. Route B ties once the cylinder's height axis is re-weighted, and on the canonical pyramid **one power-law height map does it**. The per-ring QFT and the harmonic pyramid are exact and cheap, but they belong to the layout, which a cylinder can carry too.

**Where the taper does act (§8).** A coordinate change preserves `G` but not the physical metric. Under a fixed physical gradient budget the cone selects the layout exponent α = 1 (`m ∝ D`) and the cylinder α = 0. In a synthetic same-budget test, the capture-optimal layout matches the geometry that generated the data.

Everything below is checked numerically (floating point, typically to `1e-14`) in [`engine/coherent_bridge/test_density_pyramid.py`](../../engine/coherent_bridge/test_density_pyramid.py) (fast check) and [`lab/density_pyramid_probe/run.py`](../../lab/density_pyramid_probe/run.py). **Theorems 7 and 8 are Lean-checked** in [`lean/Mathlib/ObeliskMathlib/GramChart.lean`](../../lean/Mathlib/ObeliskMathlib/GramChart.lean). Nothing else here is, and none of it is canon.

**Proof status, item by item.**

| Item | What supports it |
|---|---|
| Theorem 7 (ring reduction) | **Lean-checked**: `gram_prod`, `gram_prod_congr`. Also a hand proof (Fubini) and numerical checks |
| Theorem 8 (generalized Theorem 6) | **Lean-checked**: `gram_cone_eq_gram_chart`, for any height chart `W` that is injective on `[d₀, d₁]` with `W' = w ≥ 0`, `w` measurable, and `R ≠ 0`; the two named charts are `gram_cone_eq_gram_chart_volume` (`z = D³/3`) and `gram_cone_eq_gram_chart_area` (`z = D²/2`). Also numerical checks |
| §5 harmonic blocks | Hand argument (congruence of harmonics, band limit) plus numerical checks |
| Proposition 9, part 1 | Argued: self-similarity gives every adjacent ring pair the same coherence. The monotonicity in `p` is observed, not proved, and `p* = 0.2711` is found by bisection |
| Proposition 9, part 2 | Numerical optimization only. "The only residual is `~3e-3`" is what the optimizer found, not a proven lower bound |
| Result 10 (budget picks α) | A leading-order scaling argument plus numerical checks. Not a theorem |
| §6, §8 probes | Synthetic experiments with constructed controls |

## 1. Setup

Depth `D = 1 − h`, physical radius `r`, relative radius `ρ = r/D` ([`canon/geometry.md`](../../canon/geometry.md) 2.1, 2.2). The cone interior has `dV = r dr dD dθ = D² ρ dρ dD dθ` with `0 ≤ r ≤ D`. A **ring** is `m` cells sharing setpoint depths `[D_a, D_b]` (`D_a = 1 − a`, `D_b = 1 − b = r_cell`), evenly spaced in `θ`, each with mode `φ_{nj} = P_n(D, r) α_n(θ − θ_{nj})`.

A **cylinder twin** keeps the cells and transplants them: height `z` with `dz = ω(D) dD` (any monotone height map), radius `R`, modes `P_n(D(z), ·) α_n(θ − θ_{nj})`, wall `r ≤ R` instead of `r ≤ D`.

**Partner geometry (exact).** The swap `Φ` sends the cell's exterior arm triangle `(P, P_r, P_v)` onto the interior right triangle `(Φ(P), P_r, P_v)`: the setpoints lie on `Γ₀` and stay fixed, and `Φ(P) = (r = D_a, depth D_b)`. In the meridional plane its interior is `T = {D_a ≤ r ≤ D ≤ D_b}`, bounded by the footprint on `Γ` (`r = D`), the image of the radial arm (`r = D_a`) and the image of the vertical arm (`D = D_b`). The partner's relative radius is `ρ_Φ = D_a/D_b = e^{−Δs} = J_3D` (canon 4.1, 5.1). Cross-checked against `engine/canon_geom` (`swap`, `radial_setpoint`, `vertical_setpoint`).

## 2. Theorem 7 (Ring reduction)

For any ring layout on a cone or a cylinder,

`G_{(n,j),(n',j')} = C_{nn'} · Â_{nn'}(θ_{n'j'} − θ_{nj})`,

where `Â_{nn'}` is the normalized angular overlap of the two rings' bumps and `C_{nn'} = ⟨P_n, P_{n'}⟩ / (‖P_n‖ ‖P_{n'}‖)` is an `N × N` **ring-coherence matrix** (`N` = number of rings).

*Proof.* The `θ` range does not depend on `(r, D)` on either domain, so Fubini splits every inner product into a depth-radial factor times an angular factor. Normalizing divides each by its diagonal. ∎

**Corollary.** With the same cells, cone and cylinder can differ **only through `C`**, an `N × N` matrix, however many cells there are. Blocks inside a ring are always identical.

## 3. Theorem 8 (Generalized cylinder equivalence: Theorem 6 is much wider than flat cells)

Let every depth-radial factor depend on radius only through relative radius: `P_n(D, r) = g_n(D) F_n(r/D) a(D)`, with any meridional gradient `g_n`, any relative-radius profile `F_n` and any amplitude `a`. Let the angular bumps be anything. Then the cone's `G` equals the cylinder twin's `G` exactly under the single height map

`z = ∫ a(D)² D² dD`   (`z = D³/3` for `L²` volume modes; `z = D²/2` for area-balanced units, which is Theorem 6's `u`).

*Proof.* On the cone, `⟨P_n, P_{n'}⟩ = ∫ g_n g_{n'} a² D² dD · ∫₀¹ F_n F_{n'} ρ dρ`. On the twin with `ω = a² D²`, `⟨·,·⟩ = ∫ g_n g_{n'} ω dD · R² ∫₀¹ F_n F_{n'} ρ dρ`. The two matrices differ by the constant `R²`, so `C` agrees, and Theorem 7 finishes. ∎

**What this covers.** Flat cells (Theorem 6 itself), **the equal-area pyramid with flat cells (Route A alone)**, smooth band-limited angular bumps, and every meridional gradient anchored to the setpoints (ramp, twin, ledger). These are three of Route B's ingredients. Verified to `≤ 1e-14`. The flat-area cells reproduce `engine/constraint_field/cone.py`'s `reference_layout` overlaps to `1e-12`.

## 4. Proposition 9 (Height re-weighting absorbs the partner wall; partly argued, partly numerical)

The one ingredient Theorem 8 does not cover is a radial profile in **physical** radius anchored at the partner, `f_n(r) = exp(−(r − D_a)²/2σ²)` or the triangle `1[r ≥ D_a]`. The wall `r ≤ D` cuts it, so `C` really does change (gaps `0.008–0.10` against the three natural maps). But:

1. **Self-similar pyramid ⇒ one exponent.** On `exact_pyramid` (ring tops spaced by `ln √3` in `s`, `m_n = 3ⁿ`), the apex contraction `T_c` (`c = 1/√3`) maps ring `n+1`'s profile onto ring `n`'s: `P_{n+1}(D, r) = P_n(cD, cr)`, and the region `r ≤ D` is `T_c`-invariant. So `C_{n,n+1}` is the same number for every `n` (Toeplitz). A wall-free cylinder with `ω = D^p` is scale-covariant too, and `C_{n,n+1}(p)` is continuous and monotone in `p`. Matching one adjacent pair therefore matches them all. With only adjacent bands overlapping, `G_cone = G_cyl` exactly. For the default Arm-1 spec (Fejér bump, ramp gradient, partner Gaussian `σ = d/2`), `p* = 0.2711`: the cylinder height `z ∝ D^{1.2711}` reproduces the cone's `G` to `≤ 4e-16`.
2. **General layouts ⇒ counting.** A fitted piecewise height weight plus radius `R` must match one number per overlapping ring pair. Sparse overlaps (pyramids, constant layouts, the repo's earlier 3-band example) are always matched to machine precision. The only genuine residual found is for nested bands (every band running to the base) with flat gradients and Gaussian partners: `~3e-3` in `G` entries.

## 5. Per-ring QFT and the exact harmonic pyramid (Theorem 4 + Theorem 5, made exact)

Each ring block is circulant, so the ring's own DFT diagonalizes it (`≤ 1e-14`). In the per-ring Fourier basis, ring harmonic `q` of ring `n` couples to `q'` of ring `n'` only if `q ≡ q' (mod gcd(m_n, m_{n'}))`. With Fejér bumps band-limited to `|k| ≤ (m_n − 1)/2` on odd rings, every coupling preserves the continuous harmonic `k`. `G` then splits into independent harmonic blocks, and block `k` holds exactly the rings deep enough to resolve `k`. On the 121-cell triadic pyramid that means `k = 0` spans all 5 rings, `|k| = 1` four, `|k| = 2..4` three, `|k| = 5..13` two, and `|k| = 14..40` only the outer ring. **The apex ring lives only in `k = 0`.** `√G` costs `Σ block³ ≈ 3·10⁻⁴ · m³`. Hard indicator edges alias, and their blocks are residue classes mod 3 (sizes 41, 40, 40), not harmonics. The price of band-limited nonnegative bumps is conditioning: within ring `n` `κ = (K_n+1)²` (1, 4, 25, 196, 1681), and `κ(G) ≈ 2.0e3` overall.

These structures belong to the **layout plus band limit**. A cylinder carrying the same layout has the same blocks.

## 6. What the synthetic controls show ([`lab/density_pyramid_probe/`](../../lab/density_pyramid_probe/README.md))

- **Matched cells.** Arm 1 against a naive cylinder (one fixed natural height map): KL is `0.002–0.05` nats per snapshot, likelihood-ratio accuracy is 57–82% at 100 snapshots, and predicting held-out cells with the wrong `G` costs `≤ 0.12%` extra error. Against the power-law twin every number is at chance.
- **Field capture across layouts** (budgets 121–127):
  - Arm 1 captures more of a physically homogeneous field than Arms 2 and 3 (0.33 vs 0.26 at `λ = 0.15`; 0.61 vs 0.30 at `λ = 0.30`). The gain comes from the **partner radial profile filling the interior**, and it holds equally on a cylinder-homogeneous field.
  - **The `m ∝ D²` layout itself underperforms**: 0.16 with flat cells vs 0.26 for the constant layout, and 0.33 with partner profiles vs 0.48. An `m ∝ D` layout (roughly square cells) is best (0.51, 0.69). Equal log-span rings crowd the apex, where the cone has little volume (`dV ∝ D²`).
  - Arm 1's same-`G` cylinder twin, pulled back into the cone, captures 0.25 vs 0.33. That gap is the embedding effect, the one cone-specific difference.

## 7. Consequences for experiments

- **Arm 3 vs Arm 2 is not an empirical question.** Identical `G` means identical bridge dynamics, identical readouts and identical predictions on any task. Any real-data run with flat cells ties by construction, which is why every prior v2 test tied.
- **Arm 1 vs Arm 2 mixes three changes**: geometry, layout (pyramid vs constant) and profile (partner gradients vs flat). By §3–§4 the geometry part can be absorbed. A fair test needs **Arm 2T**: the cylinder carrying Arm 1's cells with a fitted height map (one power law on the canonical pyramid). Arm 2T ties Arm 1 on every cell-level task.
- **Use `m ∝ D`, not `m ∝ D²`,** when a pyramid layout is wanted for data that are homogeneous in physical space. Equal area plus equal log span forces needle-shaped cells near the base and crowds rings near the apex.
- **What is left for the cone is the metric, parsimony and embedding.**
  - **Metric (§8):** under a fixed physical gradient budget the cone selects the layout exponent α = 1 (`m ∝ D`), where the cylinder selects α = 0. A coordinate change cannot fake this.
  - **Parsimony:** the cone also fixes Route B's height exponent (`p* = 0.2711`) with zero fitted parameters, where a cylinder must fit it.
  - **Embedding:** the cone fixes *where in physical space* each mode lives (the partner triangle).

  A cone claim must therefore be framed as a zero-parameter prediction that data confirm, or as a task that reads the interior at physical locations. It cannot be framed as "the bridge tracks better."
- **The real-data readout is α̂.** Fit the layout exponent on held-out data, with the learned map and the cell family held fixed. Score the cone under its own budget, the cylinder under its own budget, the exact transformed twin (which must tie the cone) and a freely learned allocation with a matched search budget. The cone predicts α = 1 and the cylinder α = 0.

## 8. Where the cone genuinely enters: the metric, not the measure (`chatgpt:6b02e6bd`)

A coordinate change that carries the measure and every profile along keeps every Gram entry (§3–§4). It does **not** keep the physical metric. A declared physical constraint (gradient-energy budget, geodesic width, resolution) is therefore the clean place where the taper does work. The derivation is due to the shared conversation and bundle (`obelisk_symbiotic_interface`, Appendix D, audit Test 5); each line below is re-verified here.

- **Surface metric.** On `Γ`, `q(D, θ) = (D cos θ, D sin θ, 1 − D)` gives `ds² = 2 dD² + D² dθ²`, `dA = √2 D dD dθ`, and the Dirichlet energy `E[φ] = ∫[½|∂_D φ|² + D⁻²|∂_θ φ|²] dA`. An angular mode `f(D) e^{ikθ}` costs `k²/D²` per unit mass, whereas a fixed-radius cylinder charges a constant `k²/R²`. With `u = D²/2` the measure becomes uniform, but `E = √2 ∫[u|∂_u Φ|² + (2u)⁻¹|∂_θ Φ|²] du dθ` keeps variable coefficients (checked by finite differences to `1e-6`).
- **Apex bound.** For `k ≠ 0`, `mass(D ≤ δ) ≤ δ² E/k²`: under a fixed budget, angular detail cannot crowd the apex. `E[√p] = ¼ ∫ p |∇ log p|² dA` ties the budget to the density gradients themselves (a Fisher information).
- **Volume.** In `(D, ρ, θ)` the gradient density has a cross term, `|∂_D φ − (ρ/D) ∂_ρ φ|² + D⁻²|∂_ρ φ|² + (D ρ)⁻²|∂_θ φ|²` (`volume_gradient_density`, checked against physical coordinates). The surface formula cannot simply be copied into the volume.
- **Regularity caution.** Finite energy forces `f → 0` at the apex but no particular power. A power `D^{±√2|k|}` follows only if one also imposes the Laplace–Beltrami equation.

**Result 10 (the budget picks the layout exponent; leading-order argument plus numerics, not a theorem).** Take the equal-area family `m(D) ∝ D^α` with rings evenly spaced in `D^{2−α}` (`equal_area_family`) and finite-energy cells (Fejér bump times a hat profile that vanishes at both setpoints). To leading order the per-cell energy is `meridional ∝ 1/ΔD² + angular ∝ m²/D²` on the cone, and `∝ R²/(D² ΔD²) + m²/R²` on the area-matched cylinder. It is depth-independent iff **α = 1 on the cone** (cells of one physical size, `m ∝ D`) and **α = 0 on the cylinder** (`m` constant).

Verified numerically (7 rings, about 121 cells):
- On the cone, the per-ring energy spread is 2.6, 1.6, 1.07, 3.2 and 16.8 for α = 0, ½, 1, 3/2 and 2. The maximum per-cell energy is 122 at α = 1 against 2197 for Theorem 5's α = 2.
- On the cylinder the spread is exactly 1.00 at α = 0.
- Throughout, cone and cylinder still share `G` to `4e-16`.
- An independent finite-element computation reproduces every one of these per-ring energies to `2.7e-6`. It builds the metric from the 3D embedding (`g = JᵀJ`) instead of the formulas above, and assembles energy and the Gram matrix with scikit-fem P2 elements. Its Gram matrices on the two surfaces agree to `1e-12` ([`lab/fem_energy_check/`](../../lab/fem_energy_check/README.md)).

The physical budget therefore **corrects Theorem 5**: under a fixed physical gradient budget the cone's pyramid is `m ∝ D`, not `m ∝ D²`. This agrees with §6's field-capture result. The statement is to leading order only; no rigorous bound is proved.

**Same-budget geometry test** ([`lab/gradient_budget_probe/`](../../lab/gradient_budget_probe/README.md); this is the conversation's revised taper test):
- **Twin control.** The α = 1 cone cells and their cylinder twin share `G` to `2e-16`, yet the worst cell's energy is 122 on the cone and 5290 on the cylinder.
- **Learned allocation matches the generating geometry.** Over α ∈ [0, 2] and 4–10 rings, the capture-optimal ("learned") layout on fields that are physically homogeneous on the cone is **α = 1.00** (λ = 0.1; flat optimum 0.75–1 at λ = 0.2). That is the cone budget's own zero-parameter prediction. On a cylinder-homogeneous field it is **α = 0.00**, the cylinder's.
- **Each budget fits its own data.** The cone budget loses nothing on cone-physical data and costs about 2 points on cylinder data. The cylinder budget costs about 6 points on cone-physical data.
- **Theorem 5's α = 2 is worst for every field.**

This is a constructed positive control: success shows the mechanism can exploit the cone's law, not that real data obey it.

---
title: Native Cell Profiles (Peaks at the Axle's Projected Ends), 3D Stiffness, and Where Geometry Enters
status: candidate-model
layer: dynamics
sources:
  - canon/rulings.jsonl#R-008
  - canon/rulings.jsonl#R-033
  - canon/rulings.jsonl#R-034
  - canon/geometry.md
  - canon/fields_and_state.md
  - engine/coherent_bridge/roughness.py
  - engine/coherent_bridge/test_roughness.py
  - lab/native_cell_rival_geometry/run.py
breaks_ceilings:
  - cylinder-transplant-equivalence
---

# Native Cell Profiles, 3D Stiffness, and Where Geometry Enters

**Plain words.** Every cell now has one concrete density on the cone's interior. Its two highest points sit at the cell's two setpoints `P_r` and `P_v`, the vertical projections of the axle's two ends `Φ(P)` and `P` (canon `geometry 5.2–5.4`, `fields_and_state 2.10`, `[R-034]`). The interior partner `Φ(P)` fixes how far the density reaches inward. From these profiles we compute the cells' overlap matrix `G` and stiffness matrix `A` exactly in 3D. Two findings follow. **First, `G` is identical on every cone angle and on the cylinder twin**: for these cells, overlap carries no geometry at all. **Second, the stiffness `A` differs** (by 37% for a 60° cone, 112% for 30°, and 40× for the cylinder twin on a 97-cell ring layout). On synthetic data that obey one geometry's own law, the full pipeline picks that geometry in every seed.

**Proof status.** Theorems N1–N3 have hand proofs below and floating-point checks in [`engine/coherent_bridge/test_roughness.py`](../../engine/coherent_bridge/test_roughness.py). None is Lean-checked. The peak rule is canon (`[R-034]`); everything else here (profile family, widths, angular factor, strengths, normalization, limit treatment) is a declared model choice, not canon.

## 1. The profile (model choices, the simplest admissible family)

Work in the meridional plane at the cell's `θ`, with depth `D = 1 − h`, so the interior is `0 ≤ r ≤ D`. For a cell with setpoint depths `D_a = 1 − a`, `D_b = 1 − b` and departure `d = a − b`:

`P_r = (D_a, D_a)`, `P_v = (D_b, D_b)`, `P = (D_b, D_a)`, `Φ(P) = (D_a, D_b)`, `M = ((D_a + D_b)/2, (D_a + D_b)/2)`.

**Amplitude.** `φ = ψ(r, D) · α(θ − θ_cell) / ‖·‖`, with one piecewise-linear lobe per peak:

`ψ = Λ_r + Λ_v`,  `Λ_e(r, D) = max(0, 1 − |r − r_e|/d − |D − D_e|/d)`.

Each lobe is measured along canon's two arm directions (radial and vertical) and has radius `d`. That radius is fixed by the axle: from `P_r`, one radial step `d` reaches `P` and one vertical step `d` reaches `Φ(P)`; from `P_v`, the same two steps reach `Φ(P)` and `P`. Consequences, all checked:
- **Peaks.** `ψ = 1` at `P_r` and at `P_v` and `ψ < 1` everywhere else (the two lobes' supports meet only along a line).
- **Partner and midpoint.** The lobes meet along the axle `P Φ(P)`, where `ψ = 0`. So the density is zero at `Φ(P)` and at `M`: the partner is not a peak; it is where the cell's two lobes part.
- **Inward extent.** The support reaches `d/√2 = |Φ(P) − M|` inward from `Γ`, exactly the partner's distance.
- **Along `Γ`.** The support runs from depth `D_a − d/2` to `D_b + d/2`, half a departure past each setpoint.
- **Equal strengths.** The two peaks have equal height (canon says `a, b` do not fix strengths).
- **No free parameters.** Everything is set by `a`, `b` and the canon geometry.

**Angular factor.** A piecewise-linear hat of half-width `w`: `α(Δθ) = max(0, 1 − |Δθ|/w)`. On a ring of `m` cells, `w = 2π/m` gives a partition of unity. A Fejér kernel is also available. Both are model choices.

**Regularity (canon 2.10.3).** `φ` is piecewise linear, so it is continuous and in `H¹`; nothing forces it to vanish on `Γ`. Density is `p = φ²`; no square root of a linear density taper appears anywhere, so the stiffness is finite. (The older `density_pyramid` default, a ramp times a partner Gaussian, jumps at a setpoint and is not admissible under canon 2.10; its `G`-level audit results stand as statements about those profiles only.)

**Admissibility.** The `P_r` lobe reaches the centerline at `r = D_a − d`. If `D_b > 2 D_a` it would cross the centerline, where `θ` is undefined, and an angular factor would make `φ` discontinuous there. Such cells raise an error; `placement.project_to_admissible_cell(..., native_profile_bound=True)` keeps learned cells inside `r ≤ 2D`. This is a real restriction of the family: cells high on the cone with deep vertical setpoints (`a > (1 + b)/2`) have no native profile here. The Cartesian-smooth family in [`smooth-profiles-and-paired-code-interface.md`](smooth-profiles-and-paired-code-interface.md) builds them.

## 2. Exact 3D overlap and stiffness

In canon's cylindrical coordinates `dV = r dr dθ dD` and `|∇φ|² = φ_r² + φ_D² + r⁻² φ_θ²`. Because `φ` is a product of a meridional and an angular factor,

`G_ij ∝ M⁰_ij · Θ⁰_ij`,  `A_ij ∝ M¹_ij · Θ⁰_ij + M^{-1}_ij · Θ¹_ij`,

with `M⁰ = ∫ψ_iψ_j r`, `M¹ = ∫∇ψ_i·∇ψ_j r`, `M^{-1} = ∫ψ_iψ_j/r` over the meridional interior, and `Θ⁰ = ∫α_iα_j`, `Θ¹ = ∫α_i'α_j'`. Each lobe is linear on four triangles, so every meridional integral is taken over exact convex polygons (triangle intersections clipped to `0 ≤ r ≤ D ≤ 1`). The integrands for `M⁰` and `M¹` are polynomials and are integrated exactly; `M^{-1}` is smooth on the support and is accurate to rounding. An independent 3D grid with finite differences converges onto these values (errors halve with each grid doubling). Rings reduce exactly: within a ring `G`, `A` and `L` are circulant and the ring's DFT diagonalizes them (the per-ring QFT of `[R-033]`).

## 3. Theorems

**N1 (cone angle does not reach `G`).** Carry the same abstract cells `(a, b, θ)` to the cone `r ≤ kD` of half-angle `atan k`, with setpoints `(kD_a, D_a)`, `(kD_b, D_b)`, partner `(kD_a, D_b)`, and lobes `max(0, 1 − |r − r_e|/(kd) − |D − D_e|/d)`. Then `G^{(k)} = G^{(1)}` exactly, and

`A^{(k)} = A_D + (A_r + A_θ)/k²`,

where `A_r`, `A_D`, `A_θ` are the radial, vertical and angular parts of the 45° stiffness.

*Proof.* `ψ^{(k)}(r, D) = ψ^{(1)}(r/k, D)` and `r ≤ kD ⇔ r/k ≤ D`. Substituting `r = k r'` multiplies every mass integral by the constant `k²`, which normalization removes. In the stiffness, `∂_r = k⁻¹∂_{r'}` and `r⁻² = k⁻² r'⁻²`, so the radial and angular parts scale by `k⁻²` relative to the vertical part. ∎

**N2 (the cylinder twin has the same `G`).** The map `(r, D, θ) ↦ (r' = R r/D, z = D³/(3R²), θ)` sends the 45° interior onto the solid cylinder of radius `R` and height `1/(3R²)` and preserves volume (`r' dr' dz = r dr dD`). Carrying each native profile along gives the cylinder the same `G` exactly. Its stiffness pulls back to

`|∇φ|²_cyl = (D/R)² φ_r² + (R/D)⁴ (φ_D + (r/D) φ_r)² + (D/(R r))² φ_θ²`.

*Proof.* Volume preservation is the Jacobian `(R/D)(D²/R²) = D/R` times `r' = R r/D`. The gradient follows from the chain rule with `∂r/∂r' = D/R` and `dD/dz = R²/D²`. ∎

So, for native cells, **every overlap-only statement is geometry-blind across these hosts** (this extends `cylinder-transplant-equivalence` from the density pyramid to the native family and to cone angle). The bridge `e^{-iτ√G}` alone cannot tell them apart. The metric enters only through `A`, hence `L = S⁺ A S⁺`. On the 97-cell ring layout, `‖A − A_45‖/‖A_45‖` is 1.12 for 30°, 0.37 for 60° and 40 for the twin. N1's decomposition is checked numerically: `A_D` recovered from the 30°, 60° and 20° cones agrees to `2e-15`. The twin's apex cells are squashed into thin height slices, which makes them very stiff.

**N3 (coalescence, `R-008`).** Fix the midpoint and let `d → 0`.
- **Support.** It shrinks to the single point `P = P_r = P_v = Φ(P) = M ∈ Γ₀`, with meridional area `2d²`.
- **Unnormalized norm.** `‖ψα‖ ∝ d` (measured `0.229 d` for the reference cell), so it tends to 0.
- **Normalized profile.** For every `d > 0` it exists, with norm 1. Its stiffness grows like `12/d²` (measured `A_ii d² = 11.98` at `d = 0.005`), and it has no `L²` limit: a unit-norm profile cannot vanish in `L²`, and this one concentrates at a point.
- **At `d = 0`.** There is no native profile. The cell's column is zero and its row and column of `G` are zero. It is dropped before any inverse-Gram step, and the pairing `x = Q a` is defined on `supp(G)` only. The cell contributes nothing: "if that departure is zero there is no state."

*Proof sketch.* Each lobe has `|∇Λ|² = 2/d²` on its support. Over the interior half-diamond (area `d²`) a pyramid of height 1 has `∫Λ² = d²/6`, which gives a ratio of `12/d²` up to the slowly varying weight `r`. ∎

This silent regime is distinct from `L2 = 0`: an `α_i = 0` cell has a profile and a footprint but no coupling, while a `d = 0` cell has no profile. The pair `(L2, L3)` keeps them apart ([`l2-l3-activation-and-departure.md`](../lenses/l2-l3-activation-and-departure.md)).

## 4. What the full pipeline shows on synthetic data

[`lab/native_cell_rival_geometry/`](../../lab/native_cell_rival_geometry/README.md) runs the whole chain. Cells come from rings or from the learned placement map. They get native profiles and exact `G`, `A`, `L` on each host. Silent cells are gated out with `B diag(α)`, and one coalesced cell is included. The learned `H = θ₁ L/med + θ₀ S` is paired exactly by `K_H`, and the reciprocal observer makes one-step forecasts. Each host in turn generates readings with its own law `i ȧ = (L/med) a`, the Galerkin Schrödinger equation of the interior field on the native cell span. On both layouts and for every seed (40/40), the model built on the generating geometry has the lowest held-out error. On the ring layout that is NMSE `0.0062` against `0.056–0.475` for the best rival. The `√G` bridge alone, which cannot see geometry (N1–N2), is worst in every row. The closest rival to 45° is the 30° cone. The data pin each host's scale tightly: an 11% scale error costs more than that margin. **This is an identifiability result about the construction, under data that obey one host's law by design; it says nothing about which geometry real data obey.**

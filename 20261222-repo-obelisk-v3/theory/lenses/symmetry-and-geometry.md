---
title: Symmetry, Dual-Norm Gauge, Four-Channel Decomposition & 3D Geometry Facts
status: proved-theorem
layer: canon-bridge
sources:
  - canon/geometry.md
  - lean/Canon/Obelisk/Geometry.lean
  - lean/Canon/Obelisk/Contraction.lean
  - lean/Mathlib/ObeliskMathlib/FortyFive.lean
  - lean/Mathlib/ObeliskMathlib/HalfTurn.lean
  - lean/Mathlib/StrandedV1/FourChannels.lean
  - engine/checks_2031/check_four_channel_symmetry.py
  - Downloads/obelisk_invariants_report.md
breaks_ceilings: []
---

# Symmetry, Dual-Norm Gauge, Four-Channel Decomposition & 3D Geometry Facts

Collects the settled geometric and symmetry theorems that sit directly atop [`canon/geometry.md`](../../canon/geometry.md) — separating what holds for *any* monotone profile, what requires a *cone*, and what uniquely singles out *45°*.

## 1. Three-Level Hierarchy & Six Uniqueness Conditions for `45°`

Let `ρ : [0, H] → [0, R]` be any continuous strictly decreasing profile (`ρ(0) = R`, `ρ(H) = 0`), with hook/swap map `σ_ρ(r, h) = (ρ(h), ρ⁻¹(r))` and height pair `a = h, b = ρ⁻¹(r)`.

1. **Incidence level (every strictly decreasing `ρ`):** `(r, h) ↦ (a, b)` is a bijection onto `{ 0 ≤ b ≤ a < H }`; `σ_ρ` is an involution fixing `Γ` and swapping `I°` with `E°`.
2. **Affine / area-preserving level (`ρ` affine ⇒ straight cone of any slope):** `|det Dσ_ρ| = |ρ'(a)/ρ'(b)| = 1` on `E°` **iff** `ρ'` is constant.
3. **Metric level (6 equivalent conditions uniquely singling out `45°`, `R = H`, machine-checked in `FortyFive.lean`):**
   - Equal orthogonal projection arms `dist(P, P_r) = dist(P, P_v) = d` for every cell;
   - `σ_ρ` (`Φ`) is a Euclidean isometry of the meridional `(r, h)` plane;
   - Right-isosceles triangle `(P, P_r, P_v)` with hypotenuse `√2 d` along `Γ`;
   - Exact norm/dual-norm ball duality (`N = r + |h| ≤ 1` vs `N* = max(r, |h|) ≤ 1` at `R = H = 1`);
   - `R(π/4)` Stokes rotation maps `(r, D)` into orthogonal light-cone coordinates `(u, v) = (r + D, r - D)/\sqrt{2}`;
   - Unit slope `dr/dh = -1` matching radial and vertical unit scales (`canon/geometry.md` 1.4).

## 2. Exact 3D Volumes, Center-of-Mass 1-Bit Midpoint, and 5-Disk Capacity Flip

- **3D Volume Ratio (`vol(E) / vol(C) = 2`):** `vol(C) = π/3`, `vol(E) = 2π/3`, `J_3D = (1 - h)/r = e^{-Δs} ∈ (0, 1)` on `E°`, and departure-shell volume density `dV/dd = π(1 - d²)`.
- **Conditioning vs. Interface Area & Branch-Label vs. Fold Entropy (`check_shannon_seams.py`):**
  - Under the meridional scaling `(r, D) ↦ (κ D, r/κ)`, the meridional condition number is `max(κ², κ⁻²)` (minimized at `κ = 1`, `45°`), whereas fixed-volume lateral interface area is minimized at `κ = 1/√2` (`≈ 35.264°`, `0.972×` the `45°` area; cone-to-exterior volume remains `1:2` at every angle). In physical 3D cylindrical increments, the angular stretch `κ D / r` means the full 3D map need not be well-conditioned even at `45°`.
  - Under uniform cylindrical volume, the interior/exterior branch label `B` has entropy `H₂(1/3) = 0.918295834` bits (not a `1`-bit coin), while for the sorted fold `F(r, D) = (min(r, D), max(r, D))`, the erased branch information is `H(B | F) = 4/3 - 1/(3 ln 2) = 0.852434986` bits because `F` retains partial branch information.
  - *Isotropic travel-time law (Instrument theory, Thm 1):* For signals running radial and vertical arms at speeds `v_r, v_h`, `t_v - t_r = Δr(1/(m v_h) - 1/v_r)` vanishes for all departures iff `v_r = m v_h` (equal speeds force `m = 1`, `45°`); `(2k-1)!!` counts unrestricted pairings of `2k` labeled endpoints.
- **Center-of-Mass / 1-Bit Midpoint (`01a1eaf2` & Archimedes Half-Ball `S10`):** The cone's axial center of mass sits at `h = 1/4` (`D = 3/4`), while the exterior cell domain `E` has axial centroid `h = 5/8` (cylinder minus cone gives the same). The slice of `E` at height `h` has area `π(2h − h²)`, a share `2h − h²` of the unit-radius slice. The normalized height profiles are `p(h) = 3(1 − h)²` for the cone and `q_E(h) = (3/2)(2h − h²)` for `E` on `[0, 1]`, and `KL(p ‖ q_E) = 2 − log 2 ≈ 1.3069` nats. *(Corrected 2026-12-05. An earlier version gave the centroid `7/12`, the profile `q(h) = 3(1 − h²)/2` and `KL = 5 − 7 log 2 ≈ 0.1480`. That `q` is the height profile of the unit half-ball (Archimedes `S10`), equivalently `E`'s profile in depth `D` rather than height `h`; `5 − 7 log 2` is the correct divergence of the cone's height profile from that half-ball profile, not from `E`. Its centroid is `3/8`, so `7/12` matched neither.)* The value `log 2 − 1/2 ≈ 0.1931` belongs to a different comparison, the exponential-scale pair `Exp(1)` against `Exp(2)` in §5, and is not this height-profile divergence.
- **5-Disk / Multi-Band Sampling Capacity Ratio (`check_order_capacity_and_sampling_volume.py`):** Comparing exterior vs. interior sampling capacity across height bands flips at the critical height `h* = 1 - 1/√2 ≈ 0.2929` (where `(1 - h)² = 1/2`, the exact 2D area-halving height!), ranging from `0.23×` near the base to `74×` near the apex.

### Scope of `FortyFive.lean` vs. Operational Reconstruction
[`FortyFive.lean`](../../lean/Mathlib/ObeliskMathlib/FortyFive.lean) proves weighted 2D slice-cone norm/dual-norm self-duality, equal arm lengths, and swap isometry in that metric; it does **not** prove medium-rate laws, 3D volume claims, angular behavior, or operational quantum state-space reconstruction (which in Müller–Ududec and Barnum–Hilgert requires reversible yes/no symmetries or strongly symmetric spectral state spaces).

## 3. Dual-Norm Gauge (`F4` from `obelisk_invariants_report.md`)

Define the cylindrical `ℓ_1` gauge norm `N(x, y, h) = √(x² + y²) + |h| = r + |h|` on `ℝ³`:
- `C` is the `h ≥ 0` half of the unit ball `{ N ≤ 1 }`;
- For every cell `P ∈ E`, `d(P) = N(P) - 1 = √2 · dist_Euc(P, C)`, and `{ d ≤ c } = (1 + c) C`;
- The derived unit-radius envelope `{ r ≤ 1, 0 ≤ h ≤ 1 }` is the `h ≥ 0` half of the unit ball of the **dual norm** `N*(x, y, h) = max(r, |h|)`.

## 4. `ℤ_2 × ℤ_2` Four-Channel Symmetry Decomposition (`FourChannels.lean`)

Two commuting involutions give the four projectors `P_{ε,η} = ¼(I + εU)(I + ηV)`. Those channels are orthogonal when both involutions are unitary for the inner product in use. For the meridional swap on cylindrical volume `r dr dD dθ`, that unitary is `(Uf)(r, D, θ) = √(D/r) f(D, r, θ)`, not the bare coordinate swap. The half-turn on current canon coordinates is proved in [`HalfTurn.lean`](../../lean/Mathlib/ObeliskMathlib/HalfTurn.lean). The projector algebra, the order rule, and the half-density isometry of square integrals are in [`FourChannels.lean`](../../lean/Mathlib/ObeliskMathlib/FourChannels.lean), [`GapSelection.lean`](../../lean/Mathlib/ObeliskMathlib/GapSelection.lean), and [`MirrorMeasure.lean`](../../lean/Mathlib/ObeliskMathlib/MirrorMeasure.lean). The same algebra is checked numerically in [`check_four_channel_symmetry.py`](../../engine/checks_2031/check_four_channel_symmetry.py). Which original statements that build preserves, and which it does not, is the table in [`symmetry-correspondence.md`](symmetry-correspondence.md). The verbatim files in `lean/Mathlib/StrandedV1/` still import the v1 stack, so they are not the build.
- Symmetric radial/vertical averages live in `(+, ⋅)`, while signed departure `d = a - b` and directed boundary flux live in `(-, ⋅)`.
- By [`canon/fields_and_state.md`](../../canon/fields_and_state.md) 1.4 (`[R-012]`), the `(++)` invariant sector is the symmetric substrate, and the three odd sectors `(+-), (-+), (--)` carry the asymmetry signals.

## 5. 1D Pure-Gauge No-Go & Perplexity's Lebesgue–Petz Feller Entrance Boundary

- **1D Pure-Gauge No-Go (`turn-master-1/THEORY_BREAKTHROUGHS/turn_010.md`):** Along a single 1D meridian without closed 2D/3D loops, any smooth positive weight `w(h)` can be absorbed by a local gauge reparameterization (`1D` connections have zero curvature); genuine non-eliminable geometry requires either **2D `(a, b)` cycle holonomy** or **3D `(r, θ, h)` volume Jacobian `J_3D = (1 - h)/r`**. (Under exponential scale `s = -log(1 - h)`, the base `1 - h` vs area-weighted `2(1 - h)` distributions correspond to `Exp(1)` vs `Exp(2)` in `s`, with exact KL divergence `log 2 - 1/2` nats.)
- **Lebesgue–Petz Feller Entrance Boundary (`geometric-dynamics-investigation.md` §4 & [`diffusion-metrics-and-boundaries.md`](diffusion-metrics-and-boundaries.md)):** In scale coordinate `s = -log(1 - h) ∈ [0, ∞)`, standard drift-diffusion toward the apex has `s = ∞` (`h = 1`) as a **Feller entrance/natural boundary** (inaccessible in finite time without an artificial reflecting wall). *Four honest limits:* (1) coordinate reparameterization alone does not choose the diffusion coefficient; (2) Feller inaccessibility depends on the assumed near-apex variance scaling and reversible measure (see [`diffusion-metrics-and-boundaries.md`](diffusion-metrics-and-boundaries.md) for Petz Bures/BKM vs. maximal vs. Poincaré vs. cylinder); (3) the Lebesgue reference measure in `s` differs from 3D Euclidean cone volume `r dr dθ dh`; (4) no physical clock is canonically stipulated (`[R-029]`).

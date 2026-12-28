---
title: Reciprocal Cast-Footprint Constraint Field Dynamics
status: candidate-model
layer: dynamics
sources:
  - canon/rulings.jsonl#R-025
  - canon/rulings.jsonl#R-026
  - canon/rulings.jsonl#R-030
  - engine/constraint_field/cone.py
  - engine/constraint_field/field.py
  - engine/constraint_field/verify.py
breaks_ceilings:
  - static-nonreciprocal-cone
  - unactivated-cell-writes
---

# Reciprocal Cast-Footprint Constraint Field Dynamics

Candidate dynamical realization of founder ruling `[R-025]` (*"each cell casting a unique area of emittance onto the cone boundary: that is the area of the interior that it should continuously have a feedback loop with"*), kept cleanly outside `canon/` per `[R-030]`. Verified by 61/61 numerical and algebraic checks in [`engine/constraint_field/verify.py`](../../engine/constraint_field/verify.py).

## 1. Cast footprints on `Γ` and interior modes

For each exterior cell `i` at `(a_i, b_i, θ_i)` with declared angular half-width `w_i`:
- Its **cast footprint** `F_i ⊂ Γ` is the tapered patch of the conical surface between heights `b_i` and `a_i` spanning `θ ∈ [θ_i - w_i, θ_i + w_i]`.
- Its **interior mode** `ψ_i` lives on the interior shell behind `F_i` (`r / (1 - h) ∈ [0.8, 1]`), normalized with apex-compensated amplitude `√(√2 / ((1 - h) c_g))` so every unit of boundary area carries unit norm.
- The **Gram / overlap matrix** `K_{ij} = ⟨ψ_i, ψ_j⟩ = Area(F_i ∩ F_j) / √(Area(F_i) Area(F_j))` is symmetric positive semidefinite and depends solely on shared footprint areas on `Γ`.
- The **write operator** `B` maps cell emissions `e` into the interior field `x = B e` (readout is the adjoint `r = B^⊤ x`, so `B^⊤ B = K`).

## 2. Persistent evidence-holding re-emission loop (Gaussian & binary laws)

Why a static write-once cone fails (`static-nonreciprocal-cone` ceiling): if a cell writes once upon receiving evidence and then goes silent, an observation `C = 0` leaves zero trace in the interior (`x = 0`), so when a later observation `A = 1` arrives, a disjoint cell `B` (sharing footprint with `C` but NOT with `A`) remains stuck at `0`.

In the **persistent constraint-field loop**, each cell `i` holding retained sufficient statistics `(s_i, τ_i)` (weighted observation sum `s_i` and precision `τ_i`; unactivated cells with `τ_i = 0` emit `0`, honoring `[R-026]`):
1. Reads its current interior return `r_i = (B^⊤ x)_i`;
2. Computes its mismatch emission `e_i = s_i - τ_i r_i` (Gaussian law) or `e_i = y_i - n_i σ(r_i)` (binary logistic law);
3. Writes continuously back into its own footprint: `dx/dτ = -λ x + B e` (event-relaxation parameter `τ`, NOT physical wall-clock time `[R-029]`).

### Key exact theorems (verified 61/61 in `engine/constraint_field/verify.py`)

1. **Gradient flow & Kalman equivalence:** The local loop is exact gradient descent on the convex posterior energy `E(x) = ½ λ ‖x‖² + ½ ∑_i (τ_i r_i² - 2 s_i r_i)`. Its unique fixed point is the exact sequential Gaussian/Kalman posterior mean `x* = (λ I + B T B^⊤)⁻¹ B s`, with covariance `Σ = (λ I + B T B^⊤)⁻¹` and reduced return recurrence over `K`.
2. **Disjoint negative transfer (the `B = -1/7` benchmark):**
   - Two side-by-side footprints `A, B` (disjoint: `K_{AB} = 0`) overlapped by a third spanning footprint `C` (`K_{AC} = K_{BC} = 1/√2`), prior precision `λ = 1`.
   - First `C = 0` arrives (precision `1`): interior mean stays `(0, 0)`, **but** posterior covariance becomes `[[3/4, -1/4], [-1/4, 3/4]]` (`1/2` bit of structural trace!).
   - Next `A = 1` arrives (precision `1`): `A` writes positive, `C`'s return rises and `C` emits *negative* to defend `C = 0`, driving disjoint `B` via `dx_B/dτ = -x_B + e_C / √2`.
   - Settled equilibrium: `(x_A, x_B) = (3/7, -1/7)` (vs `(1/2, 0)` under write-once), achieving an exact **`1/28` variance reduction** at `B` and correlation `Corr(A, B) = -n / (n + 2)` after `n` observations on `C`.
   - Any positive transfer gain to `B` strictly degrades prediction error.
3. **Binary law & exact Lambert-`W` / passivity properties:** Converges to the exact regularized logistic MAP (e.g., `1.178` vs posterior mean `1.238` for `5/5` successes), matching Newton/L-BFGS across starting states. Because the read operator `B^⊤` is the exact adjoint of the write operator `B`, the continuous loop is strictly passive (`dE/dτ = -‖ẋ‖² ≤ 0`), and a single-mode exponential/Poisson step admits an exact closed-form update via the Lambert `W` function (`W(τ e^s)`) without step-size instability.
4. **Geometric overlap identities (`umpire_boundary/geometry/PROOF.md`):** On the canonical cone, any closed cycle of separable `(a, b) × θ` footprints has balanced overlap cycle ratio `= 1` (detailed-balance symmetry of `K_{ij}`); tiling only active footprint edges compresses the `262,144`-pitch umpire grid by `113×` (`2,312` active tiles with `3.11 × 10⁻¹⁵` discrepancy), and any 2-cell meridian interval is uniquely certified by its four setpoint heights `(b_1, a_1, b_2, a_2)`.

## 3. Empirical Scope Boundary & Open Integration Gap

- **Why the real-valued Gaussian/logistic equilibrium tied flat kernels on MLB umpires (`constraint_field_umpire`, 2022/2023) and NOAA weather (`weather_geometry/reciprocal_loop`):** When the interior relaxes to a real-valued convex MAP equilibrium (`ẋ = 0`) between arrivals, it computes exact simultaneous ridge/GP conditioning on the static kernel `G = B^⊤ B` — hitting the `Linear-Gaussian Adaptive Ceiling` in [`theory/DEAD_ENDS.md`](../DEAD_ENDS.md).
- **How to break that ceiling:** Pair the footprint graph `B` with either (a) **non-Gaussian / state-dependent 3-way writes** (`λ > 0` in [`theory/dynamics/order3-contextuality-holonomy.md`](order3-contextuality-holonomy.md)), (b) **phase-preserving unitary evolution** `e^{-iτ\sqrt{G}}` ([`theory/dynamics/coherent-polar-bridge.md`](coherent-polar-bridge.md)), or (c) **ML-learned domain footprints** ([`engine/learned_map/`](../../engine/learned_map/README.md), `[R-027]`).

---
title: Setpoint Information Reading, 1-Bit Coherence Ledger & Conservation Law
status: lens
layer: lens
sources:
  - canon/geometry.md
  - canon/fields_and_state.md
  - canon/rulings.jsonl#R-022
  - engine/quantum/bridge.py
  - engine/checks_2031/check_setpoint_ledger.py
  - engine/checks_2031/check_small_mass_folds.py
breaks_ceilings: []
---

# Setpoint Information Reading, 1-Bit Coherence Ledger & Conservation Law

Formalizes founder ruling `[R-022]` (*"the vertical setpoint isn't decided yet by design ... it is designed to read the amount of information returned and what is lost based on the complexity of a certain setpoint"*), combining `obelisk-v2/2031/setpoint-ledger.md` (`check_setpoint_ledger.py`), `geometric-dynamics-investigation.md` §§13–15, and `engine/quantum/`.

## 1. Geometric setup: cell `P = (a, b, θ)` and its two setpoints

Every admissible cell `P = (r, θ, h) ∈ E` uniquely pairs two heights on `Γ₀` ([`canon/fields_and_state.md`](../../canon/fields_and_state.md) 3.2):
- **Radial setpoint** `P_r` at height `a = h` (radius `D = 1 - a`), reached by full phase damping (`1st-order` single-copy diagonal projection `ρ ↦ diag(ρ)`);
- **Vertical setpoint** `P_v` at height `b = 1 - r` (radius `r = 1 - b`), encoding total Bloch length `r = √(D² + 4|ρ_01|²)` — a nonlinear `2nd-order` purity invariant (`Tr(ρ²) = (1 + r²)/2`) that cannot be read by any single-copy linear observable, requiring a **2-copy SWAP test** `Tr(SWAP (ρ ⊗ ρ)) = Tr(ρ²)`.

## 2. Exact 1-Bit Setpoint Ledger (`Returned + Lost + Absent = 1 bit`)

For a qubit state at cell `(a, b, θ)` with radial bias `D = 1 - a` and Bloch radius `r = 1 - b` (`0 < D ≤ r ≤ 1`), define binary entropy `h_2(u) = -u log_2 u - (1-u) log_2(1-u)` and `f(u) = 1 - h_2((1 + u)/2)`. The 1-bit capacity of a pure qubit partitions into **three exact nonnegative ledger entries**:

1. **Returned information (at radial setpoint `P_r`):**
   `I_ret(P) = f(D) = 1 - h_2((1 + D)/2)` (information surviving full dephasing to `P_r`).
2. **Lost coherence information (between `P_v` and `P_r`, the relative entropy of coherence `C_rel`):**
   `I_lost(P) = C_rel(ρ) = S(ρ_diag) - S(ρ) = f(r) - f(D) = h_2((1 + D)/2) - h_2((1 + r)/2) ≥ 0`.
   - `I_lost = 0 ⇔ r = D ⇔ d = 0` (on `Γ₀`);
   - `I_lost → 1` bit as `r = 1, D → 0⁺` (`a → 1⁻, b = 0`);
   - **Helstrom minimum-error floor:** Distinguishing `ρ(r, D, θ)` from its phase-flipped partner `ρ(r, D, θ + π)` has trace distance `√(r² - D²) = √(d(r + D))` and minimum error `P_err = ½(1 - √(r² - D²))`.
3. **Absent (mixedness) entropy (outside `P_v`):**
   `I_abs(P) = S(ρ) = 1 - f(r) = h_2((1 + r)/2) ≥ 0` (`I_abs = 0 ⇔ r = 1 ⇔ b = 0`, the outer rim).

**Exact 1-bit conservation identity (verified in `check_setpoint_ledger.py` & `engine/quantum/`):**

`I_ret(P) + I_lost(P) + I_abs(P) = f(D) + (f(r) - f(D)) + (1 - f(r)) = 1 bit`.

## 3. Two-Cell Entanglement Conservation Law under `ZZ` / `CZ`

When two cells `1, 2` interact via a diagonal entangling gate `U(γ) = exp(-i γ Z ⊗ Z / 2)` (including `CZ` at `γ = π/2`):
- Each cell's radial setpoint `D_i = z_i` is **strictly invariant** (`[U(γ), Z_i] = 0`);
- Each cell's transverse coherence `r_{i,⊥}² = r_i² - D_i²` trades off against two-cell entanglement while keeping the joint entropy fixed, yielding the exact conservation law (verified in `engine/hilbert_viewer/quantum-state.test.mjs` and `check_setpoint_ledger.py`):
  `C_rel(ρ_1) + C_rel(ρ_2) + I(1 : 2)_diag_after_local_basis = const` (telescoping quantum loss identity across domain-preserving channels).

## 4. Scale-Coordinate Triple Identity `s(h) = -log(1 - h)`

By [`canon/geometry.md`](../../canon/geometry.md) 4.1, `s(h) = -log(1 - h) = -log D(h)` and `Δs(P) = s(a) - s(b) = -log((1 - h)/r) = -log(J_3D)`. This single coordinate satisfies three exact identities:
1. **Apex-contraction invariant & 3D log-Jacobian:** `Δs(T_c(P)) = Δs(P)` and `J_3D = e^{-Δs}`.
2. **BSC / Depolarizing semigroup rate:** Concatenating binary symmetric channels with crossover `ε(ℓ) = (1 - e^{-\ell})/2` multiplies biases `D = 1 - 2ε = e^{-\ell}`, so additive path length `ℓ` is literally `s = -log D` (and `Δs = s(a) - s(b)` is the depolarizing step from `P_v` to `P_r`).
3. **Bernoulli / Noisy-OR free energy & Fisher length `π`:** Under exponential tilting, `s = -log(1 - h)` is the cumulative hazard / noisy-OR log-survival potential, with Feller entrance boundary at `s → ∞` (`h → 1⁻`) and Fisher-Rao geodesic arc length `π` along a meridian semicircle.

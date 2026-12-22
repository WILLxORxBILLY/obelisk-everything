---
title: State-Derived Cell Activation (R-037) & Geometric Departure / Mirror Asymmetry
status: candidate-model
layer: measurement
sources:
  - canon/measurement.md
  - canon/geometry.md
  - canon/rulings.jsonl#R-002
  - canon/rulings.jsonl#R-008
  - canon/rulings.jsonl#R-012
  - canon/rulings.jsonl#R-013
  - canon/rulings.jsonl#R-026
  - canon/rulings.jsonl#R-037
  - canon/rulings.jsonl#R-042
  - engine/coherent_bridge/roughness.py
breaks_ceilings:
  - unactivated-cell-writes
---

# State-Derived Cell Activation (`[R-037]`) & Geometric Departure / Mirror Asymmetry

Distills the `l2-l3-roles` (`5ffcc9e9`) synthesis showing how per-cell activation and geometric cell departure plug mechanically into the coherent bridge and the reciprocal observer. **`[R-042]` supersedes `[R-008]` as `L3`'s canonical role** (loss of active coherent organization; form open). Geometric departure `d = a - b` stays in [`canon/geometry.md`](../../canon/geometry.md) §3.6; the historical "if that departure is zero there is no state" sentence is superseded, not deleted. **Proof status:** Hand-proved (the gate's proof is in [`learned-hamiltonian-and-roughness.md`](../dynamics/learned-hamiltonian-and-roughness.md) §3) and checked numerically in [`engine/coherent_bridge/test_roughness.py`](../../engine/coherent_bridge/test_roughness.py); not Lean-checked; open research candidate, not canon.

## 1. Geometric Departure `d = a - b` Is Mirror Asymmetry Under `Φ`

- **Zero departure = zero footprint (geometry; historical `[R-008]`):** A cell's footprint spans `[D_a, D_b]` with slope length `√2 d` and area `√2 w d (D_a + D_b)/2`. At `d = 0`, its footprint vanishes (already enforced in [`engine/constraint_field/cone.py`](../../engine/constraint_field/cone.py)). For the native profiles of `[R-034]`, the coalescence is worked out in [`native-cell-profiles.md`](../dynamics/native-cell-profiles.md) N3: support shrinks to `P`, the unnormalized norm goes to 0 like `d`, the normalized stiffness grows like `12/d²`, and a `d = 0` cell has a zero column outside `supp(G)`.
- **Unified across 3 rulings:** Under the meridional swap `Φ : (a, b) ↦ (b, a)`, `d = a - b` flips sign (`d ↦ -d`) and `Γ` (`d = 0`) is the exact fixed locus. Thus geometric departure, `R-013` ("symmetry of dynamics"), and `R-012` ("asymmetries are signals") name the **same** mirror-asymmetry quantity at the single-cell level.
- **Gradient-energy threshold:** Any cell mode vanishing at both setpoints `[b, a]` has minimum meridional gradient energy `≥ π² / (2 d²)` (`~0.3%` exact for narrow footprints). Under a finite energy budget, cells too close to `Γ` (`d → 0`) cannot support a state. (Native profiles peak at the setpoints instead of vanishing there, `[R-034]`; their analogue is the `12/d²` growth above, with the same conclusion.)

## 2. Cell Activation Is Read From the State (`[R-037]`)

Canon `L2` is now `Q_used / Q_capacity`, a fraction of the system's fixed excitation capacity with both forms open (canon 3.3, `[R-041]`). The per-cell amounts below are activation in the `[R-037]` / `[R-026]` sense (which cells are active and may write). They are not `L2` itself.

**Founder ruling `[R-037]`:** which cells are activated, and when, is decided by the quantum path, not supplied by the caller.

- **Activation:** `I_i(τ) = Tr(R(τ) E_i) = η p_i`, with `E_i` the Parseval cell effects. The bridge moves amplitude between overlapping cells, so activation changes with the dynamics.
- **Which cell fires at a reading:** an instrument outcome. The cell-resolved Lüders instrument `{E_i^{1/2}}` fires cell `i` with probability `p_i = Tr(ρ E_i)` (Born rule). An observation with likelihoods `q(y | i)` is the effect `F_y = Σ_i q_i E_i`; the posterior activation is read from the conditioned state.
- **`R-026`:** a cell with `I_i = 0` contributes nothing to `x = Q a`, so it does no work on the interior. In the reciprocal observer, readings at cells with `p_i ≤` tolerance are returned as silent and write nothing.
- **Data's role:** the domain map (`[R-027]`) says which cell a reading is read through and what was observed. It does not switch cells on.
- **Engine:** `ObeliskSystem.activation()`, `.fire_cell()`, `.observe()`; there is no `alpha` argument.

## 2a. Superseded: `L2` as an External Coupling Gate (`B_α = B diag(α)`)

The gate below is still correct mathematics, but `[R-037]` retired it as the way activation enters: it needed `α` from outside the model. Kept for the record.

Place per-cell activation `α_i ∈ [0, 1]` directly on the coupling operator:

`B_α = B diag(α)`.

1. **Automatic `R-026` silence:** Any unactivated cell (`α_i = 0`) drops into `ker(B_α) ⊆ ker(R_α)`. Both its free bridge evolution and its reciprocal observer writeback vanish identically (`0` work on the interior). Gate must sit on `B` (not just the observer mask), because free evolution `e^{-iτK}` moves amplitude between cells and interior between readings.
2. **Mechanical reason for `(L2, L3)` primacy (`canon/measurement.md` 3.5):** A cell writes nothing when `α_i = 0` (has a footprint, unactivated) OR when `d_i = 0` (activated, zero footprint on `Γ`). The pair `(L2, L3)` separates these two distinct silent regimes that any single scalar product collapses.
3. **Relaxing `L2_ext` (historical):** Under `L1 = 0`, all `α_i = 0`; under `L1 = 1` (`A` operative), `α_i = 0` is still permitted (nobody engaged yet). Superseded by canon 3.1 and 3.3 (`[R-040]`, `[R-041]`): with `L1 = 0` there is no state and `L2` is undefined; with `L1 = 1`, `L2 = 0` is a state at rest.

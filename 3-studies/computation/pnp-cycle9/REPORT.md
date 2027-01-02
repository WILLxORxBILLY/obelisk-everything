# P vs NP Cycle 9 — Nonlinear Polynomial-Ideal / Execution-Fibre Quotienting & the `3/4`-Zero-Locus Amplification Law

**Workspace**: `/Users/will/Developer/obelisk-v6-wt/pnp-cycle9/`  
**Toolchain**: Lean `4.36.0` (`-j1 -DwarningAsError=true`, `set_option autoImplicit false`, zero `lake build`)  
**Isolation**: All prior cycles (`pnp-cycle3..8`), `obelisk-v7`, `obelisk-core`, and `obelisk-local` untouched.

## 1. Verification Status
- **[NonlinearIdealFibreQuotient.lean](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle9/NonlinearIdealFibreQuotient.lean)** (`7/7` headline theorems): **PASS** (`exit_code: 0`, `0` warnings, `0` `sorryAx`, `0` `native_decide`, `0` custom axioms).
- **Receipt**: [NonlinearIdealFibreQuotient.lean.out](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle9/NonlinearIdealFibreQuotient.lean.out) — all `7/7` theorems depend strictly on `[propext, Classical.choice, Quot.sound]`.
- **Exact Python Probes**:
  - [probe_cycle9_ideal_quotient.py](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle9/probe_cycle9_ideal_quotient.py) → [cycle9_ideal_quotient_probe.json](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle9/cycle9_ideal_quotient_probe.json) (`0.15s`).
  - [sweep_f256_fibre_bound.py](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle9/sweep_f256_fibre_bound.py) → [cycle9_f256_fibre_bound.json](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle9/cycle9_f256_fibre_bound.json).

## 2. Kernel-Verified Theorems (`ObeliskPvsNP.Cycle9.*`)
1. `gate_zero_locus_card_three_quarters` — For any two surjective linear forms `ℓ, r : (Fin n → ZMod 2) →ₗ[ZMod 2] ZMod 2`: `4 * |{ℓr = 1}| = 2^n` and `4 * |{ℓr = 0}| = 3 * 2^n`.
2. `gate_zero_locus_gt_hyperplane` — For `n ≥ 2`, `2^(n - 1) < |{ℓr = 0}|` (strict `3/4 > 1/2` advantage over any single linear hyperplane).
3. `max_nonlinear_fibre_size` — For any `p` Boolean prefix gates `pref`, `∃ β, 2^n ≤ 2^p * |execFibre pref β|`.
4. `fibre_indicator_eq_one_iff` — `Φ_β(x) = ∏ i, (1 + pref i x + β i) = 1 ↔ x ∈ execFibre pref β`.
5. `fibre_indicator_annihilates_deviation` — `(pref i x + β i) * Φ_β(x) = 0` identically for all `i : Fin p`.
6. `obelisk_nonlinear_fibre_quotient_dim_bound` — For any circuit with `p` prefix gates and `r` suffix gates (`s = p + r`), every execution fibre `F_β` obeys `nlRankOn F_β G ≤ r` and **`p + nlRankOn F_β G ≤ p + r`**.
7. `cycle9_three_quarters_amplification_vs_linear` — Formalizes the `(3/2)^p` cardinality amplification of `4^p * s_nl ≥ 3^p * 2^n` over `2^p * s_lin = 2^n` (`2^p * s_nl ≥ 3^p * s_lin`).

## 3. Exact `WiedemannTower 3` (`𝔽_256`, `n = 8`) Fibre-Quotient Sweep (`cycle9_f256_fibre_bound.json`)
Over `25` random sequences of independent linear-input AND gates `g_p = (ℓ_p · x)(r_p · x)` zeroed on `V(I_p)`:
- At **`p = 8`**: Cycle 8's linear hyperplane restriction has `2^8 / 2^8 = 1` point remaining (`0` nonlinear outputs). Cycle 9's nonlinear zero locus `V(I_8)` keeps **`26.3` avg points** (`min 17`, **`26×` amplification**) and **`7..8` of `8` independent nonlinear outputs** for both `x^{-1}` and `x^3`.
- For all **`p = 1..7`**: **100% (`25/25`)** of trials retain **`8/8`** nonlinear outputs (`p + nlRank = 15` unconditionally across all 25 trials at `p = 7`), beating Cycle 8's `cube` bound (`10`) at `p = 3` and `inv` bound (`13`) at `p = 6`.
- **Peak `p + nlRank`**: reaches **`18`** (`inv`, at `p = 10..11`) and **`19`** (`cube`, at `p = 11`).

## 4. Honest Dead-Route C8 Ceiling (`Ω(n)` vs `ω(n)`)
- Replacing linear hyperplane restriction (`1/2` per gate, `p ≤ n`) with nonlinear AND-gate zero-locus quotienting (`3/4` per gate) raises the cardinality survival ceiling from `1.000 n` to **`n / log₂(4/3) ≈ 2.409 n`**, giving a peak heuristic linear bound of `≈ 3.409 n - O(log n)` (beating Cycle 8's `2n - 3` and `3n/2 - 2`), **while still decaying exponentially in `p`**.
- **Dead-Route C8 logged**: cardinality-only zero-locus quotienting cannot push `Ω(n) → ω(n)`. Breaking superlinear `PanelCost.J 1` requires a global invariant that does *not* decay by a constant factor per single gate.

# P vs NP Cycle 10 — Global Non-Decaying `2`-Adic Walsh-Hadamard Lower Bounds & Sound Worst-Case Mask Audit

**Workspace**: `/Users/will/Developer/obelisk-v6-wt/pnp-cycle10/`  
**Toolchain**: Lean `4.36.0` (`-j1 -DwarningAsError=true`, `set_option autoImplicit false`, zero `lake build`)  
**Isolation**: All prior cycles (`pnp-cycle3..9`), `obelisk-v7`, `obelisk-core`, and `obelisk-local` untouched.

## 1. Verification Status
- **[GlobalWalshTwoAdic.lean](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle10/GlobalWalshTwoAdic.lean)** (`4/4` headline theorems): **PASS** (`exit_code: 0`, `0` warnings, `0` `sorryAx`, `0` `native_decide`, `0` custom axioms).
- **Receipt**: [GlobalWalshTwoAdic.lean.out](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle10/GlobalWalshTwoAdic.lean.out) — all `4/4` theorems depend strictly on `[propext, Classical.choice, Quot.sound]`.
- **Sound Global `2`-Adic Walsh Audit**: [probe_cycle10_global_walsh.py](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle10/probe_cycle10_global_walsh.py) → [cycle10_global_walsh.json](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle10/cycle10_global_walsh.json) (`0.12s`).

## 2. Kernel-Verified Theorems (`ObeliskPvsNP.Cycle10.*`)
1. `walsh_affine_dvd` — For any affine `f(x) = c + dot a x` on `Fin n → ZMod 2` and any frequency `t`, `(2 : ℤ) ^ n ∣ walshSum f t`.
2. `xorAndDag_walsh_two_adic_dvd` — For any `DagBound n s f` (`s` AND gates, unlimited free XORs, arbitrary nonlinear reuse) and every frequency `t`, `(2 : ℤ) ^ (n - s) ∣ walshSum f t`.
3. `xorAndDag_walsh_lb` — If `∃ t, ¬ ((2 : ℤ) ^ (v + 1) ∣ walshSum f t)`, then `n - v ≤ s`.
4. `walsh_tail_elimination_multi_output_lb` — For any `m`-output `s`-AND circuit (`1 ≤ m`, `v < n`) where every nonzero output mask `λ ≠ 0` has some frequency `t_λ` with `¬ ((2 : ℤ) ^ (v + 1) ∣ walshSum (maskDot λ G) t_λ)`, we have **`(n - v) + (m - 1) ≤ s`**.

## 3. Sound Worst-Case Per-Mask Audit (`cycle10_global_walsh.json`)
Uses the exact sound quantifier `v_2_worst = max_{λ ≠ 0} min_t v_2(W_{⟨λ, G⟩}(t))` (not `min_λ`):

| Map | `n` | `per_lam_min_v2` | `worst_v2` | Sound `s_single ≥` | Sound `s_tail ≥` |
| :--- | --: | :--- | --: | --: | --: |
| `wiedemannInv_k1_n2` (`𝔽_4`) | 2 | `{2: 3}` | 2 | 0 | 0 |
| `wiedemannCube_k1_n2` (`𝔽_4`) | 2 | `{1: 2, 2: 1}` | 2 | 0 | 0 |
| **`wiedemannInv_k2_n4` (`𝔽_16`)** | 4 | `{2: 15}` | 2 | **2** | **5** (tight!) |
| **`wiedemannCube_k2_n4` (`𝔽_16`)** | 4 | `{2: 10, 3: 5}` | 3 | **1** | **4** (`3n/2 - 2`) |
| **`wiedemannInv_k3_n8` (`𝔽_256`)** | 8 | `{2: 255}` | 2 | **6** | **13** (`2n - 3`) |
| **`wiedemannCube_k3_n8` (`𝔽_256`)** | 8 | `{4: 170, 5: 85}` | 5 | **3** | **10** (`3n/2 - 2`) |

**Key structural findings:**
- Independently reproduces Cycle 8's **`2n - 3`** (`wiedemannInvVec`: `5` on `𝔽_16`, `13` on `𝔽_256`) and **`3n/2 - 2`** (`wiedemannCubeVec`: `4` on `𝔽_16`, `10` on `𝔽_256`) with **zero hyperplane restriction** — purely from global `2`-adic Walsh divisibility + output-tail elimination!
- Alternating rank of `B_λ(H, W) = ⟨λ, H W (H + W)⟩` for `wiedemannCubeVec` is exactly `n` on the `2/3` non-cube masks and `n - 2` on the `1/3` cube masks (`{4: 10, 2: 5}` at `k = 2`, `{8: 170, 6: 85}` at `k = 3`).
- `𝔽_256` contains `340` 2D `𝔽_2`-subspaces inside its `85` nonzero cubes, blocking any 2D-subspace escape to `3n/2 - 1`.

## 4. Honest Boundary
- Global `2`-adic Walsh divisibility `2^{n - s} ∣ W_f(t)` is **completely non-decaying** in the restriction sense, yet for any single-output function it caps unconditionally at **`s ≤ n`** (since `2^{n - s} ≤ 1` for `s ≥ n`), and adding `m - 1` linear tail cancellations caps at **`2n - 1`** for `n`-output maps.
- Crossing **`Ω(n) → ω(n)`** (`PanelCost.J 1` superpolynomial) remains strictly open.

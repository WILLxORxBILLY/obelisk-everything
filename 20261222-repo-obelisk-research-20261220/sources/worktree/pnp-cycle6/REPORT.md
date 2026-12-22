# P vs NP Cycle-6 Report: `V8` Multi-Test Shared-Lift Subspace, Isotropic-Codimension Lower Bound, Pair-XOR Rank Strengthening, and Dead-Route C3 Lift-Width Separation

**Workspace Folder:** `/Users/will/Developer/obelisk-v6-wt/pnp-cycle6/`

## Verification Status
- **[SharedLiftDimensionAndReuse.lean](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle6/SharedLiftDimensionAndReuse.lean)** (`8` headline theorems audited): **PASS** under single-core Lean `4.36.0` (`-j1 -DwarningAsError=true`, exit code `0`, `0` warnings, `0` `sorryAx`, `0` `native_decide`, `0` custom axioms).
- **Receipt:** [SharedLiftDimensionAndReuse.lean.out](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle6/SharedLiftDimensionAndReuse.lean.out) — all `8/8` theorems depend strictly on `[propext, Classical.choice, Quot.sound]`.
- **Exact Python Polarization & Capacity Audits:**
  - [probe_cycle6_shared_lift_dim.py](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle6/probe_cycle6_shared_lift_dim.py) → [cycle6_shared_lift_dim.json](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle6/cycle6_shared_lift_dim.json) (`0.02s`).
  - [audit_h_m3_shared_lift.py](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle6/audit_h_m3_shared_lift.py) → [cycle6_h_m3_shared_lift.json](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle6/cycle6_h_m3_shared_lift.json) (`6.92s`).

## 1. Kernel-Verified Theorems (`ObeliskPvsNP.Cycle6.*`)
1. `v8_shared_lift_ker_isotropic` — Every `D = B * Xᵀ + X * Bᵀ + X * N * Xᵀ` over `V8.Bit` vanishes identically on `ker(Xᵀ) × ker(Xᵀ)`.
2. `v8_multi_test_common_ker_isotropic` — Across any family `{(D_t, B_t, N_t)}` sharing a single lift `X`, every subset XOR-sum `∑ t ∈ S, D_t` vanishes identically on `ker(Xᵀ) × ker(Xᵀ)`.
3. `v8_shared_lift_rank_le_two_rank_X` — `D.rank ≤ 2 * X.rank` (independent of `B` and `N`).
4. `v8_multi_test_xor_rank_le_two_rank_X` — `(∑ t ∈ S, D_t).rank ≤ 2 * X.rank` for every subset `S` of tests sharing `X`.
5. `v8_shared_lift_iso_codim_le_rank_X` — `codim ≤ X.rank` for every lower bound `codim` on the codimension of any simultaneously isotropic subspace `W` (via `W = ker(Xᵀ)` and rank-nullity).
6. `mem_sharedLiftSubmodule_props` — Exact `ZMod 2`-submodule `sharedLiftSubmodule X` characterization.
7. `dead_route_C3_bcast_shared_lift_width_one` — Dead-Route C3's `[0, J_k; J_k, 0]` (`bcastPolarMat k`) lies in `sharedLiftSubmodule X` with `X.rank ≤ 1` (`N = 0`).
8. `cycle6_shared_lift_obstruction_synthesis` — Joins `dead_route_C3_bcast_shared_lift_width_one` with Cycle 5's `subsetIncidence_anchor_symplectic_rank_2D`, proving `D ≤ B.rank ∧ D ≤ X.rank` simultaneously on `polAnchorMat D`.

## 2. Exact `H_{M-3}` Multi-Test Polarization Audit (`cycle6_h_m3_shared_lift.json`)

| Tensor | $M$ | Slice Ranks (min / avg / max) | Pair-XOR Ranks (min / max) | Span Dim in $\mathrm{Alt}_M$ | $\min \mathrm{rank}(X)$ |
| :--- | --: | :--- | :--- | --: | --: |
| **`S4_exact_H29`** | `32` | **`28 / 28.00 / 28`** | **`12 / 22`** | `31 / 32` | `14` |
| `L123_mask29_H29` | `32` | `6 / 14.56 / 24` | `2 / 28` | `32 / 32` | `12` |
| `F_P_symplectic_rival_M32` | `32` | `2 / 10.00 / 18` | `2 / 22` | `31 / 32` | `9` |
| **`Delta_S4_xor_FP_M32`** | `32` | **`24 / 27.38 / 30`** | **`14 / 30`** | **`32 / 32`** | `15` |
| **`S5_exact_H77`** | `80` | **`68 / 68.00 / 68`** | **`46 / 68`** | `79 / 80` | `34` |
| `F_P_symplectic_rival_M80` | `80` | `2 / 22.00 / 42` | `2 / 22` | `79 / 80` | `21` |
| **`Delta_S5_xor_FP_M80`** | `80` | **`64 / 69.65 / 74`** | **`44 / 76`** | **`80 / 80`** | **`38`** (`76 > 74`!) |

On `Delta_S5_xor_FP_M80` (`S_5 ⊕ F_P`), the pair-XOR rank `76` strictly exceeds the maximum individual slice rank `74`, sharpening the `V8` shared-lift lower bound via `v8_multi_test_xor_rank_le_two_rank_X` from `37` to **`38`**.

## 3. Honest Boundary (Still Open)
- A single shared-lift layer `X : Matrix m n V8.Bit` satisfies `rank(X) ≤ m` and `dim sharedLiftSubmodule X ≤ r(m - r) + C(r, 2) ≤ C(m, 2)`. Therefore, `V8` shared-lift polarization bounds alone sharpen the **constant** toward `M / 2` (and cleanly kill Dead-Route C3 at `rank(X) = 1`), but cannot exceed `O(M)` on a single layer.
- `ClassP ≠ ClassNP` remains **strictly conditional** on pushing `PanelCost.J 1` from `Ω(M)` to `ω(poly(M))`.

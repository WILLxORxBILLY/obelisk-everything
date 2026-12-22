# P vs NP Cycle 12 — Orbit `9222` Nonzero-Kernel Walsh Slack Re-Audit (`≤ 452`) & `HC_4` `Dag 12 9` `d = 0` (`a₁ = 9`) Mod-16 Reduction

**Workspace**: `/Users/will/Developer/obelisk-v6-wt/pnp-cycle12/`  
**Isolation**: All prior cycles (`pnp-cycle3..11`), `completeness-pnp-cycle2/`, `obelisk-v7`, `obelisk-core`, and `obelisk-local` strictly read-only.

## 1. Orbit `9222` Nonzero-Correction-Kernel Walsh Slack Re-Audit
Script: [audit_orbit9222_slack.py](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle12/audit_orbit9222_slack.py) → [cycle12_orbit9222_slack_audit.json](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle12/cycle12_orbit9222_slack_audit.json) (`1.19s`, **zero** charts capped):

| Slack (`weight` units) | Max Budget Covered | Completions Checked | Mod-16 Walsh Survivors | Full Survivors | Charts Capped |
| :--- | --: | --: | --: | --: | --: |
| `0` (`k = 0`) | `448` | `18,116` | **`0`** | **`0`** | `0` |
| `2` (`k = 1`) | `450` | `23,324` | **`0`** | **`0`** | `0` |
| `4` (`k = 2`) | `452` | `154,268` | **`0`** | **`0`** | `0` |

- Across `slack ∈ {0, 2, 4}` (covering **`60/64`** charts' entire parity-adjusted budgets including the `16` charts at `450` and `12` charts at `452`), **`195,708 / 195,708`** completions fail mod-16 Walsh divisibility (`0` survivors).
- Baseline check at `min_parity_budget = 454` ([cycle12_hc4_d0_and_orbit9222.json](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle12/cycle12_hc4_d0_and_orbit9222.json)): `0/8` baseline parity vectors pass even **mod-4** Walsh divisibility.

## 2. `HC_4` `Dag 12 9` `d = 0` (`dimA = 0`) Structural Audit
Script: [check_d0_hc4_and_slack6.py](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle12/check_d0_hc4_and_slack6.py) → [cycle12_hc4_d0_and_orbit9222.json](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle12/cycle12_hc4_d0_and_orbit9222.json) (`0.02s`):

- Confirmed `HC_4` `H_target`: `66×66` fourth-difference `𝔽_2`-rank = **`30`**, detecting **`63/63`** nonzero vectors of the `6D` polar radical of `delta_target` (`rk_delta = 6`).
- Verified Witness 0 and Witness 1 baseline: `matches8 = 4096`, `matches16 = 2460`, `rank(four H_w) = 0`.
- Exact maximum active pairs `{i, j}` with `c_i + c_j = v_0` for `d = 0, dimA = 0`:
  - `a₁ = 1`: `≤ 16` pairs
  - `a₁ = 3`: `≤ 18` pairs
  - `a₁ = 5`: `≤ 20` pairs
  - `a₁ = 7`: `≤ 14` pairs
  - **`a₁ = 9`**: **`0` active pairs** (`84` active triples), forcing `L₀ = L₂ = 0` and exact mod-8 reduction `sg(phase) + 4·val(high) ≡ (9 - 2∑_{i=0}^8 q_i) + 4·L₃ (mod 8)` where `deg(L₃ mod 2) ≤ 2` and `high(t)` must be matched modulo degree `≤ 2` solely by `∑_{i<j} q_i(t) q_j(t)`.

## 3. Honest Status
- **Orbit `9222`**: `0` survivors across all `195,708` completions tested up to `slack = 4` (`budget ≤ 452`); `8` charts remain above `452` (`4` at `454`, `4` at `460`, with `0/8` baseline vectors passing mod-4 at `454`).
- **`HC_4` `Dag 12 9`**: `a₁ = 9` collapses to `L₀ = L₂ = 0` with pure quadratic-pair degree-4 term `∑_{i<j} q_i q_j`; full elimination of all `14` `d = 0` profiles (plus non-uniform `d = 1`, general `d = 2`) remains open.

# P vs NP Cycle 13 — Exact Orbit `9222` Nonzero-Kernel Walsh Slack Audit (`slack = 6..12`, budgets `454..460`)

**Workspace**: `/Users/will/Developer/obelisk-v6-wt/pnp-cycle13/`  
**Read-Only Input**: `/Users/will/Developer/obelisk-v6-wt/completeness-pnp-cycle2/p3a-orbit9222/orbit9222_certs.json` (64 charts; all prior cycles `pnp-cycle3..12` and `obelisk-v7` untouched).  
**Script & Data**: [audit_orbit9222_slack6to12.py](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle13/audit_orbit9222_slack6to12.py) → [cycle13_orbit9222_slack6to12.json](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle13/cycle13_orbit9222_slack6to12.json) (`10.87s`, **zero caps**, 100% exact).

## 1. Exact Meet-in-the-Middle Method

For each parity-adjusted baseline $w_{\text{base}}[1..31]$ with $\sum_{s=1}^{31} w_{\text{base}}[s] = 448 + 2k$ ($k \in \{3, 4, 5, 6\}$, slack weight $2k \in \{6, 8, 10, 12\}$), a drop multiset $d[1..31] \ge 0$ with $\sum d[s] = k$ gives $w[s] = w_{\text{base}}[s] - 2 d[s]$ passing mod-16 Walsh divisibility iff for every $c \in \{1, \dots, 31\}$:
$$\sum_{s=1}^{31} (-1)^{s \cdot c} d[s] \;\equiv\; W_{\text{base}}(c) / 2 \pmod{8}.$$
Packing all 31 3-bit lanes modulo 8 into a 93-bit integer, we precomputed exact multiset tables for sizes $r \in \{0, 1, 2, 3\}$ (`1`, `31`, `496`, `5,456` unique mod-8 keys, built in `0.05s`) and ran exact meet-in-the-middle ($k = (k - 3) + 3$) across **all** `(chart, t)` pairs with `base_sum ∈ {454, 456, 458, 460}`. Every mod-16 match was checked for capacity ($2 d[s] \le w_{\text{base}}[s]$) and Walsh sign nonpositivity ($W(c) \le 0$).

## 2. Exact Results (All 64 Charts, `slack = 6..12`)

| Slack Weight (`2k`) | Drop Units (`k`) | Budget (`448 + 2k`) | `(chart, t)` Pairs Checked | Unrestricted Mod-16 & `≤ 0` | Killed by `w_s ≥ d_s` | Final Survivors |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `6` | `3` | `454` | `308` | **`0`** | — | **`0`** |
| `8` | `4` | `456` | `296` | **`0`** | — | **`0`** |
| `10` | `5` | `458` | `268` | `44` | **`44 / 44`** | **`0`** |
| `12` | `6` | `460` | `208` | `180` | **`180 / 180`** | **`0`** |

Combined with Cycle 12 (`slack = 0, 2, 4` across `195,708` completions), **zero** completions survive anywhere across `slack ∈ {0, 2, 4, 6, 8, 10, 12}` (`budget ≤ 460`).

## 3. Exact Rank-Violation Breakdown for `slack = 10` (`44`) and `slack = 12` (`180`)

Comparing every surviving drop multiset $w_{\text{new}}[s] = w_{\text{base}}[s] - 2 d[s]$ against the chart's stored bounds (`w_min_5bit`, `start_w = d_s + [¬cubic_on_ker_zero]`, and the hard symplectic rank floor `d_s = rank(M_s)/2`):

| Metric | `budget = 458` (`slack = 10`, `44` survivors) | `budget = 460` (`slack = 12`, `180` survivors) |
| :--- | :--- | :--- |
| Zero-delta survivors ($w_{\text{new}}[s] \ge w_{\min}[s]\ \forall s$) | **`0 / 44`** | **`0 / 180`** |
| $\sum_s \max(0, w_{\min}[s] - w_{\text{new}}[s])$ | `[(6, 8), (7, 8), (8, 20), (9, 8)]` | `[(7, 8), (8, 48), (9, 60), (10, 48), (11, 12), (12, 4)]` |
| $\max_s (w_{\min}[s] - w_{\text{new}}[s])$ | `[(2, 16), (3, 8), (4, 12), (6, 8)]` | `[(2, 60), (3, 72), (4, 32), (6, 16)]` |
| Violates cubic-isotropy floor `w_s ≥ start_w` | **`44 / 44`** | **`180 / 180`** |
| Violates hard symplectic floor `w_s ≥ d_s` | **`44 / 44`** | **`180 / 180`** |
| $\max_s (d_s - w_{\text{new}}[s])$ | `[(1, 8), (2, 16), (3, 16), (6, 4)]` | `[(1, 56), (2, 76), (3, 40), (6, 8)]` |

## 4. Exact Fate of the 8 Hard Charts (`min_base_sum ≥ 454`)

| Chart Set | `min_base_sum` | `min_drop_k` | `slack = 6` (`454`) | `slack = 8` (`456`) | `slack = 10` (`458`) | `slack = 12` (`460`) | Status |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | :--- |
| `{2, 7, 10, 15}` (4 charts) | `460` | `6` | — | — | `0` | **`0`** | **Killed** (`0` mod-16 survivors) |
| `{17, 21, 26, 31}` (4 charts) | `454` | `3` | **`0`** | **`0`** | `1` each → **`0`** (`w_s < d_s`) | `7` each → **`0`** (`w_s < d_s`) | **Killed through `slack = 12` (`460`)** |

## 5. Honest Scope

- **Sealed through `slack = 12` (`budget ≤ 460`)**: All **64/64** charts of Orbit `9222` now have `0` completions satisfying mod-16 Walsh divisibility, nonpositivity, and the symplectic rank floor `w_s ≥ d_s = rank(M_s)/2`.
- **Remaining caveat**: Because `d_s = rank(M_s)/2` is derived from the formal-chart bilinear matrix `M_s`, a nonzero correction kernel that lowers `rank(M_s)` itself by at least `2 * max(d_s - w_new) ≥ 2` (and up to `12` on some charts) on the violated direction is the only remaining logical loophole at `budget ∈ {458, 460}`.

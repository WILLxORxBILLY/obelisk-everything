---
title: Boundary Response, Finite Empty-Window Recovery, and Missing-Observation Ceilings
status: conditional-result
layer: acquisition
sources:
  - canon/geometry.md
  - canon/measurement.md
  - engine/canon_geom/tests/test_source_map_claims_7_12_A2_A7.py
  - engine/canon_geom/tests/test_source_map_claims_43_51.py
  - theory/acquisition/complement-and-seams.md
  - theory/acquisition/shannon-seams-and-maxent-hierarchy.md
  - reports/20261124-cursor-sessions-closeout.md
  - turn-master-1/history/CODEX_SHARES/discover/record/files/research/independent-discovery-2026-11-14/DISCOVERY.md (read-only archive)
  - turn-master-1/history/CODEX_SHARES/discover/record/files/research/independent-discovery-2026-11-14/finite-acquisition/FINITE-RECOVERY.md (read-only archive)
  - turn-master-1/history/CODEX_SHARES/investigate/record/files/outputs/missing_observation_theorem.md (read-only archive)
breaks_ceilings: []
---

# Boundary response, finite empty-window recovery, and missing-observation ceilings

**Plain words.** Passive boundary totals and fresh single-height angular cuts hide paired and higher-order structure. In the two-arm cast model, applying controllable pre-aggregation gains or programmable empty-window attenuation masks recovers the hidden pair-association matrix with explicit finite-sample bounds, while unknown efficiencies, singleton backgrounds, window-crossing delays, and adversarial drift impose exact identifiability limits. Separately, elementary half-circle angular cuts face two independent ceilings—loss of cross-height association and blindness to nonzero even angular harmonics—which require same-episode synchronization and retained multi-cut access to break.

This note consolidates the conditional theorems from the archived `discover` (`DISCOVERY.md`, `FINITE-RECOVERY.md`) and `investigate` (`missing_observation_theorem.md`) lanes that extend [`complement-and-seams.md`](complement-and-seams.md) and [`shannon-seams-and-maxent-hierarchy.md`](shannon-seams-and-maxent-hierarchy.md). None of these sensor models is derived from `canon/`, and a generic network with the same access achieves identical performance.

## 1. Pre-aggregation boundary response and gain invariants (`DISCOVERY.md`)

On `0 < D ≤ r ≤ 1`, a cell casts to two boundary bins `{i, j}` at the same azimuth (`b_e = e_i + e_j`, incidence matrix `B = (b_e)_{e ∈ E}`). Let `p_e ≥ 0` (`∑ p_e = 1`) be pair shares, `J_{ij} = p_{\{i,j\}}/2` (`i ≠ j`), `J_{ii} = p_{\{i,i\}}`, and `q = J 1 = ½ B p` the ordinary boundary profile.

Declare a controllable **pre-aggregation** gain protocol multiplying each pair share by `g_i g_j = e^{u_i + u_j}` before landings are aggregated: `J(u) = D_g J D_g / (gᵀ J g)` and `q(u) = J(u) 1 = ½ ∇ log Z(u)`.

- **Theorem D1 (first response completes pair recovery; hand proof):** For every distribution `p` (including zeros), `χ_{ij} = ∂ q_i(u) / ∂ u_j |_{u=0}` satisfies
  ```
  χ = ½ Cov_p(b) = diag(q) + J − 2 q qᵀ,        J = χ − diag(q) + 2 q qᵀ.
  ```
  Thus `(q, χ)` determines `J` completely, `χ ≽ 0` is symmetric with `χ 1 = 0`, and `χ(p') − χ(p) = J(p') − J(p)` whenever `q(p') = q(p)`. Post-aggregation reweighting yields only `diag(q) − q qᵀ` and misses `J`.
- **Gain-orbit invariants & pairing symmetry (hand proofs):** Two strictly positive pair laws lie in the same endpoint-gain orbit iff `κ_c(p) = ∑_e c_e log p_e` agrees for every `c ∈ ker B` (for a 4-cell rectangle, `log(p_{13} p_{24} / (p_{14} p_{23}))`; full-pair blind space has dimension `n(n − 1)/2`). After deleting empty bins, `rank χ = n − 1 − b` where `b` is the number of bipartite connected components. For `k` unordered landings, derivatives through order `k − 1` determine the incidence law while order `k − 2` does not.

## 2. Empty-window acquisition and finite simultaneous recovery (`FINITE-RECOVERY.md`)

Consider `n` addressable boundary bins with fixed unknown efficiencies `η_i > 0`, programmable attenuations `g ∈ [0, 1]^n`, independent Poisson pair sources (rate `λ`, normalized pair matrix `J`), independent Poisson singleton backgrounds `β`, and one pooled empty/nonempty bit per window of duration `τ`:

```
K = λ D_η J D_η,        a = 2 λ D_η J 1 + D_η β,        v(g) = log P(empty | g) = −aᵀ g + gᵀ K g.
```

Measuring `v_i = v(h e_i)`, `v_{ij} = v(h(e_i + e_j))`, and (if loops are allowed) `w_i = v((h/2) e_i)` for fixed `0 < h ≤ 1` recovers:

```
K_{ij} = (v_{ij} − v_i − v_j) / (2h²)   (i ≠ j),        K_{ii} = 2(v_i − 2 w_i) / h²,        a_i = (v_i − 4 w_i) / h.
```

- **Theorem F1 (simultaneous finite-window recovery; hand proof):** Let `M = n + |E_off| + |E_loop|` be the mask count, `L = log(2M / α)`, and suppose each mask receives `N` independent windows with empty probability `≥ p_min > 0`. For `0 < e ≤ 1` and
  ```
  N ≥ 12 L / (p_min e²),
  ```
  with probability at least `1 − α`, all empirical logs are finite and simultaneously `|K̂_{ij} − K_{ij}| ≤ 3e/(2h²)` (`i ≠ j`), `|K̂_{ii} − K_{ii}| ≤ 6e/h²`, and `|â_i − a_i| ≤ 5e/h` (`e/h` without loops). A pseudocount makes an unobserved empty finite without restoring missing information. Actuator errors `ξ_i` add a non-statistical floor `|v(g_actual) − v(g_recorded)| ≤ ∑ a_i ξ_i`.
- **Optimal attenuation & background lower bound (hand proof):** Given `aᵀ u ≤ A_*` across full masks, `p(g) ≥ exp(−h A_*)`, and the uniform bound `N ≥ 27 L exp(h A_*) / (ε² h⁴)` is minimized at `h_* = min(1, 4 / A_*)`, yielding `N = O(A_*⁴ / ε²)` instead of exponential growth in `A_*`. On a 2-bin high-background subfamily (`a_1 = a_2 = A/2`), per-bit Fisher information satisfies `I_k(g) ≤ (64 / A⁴) sup_{t≥0} t⁴ / (e^t − 1)`, giving a matching `Ω(A⁴ / ε²)` lower bound. For elapsed time `T` with variable window `τ ≥ τ_min` and rate bound `R_*`, no interior optimum exists: full transmission `h = 1` at `τ = max(τ_min, 1/R_*)` beats attenuation until `τ_min R_* > 4`.
- **Calibration fiber, timing, drift, and higher-order marks (hand proofs):**
  - *Calibration fiber:* Without singleton backgrounds, physical parameters `(η, λ, J)` satisfy `t_i = 1/η_i ≥ 1`, `K t = m`, `λ = tᵀ K t`, `J = D_t K D_t / λ`; invertible `K` identifies everything, singular `K` leaves diagonal-congruence ambiguity while log-contrasts survive, and unknown singleton background weakens `K t = m` to `K t ≤ a/2`.
  - *Window crossing:* Random inter-arrival delay `Δ` scales `C^{(τ)}_{ij} = C^∞_{ij} E[(1 − |Δ|/τ)_+ | i, j]`.
  - *Drift obstruction:* Randomized short blocks with log-empty variation `≤ d` add bias `≤ d²/2`, whereas a common random intensity `Λ` with **no** physical pairs generates `∂_i ∂_j v_mix(0) = Var(Λ) b_i b_j`, and mask-synchronized drift can imitate any `K`.
  - *Marks vs. `κ_q`:* Factorial co-occurrence `T_α = (−1)^{|α|} ∂^α v(0)` is **not** the endpoint hierarchy `κ_q` (independent marks give `T_q > 0` with `κ_q = 0`; hidden parity has all derivatives of order `< m` blind while `κ_m = g(θ)`; unknown efficiencies can hold odds ratio `16` while driving `κ_2 → 0`; see [`shannon-seams-and-maxent-hierarchy.md`](shannon-seams-and-maxent-hierarchy.md)). The constructive path from empty-window acquisition to `κ_q` requires:
    1. *Mark-to-table inversion (`S8` §6, (29b)–(29d)):* Use a known finite alphabet for each of the `m` variable groups, known or independently identified positive efficiencies `η_(ℓ,x)`, and masks that address each category bin independently. Main source events have Poisson window rate `λ`. Each event is independently marked by a hidden tuple `u` drawn from `p` and contributes exactly one opportunity per group. All opportunities of an event lie in one window and are independently thinned. A window can contain multiple such events. Smaller independent Poisson sources may coexist, and no source larger than `m` contributes to the top tensor. Then `R(u) = (−1)^m ∂_{(1,u_1)} … ∂_{(m,u_m)} v(0) = λ p(u) ∏_ℓ η_(ℓ,u_ℓ)`. Exact weights `W(u) = R(u) / ∏_ℓ η_(ℓ,u_ℓ)` sum to `λ`. For noisy estimates `R̂` with entrywise error at most `δ_R`, set `Ŵ_+(u) = max(0, R̂(u)) / ∏_ℓ η_(ℓ,u_ℓ)` and normalize `p̂(u) = Ŵ_+(u) / ∑ Ŵ_+`. If `E = ∑_u δ_R / ∏_ℓ η_(ℓ,u_ℓ) < λ`, the denominator is positive and `TV(p̂, p) ≤ E / λ`. A positive lower bound `∑ Ŵ_+ − E` can stand in for the unknown `λ` in the TV radius.
    2. *Full support (`p(u) ≥ γ > 0`):* For `δ = TV(p̂, p) < γ/2` and `D = ∏ |X_ℓ| ≥ 2`, the hierarchy has the explicit modulus `|κ_q(p̂) − κ_q(p)| ≤ 2 ω_D(u_*)`, with `u_* = δ + δ/(γ − δ)` and `ω_D(u) = h_2(u) + u log(D − 1)` for `u ≤ 1 − 1/D` and `log D` above that threshold. Entropies are in nats. For `D = 1` the hierarchy is zero.
    3. *Zero-support closure (`S8` §6, (29b)–(29d), `S1` §B):* When exact zeros are present (`γ = 0`), the observed empirical zeros do not truncate the program. The projection support `F_q = ⋃_{r ∈ L_q(p)} supp(r)` is fixed by the admitted marginal constraints `A_q`, and the maximizer `p_q` is strictly positive on `F_q`. The interior bound using `γ` is unavailable at `γ = 0`, but continuity holds for `p ↦ p_q` and `p ↦ κ_q(p)` on the attainable moment polytope via barycentric triangulation lifts. Given a joint-law confidence region, optimize the minimum and maximum of `κ_q` over that whole region, allowing support zeros. For instance, a simultaneous marked-response error bound gives a TV ball in the simplex using the radius from step 1. The resulting interval inherits the region's coverage and shrinks when the region shrinks to the true joint law.
  - *No cone mask-count reduction:* One meridian has the same `n(n − 1)/2` off-diagonal weights as a generic ordered network; azimuth sectors reduce the count only as known block support.

## 3. Elementary angular-cut ceilings and synchronization requirements (`missing_observation_theorem.md`)

Let an episode have boundary angles `Θ = (Θ_1, …, Θ_n) ∈ (𝕊¹)^n` and half-open semicircle indicator `b_φ(θ) = 1{θ ∈ [φ, φ + π) mod 2π}`.

- **Theorem M1 (fresh-query equivalence; hand proof):** When each query consumes a fresh episode, every finite (or a.s. finite stopped) adaptive transcript has the same law under `P` and `Q` iff their one-query response laws `R_P^q = R_Q^q` agree for every allowed `q`. Identical one-height marginals make every cross-height dependence invisible to fresh single-height cuts (including adaptive rotation). Equality of expectations is not enough: `X_2 = X_1` vs. `X_2 = 1 − X_1` share mean pooled count `1` but have disjoint count supports.
- **Angular aliasing & retained escape (hand proof):** For a finite signed measure `ν` on `𝕊¹`, `ν(H_φ) = 0` for all `φ` iff `ν(𝕊¹) = 0` and `R_π ν = ν` (nonzero even Fourier harmonics are annihilated). Hence `μ_0 = ½(δ_0 + δ_π)` and `μ_1 = ½(δ_{π/2} + δ_{3π/2})` match on every half-circle mass and every fresh cut, whereas applying cuts at `0` and `π/2` to the **same retained sample** separates `(1, 0)/(0, 1)` from `(1, 1)/(0, 0)`.
- **Theorem M2 (synchronized one-cut-per-height ceiling; hand proof):** Returning one cut bit per height at any orientation vector `φ` gives identical response laws under `P` and `Q` (`ν = P − Q`) iff `ν̂(k) = 0` whenever every coordinate `k_j` is `0` or odd. In particular, the 4-angle family `p_θ(u) = 4^{−m}[1 + θ ∏ cos(2 u_i)]` on `{0, π/2, π, 3π/2}^m` has independent fair bits under every synchronized one-cut-per-height vector, while `κ_m(1, m) = g(θ) = ½(1+θ) log(1+θ) + ½(1−θ) log(1−θ)` and `κ_q = 0` for `q < m`.
- **Synchronization order, predictive attenuation, and deadline KL (hand proofs):**
  - On the `m`-bit parity family `2^{−m}(1 + θ ∏ x_i)`, any instrument seeing `< m` coordinates per episode has a `θ`-free transcript; at `r = m` the product `Z = ∏ X_i` is minimal sufficient. On the 4-angle alphabet, half-circle protocols require `2m` retained cuts per episode.
  - With independent sign-flip reliabilities `λ_i` (`a = ∏ λ_i`), detecting `|θ| ≥ θ_min` at error `δ` uses `n = ⌈8 log(2/δ) / (a² θ_min²)⌉` episodes (e.g., `m = 4`, `θ_min = 0.4`, `e_i = 0.05`, `δ = 0.05` gives `a = 0.6561`, `n = 429`).
  - *Deadline KL obstruction:* Any test with false-positive `α` and miss `β` requires transcript KL `D ≥ kl(1 − β, α)` and `α + β ≥ 1 − √(D / 2)` (e.g., 10 draws of `0.51` vs. `0.50` have `D ≈ 0.00200013` and force `α + β ≥ 0.968376`).

## 4. Proof versus numerical evidence and limitations

- **In-repo tests:** [`engine/canon_geom/tests/test_source_map_claims_7_12_A2_A7.py`](../../engine/canon_geom/tests/test_source_map_claims_7_12_A2_A7.py) and [`test_source_map_claims_43_51.py`](../../engine/canon_geom/tests/test_source_map_claims_43_51.py) check the half-circle null (claim 7), attenuation product (claim 12), mask identity `K_{ij}` (claim 31), and related geometric claims in `obelisk-v3`.
- **Ported Bucket 2 checkers:** Both standalone numerical checkers (`discover/.../verify.py` → [`check_boundary_response_discover.py`](../../engine/checks_2031/check_boundary_response_discover.py), `finite-acquisition/check_finite.py` → [`check_finite_acquisition.py`](../../engine/checks_2031/check_finite_acquisition.py)) have been ported into `obelisk-v3/engine/checks_2031/` and are executed by [`check_turn_master_bucket2.py`](../../engine/checks_2031/check_turn_master_bucket2.py) under `python3 tools/check.py --strict`. The separate 512-orientation 3-height script referenced in `missing_observation_theorem.md` remains archive-only.
- **Historical figure note:** As recorded in [`reports/20261124-cursor-sessions-closeout.md`](../../reports/20261124-cursor-sessions-closeout.md) (steering turn 176), the older headline mask ratios `47×` and `289×` were withdrawn, and the `17× / 80× / 8×` figures are setup-dependent historical replacements whose primary `v2_submission` packet was not recovered; they are not asserted as theorems here.
- **Limitations:** None of `q`, `χ`, `K`, or `κ_c` is canonical `L2`, `L3`, or `V`, and none of these results establishes a `45°` or cone-specific acquisition advantage over a generic sensor with the same synchronization, retention, and mask access.

# Interaction-order capacity, snapshot volume scaling, and ghost pairings

Status: candidate derivations above [geometry](../canon/geometry.md),
[reference](../canon/reference.md), [fields](../canon/fields.md),
[state](../canon/state.md), and [measurement](../canon/measurement.md). Adopts
nothing into canon or into any field/observation law.

Provenance and review scope:
- **§1 & §4 (`ORDER.md`, `RESPONSE.md §§1–2`, `CLOSING.md §3 C1`):** Synthesized
  from branch `claude/adoring-cohen-26c97c` (`tracker #245`, reviewed
  `review-access-order-response.md` and `review-closing-{math,audit,2}.md`;
  final post-review text unreviewed). Time-lagged parts of `RESPONSE.md` (`§§3–5`,
  superseded by "No, one moment"), withdrawn parts of `COST.md`, and the ad hoc
  ring model of `ANGLE.md` are omitted.
- **§2 (`S11` Theorems A & B):** Synthesized from
  [S11_SIDE-SUBMISSION.md](../sources/S11_SIDE-SUBMISSION.md) (already vendored
  in `sources/`, previously left out of [FRONTIER.md](../FRONTIER.md) by
  [SOURCE_MAP.md](../SOURCE_MAP.md#s11-side-submissionmd-of-the-side-lane);
  v1 reviewed `no false theorem`, v2 unreviewed).
- **§3 (Channel-labeled ghost pairings):** Synthesized from
  `20261116-side-session/SOURCES.md` Correction 1 on branch
  `claude/obelisk-instrument-theory-6bb121` (backed by `chk/matchings.py`).

Verification: exact Walsh/Parseval decomposition, closed-form sampling measure,
bipartite pairing combinatorics, and layer-cake volume integrals in
[check_order_capacity_and_sampling_volume.py](check_order_capacity_and_sampling_volume.py).

---

## 1. Interaction-order reach and unit capacity budget (`ORDER`, `RESPONSE §§1–2`)

Fix a meridian with discrete boundary heights `c_0 < c_1 < … < c_N` carrying
fair `±1` boundary variables, so any cell `(i, j)` (`0 ≤ j ≤ i ≤ N`) has upper
setpoint `c_i` and lower setpoint `c_j` ([fields §3](../canon/fields.md#3-boundary-height-pairing)).
A **pattern** `S ⊆ {0, …, N}` has Walsh basis function `χ_S = ∏_{k ∈ S} B_k`,
giving any cell map `φ` orthogonal expansion weights `φ(S)`.

**Assumption N (local arm recursion, declared):** Within one episode, what is
expressed at an off-surface cell `(i, j)` depends on the surface only through
its two nearest neighbors toward `Γ₀`, `(i, j + 1)` and `(i - 1, j)`.

1. **Reach ceiling:** By induction on `i - j`, cell `(i, j)` depends solely on
   the heights `[c_j, c_i]` (`m = i - j + 1` heights), and can carry weight only
   on patterns `S ⊆ {j, …, i}`.
2. **What creates higher order:** In a binary cell gate `F(u, v) = α + β u + γ v + δ u v`,
   full-stretch order `m` arises **only** through the non-additive bilinear term
   `δ` (an additive rule `δ = 0` carries no order `> 1`). In many-valued additive
   cells, the `n`-th statistical moment/cumulant of the single-cell value
   transports joint cumulants of up to `n` surface heights across its stretch.
3. **Exact Parseval unit budget (2-valued cells):** Regardless of the two-input
   gate chosen, every `±1`-valued cell obeys
   ```
   Σ_{S ⊆ {j, …, i}} φ(S)² = 1.
   ```
   A pattern `(1 + ε χ_S)` shifts the cell's mean by `ε φ(S)`. Consequently:
   - sensitivity to higher-order `m`-body structure **strictly steals squared
     budget** from lower-order 1-body and pairwise modes (for example, the XOR/product
     rule at step `3` puts weight `1` on all 4 heights and weight `0` on every
     pair or marginal);
   - at most `1 / w²` distinct patterns can exceed weight `w` at one cell;
   - across the whole boundary triangle of `(N + 1)(N + 2)/2` cells read one
     place at a time, single-cell means capture at most **`(N + 1)(N + 2)/2`**
     linear directions out of `2^{N+1} - 1` surface patterns (`15` of `31` at
     `N = 4`; `210` of `~10⁶` at `N = 20`).
4. **The `q - 1` surface-depth theorem (`RESPONSE §2`):** For any later `±1`
   response `Y`, variance splits additively by total variance into four losses:
   never-settled randomness, beyond-configuration state (trace, orthogonal to any
   instantaneous configuration read), off-surface configuration variation, and
   surface-settled weight `Σ_{S ≠ ∅} ψ(S)²`. A one-cell read has exact
   covariance **`Σ_{S ≠ ∅} φ(S) ψ(S)`** (`≤ √(Σ_{S ⊆ [j..i]} ψ(S)²)`). Thus any
   response carried by an irreducible **`q`-height pattern** has **strictly zero
   covariance** with every cell shallower than `q - 1` discrete steps (`i - j < q - 1`),
   at any sample count.

*Generic status:* Items 1–4 use only interval containment and apply equally to any
totally ordered index family with local binary composition.

---

## 2. Exact record-width law and finite-snapshot volume scaling (`S11` Theorems A & B)

Weight canonical cells `Dom = {0 ≤ h < 1, 1 - h ≤ r ≤ 1}` by normalized
Euclidean volume `τ = (3/(2π)) vol` (the canonical gap measure, **not** a
declared physical law). By `S1` §A5 (`S11` Lemma A0), under `τ`: `v₁ = s(a) - s(b) ~ Exp(1)`,
`x = s(b) ~ Exp(3)`, and `θ` are mutually independent (`s(h) = -log(1 - h)`),
and departure satisfies `τ{d ≥ z} = χ(z) := (1 - z)²(2 + z)/2` (`0 ≤ z ≤ 1`).

Let `𝒢 ⊂ [0, 1)` be an observer's discrete height grid and `w(P) = |𝒢 ∩ [b, a]|`
the **record width** of cell `P` (`[b, a]`).

**Theorem A (`S11`, Record-width law under volume):**
1. **Scale-even sampling (`s_j = s₀ + j σ`, `σ > 0`, `0 ≤ s₀ < σ`):** For every
   `k ≥ 1`,
   ```
   τ{w ≥ k} = c(σ, s₀) · e^{-(k - 1)σ},
   ```
   with `c(σ, s₀) = (3/2)[e^{-s₀} - e^{-3 s₀} + e^{-3 s₀}(e^{2σ} - 1)/(e^{3σ} - 1)]`
   and `e^{-σ} < c(σ, s₀) < 1`. In particular, dyadic scale halving (`s₀ = 0`,
   `σ = log 2`) gives exact shifted-geometric distribution **`τ{w ≥ k} = (9/14) · 2^{-(k - 1)}`**.
2. **Height-even sampling (`step δ`):** For every integer `m ≥ 0`,
   `χ((m + 1)δ) ≤ τ{w ≥ m + 1} ≤ χ(m δ)`.

**Theorem B & Corollary B.1 (`S11`, Snapshot budget vs unlearned cell volume):**
Assign each point of `𝒢` a `≤ q`-ary variable (`q ≥ 2`) with joint law `p` and
collect `N` independent whole-block snapshots (`FRONTIER` D4 rung assumed, not
derived). Put `K* = ⌊(2 η² N - log(1/ζ))/log 2⌋ - 1 ≥ q` and `m* = ⌊log_q K*⌋`:
1. Every cell block of width `w(P) ≤ m*` is empirically learned within total
   variation `TV(p̂_B, p_B) ≤ η` with probability `≥ 1 - ζ`; the remaining
   uncontrolled `τ`-share satisfies
   ```
   τ{w ≥ m* + 1} = c · e^{-m* σ} < c · e^σ · (K*)^{-σ / log q}.
   ```
2. On independent uniform `q`-ary heights (`q^w > N/(1 - η)`), empirical support
   misses mass `> η` deterministically, giving matching lower share
   `≥ c · (N/(1 - η))^{-σ / log q}`.
3. Hence the unlearned cell-volume fraction decays strictly as the power law
   **`N^{-σ / log q}`** (`N^{-1}` exponent `1` for binary dyadic halvings `q = 2, σ = log 2`:
   e.g., at `N = 10³, 10⁴, 10⁵`, `η = ζ = 0.1`, Hoeffding Theorem B gives guaranteed
   learned width `m* = 4, 8, 11` and independent-uniform ceiling `m₀ - 1 = 10, 13, 16`,
   while `S11`'s direct Monte Carlo widths `w_max = 5, 9, 12` give unlearned shares
   `0.02009`, `0.001256`, `0.000157` strictly inside `[lower, upper]`).

*`FRONTIER.md §E` comparator note:* Nothing in Theorems A–B uses `45°` or the swap;
any straight cone produces exponent `1`, while a general power-profile solid
`R(1 - h/H)^{1/p₁}` yields exponent `p₁ σ / log q`. Height-even sampling gives
no power law (`χ(m* δ)` decay only).

---

## 3. Ghost-pairing combinatorics under multi-hit arrivals (`SOURCES.md` Correction 1)

Suppose `k` cells fire in one unresolved episode, producing `k` upper arrivals
and `k` lower arrivals on the surface:

- **Untyped arrivals (`2k` unlabeled heights):** Any partition into pairs admits
  `b ≤ a` by ordering within each pair, so **all `(2k - 1)!!` pairings** remain
  geometrically consistent (`1, 3, 15, 105, 945` for `k = 1..5`).
- **Channel-labeled arrivals (`a_1 ≤ … ≤ a_k` radial, `b_1 ≤ … ≤ b_k` vertical):**
  Let `n_i = #{j : b_j ≤ a_i}` be the number of lower arrivals at or below `a_i`.
  Because allowed lower partners of consecutive `a_i` are **nested**, the exact
  count of valid complete pairings satisfying `b_j ≤ a_i` is
  ```
  ∏_{i = 1}^k (n_i - i + 1)     (if every n_i ≥ i; else 0).
  ```
  - **Worst case (`k!`):** attained when every `b_j ≤ min a_i` (band separation).
  - **Unique recovery (`= 1`, zero ghost ambiguity):** holds **if and only if**
    the cells' underlying height intervals `[b_i, a_i]` are **pairwise disjoint**
    (checked in `20,000 / 20,000` random draws). Overlapping spans in height—not
    merely overlapping arrival times—are what generate ghosts.

---

## 4. Level-set gap profile layer-cake identity (`CLOSING.md §3 C1`)

Declare a spatial probability density `p ≥ 0` on `Dom` relative to Euclidean
volume `V` (`∫ p dV = 1`, `∫ p |log p| dV < ∞`) and threshold drawing rule
`S_t = C ∪ {P ∈ Dom : p(P) > t}` (admissible under [measurement §3.2](../canon/measurement.md#3-enclosing-region-s-and-instantaneous-geometric-gap-g)).
Writing `G(t) = vol(S_t \ C) = V{p > t}`:

1. `∫₀^∞ G(t) dt = 1`, and for any absolutely continuous `φ` with `φ(0) = 0`,
   `∫ φ(p) dV = ∫₀^∞ φ'(t) G(t) dt`.
2. **Volume-relative Shannon entropy:** `H_V(p) = -∫ p log p dV = -1 - ∫₀^∞ log t · G(t) dt`.
3. **Exact structural blindness:** For every volume-preserving bijection
   `T : Dom → Dom` (rotations, meridional mirrors, cell-volume rearrangements),
   `G_{p ∘ T}(t) = G_p(t)` for all `t`. Hence the entire threshold profile
   `t ↦ G(t)` cannot distinguish folded asymmetry (`JS(p, p∘T)`) or angular
   orientation.

---
title: Entropy-Binding Portfolios: Guarantees, Obstructions, and Variations
status: conditional-result
layer: acquisition
sources:
  - canon/geometry.md
  - canon/fields_and_state.md
  - engine/checks_2031/check_entropy_binding_portfolio.py
  - theory/acquisition/maxent-lineage.md
  - theory/acquisition/shannon-seams-and-maxent-hierarchy.md
  - reports/20261124-cursor-sessions-closeout.md
  - turn-master-1/history/CODEX_SHARES/fold/record/files/2031/entropy-binding-portfolio.md (read-only archive)
breaks_ceilings: []
---

# Entropy-binding portfolios: guarantees, obstructions, and variations

**Plain words.** A single lossy summary cannot simultaneously preserve arbitrary incompatible targets, and a collection of relabeling-invariant entropy numbers cannot recover a signed relationship. A context-selected menu ("portfolio") of bindings strictly beats the best fixed binding in its menu if and only if no single binding wins in every context and the oracle gap exceeds selection overhead and excess error. This note records the exact finite-model guarantees, counterexamples, and scope limits from the archived `entropy-binding-portfolio.md` (2026-11-17) and maps them to the existing witness checker [`check_entropy_binding_portfolio.py`](../../engine/checks_2031/check_entropy_binding_portfolio.py).

All proofs below concern finite probability models unless stated otherwise, and all logarithms are base 2 (bits). Nothing here adds to `canon/`, claims originality over Information Bottleneck or prediction with expert advice (see [`maxent-lineage.md`](maxent-lineage.md)), or establishes a geometry-specific statistical advantage.

## 1. Definitions and binding contract

Fix a finite source `X` with law `p` (positive on its declared support). A **target** is a stochastic kernel `K(t | x)` (which may represent a branch, a relation to reference `A`, an observable, or a future response under declared actions). A deterministic **reduction** is `Z = q(X)`, and an approximate target **reconstruction** is `Q(t | z)`.

A complete **binding** specifies: (1) source, reference, and context; (2) observation access; (3) reduction `q`; (4) target kernel `K`; (5) reconstruction `Q`; (6) loss; and (7) resource cost. Geometry provides fixed addresses, not a probability law or a binding ([`canon/geometry.md`](../../canon/geometry.md), [`canon/fields_and_state.md`](../../canon/fields_and_state.md)). A population construction that assumes known `(p, K)` is not an acquisition algorithm; when `X` or `q(X)` is not given, its observation cost must be charged explicitly.

For a finite family of targets `K_j`, the population log-loss distortion is

```
L_j(q, Q_j) = ∑_x p(x) KL(K_j(· | x) ‖ Q_j(· | q(x))).
```

Distinct targets carry no implicit relative weights, and probability distortions are not interchangeable with resource costs unless conversion weights are declared.

## 2. Optimal representatives, density vs. sample identity, and exact boundaries

**Proposition 1 (optimal representative and sufficient boundary; hand proof).** For a fixed `q`, let `K̄_z(t) = P(T = t | Z = z)` on positive-mass grains. Then

```
L(q, Q) = I(T ; X | Z) + ∑_z p(z) KL(K̄_z ‖ Q(· | z)).
```

Hence `K̄` is the unique minimizing representative on positive-mass grains, and `min_Q L(q, Q) = 0` iff `K(· | x)` is constant on every positive-mass fiber of `q`.

*Proof.* On each positive-mass fiber, `log(K/Q) = log(K/K̄) + log(K̄/Q)`; averaging over `p(x) K(t | x)` separates `I(T; X | Z)` from `∑_z p(z) KL(K̄_z ‖ Q(· | z))`. Nonnegativity of KL gives optimality and the equality condition (assigning zero probability to positive target mass yields infinite loss). ∎

**Density reconstruction vs. sample identification.** Given fine-address masses `p_i`, positive reference masses `v_i`, and grains `G` with `m_G = ∑_{i∈G} p_i`, `v_G = ∑_{i∈G} v_i`, and `p̃_i = m_G v_i / v_G`,

```
KL(p ‖ p̃) = KL(p ‖ v) − KL(p_grains ‖ v_grains) = ∑_G m_G KL(p(· | G) ‖ v(· | G)).
```

When `p = v`, even a single grain gives `KL(p ‖ p̃) = 0`, while sample identification `H(X | Z)` remains positive. For the joint reconstruction `P̃(i, t) = m_G (v_i / v_G) K̄_G(t)` of `P(i, t) = p_i K(t | i)`,

```
KL(P ‖ P̃) = KL(p ‖ p̃) + I(T ; X | Z),
```

combining density and branch loss without an arbitrary weight when joint-law reconstruction relative to `v` is the declared objective.

**Corollary 1 (coarsest simultaneous exact boundary).** For finitely many targets `K_j`, the equivalence classes of `x ~ x' ⇔ ∀j, K_j(· | x) = K_j(· | x')` form the unique coarsest deterministic reduction with zero loss on every listed marginal target (up to relabeling). Preserving their joint law requires including the joint kernel as a target.

**Corollary 2 (no universally lossless nontrivial fold).** If `q` merges two positive-probability states `x_0 ≠ x_1`, then `T = 1{X = x_0}` has `I(T; X | Z) > 0`. Preserving every binary target requires `q` to be injective on the support of `p`.

## 3. Entropy-profile blindness to orientation

**Proposition 2 (hand proof).** On `x ∈ {0, 1}³` with `0 < a < 1`, define

```
p_+(x) = [1 + a (−1)^{x_1 + x_2 + x_3}] / 8,        p_-(x) = [1 − a (−1)^{x_1 + x_2 + x_3}] / 8.
```

Every proper-subset marginal is uniform under both laws, and the full probability multisets coincide (`4` atoms at `(1+a)/8` and `4` at `(1−a)/8`). Therefore every Shannon and Rényi subset entropy (including the full joint entropy) is identical for `p_+` and `p_-`, yet

```
E_+[(−1)^{X_1 + X_2 + X_3}] = +a,        E_-[(−1)^{X_1 + X_2 + X_3}] = −a,        TV(p_+, p_-) = a.
```

*Proof.* Summing over any omitted coordinate cancels the parity term; flipping one bit interchanges `p_+` and `p_-`, preserving the probability multiset while reversing the parity expectation. Summing `|p_+(x) − p_-(x)| / 2` over all 8 atoms gives `TV = a`. ∎

Relabeling-invariant entropy functionals cannot resolve an orientation-sensitive question; a signed statistic, labeled joint law, or asymmetric reference is required.

## 4. Incompatible targets, portfolio gain, interval DP, and validation

**Proposition 3 (capacity obstruction for incompatible targets; hand proof).** Let `X = (U, V)` be two independent fair bits. No representation `Z` (deterministic or stochastic) with `|Z| ≤ 2` can preserve both `U` and `V` exactly:

```
H(U | Z) + H(V | Z) ≥ H(U, V | Z) = 2 − I(U, V ; Z) ≥ 2 − log_2 |Z| ≥ 1.
```

Thus mean log-loss across `{U, V}` is at least `1/2` bit (attained by `Z = U`), and mean 0–1 Bayes prediction error over all `≤ 2`-grain deterministic partitions is at least `1/4`. If the target index `C ∈ {U, V}` is known **before** encoding, `Z = X_C` achieves zero loss in one bit (requiring `C` at the decoder or charging its transmission); if `C` arrives **after** irreversible compression, the obstruction returns.

**Proposition 4 (portfolio gain criterion; hand proof).** Let `W` be a finite context observed before selecting a binding `b` from a finite menu `B`, with expected loss (including converted binding cost) `r_b(w)`. Put `R_fixed = min_b E[r_b(W)]`, `R_oracle = E[min_b r_b(W)]`, and `G = R_fixed − R_oracle ≥ 0`. Then `G > 0` iff no single `b ∈ B` minimizes `r_b(w)` for every positive-probability context `w`. A selector with expected extra overhead `s` and expected excess loss `η` over the oracle has exact net gain `G − s − η` over `R_fixed`. (For equally likely `{U, V}`, `G = 1/2` bit under log loss and `G = 1/4` under 0–1 loss.)

**Proposition 4a (optimal contiguous interval portfolio; hand proof).** On `n` ordered meridian bins `1, …, n` with additive grain costs `c_b(i, j)` under **one** shared objective (including any type-announcement charge) and no cross-grain coupling constraints, the recurrence

```
F(0, 0) = 0,    F(0, j > 0) = ∞,
F(k, j) = min_{k−1 ≤ i < j, b ∈ B} [F(k − 1, i) + c_b(i, j)]
```

finds the global optimum for `k ≤ K` nonempty contiguous grains in `O(K n² M)` operations (`M = |B|`) by induction on `k`. If cross-grain couplings, dynamic closure, or incomparable objectives are present, additivity fails and this recurrence does not apply.

**Proposition 5 (finite-sample validation bound; hand proof).** Fix `M` candidate pipelines independently of `n` iid validation episodes, assuming every candidate's loss on every episode is observed (full-information feedback) and lies in `[0, 1]`. Selecting the empirical minimizer `b̂` satisfies, with probability at least `1 − δ`,

```
R_{b̂} ≤ min_b R_b + 2 ε,        ε = √(ln(2M / δ) / (2n)).
```

*Proof.* Hoeffding's lemma (`f''(λ) ≤ 1/4`) and a union bound over `M` candidates give `|R̂_b − R_b| ≤ ε` simultaneously with probability `≥ 1 − δ`, whence `R_{b̂} ≤ R̂_{b̂} + ε ≤ R̂_{b*} + ε ≤ R_{b*} + 2ε`. ∎

This bound does **not** directly cover unbounded log loss (which requires a probability floor, bounded alternative loss, or an online exponential-weights mixture such as Hedge; see [`maxent-lineage.md`](maxent-lineage.md) §3 item 5), nor partial/bandit feedback where unchosen queries are unobserved.

## 5. Adaptive lookahead, indistinguishability, and composition

**Proposition 6 (finite-horizon Bellman optimality & greedy failure; hand proof).** For a known finite persistent-state model with nondisturbing queries `q` (known kernels `K_q(y | x)`, costs `c_q ≥ 0`) and terminal loss `ℓ(x, d)`, the recursion

```
V_0(b) = min_d ∑_x b(x) ℓ(x, d),
V_n(b) = min { V_0(b),  min_q [c_q + ∑_y P_b(y | q) V_{n−1}(b_{qy})] }
```

attains the minimum expected terminal loss plus query cost among all policies of depth `≤ n`. However, one-step greedy information gain fails: for independent fair `(U, V)` and `T = U ⊕ V` under 0–1 loss, `I(T; U) = I(T; V) = 0`, so any policy demanding positive immediate target information stops at risk `1/2`, whereas for query cost `0 < c < 1/4` the optimal policy queries both bits at total cost `2c < 1/2`. This also refutes a general diminishing-returns premise (`I(T; V | U) = 1 > I(T; V) = 0`).

**Proposition 7 (observable-boundary obstruction; hand proof).** For two models `θ_0, θ_1` with transcript laws `P_0^π, P_1^π` under policy `π` and target laws `F_0, F_1`, let `d = TV(F_0, F_1)` and `a = TV(P_0^π, P_1^π)`. Every estimator `F̂` (possibly randomized) satisfies

```
max_{i ∈ {0, 1}} E_i[TV(F̂, F_i)] ≥ d (1 − a) / 2.
```

*Proof.* Absorb shared independent randomness into the transcript without changing `a`. Against `m = min(dP_0^π, dP_1^π)` (total mass `1 − a`), the triangle inequality gives `TV(F̂, F_0) + TV(F̂, F_1) ≥ d`, so the sum of risks is at least `d(1 − a)`. ∎

In particular, when `a = 0` no acquisition policy can lower worst-case risk below `d/2` or reliably certify that a binding is sufficient.

**Proposition 8 (telescoping loss & joint-closure failure; hand proof).** Along a Markov chain `T → X = Z_0 → Z_1 → ⋯ → Z_k`, `I(T; X | Z_k) = ∑_{j=1}^k I(T; Z_{j−1} | Z_j)`, and for sequential models `KL(P(Y_{1:n}) ‖ Q(Y_{1:n})) = ∑_t E_P KL(P(Y_t | Y_{<t}) ‖ Q(Y_t | Y_{<t}))`. Identical one-step marginals do not bound path KL (always-equal vs. independent fair bits have path KL `1` bit).

*Joint-closure counterexample:* On `X = (U, V, H) ∈ {0, 1}³` with transition `X' = (W, W ⊕ H, H)` (`W` fair, independent), `U` alone is Markov-closed and `V` alone is Markov-closed, but their common refinement `(U, V)` is **not** closed (the next-pair parity depends on `H`). Under a uniform one-step summary TV bound `TV(q_* P_u(· | x), P̄_u(· | q(x))) ≤ ε`, maximal coupling bounds `n`-step summary-path TV by `1 − (1 − ε)^n ≤ n ε`. Approximating `(U, V)` by independent fair pairs has `ε = 1/2` and attains `TV = 1 − 2^{−n}` sharply.

## 6. Quantum phase loss, rare events, and reparameterization invariance

- **Quantum folds.** For conditional density matrices `τ_i` with weights `w_i` (`m_G = ∑ w_i`, `τ̄_G = ∑ w_i τ_i / m_G`), the quantum relative-entropy fold loss `C_Q(G) = ∑ w_i D(τ_i ‖ τ̄_G) = m_G S(τ̄_G) − ∑ w_i S(τ_i)` satisfies `∑ w_i D(τ_i ‖ σ) = C_Q(G) + m_G D(τ̄_G ‖ σ)`. The equal-weight pair `|ψ_±⟩ = √0.8 |0⟩ ± √0.2 |1⟩` has identical populations `(0.8, 0.2)`, classical branch-fold loss `0`, and quantum fold loss `C_Q = h_2(0.8) ≈ 0.721928` bits (`X`-basis one-copy error `0.1` vs. `Z`-basis `0.5`).
- **Rare-event concentration.** For nonnegative local loss `e(X)` and event `E` with `P(E) = α > 0`, `E[e(X) | E] ≤ E[e(X)] / α`, sharply attained when `e` is supported on `E`. Compressing a `Bernoulli(ε)` variable to constant `0` has average 0–1 error `ε` and log-loss `h_2(ε) → 0`, yet conditional error `1` on the rare event.
- **Proposition 9 (reparameterization invariance; hand proof).** Under an invertible coordinate map `φ` that transports kernels, policies, precision, and costs bijectively, the attainable risk–cost region is identical in both coordinates. A cell chart alone cannot improve a statistical limit; geometry can matter only through model restrictions, permitted cuts, locality, conditioning, or non-identical implementation costs.

## 7. Proof versus numerical evidence

[`check_entropy_binding_portfolio.py`](../../engine/checks_2031/check_entropy_binding_portfolio.py) uses exact `fractions.Fraction` probabilities (floating-point `log2`) to verify ten finite, model-known witnesses independently of the hand proofs:

| Checker function | Theorem / counterexample witnessed | Scope checked |
|---|---|---|
| `entropy_blindness` | Prop. 2 (`a = 3/4` on `{0,1}³`) | All `8` subset profiles have identical probability multisets; parity `±3/4`; `TV = 3/4`. |
| `optimal_representatives` | Prop. 1, Eqs. `(2a)–(2b)`, Cor. 1 | Exhaustive over all `52` partitions of 5 states; unique 4-block exact partition `{{0,1},{2},{3},{4}}`; `KL(P ‖ P̃) = KL(p ‖ p̃) + I(T; X | Z)`; `KL(v ‖ v) = 0` while `H(X | Z) > 2`. |
| `incompatible_targets` | Prop. 3 | Exhaustive over all `8` partitions of `{0,1}²` with `≤ 2` blocks: mean log-loss `≥ 1/2` bit, 0–1 error `≥ 1/4`; pre-encoding context gives `0`. |
| `portfolio_gap` | Prop. 4 | 3 risk tables verifying `G > 0` iff no common minimizer and reversal by overhead `s ∈ {0, 1/4, 3/4}`. |
| `interval_portfolio` | Prop. 4a | Exhaustive over `54` interval/type assignments on `n = 4`; DP matches brute force and strictly beats fixed type at `k = 4`. |
| `telescoping` | Prop. 8 & path KL | 3-stage telescoping on 8 states; correlated vs. independent fair bits give identical marginals and `1`-bit KL. |
| `joint_closure` | Joint-closure counterexample & `(14a)` | Exhaustive over all `4,140` partitions of `{0,1}³`: only the 8-block identity refines `(U, V)` with closure; `TV = 1 − 2^{−n}` for `n = 1..4`. |
| `query_lookahead` | Prop. 6 & XOR counterexample | Exhaustive over all `202` depth-2 decision trees for `c ∈ {1/10, 1/4, 3/10}`: depth-2 Bellman equals `min(2c, 1/2)`, depth-1 equals `1/2`. |
| `indistinguishability` | Prop. 7 | Attains `d(1 − a)/2` over grid predictors for `a ∈ {0, 3/5}`; deterministic confidence-set refinement on `{0,1}²`. |
| `quantum_and_rare_events` | §6 quantum & rare-event bounds | `|ψ_±⟩` gives `C_Q = 0.721928` bits vs. `0` branch loss, `X`-error `1/10`, `TV = 4/5`; `ε = 10⁻³` gives conditional error `1` with `h_2(ε) < 0.012`. |

These checks verify finite witnesses; they do not prove the general theorems numerically, validate a learned selector, or establish transfer to an unknown model class.

## 8. Limitations

- **Unconditional portfolio claim rejected.** The statement "a portfolio improves Obelisk" is false without specifying incompatible economical reductions, informative context with `G > s + η`, and valid composition accounting.
- **Known-model scope.** Propositions 1–4a and 6–8 assume known kernels, costs, and target families. Learning these ingredients online from finite, partial-feedback data is a separate problem (compare [`maxent-lineage.md`](maxent-lineage.md) §3).
- **No geometry-specific speedup.** By Proposition 9, an injective cell chart does not change an information-theoretic limit by itself.

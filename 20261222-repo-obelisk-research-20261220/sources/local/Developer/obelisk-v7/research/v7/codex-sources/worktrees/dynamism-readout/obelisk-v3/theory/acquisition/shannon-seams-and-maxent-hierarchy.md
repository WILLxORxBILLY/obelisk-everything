---
title: Ordered-Cell Information, Context Truncation, and the Endpoint-Restricted MaxEnt Hierarchy
status: proved-theorem
layer: acquisition
sources:
  - engine/acquisition/shannon_seams.py
  - engine/quantum/seam_retention.py
  - engine/checks_2031/check_shannon_seams.py
  - lean/Mathlib/ObeliskMathlib/ShannonCells.lean
  - theory/acquisition/complement-and-seams.md
  - theory/acquisition/maxent-lineage.md
  - obelisk-v2/sources/S1_independent_investigation.md §B (sibling repository; Theorem B, including laws with exact zeros)
  - obelisk-v2/2031/shannon-seams.md (sibling repository; the cell calculus behind the checker)
  - obelisk-v2/sources/S8_FINITE-RECOVERY.md (sibling repository; a detector derivative is not κ_q)
breaks_ceilings: []
---

# Ordered-cell information and the endpoint hierarchy

**Plain words.** On an ordered list of finite-alphabet variables, each pair of positions carries a nonnegative amount of conditional information. Those amounts add up to the total dependence in the list. If a compressed law at each position keeps only a declared recent context, the information it drops is exactly the sum of the cells it discarded. Separately, the information between the two ends of an interval, given the interior, splits by statistical order. That order is not a physical many-body force, a detector derivative, or an angular harmonic.

For a supplied joint table, [the acquisition API](../../engine/acquisition/shannon_seams.py) walks the endpoint-restricted orders by marginal fitting, evaluates the signed pointwise seam, and refuses suffix-context cuts above a caller-supplied forward KL allowance. The fitted orders carry numerical residuals. The allowance is evaluated on the supplied law; the API has no observation model for unknown or partially observed laws.

The numerical check is [`check_shannon_seams.py`](../../engine/checks_2031/check_shannon_seams.py): 40 finite laws and 720 truncation frontiers, to about `10⁻¹⁵` bits. [`complement-and-seams.md`](complement-and-seams.md) §2 records the cell weights and the total. Sections 1–3 prove those identities. Section 4 is the endpoint-restricted hierarchy of `obelisk-v2/sources/S1_independent_investigation.md` §B, including laws with exact zeros. It is not the hierarchy that matches every marginal of order at most `q`.

## 1. Cell weights

Let `U_1, …, U_n` be finite-alphabet random variables with joint law `p`, and write `H` for Shannon entropy in bits. For `i < j` define

```
κ(i, j) = I(U_i ; U_j | U_{i+1}, …, U_{j−1}).
```

When `j = i + 1` the conditioning list is empty, so `κ(i, i+1) = I(U_i ; U_{i+1})`. Conditional mutual information is nonnegative, so `κ(i, j) ≥ 0`.

Let `S(i, j) = H(U_i, …, U_j)` for `i ≤ j`, and `S(i, i−1) = 0`. The chain rule for conditional mutual information gives

```
κ(i, j) = S(i, j−1) + S(i+1, j) − S(i+1, j−1) − S(i, j).
```

## 2. The cells add up to the total dependence

**Theorem.** `∑_{i<j} κ(i, j) = ∑_j H(U_j) − H(U_1, …, U_n)`.

The same identity is purely algebraic. For any real function `s` of pairs with `s(k+1, k) = 0` (the empty block), the cells `κ_s(i, j) = s(i, j−1) + s(i+1, j) − s(i+1, j−1) − s(i, j)` inside a half-open window `[L, L+n)` sum to `∑ s(j, j) − s(L, L+n−1)` (**Lean** `cells_from_zero`, `cells_in_window`). Lean does not identify `κ_s` with conditional mutual information. That step is the chain rule below.

*Proof.* The chain rule splits the past of `U_j` one variable at a time:

```
I(U_j ; U_1, …, U_{j−1}) = ∑_{i<j} I(U_j ; U_i | U_{i+1}, …, U_{j−1}) = ∑_{i<j} κ(i, j).
```

Sum over `j`. The left side is `∑_j (H(U_j) − H(U_j | U_1, …, U_{j−1}))`. The chain rule for entropy says the conditional terms sum to `H(U_1, …, U_n)`. ∎

Rectangular sums are the same identity on three successive contiguous blocks, not on an arbitrary pair of index sets. Let `A = [L, P)`, `M = [P, Q)`, `B = [Q, R)`, any of them allowed to be empty. Write `W(X, Y)` for the sum of cells inside `[X, Y)`. Then `W(L, R) − W(L, Q) − W(P, R) + W(P, Q)` keeps only the pairs with one end in `A` and the other in `B`: a pair that ends before `Q` is counted `+1−1` or `+1−1−1+1`, and a pair that starts at or after `P` and ends at or after `Q` is counted `+1−1`. Each window is Lean (`cells_in_window`). The single-site terms cancel (`four_window_blocks`): the combination of the four cell sums equals `block(L,Q) + block(P,R) − block(P,Q) − block(L,R)`. When `block` is the joint entropy of the cells in that interval, this is `H(A,M) + H(M,B) − H(M) − H(A,M,B) = I(U_A ; U_B | U_M)`. The pair-counting (only pairs with one end in `A` and one end in `B` survive) and the identification of `block` with Shannon entropy remain hand.

## 3. The cost of a declared truncation

Fix, for each `j`, an index `b_j` with `1 ≤ b_j ≤ j`. Define the compressed law that keeps only the context from `b_j` onward:

```
q(u_1, …, u_n) = ∏_j p(u_j | u_{b_j}, …, u_{j−1}),
```

with the convention that an empty condition is the marginal, and that a conditioning row of probability zero may be filled by any probability distribution on `u_j`. On the support of `p` the choice does not matter.

**Theorem.** `D_KL(p ‖ q) = ∑_j ∑_{i<b_j} κ(i, j)`.

*Proof.* On the support of `p`,

```
log (p/q) = ∑_j log p(u_j | u_1, …, u_{j−1}) − log p(u_j | u_{b_j}, …, u_{j−1}).
```

The expectation of the `j`-th summand is the conditional mutual information between `U_j` and the discarded past `U_1, …, U_{b_j−1}`, given the kept context `U_{b_j}, …, U_{j−1}`. Split that discarded past by the chain rule:

```
I(U_j ; U_{<b_j} | U_{b_j:j−1}) = ∑_{i<b_j} κ(i, j).
```

Sum over `j`. ∎

So the cells with `i < b_j` are exactly the information that this particular compression throws away. A large cell that the truncation still conditions on does not appear in the cost.

## 4. Endpoint-restricted order hierarchy

Fix an interval of `m ≥ 2` variables on one finite alphabet, relabeled `U_1, …, U_m`, with endpoints `A = U_1`, `B = U_m` and interior `M = (U_2, …, U_{m−1})`. Empty `M` is allowed. Entropies and KL in this section use one fixed base. The equality does not depend on which base. Dividing by `log 2` converts nats to bits.

For `q = 1, …, m` let `A_q` be the sets `J ⊆ {1, …, m}` that miss at least one endpoint, together with the sets that contain both endpoints and have size at most `q`. So `q = 1` admits every interaction that does not touch both endpoints, including interactions among all `m − 1` non-endpoint variables. It is not a product of single-variable marginals.

Let `L_q(p)` be the laws with the same marginal as `p` on every `J ∈ A_q`. Let `p_q` be the entropy maximizer in `L_q(p)`. The constraints are the indicators of those marginal cells. Any other basis of the same span gives the same law.

This is not the hierarchy that matches every marginal of size at most `q`. That hierarchy, started from a full product baseline, telescopes to total correlation `∑_i H(U_i) − H(U_1, …, U_m)`. The two quantities differ. If `U_1` and `U_2` are correlated and `U_3` is independent of both, total correlation is positive and `I(U_1; U_3 | U_2) = 0`.

**Theorem B.** For every law `p` on a fixed finite alphabet, including laws with exact zeros:

1. Each `p_q` exists and is unique. If `F` is the union of the supports of laws in `L_q(p)`, then `p_q > 0` on `F`, and `log p_q` is affine in the admitted statistics on `F`. Thus `p_q` lies in the coordinatewise closure of the positive exponential family of those statistics. If `p` itself is strictly positive, `p_q` is in that family, not merely its closure.
2. `p_q` is also the unique minimizer of `D(p ‖ r)` as `r` runs over that closure. The law `p` is the first argument of the divergence.
3. `p_m = p`. On fibers with `p(M) > 0`,

```
p_1(a, M, b) = p(a, M) p(b, M) / p(M),
```

and `p_1 = 0` on fibers with `p(M) = 0`.
4. With `κ_q = D(p_q ‖ p_{q−1})`,

```
κ_q = H(p_{q−1}) − H(p_q) ≥ 0,
I(A; B | M) = ∑_{q=2}^m κ_q.
```

Both divergences are finite: every law in `L_{q−1}(p)` is supported inside the support of `p_{q−1}`.
5. On this fixed alphabet and this fixed family, if `p^{(v)} → p` then `p_q^{(v)} → p_q` and `κ_q(p^{(v)}) → κ_q(p)`. Changing the alphabet or the constraint family during the limit is a different problem.

*Proof.* `L_q(p)` contains `p`, and it is a compact convex set of probability vectors. Entropy is continuous and strictly concave, so the maximizer exists and is unique.

Let `F` be the union of the supports of feasible laws, and let `r*` be the maximizer. Then `r* > 0` on `F`. If it vanished at a coordinate where some feasible law is positive, mixing in a little of that law would raise entropy by a term of order `−ε log ε`, which beats any finite linear loss. Stationarity on the face `F` gives `log r*(u) = a + λ · f(u)` for `u ∈ F`. Every feasible `r` is supported on `F` and matches the same moments, so `−∑ r log r* = H(r*)` and

```
D(r ‖ r*) = H(r*) − H(r).
```

To place `r*` in the closure of the positive exponential family, mix the target moments with the uniform moments, `t_ε = (1−ε)t + ε t_unif`. The maximizer `r_ε*` at `t_ε` is positive, hence an interior exponential law. Any subsequential limit is feasible at the original moments and maximizes entropy there, so uniqueness gives `r_ε* → r*`.

For an interior exponential law `s` with the same admitted moments as `r*`, moment matching gives `D(p ‖ s) = D(p ‖ r*) + D(r* ‖ s)`. The identity extends to a closure law by taking such an interior sequence, allowing the value `+∞` when a law in the support of `p` is sent to zero. On a finite alphabet this limit of KL is the KL of the limit. So `r*` is the unique KL minimizer.

`A_{q−1} ⊆ A_q`, so both `p` and `p_q` lie in `L_{q−1}(p)`. The identity above gives

```
D(p ‖ p_{q−1}) = H(p_{q−1}) − H(p),
D(p_q ‖ p_{q−1}) = H(p_{q−1}) − H(p_q).
```

The second one is `κ_q`. Summing from `q = 2` to `m` gives `H(p_1) − H(p)`, since `p_m = p`.

`L_1(p)` fixes the two marginals `p(A, M)` and `p(B, M)`. Among laws with those marginals, entropy is at most `H(A, M) + H(B, M) − H(M)`, with equality exactly at conditional independence on every fiber with `p(M) > 0`. That law is the displayed `p_1`, and substituting it gives `D(p ‖ p_1) = I(A; B | M)`. ∎

*Continuity.* The set of moment vectors attained by probability laws is a polytope. Near a feasible moment `t`, a barycentric triangulation produces feasible laws converging to any chosen law at `t`. The entropy maximizers at nearby moments therefore converge to the maximizer at `t`: any limit point is feasible and, by comparison with those lifts, maximal. Entropy differences then converge, which is statement 5. This does not say that KL is jointly continuous at a zero. It says the maximizer is continuous in the moment vector.

*One order at a time, including a zero.* On binary variables, for a set `J` of size `q` that contains both endpoints,

```
p_η(x) = 2^{−m} (1 + η ∏_{k∈J} x_k),  |η| ≤ 1,
```

with `x_k ∈ {±1}`. Every marginal that misses some coordinate of `J` is uniform, so every constraint through level `q−1` is matched by the uniform law, and only `κ_q` can be positive. For `|η| < 1` the law is an interior exponential of that one interaction. At `|η| = 1` it is a closure point, and `κ_q = log 2` in nats. A positive increment means the new constraints moved the projection. It does not name a physical `q`-body mechanism.

**What this does not say.** `κ_q` is not a cumulant, a detector derivative, an angular harmonic, or a cycle length. A product of marks can make a `q`-th response nonzero while every `κ_q` is zero (`obelisk-v2/sources/S8_FINITE-RECOVERY.md`). The allocation across `q` depends on this constraint family: the all-marginals hierarchy decomposes a different number, as the three-variable example above shows. The hierarchy is a fact about a known law. Estimating it from samples is a further cost, and an exact-zero versus a very small positive value has no uniform finite-sample test.

## 5. What the geometry does not measure

The indices `i < j` are addresses. Which orders `q` contribute to the cell between the endpoints is a fact about the joint law. Neither fact says that an instrument can read the conditional distributions, or that a large `κ(i, j)` matters for a chosen future target. Acquisition cost is a separate problem ([`complement-and-seams.md`](complement-and-seams.md)). The order ledger here is the same hierarchy named in [`maxent-lineage.md`](maxent-lineage.md) §2, restricted to one endpoint pair rather than to every interaction at once.


## 6. Short-interval quantum reconstruction

The final response in Turn-master `PROBABILITY_ENTROPY` turn 48 gives a separate quantum result. Take a full-rank finite density matrix `ρ` on ordered subsystems, with von Neumann entropies in bits. The contiguous-window and conditional-information identities of §§1–2 still hold by entropy algebra and strong subadditivity. Let `R_m(ρ)` be the sum of cells with `j−i>m`. Equivalently it is the sum of `S_ρ(U_j | U_max(1,j−m):j−1)` over `j`, minus `S(ρ)`.

Retain every density matrix on contiguous windows of at most `m+1` sites. Let `σ` maximize von Neumann entropy with those matrices fixed. For full-rank `ρ`, the entropy maximizer is full rank, since mixing in `ρ` otherwise has an infinite positive directional entropy derivative. The interior Lagrange condition writes `log σ` as a scalar plus a sum of Hermitian terms supported on retained intervals. For any feasible state, its trace against each of those terms matches the trace for `σ`. Thus `D₂(ρ ‖ σ) = S(σ)−S(ρ)`. The two sliding sums of short-window conditional entropies match, which gives

```
R_m(ρ) = D₂(ρ ‖ σ) + R_m(σ) ≥ D₂(ρ ‖ σ).
```

The converse check is operational. Given a Gibbs candidate from terms on retained intervals, if it matches all retained density matrices then the same relative-entropy argument makes it the unique maximizer. [The quantum audit](../../engine/quantum/seam_retention.py) evaluates this condition numerically, verifies the tail identity, and can reject a candidate above a declared relative-entropy allowance. It takes both the source state and the proposed local terms. Finding the Gibbs terms or bounding the source tail without the full state is separate. Opposite GHZ phases have identical entropy maps, so an entropy budget alone cannot certify recovery of signed coherence. [Noncommuting and phase controls](../../engine/quantum/test_seam_retention.py)

That conversation also maps the two equal arms to the independent interval endpoints in 1+1-dimensional QFT kinematic space. For `b=1−r` and `a=h`, the auxiliary interval metric `g db da` is `−g dr dh`. Its null directions are endpoint directions. For the stated CFT vacuum and thermal interval entropies, with `L=a−b`, the densities are `c/(3L²)` and `(c/3)(π/β)² csch²(πL/β)`, respectively. The calculation supplies a meridional realization under a specified interval entropy law. Angular coupling and a physical recovery channel remain separate.

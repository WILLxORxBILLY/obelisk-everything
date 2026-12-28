# A sign disagreement costs exactly two extra moves

[General capacity theorem](README.md) · [Exact checks](signed.py) · [Log](LOG.md)

Use the signed law of [Futures.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b8e969c9557e1bc8e88e1162436ba6d407d86ddd/obl-20261223/checks/Futures.lean) (`good`, `allowed`, `next`, `same`, `tell_apart`). A letter specifies both a nonzero question and an admitted reply. All legal words must be supported. This is conditional on that menu, with no assignment of probabilities and no requirement that a reply occur. In particular, the inverse knows the question **and** the reply.

For n ≥ 1 put N = 2ⁿ. Start at any one good signed state S. A target Y has unsigned support L, and D is its intersection with the support U of S. Let

    k = n − dim D
    j = k + 2 [the signs disagree somewhere on D].

**Results.** The shortest legal word from S to Y has length j. More strongly, j alone determines how many reversible slots are necessary over Y at every horizon. To display the current reply possibilities after every prefix through T, including the last one, initialize a₀(0)=1 and all other entries zero. Iterate on 0 ≤ j ≤ n+1

    c₀ = 0,    cⱼ = 2^(j−1) for j ≥ 1
    a_{t+1}(j) = a_t(j) + cⱼ a_t(j−1) + (N−cⱼ) a_t(j+1).

Drop zero-coefficient boundary terms. The minimum is the sum of a_T(j) over targets with their multiplicities below. Only n+2 integers evolve, even though the number of possible signed states is N ∏_{i=0}^{n−1}(1+2ⁱ). Each row has sum N+1.

If the sole task is deciding the legal reply words *through length T*, the price is the same formula with **max(T−1,0)** iterations. One question already distinguishes every pair of states (take a differing forced charge or sign). Thus the positive-depth classes in the [general theorem](README.md) are singletons. The terminal partition for this second task has just one class, and the truncation sum dominates every partial shift there. This distinction saves an entire round. For arbitrary starts all available at initialization, replace the initial vector by all ones, giving exactly (N+1)^t slots per target.

## Why there are N+1 possible predecessors

Write charges (x,z) over the binary field. Write β(v,w)=zᵥ·x_w, q(v)=β(v,v), B=β+βᵀ. Good supports are self-orthogonal complements for B with q=0 throughout, hence n-dimensional maximal totally singular spaces. Indeed fullness makes the support a subspace by orthogonality and B is nondegenerate. On it the signs satisfy

    s(u+v)=s(u)+s(v)+β(u,v).

Here β restricts to an alternating symmetric form. Arbitrary basis signs extend uniquely by adding the pairwise β terms. Differences of sign assignments are linear. Ignore signs off the support as in `same`.

Fix Y and a letter (c,r) leading to Y. Necessarily c∈L and r is its sign. Y itself is the only predecessor already forcing c. Any other predecessor meets L in a hyperplane H avoiding c. Indeed the update keeps its intersection with c-perp and adds c, so H is exactly that intersection. Conversely H-perp modulo H is a nonsingular quadratic plane containing the singular line L/H. There is exactly one other singular line. To see this, take a partner pairing to 1 with the first generator and add that generator if necessary to make the partner singular. Their sum is nonsingular. The other line lifts to the unique alternative support, with two extensions of the prescribed signs on H. Both admit the letter and both return Y by the fusion rule. There are 2^(n−1) hyperplanes avoiding c (kernels of functionals taking value 1 there). This gives 1 + 2·2^(n−1) predecessors. The same description shows that every neighboring pair can be traversed in either direction with suitable letters.

## The maximization disappears

Write H = ker h inside L, with h(c)=1. Let e be the sign difference on D. There are two cases.

* If h vanishes on D, the alternative support meets U in dimension dim D + 1. Indeed U ∩ H-perp has dimension n − (dim H − dim(U ∩ H)) by the B pairing, hence dim D + 1. Its image modulo H is the other singular line, since no element of U ∩ L lies outside H. When e=0 exactly one sign extension agrees on this larger intersection. When e≠0 both disagree.
* Otherwise U ∩ H-perp has dimension dim D and already contains D. Its intersection with the alternative support is D ∩ H. Both extensions agree with S there exactly when e vanishes on D ∩ H, i.e. e=0 or h restricted to D equals e.

Consequently every predecessor apart from Y lies at index j−1 or j+1. Count the ones at j−1.

* **Agreement.** Only h vanishing on D helps, with one of its two signs. If c lies outside D there are 2^(k−1) such h, otherwise none. For k=0 the count is zero. Thus the maximum is cⱼ.
* **Disagreement.** Both signs help exactly when h restricted to D is 0 or e. For c outside D each restriction contributes 2^(k−1) choices. For c in D, only e can work and contributes 2^k choices if e(c)=1, zero otherwise. Choosing c with e(c)=1 attains 2^(k+1) helpful predecessors, again cⱼ.

This already proves the distance formula by descending to index 0, since every transition changes the index by at most one and every positive index has a descending neighbor.

It remains to justify always maximizing the number closer to S. This is **not** monotonicity in distance. Put Δ_t(i)=a_t(i)−a_t(i+2) for 0 ≤ i ≤ n−1. Subtraction gives

    Δ_{t+1}(i) = Δ_t(i) + cᵢ Δ_t(i−1) + (N−c_{i+2}) Δ_t(i+1).

Again zero coefficients omit endpoints. All coefficients are nonnegative and Δ₀ ≥ 0. Thus the nearer of the two possible indices never has a smaller count. At index 0 all neighbors are farther, and at n+1 all are nearer. A letter that reaches Y includes Y itself, so it also dominates truncation. The [capacity recurrence](README.md) now gives the displayed linear iteration by induction. Adjacent monotonicity would be false already for n=2 at t=4, where the row is (65,44,48,32).

## Multiplicities and growth

For each k choose D in U in the Gaussian binomial [n choose k]₂ ways. In D-perp modulo D, choose a singular complement to U/D. One exists by choosing dual partners to a basis of U/D and adding elements of U/D to cancel each partner's own q and the mutual B pairings, one triangle of the pairing matrix at a time. Relative to one such complement all others are graphs of alternating matrices (the condition is vᵀMv=0 for all v). There are 2^(k(k−1)/2) of them. Multiply these two factors to get G_k. Of N sign extensions on each support, 2^k agree on D. Add

    2^k G_k to weight w_k,    (N−2^k) G_k to w_{k+2} when k<n.

The total is N ∏(1+2ⁱ) by expanding the product using the Gaussian binomial recurrence. The minimum is w·a_T. For n=2, w=(1,6,11,6), giving 1,7,39,205,1049 states at horizons 0 through 4. The first move reaches just seven states. By two moves the minimum already exceeds the entire 24-state predictive space.

Divide the update matrix by N+1 purely to compute its powers. The resulting finite irreducible chain has a self-loop everywhere. Its stationary weights satisfy p₀=1 before normalization and p_{j+1}=p_j(N−cⱼ)/c_{j+1} by detailed balance. Convergence therefore gives

    minimum / (N+1)^T → (Σ w_j) / (Σ p_j).

For two wires p=(1,4,6,3), so the limit is 12/7. This auxiliary matrix describes a count, with no law for which answers are selected. At fixed n the binary capacity grows by log₂(N+1) bits per step asymptotically, even from one fixed start.

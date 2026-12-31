# 67 · Which readings come from one population?

[Obstruction on triples, 64](../../bridge/obstruction/README.md) · [Exact finite depths, 68](../extension/README.md) · [Retained frame, 69](../selector/README.md) · [Uniform matrix realization error, 72](../charge/README.md) · [Checks](check.py) · [Formal identities](Law.lean)

Does a labelled pair factor? Can the same pair be seen on all edges of a random finite set? Does a recorded observable have the same distribution in *each* hidden population? The least relevant order depends on which question the instrument asks.

## 1. An exact hierarchy

Let X be compact metric, P a symmetric probability table or Borel pair law, ρ its one-slot law, Δρ its diagonal copy. Order n means a permutation-invariant n-tuple giving P on every pair of distinct slots. No consistency across n is required.

* For **iid labelled** draws the necessary and sufficient condition is $P=\rho^{\otimes2}$, already testable at order two.
* For finite X, order n is the convex hull over integer occupancy vectors v of total n of $(vv^T-\operatorname{diag}v)/(n(n-1))$. This follows by randomly permuting each multiset. On general X the same test on every finite Borel partition suffices. Assign representatives on partitions of mesh going to zero, lift, take a weak subsequential limit and use uniform continuity of pair tests.
* Having every order is equivalent to $P=E q^{\otimes 2}$ for a random probability q. Equivalently every finite partition table is **completely positive**, a sum of outer squares of nonnegative vectors. Normalize each nonzero vector by its sum, with mixing weight that sum squared. The same representative and compactness argument on probabilities of probabilities proves sufficiency. Necessity follows by integration, since the normalized finite hull is compact. Ordinary PSD tests omit the nonnegativity on the factors.
* Direct proof with an error estimate: for the empirical q of any order n extension,
$$E q^{\otimes2}=(1-1/n)P+\Delta\rho/n.$$
For h slots the TV error between the extension marginal and $E q^{\otimes h}$ is at most $1-(n)_h/n^h$, by conditioning independent indices on no collision. A random permutation of n different objects attains this **empirical** error. Pass to a weak limit of laws of q as n grows. Conversely sample conditionally iid. For a prescribed infinite joint law the same subsequence works at every fixed h, recovering all marginals.

If only a continuous symmetric pair reading is kept, impose the corresponding linear tests on the extension, allowing the labelled table to vary. The same compactness argument works for these closed constraints. For instance [68](../extension/README.md) gives the exact first impossible order seven at the false minimum, despite PSD positivity. This differs from the stronger **common-law moment** test with three draws. Even arbitrarily high finite orders can fail to force the correct third reading when the pair is extendible, as [69](../selector/README.md) proves.

## 2. The extra requirement for a single population after loss of labels

Fix countably many symmetric continuous readings $0\le f_j\le1$ and targets $b_j$. A determining family can encode an entire distribution. Write $B_j(q)=\int f_j\,dq^{\otimes2}$. There exists one probability q meeting every target **iff** there are extensions to unbounded orders with
$$
 E f_j(1,2)\to b_j,\qquad E f_j(1,2) f_j(3,4)\to b_j^2
$$
for every j. The forward construction is iid. Conversely pass to the limit above. The two equations force zero variance of every $B_j(q)$ on the directing law. Intersect countably many full-measure events. The same directing variable serves all four slots.

On any given order n extension, $n\ge4$, put $b=E f_{12}$ and $V,D,H$ equal to the variance of $f_{12}$ and its covariances with $f_{13}$ and $f_{34}$. The ordered off-diagonal average A satisfies
$$
 E(A-b)^2 = [2V+4(n-2)D+(n-2)(n-3)H]/[n(n-1)] =: v .
$$
Count the second ordered edge by how many indices it reuses. The empirical population satisfies $|B(q)-A|\le1/n$. Thus for any summable positive weights $w_j$ some **single** realized population on at most n atoms obeys
$$\sum w_j(B_j(q)-b_j)^2\le\sum w_j(\sqrt{v_j}+1/n+|E f_{j,12}-b_j|)^2.$$
Use the triangle inequality in mean square then average. Extensions are genuine joint measures here. Merely introducing variables for pair or triple moments in a PSD program does not imply extension.

Fourth order is sharp for detecting constancy of a general *conditional pair reading*, even given every labelled triple probability of an infinitely exchangeable law. Draw signs on an antipodal W axis iid given bias u (mean sign). Compare $u=\pm3/5$ equiprobably with $u=0,\pm1$ of masses $16/25,9/50,9/50$. Moments through three agree, so every triple agrees. For the collision reading the conditional mean is $(1+u^2)/2$, and disjoint covariance is respectively 0 and $36/625$. Their four-slot TV distance is $72/625$. This is a price example too, since the W-axis pair price is $.14+8\,1_{\rm equal}$. Both examples have a pair reading achievable by one population. Four slots diagnose whether the actual hidden populations individually give that reading.

## 3. Exactly when geometry follows

Write $\mathcal B=\{B(q)\}$ for the compact set of reading vectors. A feasible b forces **every** conditional population to give b under infinite exchangeability precisely when b is extreme in the closed convex hull of $\mathcal B$. Indeed a nonconstant coordinate can be split above and below its mean, contradicting extremality. Conversely any nontrivial segment through b gives a counterfeit by mixing the two representing laws, which exist by compactness of the space of directing laws. To force one geometry modulo an admitted group preserving the readings one needs in addition that $B^{-1}(b)$ be that orbit. With authenticated labels and a desired family G of populations, the more general criterion in finite reading dimension for closed G is that no point outside G participate with positive weight in a finite convex representation of b. Indeed positive outside mass gives positive mass on a compact subset outside G. Replace that part and the remainder separately by finite mixtures via Carathéodory.

In particular a supporting price with gap at least $c\,d(q,G)^2$ bounds the conditional mean squared distance by the observed excess divided by c. [69](../selector/README.md) gives this on the actual finite bank, then uses labelled entries to identify the mixing law. A stationary occupation marginal supplies neither conditional independence nor the disjoint-pair equation. Those are hypotheses of the respective experiments. The objective prices two independent samples. It supplies no rule for when one happens.

[Exact enumeration log](check.log) · [Lean log](lean.log). The measure arguments are written proofs.

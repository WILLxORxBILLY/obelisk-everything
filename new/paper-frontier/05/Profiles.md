# T1–3 · From binary readings to stable clique profiles

## T1 · A restriction on a proposed realization

Given jointly available binary readings $f_i$ on a finite case set and prices $a_i\ge0$, let $d(u,v)=\sum_i a_i |f_i(u)-f_i(v)|$. This counts disagreement in an entire record. It uses [F12–17](../MAP.md) with supplied weights. It need not equal the least adaptive cost to distinguish two cases. Conversely any finite cut sum has exactly that realization if the cuts may be supplied. In the symmetric [F2 frame](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md#L1), adjoin a new anchor for each cut and set its comparison to each case to that bit, symmetrically, all other entries zero (add a separate witness pair if all readings vanish). This constructs an enlarged interface. It grants no new sensors in an existing run.

Write $A=\sum a_i$ and $p_i=\mathbb E_\lambda f_i$. [Tomar's mass](https://www.alphaxiv.org/abs/2612.euclidean-prices-tensors-graphs.pdf#page=31) obeys the exact identity
$$C(d)=A-\min_\lambda\sum_i a_i(2p_i-1)^2.$$
Expand two independent draws. Hence a unit-mass configuration can be read by a single randomized binary query with disagreement probabilities exactly $d$ iff it is a convex combination of cuts, and **every** such implementation must use simultaneously unbiased bits under any maximizing law. Conversely a jointly unbiased collection yields unit mass for every probability mixture. A laminar family gives tree distances by joining inclusion parents with lengths $a_i$ after combining equal cuts, and every tree gives these tests by deleting edges and rooting. Finite Hilbert configurations also give cut sums by Gaussian projection followed by integrating level cuts, rescaled by $\sqrt{\pi/2}$. Finitely many distinct cuts occur.

Unit mass alone fails already on three cases with all distances $3/4$. The uniform law maximizes, yet every single bit separates at most two pairs and the required sum is $9/4$. The minimum total cut weight is $9/8$ by the same bound and equal singleton weights $3/8$. This is the normalized equilateral tripod in [8.5](https://www.alphaxiv.org/abs/2612.euclidean-prices-tensors-graphs.pdf#page=32). Each deterministic cut also gives a spectral price by matrix flattening rank. A random choice of flattening realizes the *mean log* price, with no general additivity of the geometric mean of ranks on direct sums.

## T2 · Quantitative version of 8.40 for trees and Hilbert spaces

Let the edges of a graph be partitioned into $t$ cliques of common odd size $s\ge3$. Call a three-color count vector balanced when no count exceeds $(s-1)/2$. Let $\beta$ minimize the number of exceptional cliques over one global coloring and **one ordered** balanced vector required on all remaining cliques. For $\mathcal M$ either trees or Hilbert metrics, with $\kappa$ the supremum of the normalized edge sum in that class,
$$
\epsilon_{\mathcal M}\beta\le ts^2/4-\kappa_{\mathcal M}
\le ts^2/4-L\le s^2\beta/4,\qquad
\epsilon_{\rm tree}=\frac1{64s^2},\quad
\epsilon_{\rm Hilb}=\frac1{256s^4}.
$$
The argument supplies a decoder, uniform in the number of vertices and the dimension. It also applies to positive fractional covers in which weights of cliques containing each edge sum to one, with $t$ and exceptions counted by weight. This is a written derivation. [8.40](https://www.alphaxiv.org/abs/2612.euclidean-prices-tensors-graphs.pdf#page=61) proves the exact case and cites [114](https://doi.org/10.5281/zenodo.25519849) for related quantitative questions. No claim of priority or optimal constants.

Normalize $C=1$, so $d\le1$ by two-point tests. Put $\delta_Q=s^2/4-\sum_{e\subset Q}d_e\ge0$ and $\mu_Q$ uniform. For two cliques let $w=s(\mu_Q-\mu_R)$. Testing their midpoint and expanding gives
$$-w^TDw\le4(\delta_Q+\delta_R).$$
On a tree the left side is twice the integral of squared integer cut imbalances over edge length. The integral of **absolute** imbalances equals the minimum total matching length between the two lists. Indeed any matching must cross those cuts at least that often, and matching opposite leftovers recursively at each parent attains the bound. Thus matching cost is at most $2(\delta_Q+\delta_R)$.

In Hilbert space project the finite span on a standard Gaussian linear functional. The expected line energy is $\sqrt{2/\pi}$ times the original energy. With probability at least $1/2$ every cross distance survives at least a factor $1/(2s^2)$ by the normal density bound and a union bound. On that event the line matching cost is at least the original minimum divided by $2s^2$. Line energy always dominates twice line matching cost. Consequently the original minimum is at most $8s^2(\delta_Q+\delta_R)$.

Keep cliques of deficit below $\epsilon_{\mathcal M}$. Unless none remain, choose one reference. Each kept clique matches it with total cost below $\rho=1/(16s^2)$. Connect reference points at distance at most $2\rho$. Their components have diameter at most $2(s-1)\rho$. Every kept vertex is within $\rho$ of exactly one component, even if it occurs in different cliques. The component counts are identical by the matchings.

No component contains a majority. For the reference law $\mu$ of deficit $\delta$, test $\mu+h(e_i-e_j)$ for two of its vertices and $h=\sqrt\delta/s$ (take a limit for zero deficit). The potentials $D\mu$ differ by at most $2\sqrt\delta/s$, since $2h$ times their difference is bounded by $2\delta/s^2+2h^2d_{ij}$. Their average is $1/2-2\delta/s^2$. A majority would give a potential at most $1/2-1/(2s)+2(s-1)\rho$, strictly too small. Sort component counts decreasingly and assign each to the lightest of three bins. At the first overflow with previous lightest load $b$ and new size $k$, we would have $b>0$, $k\le b$, hence $s+1\le2(b+k)\le3b+k\le s$. This proves balance. Color any untouched vertices arbitrarily. The discarded weight is bounded by total deficit divided by $\epsilon_{\mathcal M}$.

Conversely the nonexceptional cliques alone have crossing counts $(t-\beta)(m_1m_2,m_1m_3,m_2m_3)$, giving $(t-\beta)s^2/4$ by 8.1. Adding counts cannot decrease this formula, by direct differentiation on its two regions. Finally 8.5 realizes $L$ on a tripod whose three leaves embed as a Euclidean triangle. This proves all inequalities. There is no corresponding unrestricted CAT(0) assertion, in view of 8.44–46.

## T3 · A factor of three in Corollary 8.28

For a simple cubic graph $X$ on $n$ vertices let $r$ be the minimum number of edges to delete for a proper three-edge-coloring. The minimum number of monochromatic adjacencies in its line graph is **exactly $r$**. From a coloring delete one endpoint per conflict in the line graph. Conversely color after optimal deletion, then reinsert vertices in any order. At most four neighbors are already present, so some color appears at most once. Thus each insertion adds at most one conflict. This argument works with $k$ colors up to maximum degree $2k-1$.

For three classes $\omega(x,y,z)\ge3(x+y+z)/4$. In the interior this is $\sum (xy)^2\ge xyz(x+y+z)$ by squared differences. Outside, $(a+b)c\le ab$ gives $c\le(a+b)/4$ when $a+b>0$. Since the line graph has $3n$ edges, [8.28](https://www.alphaxiv.org/abs/2612.euclidean-prices-tensors-graphs.pdf#page=53) sharpens to
$$10^{-6}r\le 9n/4-\kappa_P\le 9n/4-L\le 3r/4.$$
The left inequality is Tomar's. The same upper bound on $9n/4-\tau$ needs only H13 via 8.2. The lower bound for that deficit retains the paper's geometric hypotheses. The improvement concerns the stated general estimate. It does not evaluate the exponent of a new snark.

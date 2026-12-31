# 84 · When does an observer know the price?

[Beal sampling, 69](../../consistency/selector/README.md) · [Actor controls, 77](../../realization/probes/README.md) · [Reference test, 80](../../realization/controlled/README.md) · [v6 generator](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/PairFold.lean) · [X9](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8c95d95bc14fc9c6fee22a826e8e57540a87ff93/new/paper-frontier/06/Walk.md) · [PairFold-6-v1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2371b26c67a71e43b98698e79f5e2e7bc29f05b/new/paper-frontier/07-walk/PEERS.md)

**Exact distinction.** For a given finite symmetric price matrix, the last nonzero mixed difference determines its first guaranteed acquisition time from full PairFold profiles. This is sharp even among mixtures of two independent-draw experiments. The six Beal centers need one tick with full profiles, three under the installed peer schedule. Fifteen unsigned axes need ten in the best order absent the promise of 77. With that promise a single initial profile in a specific order identifies the optimizer but needs nine ticks to determine every price.

All clocks below count steps of an explicitly supplied sensor. Nothing here infers a time law from static prices or supplies one in the native language. We compare through a common *measured table*. All prices refer to the normalized lower crossing, fixed trace one, word spectrum, and fresh fair signs unless otherwise stated.

## 1. A sharp functional version of X9

Let $P$ be a symmetric probability table on n authenticated bins, $n\ge2$. The ordered pair is folded to an unordered one by adding mirror masses, leaving the diagonal unchanged. Observe the two distributions of minimum and maximum initially and after every step through time t. A tick chooses one of four directed coordinate moves uniformly, holding on a blocked move, then sorts. The unfolded update is $P+(DP+PD)/4$ with D the symmetric reflecting path Laplacian. This is exactly the supplied v6 fold by exchange symmetry. Let C be any known symmetric pair price on these same bins. Define $d_i=e_i-e_{i+1}$, $0\le i<n-1$.

**Theorem.** The least t determining $\langle C,P\rangle$ for all such preparations is
$$
 \max\big(\{0\}\cup\{j-i:0\le i<j<n-1,\ d_i^TCd_j\ne0\}\big).
$$
This remains the least time even when $P=E ww^T$ with w a random probability law, the conditional draws being independent. If instead w is fixed and sampling iid, the initial profiles already recover w as half the sum of the two endpoint laws.

Indeed differences between initially tied tables have zero marginal. Write the difference as $\sum H_{ij}d_id_j^T$ by telescoping, with H its upper-left rectangular prefixes through cuts i and j inclusive. Symmetry makes H symmetric. The diagonal is zero by the cumulative maximum readings. Each tick sends H to the sum of its four neighbors divided by four with zero outside, by summing the Laplacian across the cuts. Hence a first occupied band of positive distance k gives no earlier signal. At tick k the diagonal generating polynomial is
$$
 2\,4^{-k}(1+z)^k\sum_i H_{i,i+k}z^i .
$$
This counts shortest paths from either reflected band. It cannot vanish on a nonzero band. Thus histories agree through t exactly when all prefix bands through t agree. Pairing with C proves sufficiency. For necessity compare two context mixtures. In each choose an equiprobable sign and set $w=\mathbf1/n\pm\epsilon(d_i+d_j)$ in one experiment, $w=\mathbf1/n\pm\epsilon(d_i-d_j)$ in the other, $0<\epsilon\le1/(2n)$. Their table difference is $2\epsilon^2(d_id_j^T+d_jd_i^T)$ and their price difference $4\epsilon^2d_i^TCd_j$. Both are infinitely extendible by retaining w. They need not be the product of their common marginal.

There is also a sharp zero-tick **product** test in this model. If $P-pp^T$ is PSD with marginal p, then $P=pp^T$ iff each initial cumulative maximum equals the corresponding squared cumulative marginal. The diagonal tests annihilate each prefix by PSD, the constant is already annihilated, and these span. Omitting even one interior cut allows $w=p\pm\epsilon d_i$ at that cut for interior p. The statement uses authenticated bins. A single common-unitary invariant scalar cannot be substituted for all their endpoint profiles.

## 2. The six-bin peer fixture

Use the six vertices of the Beal bank as bins. Given centers i and j draw the two unsigned edges independently and uniformly from the two stars, with independent fair signs. This is a specific preparation, allowing a joint center table and requiring disclosure of those centers to the sensor. The [edge price of 77](../../realization/probes/README.md#2-which-law-is-priced) gives
$$
 C_{ij}=.94+(1016/625)1_{i\ne j}.
$$
Distinct centers share one of 25 ordered edge choices, and 12 of the 25 are disjoint. Thus a common center attains exactly .94. Independent resampling from d adds $(1016/625)(1-\sum d_i^2)$. The center-diagonal test applies to the matched Beal probabilities without modifying them. This is a price of a specified coupling, not permission to replace independent draws in the original objective.

Only neighboring cuts have nonzero off-diagonal mixed differences, equal to $1016/625$. With full profiles the time is one. Now install precisely the peer [six.json](six.json), copied from [this commit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2371b26c67a71e43b98698e79f5e2e7bc29f05b/new/paper-frontier/07-walk/six.json). The cumulative maximum gap at time t and cut i is $y_{ti}$. For equal initial profiles and $X=2H$ off diagonal,
$$
 \sum_{i=0}^3 X_{i,i+1}
 =-8 y_{10}+4 y_{12}+128 y_{30}-64 y_{31}+(64/3)y_{32}.
$$
Multiply by $1016/625$ for the exact price difference. One can subtract any table with the observed profiles and add back its known price. The [five nonzero coefficients](taps.csv) follow by multiplying the adjacent selector by the peer physical inverse. They are unique in the ten installed taps since the matrix is nonsingular. The two-context example at cuts 3,4 is invisible through tick two under those taps and changes price. Thus three ticks and these five readings are necessary and sufficient **among the installed taps**. Missing any required tap leaves an invisible linear direction by invertibility. These directions are realizable differences of context mixtures by combining the two-context constructions above with common mixture weights proportional to their absolute coefficients and swapping signs as needed. The last-corner direction at 0,4 changes no price, even though reconstructing that table needs the fourth tick.

## 3. What the elementary comparison graph detects

Use the 15 vertices of the line graph of the complete graph on six sites. Let B be adjacency, D disjointness, and I equality. The [native](Static.obl) checks the binary pairing table on the actual F18 profiles, with vertex labels $(0,1,2,7,11,15)$ and edge profile their XOR. Thus B is exactly the common binary comparison. Coincidence of edge labels, or four distinguishing binary coordinates, is a separate reading. On this supplied spectrum the actual price matrix averaged over fresh signs is
$$
 C=.14\,\mathbf1\mathbf1^T+4I+4.72D .
$$
The coefficients come from the spectral calculation in 77. The graph alone does not prescribe them. For $P=E ww^T$ put $q=\langle B,P\rangle$, $u=\langle D,P\rangle$. Then
$$
 L-.94=4(.8-q)+.72u .
$$

The exact peer correspondence here is with [the newcomer contact count g](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bedf8ac9baff6e9af5736346cb8a198bada58865/new/report-parity/operation/WAITING.md#upper-bound). Given $t>0$ nonzero profiles with multiplicities $n_e$, set $w_e=n_e/t$. Then $g=\sum_{e,f} n_e B_{ef} n_f=t^2 w^TBw$, including the same zero diagonal. Thus $g/t^2$ is precisely the conditional comparison probability with replacement. Sampling distinct individuals changes the denominator to $t(t-1)$. The peer's sampling of ready ordered acts is a third experiment. We use its elementary clique argument below and prove the converse at equality. Neither the waiting-time potential nor the two-walker generator is a Finster price.

**One random comparison probability identifies optimality but generally misses price.** For fixed w, move all mass of any two positive nonadjacent vertices to the one with the larger weighted neighbor sum. Adjacency probability cannot decrease because neither vertex has a loop and their mutual term is zero. At a clique of size at most five it is at most .8 by Cauchy. Equality at the end needs a uniform star, since five pairwise intersecting edges are a star. There could have been no last move into this star at equality. The disappearing vertex outside the star has only two neighbors there, whereas the surviving one has four, so that move would strictly improve q. Consequently $q=.8$ iff every conditional law is a uniform star almost surely, precisely the optimizers in this model. Yet a singleton edge and a half mixture of two disjoint edges both have q zero and different u. Without fair signs even optimum detection fails, since polarizing a star raises L by .8 without changing B.

In the [77 regime](../../realization/probes/README.md#3-all-the-hidden-populations-and-the-sharp-price-interval), the single-actor laws through four slots match a retained center with strictly positive prior d. There are exactly 168 possible component rows, each uniform on five axes, so $u=.8-q$. Here q determines both price and optimality. The established eleven-setting minimum applies to fixed disjoint actor pairs with two independent targets. Directly comparing the two sampled profiles or recording the minimum and maximum of their authenticated labels changes the observable. It does not implement that menu at a discount.

## 4. Optimal ordering and a static separating form

For arbitrary random w on the fifteen axes the minimum full-profile time over fixed orders is **ten**. The [ten column](order.csv) attains it by the [mixed stencil](band.csv). A depth-nine design would require all mixed differences at separation at least ten to vanish. In particular write the first four bins as $a_0,\ldots,a_3$ and the last four, reversed, as $b_0,\ldots,b_3$. Every adjacent cross difference in this $4\times4$ subtable except possibly at adjacent indices $(2,2)$ must vanish, since the associated gap is $13-i-j$. Normalize the first two edges by site permutation to 01 followed by 02 or 23. The independent [reader](replay.py) exhausts the ordered first four and compatible disjoint last four with exactly those eight conditions, obtaining no assignments. Here disjoint lists mean no bin in common. The [generator](check.py) instead telescopes differences to the outermost row and column, testing $i+j\le5$ on positive outer indices. With prefixes of total lengths 3 through 7 it retains 26, 98, 346, 174, 60 choices, then zero. At depth ten the pair of cuts 1 and 11 in the displayed order witnesses necessity.

Take now the 77 promise and the alternate [zero column](order.csv). Put $b_i=5w_i\in\{0,1\}$, $p_i=\sum_{j\le i}b_j$. The two coefficient columns l and h in that file satisfy
$$
 \sum_i(l_i b_i+h_i p_i^2)\ge2\,1_{\rm nonstar}
$$
on every one of the [168 rows](stars.csv), with zero on each star. Expectation uses only the initial observation, since $E b_i$ is five times the marginal and $E p_i^2$ is 25 times the cumulative maximum. Thus one full profile at time zero forces the exact retained-star law when its target values hold. The star probabilities then follow from degree means as in 77. This is a finite dual bound on nonstar probability even when the initial profile differs.

In the very same order, **price requires exactly nine ticks** under that promise. The [price dual](price.csv) expresses $25u$ at each component by columns $b_i$ followed by $p_i p_{i+j}$ ordered first by $j=0,\ldots,9$ then $i=0,\ldots,13-j$. These products have observable expectations by §1. Conversely the [signed column](stars.csv) gives a relation annihilating all columns through tick eight, pairing to 32 with $25u$. Its entries have magnitude at most four. The two distributions $1/168\pm\mathrm{signed}/672$ are probabilities with uniform edge means, hence identical target one-actor laws at every cohort size by 77. They differ in price by $4.72\cdot64/(672\cdot25)$. To realize any strictly positive d, retain a fraction $6\min_i d_i$ of the experiment and fill the remainder with common stars of masses $d_i-\min_j d_j$. These are genuine directing distributions, with conditional independent draws. Without the 77 promise this particular order takes thirteen ticks.

## 5. A calibrated fresh reference

Use the [two experiments of 80](../../realization/controlled/README.md#1-the-test) with the finite price C and $T=P-pp^T\succeq0$. On the marginal support, the fresh-reference difference J vanishes iff $T=0$. Indeed each $C_x$ on the support is then killed by T. Constants are killed too. The restricted matrix $4I+4.72D$ is nonsingular, since an integer disjointness submatrix cannot have the nonintegral rational eigenvalue $-50/59$. This identifies a single directing law in the iid-mixture model. A retained mixture of different stars can be optimal conditionally and fail this product test.

For full support a more precise result uses the sum $J_*=\sum_x T(C_x,C_x)$, measured by inserting the weight $1/p_x$ on the independent anchor. On the constant complement the two eigenvalues of C are $-254/25,218/25$ by the checked characteristic polynomial. Therefore
$$
 25J_*=-36\langle C,T\rangle+(55372/25)\operatorname{tr}T.
$$
The trace is the excess bin collision probability. Thus the weighted reference and collision determine the price correction exactly. Neither alone generally suffices. At uniform p use equiprobable directors $p\pm\epsilon v$ for a unit eigenvector in each of the two spaces. Equal small amplitudes tie collisions, and amplitudes inversely proportional to the absolute eigenvalues tie the reference. Both comparisons give opposite signs of the price correction. These are statements on this finite graph. Full simultaneous-unitary observations or continuous spectra have different identifiability limits as in 80.

[Native and exact checks](check.log) · [Independent replay](replay.log) · [Lean algebra](Static.lean) · [Axiom reports](lean.log). Run the enclosing verification driver or run both Python files with assertions enabled and B set to the native executable, then Lean 4.36 with matching Mathlib. The native checks concern comparisons, the Python checks cover the original fixture and graph duals, and Lean checks scalar identities.

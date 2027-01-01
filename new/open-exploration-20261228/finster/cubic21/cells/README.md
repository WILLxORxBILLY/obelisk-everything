# 133 · A 26-shape stopping rule using only positive populations

[Actual excess, 72](../../consistency/charge/README.md) · [Strict insertion, 34](../../boundary/probe/README.md) · [Local stability, 107](../../oneside/jets/README.md) · [Uniform support convergence, 113](../../partners/relative/README.md) · [Rounding, 127](../round/README.md) · [Cubic probes, 131](../cone/README.md) · [Signed test, 132](../stop/README.md)

**Theorem.** At $7/172$, the unrestricted inequality with W and D as the only equality orbits holds if and only if for **some** integer $N\ge26$ the following two systems are both empty. The largest table has N sites. Neither system needs a determinant extremum, an inverse, a pivot, an auxiliary pair law, a spectral cutoff or a prescribed isolation radius. At N = 26 the within-group allowance is at most 11/80 of the **observed** scatter. At N = 29 it is at most one tenth. This gives a second reduction to 26, now for equality as well as sign. [134](../pack/README.md) finds explicit survivors through level 258 and replaces the sparse test.

The only supplied geometry used to set the counts and radii is the two known equality examples, their insertion theorem and their local coercivity. There is no independent short test. The reduction applies to continuous and atomic laws.

## 1. Finite systems

Use compact Z, K and I of 72. Distances use $\|z\|^2=\operatorname{tr}(z^*z)/4$. Require a **positive probability** q on priced sites (merge coincidences when testing model equality). Set $c\le0$ and require $G=K-cJ$ PSD on the listed union, where J is the all-ones matrix. For a probability r on that union set
$$
 \sigma(r)=\sum_j r_j K_{jj}-I(r)=
 \tfrac12\sum_{ij}r_i r_j(G_{ii}+G_{jj}-2G_{ij}).
$$
It is the variance of Gram vectors for G, independent of c. All tests use the true four product roots with multiplicities. No fitted signed weights enter this report.

* **Sparse ball.** List at most $N-1$ priced sites and one support mark y, which may coincide with a priced site. Require
$$
 q(B(y,1/8))\le 1/17,\quad K(y,q)=c,\quad
 0\le I(q)-c\le \sigma(q)/(N-4). \tag{1}
$$
The ball is open.
* **Small groups.** List at most N priced sites. Partition into $1\le l\le16$ nonempty groups of diameter at most $1/2$. Write $p_j$ for the group masses and $q_j$ for the conditional probabilities. Require $p_j>1/17$, exclude q equal to either uniform model up to unitary, and require
$$
 0\le I(q)-c\le\frac{\sum_j p_j\sigma(q_j)}{k_l(N)}. \tag{2}
$$

Use $k_l(N)=N-47l/40$ except that $k_{16}(26)=80/11$. For example at $N=26$ (1) has divisor 22, and (2) has divisor at least $80/11$. These are finite semialgebraic tests over the rationals, allowing disjunction over sizes, assignments and partitions. Membership in a model orbit uses one common unitary and the matching weights. A negative price in either system gives a physical defeat by 72. A feasible system with positive price is only a failure to certify at that level.

## 2. Why every failure supplies a system at every level

Assume the conjecture fails. Choose a global compact minimizer P with $I(P)=c\le0$ that is neither model. It exists by 72. On its support the rows against P equal c, and G is PSD. This follows by subtracting the mass times P in the conditional positivity statement of 72. In the resulting Hilbert space let V be the Gram map. It is continuous by the squared distance formula and $\int V\,dP=0$.

**If an open ball at some supported y has mass at most $1/17$**, use the random compression in 127 preserving the mass, that ball probability and the y row. Use the disjoint union of the compact closures of the inside and outside labelled supports. This makes the indicator test continuous. After forgetting the label no outside atom can enter the open ball. Take $n=N-1,d=3$. Then $E q=P$ and $E[I(q)-c]\le \sigma(P)/(N-3)$ by applying 127 to the coordinates of V and summing by monotone convergence. But $E\sigma(q)=\sigma(P)-E[I(q)-c]$. This gives (1) in expectation and hence some realization. The y row is exact on every packet.

**Otherwise** take a maximal subset of the support at pairwise distances at least $1/4$. Its open eighth-balls are disjoint, so there are at most sixteen centers. Partition by nearest center with fixed tie breaking. Each group contains its center's open eighth-ball in the support. Maximality gives diameter at most $1/2$. Let $P_j$ be the conditional law and $p_j$ its probability weight.

For each group draw $n_j\ge1$ samples from $P_j$, independently across and within groups conditional on the counts, placing mass $p_j/n_j$ on each draw. Counts are chosen independently of the draws. This is a construction of a mixture of true populations q, with $E q=P$. For fixed counts, direct expansion gives
$$
 E[I(q)-c\mid n]=\sum_j p_j^2\sigma(P_j)/n_j,\qquad
 E[\sigma(q_j)\mid n]=(1-1/n_j)\sigma(P_j).
$$
Cross terms between the changes of different group means have zero expectation. The second formula keeps the loss of measured variation. It is therefore enough that
$$
 \sum n_j\le N\ \text{always},\qquad E(1/n_j)\le1/(1+k p_j),\quad k=k_l(N). \tag{3}
$$
Then (2) holds in expectation. Moreover almost surely q cannot be a uniform model. If the original support contains all sites of a model Q, stationarity gives $K(P,Q)=c\le0$. Strict insertion of 34 in compact form (113 §2) forces $c=0$ and P supported on Q, hence uniform by the model table. That contradicts the choice of P. This justifies excluding the models even when (2) holds only with equality.

### Exact allocation including integer costs

For real $u\ge0$ put $m=\lfloor1+u\rfloor$ and
$$
 \phi(u)=2m+1-\frac{m(m+1)}{1+u}.
$$
This is the least expected positive integer n with $E(1/n)\le1/(1+u)$. Indeed $n+m(m+1)/n\ge2m+1$ by consecutive integrality. Mix m and $m+1$ with mean $\phi(u)$ for equality. The **exact** criterion for (3) is $\sum_j\phi(kp_j)\le N$. To couple the roundings add one dummy fractional coordinate to the fractional parts so their total is an integer. Any such vector is a convex combination of zero-one vectors of the same total. Vary two fractional entries oppositely to their endpoints and recurse. Drop the dummy. This achieves the means without ever exceeding N.

By AM–GM the excess over $1+u$ is at most $(\sqrt{m+1}-\sqrt m)^2\le3-2\sqrt2<7/40$. This proves (3) for the generic k above. At $N=26,l=16$ each $p_j<2/17$, so $(80/11)p_j<1$. On this interval $\phi(u)=3-2/(1+u)$ is concave. Jensen gives $\sum\phi((80/11)p_j)\le16\phi(5/11)=26$. For a particular group vector the exact criterion can always be used to increase k. With uniform group masses at $l=16$, a divisor of 10 needs at least $\lceil16\phi(10/16)\rceil=29$ sites. These are exact thresholds for this rounding question.

**Sharpness even for arbitrary positive weights with fixed group masses in the abstract Hilbert problem.** Give the sixteen equal groups mutually orthogonal regular simplices, each centered with M unit vertices in its own space. Take the original law uniform in each. If a packet uses $n_j$ sites in group j, the squared length of its conditional mean is at least $(M/n_j-1)/(M-1)$ by Cauchy. The squared total mean is the sum of these squared lengths divided by 256, while the measured scatter is one minus their sum divided by 16. At most 26 sites minimize the sum of reciprocal counts by assigning ten twos and six ones, giving 11. As M grows the ratio of squared mean to measured scatter is thus at least $11/80$ in the limit and this is attained in the limit by equal conditional weights on those counts. With 28 sites the analogous ratio tends to $10/96>1/10$. The finite controls compute these ratios exactly. This is no lower bound on the best **physical** search size.

## 3. Why successful finite stopping follows from the conjecture

Suppose the full claim true and take survivors along unbounded N, restricting to one branch. Both scatter expressions are bounded by $68/25$ by 72. Hence $I(q)\to0$ and $c\to0$. By compactness, continuity and the assumed uniqueness, pass to a weak limit Q, one of the uniform models. Every listed point approaches the anchor set of Q uniformly. Otherwise take a convergent offending sequence z and apply Gram Cauchy
$$
 |K(z,q)-c|^2\le(K(z,z)-c)(I(q)-c)
$$
and strict insertion. In the sparse case y tends to an anchor of mass at least $1/16$. Its open eighth-ball eventually contains a fixed smaller neighborhood of this anchor, contradicting (1).

In the grouped case the minimum separation in the compact models is greater than one, from the distinct cosines in [16](../../support/codes/README.md). Each group is therefore within one shrinking anchor cloud. Several groups in a cloud are allowed. For q near Q with all listed sites in shrinking clouds, the local result of [107 (2)](../../oneside/jets/README.md) implies
$$
 I(q)\ \ge\ 4\cdot10^{-8}\sum_j p_j\sigma(q_j). \tag{4}
$$
Here are the constants. Eventually $1/5\le t^2\le1/2$. Pass to trace-four shapes $X=z/t$ with weights tilted by $t^2$ as in 72. Multiply the lower bound $.0005 E\delta^2$ there by $(E_q t^2)^2\ge1/25$. Its squared error dominates the mass-weighted sum of within-cloud variances in trace-four coordinates for any alignment, hence the refined within-group variances. Tilted masses are at least $2/5$ times the old masses. Within groups, pair densities after tilting are at least $(2/5)^2$ times the old pair densities. Unit normalization $X\mapsto z$ is 2-Lipschitz for norms at least one. Finally $\sigma(q_j)\le(172/25)\operatorname{Var}_{q_j}z$ by [113 (3)](../../partners/relative/README.md). The product $.0005(1/25)(2/5)^3/(4\cdot172/25)$ exceeds $4\cdot10^{-8}$. The radius on which all the local premises hold has not been quantified here.

Since $1/k_l(N)\to0$, (2) and (4) eventually force zero scatter and zero price. Q's orbit or the other model would be the only possibilities under the conjecture. Both are forbidden. This proves the converse. On the original D support, even before this limit, each permitted group can contain only one distinct site. Thus (2) rejects **every** altered weighting of D. In particular for the false control at $e=2^{-18}$ in 132 every site also has mass above $1/17$, so no y from that support serves in (1).

## 4. Additional tests at no cost in principal sites

In either construction all linear probes have their correct means under a **single** distribution of packets. In (1) or (2) one may subtract from the left of the upper estimate any fixed finite nonnegative combination of $h(q)$ from [131 (2)](../cone/README.md), or of $K(Y,q)-c$ at external probes by first variation. Preserve the separate lower estimate $I(q)\ge c$. The resulting total score still has nonpositive expectation, so some packet works. The choice of branch and, respectively, y or group masses is common to every choice of multipliers. Requiring such a packet for each choice including zero preserves the equivalence. Imposing all the different price tests on one packet would require a further argument.

For **strict** first defeats one can also apply the grouped argument to an inverse column when the grouping premises hold. Use the minimizing probability on the first list in place of the unrestricted minimum to choose a PSD shift on the list, and use $I(\rho)=-ab$ instead of c as the price subtracted in the expectation identity. The original column need not be stationary for this identity, since expected changes are zero. Each linear tail inequality of 131 for that original column can enter the expected score with a nonnegative multiplier, as in 132. Neither the sparse row identity nor the rigidity converse is asserted for such columns.

[Exact quotas and simplex ratios](check.py) · [Independent discrete optimization](replay.py) · [Rational table](budget.csv) · [Formal scalar steps](Groups.lean) · [Dependencies](lean.log). The measure statements, rigidity and compression arguments are mathematical proofs. This reduction leaves the global sign and equality question open.

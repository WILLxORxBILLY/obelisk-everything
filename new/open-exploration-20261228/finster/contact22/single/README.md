# 140 · One positive table and a forced scalar

[Compact problem, 72](../../consistency/charge/README.md) · [Support and rigidity, 113](../../partners/relative/README.md) · [Quota theorem, 133](../../cubic21/cells/README.md) · [Two alternatives, 135](../../cubic21/rotate/README.md) · [Original algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e7f8beab0a26fc7448488cd35b315548e49dc4b3/algorithm-20261223/ALGORITHM.md)

At $\kappa=7/172$ consider the **conjecture** that all independent populations have $S+\kappa T\ge47/2752$ with exactly W and D attaining up to unitary. I prove an equivalence with a single finite test starting at **17 priced sites**. There are zero unpriced marks, zero group assignments supplied by a solver, zero free shift parameters and no second independently selected table. The two cases in the proof are invisible to the verifier. This is an alternative to 135. It need not dominate 135 at the same level.

## 1. The finite question

Use compact Hermitian shapes z with $\tau=\operatorname{tr}/4$, $\tau(z^2)=1$, $t=\tau z\ge0$ and at most two eigenvalues of either strict sign. The entire price matrix is
$$
 K(z,y)=.215\sum r_i^2-.045(\sum r_i)^2-.94 t_z^2t_y^2,\qquad r_i=|\lambda_i(zy)|.
$$
Include zeros, multiplicities and the diagonal. The domain includes arbitrary dependence of radii, orientations and splitting within one draw. The product in the price uses independent draws. Use arbitrary **strictly positive** weights q of sum one on distinct listed sites, merging repetitions. Test all sizes up to $N\ge17$, excluding the two model laws. The model exception tests the supplied matrices and weights jointly up to unitary.

Set $I=q^\top Kq,\ \sigma(q)=\sum q_i K_{ii}-I,\ \delta_{ij}^2=K_{ii}+K_{jj}-2K_{ij}$. For a set C of sites use $p_C=q(C)$ and $q_C$ the conditional probability. The following recipe needs just the price table and weights after the model check.

1. A negative squared distance precludes the final PSD test. Otherwise join pairs at distance **less than 1**. Compute the connected components.
2. Start with $V=\sum_C p_C\sigma(q_C)$. If there are more than sixteen components or any component contains two sites at distance **at least 1/4**, use $V=\sigma(q)$ instead. Equivalently, pay the smaller scatter only on tables where the close pairs form at most sixteen cliques of diameter strictly below $1/4$ and all cross distances are at least one.
3. Put
$$
 k_N=\begin{cases}16(N-16)/(48-N)&17\le N\le26,\\N-94/5&N\ge27,\end{cases}
 \qquad b=I-V/k_N .
$$
A survivor satisfies the one condition
$$
 \boxed{\operatorname{diag}(-b,\ K-b\mathbf1\mathbf1^\top)\succeq0.} \tag{1}
$$
The conjecture is true **iff for some finite N no survivor exists**. This is a finite real-algebraic decision at each level, with the encoding of 72. A positive-price survivor only witnesses the insufficiency of that level. [141](../force/README.md) exhibits one and computes a minimum repair on its carrier.

**Why this scalar is forced.** For fixed q the allowed shifts are exactly $c\ge b,\ c\le0,\ K-cJ\succeq0$, where $J=\mathbf1\mathbf1^\top$. The PSD condition weakens monotonically as c decreases, so taking b loses nothing. Equivalently the least compatible debit is
$$
 D(q)=\max\{ I,\ \sup_{\mathbf1^\top x=1}(I-x^\top Kx)\}.
$$
The supremum uses signed affine x only as a linear-algebra test. A negative direction on the zero-sum space makes it infinite. Otherwise rescale every vector of nonzero mass to one and use continuity for zero mass. This proves $D\le V/k_N$ iff (1), also in singular cases. All shifted Gram queries and their compositions with a scalar budget factor through this one extended real threshold. Two different thresholds are separated by an intermediate budget. This is the coarsest record for **that family of budget answers**. Pricing an enlarged carrier requires more information.

## 2. Why a failure of either kind is detected

If the conjecture fails, choose a nonmodel minimizing law P on compact shapes by 72 with minimum $c\le0$. On its support $K(P,z)=c$ by first variation, and $G=K-cJ$ is PSD by second variation (approximate supported point masses by normalized restrictions, then subtract the total mass times P). Thus $\delta$ is the distance of continuous Gram vectors with mean zero. Every probability q on that support satisfies $I(q)-c\ge0$. No packet on it can equal a uniform model Q. Otherwise $K(P,Q)=c\le0$, and [strict insertion](../../boundary/probe/README.md) in the compact form of 113 forces P into Q and then equal to Q.

**A diagonal fact.** Give the four eigenvalues of z two positive and two negative sign labels, using the zeros for padding. Then $t^2\le1/2$ and
$$
 \operatorname{Var}(\lambda^2)=E(\lambda^2-1)^2\ge E(|\lambda|-1)^2\ge t^2
$$
in the uniform four slots, by Cauchy against the balanced sign labels. Thus $K(z,z)=.14+.86\operatorname{Var}(\lambda^2)-.94t^4\ge.14$.

**Low packing.** Suppose there are no 17 points at pairwise Gram distance at least $1/2$. A maximal separated set yields at most 16 nearest-center groups of diameter less than one (pointwise strict, which suffices). Tie break by index. Each has positive mass by continuity and support. Keep these masses fixed, draw independently in each group using integer counts of total at most N and equal conditional sample weights. With $p_j$ the masses and $\sigma_j$ the conditional scatters of P, the expected excess is $\sum p_j^2\sigma_j E(1/n_j)$ and expected measured group scatter is $\sum p_j\sigma_j(1-E(1/n_j))$. Section 3 supplies counts giving the first at most $1/k_N$ times the second. Take a realization satisfying the inequality. Each original sampled group belongs to a single observed component. Any merging increases measured within-group variance by a nonnegative between-means variance. Hence V pays and (1) holds. This argument also handles exact zero scatter.

**High packing.** Fix 17 points at pairwise Gram distance at least $1/2$. Sample $n=N-15\ge2$ iid sites from P with empirical probability r. By the direct diagonal count,
$$
 E[I(r)-c]=\sigma(P)/n,\quad E\sigma(r)=(1-1/n)\sigma(P).
$$
Take a realization with $(n-1)(I(r)-c)\le\sigma(r)$. Since $\sigma(r)+I(r)-c\ge.14$, the scatter is at least $.07$. Two sampled sites must be at distance at least $1/4$ or the half mean squared distance would be at most $1/32$. Each can disqualify at most one of the 17 fixed sites within distance strictly below $1/4$. Keep fifteen of the remaining sites. Together with the two sampled sites these give a **joint** 17-pack at scale $1/4$.

Mix r with sufficiently small positive mass on those fifteen sites. There are at most N distinct priced sites. Since $k_N<N-16=n-1$ and $\sigma(r)>0$, the inequality $k_N(I(q)-c)<\sigma(q)$ persists by continuity. The observed rule must pay full scatter since seventeen mutually separated points cannot fit into sixteen components of diameter below $1/4$. This proves (1). There is no limiting zero-weight witness in the test.

## 3. Exact quota and its minimum scope

By [133 §2](../../cubic21/cells/README.md), the least expected positive integer count satisfying $E(1/n_j)\le1/(1+u_j)$ with $u_j=k_Np_j$ is $\phi(u)=2a+1-a(a+1)/(1+u)$, $a=\lfloor1+u\rfloor$. Neighboring integers achieve it and dependent rounding enforces the total cap whenever $\sum\phi\le N$. Pad to sixteen with zero masses for the upper estimate.

For $17\le N\le25$ set $v=k_N/16\le9/23$. The tangent to $3-2/(1+u)$ at v dominates $\phi$ on $[0,1]$. Its slope exceeds one and its excess above $1+u$ at one exceeds $.102$ (minimum at $9/23$). For $u\ge1$ the excess of $\phi$ is at most $5-2\sqrt6<.102$ by AM–GM. Summing the tangent gives $16\phi(v)=N$. At 26 the same sum works if all $u\le1$. Otherwise use $.102+15(7/40)<26-16-80/11$ for the total excess by the general bound $3-2\sqrt2<7/40$. The general bound alone gives the stated levels from 27 on.

For sixteen equal groups of mutually orthogonal centered regular simplices with M vertices per group the measured-variance problem of 133 forces, as $M\to\infty$, a coefficient at least $T/(256-16T)$ where $T=\min\sum1/n_j$. Indeed each conditional squared mean is at least $(M/n_j-1)/(M-1)$ and the global squared mean is their sum divided by 256. The measured scatter is one minus their sum divided by 16. Balance the counts by convexity. At 16 there is no finite coefficient. At 17 through 26 the lower bound equals $1/k_N$ exactly. Thus 17 is minimal in the **group-mass-preserving measured-scatter argument**, including arbitrary positive weights. It is no lower bound on all mathematical proofs in the actual Finster family.

## 4. Why the test stops if the conjecture holds

Suppose survivors persist along $N\to\infty$. Take c=b. Both scatters lie between zero and $68/25$ by 72 and PSD. Under the conjecture $0\le I\le V/k_N$, $b\to0$. Pass to a limit model Q by compactness and continuity. For every listed z the joint Gram test gives
$$
 |K(z,q)-b|^2\le(K(z,z)-b)(I-b).
$$
Strict insertion and compactness put **every** listed site uniformly near the anchors of Q, including sites with vanishing probabilities. Otherwise pass to a convergent separated sequence and contradict $K(z,Q)=0$. All anchor clouds are occupied. Their within-cloud Gram distances tend uniformly to zero. Distinct-anchor squared Gram distances tend to $16/9$ for W or $80/49$ for D by [16](../../support/codes/README.md). The components therefore become exactly the anchor clouds and V is the within-cloud scatter. The [local variance bound 133 (4)](../../cubic21/cells/README.md) now gives $I\ge4\cdot10^{-8}V$. Eventually $1/k_N$ is smaller, forcing $V=I=0$, hence an excluded model. The entry radius for that local argument is qualitative. This proof gives no effective first passing level.

[Exact quotas](quota.csv) · [Tangent arithmetic](check.py) · [Independent integer optimization](replay.py) · [Scalar Lean checks](Stop.lean). The interval extension [139](../transfer/README.md) stays separate from this conditional stopping theorem.

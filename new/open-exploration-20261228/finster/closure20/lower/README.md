# 122 · An unequal-cell obstruction that needs a third trace moment

[Six positive levels and units, 62](../../bridge/wall/README.md) · [Real matrix orientations, 62a](../../bridge/wall/Trees.md) · [Conditional variance, 62b](../../bridge/wall/RankOne.md) · [Simultaneous inverse constraints, 114](../../partners/cavity/README.md) · [Claude’s exterior test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/THIRTEEN.md)

**Result.** The six-level obstruction at $7/172$ survives both an infinite family of positive kernels on the centered trace sphere and **every** quadratic correction nonnegative on iid laws on that sphere, even conditional on the two spectral types. All matrix pairs are real and use the actual eigenvalue moduli and exterior cube. The fictitious pair statistics first fail at degree **three** in the centered trace in this sphere test. We give a sharp conditional charge. A finite exchangeability test excludes the same statistics even without independence.

This is a quantified limitation of a lower-bound method. There is no iid counterexample here. We impose neither a physical reference nor a distribution on enacted events. The sphere is the real traceless Hermitian coordinate space of the supplied Finster problem.

## 1. Exact witness and scope

Use trace-two representatives, as in 62. At label i the matrix X has spectrum given by the two pairs of roots of $z^2-z-m_i$ and $z^2-z-n_i$ with
$$
 (a_0,f_0)=(63/25,75999999/10^8),\quad(a_1,f_1)=(93/20,2/25),\qquad
 m_i=(a_i-1+2f_i)/4,\quad n_i=(a_i-1-2f_i)/4 .
$$
For $u=X-I/2$ and $v=Y-I/2$ write $z=\operatorname{tr}(uv)=\operatorname{tr}(XY)-1$. Then $\|u\|^2=a_i$ in the ordinary trace inner product. Use $w=(2/3,1/3)$ and [dual.json](dual.json). Retain the row convention of 62, including twice the mixed row, once per ordering. The joint label masses are exactly $ww^\top$. Symmetrize and conjugate by a common uniform unitary rotation of each pair to obtain equal orbit marginals. This averaging is only a construction of a test functional.

Consider trying to lower-bound the pair price by the W value plus a sum of

1. an arbitrary member of the six-positive-block family of 62, including the actual signed R column, with the W baseline removed as there,
2. continuous PSD kernels of the labels and centered unit directions invariant under common orthogonal transformations of their real 15-space,
3. **any** quadratic $q_{ij}(z)$, allowing arbitrary coefficients per pair of labels, whose integral is nonnegative on iid laws with those label masses and arbitrary conditional distributions on the two spheres of squared radii $a_i$.

For (2), PSD must hold on the entire pair of spheres. For (3), one may even allow coefficients chosen after fixing the first and second conditional trace moments, provided the claimed nonnegativity applies to arbitrary sphere laws with these same data. The spheres relax the spectral orbit restrictions. No limitation for corrections using other orientational data or nonquadratic conditional joint information is inferred.

**Theorem.** Such a lower bound cannot hold for $0\le\kappa\le8/125$. At $7/172$ some actual pair must violate it by more than $119/5000$ in the trace-two price, or $119/80000$ in physical trace-one price.

For (1), take the seven product rows in the new file. Rows 1 to 5 reuse the product data of rows 1, 2, 3, 5, 6 in [62a](../../bridge/wall/actual.json) with different weights. Row 6 is $Y=I-X$ of type 1. Its four product roots are $-m_1,-m_1,-n_1,-n_1$. Row 7 is $Y=X$ of type 1. The last two have identical normalized signed mark $+1$ since $(Y-I/2)^2=(X-I/2)^2$. For each of the first five rows the two readers replay the exact enclosure of all four product roots using the seven orientation boxes and one diagonal. The two extra rows are exact. For each label pair the aggregate signed mark entry lies strictly inside the attainable bracket, so one can mix the bracketing realizations without changing the product polynomial. All seven rows are poles. Thus the cost and all columns use the **same pairs**, including the signed third elementary coefficient. Any true exterior-cube inequality remains satisfied.

Construct the blocks from the weighted rows by [62 §3](../../bridge/wall/README.md). Level zero is $ww^\top$ and all five other levels are positive definite. The dual contraction is therefore nonnegative. Meanwhile the average actual price minus $(1+9\kappa)/5$ has positive slope and unique zero in $(.064037727916,.064037727917)$. At $7/172$ the excess is below $-119/5000$. These finite inequalities are checked by rational elimination and separately by characteristic coefficients and the original block coordinates. Sections 2 and 3 show that the two enlarged classes also give nonnegative contraction.
## 2. All orthogonally invariant sphere degrees pass

Let $P_j$ be the normalized Gegenbauer polynomial on $S^{14}$ with parameter $13/2$ and $P_j(1)=1$. For each degree form the two-by-two matrix of conditional means of $P_j(z/\sqrt{a_i a_k})$. The degree-zero matrix is all ones. Degrees 1 through 15 are strictly positive definite by [exact arithmetic](angles.csv), using
$$
 P_0=1,\quad P_1=t,\qquad
 (j+13)P_{j+1}=(2j+13)tP_j-jP_{j-1}.
$$
All arguments other than the equal or antipodal sites have $|t|\le61/100$. For $j\ge16$, write $P_j(t)=E(t+i\sqrt{1-t^2}Z)^j$ with Z the first coordinate on the unit sphere in real dimension 14. This is the zonal average of the harmonic polynomial $(x_1+i x_2)^j$ about the first axis, normalized at the pole. By the spherical beta integral $E Z^{2h}=(1/2)_h/(7)_h$, where the parentheses mean rising factorials. Thus with $b=(61/100)^2$,
$$
 |P_j(t)|\le E(b+(1-b)Z^2)^8<2/1000 .
$$
On each same-label block the mass at 1 minus the mass at $-1$ exceeds $6/1000$. On the mixed block there are no such atoms. Strict diagonal dominance gives all later degrees.

By the zonal positive kernel expansion, this suffices for (2). To see the matrix step, apply the usual scalar Schoenberg theorem on the unit sphere to every real linear combination of labels contracted on both slots of the kernel. Each such scalar kernel is PSD. Orthogonality and polarization give PSD coefficient matrices with absolutely summable entries by Cauchy and summability on the two diagonals. Contract each coefficient matrix with the corresponding moment matrix scaled on both sides by $\operatorname{diag}(w)$. This uses the price's dependence on the scalar angular data only for the **added** tests.

## 3. The exact dimension needed to match all conditional quadratics

For the recorded pair statistics put $c_{ij}=E(z\mid i,j)$, $c_i=c_{ii}$, $v_i=\operatorname{Var}(z\mid i,i)$. Directly from the weights,
$$
 (c_{ij})\succ0,\qquad\operatorname{Var}(z\mid0,1)=0,\qquad
 3<(a_0-c_0)^2/v_0<4,\qquad 8<(a_1-c_1)^2/v_1<9 .
$$
The **minimum** real dimension of an iid sphere law matching all the displayed first and second moments is $1+4+9=14$.

Indeed in any such realization the means $m_i$ span a plane with Gram matrix $c_{ij}$. With conditional covariance $C_i$, the mixed variance is
$$
 \operatorname{tr}(C_0C_1)+m_0^\top C_1 m_0+m_1^\top C_0 m_1 .
$$
Its vanishing forces orthogonal covariance ranges, each perpendicular to the other mean. In its own block $v_i=\operatorname{tr}(C_i^2)+2m_i^\top C_i m_i$, so its rank is at least $(a_i-c_i)^2/v_i$ by trace Cauchy. The two means need not be perpendicular to their own ranges. This last issue matters for the dimension count.

Since the mean dot product $c_{01}\ne0$, at least one dimension outside the two orthogonal ranges is necessary. Otherwise each mean would lie in its own range and the dot product would vanish. This proves the lower bound 14.

To attain it choose a common unit axis e and two orthogonal residual spaces of dimensions $d_0=4,d_1=9$, perpendicular to e. Put
$$
 b_1=\sqrt{c_1},\quad b_0=c_{01}/b_1,\quad
 h_i=c_i-b_i^2,\quad R_i^2=a_i-b_i^2,\quad
 H_i=(v_i+h_i^2)/R_i^4 .
$$
Every sample of label i equals $b_i e$ plus a signed coordinate axis of length $R_i$ in its residual space. Take axis probabilities $p,(1-p)/(d_i-1),\ldots$ with $p\in[1/d_i,1]$ chosen to make their squares sum to $H_i$. This is possible since $1/d_i<H_i<1$ as checked exactly. Split the first probability into two signs with difference $\sqrt{h_i}/R_i<1/d_i$, splitting all others equally. The conditional means then have Gram $c_{ij}$. The mixed trace is fixed. The residual dot product of two independent draws of label i has mean $h_i$ and second moment $R_i^4H_i$, giving the required variance. Embed in 15 dimensions by a zero coordinate. This proves (3), including the effect of quadratic corrections chosen after the data are given. The construction matches those moments only. It makes no assertion that the sphere surrogate has the required Hermitian spectra.

## 4. A sharp new correction and a finite extension cutoff

For iid vectors of squared length a in dimension 15 let $c=Ez$ for their dot product, $s=\sqrt c$. The **sharp minimum** of $E z^3$ at this c is
$$
 f_a(c)=\frac{3a^2 c}{17}+\frac{17}{14}\left(\max\{0,\ s^3-3as/17,\ 3as/4-a^{3/2}/4-3as/17\}\right)^2 ,
$$
where the term $s^3-3as/17$ is included **only for $s\ge\sqrt a/2$**. In particular for $c\ge a/4$ the answer is $c^3+3c(a-c)^2/14$.

To prove it take the mean as $s e_1$, choosing any axis at zero. Write $T=E u_1^3$. Independence gives $E z^3=\|E u^{\otimes3}\|^2$. Keep the 111 entry and the three copies of each $1jj$ entry for $j>1$, then apply Cauchy to the latter. This gives
$$ T^2+3(as-T)^2/14 .$$
Minimize in T. The least possible T at a given s is the lower convex envelope of the cube on $[-\sqrt a,\sqrt a]$. Up to $\sqrt a/2$ this is the line through the left endpoint tangent at $\sqrt a/2$, since the difference factors as $(x+\sqrt a)(x-\sqrt a/2)^2$. Above that point use the cube itself. The value $as$ is always attainable by the two endpoints. Hence $T=3as/17$ clipped upwards by the lower envelope is attainable by mixtures preserving s. For any such first coordinate fill the residual radius by equally likely signed axes in the orthogonal fourteen-space. All discarded entries vanish and the kept $1jj$ entries agree. This proves the formula.

The function is convex in c. On the lower branch the squared positive part of $A\sqrt c-B$ with $A,B>0$ is convex by differentiation. On the upper branch $c(c-3a/17)^2$ is convex there. Values and first derivatives match. Thus every tangent gives a **linear price test on actual pair statistics**. In particular on the type-1 square one may add any nonnegative multiple of
$$ z^3-f_{a_1}(c_1)-f'_{a_1}(c_1)(z-c_1) $$
even when the real law has a different conditional mean. The displayed witness has **conditional expectation less than $-1$** for this expression. This proves sharpness of degree three for the enlarged sphere test of §1. Cubic degree here refers to the trace of the product before exponentiation. The correction is a nonlinear consequence of a common independently sampled law, outside the prescribed positive-block proof even though it is a cubic polynomial.

The tangent also bounds extendibility. Call the displayed cubic $B(z)$ and its negative conditional mean $\gamma>1$. Suppose n exchangeable sites realize these pair statistics. Apply the type-1 correction to independent sampling from each empirical population, then average. Off-diagonal slots contribute $-(n-1)w_1^2\gamma/n$ and repeated slots $w_1 B(a_1)/n$. Therefore
$$ n\le1+B(a_1)/(w_1\gamma)<121 .$$
This excludes every extension to 121 sites. No claim that 120 is attained is needed. A repeated site in this calculation incurs its true diagonal reading. A selected partner law in 114 need not be extendible at all, so the tangent applies to the iid marginal price or to an empirical resampling, **never automatically** to that auxiliary coupling. The obstruction shows exactly what is lost if the two marginals are checked separately from the common production of the pair.

## 5. Replay and dependencies

Run both [check.py](check.py) and [replay.py](replay.py) from this directory with Python 3, assertions enabled, SymPy and the original 62 files in place. The first uses rational pivots and the forest box proof. The second uses direct rotations with integer square-root brackets, a change of block basis, alternating characteristic coefficients, Gegenbauer polynomial evaluation and weighted integrals. They agree on the same signed columns and contact price. See [first log](check.log), [independent log](replay.log) and [angle data](angles.csv). Discovery used numerical optimization. Only the fixed rational witness and exact tests enter the proof. The standard background for the zonal expansion is I. J. Schoenberg, *Positive definite functions on spheres*, Duke Math. J. 9 (1942), 96–108.

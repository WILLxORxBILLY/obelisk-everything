# 117 · One sign plane controls all split spectra

[Compact units, 72](../../consistency/charge/README.md) · [Haar measure, 26](../../joint/cutoff/README.md) · [Earlier rate, 83](../../survivors/adaptive/README.md) · [Marked test, 94](../../population/scalar/README.md) · [Panel, 100](../../assembly/panel/README.md) · [Inverse coupling, 103](../../matching/inverse/README.md) · [Replacement, 109](../../oneside/replace/README.md)

**Result at $\kappa=7/172$.** Any compact probability can be reduced to $N\ge1854$ of its own points with suitably chosen weights at excess cost at most $2080/N^{5/4}$. One chosen probe row and all 100 real symmetric-square coordinates survive **exactly**. The previous uniform price exponent was $41/35$. We get an explicit $2600/n^{9/4}$ bound on a minimal defeat, an $O(n^{-9/8})$ external row bound, and a local constraint on the inverse coupling inside every sign-plane ball. These bounds cover interleaving, arbitrarily small nonzero eigenvalues, repeated roots, zero trace and all mixed laws. They use no determinant floor. For the sixteen-pivot search of [113](../relative/README.md), §5 gives a sharp abstract relative factor $1/(N-15)$ on N priced shapes.

The key change is to approximate **one signed remainder**, with a sharp quadratic coefficient. All spectral magnitudes and both eigenbases internal to the positive and negative planes may vary freely at zero mesh cost. This gives a smaller finite search at every sufficiently fine tolerance. It does not determine the sign of the unrestricted minimum.

## 1. Sharp error on a single Grassmannian

Use Report 72's compact Hermitian matrices $z$ with $\operatorname{tr} z^2=4$, at most two eigenvalues of each strict sign, $t_z=\operatorname{tr}(z)/4\ge0$. All traces below are ordinary. For the eigenvalues $\lambda_j$ of $zw$ counted with multiplicity put $R=\sum|\lambda_j|$, $T=\operatorname{tr}(zw)$ and
$$
 K=.215\sum|\lambda_j|^2-.045 R^2-.94t_z^2t_w^2,\qquad
 F=.215\operatorname{tr}((zw)^2)-.045T^2-.94t_z^2t_w^2,\qquad E=K-F.
$$
Choose **any** rank-two positive sign projection $P_z$ containing the positive subspace, perpendicular to the negative subspace, completing with zero modes. Put $d=\|P_z-P_w\|_F$. Then
$$
 \boxed{-1.44d^2\le E(z,w)\le 5.44d^2.} \tag{1}
$$
More precisely, in eigenbases with signed eigenvalues $\sigma_i a_i,\sigma'_j b_j$ ($a,b\ge0$), relative unitary U, put
$$
 M=\sum_{\sigma_i\ne\sigma'_j}a_i b_j |U_{ij}|^2.
$$
With $V=\operatorname{diag}(\sqrt a)\, U\,\operatorname{diag}(\sqrt b)$, $zw$ has the characteristic polynomial of $\operatorname{diag}(\sigma)V\operatorname{diag}(\sigma')V^*$ by cyclic permutation. This includes singular factors. By unitary triangularization, summing the absolute diagonal entries of that product in a Schur basis and applying Frobenius Cauchy gives
$$
 R\le\|V\|_F^2=\operatorname{tr}(|z||w|)\le4,\qquad R-T\le2M.
$$
The two cross-sign rectangles in M, namely $+\!-$ and $-\!+$, each have squared U entries summing to $d^2/2$. Bounding the magnitudes on each rectangle by the Euclidean norms of a and b on its respective sign groups, then using two-dimensional Cauchy, gives $M\le 2d^2$. In particular $0\le R^2-T^2\le16M\le32d^2$.

Write $a'_j=|\lambda_j|-\Re\lambda_j$, $b'_j=|\lambda_j|+\Re\lambda_j$. Product roots are conjugation invariant by adjunction and cyclic permutation. Thus every nonzero $a'_j b'_j=(\Im\lambda_j)^2$ occurs in an equal conjugate pair, and the cross terms within each pair pay another copy. Consequently
$$
 2\sum(\Im\lambda_j)^2\le(\sum a'_j)(\sum b'_j)=R^2-T^2,\qquad
 -.045(R^2-T^2)\le E=.43\sum(\Im\lambda_j)^2-.045(R^2-T^2)\le .17(R^2-T^2).
$$
This proves (1). Its upper coefficient and order are sharp. Take $\sqrt2\operatorname{diag}(1,-1,0,0)$ and rotate the first two entries through $\theta$ for w, using the same third line as the positive zero slot. The roots are $2e^{\pm 2i\theta},0,0$, $d^2=2\sin^2\theta$ and $E=5.44d^2\cos^2\theta$. Even restricting to positive trace and full rank gives the same supremum by approximation at fixed angle first. This is a pair sharpness test only.

Finally, the trace identities on symmetric and alternating squares give
$$
 F=.17\langle\operatorname{Sym}^2z,\operatorname{Sym}^2w\rangle
   -.26\langle\wedge^2z,\wedge^2w\rangle-.94t_z^2t_w^2. \tag{2}
$$
The first feature is Hermitian on a complex ten-space. Its 100 real coordinates are the only ones needed to make the remaining form nonpositive. The sign of E can go either way. For instance $z=\sqrt2\operatorname{diag}(1,-1,0,0)$ and $w=\sqrt2\operatorname{diag}(1,1,0,0)$ give roots $2,-2,0,0$, hence $E=-.72$.

## 2. Local rank and deletion

On any finite list of n distinct atoms with positive probabilities p let $W=\operatorname{diag}\sqrt p$, $A=WKW$. Choose $0<x\le1$ and any sublist C of m members whose sign planes lie in a Frobenius ball of radius $\sqrt{2x}$ about one two-plane. Write $\alpha=\sum_{i\in C}p_i$. Impose on $v\in\mathbb R^n$ supported in C the conditions
$$
 \sum_i(Wv)_i=0,\qquad \sum_i(Wv)_i\operatorname{Sym}^2 z_i=0 ,
$$
plus any further linear equations. Let D be the orthogonal projector onto this space. Its rank is at least $m-r$ for $r=101+$ the number of extra equations. Define
$$
 B_r=\frac{272}{25}\sqrt{8r}.
$$
Then
$$
 \operatorname{tr}(DA)\le B_r x\alpha . \tag{3}
$$
Indeed $D W F W D\preceq0$ by (2). On C the complementary projection has rank at most r and $WEW$ has zero diagonal. Thus $\operatorname{tr}(DWEW)$ is bounded above by $\sqrt r$ times the Frobenius norm of $WEW$ restricted to C. Two independent conditional draws there have mean $d^2$ at most $4x$ by twice the variance about the mean, and pointwise $d^2\le8x$. Consequently the mean of $d^4$ is at most $32x^2$. Substitution of (1) proves (3). In any instance one may use the exact trace or the sharper bound
$$
 \sqrt{r\sum_{i,j\in C}p_i p_j E_{ij}^2}
 - .26\|D W U\|_F^2-.94\|D W t^2\|^2,
$$
where the rows of U are the real Hilbert coordinates of $\wedge^2 z_i$ and $t^2$ denotes the vector of squared traces in normalized units.

**Deleting an atom without any support positivity.** Use one equation for $p^\top K Wv=0$ and optionally one for $K(y,\cdot)Wv=0$ with fixed probe y. For $m>r$ take $v_i=D e_i$. Then
$$
 \sum_i v_i^\top A v_i=\operatorname{tr}(DA),\qquad
 \sum_{i\in C}D_{ii}^2/p_i\ge(m-r)^2/\alpha.
$$
Hence some $D_{ii}>0$ has $v_i^\top A v_i\le B_r x\alpha^2 D_{ii}^2/[p_i(m-r)^2]$. Move along $p-uWv_i$ to the first zero. The step has $0<u\le\sqrt{p_i}/D_{ii}$ and all weights stay nonnegative. The linear price change vanishes, so the increase in independent-product price is at most
$$
 B_r x\left(\frac{\alpha}{m-r}\right)^2 . \tag{4}
$$
This works even if the quadratic change is negative. The measure changes only inside C. No conditional pair law has been introduced.

## 3. Haar averaging, with no covering loss

For Haar-distributed center the probability that a fixed plane lies in the ball is $\mu=x^4/2$. Here are details to make the normalization explicit. In the Gaussian construction of [26 §3](../../joint/cutoff/README.md), with V the perpendicular Gram and T the total Gram, $B=T^{-1/2}VT^{-1/2}$ is uniform for Lebesgue measure on the Hermitian interval $0<B<I$. The squared Frobenius distance is $2\operatorname{tr} B$. Reflection $B\mapsto I-B$ puts half the volume at trace at most one. Up to null boundaries this half is the positive cone truncated at trace one, so dilation gives $x^4/2$.

The expected values of m and $\alpha$ are $n\mu$ and $\mu$. When $n>r/\mu$ some ball has $m>r$ and
$$
 \frac{\alpha}{m-r}\le\frac1{n-2r/x^4}.
$$
Indeed $m-r-(n-r/\mu)\alpha$ has mean zero, and any nonnegative value forces $m>r$ since an empty ball gives $-r$. This averaging uses all atoms simultaneously. Given a finite input it is also a real algebraic feasibility test for just one rank-two projector with a finite membership partition.

For $n\ge18r$ choose $x=(18r/n)^{1/4}$, minimizing the resulting bound in (4). Then one deletion costs at most
$$
 \frac{81 B_r(18r)^{1/4}}{64\,n^{9/4}}<\frac{2600}{n^{9/4}}\quad (101\le r\le103). \tag{5}
$$
Repeated deletion down to N costs at most $\sum_{n>N}2600n^{-9/4}\le2080N^{-5/4}$. For a compact probability, first approximate weakly by finite laws on its closed support, then pass to a convergent subsequence of reduced N-tuples with weights in the closed simplex. All moments and prices used in the conclusion are continuous. This gives the claimed exact moment and probe preservation in the limit, with all atoms in the original support. Sign completions need only be chosen on each finite input.

**Finite tests.** Let $\delta_N$ be the minimum compact excess on at most N points. Let $b'_N$ impose additionally the probe and support conditions of [94 (1)](../../population/scalar/README.md), with the **same** scalar threshold, and use at most N priced points plus its one probe. For $N\ge1854$,
$$
 0\le\delta_N-\delta\le2080/N^{5/4},\qquad
 0\le b'_N-\beta\le2080/N^{5/4}. \tag{6}
$$
For the second inequality apply the result to a minimizing law with its own probe. The other support constraints pass to subsets. In particular $b'_N>2080/N^{5/4}$ at any one level certifies precisely the two model families globally, and if these are the only minimizers such a level exists by 94. A negative $\delta_N$ witnesses strict defeat. A positive $\delta_N$ for small N alone would have no such implication.

To test a prescribed compact saving $\eta>0$, it suffices to take the least integer $N\ge1854$ with $N^5\eta^4>2080^4$. The earlier $68/(25n)$ marked error in 94 costs $2n$ points. [Search sizes](rates.csv) compare exact integer thresholds, including the smaller of the two when the saving is coarse. For a normalized physical saving replace $\eta$ by $7\eta/752$ according to [72](../../consistency/charge/README.md). These are **sufficient** sizes. No threshold-size optimization was run. The budget for a small saving can still be immense.

## 4. Every cap restricts the same inverse coupling

For a minimal strict defeat use the minimizing weights p, price $-s$ with $s>0$, $H=K+s\mathbf1\mathbf1^\top$, $L=WHW$, and $Q$ from [103 (2)](../../matching/inverse/README.md). The only kernel direction of L is $\sqrt p$ and $sL^+=W^{-1}(pp^\top-Q)W^{-1}$. Take no extra equations in §2, so $r=101$. For every C above,
$$
 \boxed{\quad s(m-101)_+^2
 \le B_{101}x\alpha\left(\alpha-\sum_{i\in C}Q_{ii}/p_i\right).\quad} \tag{7}
$$
Indeed D kills $\sqrt p$, so trace Cauchy applied to $L^{1/2}D$ and $(L^+)^{1/2}D$ gives $(\operatorname{tr} D)^2\le\operatorname{tr}(DL)\operatorname{tr}(DL^+)$. The first trace equals $\operatorname{tr}(DA)$, and the second is bounded by the sum of the corresponding diagonal entries of $L^+$. This proves (7), retaining the same Q in **every** ball. The actual trace in (3) can again be substituted. Thus $(m-101)_+\le\alpha\sqrt{B_{101}x/s}$ even if the determinant test gives an empty cap. A coincident sign plane admits at most 101 members. Every completion of singular signs must pass.

The ball of §3 implies $s<2600/n^{9/4}$ for $n\ge1818$, improving the $76/35$ exponent in 103. This statement applies to the optimized **minimal** list. Deletion (6) is what handles the saving of an arbitrary starting law. For a strictly decreasing n-point minimum of [109](../../oneside/replace/README.md) the same proof without Q gives $\operatorname{tr}L^+\ge n^{9/4}/2600$, with $H=K-\delta_n\mathbf1\mathbf1^\top$. Thus every external compact matrix y satisfies
$$
 K(y,p)-\delta_n\ \ge\ -\sqrt{2600(K(y,y)-\delta_n)}\,n^{-9/8}.
$$
This follows from §2 there and uses that the external law is tested against a globally optimal finite list.

**Tail form for arbitrary supported weights.** Whenever $L=W(K-c\mathbf1\mathbf1^\top)W\succeq0$, including sample lists from a compact global minimizer, let $D_*$ be the Haar mean of D at $r=101$ divided by $\mu$. There are only finitely many membership patterns. As D is bounded in PSD order by the diagonal membership indicator,
$$
 0\preceq D_*\preceq I,\quad \operatorname{tr}D_*\ge n-202/x^4,\quad
 \operatorname{tr}(D_*L)\le B_{101}x .
$$
Diagonalizing L shows that the sum of its decreasing eigenvalues after index $\lceil202/x^4\rceil$ is at most $B_{101}x$. Thus the single panel theorem of [100 §1](../../assembly/panel/README.md) applies directly with this rank and tail, using uniform list weights. There is no spectral-break assumption or polynomial regularity estimate on cross cells.

## 5. Sharp relative error for the sixteen-pivot search

There is a much smaller application at moderate accuracy. In [113](../relative/README.md) call the length of pivot sixteen $\rho>0$. For **every $N\ge16$** a global offending minimum with at least sixteen independent features supplies its sixteen greedy pivots and at most N priced shapes satisfying the long test there, with
$$
 \boxed{\qquad 0\le I(q)-c\le\frac{\rho^2}{N-15}.\qquad} \tag{8}
$$
For $N\ge2088$ the **same** list can satisfy the additional bound $I(q)-c\le2300/N^{5/4}$. At $N=25$ the relative error factor is $1/10$, with at most 41 total shapes. The error factor in (8) is sharp for the abstract Hilbert problem with fifteen exact pivot rows. Actual Finster features could give a smaller factor.

Here is the general deletion lemma. Let continuous Hilbert vectors on compact support have mean zero, and let the coordinates of projection to a fixed finite subspace be among the linear tests, or in their span. Use finitely many continuous tests including the constant one and let d bound their real rank. Suppose every residual after projection has norm at most $\rho$. One can preserve all test means with at most $N\ge d$ original atoms and squared norm of the new mean at most $\rho^2/(N-d+1)$.

First work on a finite list. At each step minimize squared mean over the current weights preserving all test means, dropping zero weights. The linear derivative vanishes on the remaining test nullspace since the active weights are positive. On the current n atoms let D project onto the kernel of the tests after scaling the weights by W as in §2. Then $D\sqrt p=0$. If the projected means are fixed at zero, the objective e is precisely squared residual mean. Write Y for the matrix with rows the residual vectors multiplied by $\sqrt{p_i}$. Then
$$
 \operatorname{tr}(DYY^\top)\le
 \operatorname{tr}((I-\sqrt p\sqrt p^\top)YY^\top)
 =\sum p_i\|v_i^{\rm res}\|^2-e\le\rho^2-e.
$$
The column argument of (4) on the whole list gives an increase of at most $(\rho^2-e)/(n-d)^2$. Equivalently $\rho^2-e$ retains a fraction at least $1-1/(n-d)^2$ at this deletion. Skipped sizes from dropping several zero weights only improve that estimate. The product over $n>N$ telescopes to $(N-d)/(N-d+1)$. At $N=d$ the trivial radius bound suffices. For compact probabilities approximate by finite laws as in §3. Use squared **residual** mean throughout, which initially tends to zero, preserving the approximating tests. In the limit the projected mean vanishes. Norm convergence of means follows from uniform finite-dimensional approximation of the compact feature image.

Apply this with Gram $K-c$ on the minimizing support, the first fifteen pivot rows and mass, hence $d=16$. The residual radius is exactly $\rho$. Keeping the pivots separately leaves them greedy on the union. This proves (8). For the simultaneous assertion, at each optimized step with $n>2088$ also try the deletion of §3 with $r=116$, including the fifteen rows. No derivative equation is needed since the weight minimum gives stationarity on the test nullspace. The extra symmetric-square equations restrict just this candidate direction. In this application the matrices $K$ and $K-c$ agree on mass-zero changes. Choose whichever deletion has smaller cost. Each deletion then obeys both upper bounds, since preserving the tests fixes the projected mean. In (5) the numerator at $r=116$ is below 2875, giving the stated $2300$ by summation. This does not require the reduced law to keep all the additional symmetric-square equations of every trial direction.

**Average radius variant.** Add the continuous residual length h to the tests and let d include this new row. Put $H=E h$. In the lemma one can replace $\rho^2$ by $H^2$. Indeed tilt the law by $(h+u)/(H+u)$ for any $u>0$, use tests $a/(h+u)$ for all old tests a including h, and take the residual feature divided by $h+u$. These tests span the constant. The new feature has mean zero and norm at most one, so apply the lemma with zero projection subspace. Multiply each output mass by $(H+u)/(h+u)$ to undo the tilt. This preserves the original tests exactly and bounds the squared residual mean by $(H+u)^2/(N-d+1)$. Take a compact limit as u decreases to zero. Thus for the same fifteen exact rows one may alternatively test the square of the **observed mean residual length** divided by $N-16$ for $N\ge17$. This variant preserves one more moment. It makes no claim that the same compressed law simultaneously minimizes every error bound.

**Sharpness of (8) from pivot data alone.** Take fifteen orthogonal vectors $2e_i$ of mass $\epsilon/15$ each. Give the remaining mass uniformly to M vectors with common projection $-2\epsilon\sum e_i/[15(1-\epsilon)]$ and unit residuals forming a centered regular simplex in an orthogonal space. The total mean is zero. For small positive $\epsilon$ the first fifteen greedy pivots are exactly the long vectors in some order, then $\rho=1$. Their exact rows and mass force every long vector's weight to stay fixed. Hence at most $N-15$ simplex vertices are retained. For $M>N$ the minimum squared mean equals
$$
 (1-\epsilon)^2\frac{M/(N-15)-1}{M-1},
$$
by Cauchy and the simplex Gram, attained by uniform residual weights. Let M tend to infinity and $\epsilon$ to zero. The limit is (8). This obstruction is an abstract centered Gram construction, without a claimed embedding into compact matrices.

[Relative budgets](pivots.csv) compare the least **priced** count certified by the original formula of 113 as written and by (8), at selected prescribed relative tolerances. Both also allow sixteen pivot marks. The complete implication from excluding the finite tests to the unrestricted conjecture still uses 113's short test and its isolation argument.

## 6. Verification and scope

[Primary exact arithmetic](check.py) · [independent replay](replay.py) · [coefficients](check.log) · [replay log](replay.log) · [pair controls](controls.csv) · [search sizes](rates.csv).

The replay recomputes the limiting sharp example from actual matrix products, the cap normalization and the integer cutoffs. The general inequalities, Haar integration, support argument and measure limit are written proofs. Neither a strict iid example nor a passing global level follows from these reductions.

# 55 · An exact remaining obstruction, with the entire hinge retained

[Price and positive index](../../support/rank/README.md) · [Root pencil](../split/README.md) · [Mixed strip](../wide/README.md) · [Graph closure](../orbit/README.md) · [Rational witness verifier](check.py) · [Independent controls](replay.py) · [Lean](Capacity.lean)

## 1. Sharp solution on the original example with all weights free

Fix the sign-mark shapes in [53 §1](../wide/README.md) and release **all** sampling weights. Write $r=\rho\in[0,1/40]$, $a=10/(4+5r), b=10/(4-5r)$, $P=$ total low-sign probability under μ. With $\beta=7/50$, the full matrix is $\beta gg^\top$ plus the diagonal $4a,4b$ and the adjacency matrix of the eight low labels times $6ra^2/5$. Here $g=a-1,b-1$ in the two groups. Each low row has six such neighbors. Since $36ra^2/5<4a$ the residual is positive definite by diagonal dominance. Both blocks have constant row sums so at fixed P the **unique** minimizing law is uniform within each group. Its price is
$$
 (4a+36ra^2/5)P^2/8+b(1-P)^2/2+\beta(P(a-1)+(1-P)(b-1))^2.
$$
Put $D=64+144r-320r^2+225r^3$ and $P_*=(4+5r)(80+84r-55r^2)/(10D)$. The complement equals $(4-5r)(80+276r-505r^2)/(10D)$, so both are positive. The exact excess above .94 is
$$
 \boxed{\frac{9r(100+161r-200r^2)}{10D}+
 \frac{10D(P-P_*)^2}{(16-25r^2)^2}.}
$$
Thus even optimal reweighting cannot remove the linear charge. At $r=1/40$ the actual minimum is $8409223/8627650$. The [first check](check.log) verifies the polynomial identity. The [second](replay.log) obtains this endpoint by the scalar minimization below.

## 2. Necessary and sufficient obstruction for every spectrum

Use one arbitrary finite tuple of admissible trace-four shapes, with actual price matrix C and $g_i=\sqrt{\det X_i}$. Put $F=C-\beta gg^\top$. All entries of F are nonnegative by the product of root moduli and its diagonal is strictly positive by [23 §5](../../joint/rank/README.md#5-a-count-incorporating-spectral-splitting). In particular **retain** every active pair and all splitting. For positive numbers $d_i$ define
$$
 \mathcal B(d,g)=\min_{t\ge0}
 \left(\frac{t^2}{\beta}+\sum_i\frac{(1-tg_i)_+^2}{d_i}\right),\qquad D=\operatorname{diag}(d_i).
$$
These d are diagonal comparison coefficients, with no probability normalization.

**Theorem.** There is an unrestricted strict violation iff some finite tuple admits
$$
 \boxed{D-F\succ0,\qquad \mathcal B(d,g)>50/47.} \tag{1}
$$
For any such certificate the following are *actual independent* sampling probabilities. Use the unique minimizing t, $a_i=(1-tg_i)_+/d_i$, $p_i=a_i/\sum a_j$. Then $p^\top Cp<1/\mathcal B<.94$. Conversely every finite strict violation yields (1) on its positive support. Both signs are strict. On each fixed support the supremum of $\mathcal B$ over these d is exactly the reciprocal simplex minimum. Thus the open inequality is an upper bound on a scalar quantity subject to one matrix constraint, simultaneously over all finite geometric lists. This reorganization does not bound the length of the list.

**Proof.** Strict convexity gives $t=\beta\sum_i g_i a_i$ and $\mathcal B=\sum_i a_i$. In particular $\mathcal B>0$. The positive diagonal plus rank-one matrix $D+\beta gg^\top$ sends a to one on active coordinates and to at least one elsewhere. The normalized a therefore minimizes its quadratic form on the simplex, with value $1/\mathcal B$. Equivalently use weighted Cauchy on $1\le\sum p_i(1-tg_i)_++t\,g^\top p$. For rational data t is obtained by solving this one linear equation on each active interval. Starting with all coordinates, deleting terms with $tg_i\ge1$ can only increase the candidate t, so at most N deletions are needed.

The forward construction of p follows by matrix comparison. For any given positive masses r set $d_i=(Fr)_i/r_i$. The essential exact identity is
$$
 x^\top(D-F)x=\sum_{i<j} F_{ij}r_i r_j(x_i/r_i-x_j/r_j)^2.
$$
The right side vanishes at r. Raising every d by arbitrarily little gives strict positivity with arbitrarily small loss. Zero-mass coordinates can be deleted, or assigned large diagonal entries after this perturbation by the Schur complement. This proves the fixed-support assertion. The [strict finite reduction](../../support/rank/README.md#reduction-to-stationary-supports) applies to arbitrary original measures including nonconstant traces. Returning from the certificate uses physical shapes $X_i/4$. At W and D the residual F is diagonal, equal to $8I$ and $10I$ respectively. The two suprema are both $50/47$.

**Directions of inference.** For ruling out witnesses one may weaken F entrywise to a nonnegative lower table, for example the maximum of the [pencil charges](../split/README.md#2-a-nonperturbative-pair-inequality) and other proved payments. This enlarges the d region. Indeed the quadratic test is hardest at $|x|$ by nonnegativity of F. A failure after weakening F need not be a counterexample. Conversely an *upper* table can certify an actual counterexample, as below. The diagonal test of [54 §4](../orbit/README.md#4-a-test-on-the-whole-list) discards all cross-label charges. On the sign fixture this would discard precisely the linear payment in §1.

**Common support restrictions.** For any feasible D the normalized nonnegative symmetric table $T=D^{-1/2}F D^{-1/2}$ has operator norm below one (test absolute values). In particular $\sum_j F_{ij}^2/d_j<d_i$, including the diagonal. There is a simultaneous cap test for all unit Hermitian tensors H in the notation $P_i,N_i,e_i$ of [42 §1](../../triple/caps/README.md#1-a-support-test-on-arbitrary-spectra):
$$
 \sum_i\frac{\big[(\langle P_i,H\rangle_+)^2-\|N_i\|^2\big]_+}{d_i-e_i}\le1 .
$$
To see this, write $u_i$ for the square root of the numerator. For nonnegative f supported where $u_i>0$, the triangle inequality on $(N_i,u_i)$ and the pair and diagonal comparisons in 42 imply
$$
 (\sum f_i u_i)^2\le\|\sum f_iP_i\|^2-\|\sum f_iN_i\|^2
 \le\sum (d_i-e_i) f_i^2 .
$$
On those indices $d_i-e_i>0$ by taking one coordinate. Use $f_i=u_i/(d_i-e_i)$ and omit all zero numerators. This eliminates the original row denominators without assuming a stationary law. It also shows why imposing isolated pair tests independently misses a constraint.

## 3. A strictly rational witness test with no product-root approximation

One can insist that the following finite data are Gaussian rational (real rational where appropriate) without losing **any strict failure**.

* Take Hermitian trace-four shapes X with two positive and two negative eigenvalues each. Take $b_i\ge0$, $b_i^2\le\det X_i$, and $d_i>0$.
* For each unordered pair including the diagonal, set $Z=X_i X_j$ in the chosen order. Supply a Hermitian $W\succ0$ and a polynomial P with $W-P(Z)^*W P(Z)\succ0$. Define the symmetric table
$$
 U_{ij}=.86\,\operatorname{tr}(W^{-1}Z^*WZ)/4-.72\,|\operatorname{tr}(ZP(Z))/4|^2 .
$$
* Require $D-U+\beta bb^\top\succ0$ and $\mathcal B(d,b)>50/47$. The probabilities recovered with b in place of g give a strict cheaper law.

Indeed Schur triangularization in the W metric bounds the mean squared root modulus by the first trace divided by four. Every eigenvalue z satisfies $|P(z)|<1$ by the strict contraction. Thus the absolute trace term before squaring is at most the mean modulus, including at defective roots. This proves $U\ge C$ entrywise. Use nonnegative weights in §2. No spectral bound on a root is guessed.

For completeness, first approximate the strict finite violation by nonsingular rational shapes. One can perturb the signed eigenvalues toward a fixed interior trace-four spectrum in a common eigenbasis, then approximate Hermitian entries preserving trace. Strict signs persist by continuity, also of the multiset of product roots. For each product independently, scale the Jordan chains by a geometric diagonal similarity to make all off-diagonal entries arbitrarily small. This defines a positive metric W. Interpolate P on the distinct eigenvalues with values $(1-\epsilon)\bar z/|z|$. In the scaled basis $P(Z)$ approaches the diagonal of these values, hence is a strict contraction for sufficiently fine scaling. Letting $\epsilon$ decrease gives upper values arbitrarily close to C. Approximate W and P rationally using strict openness at each chosen stage. Finally approximate g from below by b and choose d rationally near the strictly perturbed construction of §2. The two final strict inequalities persist by continuity. Thus (1) has a rationally checkable equivalent including near multiple roots. This is an existence theorem for finite certificates, with no claimed size bound or terminating universal search.

## 4. Positive and negative controls

[check.py](check.py) exposes witness(X,g,d,reader) with g the supplied rational b. Its default threshold is exactly $47/50$. It uses exact inertia by square-free real root counts on **Hermitian inputs**, positive leading minors for the metric and matrix inequalities and rational active sets. Passing a different threshold in the tests below checks the verifier on known cases. Neither positive control passes as a cheaper law at the crossing.

1. Ten rational Clifford shapes at $R=577/408$, $q=R^2-1>1$. Adjacent products have $N=Z-I$, $N^2=-(q^2-1)I$. Take $W=I+N^*N/(q^2-1)$. Then $N^*W=-WN$, and $(2I-Z)/q$ is an isometry in W. Use its multiple $1-10^{-9}$ as P. The other products are positive or negative Hermitian, using scalar signs with the same attenuation. The exact minimum is $4R^2/10+.14q^2$ since all distinct products have constant root modulus. The certificate passes at $.94001$ and fails at $.94$.
2. Two shapes with $R=2$, cosine $1/2$ and product $Z=3I+N$, $N^2=0\ne N$. Take $W=I+10^9 N^*N$, scalar $P=1-10^{-9}$. Since $N^*WN=N^*N\le10^{-9}W$, the excess in the first normalized trace above 9 is at most $10^{-9}$. The exact minimum is $463/50$, and the certificate passes at $9.26001$.

[Replay](replay.py) uses these analytic bounds, 81 lists checked by 1,215 independent simplex faces, the two boundary capacities and the reweighted sign fixture. [Lean](lean.log) verifies the elementary scalar comparisons. Arbitrary-list exclusion in (1) is unresolved.

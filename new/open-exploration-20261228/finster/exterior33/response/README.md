# 223 · Exact responses on the offending support remove the translated-W precision obstruction

[Physical sign 72](../../consistency/charge/README.md) · [Real products 26](../../joint/cutoff/README.md) · [Insertion 34](../../boundary/probe/README.md) · [Replacement dual 109](../../oneside/replace/README.md) · [Diagonal units 110](../../oneside/determinant/README.md) · [Deletion 117](../../partners/reduce/README.md) · [One-table criterion 140](../../contact22/single/README.md) · [Optimized response 222](../../packet32/response/README.md)

Report 222 pays an absolute error even if the trial is a tiny translation of W. We change the finite question. **Any failure of the unrestricted sign or equality classification forces a sequence of strictly positive definite tables at every smaller order, with unique weights and a specific inverse bound, or an actual nonpositive table.** A positive table passing the test at large order is uniformly separated in its measured responses from every W and D, with explicit constant $1/208000$. This removes the small spectral thickness from the precision requirement.

This is an equivalence with eventual finite exclusion. No level is asserted to pass. We exhibit genuine false candidates through order 20.

## 1. Finite rule

Use compact units z of 72. Let $\tau=\mathrm{tr}/4$, $|z|^2=\tau(z^2)=1$, $t=\tau z\ge0$, with at most two strictly positive and two strictly negative eigenvalues. For product root moduli $r_i$ use
$$
 K(z,y)=.215\sum r_i^2-.045(\sum r_i)^2-.94t_z^2t_y^2,\quad
 h_z=K(z,z),\quad k(z,y)=K(z,y)/\sqrt{h_zh_y}.
$$
Then $.14\le h\le2.72$. The squared eigenvalues on the diagonal have mean 1 and variance at least $4t^4$ by [23](../../joint/rank/README.md), extended to zero trace by nonnegativity. The upper bound uses $\sum r_i=4$. Positive diagonal congruence preserves the sign on the positive cone, and k has unit diagonal. Convert a k probability to compact K masses by division by $\sqrt h$, then renormalize. The W and D probabilities are unchanged on their respective supports.

Fix N at least 17. Test distinct sites. At each size n retain **only** tables A of k strictly positive on nonzero zero-sum vectors. Solve
$$
 Aq=e\mathbf1,\qquad\mathbf1^\top q=1 .
$$
This bordered system is nonsingular by the strict condition. Require $q>0$.

* For $n\le N$, reject the conjecture if $e<0$ or if $e=0$ and q is neither unitary model. A negative table yields an actual iid violation. A zero table of the specified kind refutes the full claim even if a lower cost is possible elsewhere.
* Only at $n=N$, keep as an unresolved candidate a **positive** table with
$$
 0<e<1/N,\quad q_i\ge e,\quad e^2 T\le1-e,\qquad
 G=A^{-1}-qq^\top/e,\quad T=\sum_i G_{ii}/q_i. \tag{1}
$$
Here A is positive definite by the orthogonal decomposition into the span of q and the zero-sum space for its quadratic form. Thus $e^{-1}=\mathbf1^\top A^{-1}\mathbf1$ and $q=eA^{-1}\mathbf1$. The last bound is equivalently $e^2\sum_i(A^{-1})_{ii}/q_i\le1$.

**The full conjecture holds iff for some N neither kind of table exists.** The first search can start above ten by 23. Each search is a finite real-algebraic sentence over rational data as in 72. At fixed sites one needs $n(n+1)/2$ pair prices including diagonal scaling, quadratic storage and cubic arithmetic for the matrix tests. This does not price the search over continuous spectra and orientations. A candidate passing (1) alone is never evidence of a strict saving.

## 2. Why every failure produces the tables

If there is a nonpositive nonmodel law on at most N sites, minimize over weights on those sites and pass to a least-size offending face. At a negative minimum in the relative interior of the face the stationary equations hold, and a null tangent direction would allow deletion. At a zero minimum a flat direction would split the law as a mixture of two minimizing proper faces. If both were models this is impossible unless identical, by strict insertion [34](../../boundary/probe/README.md) against any site off either model and the fact that the model table has just the uniform null probability. This proves the first test.

Otherwise take a globally minimizing nonmodel k probability P with value $c\le0$. It exists in case of failure by compactness and 72. On its compact support S every k potential against P equals c by first variation. No model support can be contained in S, since integration against that model and strict insertion would force P to be the same uniform law. The same argument at zero trace uses the scaled distance bound in §4.

Now **optimize all weights and locations on S**, separately at every $2\le n\le N$. Let the minimum for at most n sites be e. It exists and is positive. Its optimizer must use exactly n sites. Otherwise one more point of S improves it, since the mean potential against P is $c<e$. In particular the restricted minima decrease strictly. All weights are positive and no flat tangent direction is possible, since moving to a boundary would lose a site without increasing the price. This is where optimizing the response supplies a rank condition missing from an arbitrary approximate table.

Sampling n times from P gives expected empirical price $c+(1-c)/n$. The minimum e is strictly below that expectation. Otherwise the empirical price is constant on $S^n$ by continuity and full support, impossible at a repeated single site of price 1. To bound a weight u, replace that site by a fresh draw from P at the same weight. Expected increase is $2u(c-e)+2u^2(1-c)\ge0$, so $u\ge(e-c)/(1-c)\ge e$. These are statements about selecting a table. Once selected, both slots draw independently with its own weights and all diagonals included.

## 3. Recovering the whole linear response

Choose $y\in S$ with $k(y,q)\le c$. Put $H=A-eJ,\ v=k(X,y)-e\mathbf1,\ b=q^\top v\le-e$. Here X is the ordered list, J the ones matrix. Then $Hq=0$, $HG=I-\mathbf1q^\top$ and G is PSD by Cauchy in the inverse form. Every nonnegative addition at y coupled with a proper face on X gives nonnegative excess above e per squared total mass by n-optimality.

With unit mass at y and arbitrary real w replace w by $w-q\min_i(w_i/q_i)$. This visits exactly the nonnegative boundary. Thus
$$
 w^\top Hw+2v^\top w+1-e-2b\min_i(w_i/q_i)\ge0.
$$
Since $b<0$ the left side is the minimum of n quadratics. Each linear coefficient $v-b e_i/q_i$ annihilates q. Completing the square as in 109 gives
$$
 (v-b e_i/q_i)^\top G(v-b e_i/q_i)\le1-e\quad\text{for all i}.
$$
Here $e_i$ is a coordinate vector. Average with q. The mixed term vanishes since $G\mathbf1=0$, proving $e^2T\le b^2T\le1-e-v^\top Gv$. A stronger version replaces T in (1) by
$$
 \max_{a\in\Delta_n}\left[\sum_i a_iG_{ii}/q_i^2 -
 (a/q)^\top G(a/q)\right].
$$
This follows by taking any weighted variance of the same inequalities, using componentwise division. One may also require that an actual y realize the inequalities. The basic equivalence needs neither option.

The optional bound $e\le(2080/.14)N^{-5/4}$ for $N\ge1854$ follows by converting P to a compact K probability, applying 117 with the additional linear test $\sqrt h$, then undoing the normalization. The squared denominator stays fixed at least $.14$. The result uses only sites of S. This estimate is mainly asymptotic.

## 4. A fixed response scale replaces the small absolute comparison

For either compact model M and any unitary orientation, every positive definite table on **more than 100 times the model size** has a site z with
$$
 k(z,M)>1/104000 . \tag{2}
$$
Consequently every surviving positive table of size $N\ge208000$ satisfies simultaneously for every model
$$
 \max_{z\in X}|k(z,q)-k(z,M)|>1/208000 .\tag{3}
$$
In fact (2) already applies for all $N>1600$ and (3) whenever also $e\le1/208000$. No small stability estimate of 51 is used.

To prove (2), consider one compact model site $z_0=(I+sU)/\sqrt{1+s^2}$, $s=\sqrt2$ or $\sqrt{5/2}$. Every point within normalized Hilbert–Schmidt radius $r=3/20$ has its positive-plane cap of 26 covering the positive plane of $z_0$. Its smaller positive magnitude a and larger negative magnitude b (padded with zero) satisfy
$$
 (1-1/3)a-(1+1/3)b
 \ \ge\ (2-2s/3)/\sqrt{1+s^2}-2r\sqrt{2+2/9}>0
$$
by the ordered eigenvalue squared-distance bound. The base eigenvalue gap is at least $\sqrt{8/3}>1.63$. In the eigenbases of z and $z_0$, expand $\mathrm{tr}(z-z_0)^2$ as the sum of squared eigenvalue differences weighted by squared overlaps. Each cross-sign difference is at least $1.63-2r$ by Weyl, and the two cross rectangles each have squared overlap sum at least $\sin^2\theta$ for the largest positive-plane angle. Hence $\sin\theta\le\sqrt2 r/(1.63-2r)<1/6$. This implies $\theta<\tfrac12\arcsin(1/3)$. The cap lemma therefore gives nonnegative real products throughout the ball. On such a patch K is a Gram of at most 100 real symmetric-square coordinates minus positive semidefinite terms by 26. Positive diagonal congruence cannot raise this index. At most 100 sites of the positive definite table lie in each ball.

A remaining site z is at distance greater than r from every model site. At any compact z, 34 gives
$$
 K(z,M)\ge\min_{z_0\in M}|z-t_z\sqrt{1+s^2}\,z_0|^2/(200(1+s^2)).
$$
At zero trace take a positive-trace limit as in 222. Distance squared from a unit vector to another's nonnegative ray is at least half their squared distance, by the scalar projection formula. The model value of h is below one, and $\sqrt{2.72}<1.65$. Thus $k(z,M)>r^2/(1400\cdot1.65)>1/104000$. This proves (2) and (3).

If the conjecture holds but positive candidates exist for arbitrarily large N, take a weakly convergent subsequence of q. Since $e\to0$, its limit is a model M. By joint continuity on a compact space their potentials converge uniformly to the potential of M, contradicting (3). This proves eventual stopping. The translated W lists of 222 and even arbitrary clouds occupying just those model balls cannot generate the large full-rank branch. Their low costs must be handled by the uncorrected first test, which can invoke [226](../translate/README.md). This changes the finite criterion. It does not improve the uniform additive error for the original $\beta_N$ at every N.

## 5. Sharp controls and an obstruction through level twenty

For an n-sublist of a unit-diagonal regular simplex of size m the common off-diagonal is $h=-1/(m-1)$ and the response price is $(m-n)/(n(m-1))$. For W and D these are actual tables. A missing site gives $b=h-e$ and $b^2T=1-e$. The constant 1 in $e<1/n$ cannot be uniformly reduced on abstract unit-diagonal kernels, by taking $m\to\infty$. The [old 17-site survivor](../../contact22/force/README.md) fails immediately because its k has a negative direction even though all positive weights cost more than the target.

For a new obstruction use **all twenty** balanced six-sign vectors in the five-dimensional sum-zero plane, divided by $\sqrt6$, with Clifford radius $\sqrt3$. This is the [observer geometry](../../descent/observer/README.md) with an explicitly supplied different radius. The possible distinct cosines are $1/3,-1/3,-1$. Hence the actual trace-four price is $.56J+12I$ by the common-star quadratic. Every weighting has $L\ge1.16$. Yet the normalized excess has constant off-diagonal $-19/581$, so every sublist of size 17 through 20 satisfies (1), also with the stronger variance test by permutation symmetry and concavity. These are genuine positive-table survivors. They do not arise from a proved minimizing extension. The first possible passing level for the basic rule is therefore **at least 21**.

[check.py](check.py) checks all 400 ordered pairs, the old inertia obstruction, the geometric constants and the inverse algebra [by size](stair.csv). [Filter.lean](Filter.lean) checks five scalar implications. The support, variation and rank arguments are written proofs.

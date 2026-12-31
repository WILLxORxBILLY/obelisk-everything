# 72 · A uniform finite converse for the unrestricted action

[Trace reduction, 15](../../support/mixed/README.md) · [Positive index, 19](../../support/rank/README.md) · [Unscaled notation, 63](../../bridge/adj/README.md) · [Hierarchy, 67](../law/README.md) · [Mixed exclusion, 71](../tensor/README.md) · [Determinant gain, 73](../contact/README.md)

This tests the actual price at $\kappa=7/172$. The result below gives an exact equivalence with finitely supported independent trials, a uniform error **smaller in order than inverse population size**, and an explicit bound on the support size needed for any prescribed strict saving. Unlike approximation by rounding product roots, the bound is quadratic at contact even at singular matrices, repeated roots and transitions to complex pairs. It does not show that all the finite tests pass.

## 1. Compactify the excess, preserving its sign

Use the trace-four shape probability μ from 15 after discarding nonpositive traces and weighting by squared positive trace. Write $\tau=\operatorname{tr}/4$, $R=E_\mu\tau X^2$ (here $\tau X^2=\tau(X^2)$). For finite shape price L, $L\ge(7/800) R^2$ by 19. Equivalently bound the mean modulus below by $|\tau(XY)|$, then apply the rank-16 bound to the second moment in the real space of Hermitian matrices, first truncating. Define
$$
 z=X/\sqrt{\tau(X^2)},\quad t=\tau z,\quad
 d\nu=\tau(X^2)d\mu/R,\quad K(z,w)=C(z,w)-.94\,t^2(t')^2.
$$
Here C is the same homogeneous price $.215\sum r_i^2-.045(\sum r_i)^2$ on the four product moduli. Allow all z with $\tau(z^2)=1$, $t\ge0$, inertia at most two of either sign. On this compact space K is continuous by continuity of root multisets and
$$ I(\nu)=\iint K\,d\nu\,d\nu=(L-.94)/R^2. $$
Conversely any probability ν with $A=E t^2>0$ gives a shape law $t^2d\nu/A$ on $X=z/t$ ignoring zero trace. Its excess is the positive-trace part of I divided by $A^2$. All terms touching zero traces are nonnegative and their aggregate is at least $7\nu(t=0)^2/800$ by the same second moment proof. Thus negative I yields a cheaper actual independent law. If the global minimum is zero, equality allows no zero-trace mass. The physical equality then requires trace one by equality in the positive-trace reduction of 15. The normalized price on physical representatives is $64(S+\kappa T)/(1+4\kappa)$, with target $.94$ or $47/2752$ in the original units.

Let δ be the minimum of I, and $\delta_n$ the minimum on at most n atoms with arbitrary weights, diagonals included. Weak compactness gives both minima. Each finite test is a compact real algebraic optimization over rational data. Introduce real and imaginary parts of matrices and roots, match all characteristic coefficients with multiplicity and take nonnegative square roots for moduli. Encode inertia by a unitary diagonalization with ordered eigenvalues. No simplicity assumption is needed. For $n\ge10$, $\delta_n\le0$ by W.

## 2. An exact conditional variance identity

Write $P(z)=\operatorname{Sym}^2 z$, $Q(z)=\wedge^2 z$, and
$$
 J(z,w)=.215\Big(\sum r_i^2-\operatorname{tr}(zwzw)\Big)
       +.045\Big(16-(\sum r_i)^2\Big)\ge0.
$$
The first inequality uses the real trace of the square. For the second, triangularize zw in a unitary basis, align the phases of its diagonal by a unitary, and apply Hilbert–Schmidt Cauchy, giving $\sum r_i\le\|z\|_{HS}\|w\|_{HS}=4$. Both slacks vanish at $w=z$. The flip on the tensor square gives
$\operatorname{tr}(zwzw)=\langle P(z),P(w)\rangle-\langle Q(z),Q(w)\rangle$.

For any conditional population q, independent z,w of law q, put $\sigma(q)=E K(z,z)-E K(z,w)$. Use Hilbert–Schmidt variances (mean squared deviation). Then
$$
 \boxed{\sigma(q)=.215(\operatorname{Var}P-\operatorname{Var}Q)
       -.94\operatorname{Var}(t^2)-E J(z,w).} \tag{1}
$$
At a minimizing population **every** probability q on its support has $\sigma(q)\ge0$. In fact K is PSD on zero-sum signed masses there. Vary the minimum by small positive and negative multiples of a bounded density of mean zero. Approximate any finite signed mass by such measures using normalized restrictions to shrinking neighborhoods and continuity. Apply the result to $\delta_z-\delta_w$ and average. The same conclusion holds at a finite optimum on its active atoms. This also yields the conditional comparison
$$
 2E_{q,p}K\le E_{q,q}K+E_{p,p}K
$$
for any two subpopulations on that support, by testing $q-p$. The cross cells cannot choose their losses independently. For example the rays of diagonal matrices $(-2,-2,0,5)$ and $(0,0,1,2)$ cannot coexist there. After normalization half the sum of the two self prices K minus the mutual one is $-689327/2722500$. Each ray is admissible.

For any q, including nonstationary q,
$$
 \sigma(q)\le\min\{2.72,\ .86 E\|z-w\|_{HS}^2\}. \tag{2}
$$
The first follows from $C(z,z)\le .215\cdot16-.72$ and $C\ge0$, dropping the negative variance. For the second discard all subtractions in (1), use half the mean squared difference for variance and bound by the full tensor square. Its squared difference $32-2\operatorname{tr}(zw)^2$ is at most $8\|z-w\|^2_{HS}$ by completing the square. This is a **one-sided** estimate. It uses no unverified modulus of continuity for arbitrary product roots.

## 3. Reassemble an actual population with exact mixed interactions in expectation

Partition ν into finitely many populations $q_i$ of masses $p_i$. One can even use a probabilistic assignment to strata. In each nonempty stratum take $k_i$ independent points from its own conditional law, all strata independent, then give each point weight $p_i/k_i$. Denote the resulting probability by $\hat\nu$. Counting coincident indices gives
$$
 E I(\hat\nu)=I(\nu)+\sum_i\frac{p_i^2}{k_i}\sigma(q_i). \tag{3}
$$
Thus if $\sum k_i\le n$, then $I(\nu)\ge\delta_n-\sum p_i^2\sigma(q_i)/k_i$. All terms with unequal cell labels match **exactly in expectation**. The realized price uses two independent draws from the same realized table, including repeated indices. In particular if the right side of (3) is negative, a single realized table beats the target. No artificial matching of pair laws is permitted.

This also gives a marked higher-order test. For example to bound the least price at prescribed stratum masses, minimize the realized finite price with these weights and these same stratum memberships. Subtract the within-stratum bounds (1) or (2). The same estimate is valid for any other lower bound on all those realized tables. An angular cover alone need not control (2) if the spectra split. A cover of the actual matrix rays does. The [sign optimization in 73](../contact/README.md) instead preserves the determinant histogram and solves its cross payment.

The diagonal cannot be removed. On W the compact K has entries $4/5$ on the diagonal and $-4/45$ elsewhere. On D the entries are $75/98$ and $-5/98$. A uniformly shuffled multiset with equal multiplicities of the ten W atoms gives apparent excess $-(4/5)/(n-1)$ on two distinct slots. It gives zero for iid sampling of its empirical law. These statements follow directly from the [balanced pair formula](../../support/codes/README.md). Thus the inverse-size loss is real under exchangeability alone.

## 4. An explicit size bound without a spectral cutoff

Use any orthonormal system of real Hilbert–Schmidt coordinates in dimension 16. Use 32 signed charts by choosing a coordinate of largest modulus (tie by index), dividing by its modulus, then dividing the other 15 coordinates into h equal intervals of $[-1,1]$. In each chart map the face back to radius two by normalization. Its differential has norm at most two along every face segment, since the fixed coordinate is $\pm1$. In a cell the expected squared difference of two independent coordinates before normalization is at most $2/h^2$ per variable by the interval variance bound. Thus (2) gives $\sigma\le103.2/h^2$.

Set $k_i=1+\lfloor m p_i\rfloor$. For any positive integers m,h with $m+32h^{15}\le n$, compare this allocation and the single-cell n-sample construction:
$$
 \boxed{0\le\delta_n-\delta\le
 \epsilon_n=\min\{2.72/n,\ 103.2/(mh^2)\}.} \tag{4}
$$
The first bound works for every n. Indeed $\sum p_i^2/k_i\le1/m$. Taking $h=\lfloor(n/64)^{1/15}\rfloor$, $m=n-32h^{15}$ gives order $n^{-17/15}$. The dimension makes the improved asymptotic bound expensive. The data-dependent (3) can be much smaller.

**Converse.** If any admissible population saves $\eta>0$ below $.94$ in normalized physical units, its reduced shape law saves at least η, with $R^2\le752/7$. Consequently whenever $\epsilon_n<7\eta/752$ there is a cheaper law on at most n actual trace-one points. Conversely $\delta_n\ge0$ certifies the global lower bound $.94-(752/7)\epsilon_n$ for shape and physical laws (trivial if negative). In particular the unrestricted price assertion is equivalent to $\delta_n=0$ for all $n\ge10$. A violation can be taken with positive weights and K strictly positive definite on the zero-sum subspace, by minimizing on the finite set and moving a null variation to the boundary.

**Equality test.** Let G consist of all common unitary copies of the compact W and D laws. Use any metric inducing weak convergence. For example use a weighted sum of absolute moment discrepancies on a countable dense family of bounded continuous functions. The full conjecture is equivalent to the finite sign tests above **and** a strictly positive infimum over all finite populations at distance at least ε from G, for every ε positive (empty infimum infinite). Necessity follows by compactness. Sufficiency follows by approximating any other zero weakly by finite probabilities and using continuity of I. In particular checking finite zeros alone need not classify all possible limits. The missing uniform sign and isolation assertions have not been assumed in any bound here.

[Exact tests](check.py) · [Log](check.log) · [Sizes](rates.csv) · [Lean scalar identities](Compact.lean) · [Axioms](lean.log). All convergence and measure arguments are written proofs.

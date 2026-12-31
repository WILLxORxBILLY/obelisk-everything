# 87 · The mixed hinge from conditional second moments

[Positive trace and angle convention, 82](../union/README.md) · [sharp split coefficient, 85](../spectral/README.md) · [moving D, 86](../tangent/README.md) · [finite reduction, 19](../../support/rank/README.md) · [packet test, 78](../../realization/spectra/README.md)

**Result.** An arbitrary strict improvement has to pass a sequence of one-row tests. They keep the positive hinge *after the actual splitting*, without the worst-case squared perturbation cost of 82. They require only a finite list of conditional matrix second moments at each resolution. We bound their convergence error to the identified part of the price and display the exact leftover. In particular a neighborhood of the moving demicube cannot be made cheaper by arbitrary orientations from an entire split region. A third region has to carry a quantified mass in every reduced witness. No assumption on common eigenbases between regions is needed.

## 1. A positive hinge for the true matrices

Use the trace-four shape probability of 82, arbitrary admissible spectra, finite second moment, independent X and Y. Use **unscaled** roots of XY in this report. Put $\tau=\operatorname{tr}/4,\ g_X=\sqrt{\det X},\ g=g_Xg_Y$, $G=E g_X$. Use the mark $\rho_X$ called x in 85, the square root of the small to large opposite-product ratio, taking one if the large product vanishes. With $r=\rho_X\rho_Y$, write
$$
 a_r=1+.36w(r),\quad \phi_r=(1.5+.29w(r))^{-1},\qquad
 H_*=\tfrac12(\tau((XY)^2)-g),\quad J=Q-\tau((XY)^2)\ge0.
$$
Here M and Q are the first and second moments of the four root moduli. Use $C=.86Q-.72M^2$, $F=C-.14g$, $d=2M^2-Q$ and the sharp $\Xi=w(r)F-(d-g)\ge0$ of 85. There is the **exact identity**
$$
 C=.14g+.29\phi_r\Xi+
       a_r^{-1}\left(H_*+J/2+.25\phi_r\Xi\right). \tag{1}
$$
The parentheses are nonnegative. Indeed $a_r F=H_*+J/2+.36\Xi$ by substitution, and the parentheses equal $a_r\phi_r D$ with $D=1.5(Q-M^2)+.5(d-g)\ge0$ by AM–GM. Thus we have the joint lower price
$$
 C\ \ge\ .14g+.29\phi_r\Xi+a_r^{-1}[H_*]_+ . \tag{2}
$$
Exactly what is discarded is $a_r^{-1}(J/2+.25\phi_r\Xi-[-H_*]_+)\ge0$. No choice of a real root, no analytic continuation across a hinge and no split expansion are needed. The hinge term alone, with the determinant, is exact on a balanced Clifford star by 16. On general spectra $\Xi$ need not vanish.

For a fixed tested shape Y let $A_j$ be any finite measurable partition of the first draw with nonzero masses $p_j$, determinant means $G_j$, lower ratio bounds $r_j\le\rho_X$ there and real linear maps
$$
 \mathcal T_j(Y)=E[X Y X\mid A_j].
$$
The maps depend on the conditional second moments of X alone. Since $1/a_r$ increases with r by 85, Jensen in each cell gives
$$
 E_X C(X,Y)\ \ge\ .14Gg_Y+.29E_X(\phi_r\Xi)
 +\sum_j \frac{p_j}{2a_{r_j\rho_Y}}
     [\,\tau(Y\mathcal T_j(Y))-G_jg_Y\,]_+. \tag{3}
$$
The $\Xi$ term may be dropped when only moments are known. It can be retained if certified separately. In particular a law with a saving $\eta$ has average right side at most $.94-\eta$. There is a stronger support test. If any physical population is strictly cheaper, there is a finite shape witness by the trace reduction and iid empirical approximation with integrable diagonal after truncation. Explicitly restrict the shape law to a growing norm ball and renormalize, using nonnegative convergence before normalization. On a fixed ball the diagonal bias tends to zero. Minimize the finite price over the simplex and remove zero weights. First variation in both directions on this retained support gives **every row** equal to its price $<.94$. Hence (3) must be strictly below $.94$ at every retained Y for every partition. This conclusion is for a reduced witness. An arbitrary high-price atom need not be absent from the initially proposed law.

## 2. Uniform approximation to the hinge, with an explicit limit

Write $l_X=\tau X^2,\ Z=X/\sqrt{l_X}$ and $\hat g_X=g_X/l_X$. Use the norm $\|U\|=\sqrt{\tau U^*U}$ and $0\le\hat g_X\le1$ by AM–GM. Make nested finite partitions with diameters at most $\epsilon$ separately in Z, $\hat g_X$ and $\rho_X$ (use closed bounds and disjoint tie rules). Take ratio infima. For any Y the gap from the true integrated hinge in (2) to the sum in (3) is between zero and
$$
 \tfrac{15}2\epsilon (E l_X)l_Y .
$$
For proof normalize both arguments and use the cell weights tilted by $l_X$. Homogeneity and $[c v]_+=c[v]_+$ for $c\ge0$ recover exactly the original cell sum after undoing the tilt. For the normalized matrices the trace term varies by at most $8\epsilon$ in one argument, by telescoping and trace Cauchy with the partner of operator norm at most two. Thus the normalized hinge input varies by at most $4.5\epsilon$ and is bounded in modulus by $2.5$. The inverse coefficient has derivative in magnitude at most $.36(4/3)/.64^2<1.2$ by [85 §5](../spectral/README.md). The average clipped input differs from the clipped average by at most the input range. Adding the two errors gives $4.5+2.5(1.2)=7.5$. Refinement can only increase the bound by convexity and monotone ratio bounds.

The same argument on rectangles, using two independent conditional second moments, gives global error at most $15\epsilon(E l_X)^2$. For the one-sided partition integrated in Y it is half as large. These are bounds to (2), **not** to the full action unless the discarded term is controlled. The independent extension budget of [83](../adaptive/README.md) addresses the latter optimization by a different method. Conditional cells are sampled with their actual product probabilities throughout.

## 3. An explicit exclusion across two spectral regions

Take disjoint subpopulations A and B. Denote the conditional mass means by subscripts. Fix any one five-generator Hermitian Clifford star $\Gamma_i$. Use induced operator norm on the real Hermitian space with the preceding normalized Frobenius norm.

* In A require $\rho_X\ge15/16$, $a=E_A\tau(X-I)^2\in[2,5/2]$ and
$$
 \|\mathcal T_A-\mathcal M_a\|_{\rm op}\le.01,\qquad
 \mathcal M_a(Y)=Y+(a/5)\sum_{i=1}^5\Gamma_iY\Gamma_i .
$$
* In B require only $\rho_Y\ge4/5$ and $g_Y\le1/2$.

Then the following bounds hold with no assumption on the price **within A**,
$$
 E_A C(X,Y)\ge32521/32700\quad(Y\in B),\qquad
 E_{B\times B} C\ge2023/2000 .
$$

**Proof.** The identity, five generators and ten $i\Gamma_i\Gamma_j$ for $i<j$ give an orthonormal Hermitian basis. The sum of Clifford conjugations acts by $5,-3,1$ respectively, by counting commuting signs. The squared length of the projection of Y on the five generators is at most $R^2$, where Y has spectrum $1+R\pm p,1-R\pm q$. Indeed every unit combination of the generators has signature $(2,2)$ with eigenvalues $\pm1$, so maximizing its trace pairing over all such involutions gives R by the two largest eigenvalues. The remaining ten directions have positive coefficient. Consequently
$$
 \tau(Y\mathcal T_A(Y))\ge1+a+(1-3a/5)R^2-.01l_Y.
$$
The sign of the five-dimensional coefficient is negative here. Put $g_0=g_Y$. With $U=(R+1+p)(R-1+q)$ and $V=(R+1-p)(R-1-q)$ we have
$$
 R^2-1\le (U+V)/2=g_0(\rho_Y+1/\rho_Y)/2\le25g_0/24,\qquad
 l_Y\le2(1+R^2)\le121/24 .
$$
This also holds at $U=0$. Further $G_A\le a-1$ since $g_X\le R_X^2-1$. Throughout the cross region $r\ge.75$, so $w(r)<.25$ and $a_r\le1.09$. In (3) keep the A term for the conditional A law, replace the positive part by its argument after fixing this smaller coefficient, and combine determinant terms before using the **upper** bound on $G_A$. This gives
$$
 E_A C(X,Y)\ge
 m(a,g_0)=\frac{1+a+(1-3a/5)(1+25g_0/24)-(a-1)g_0-121/2400}{2.18}
            +.14(a-1)g_0 .
$$
The minimum of this bilinear expression is at $(5/2,1/2)$ by the four checked corners. For B alone $r\ge.64$, hence $w(r)<.36$ and $\phi_r>.62$. Use the constant mask $.62$ of 85, giving $E_{B\times B}C\ge1.054-.17G_B^2\ge1.0115$. The [rational test](check.py) squares only positive sides in checking both multiplier bounds.

## 4. Quantified consequences for a third region

Let $p,q,t$ be the masses of A, B and the rest. Put $c=32521/32700$, $b=2023/2000$. If the law has saving $\eta$, dropping all prices incident to the rest gives
$$
 \eta+2pq(c-.94)+q^2(b-.94)\le p^2(.94-L_A)+.94t(2-t).
$$
Here $L_A$ is the conditional self price. It can be bounded by 82, by the packet theorem 78 when applicable, or by the exact price of a specified population. If $L_A\ge.94$, adding any positive mass of B alone makes the price strictly greater than $.94$. Dropping the remainder prices is conservative.

More strongly, in **every reduced strict witness** with $q>0$ the B rows alone require
$$
 pc+qb<.94,\qquad .94t>p(c-.94)+q(b-.94).
$$
Thus A and B cannot exhaust such a witness even if $L_A$ is unknown. If their shares are equal within their union, the remaining mass must exceed $82421/1311941$. For tighter caps on $g_Y$ use the two decreasing endpoint functions $m(2,g_0),m(2.5,g_0)$ and the B formula. The [ledger](cuts.csv) records 101 cap values. These are necessary conditions, with no assertion of attainability.

In particular the obstruction in 86 occurs inside A. At $k=23/20$ and $0<u\le1/2000$, put $v=s_i^{-1/2}n_\sigma$. Its last four coordinates are fixed signed $1/\sqrt2$. Their conditional first and mixed second moments vanish by parity, and its first coordinate is $i\sqrt{1/s_i-2}$. Thus
$$
 2.5-a=.525u^2/(.16-u^2/4)\le4u^2,\qquad |E v_1|\le5u .
$$
For the latter, the two square roots start at $1/\sqrt2$, have u derivatives of magnitude below 2.4 on the interval and values below .75. The covariance without centering is diagonal with entries $a-2,.5,.5,.5,.5$. The linear part of $\mathcal T_A$ costs at most $2|E v_1|$, and the sum of absolute diagonal errors relative to $a/5$ is at most $2(2.5-a)$. Therefore $10u+8u^2<.01$ suffices. All these shapes are balanced. For all sufficiently small positive u, 86 supplies $L_A>.94$. This also holds at every ledger point with index at least five, by the separate interval replay. The mixed exclusion applies to the entire B region against these actual populations.

[Independent Clifford and coefficient replay](replay.py) · [generator log](check.log) · [replay log](replay.log) · [Lean scalar controls](Row.lean) · [axiom log](lean.log). The remaining unrestricted issue is the price of the uncovered rows, including populations with neither a large A part nor a large B part.

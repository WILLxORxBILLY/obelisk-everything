## 26.16 · The forced ceiling is transcendental

A stronger obstruction follows from the actual digits of the input. We use the real Schmidt subspace theorem in its classical form. For independent linear forms in $d$ variables with real algebraic coefficients, integer points with product of absolute values below $\|x\|_\infty^{-\epsilon}$ lie in finitely many proper rational subspaces, for fixed $\epsilon>0$. In dimension two this also gives the irrational algebraic approximation bound of Roth.

Let $F_j=\varphi^j(A)$. Then $F_{j+1}=F_jF_{j-1}$. Consecutive words in either concatenation order agree except for a final AB versus BA, and the common part is palindromic. Here are details. The first pair $AB,A$ works. Passing to the next pair prepends the longer old word to the two orders. For the palindrome assertion, write $F_j=P_j a b$ with $P_j$ the common part at the preceding scale. The new common part is
$$
        F_j P_{j-1}=P_j ab P_{j-1}
        =F_{j-1} P_j=P_{j-1}ba P_j.
$$
These are reversals by induction, starting with $P_2=A$, $P_1$ empty. Thus $z$ has unbounded palindromic prefixes.

Put $y=\sigma(z)$. An unscaled first-letter-outermost product for a palindrome has the form
$$
                   \begin{pmatrix}a&d\\ f&a\end{pmatrix}
$$
by reversal. Its column slopes $f/a$ and $a/d$ enclose $y$ at distance $1/(ad)$ from each other. Both $a,d$ grow and are comparable since the intervals shrink to $y>0$. Consequently $|dy-a|+|dy^2-f|=O(1/d)$. If $y$ were algebraic, apply the theorem to $d,dy-a,dy^2-f$ on $(d,a,f)$. The product is $O(1/d)$. One rational linear relation holds infinitely often, giving a relation on $(1,y,y^2)$ by division and passage to the limit. This contradicts [25.11](../25/RIGIDITY.md) since $r=y/(1+y)$ has degree greater than two or is transcendental. Thus $y,r,C,m$ are transcendental.

<!-- page -->

## 26.17 · All-size exclusions

**Ceiling obstruction.** Any finite device whose late reachable set, its closed convex hull, or just its late forecast set is semialgebraic over the real algebraic numbers, with algebraic read in the state versions, fails. Indeed the maximum in 26.5 would be algebraic by real closed field elimination. Even a tight semialgebraic outer bound on that maximum is impossible. A finite invariant polytope enclosing all reachable states can give a much looser upper bound. The positive compiler uses one only to keep probabilities interior.

**No rank collapse at a finite factor.** In the minimal extremal family let $d_*$ be the smallest actual rank of a finite physical product and $s$ the long-limit rank of 26.6. Necessarily $d_*>s$ for a rational optimizer. Otherwise take an actual rank-$s$ factor. It occurs with bounded gaps, so a fixed initial segment of $H$ and fixed terminal segment read backwards from $L$ both have rank $s$. The high limiting idempotent in 26.9 has image equal to that of the final product and kernel equal to that of the first. This projection onto a rational space along a rational complement is rational, contrary to its forecast. The argument covers arbitrary channel dimensions.

**A common quadratic contraction metric is impossible.** Suppose both full superoperators contract a common positive definite rational quadratic form, allowing equality. This includes bistochastic classical waits and unital quantum waits by the Hilbert–Schmidt inequality. At the central tape let $W$ be the subspace preserving norm under all forward prefixes. It is an intersection of kernels of rational positive semidefinite losses and hence rational, by finite dimension. The limiting idempotent $T_0$ of 26.9 is an orthogonal projection in this metric by contractivity. Its image is contained in $W$, since its return prefixes preserve the norm in the limit and shorter prefix losses cannot be undone. Conversely $T_0$ preserves the norm on $W$, so its image contains $W$. The rational orthogonal projection again contradicts $hT_0p_0=m$. An affine contraction on normalized states need not have such a metric on the full space.

<!-- page -->

## 26.18 · An aperiodic peak that passes the ceiling test in form

Here is an explicit competing control with the same maximizing address and a different transcendental maximum. Take
$$
      J(x)=\tfrac12+\tfrac18\sum_{i\ge1}2^{-i}1_{\{x_i=B\}},
      \qquad m'=J(L),\qquad t=12.
$$
This has rational affine letter maps. With $h_t=233$ the digit-tail bound $2^{-1-233\max(1,k)}/8$ is below $\delta^{k+1}/4$. Use **exactly** the penalty, padding and initial correction of 26.12–15. It yields a finite rational classical device. Its late maximum is $m'$ and every approaching sequence has reversed suffixes converging to $L$. For a bounded first disagreement the gap is uniformly positive. Conversely reversed prefixes approach equality.

To verify transcendence, the word $z$ starts $F_j F_{j-1} F_j$. This agrees with $F_j F_j F_{j-1}$ through all but the last two letters by 26.16. For $q=|F_j|,p=|F_{j-1}|$ the binary expansion of $z$ therefore agrees with periodic repetition of $F_j$ through $2q+p-2$ letters. The resulting rational approximation has denominator at most $2^q$ and error at most $2^{-2q-p+2}$. Since $p/q\to(\sqrt5-1)/2$ and the binary string has irrational frequency, Roth's theorem forces transcendence. Adding the initial A and the affine read preserves it.

This same control **fails** the requested value. Even $m'<1/2+1/32<m$ by the first two A's. The high words force error at least $E+m-m'$. Thus irrational limits, transcendence, exponential forgetting, the correct unique address and even full positivity after compilation do not settle the arithmetic match. The device is a mathematical controlled law. No native draw is inferred.

<!-- page -->

## 26.19 · Precision, minimum size and what remains

For a fixed denominator budget $D$ on the **single constant tail read**, the sharp error is
$$
                 E+\min_{1\le q\le D,\,p\in\mathbb Z}|m-p/q|.
$$
Indeed the two signal endpoints are both approached and all nonempty signals lie strictly between them. Use the nearest grid point to $m$ and retain $5/8$ initially. The minimizer is unique as a fraction. Rational bounds for $m$ certify the comparison since it cannot tie. This is a calibration budget on the spent read alone.

For unrestricted rational parameters one private alternative costs exactly $1/16$. With two alternatives both physical models have infimum $E$ by the same rational approximants. In the classical case there is no minimum at two by 25.11. A finite exact rational optimum would require at least three classical alternatives and at least two Hilbert dimensions. If the arithmetic test fails, **every** fixed finite size at or above two has that same unattained infimum.

**What is left.** No proof here puts this specific $m$ inside or outside $\mathcal D_L$. The equivalence isolates the obstruction in both directions. A negative result needs to exclude even signed, arbitrarily large rational matrix series on a single prescribed argument. A positive result needs only one such equality, without checking a channel, a probability bound, or a second word. In particular the substitution and score construction remove the separate need to synthesize a maximum at a prescribed irrational address.

A direct search over rational series has a one-sided check for each contracting candidate. Enclose both the series and $m$ until disjoint to refute a wrong value. This gives neither a terminating equality test nor a bound on the dimension to search. The result here is a structural characterization and several impossibility theorems, with the absolute existence and sharp rational attainment dimensions still open.
<!-- page -->

## 26.20 · Two extra linear directions are necessary

**Classical rank gap.** In 26.17 a rational classical optimum must have $d_*\ge s+2$. The same bound holds for quantum devices when $s=1$. Here ranks refer to physical linear products, including normalization.

First take a classical return idempotent of rank $s$ on the minimal tape system. It fixes $s$ disjoint probability columns. Indeed its image simplex is the convex hull of its columns. Every extreme probability must use only indices with that very column in its stationary mixture. Distinct extremes have disjoint support, making them independent, hence exactly $s$. The return words are prefixes on one tape. Along its forward orbit the columns remain disjoint by trace-distance contraction and convergence back to their original values.

Adjoin the evolving columns to that forward orbit and take a compact two-sided limit and a minimal subsystem. Its tape projection has the same minimal factor language. There is an open patch with fixed ordered disjoint supports $S_i$, by choosing maximal total support and requiring the positive entries to stay positive. Refine to a nonempty patch immediately following a fixed word $h$ of rank $d_*$. Indeed a sufficiently long past always contains a minimum-rank factor, so the whole past block has that rank. Write $V=\operatorname{im}\Phi_h$. It is rational and contains the $s$ current probabilities at every such cut.

Suppose $d_*=s+1$. Products between visits preserve $V$ and carry each support face into itself. The latter follows from the full support on that face of the transported probability. Choose visits separated by at least a large $N$ and at most $N$ plus the uniform return bound, by greedy selection. Only finitely many transfer words occur. Each restriction on $V$ has absolute determinant below $1/2$ by the exterior estimate for long factors. For quantum $s=1$ omit supports and use the whole trace-one line in $V$ with the same determinant estimate.

<!-- page -->

## 26.21 · Why one surplus direction cannot hide the ceiling

Use a high sequence from 25.5 in the same minimal language. Place each word on the lifted tape, leaving bounded end pieces around the selected visits. Pass to a subsequence with both end pieces fixed. Between them the transfer strings have diverging lengths and forecast limit $m$. Conversely **every** concatenation of these finitely many transfers with these ends is legal. By 26.5 its late forecast limits are at most $m$.

Consider $V_i=V\cap\mathbb R^{S_i}$. These disjoint rational subspaces have dimension at least one. There are two possibilities.

* One $V_i$ has dimension two. The others are lines and these spaces exhaust $V$. Each mass is constant under every transfer. The post-prefix column is rational. Thus the evolution on its mass slice is by rational affine scalar maps of slopes bounded by $1/2$ in magnitude. This argument also covers the quantum trace-one line directly.
* All $V_i$ are lines. Their trace-one generators are rational and fixed by every transfer. Propagate the rational post-suffix **read row backwards** on $V$. Its values on those generators stay fixed. The remaining single coordinate again evolves by rational affine contractions, since the final diagonal entry in this triangular basis equals the determinant. Reversing arbitrary transfer strings still gives all strings.

The interval hull $[l,h]$ of late scalar limits is rational at both ends. Its endpoints satisfy minimum and maximum over images of the two endpoints. Choose one attaining branch for each. This gives a rational two-equation affine fixed point with maximum row-sum norm below one. Its unique solution is rational. The largest late forecast with these ends, being an affine rational read on that interval, is rational. This contradicts $m$.

The argument counts actual rank at an intermediate cut and applies at arbitrarily large carrier size. In particular one rank-two factor in the Fibonacci language excludes any rational optimizer in either model, since $s$ is then one or two. The proof gives no rank-gap-two sufficiency claim.

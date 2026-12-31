# 73 · The exact cost of sharing determinant contacts

[Sharp pair coefficient and notation, 63](../../bridge/adj/README.md) · [Single sign test, 66](../../bridge/population/README.md) · [Actual price, 72](../charge/README.md) · [Certificates](check.py) · [Independent reconstruction](replay.py) · [Formal steps](Contact.lean)

At $7/172$ the sign payment can be solved exactly at **each product threshold**, for arbitrary prescribed determinant distribution. There is an exact simultaneous solution on two separated ranges of marks. For general spectra there is a convergent hierarchy with at most sixteen actual matrices per discretized mark. The matching configurations below establish sharpness for this payment only.

## 1. The quantity that propagates

Use the trace-four shape law of 63. Write $g=\sqrt{\det X}$, $h=\sqrt{\det Y}$, $\pi=gh$, $T=.4234$, $B=13/4$, and $\Lambda=8.294683\ldots$ exactly as there. Let $x=(X-I)/\|X-I\|_{HS}$, and let $r\le15$ be a positive dimension bound for x on positive marks. Put $H=1_{x\cdot y\ge0}$, including orthogonality. Use independent draws from **one** law. Reports 63 and 66 give
$$
 L-.94\ \ge\ .0003+.05 F+\|EV-J\|^2+\mathcal A-E U(gh)+E[H D(gh)],
$$
$$
 U(p)=\min(Tp,\Lambda p^2),\quad
 D(p)=U(p)-\min(Tp,Bp^2)=p^2\int_B^\Lambda 1_{p\le T/t}\,dt.
$$
Indeed $H=1$ implies $\operatorname{tr}(XY)\ge4$. Use the better option there **before** integration. Nonnegative integrals justify all layer exchanges. The determinant-weighted measure $\eta=g^2\,d\mu$ may have infinite total mass, but is finite on bounded marks. In this section a mass means η-mass.

## 2. One threshold, all spectra

Fix $c>0$. Call $g\le\sqrt c$ low, the rest high. Write l for low mass. For high h let $R(h)$ be the low mass with $g>c/h$. Then
$$
 \boxed{\iint H1_{gh\le c}\,d\eta\,d\eta
 \ \ge\ \min_{0\le z\le l/(r+1)}
 \left[z^2+\frac{(l-z)^2}{r}
       +2\int_{\rm high}(z-R(h))_+\,d\eta(h)\right].} \tag{1}
$$
The ignored histogram in a square-only estimate loses the last term. This is a one-variable convex minimization. For discrete marks sort the tails, test their breakpoints and the clipped stationary points on the intervening intervals.

**Proof.** Let Q be the low-low H integral. For a unit direction u let y be the low mass with $x\cdot u\ge0$. Add an auxiliary point of weight a at u. The obtuse-set bound of 66 on this enlarged population gives
$$
 (l+a)^2/(r+1)\le Q+2ay+a^2
$$
for every $a\ge0$. If $y\le l/(r+1)$ take $a=(l-(r+1)y)/r$, giving $Q\ge y^2+(l-y)^2/r$. Otherwise take zero. Set z to the infimum of y over directions clipped above by $l/(r+1)$. Passage to the infimum uses continuity of this quadratic, no continuity of the closed sign indicator. Each high direction still sees at least $(z-R(h))_+$ in the permitted low prefix. High-high pairs contribute zero. This proves (1), including atoms at the cut.

**Attainment.** A regular simplex of $r+1$ rays has H equal to equality of the ray labels. Put the largest z of low mass on one ray, splitting a tie if necessary. Spread the other low mass equally on the r remaining rays. Send **every** high mark to the first ray. Its intersection with each permitted prefix is precisely the excess in (1). The interval is compact and the objective lower semicontinuous by Fatou. Zero always has finite value. For $r=15$ these assignments have actual admissible matrix lifts (§4). For smaller r the sharpness statement is for the directional problem.

Integrate (1) over $c=T/t$, $B\le t\le\Lambda$. This is a rigorous lower bound. The layer minimizers need not agree. The same issue occurs if the competing panels of a pair comparison implicitly choose different populations.

## 3. Simultaneous optimization

A second bound uses **one** z. Take the low part $g\le a=\sqrt{T/\Lambda}$ and every other mark high. Write $d=\Lambda-B$. Keep the same low mass l. Low-low gain per unit η-product equals d. For high h put
$$
 w(g,h)=[\min(\Lambda,T/(gh))-B]_+.
$$
The value at zero is understood by continuity. Write $\eta_z$ for the largest z of low mass as above. Then
$$
 E[H D(gh)]\ge\min_{0\le z\le l/(r+1)}
 \left\{d[z^2+(l-z)^2/r]+
 2\int_{\rm high}\int w(g,h)\,d\eta_z(g)\,d\eta(h)\right\}. \tag{2}
$$
Indeed every high direction sees at least z of low mass, and w decreases in g, so its cheapest selection is the same top tail. Drop high-high gains. If the high marks all satisfy $h\ge\sqrt{T/B}$ these omitted gains vanish, and the same simplex attains (2) simultaneously. Intermediate marks can instead be dropped from both sides by restricting to the separated submeasure. Neither procedure requires conditional independence of marks and direction.

For two positive marks separated as above with high η-mass m and cross coefficient w the unique optimal load is
$$ z=\max(0,l-rmw/d)/(r+1). $$
In the saturated case the entire first ray is reserved for high marks. The cost is $dl^2/r$, even though no high-high gain is required. At $g=.2,h=.4$ the cross coefficient is strictly between zero and d, so if both masses are positive, separate threshold optimizations are **strictly** weaker. The active layers require a smaller z than the inactive layers. These two strictly convex low objectives cannot share their minimizer.

**A mixed-spectrum exclusion.** Give each of $.2,.4$ probability p, all remaining mass singular. Then for $0\le p\le .08195$ the actual price is strictly above $.94$, for all angles, radii and splittings. Indeed $l=.04p,m=.16p$, $w=.4234/.08-3.25$, z is zero at r=15. Subtract
$\Lambda l^2+.4234(.32)p^2-dl^2/15$
from $.0003+.05p[.20-(.4-.226)^2]$. This concave function exceeds $18\cdot10^{-9}$ at both ends even using the outward bounds in 63. At $.08194,.08195$ the previous three unaugmented scalar options in 66 and even the low-square discount $dl^2/16$ on U leave a negative margin. This illustrates the effect of the cross term. The sharp sign optimizer need not minimize the other terms.

## 4. Sixteen rays are possible on actual matrices

Take $I,X,-Y,Z$ in that order for the usual Pauli matrices. Use their 15 nonidentity tensor products in lexicographic order, with one-based minus signs at 7,11,13,14 and plus signs elsewhere. Let M denote this signed sum. Conjugate by all sixteen tensor words. Character orthogonality gives $\operatorname{tr}(M_i M_j)=64\,1_{i=j}-4$. The polynomial is
$$
 (t-5)(t+3)(t^2+2t-11).
$$
[Direct multiplication](check.log) and [binary character replay](replay.log) check the signs and the power sums $(0,60,24,1140)$. For $s\ge1/3$ the shape $I+sM_i$ has the correct inertia. Its determinant increases continuously from zero to infinity as the four absolute factors increase. Use the unique scale giving $g^2$. This gives even unbounded mark laws a measurable common lift, with finite mean squared norm when $E g<\infty$. Thus a hypothetical universal improvement of (2) on separated marks must use further data, for instance the modulus sum rather than only the sign of the centered trace.

## 5. A finite contact problem with an explicit remainder

For k prescribed positive marks with given probabilities, the minimum of the **entire** discount $E[H D]$ is an optimization over at most $16k$ actual matrices. A mark may also prescribe a spectrum or any nonempty semialgebraic set of allowed shapes having that determinant. Fix all marks and remove singular points from the discount. For finite supports, whenever two directions in one mark have nonnegative product, their two self entries and mutual entry all equal $D(g^2)$. Moving their combined mass to one or the other endpoint preserves this square and is affine on all other interactions. Choose the cheaper endpoint. At termination each mark consists of pairwise strictly obtuse directions, at most 16. For general measures approximate by independent empirical samples within each mark. The expectation differs only on same-index pairs by at most $\sup D/n$ with n samples per mark. Thus the infima agree. Only finitely many closed/nonclosed sign patterns occur at this size. For each **realizable** pattern choose witnesses and minimize over compact weight simplices, allowing zeros. This proves attainment despite the jumps. Feasibility uses simultaneous real polynomial conditions on all matrices, including strict negative signs and the inertia restrictions. A table of individually realizable pairs does not suffice.

For arbitrary prescribed scalar mark distribution with free admissible shapes there is a subtlety. A traceless unit direction x may have more than two negative eigenvalues. Along $I+s x$ it can cease to be admissible at large s. But **every positive mark attainable on a ray permits all smaller marks there**. Move s back to the first scale at which the second smallest eigenvalue reaches zero. The smallest eigenvalue is already nonpositive. Between this scale and the supplied s the third eigenvalue remains nonnegative, and the determinant is continuous starting at zero. Use the first root for any smaller requested mark, a Borel choice by polynomial root ordering.

Ignore the tail $g>R$. Split the remaining distribution into k consecutive quantile intervals of equal mass (split atoms), and round to the essential **infimum** of each interval. Keep the masses unnormalized. Mark zero can be ignored. If $P_{R,k}$ is the resulting finite minimum then the true infimum lies in
$$
 \boxed{\left[P_{R,k}-6TR^2/k,\quad
 P_{R,k}+6TR^2/k+2(T^2/B)(1/k+\Pr(g>R))\right].}
$$
Indeed $D\le T^2/B$ and is $3T$-Lipschitz by the three pieces. Round an arbitrary solution down along its rays. The integral absolute mark change is at most $R/k$ since the disjoint interval widths sum to at most R. Products cost at most twice R times that error before applying the Lipschitz constant. This proves the left side. For the right, use the minimizing directions of interval $i+1$ for the original law on interval i, keeping the prescribed distribution by drawing independently within that interval. This again moves marks **down**. The sum of these displacement bounds telescopes across consecutive lower endpoints, at most R before multiplying by the interval mass. Restore the final interval and the tail by §4. Their incident pairs have mass at most twice their total probability. Send k to infinity then R to infinity. One may use algebraic rounded marks below the infima for lower tests, accounting for additional displacement and preserving the direction constraint. The displayed two-sided estimate uses the exact quantiles.

Thus this is an exact hierarchy for the determinant-sign term. For the actual action the diagonal and mutual prices in one mark differ. The affine merge would be invalid there. [72](../charge/README.md) gives a different quantitative converse that keeps the full price.

[Mixed ledger](mixed.csv) · [Lean output](lean.log). The ledger uses conservative endpoint enclosures in both floor columns, with the old column referring to the square-only discount. The measure and optimization arguments are written proofs.

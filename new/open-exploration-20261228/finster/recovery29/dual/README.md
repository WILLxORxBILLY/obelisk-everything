# 196 · A spectral exclusion with no upper radius or angular cutoff

[Sharp two-block extension 197](Cone.md) · [Paired products 25](../../joint/tube/README.md) · [Weighted symmetric square 42](../../triple/caps/README.md) · [Uniqueness 155](../../advance25/global/README.md) · [193](../compete/README.md) · [Check](check.py) · [Lean](Scalar.lean) · [Plate](../atlas/226.png)

## 1. Result

Use iid sampling at physical mean trace one. Normalize positive traces to four and reweight by squared trace as in [15](../../support/mixed/README.md). Expectations below are for this one shape law. Write the four eigenvalues as
$$
 1+R\pm p,\quad 1-R\pm n,\qquad R\ge1,\quad 0\le p\le1+R,\quad 0\le n\le R-1 .
$$
Use zero padding at singularities. There is no restriction on support size, orientation, relative angle, internal split directions or dependence on radius.

**Theorem.** If $n=0$ almost surely and $E R^2\le2$, W uniquely minimizes the action plus multiplier times size on this whole class up to common unitary, throughout
$$
 \boxed{1/26\ \le\ \kappa\ \le\ 11/76 .}
$$
At $\kappa=7/172$ the value is $47/2752$. This permits splitting the positive block all the way to zero. The shared-star and radial spread assumptions of 193 disappear for the optimum, though its separate quantitative estimate remains useful. D has $ER^2=5/2$ and lies outside the class. Below the crossing it beats W in the unrestricted problem.

There is a stronger test admitting **both** splits. Set
$$
 \beta=\frac{4\kappa}{1+4\kappa},\quad B=\frac{25-30\beta}{7},\quad
 U=R^2-1+pn,\quad H=(R-1)p+(R+1)n,\quad
 A=R^2-1+(p^2+n^2)/2,\quad N=\sqrt{U^2+H^2}.
$$
Thus $B=104/35$ at the crossing and $2\le B\le3$ on the interval. For $B>2$ put
$$
 D=\sqrt{A^2+B(B-2)N^2},\qquad
 v_B=\begin{cases}
 0 & N=0,\\
 BN^2/(A+D) & N>0,\ D\le6,\\
 12BN^2/[(6+A)^2+B(B-2)N^2]&D>6,\ N>0.
 \end{cases} \tag{1}
$$

**At a specified multiplier, $E v_B\le1$ suffices for the same conclusion**, with
$$
 L_\beta\ge .8+\beta+\frac7{15}(B/2-1)(1-E v_B) .\tag{2}
$$
Here $L_\beta$ is the shape price. For the physical law multiply the right side by the square of the positive-trace-square mass to bound $64(S+\kappa T)/(1+4\kappa)$. At the crossing the coefficient of $1-Ev_B$ is $17/75$. The test still works replacing N by $U\cos\theta+H\sin\theta$ in (1) and the mean by $e_B=\sup_{\theta\in[0,\pi/2]} E v_{B,\theta}$. The direction must be common. A strict defeat requires one direction with mean above one.

## 2. Optimize the same weight at both ends

Write $M,Q$ for mean modulus and mean squared modulus of product roots. Then
$$
 C_\beta=(1-\beta)Q-(1-2\beta)M^2\ge0,\qquad L_\beta=E C_\beta.
$$
By 42 §1, $\operatorname{tr}\operatorname{Sym}^2(XY)\le2Q+8M^2$ and $2M^2-Q\le U U'+H H'$. Subtract the first trace divided by 12 from the price, leaving at least $-(5/6-\beta)(2M^2-Q)$. For any measurable $0\le f(X)\le1$, discard $(1-ff')C_\beta$ before applying this inequality. The weighted expected symmetric-square trace is the squared Hilbert–Schmidt norm of one matrix mean, at least one tenth of its trace squared. Since $\operatorname{tr}\operatorname{Sym}^2 X=12+2A$,
$$
 L_\beta\ge\frac{[E f(6+A)]^2}{30}
   -\frac{7B}{30}|E f(U,H)|^2 .\tag{3}
$$
At finite price all required second moments are finite. Indeed $C_\beta\ge\beta\tau(XY)^2$ for normalized trace $\tau$, and bounded restrictions yield the square of the trace of the second moment divided by 16 by Gram Cauchy. Apply first in the physical law to justify trace reduction.

Take the tangent at 7 to the first square. Multiplying by $15/7$ and adding $7/2$, the resulting lower bound is
$$
 \max_{0\le f\le1}\left\{ E f(6+A)-\tfrac B2|E f(U,H)|^2\right\}
 =
 \min_{b,h\ge0}\left\{\frac{b^2+h^2}{2B}
                +E[6+A-bU-hH]_+\right\}. \tag{4}
$$
The range of $(E f(6+A),E f U,E f H)$ is compact by weak-star compactness in $L^\infty$. At a maximizer take $(b,h)=B E f(U,H)$. First variation over the box forces f to select the positive part of $6+A-bU-hH$, with ties allowed. This gives equality in completing the square and proves (4).

## 3. Least pointwise charge

Put $t=\sqrt{b^2+h^2}$ and $m=B/2+t^2/(2B)$. For $B>2$, (1) is precisely the least nonnegative v such that for every $b,h\ge0$
$$
 [6+A-bU-hH]_+\ \ge\ 6-(m-1)v .\tag{5}
$$
Align $(b,h)$ with $(U,H)$. The supremum over $t\ge0$ of
$$
 \frac{\min(6,tN-A)}{B/2-1+t^2/(2B)}
$$
is zero at $N=0$. For $N>0$ on the uncapped part the derivative has sign $B(B-2)N+2At-Nt^2$. Thus the maximum occurs at $t=(A+\min(D,6))/N$, giving (1). For a fixed direction just replace N by the specified dot product. Sharpness is for the pointwise affine charge.

Adding $t^2/(2B)$ and averaging, (5) gives at least $7-B/2+(m-1)(1-E v_B)$. Use $m\ge B/2$ and undo the scaling for (2). The common-angle version uses the direction of the minimizing vector in (4).

## 4. Why the entire positive split disappears

We prove (5) with $v=R^2-1$ when $n=0$ even at $B=2$. Write $x=R^2-1$. Completing the p square gives
$$
 6+A-bU-hH\ge 6-(b-1)x-\tfrac12 h^2(R-1)^2 .
$$
It suffices when $x>0$ and $(m-1)x<6$ to prove
$$
 b+\tfrac12 h^2\,\frac{R-1}{R+1}\le m . \tag{6}
$$
The zero x case is immediate. Let $k=(R+1)/(R-1)$. If $k\ge B$, (6) follows by $(b-B)^2\ge0$. Otherwise
$$
 b+h^2/(2k)\le (b^2+h^2+k^2)/(2k)
 =m+\frac{B-k}{k}\left(m-\frac{B+k}{2}\right).
$$
Here $m<1+6/x$. Also $2+12/x\le B+k$ because $R>(B+1)/(B-1)$ and
$$
 (B+k-2)x-12=(B-1)R^2+2R-B-9 .
$$
The polynomial increases for positive R. At the threshold its value is $8B/(B-1)-12=4(3-B)/(B-1)\ge0$. This proves (6) everywhere it is needed. Apply (4) as before.

## 5. Equality transfers to the proved multiplier

If $L_\beta=.8+\beta$ under either sufficient condition, take a maximizing f in (4). Equality must hold in (3). Any positive mass with $f<1$ gives a set of positive mass with $f\le1-\epsilon$. On the support of its restriction the continuous cost is strictly positive at every diagonal since X has trace four. The discarded cost would be positive even for diffuse measures. So $f=1$ almost surely.

With that weight the symmetric-square pair inequality must be equality throughout the support by continuity. The cap slack on the diagonal is $2((R+1)p+(R-1)n)^2$ by 42. Its multiplier $5/6-\beta$ is positive. Thus $p=n=0$ everywhere, including $R=1$ where $n=0$ by admissibility. The tangent requires $E(6+A)=7$ and hence $ER^2=2$.

Both separate pointwise slacks and the matrix trace Cauchy slack vanish, independently of the multiplier. At $\kappa'=1/8$ ($\beta'=1/3$), the true price is therefore
$$
 49/30-(5/6-\beta')=.8+\beta'.
$$
By [the unrestricted uniqueness theorem](../../advance25/global/README.md) this forces W up to unitary. Conversely W realizes equality in the positive-block theorem and in the norm-based test (1), with $v_B=1$. Physical equality also requires trace one almost surely. Only the classification uses the older directed theorem here.

## 6. Sharp scalar threshold

For $B>3$ in the physical range choose
$$
 \frac{B+1}{B-1}<R<\sqrt{1+6/(B-1)},\qquad x=R^2-1>1 .
$$
Give a site $(R,p,0)$ mass $1/x$ and $(1,0,0)$ the remaining mass. Thus $E R^2=2$. Both orientations can be identical. For sufficiently small $p>0$, **even maximizing the full scalar bound (3)** over the whole box misses W. Weight the low site one since its negative coordinates vanish. For weight y on the high site the polynomial is
$$
 [6(1-1/x)+y(1+(6+p^2/2)/x)]^2/30-7By^2(1+(R-1)^2p^2/x^2)/30 .
$$
At $p=0$ its derivative at one is $14(1+6/x-B)/30>0$, and at zero it is also positive. By continuity the maximum remains at one for small p, and its change from W is
$$
 \frac{7p^2}{30x}\left(1-B\,\frac{R-1}{R+1}\right)+\frac{p^4}{120x^2}<0 .
$$
The interval for R is nonempty precisely on this side of 3. Thus $1/26$ is the sharp lower endpoint **for this scalar proof on this class**. No competing action follows. At $B=104/35$ the reader also checks both splits at $p=n=1/5$, $R=\sqrt2$ on a single site. The scalar estimate drops below W although actual self price is high.

## 7. Search consequence

A cheaper law at the crossing must have $e_B>1$ and minimum in (4) below $7-B/2$. Only $b^2+h^2<B(14-B)$ in the first quadrant need be searched, by the nonnegative second term. With n sites the strictly convex dual objective is piecewise quadratic with one line per site at most. Its unique minimizer can be found by enumerating $O(n^2)$ faces and projecting each quadratic optimum onto its face. Direct summation on each costs $O(n^3)$ operations overall, plus the planar arrangement. Formula (1) takes linear arithmetic and constant working storage with a square root per site. These costs presume supplied spectra and masses. No comparisons of labels are assumed to reveal them.

D has $U=3/2,H=0$ and $v_B=3/2$ at the crossing and yet attains the target. This obstruction leaves the angular argument at D indispensable.

## 8. Unrestricted stability consequence

Use the shape law (physical representatives $X/4$ of trace one) in [149](../../frontier24/interval/README.md). Write $\mathcal S$ for its displayed nonnegative right hand side with spectral, degree-one and degree-two measurements and integrated reserve. For other traces apply positive trace-square weighting as above.

Use (4) at $B=3$. When the minimizing vector has $m\ge7$, its radial penalty alone pays the target. Otherwise $m-1<6$. Thus $L_{2/15}-(.8+2/15)\ge -(14/5)(e_3-1)_+$ where $e_3$ here denotes the common-direction test at $B=3$. Interpolate in **β** between $2/15$ and $12/37$ (the latter is $\kappa=3/25$). The weight on 149 is $37/1060$. In our units 149 gives at least $25\mathcal S/148$ excess there. Thus without any orientation or spectral restriction
$$
 \boxed{ L_{7/50}-.94\ge (5/848)\mathcal S
    -(1023/1060)(14/5)(e_3-1)_+. }\tag{7}
$$
For strict improvement the excess charge must pay this stability contribution. In particular the positive-split class in §1 enjoys the stability payment $5\mathcal S/848$, with no small-split condition. This interpolation does not presume the same optimizing law at different multipliers.

## 9. Exact controls and scope

A strict improvement over the unit-weight scalar test already occurs for mass $1/8$ at $(R,p,n)=(3,2,0)$ and $7/8$ at $(1,0,0)$. Here $E R^2=2$. Substitution in (3) with $f=1$ gives $85/96<.94$. But (1)–(2) certify $27979/27960>.94$ at **all** orientations of these spectra. This also allows arbitrary conditional orientation laws within the two strata. It is a separation of lower bounds on the same population.

[check.py](check.py) verifies this example, the two adverse scalar tests, the tangent, derivative and branch identities, the endpoint conversion and the interpolation. [Scalar.lean](Scalar.lean) checks the cone split in (6), square payment and two cost implications. Compactness, trace estimates and equality transfer are written proofs. No prior claims of complete lower optimality or a new law of motion are used.

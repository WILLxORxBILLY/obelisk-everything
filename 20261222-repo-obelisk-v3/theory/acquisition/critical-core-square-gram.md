---
title: A phase-uniform Gram for the critical core square bound
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-budget-completion-schur.md
  - theory/acquisition/critical-signed-scalar.md
  - engine/coherent_bridge/verify_critical_core_square_gram.py
---

# A phase-uniform Gram for the critical core square bound

At $\eta=2\sqrt2$ use normalized levels in $[-1,1]$, the critical gauge and $1/2\le s\le2/3$. For three negative-port levels $(-1,y,1)$ with equal outer negative masses, the sufficient quartic satisfies $\mathcal P\le0$ for every coherence, budget, and compatible finite completion. On the scalar survivor of that family the new bound is $\mathcal P\le-(1-\chi)/1000$ for $\chi\ge1/2$. The earlier scalar and lower-support results supply the other cases. The physical witness follows from the two-sided transfer $F\le\mathcal P$.

The proof also covers unequal outer masses and outer levels inside the interval. On the scalar survivor, put
$$
 d= (1+y_1)+(1-y_3),\qquad a=b_3-b_1.
$$
If $d+|a|\le1/700000$, the bound is $\mathcal P\le-(1-\chi)/2000$ for $\chi\ge1/2$. On the middle-mass band $1/25\le b_2\le49/400$, the larger collar $d+|a|\le1/60000$ has bound $\mathcal P\le-(1-\chi)/500$ in the same budget range. The larger collar requires only the original gauge and overlap in addition to its mass and spacing restrictions. Both statements quantify over every normalized coherence direction and completion.

## An explicit four-dimensional phase Gram

Use the [half-budget compensated chord](critical-budget-completion-schur.md#exact-cancellation-at-half-budget) and its core quantities $U,B,w,b=Bw$, $\ell=(B-I/3)b$ and $\delta=(3U/4-B+5I/12)w$. The completion eigenvalue cost is at most $4\delta^*U\delta$. For a saturated direction the [signed defect estimate](critical-signed-scalar.md#signed-defect-and-improved-scalar-cuts) gives $d_1\le(9/10)\sqrt{a_d}$ since $\widehat g\ge0$. The coefficient $\sqrt2+c_*/2$ multiplying $d_1$ in $Q_c$ is positive and at most $2$ on either sign branch. For $d_1<0$ its product with $d_1$ is nonpositive. Consequently on both sign branches the product is at most $(9/5)\sqrt{a_d}$. The rational replacement
$$
 \frac95\sqrt{a_d}\le\frac3{20}+\frac{27}{5}a_d
$$
follows by subtracting the left side and completing $(27/5)(\sqrt{a_d}-1/6)^2$.

Write $d_0=5w/12-b$, so $\delta=d_0+3Uw/4$. With $\kappa=11/2700$ a lower bound for $Q_c-4\delta^*U\delta$ is the following phase-free-in-coefficients polynomial evaluated at the actual $U$:
$$
 \begin{split}
 T(\widehat u)={}& 2b^*\ell-2\Re(w^*U\ell)-b^*Ub-4d_0^*Ud_0\\
 &-6\Re(w^*U^2d_0)-\tfrac32 w^*U^3w\\
 &-\kappa\left[8s/3+3/20+(27/5)a_d-\sum_i L(y_i)|\widehat u_i|^2\right].
 \end{split}
$$
Only the signed odd defect projection was majorized here. The filtered energies, diagonal correction and shared core constraints remain exact. In this expression the phase of $\widehat u$ itself is immaterial, so the same polynomial can be tested on the entire complex projective space of $v^\perp$.

Choose any real orthonormal basis $e_0,e_1$ for $v^\perp$. For $z=(z_0,z_1)$ put $u(z)=z_0e_0+z_1e_1$, and let
$$
 U_{ij}=K^f_{cc}\odot e_i e_j^*,\qquad U(z)=\sum_{i,j=0}^1 z_i\bar z_j U_{ij}.
$$
On $\|z\|=1$ this gives the actual $U$. Homogenize each term of degree $(n,n)$ in $z,\bar z$ with $(|z_0|^2+|z_1|^2)^{3-n}$. The result is
$$
 \sum_{i,j=0}^{3}G_{ij}\,z_0^{3-i} z_1^i\,\bar z_0^{3-j}\bar z_1^j .
$$
This defines a single Hermitian coefficient matrix. For direct assembly, a term from $n$ ordered matrix factors with indices $(i_1,j_1),\ldots,(i_n,j_n)$ and coefficient $c$ contributes $\binom{3-n}{k}c$ to position $(\sum i_\nu+k,\sum j_\nu+k)$ for $0\le k\le3-n$. For the diagonal defect term its degree-one coefficient is $\kappa\sum_a L(y_a)(e_i)_a(e_j)_a$. For the other terms the coefficients are the displayed operator products with $U$ replaced by the ordered factors. The version for $T-\varepsilon$ subtracts $\varepsilon\binom3i$ from each diagonal $i$. This covers all projective phases, including $z_0=0$, with no divisions by the gauge amplitude or the measurement determinant. Positive semidefiniteness is sufficient because the matrix contracts with the conjugated monomial vector. Failure of PSD would only obstruct this Gram choice.

The coefficient equations were checked by an independent exact-field contraction at five unit directions, including both coordinate axes and directions with nonzero imaginary coherence. The evaluator uses outward Arb enclosures and tests strict Hermitian LDL pivots. Every pivot is tested before division. If a pivot enclosure contains zero, the box is subdivided. Neither a nonpositive pivot enclosure nor a terminal unresolved cell is accepted.

## Complete equal-outer-mass anchor and two collars

For $b_2=t^2$, take $v=(m,t,m)$ with $m=\sqrt{(1-t^2)/2}$. The orthonormal basis is
$$
 e_0=(1,0,-1)/\sqrt2,\qquad e_1=(-t/\sqrt2,\sqrt2m,-t/\sqrt2).
$$
Reflection and conjugation preserve the scalar square majorant. With positive masses, the overlap upper bound forces $|y|\le\sqrt3/2$ unless there is a level collision. This follows from
$$
 |c(y)|^2-2/3=\frac{2(1-y^2)(4y^2-3)}{3(9-4y^2+4y^4)}.
$$
The checker covers the larger rational interval $0\le y\le7/8$, $0\le t\le1$. For the full balanced branch it tests the Gram of $T-1/1000$. A cell can be excluded if the enclosures separate it from the relaxed scalar domain
$$
 V\ge53/500,\quad 499/1000\le s\le667/1000,\quad \mu_2<469/1000.
$$
The larger domain contains the entire original scalar survivor. At exact admissible points $V=(1-t^2)(1+t^2 y^2)$. The zero-mass and collision limits use the established lower-support theorems. For the narrower middle-mass band $1/5\le t\le7/20$, the checker tests $T-1/200$ on the whole rectangle with no scalar exclusions. The relaxed full cover passed with 239,144 positive cells and 1,396 scalar exclusions. The band cover passed all 118,061 cells. Both had zero unresolved cells.

Here is the comparison from either rectangle to its collar. At the same middle level and middle mass, snap the outer levels to $-1,1$ and balance their masses. Put $h=d+|a|$. On the middle-mass band, both outer masses are at least $1/4$ on the segment to the anchor. The negative unit amplitude changes by at most $|a|$ in norm, by the difference of square roots. The real plane rotation taking the negative amplitude to its anchor has operator distance from the identity equal to that norm difference. Apply this rotation to the positive normalized direction to keep orthogonality and unit norm. This is permitted before estimating $T$ because the phase Gram covers the entire orthogonal space.

The physical kernel is $\sqrt2$-Lipschitz in its gap and the tail factor at either outer level is at most $\sqrt2$ times its ingress from the endpoint. The filtered kernel changes entrywise by at most $3d$ when snapping. For the off-diagonal entries the gap change is at most $d$ and the tail-product change is at most $\sqrt2d$. On the diagonal only the tail-product term changes, with the same bound. The witness overlap satisfies $|c'|\le2$. Thus
$$
 \|\Delta U\|,\|\Delta B\|\le3h,\qquad \|\Delta w\|\le2h .
$$
These hold for the band. In particular $\|\Delta b\|,\|\Delta Uw\|\le5h$, $\|\Delta\ell\|\le19h/3$. For $0\le B,U\le I$ we have $\|\delta\|\le7/6$ and $\|\Delta\delta\|\le8h$, by bounding the operator $3U/4-B+5I/12$. The filtered cubic coefficients $f_0,f_1,f_3$ change by at most $(29/3)h,(97/3)h,13h$ respectively. These follow by telescoping $f_0=-b^*\ell$, $f_1=2\Re((Uw)^*\ell)+b^*Ub$, $f_3=(Uw)^*U(Uw)$, using $\|\ell\|\le2/3$ and unit bounds on the other vectors. The change of $4\delta^*U\delta$ is bounded by $4(3(7/6)^2+(7/3)8)h$.

For the defect charge, $|\Delta s|\le4h$, $|\Delta a_d|\le3h$ and $|\Delta\sum_i|\widehat u_i|^2L(y_i)|\le h$. Indeed $0\le w_d(y)\le1/4$, $|w_d'|\le3$, $0\le L(y)\le1/6$ and $|L'|\le1$ follow from their rational expressions on $[-1,1]$. The total variation of the two outer negative masses is $|a|$. The total variation of the positive masses is at most twice the norm difference of the two positive amplitudes. Adding the displayed errors gives $|\Delta T|<153h$. On the band this leaves $T>1/500$ for $h\le1/60000$.

For the full collar on the scalar survivor, the variance bound $V>107/1000$ gives $1-b_2>107/4000$ by $V\le\sum_i b_i(y_i-y_2)^2\le4(1-b_2)$. If $h\le1/700000$, the outer masses on the comparison are then at least $1/100$. The normalized negative and positive amplitude changes are at most $4|a|$ and the matrix and witness estimates are bounded by twice the band estimates. For the diagonal charge, $|\Delta\sum_i|\widehat u_i|^2L(y_i)|\le d+(4/3)|a|\le2h$. Thus $|\Delta T|<306h$. In this collar $|\Delta V|\le4h$ by changing the first two moments, $|\Delta s|\le8h$, and $|\Delta\mu_2|\le14h$ by telescoping $w^*Bw$. These inequalities put the snapped anchor in the relaxed scalar domain. The original overlap again gives $|y_2|\le\sqrt3/2$ because each outer level is outside that middle interval and a distinct middle level outside it would contribute a strictly positive excess. Consequently the anchor certificate gives $T>1/2000$ on the full collar. The half-budget chord supplies the stated margins for all $Y$ and the exact convexity reduction covers all compatible completions.

## Remaining uniform certificate

There is a polynomial formulation for the same explicit Gram on the unrestricted core geometry. In the raw chart use $v_0=(1,b,k)$, $n=1+b^2+k^2$, $m=1+k^2$ and real orthogonal directions $(k,0,-1)$ and $(-b,1+k^2,-bk)$. Their squared lengths are $m$ and $mn$. Thus in the projective lift write $R=|z_0|^2+n|z_1|^2$. Multiplying the original unhomogenized scalar $T$ at the normalized ports by $n^4m^3R^3$ clears the mass normalizations. The resulting coefficient matrix is the same orthonormal-frame Gram by positive congruence and scaling, since the orthonormal phase coordinates are $(z_0,\sqrt n z_1)$. Its coefficients are rational in levels with positive denominators and polynomial in raw mass ratios of total degree at most 20. It is therefore possible to test the four leading minors or use matrix Bernstein bounds without phase, budget, or completion subdivisions.

Two geometric search charts for the normalized degree-three matrix found a minimum eigenvalue near $0.00943$ with the main geometry cuts, using the diagonal basis normalization $\sqrt{\binom3i}$. This was floating-point evidence. The five-dimensional natural interval attempt on the checker’s core range at depth 15 left all 32,768 cells unresolved. The failure of interval enclosures to certify a pivot gives no negative value of the Gram or the margin. The remaining uniform implication is PSD of the explicit Gram on core levels and masses intersecting the surviving physical domain, beyond the anchor, collars and other established cuts. A failure would require checking the exact scalar square test and then the sharper completion Schur and stationary tests. No physical counterexample was certified.

The checker binds the half-budget construction and the signed defect source by SHA-256. Run
$$
 \texttt{.venv/bin/python engine/coherent_bridge/verify_critical_core_square_gram.py}
$$
with \`--range balanced --depth 20\` for the relaxed full rectangle and \`--range balanced-band --depth 19\` for the larger-collar band. The checker SHA-256 is `b0fbb62d4ee56ab96534cee9f3853a44ce04f2eb42f985e643c494edfb8ba4dd`. No commits or tags were created.

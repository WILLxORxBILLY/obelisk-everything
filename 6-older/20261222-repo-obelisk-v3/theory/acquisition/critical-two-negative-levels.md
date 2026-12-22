---
title: Critical quartic margin for two arbitrary negative levels
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-quartic-joint.md
  - engine/coherent_bridge/verify_two_negative_levels.py
---

# Critical quartic margin for two arbitrary negative levels

At $h=\sqrt2$, suppose the negative port $v$ is supported on at most two arbitrary levels in $[-h,h]$. The positive port $u$ may occupy any finite number of levels, with any multiplicities. In the phase gauge $u^*Gv\le0$ real, the physical form satisfies
$$
 F\le-D/25 .
$$
Consequently on the critical moment search interval the sufficient quartic itself satisfies
$$
 \mathcal P=F_9+\kappa D\le-(1/25-2\kappa)D=-43D/1350,\qquad \kappa=11/2700 .
$$
This follows from $|F-F_9|\le\kappa D$. In the moment formulation this covers the **entire face condition $\operatorname{rank}B\le2$** (a union of faces). Indeed $B$ is the sum of the positive negative-port masses times $f(y)f(y)^*$. Any three distinct filter columns are independent: the nine scalar filter functions span all degree-at-most-eight numerators over their common denominator. Independence of the numerators follows from the successive zeros at the preceding nodes and the nonzero diagonal evaluations. Polynomial interpolation then separates three distinct positions.

## Reduction to five nonnegative real parameters

On the two negative axes choose $v=(u_0,t)/\sqrt N$, $N=u_0^2+t^2$, both components real nonnegative. The projection of the positive port onto these axes is $\alpha(t,-u_0)/\sqrt N$. Orthogonality gives this direction and the phase gauge gives real $0\le\alpha\le1$ when the levels are distinct and both components are nonzero. For zero first moment and distinct occupied negative levels this projection vanishes. At a single negative level the cross component also vanishes by orthogonality. Zero amplitudes and coincident locations follow from the direct single-level description or limits.

At fixed masses and coherences, the established exterior-mass convexity for $F$ allows concentration of the remaining squared norm $1-\alpha^2$ of the positive port at a single arbitrary location. The defect $D$ is affine in that distribution, so the same maximization applies to $F+D/25$. Equivalently use the [positive-marginal argument](critical-quartic-joint.md) with the full positive kernel instead of its nine-feature approximation. The positive port now has the single extra coordinate $\sqrt{1-\alpha^2}$ on an axis perpendicular to the negative axes.

Order the three positions and the two interval endpoints. In arbitrary common units, write the four consecutive gaps $(L,1,M,O)$ with $L,M,O\ge0$ and $S=L+1+M+O$. The strictly ordered triples are covered since the gap between the first and second positions is positive. The three normalized positions are $(-S+2L,-S+2(L+1),S-2O)/S$. The extra axis can be in any of the three positions. Set $g=1+e$, $\alpha=1/g$, and use $(t,u_0)=(1+d,1)$ or $(1,1+d)$ with $e,d\ge0$. Boundary limits include coincident levels (retaining orthogonal axes), endpoints, $\alpha=0$, and pure negative-port mass on one level.

## Polynomial sign

Write $A=X_{00}$ for the physical two-axis block, $J=X_{10}$ for the extra row, and $w=c(G)v$ on the two negative axes. Block multiplication gives
$$
 F=(Aw)^*(A+I/3)Aw +2\Re[(JAw)^*Jw]+(1-\alpha^2+1/3)|Jw|^2.
$$
The checker constructs the entries from the Cauchy kernel $1/(1+i(x_i-x_j))$ and $c(x)=(2+ix)/(3-x^2+2ix)$. To specify the positive clearing factor, let $x_1,x_2,y$ denote the *numerators* of the three normalized positions over $S$, with $y$ the extra location. Set
$$
 D_z=[S^2+2(z+S)^2][S^2+2(z-S)^2],\quad
 K=S^2+2(x_1-x_2)^2,\quad W=D_{x_1}D_{x_2},\quad
 J_d=\prod_i[S^2+2(y-x_i)^2].
$$
Rationalizing the displayed block calculation and the defect integral gives a polynomial for $-F-D/25$ multiplied by $g^6N^4K^3W^2J_d^2D_y$. The [checker](../../engine/coherent_bridge/verify_two_negative_levels.py) returns numerator and denominator separately. It independently reconstructs $F,D$ by level inner products at eighteen rational chart points.

Each chart has 489,440 or 489,508 nonzero monomials. In order of the extra position and then the two amplitude charts, the counts of negative coefficients are $10,0,42,42,0,10$. For each negative monomial with coefficient $v$, the checker finds positive adjacent coefficients $a,b$ in one variable with $4ab\ge v^2$. Factoring the common monomial, the grouped quadratic is nonnegative by completing the square. Before the next group it debits $v^2/(4b)$ and $b$ from the two positive coefficients. The remaining coefficients are all nonnegative. The six charts therefore certify the full continuous parameter range.

## Stability when the negative port has a tail

Let $\epsilon$ be the total negative mass outside any two levels. Then throughout the critical overlap search interval
$$
 \mathcal P\le -(1/25-2\kappa)D+20\sqrt{2\epsilon}.
$$
To see this for $\epsilon<1$, truncate $v$ to the two levels and normalize. A plane rotation taking $v$ to $v'$ moves each unit vector by at most $a=\sqrt{2\epsilon}$, since $\langle v,v'\rangle=\sqrt{1-\epsilon}$. Rotate $u$ by the same unitary to preserve orthogonality. Before fixing its phase this perturbs $X$ by at most $4a$ by positivity and unitality of the resolvent map. The change of $w$ is at most $a$, giving $|F-F'|\le(52/3)a$ by telescoping. A phase change of $u'$ leaves $F'$ fixed.

The change in $D$ before resetting phase is at most $(18/5)a$, by $\|W(x)\|\le9/10$ and Cauchy–Schwarz on the two orthonormal port columns. In physical units the phase-sensitive term of $D$ is $\Re\sum\sigma(x)z_x$, where $z_x=u_x^*v_x$ and $\sigma=W_{11}-W_{22}+2i\Im W_{12}$. The endpoint kernel formulas give $|\sigma'|\le8$ (each kernel and derivative has modulus at most one). For the truncated symbol this cross sum is a divided difference of $\sigma$ times $m'=u'^*Gv'$, because the two cross masses sum to zero. With just one occupied negative level the sum vanishes. Since the original first moment $m$ is nonpositive real, regauging changes $m'$ by at most $2|m'-m|\le4ha$. This changes $D$ by at most $32ha$. Together $|D'-D|<50a$ for $a>0$. The two-level result and the original transfer error now give the displayed estimate. For $\epsilon=1$ the bound holds trivially by contraction and $D\le9/5$.

In particular every violating tuple requires negative mass **strictly greater than $[(1/25-2\kappa)D]^2/800$ outside every pair of levels**, irrespective of where the positive port is supported. This exclusion has no unspecified continuity constant.

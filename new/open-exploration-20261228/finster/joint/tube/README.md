# 25 · An explicit exclusion for correlated radii and split eigenvalues

[Product pairing](../../geometry/README.md#products-in-indefinite-signature) · [Rooted inequality](../../support/triples/README.md) · [Conditional variant](../conditional/README.md) · [Generation](check.py) · [Coefficients](coefficients.csv) · [Independent replay](replay.py) · [Certified slices](strip.csv) · [Lean](Tube.lean)

## 1. A bound with no angular hypothesis

Use $C$ and $L=\mathbb E C=64(S+\kappa T)/(1+4\kappa)$ at $\kappa=7/172$ as in [Report 22](../split/README.md). Multiply physical trace-one shapes by four, put $\tau=\operatorname{tr}/4$, and list each shape's eigenvalues as
$$
 1+R\pm p,\quad 1-R\pm q,\qquad R\ge1,\quad 0\le p\le R+1,\quad 0\le q\le R-1 .
$$
In this report $a=R^2$ is the **squared separation of the two group means divided by four**. The full traceless square is $a+e^2$ for $e^2=(p^2+q^2)/2$. Let $A=\mathbb E a$. For any $0<l\le2/25$ suppose almost surely
$$
 21/20\le R,\qquad a\le b=2/(1-l).
$$
No conditions on masses, signs, directions, their changes with R or angular moments are needed. Set
$$
 G=(10l^2-27l+10)/50,\qquad
 P=(l+1/50)\frac{3l(1-2l)(1-5l)}{50(1+3l)} .
$$
Then
$$
 \boxed{\displaystyle L>.14(A-1)^2+(G+P)A^2-14400\,\mathbb E e^2.} \tag{1}
$$
In particular the right side at or above $.94$ strictly excludes the entire class. If all projected planes meet pairwise one can replace 14400 by **90**. No smallness of individual splittings is required. For mean-one physical trace use these tests after the positive trace-square weighting of Report 15. Multiply the entire right side by the square of the total weight, which is at least one.

For example let $b=50/23$, $A\ge24214403/11140625=b-2P$ and
$$
 \mathbb E e^2\le1754379375347151/48093991088867187500000.
$$
All these laws cost strictly more than W. This includes nonconstant separation, different orientations at every separation, and splitting of both pairs. The constants are conservative. This is a one-sided spectral restriction. It does not settle the full crossing.

## 2. Paying for splitting using the exterior product

Decompose $X=X_0+E$, $X_0=I+R U$, using the positive group for the $+1$ eigenspace of U. Choose a measurable completion at zero eigenvalues. Thus $E$ commutes with U, $\tau E=\tau EU=0$ and $\|E\|_2=e$ in normalized Hilbert–Schmidt norm. Use primes for the other shape Y, writing V for its involution. Set
$$
 w=a-1,\quad g=\sqrt{\det X},\quad
 D=(UV+VU)/2,\quad m=\tau D,\quad z=d^2=\tau(D-mI)^2 .
$$
Here $m\pm d$ are the two cosines of the projected planes, so $|m|+d\le1$ and $(D-mI)^2=zI$.

Write $M,Q$ for the mean and mean square of the four product root moduli. By the pairing theorem,
$$
 2M^2-Q\le(w+pq)(w'+p'q')+\delta\delta',
 \qquad \delta=(R-1)p+(R+1)q .
$$
Indeed the paired products are between $(w+pq-\delta)(w'+p'q'-\delta')$ and the corresponding plus product, with their product fixed to that of the two endpoints. Their half sum is bounded by the endpoint half sum, and controls $2M^2-Q$ by subtracting a square as in Report 22. This also holds at zero. Since $R\le1.5$, $pq\le e^2$, $pq\le1.25$ and $\delta^2\le13 e^2$, the right side is at most $ww'+8.375(e^2+e'^2)$. Also
$$
 0\le w-g\le\frac{R-1}{R+1}p^2+\frac{R+1}{R-1}q^2\le82e^2
$$
by expanding the determinant and using $\sqrt{(1-u)(1-v)}\ge1-u-v$ on the unit square. AM–GM gives $C\ge.14gg'\ge.14ww'-15(e^2+e'^2)$.

Use $Q\ge\tau((XY)^2)$ in $C=Q/2-.36(2M^2-Q)$. Expand $\tau((XY)^2)/2$ along the simultaneous straight lines from the projected shapes. The first derivative from E is $\tau(EY_0 X_0Y_0)$. Its absolute value is at most
$$
 (2R'+2RR'+4RR'^2|m|)\,e d\le21e d .
$$
In detail, for traces against E only the U-block diagonal matters. The corresponding parts of $V,\{U,V\},VUV$ are $DU,2D,(2D^2-I)U$, respectively, by multiplying the anticommutator. Subtract multiples of I and U, and use $D^2=(m^2+z)I+2m(D-mI)$. The other derivative has bound $21e'd$. **This cancellation is what changes a linear split error into a quadratic one.**

Every interpolated factor has operator norm at most five. Half the second derivative at each intermediate point is a sum over the six choices of two varied slots, with outside factor $1/2$. Cauchy gives an absolute bound $(25/2)(e^2+e'^2+4ee')\le37.5(e^2+e'^2)$. This bounds the integral remainder as well. For $t=1/R,t'=1/R'$ the projected polynomial satisfies
$$
 \tfrac12\tau((X_0Y_0)^2)-.36ww'
 =.14ww'+aa'[m^2+2tt'm+t^2+t'^2-1+z].
$$
Use the sharper linear estimate, valid down to the lower endpoint,
$$
 2R'+2RR'+4RR'^2|m|\le 10 RR',
 \quad
 10RR'(e+e')d\le .007aa' z+\tfrac{50000}7(e^2+e'^2).
$$
Indeed after division by $RR'$ the coefficient is at most $2/R+2+4R'\le10$. Combining the two lower bounds, using $37.5+.36(8.375)<45$ and rounding the total upwards, gives
$$
 C\ge.14ww'+aa'[m^2+2tt'm+t^2+t'^2-1+.993 z]_+
      -7200(e^2+e'^2). \tag{2}
$$
If $z=0$ only 45 is needed. The clipping in (2) is **after** adding the discounted wedge square. This step uses no regularity of individual roots.

## 3. A stronger common-shell lemma with one clip

Since $t,t'\ge t_0=1/\sqrt b$, the excess of the scalar quadratic in (2) over $(1+m)(m-l)$ is $(t-t')^2+2(1+m)(tt'-t_0^2)\ge0$. Reweight points by $a/A$. It suffices to show that for every common angular probability of projected planes the iid average of
$$
 J=[(1+m)(m-l)+.993 z]_+
$$
exceeds $G+P$. This scalar lemma uses a weaker cost than the former mean of two clips.

Use $v,K,B,c$ of Report 14, explicitly $v=(1+l)/(1+5l),K=2/(1+v)^2,B=2v-l,c=K(v^2-2vl+3/8)$. We have
$$
 J\ge K[(m+v)^2(m-l)+(m+B/3)z]+(1-m)(m-l)_+/4+z/16. \tag{3}
$$
For $m\ge l$, the coefficient of $(1-m)(m-l)$ in the spare angular term is $K(m+1+2v)-1\ge.4$. Up to $m=.8$ the z coefficient $.993$ suffices directly. Beyond .8 the angular remainder $.15(1-m)(m-l)$ pays at least $.2z$ by $z\le(1-m)^2$. For $-1<m<l$, check at zero and the knot $z=(1+m)(l-m)/.993$. At that knot the reserve per z is at least
$$
 K\left[.993(m+v)^2/(1+m)-m-B/3\right]
 \ge K(l+v)\left[.993(l+v)/(1+l)-2/3\right]\ge1/16 .
$$
The middle expression decreases with m by division of the square. Beyond the knot J grows with slope .993 which suffices by the same middle-range coefficient check. At $m=-1$ one has $z=0$.

Now repeat the rooted proof of [Report 14](../../support/triples/README.md#charging-all-defects), with $G'=G+P$ as the cap. To make the transfer explicit, minimize J on the compact space of angular laws. If the minimum is at most $G'$, then the row average of $(1+m)(m-l)_+$ is at most $G'$ on this support by first variation. Thus the very same expansion of the rooted inequality in that report applies to the row deficits and $p-G'/2$. Define
$$
 A_0=.2-.75G',\quad J_0=.2-G'-3l^2-2lG',\quad C_0=.54+4.5l ,
$$
$$
 D_0=A_0^2-G'^2/16-l(l+G'/2)(l+G').
$$
The coefficient loss is bounded by $|J_0|/2+(1+17l)G'/16\le.1\le2A_0$, and $-.4+3G'+2l\ge0$. Hence the rooted expansion, $C_0/16\ge2A_0/3$, $C_0 c\ge2l$, $C_0/4\ge.1$ and the three angular Gram inequalities in (3) give
$$
 D_0\le (2A_0/3)\mathbb E z+.1\mathbb E(1-m)(m-l)_++2l\mathbb E m
 \le C_0\big[G'-(1-5l^2)/(5+15l)\big].
$$
The strict reverse inequality is the last scalar test in [the log](check.log) after division by positive l. This proves (1).

## 4. Replay

[Generation](check.py) substitutes $l=2t/(25+25t)$ and clears powers of $25+25t$ in numerator and denominator separately. [The reader](replay.py) verifies nonnegative coefficients and exact identities at 33 rational nodes by univariate interpolation. In the original l coordinate the largest numerator and denominator degrees of the twelve expressions are at most 12 by direct counting after the common factors $1+l,1+3l,1+5l$ and l are cleared. The reconstructed numerator and denominator degrees are at most eight, so the cross differences have degree below 33. [Lean controls](lean.log) cover diagonal cancellation, a Young inequality, monotonicity and the knot. [Rational examples](replay.log) sample the consequences of the continuous theorem.

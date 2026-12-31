# 82 · Where an independent population must pay

[Mixed trace reduction, 15](../../support/mixed/README.md) · [Harmonic lift, 16](../../support/codes/README.md) · [Pairing, 25](../../joint/tube/README.md) · [Sectors, 79](../../realization/competitors/README.md) · [Orientation, 81](../../realization/reversal/README.md) · [Split penalty, 85](../spectral/README.md) · [Obstruction, 86](../tangent/README.md)

**Theorem.** For balanced spectra at $\kappa=7/172$ the sharp minimum is $47/2752$, with exactly W and D up to common unitary, under the following *one-sided* tests. Condition two independent draws on both radii, absolute bivector cosine $a$ and wedge length. Write $q$ for the probability of positive cosine. Require only
$$
 q\le 5/8\ \text{if } .2<a<.9,\qquad q\ge3/8\ \text{if } .6<a<1 .
$$
The tests are almost sure. In §2 the quantitative version applies without any test, including arbitrary splitting. It charges excess polarization only **on the incident angular gaps**, retains a positive radial and Gram remainder and gives the exact signed split correction. This is one simultaneous comparison. The $[1/4,3/4]$ single-plane test from 81 implies these conditions by conditional independence. Its separate pushforward test uses a different kernel. Do not combine the two certificates by switching kernels pair by pair.

## 1. The comparison

Use Borel probability on Hermitian four by four matrices of inertia at most two of each sign, mean trace one. Normalize the physical price to $64(S+\kappa T)/(1+4\kappa)$, target $.94=47/50$. On positive trace divide by the trace and multiply by four. Weight those shapes by the original squared trace and normalize to probability $\mu$. The physical normalized price dominates $L$ on shapes times the square of the total squared-positive-trace weight, which is at least one. This follows from bidegree two and positivity, with equality at the target requiring constant trace one when $L\ge.94$. By [19](../../support/rank/README.md) finite price gives finite second moment, which we assume.

Write the spectrum as $1+R\pm p,1-R\pm q_0^*$ with $R\ge1$, $0\le p\le1+R$, $0\le q_0^*\le R-1$, selecting the two sign blocks measurably even at zero. Put $x=1/R,\ s=x^2,\ Z=xX=xI+U+D_1$, U the traceless sign involution and $D_1$ traceless on each block with eigenvalues $\pm p_0,\pm q_0$, where $p_0=xp,q_0=xq_0^*$. Use $y,t,Z',V,D_2$ for the second draw. Put $A=E_\mu R^2,\ d\nu=R^2d\mu/A$. All pair expectations below are under $\nu^{\otimes2}$. In particular $A^2 E st=1$. With M and Q the mean modulus and mean squared modulus of the four roots of $ZZ'$,
$$
 C=.86Q-.72M^2,\qquad L=A^2 EC.
$$
Use $m$ for the signed plane cosine, $d$ for the wedge length, $z=d^2\le (1-|m|)^2$. Set $\omega=1-s,\ \omega'=1-t$ and
$$
 H=s+t-1+m^2+2xym,\quad E_0=.14\omega\omega'-.94st,\quad
 P=.0002[(s-t)^2+(s-.4)^2(s-.5)^2+(t-.4)^2(t-.5)^2].
$$
At zero split [79 §1](../../realization/competitors/README.md) gives $C\ge .14\omega\omega'+[H+z]_+$.

Let $P_j$ be normalized Gegenbauer polynomials of index $3/2$. Take the five [rational matrices](kernel.json) in order $1,2,3,5,4$. For $j=1,2,3$ start with the first six powers of $2s-.9$ from exponent zero. For 5 use the first five times $3(s-.4)$, for 4 the first four times $8(s-.4)(s-.5)$. Append powers 2 through 4 of $2.5[.3969-s]_+$ and multiply the entire vector by $4999997/5000000$ for $s<.3969$. Call it $b_j(s)$. Define
$$
 K_0=\sum_j b_j(s)^T M_j b_j(t) P_j(m),\quad
 K=K_0+z\partial_m^2K_0/6+z^2\partial_m^4K_0/120 .
$$
This is the uniform average in $m+d u$, $-1\le u\le1$. It is PSD by the lift in 16 and the checked positive leading principal minors. Thus $E K\ge0$ even on continuous supports by boundedness and empirical averaging. The auxiliary integral changes no sampling assumption.

**Exact certificate.** Write $B(m)=E_0+[H+.96z]_+-P-K$. Over the full closed boxes $0\le x,y\le1$ and the entire allowed wedge range,
$$
\begin{array}{ll}
 B(m)\ge0 & m\in\{-1\}\cup[-.6,.2]\cup[.9,1],\\
 B(m)+.6B(-m)\ge0 & m\in[-1,-.6]\cup[.2,.9],\\
 B(m)\ge-.05 & m\in[-1,-.6],\\
 B(m)\ge-.075 & m\in[.2,.9].
\end{array}
$$
See §4. All finite decimals are exact.

## 2. Necessary mass and price for every survivor

At $a=|m|$, disintegrate as in the theorem, under the radial reweighting (it leaves these conditionals unchanged). Set $q=1/2$ at zero, $r=2q-1$, $B_\pm=B(\pm a)$ and
$$
 D_*=[(4r-1)/3]_+[-B_+]_+ + [(-4r-1)/3]_+[-B_-]_+,\qquad
 R_*=qB_++(1-q)B_-+D_* .
$$
Then $R_*\ge0$. For example if $B_+<0$, then $B_-\ge-5B_+/3$ and only the first debit can be positive. The opposite case is symmetric. Define the signed gain
$$
 I=C-.14\omega\omega'-[H+.96z]_+ .
$$
There is an **identity** $(L-.94)/A^2=E(K+P+R_*+I-D_*)$. For balanced spectra $I\ge0$. Under the stated tests $D_*=0$, and equality then forces $P=0$ almost surely. Independence forces one radius $s=.4$ or $.5$. The common-radius equality theorem [14](../../support/triples/README.md) gives D or W respectively, and both pass the tests. This proves the theorem.

For a strictly cheaper population put $\eta=.94-L>0$, $b_*=\eta/A^2+E(K+P+R_*+I)$. Necessarily
$$
\begin{aligned}
 b_* = ED_* &\le .075 E[1_{.2<a<.9}[(4r-1)/3]_+]
          + .05 E[1_{.6<a<1}[(-4r-1)/3]_+]\\
 &\le .075\Pr(.2<m<.9)+.05\Pr(-1<m<-.6).
\end{aligned}
$$
The last line uses $[(4r-1)/3]_+\le q$ and its reflection. A sharper incidence test follows from actual sampling. Choose a Borel orientation on each unoriented plane. Given that plane and radius let $b$ be the conditional mean sign and $p_*$ the $\nu$ mass where $|b|>1/2$. Given both unsigned marks the signed cosine has sign mean $\pm bb'$ away from zero by independence. Conditioning down and applying Jensen bounds the first line by $.075 E[(4|bb'|-1)_+/3]$, still restricted to the union of the absolute gaps if desired. Neither polarized gives zero, one gives at most $1/3$, both at most one. Thus
$$
 b_*\le .075(p_*^2+2p_*(1-p_*)/3),\qquad
 p_*\ge \sqrt{1+3 b_*/.075}-1 .
$$
All bounds persist on replacing $I$ by any lower estimate. A nonpositive resulting demand forces no angular mass. In particular a split loss could by itself finance the saving. For balanced cheaper shapes the demand is strictly positive. Conditional sign in this argument refers to the projected plane, with no assertion that full split matrices conditional on that sign have identical distributions.

## 3. Charging splitting without a root regularity assumption

Use $\tau=\operatorname{tr}/4,\ e^2=\tau D_1^2=(p_0^2+q_0^2)/2$ and primes for the partner. Put $Z_0=xI+U$, $G=\sqrt{\det Z\det Z'}$, $\Delta=\omega\omega'-G\ge0$, $d_0=2M^2-Q$, $F=C-.14G\ge0$. Define
$$
 J=Q-\tau((ZZ')^2)\ge0,\qquad
 T_1=\tfrac12\{\tau((ZZ')^2)-\tau((Z_0 Z_0')^2)\}.
$$
The trace is real and takes the sum of squared roots even with Jordan blocks. The unsplit half trace is $H+z+.5\omega\omega'$ by 25. Since $C=.5Q-.36d_0$, choosing $\lambda=1$ for $H+.96z>0$ and zero otherwise (either at equality) gives
$$
 I=(1-\lambda)(F-.14\Delta)
   +\lambda\{.04z+.36\Delta+T_1+J/2-.36(d_0-G)\}. \tag{1}
$$
Thus the sharp $d_0-G=w F-\Xi$ of [85 §1](../spectral/README.md) applies directly in the active term, with the ratio marks of that report. A second bound uses [79 §3](../../realization/competitors/README.md),
$$
 d_0\le \bar d=(\omega+p_0q_0)(\omega'+p'_0q'_0)+\delta\delta'
 \le\omega\omega'+6(e^2+e'^2),\qquad \delta=(1-x)p_0+(1+x)q_0 .
$$
Both are legitimate simultaneously by taking the smaller upper bound.

Here is an explicit price for the trace error. Write $c^2=(2xy+4m)^2+4y^2,\ h=1+x+p_0,\ j=h(1-x+q_0)$, with $c'$ obtained by exchanging x and y. Then
$$
 T_1\ge-d(ce+c'e')-(j'e^2+je'^2)/2-2hh'ee'.
$$
Indeed put $N=(UV+VU)/2-mI$. The plane calculus of 25 gives $N^2=zI$, N commutes with U,V and the block diagonal part of V in U is $(mI+N)U$. The linear term $\tau(D_1 Z_0' Z_0 Z_0')$ reduces to $\tau(D_1 N[(2xy+4m)U+2yI])$ by $VUV=2(mI+N)V-U$ and block tracelessness. Cauchy gives the stated norm because $\tau U=0$. Interpolate both splits linearly with one parameter. In half the second derivative, the term $\tau(D_1 Z' D_1 Z')/2$ is at least $-j'e^2/2$ by diagonalizing the interpolated partner, whose opposite eigenvalue products are bounded below by $-j'$. Likewise for $D_2$. The four mixed terms together are bounded in magnitude by $2hh'ee'$ by trace Cauchy. These uniform bounds integrate with Taylor weight of total one for half the second derivative.

Since $h\le4,\ j\le4(1-s)\le4,\ c\le\sqrt{40}$, the quadratic terms cost at most $18(e^2+e'^2)$. Paying the linear terms from $.04z$ costs at most $(ce+c'e')^2/.16\le500(e^2+e'^2)$. Thus
$$
 I\ge(1-\lambda)(F-.14\Delta)
 +\lambda\{J/2+.36(\bar d-d_0)-520.16(e^2+e'^2)\}.
$$
The active coefficient becomes $20.16$ when the planes meet ($d=0$). Even the coarse integrated squared-split coefficient is now $1040.32$ instead of $128054$ in 79. The determinant debit is restricted to the inactive part. Formula (1) avoids either worst-case estimate. This is a quantitative constraint on every survivor. It leaves a genuine sign problem for the joint expectation.

## 4. Exact certificate specification

[Generator](check.py) · [polynomials](base.py) · [contact checks](local.py) · [independent reader](replay.py) · [ledger](cells.csv) · [formal algebra](Joint.lean)

There are three radial rectangles up to exchange, cutting each coordinate x,y at $.63$ and checking both closed branches. Cross them with the eight angular statements in the order given by the four good intervals, two reflected tests and two individual bounds interleaved as in the list named cuts. The point $-1$ is a separate root. For a reflected test use weight $b=.6$, otherwise zero. Write $f=(1+b)(E_0-P)-K_0(m)-bK_0(-m)$ plus the applicable individual cap. Write $v,w$ for the coefficients of $z,z^2$ in $K(m)+bK(-m)$ and $Z_*=(1-|m|)^2$.

Each ordinary leaf chooses a convex combination of adjacent policies, taking neither hinge, then the larger argument alone (when b is positive), then both. Thus we can pay $\alpha H(m)+\beta H(-m)+.96(\alpha+\beta)z$ below the true hinges, $0\le\alpha\le1,\ 0\le\beta\le b$. With $g=f+\alpha H(m)+\beta H(-m)$ check positivity of
$$
 g,\qquad g+Z_*(.96(\alpha+\beta)-v),\qquad
 g+Z_*(.96(\alpha+\beta)-v-Z_*w).
$$
This bounds both extreme slopes for $v+zw$. On root 003 instead take each extreme $l=v,v+Z_*w$. A lower bound is $f+[H+.96z]_+-lz$. Check $f$, $.96f+Hl$ and $f+H+Z_*(.96-l)$ for both slopes, covering zero, the possible kink and the far end. Alternatively check $f,f-Z_*l$ ignoring the hinge. All checks use integer Bernstein coefficients after clearing positive denominators, multidegree $(10,10,5)$ or $(12,12,5)$ at 003. The ledger records a lower bound on the **tested polynomials**, including the scaled kink test.

Eight local checks cover zero contacts. In the boxes specified in the generator set $\beta=b$, and use $\alpha=.425+.41(s+t-1)+.618m$ at W zero, $67/150+3(s+t-.8)$ at D positive kink, zero at D negative, and one at unit endpoints except $.38$ for the reflected negative endpoint. The script verifies admissible weights, vanishing value and first derivatives in x,y at the exact point, and positive definite radial Hessian on the box. For W zero include m as a third stationary coordinate and use strict diagonal dominance. For all other nonsingleton boxes the signed inward derivative in m is positive. The two lower slopes are nonnegative away from unit endpoints. At those endpoints $Z_*$ is the squared angular displacement, so the inward derivative dominates the possible negative slope times the angular box width. For singleton $-1$ no angular movement is possible. These tests include all boundary contacts and require no measured floating point margins.

The longest weighted side splits at its midpoint, weights $2,2,1$ with first tie. The [second reader](replay.log) reconstructs the full binary partition, regenerates the kernel and polynomials independently and checks the recorded rational margins and local enclosures. All 9,357 leaves across 24 roots are covered. [Generation](check.log) · [neighborhoods](local.log) · [Lean log](lean.log). The five Lean lemmas check scalar steps only. See the [common replay](../verify.sh).

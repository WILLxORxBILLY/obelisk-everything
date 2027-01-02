# 211 · All sixteen demicube weights can change against any one matrix

[Uniform insertion and spectral inequalities, 34](../../boundary/probe/README.md) · [Diagonal and normalization, 23](../../joint/rank/README.md) · [One-sided replacement, 109](../../oneside/replace/README.md) · [Fractional covers](../../matrix30/fractional/README.md) · [Signed lift control](audit.py) · [Cell ledger](cells.csv) · [Replay](verify.sh)

**Theorem.** Fix any unitary image of the demicube D. Delete any of its vertices, reweight those left arbitrarily, and add an arbitrary trace-four Hermitian Y of inertia at most $(2,2)$ with arbitrary mass. For independent draws the normalized price at $\kappa=7/172$ is at least $.94$, with equality only for the uniform D law after aggregating duplicates. Singular Y, arbitrary splitting, and all relative orientations are included. Section 6 also allows an entire continuum of added sites. The proof needs a new quantitative diagonal estimate against a signed vector of sixteen charges. It also gives an exact test for adding a whole external law and a bound on the residual interactions any strict improvement must have.

In physical units the bound is $S+\kappa T\ge47/2752$ with the support restriction imposed on normalized positive-trace shapes. Equality additionally requires trace one almost surely. Indeed by [15](../../support/mixed/README.md) discard nonpositive traces by nonnegativity, normalize each positive trace $t$ using $X=4x/t$, and weight by $t^2$. Total weight is at least one by Jensen under mean trace one, and the price scales by its square. Truncation gives the same implication for infinite second moment. The geometry, supplied spectral price and iid protocol are separate assumptions. This is not a derivation of a sampling rule from the comparison primitives.

## 1. An exact test for every reweighting

Use $\tau=\operatorname{tr}/4$. For product root moduli with uniform slots let $Q_2,M$ be second and first moments, $C=.86Q_2-.72M^2$, $L(\nu)=\iint C\,d\nu\,d\nu$. The D matrix is $.315J+10I$ where J is all ones. For any compactly supported probability $\nu$ on normalized shapes define
$$
 u_i=\frac{E_\nu C(D_i,Y)-.315}{10},\qquad
 v_i=\min(u_i,\lambda),\qquad \sum_i v_i=1.
$$
Report 34 gives $\sum u_i\ge1$. Thus this equation has a unique vector v with $\lambda=\max v_i>0$ even if the level is nonunique. It minimizes squared norm subject to $v\le u$, $\sum v_i=1$. Indeed for any feasible a,
$$
 \|a\|^2\ge\|v\|^2+\|a-v\|^2
$$
by $(a_i-v_i)(v_i-\lambda)\ge0$. Negative coordinates are allowed. This is the D specialization of the replacement problem in 109.

Write $p$ for the total external mass and $w_i\ge0$ for the masses on D, $\sum w_i=1-p$. For the actual independent price,
$$
 L-.94=10\|w+p v-\mathbf1/16\|^2+20p\,w\cdot(u-v)+p^2 B(\nu),
 \qquad B(\nu)=L(\nu)-.315-10\|v\|^2. \tag{1}
$$
Consequently **all additions of D to $\nu$ are safe iff $B(\nu)\ge0$**. Necessity follows by taking $p=1/(16\lambda)$ and $w_i=1/16-p v_i$, which kills the first two terms. Only sixteen price averages and the iid self price of $\nu$ are needed.

For a single Y write $v_Y=v(\delta_Y)$, $A=\tau(Y^2)-2$, $g=\sqrt{\det Y}$. The new bound is
$$
 \boxed{B(\delta_Y)= C(Y,Y)-.315-10\|v_Y\|^2\ \ge\
 .05\left(|g-1.5|+A-g\right).} \tag{2}
$$
It is strict off D. This proves the theorem by (1) and the D matrix. A scalar lower bound for uniform insertion alone does not prove (2).

## 2. Reducing a split matrix to two scalar charts

Write the eigenvalues as $1+R\pm\sqrt x,1-R\pm\sqrt y$, $R\ge1$, $0\le x\le(R+1)^2$, $0\le y\le(R-1)^2$. Then $A=R^2-1+(x+y)/2$ and $g^2=((R+1)^2-x)((R-1)^2-y)$. For $R>1$, AM–GM on the two fractional decrements from the unsplit determinant gives
$$
 A-g\ge R x/(R+1)+R y/(R-1).
$$
At $R=1$ we still have $A\ge g,\ (R-1)(A-g)\ge Ry$. The diagonal expansion of 23 gives
$$
 C(Y,Y)=4R^2+.14g^2+(2R^2+4.88R+2)x+(2R^2-4.88R+2)y+(x-y)^2/4
 \ \ge\ 4+2.9632 A+1.0368g+.14g^2=:D_0. \tag{3}
$$
Indeed $(4.88-2R)(R-1)=1.0368-2(R-1.72)^2$. This pays the possible negative y coefficient after subtracting $4+4A$.

If $g\ge1.5$, then $u_i\ge0$ by $C(D_i,Y)\ge .21g$, so $\|v_Y\|^2\le1$ and (3) suffices, strictly unless $A=g=1.5$. In that case Y has the D spectrum. Equality requires one $v_i=1$, hence $C(D_i,Y)\ge10.315$. Two matrices with this balanced spectrum decompose by principal angles into two blocks. Each product block has determinant $1.5^2$ and half-trace $H=1+2.5\cos(2\theta)$, so its mean modulus is $m=\max(1.5,|H|)$ and its second moment is $2m^2-1.5^2$. The price on the two blocks is $.86(m_1^2+m_2^2-1.5^2)-.18(m_1+m_2)^2$, strictly increasing in each $m_i\in[1.5,3.5]$. Thus its maximum requires both angles zero, giving $Y=D_i$.

Suppose now $\delta=1.5-g>0$. Shift by the universal determinant floor:
$$
 b=-.021\delta,\quad f_i=(C(D_i,Y)-.21g)/10\ge0,\quad
 z_i=v_i-b=\min(f_i,\lambda-b),\qquad T_0=\sum z_i=1+.336\delta.
$$
Here $T_0$ is a mass, unrelated to the physical boundedness observable. To prove (2) strictly it suffices that
$$
 \|z\|^2<Q-.005(\delta+A-g),\quad
 Q=(D_0-.315)/10-2b+16b^2
 =1-.4\delta+.29632(A-g)+.021056\delta^2. \tag{4}
$$
For $A-g\ge5\delta$ use $\|z\|^2\le T_0^2$ since $.29132\cdot5>1.077+.09184\cdot1.5$. The same works at $A\ge7$ directly by $.29132(7-g)>(1.077+.09184\delta)\delta$.

## 3. Deleting the expensive directions

Write $D_e=I+\Gamma(e)/\sqrt2$ for the sixteen even sign vectors $e\in\{\pm1\}^5$. Use the complete Clifford expansion $Y=I+\sqrt2\Gamma(w)+Z$ of [34 §2](../../boundary/probe/README.md), where Z is the bivector part, $s=\tau(Z^2)$, $W=|w|^2=(1+A-s)/2$, $H_e=1+e\cdot w$. For the skew matrix K of bivector coefficients, $\|K\|_F^2=2s$. Report 34 gives
$$
 B_e=(5s-|Ke|^2)/2+\sigma z_{\rm biv}^t D^{\rm biv}_e z_{\rm biv}/\sqrt2,\qquad
 \sum B_e=24s,\quad \sum H_e^2=24+8(A-s).
$$
Here the second term is linear in e with $\sigma=\pm1$ and the signed complementary-edge matrix of 34. Rotating e to the first coordinate shows that the second term is supported on the transverse bivectors and has norm there $\sqrt{5/2}$, while the first form is $5/2$ times the transverse projector. Thus $0\le B_e\le4.082s$. Also $s\ge(x+y)/2$ by the bound $\sqrt{2W}\le R$ on the vector projection (maximize the trace against a balanced involution by the two largest eigenvalues). Expanding $g^2$ gives
$$
 s\ge s_0=\frac{A^2-g^2}{4(1+A+\sqrt{1+A})}.
$$
Indeed $A^2-(R^2-1)^2\le2As$ and $(R^2-1)^2-g^2\le2(1+\sqrt{1+A})^2s$.

For any retained subset of size n with $\sum H_e^2\ge h,\sum B_e\ge B$, a lower bound for $\sum f_e$ is
$$
 P_n(h,B)=\tfrac1{10}\max\{0,h+B-n(1.29A+.21g),r,\ .26r+.1036(h-1.5ng)\},\qquad
 r=.64(h+B)-.48n(A+g). \tag{5}
$$
These are rows 1–4 of 34 after subtracting the determinant floor, using a fixed convex blend of rows 4 and 2 in the last term. In the generic test when deleting $j\ge3$ omit this last term.

Let $F_j$ bound below the sum of f left after *any* j deletions, $1\le j\le5$. Start with (5) for $n=16-j$, $B=(24-4.082j)s$,
$$
 h=24+8(A-s)-P_j^*(W),\qquad
 P_j^*(W)=
 \begin{cases}
 (\sqrt j+\sqrt{(j+4)W})^2,& W\le1+4/j,\\
 (2j+4)(1+W),& W\ge1+4/j .
 \end{cases} \tag{6}
$$
To see this, test the omitted H row against a unit vector a. Let $q=\sum a_i$, $l=\sum |a_i|$. Since distinct signs have dot products $1,-3$, expansion gives
$\|\sum a_i e_i\|^2\le4+2l^2-q^2\le4+2j-q^2$.
Maximizing $q+\sqrt{W(4+2j-q^2)}$ on $[-\sqrt j,\sqrt j]$ and squaring gives (6). This handles negative H entries too.

**One deletion.** Put $y_0=e_0\cdot w$ for the omitted direction. If $y_0\le0$, use
$$
 P_{15}(24+8(A-s)-\max(1,(1-\sqrt{5W})^2),19.918s).
$$
If $y_0\ge0$, use the ten neighbors with $e\cdot e_0=1$. Their sum is $2e_0$, their sum of outer products is $12I-2e_0e_0^t$. Hence $\sum H^2=10+12W+4y_0-2y_0^2$, and $\sum B_e\ge(25-12-\sqrt{10})s$. The linear bivector term here uses the norm bound with $2e_0$. Take
$$
 P_{10}\left(\min(10+12W,10+4\sqrt{5W}+2W),9.83s\right).
$$
Improve $F_1$ by taking the maximum with the lesser of these two alternatives.

**Two deletions.** If the signs differ in four entries, let X be the signed sum on the one common coordinate. The lost sum is at most $2(1+X)^2+8(W-X^2)\le8W+8/3$. If they differ in two entries let X be the signed sum on the three common coordinates. For $0\le X\le1$ the loss is at most $2(1+X)^2+4(W-X^2/3)\le4W+20/3$. For $X<0$ use $2+4W+(2/3)X^2\le2+6W\le8W+8/3$. For $X\ge1$ the six common neighbors have mean H equal to $1+X/3$, so their sum of squares is at least $32/3$. Thus improve $F_2$ by taking the maximum with
$$
 \min\{P_{14}(24+8(A-s)-\max(4W+20/3,8W+8/3),15.836s),P_6(32/3,0)\}.
$$

**Substituting only a lower bound for s.** In all tests we can replace s by any smaller nonnegative value, changing W accordingly. In (6), $P_j^*$ increases with slope at least $j+4$, so $h+B$ has slope at least $16-4.082j+(j+4)/2>0$ in s. For the other all-retained tests h falls at speed at most 8, B increases at speed at least 15.836. In the ten-neighbor test h falls at speed at most 6 since the two branches meet at $W=.8$ and the square-root branch is used for larger W. The blended row has coefficients $.27,.1664$ on $h,B$, and $.1664\cdot9.83>.27\cdot6$, $.1664\cdot15.836>.27\cdot8$. This also covers the blended generic tests with $j\le2$. Thus all substitutions are one-sided.

## 4. How five deletions control all sixteen charges

Arrange z decreasingly and let j count its entries at the common cap $\lambda-b$. If $k\le j$, the k-term prefix is $k/j$ times the j-term prefix, and the remaining entries after j are exactly their f values. If $k>j$, all entries outside the first k are likewise their f values. Thus bounds for the normalized prefixes of $z/T_0$ are
$$
 M_0=0,\quad M_k=k\max\left\{\tfrac16,\max_{k\le j\le5}\tfrac{1-F_j/T_0}{j}\right\}
 \quad(1\le k\le4),\qquad M_k=1\quad(k\ge5).
$$
The $1/6$ handles every larger cap multiplicity. By summation by parts against the decreasing entries of $z/T_0$, then Cauchy,
$$
 \|z\|^2\ \le\ T_0^2\min\left(M_1,\sum_{k=1}^5(M_k-M_{k-1})^2\right). \tag{7}
$$
Indeed the prefix inequalities imply $\|z/T_0\|^2\le\langle z/T_0,\Delta M\rangle$, even if the differences are not monotone. The first alternative uses $\sum z_i=T_0$. One may enlarge any prefix bounds before applying the argument.

**Bulk chart.** [check.py](check.py) covers $0\le A\le7,0\le g\le1.25$. On a box $[a,A_+]\times[c,g_+]$ intersect coordinate bounds with $g\le A$. Use
$$
 s_{\rm lo}=\frac{(a^2-g_+^2)_+}{4(1+A_++\sqrt{1+A_+})}.
$$
Substitute this constant throughout §3. Bound positive terms in h from below and losses from above using the lower and upper W respectively. In the nonpositive $y_0$ test the maximum with 1 makes the loss monotone in W. In (5) use upper $A,g$ for the subtractive terms. For the prefix formulas bound $T_0$ from above. The same upper $T_0$ goes outside (7). The right side of (4) is bounded below by evaluating Q at lower $A,g$ since $Q=.447376+.29632 A+.051096g+.021056g^2$, then subtracting $.005(1.5+A_+-2c)$.

**Corner chart.** Cover $0<\delta\le1/4$, $0\le t=(A-g)/\delta\le5$. Only the one-deletion case is needed. Compute a lower bound $k\in[0,.72]$ for $F_1/\delta$. Then $\max z_i\le T_0-k\delta$, since this is automatic if two or more entries reach the cap. The pair $(T_0-k\delta,k\delta)$ majorizes z after zero padding. Consequently (4) follows from
$$
 .29132t+2k-1.077>\delta((.336-k)^2+k^2), \tag{8}
$$
dropping a favorable $.021056\delta^2$ term.

On the box $[d,D_+]\times[t_-,t_+]$, enclose $A=1.5+(t-1)\delta$ by endpoints $a,A_+$. Put
$$
 \ell=\frac{t_-(a+1.5-D_+)}{4(1+A_++\sqrt{1+A_+})},\qquad u=(t_--1-\ell)/2 .
$$
Use $s=\ell\delta\le s_{\rm actual}$ in §3. For $y_0\ge0$, $W\ge1.25+u\delta\ge1$ on accepted boxes. Thus at this substituted s the ten-neighbor h satisfies
$$
 \frac{h-22.5}{\delta}\ge 2u+\frac{20u}{2.5+\sqrt{5(1.25+u\delta)}}.
$$
Use the smaller denominator for $u<0$ and the larger for $u\ge0$. In both cases take $\delta=D_+$, rounding the square root down for negative u and up otherwise. Calling this lower bound H, use as a lower bound for $F_1/\delta$ in this case
$$
 \max(0,r_*,.26r_*+.01036(H+15)),\qquad
 r_*=.064(H+9.83\ell)-.48(t_+-2).
$$
For $-2\le y_0\le0$, the omitted $H_e^2$ is at most one. Use the last two nonconstant rows of (5) and zero for $n=15$ with $h=23+8(a-\ell d),\ B=19.918\ell d$, upper $A,g$, dividing the result by $D_+$. Here $s=\ell d$ is itself a valid lower bound. Finally if $y_0\le-2$, the other five far signs with dot product $-3$ against $e_0$ have mean H at least $1+6/5$. Thus $F_1\ge .014(5(11/5)^2-5\cdot2.25)=.1813\ge.72\delta$ by the trace row alone. Take k as the minimum over the three cases, testing (8) with $t_-,D_+$.

**Certificate scope.** All finite decimals in this report are exact. The two charts contribute 1,768 and 187 accepted rectangles including two empty intersections. The [ledger](cells.csv) contains every rectangle and the floor of $10^9$ times its proof margin (unit marker for empty boxes), in (4) units on bulk and (8) units on corner. Minimum positive floors are 45,403 and 112,746 respectively. These are margins of different scalar inequalities, not uniform positive price gaps. Integer square roots enclose radicals within $2^{-40}$. No sampled orientation enters either chart. The second [audit](audit.py) independently checks coverage by vertical sweeps and re-evaluates the inequalities with alternative rational expressions and square comparisons on every radical. Decimal arithmetic there only proposes endpoints. Both procedures abort on any uncovered conclusion. This finishes (2).

## 5. Mixed remote laws and an exact negative control

Let $\bar v=E_\nu v_Y$ and $v=v(\nu)$. The former is feasible for the aggregate cap constraints. For independent $Y,Z\sim\nu$, define
$$
 V(Y,Z)=C(Y,Y)+C(Z,Z)-2C(Y,Z)-10\|v_Y-v_Z\|^2 .
$$
By expanding the squares, (1) and (2) give
$$
 B(\nu)=E_\nu B(\delta_Y)-\tfrac12 E V(Y,Z)+10(\|\bar v\|^2-\|v\|^2)
 \ \ge\ .05 E_\nu(|g-1.5|+A-g)+10\|\bar v-v\|^2-\tfrac12 E V(Y,Z). \tag{9}
$$
Thus any strict improvement must exceed **both** the spectral and the projection correction in its independent mean interaction loss. This also handles arbitrarily many sites whenever the last term is small enough. The compactness assumption in (1) and (9) can be replaced by integrability of all displayed terms. No law is assumed supported on D when testing it as the external population.

The pairwise strengthening $C(Y,Z)\ge.315+10v_Y\cdot v_Z$ fails on actual admissible shapes. Take W in the same Clifford star, on the five signed coordinate axes. For one word the sixteen cross prices are $.21+[(1\pm1)^2-1.5]_+$, eight of each kind. Its signed cap has entries $-.0105$ and $.1355$. Distinct orthogonal words have lift dot product $1/16$ and actual price $.14$, a deficit of $4/5$. Nevertheless on the *uniform ten words* $\bar v=v=\mathbf1/16$ and $B(\nu)=0$. The independently sampled diagonal and the off-diagonal deficits cancel. The audit enumerates this control and the neighbor identities. It would be invalid to promote a negative pair to a cheaper population.

The unresolved crossing now requires control of the joint term in (9) relative to the exact diagonal and projection gains, or a genuinely cheaper iid law. Replacing (9) by the sixteen insertion inequalities without the quadratic corrections loses even the sharp reweighting test. For n external sites the cap work uses $16n$ cross prices and sorting sixteen entries per site, hence linear time and constant extra storage if streamed for the averages. Evaluating the unrestricted iid self price directly needs $n(n+1)/2$ symmetric pair entries. These are counts of supplied price evaluations. Spectral arithmetic, state preparation and acquisition are not free binary comparisons.

## 6. A continuum of remote sites, with angular tolerance

Here is a class for which the interaction bound closes. In addition to **arbitrary reweighting and deletion on D**, allow an arbitrary compactly supported external population of balanced shapes
$$
 Y=I+R J_Y,\qquad R\ge1,\qquad J_Y^*=J_Y,\quad J_Y^2=I,\quad\tau(J_Y)=0.
$$
The theorem holds if the external population has one common ordered sign plane, **at all radii and at any orientation relative to D**. More generally set
$$
 g_R=R^2-1,\qquad m_R=\min\{10,\ 4R^2+.14 g_R^2-.315\}.
$$
For almost every independent external pair with radii $R,S$, let $c=\tau(J_YJ_Z)$. It suffices that
$$
 \max\left(.14g_Rg_S,\ (1+RSc)^2-.86g_Rg_S\right)
 \ \ge\ .315+\sqrt{m_Rm_S}. \tag{10}
$$
Different sign planes and correlated radius and orientation within a site are allowed. Equality of the population price with $.94$ still requires the uniform D law.

In fact $10\|v_Y\|^2\le m_R$ by (2) for $R^2\le2.5$ and nonnegativity of the cap above that threshold. This is strict off D, since for $R^2>2.5$ all sixteen cap coordinates are positive. Two balanced shapes have product roots paired with both pair products in modulus equal to $g_Rg_S$, by the principal-angle decomposition including zero determinants. Thus $2M^2-Q_2\le g_Rg_S$ by differences of the two pair sums, and $M^2\ge(1+RSc)^2$. The left side of (10) is a lower bound on C. By Cauchy, (10) implies $C(Y,Z)\ge.315+10v_Y\cdot v_Z$, strictly when a member lies off D. Integration and the aggregate projection in §1 give the claim.

For a common sign plane $c=1$, the second bound in (10) minus $.315$ equals
$$
 P(R,S)=(R+S)^2+.14g_Rg_S-.315.
$$
It is positive and increasing in each argument. Clamp both arguments at $\sqrt{2.5}$, leaving $m_R,m_S$ unchanged. In this square $m_R=P(R,R)$, and
$$
 10^4\left(P(R,S)^2-P(R,R)P(S,S)\right)
 =(R-S)^2\left(7641(R^2+S^2)+49682RS+3500-2800 R^2S^2\right)\ge0,
$$
since $RS\le2.5$. This proves (10), with room for angular variation when the two radii differ. For example $R=1,S=2$ permits $c\ge4/5$ directly in (10). The pair condition is sufficient only, as witnessed by the W control above.

## Replay

Run bash verify.sh here with Python 3.11+ and Lean 4.36.0 with matching Mathlib. The primary rational pass rebuilds the complete byte ledger in memory. Use python3 -B check.py --write to regenerate it. [Adverse.lean](Adverse.lean) checks the diagonal implication, shift and corner algebra, a row identity, the projection inequality and the §6 factorization. The spectral geometry, deletion estimates, aggregation and measure arguments are written proofs. [Log](verification.log).

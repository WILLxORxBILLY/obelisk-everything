# 231 · A universal exclusion from three angular moments, with a sharp direction of failure

[Mixed probes 225](../../exterior33/active/README.md) · [Twenty rows 227](../../exterior33/extend/README.md) · [Price and Clifford expansion 34](../../boundary/probe/README.md) · [Ratio bound 85](../../survivors/spectral/README.md) · [Response test 223](../../exterior33/response/README.md)

## 1. What must be absent from an escaping support

Use trace-four units and the supplied price $C=.86Q-.72M^2$ at $\kappa=7/172$, with the four product root moduli averaged in the mean square Q and mean M. For **any** admissible trace-four probe Y we prove

$$
 X=I+\sqrt a\,\Gamma(n),\qquad |n|=1,\qquad a\ge2.64
 \quad\Longrightarrow\quad E_X C(X,Y)>.940005
$$

provided the law of n in a fixed five-generator Clifford frame has each coordinate monomial moment of degrees one through three within $10^{-11}$ of the spherical values $(0,I_5/5,0)$. There is no upper radius cutoff, orientation relation to Y, or spectral restriction on Y beyond admissibility. The implication also applies to arbitrary positive mixtures of such designs with the hypothesis checked within each component. It can be used on finite sets independent of the proposed population weights.

In particular the support of a nonpositive minimizing law for the compact normalized kernel k of 223 cannot **even contain** a fixed-radius subfamily admitting such a weighting. To see this compactify X by $\sqrt{1+a}$ and a trace-positive compact probe y by $Y=y/\tau y$. The averaged K row is strictly positive, bounded below by $.000005(\tau y)^2/(1+a)$. The same row is nonnegative at trace zero by continuity. Conversion to k preserves signs as the diagonal on the design is constant. A law entirely at trace zero cannot minimize at a nonpositive price since there the kernel is nonnegative with strictly positive diagonal, hence positive integral by continuity. Integrating the rows against the one prospective minimizing law therefore contradicts stationarity on the design. For an arbitrary trace-four law, removing positive mass of such a design from any law at or below target leaves a strict defeat by expanding the two cross and self terms.

For a finite fixed-radius list in a Clifford frame, checking for a weighting is a linear feasibility problem with one variable per site, one mass equation and 55 angular coordinates. Restricting polynomials of degree at most three to the sphere removes six linear dimensions through $|n|^2=1$ and its five linear multiples. Thus Carathéodory needs at most **50** sites for a feasible test. Conversely if a finite or compact angular list at that a survives, strict separation of its moment hull from the closed tolerance box yields a cubic polynomial separating the whole list from spherical moments. This describes a geometric exclusion on arbitrary supports. It does not force supports to pass through a common frame or radius.

The threshold is close to necessary. Let $a_*$ be the infimum of cutoffs above which **all exact designs** satisfy universal insertion at price at least $.94$. We give an explicit family proving
$$
 2.6377886926 < a_* \le 2.64 .
$$
The lower side is strict by continuity of the constructed adverse insertion. It concerns cross price. Its iid self price is above 1.39. Consequently the lower side cannot itself refute the unrestricted crossing.

## 2. Two moments of the bivector price term

Use the orthogonal decomposition of 225,
$$
 Y=I+\Gamma(v)+Z,\quad V=|v|^2,\quad S=\tau Z^2=|z|^2,\quad
 A=V+S-1,\quad g=\sqrt{\det Y},\qquad \tau=\operatorname{tr}/4 .
$$
Here z is the two-form representing Z. Use $R,p,q,t=(p+q)/2,s=(p-q)/2$ as in 225 for the spectrum $1+R\pm p,1-R\pm q$. Put
$$
 B=\sqrt{aV},\quad J=B^2,\quad G=(a-1)g,\quad T=(a-1)(A-g),\quad D=G+T .
$$
T here is a nonnegative split variable. Write $m=n\cdot v/\sqrt V$ using any fixed unit direction when $V=0$. By 34 with $H=1+Bm$,
$$
 P=\tau(XYXY)=2H^2-D+2W,\qquad
 W=a(S-|\iota_n z|^2)+\sigma\sqrt a\,\langle *(z\wedge z),n\rangle\ge0 .
$$
Indeed in coordinates beginning with n, the complement two-form has squared norm $S-|\iota_n z|^2$, bounding the absolute value of its wedge square by Cauchy. Both choices of handedness work.

Use $E_0$ for the spherical moment functional. From 225 §2 or direct expansion,
$$
 U=E_0W=.6aS,\qquad W_1=E_0 mW=\frac{2a Rts}{5B},\qquad
 W_1\ge-\frac{U}{3\sqrt a}.
$$
The fractional formula needs $B>0$ only. The last inequality always holds by $|*(z\wedge z)|\le S$ and isotropic covariance. A second lower bound is
$$
 W_1\ge-\frac{a}{10(a-1)B}\big(\sqrt{1+A}-1\big)T .
$$
Indeed $4(Rs-t)^2=(A-2t^2)^2-g^2$ and $A-2t^2\ge g$ by [35](../../boundary/coupling/README.md). At $A=g$ the claim follows directly. Otherwise let $h=2t^2/(A-g)\in[0,1]$. Bounding $A+g-2t^2\le2A$ gives
$$
 Rts\ge\frac{A-g}2(h-\sqrt{A h(1-h)})
 \ge\frac{A-g}4(1-\sqrt{1+A}).
$$
The second inequality is Cauchy on $(2h-1,2\sqrt{h(1-h)})$.

## 3. The affine payment

Partition a by $2.64,2.65,2.67,2.75,3,3.5,+\infty$. On an interval with lower endpoint $\alpha$, define
$$
 L(D)=\min_a [a+aD/(a-1)] .
$$
The minimizing radius parameter is $1+\sqrt D$ clipped to the interval. L is concave as an infimum of affine functions. Since $aS=a+aD/(a-1)-J$, any lower chord $\ell$ of L gives $U\ge.6(\ell(D)-J)$. On a box of $(B,G,T)$ bound the positive coefficient of T in §2 from above by d using $a=\alpha$, upper D and lower B. At zero lower B discard this second estimate.

Choose an affine multiplier $l_0+l_1m$, permitting either sign, with $0\le\theta\le l_1$ and $0\le\psi\le l_0-\theta/(3\sqrt\alpha)$. At zero lower B require $\theta=l_1$. Then
$$
 E_0[(l_0+l_1m)W]\ge .6\psi(\ell(D)-J)-d(l_1-\theta)T=:Z_0 .
$$
This uses the first bound on $W_1$ with weight $\theta$ and the second with $l_1-\theta$. No reweighting of the population takes place.

Set $u=H^2-G$. By 225 (3), with its P coefficient doubled here,
$$
 C-.14G\ge\max\{0,\ e u,\ c(u+W-T/2),\ u+W-.86T\} .
$$
Here $e=1/(1+.86w)$ and $c=2/(2+.72w)$, with w the decreasing function of [85 §1](../../survivors/spectral/README.md). Evaluate it at $x=G_{\min}/(2(G_{\min}+T_{\max}))$ since $g/(A+\sqrt{A^2-g^2})\ge G/(2D)$ for nonzero D. At $D=0$ both pairing endpoints vanish and the same weakened bounds hold. Lowering e or c is safe by the zero row.

On the evenly spaced m knots from $-1$ to 1 choose nonnegative weights $b_i,d_i,f_i$ with sum at most one and $cd_i+f_i\ge l_0+l_1m_i$. Interpolate linearly. The nonnegativity of W implies
$$
 C\ge.14G+(be+dc+f)u-(dc/2+.86f)T+(l_0+l_1m)W .
$$
The advantage of the affine multiplier is that it only needs the third moment while the other two coefficients can adapt at each angle.


## 4. Full domain and proof ledger

The determinant floor settles $G\ge7$, and $.14E_0H^2=.14(1+J/5)$ settles $B\ge6$. The universal fourth row of 34 is $C\ge.32P-.18G$. Since $L(D)\ge(1+\sqrt D)^2$, its spherical bound is at least
$$
 .64-.256J+.384(1+2\sqrt D)+.064T-.116G .
$$
This exceeds 1.2 at $T\ge64,B\le6,G\le7$ by direct substitution of the worst endpoints. The remaining domain has $B\in[0,6],G\in[0,7],T\in[0,64]$. Split the first interval at 3. [cells.json](cells.json) stores six pairs of trees, one per radius interval. A node $[i,L,R]$ bisects coordinate i (zero-based, B,G,T) taking both closed halves. A scalar terminal 1 tests the last display against $.941$. The reader also accepts a scalar 0 for the elementary H bound. A terminal $[n,\text{row}]$ uses n equal angular subintervals.

Over a B interval $[u,v]$, the pair $(B,J)$ lies in the triangle with vertices $(u,u^2),((u+v)/2,uv),(v,v^2)$ by quadratic Bernstein interpolation. Take the product with both endpoints each of G and T, twelve vertices. At each vertex check, on every angular subinterval,
$$
 .14G+(be+dc+f)(1+2Bm+Jm^2-G)-(dc/2+.86f)T+Z_0
 >.94001+p_1m+p_2(m^2-.2)+p_3m^3 .
$$
Here d in dc is the interpolated knot weight. The scalar d in $Z_0$ is fixed over the box. The three p coefficients can depend on the vertex but are common to every angular subinterval there. By affine interpolation the inequality holds with interpolated p throughout the lifted box. This step requires the same angular weights and multipliers at all twelve vertices. Substitute into the last bound in §3 and integrate. The p terms vanish and the W term pays $Z_0$.

The integer row records values in units $10^{-8}$. Skip the trial objective, read $(l_0,l_1,\theta,\psi)$, twelve triples of p coefficients, then the three weights per knot. In the vertex order the T coordinate varies fastest, then G, then the three displayed triangle vertices. For rounding slack multiply the multipliers and knot weights by $.9999999$, then add $3\cdot10^{-8}$ to $l_0$ and $8\cdot10^{-8}$ to each f. The actual modified data pass the exact tests. [exact.py](exact.py) uses rational arithmetic with square roots bracketed to $10^{-15}$ by integer square root, then polarizes each cubic. [replay.py](replay.py) instead uses outward-rounded 176-bit Arb intervals, deriving the Bernstein coefficients from endpoint values and derivatives. The two readers accept 552 angular leaves, 33 direct leaves and 452,736 scalar polars. Checking scales linearly in the ledger length at these fixed precisions. [discover.py](discover.py) proposes a similar ledger by floating linear programming using SciPy. Its output may vary by version. No optimizer result is trusted.

### Moment errors and unbounded parameters

Let $\delta=10^{-11}$. The sums of absolute coefficients in n of $m,H^2,W$ are at most $3,(1+3B)^2,10aS$, respectively. For W use $\sum_i|\iota_{e_i}z|^2=2S$ and Cauchy on the five norms to bound the contraction square by $10S$ before multiplication by a. More sharply, its matrix has operator norm at most S so its entry sum is at most $5\sqrt5 S$ by Frobenius, or use the rank-independent Frobenius bound $\sqrt2 S$ from trace $2S$ and operator norm S to get $5\sqrt2 S$. Adding the constant S and the alternating term of coefficient sum at most $\sqrt{5/a}S$ gives the asserted $10aS$.

Thus the H tail loses at most $.14(1+3B)^2\delta$, absorbed for all $B\ge6$. For $B\le6,G\le7$ the fourth-row error is at most $.64(361+10aS)\delta$. If $aS>200$, keep the exact $1.2aS$ in $E_0P=2+.4J-D+1.2aS$ and use $D\le J+aS$. The resulting lower bound $.32(2-.6J+.2aS)-.18G$ has ample reserve growing linearly. Otherwise the fourth-row error is below $10^{-7}$. In the angular leaves $|p_i|\le1000$ and the verified multiplier bounds give $|l_0|,|l_1|<2$. The final error from the integrated p and W terms is at most $(39000+8\cdot2000)\delta<10^{-6}$. This proves §1 without assuming bounded a.

## 5. The obstruction has actual positive weights

Take a balanced probe in the same frame at squared radius $b=2.18630654$. For $a=2.6377886926$ put $B=\sqrt{ab}$, $G=(a-1)(b-1)$,
$$
 r=(\sqrt G-1)/B,\qquad u=(\sqrt G+1)/B,\qquad z=(1+r)/(1+5r).
$$
Use latitudes $1,r,-z$ relative to the probe axis with weights
$$
 w=\frac{.2-rz}{(1+z)(1-r)},\qquad p=\frac{z-w(1+z)}{r+z},\qquad q=1-w-p .
$$
On each nonpolar latitude take the eight signed orthonormal axes of the perpendicular four-space, scaled to the proper latitude. The first three axial moments are $0,.2,0$ by substitution. The conditional transverse odd moments vanish and the transverse covariance at latitude m is $(1-m^2)I_4/4$. This gives a genuine 17-site spherical 3-design.

Its cross price is **minimal over all 3-designs in this frame against this probe**. Indeed the actual common-star price is $.14G+[(1+Bm)^2-G]_+$. The second term dominates
$$
 B^2\frac{1+u}{(1+z)^2}(m-r)(m+z)^2 .
$$
Below r the polynomial is nonpositive. Above r use monotonicity of $(m+z)^2/(m+u)$ since $z\le r+2u$. Equality holds at the three chosen latitudes as $z\le u$. Integrate the cubic. Its expectation is fixed by the three moments and attained by the stated weights.

[controls.py](controls.py) verifies positivity, the moment identities up to containing-zero checks, all ordered self prices, and the cross bound with 250-bit outward enclosures. The displayed identities follow algebraically. In particular the cross price is less than $.939999999999$ while the actual iid self price is $1.39958456607\ldots$. [costs.csv](costs.csv) records 23 rounded controls. This separates a sharp cross failure from a cheaper population.

Run [verify.sh](verify.sh) with Bash, Python, python-flint and Lean 4.36 with Mathlib. [Coupon.lean](Coupon.lean) checks four algebraic implications. The remaining arguments are written and computational as specified above. The exclusion is uniform in the probe, but arbitrary escaping supports need not carry a conditionally isotropic star. The global sign remains open.

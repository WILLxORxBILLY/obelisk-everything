# 78 · Ten conditional populations can carry arbitrary spectral splitting

[Ten-point theorem, 23](../../joint/rank/README.md) · [Root inequality, 19](../../support/rank/README.md) · [Global 1/8 support](../../residual/README.md) · [Packing theorem, 74](../../consistency/packing/README.md) · [Common-law tests, 67](../../consistency/law/README.md)

**Result.** Consider a mixture of at most ten normalized populations. In each population assume a fixed positive sign plane, the same plane throughout that population. Allow both eigenvalue splittings to be arbitrary, as well as arbitrary eigenbases in the two sign blocks. Radius R can vary subject to
$$
 \operatorname{Var}(R)\le .001\, E q^2,
$$
where q is the negative splitting in that population. The planes, distributions and mean radii across the ten populations can be completely unrelated. Then on trace-one physical representatives the *pure* action is at least $1/80$, and at the crossing $L\ge .94$. W alone attains either bound up to common unitary. This includes arbitrary distributions of spectra on each plane with R fixed, even continuous distributions and singular admixture. In particular there is no restriction on the number of atoms or on the rank of the action matrix. Section 4 exhibits actual positive index eleven. The statement also holds for the squared positive trace weighting of physical populations of mean trace one, at the crossing.

A more general sufficient condition uses three numbers per population. It permits changing the sign plane within each group. Throughout, draw independently from the mixture. The two group labels themselves are independent. No stationarity of an execution or hidden dynamics is being postulated.

## 1. Reduction to three numbers per conditional law

For shapes X of trace four in the original inertia domain let $g_X=\sqrt{\det X}$. On every pair let s be the variance of the four eigenvalue moduli of XY, t the square of their mean, and $d=t-s$. Overload these letters for averages. Then $s=64S$, $t=16T$ on the physical representatives $X/4$, and $L=s+.14d$. Assume finite $E\operatorname{tr}X^2$ to begin with. This suffices for all pair integrals and follows at finite crossing price by [19](../../support/rank/README.md).

For a probability written $\sum_i p_i\nu_i$, denote by $V_i,D_i$ the averages of s,d over two iid draws from $\nu_i$, and let $g_i=E_{\nu_i}g_X$. These are within-group averages, including repeated atoms whenever present. Put
$$
 \delta_i=D_i-g_i^2,\qquad E_i=V_i-4(1+g_i),\qquad K_i=V_i-\delta_i/2.
$$
Here is the **three-number test** on $(V_i,D_i,g_i)$. Each group must have $E_i\ge0$ and satisfy either
$$
 E_i\ge\delta_i/2,\qquad\text{or}\qquad
 V_i\ge8,\quad V_iE_i\ge 2\delta_i,\quad V_i(1+E_i)\ge4\delta_i. \tag{1}
$$
These tests involve only the actual within-group pair law. For a measured pair table to mean these numbers one must independently establish its common-population interpretation.

**Proof.** Hold the conditional laws fixed and minimize s over the simplex of group probabilities. Drop zero weights. If $s\le .8$, stationarity in those weights and nonnegativity of the pair action give $p_iV_i\le .8$. Thus for n active groups, $4(1+G)\le .8 n$ with $G=\sum p_i g_i$. When $n\le10$ this gives $0\le G\le1$. On distinct groups apply the four-root inequality $d_{XY}\le g_Xg_Y+2s_{XY}$ and denote the retained cross contribution by
$$
 B=\sum_{i\ne j}p_ip_j\int [s_{XY}-(d_{XY}-g_Xg_Y)/2]\,d\nu_i(X)d\nu_j(Y)\ge0 .
$$
Then $s-d/2+G^2/2=B+\sum_i p_i^2K_i$ exactly.

Apply the two scalar row inequalities of [23 §2](../../joint/rank/README.md#2-the-row-inequalities) to each group. Their hypotheses only involve the scalars in (1). In the first branch $K_i\ge4(1+g_i)$, so the completed squares apply. In the second branch with $\delta_i>0$ one has $K_i\le V_i$ and both endpoint checks at $.8/V_i$ by (1). Hence for either branch
$$
 p_i^2 K_i\ge\max\{p_i(1.1+.4g_i)-.08,\ p_i(1.6+.8g_i)-.16\}.
$$
Sum, using weights $1-G,G$ on these alternatives, and add the unrestricted comparison $1.5s+.5d\ge1.7$ to obtain
$$
 2.5s\ge2+.08(1+G)(10-n)+.1G(1-G)+B. \tag{2}
$$
This forces $s\ge .8$ and equality in the unrestricted comparison at equality here. The latter forces W. An original law attaining $.8$ itself minimizes over weights, so the same conclusion applies directly to it. The inequality $L=.58s+.28(1.5s+.5d)$ gives the crossing assertion. Transfer to physical trace variation at the crossing by [15](../../support/mixed/README.md), with equality forcing physical trace one. For the plane theorem the only case of interest is finite crossing price or finite pure action under its stated variance condition, which itself presupposes a finite second moment of R.

Equation (2) is also a quantitative obstruction with **more than ten** groups if the minimizing weights give $G\le1$. In particular, if $G\le1$ automatically (for example each $g_i\le1$) and all subsets of the conditional laws have cross integrals of the bracket in B at least b on distinct pairs, then $B\ge .8 b$ for such a minimum since $p_i\le.2$. Thus **eleven** such populations with $b\ge .2$ are excluded from any strict improvement. This uses the actual common cross interactions. Equation (2) also works with a lower bound computed separately on each edge. There is no claim that all supports have such a decomposition.

## 2. Matrices on one sign plane

Within a group use coordinates
$$
 X=\operatorname{diag}\big((R+1)I+u\cdot\sigma,\,-(R-1)I-v\cdot\sigma\big)
$$
for Pauli matrices $\sigma$, $R\ge1$, $|u|\le R+1$, $q=|v|\le R-1$. Padded zeros are allowed on either side. Write
$$
 r=E R,\quad a=\sqrt{E R^2},\quad h=a-1,\quad w=a^2-1,\quad
 \omega=a^2-r^2,\quad P=E|u|^2,\quad Q=E|v|^2,\quad
 A=a^2+1+2r,\quad B_0=a^2+1-2r.
$$
Let $V,D,g$ be the three conditional numbers from §1. Cauchy gives $g^2\le(A-P)(B_0-Q)$. With independent primed variables define
$$
 m=(R+1)(R'+1)+u\cdot u',\qquad n=(R-1)(R'-1)+v\cdot v'.
$$
Both products of the semidefinite blocks have nonnegative real eigenvalues by the square-root product identity, including singular limits. Their means are m,n and their respective expected determinants are $(A-P)^2,(B_0-Q)^2$. Consequently
$$
 V=\tfrac14 E(m-n)^2+\tfrac12[E m^2+E n^2-(A-P)^2-(B_0-Q)^2],\quad
 D=\tfrac12[(A-P)^2+(B_0-Q)^2-E(m-n)^2].
$$

For any real vector signal z on the same population put $b_z=E z$, $c_z=E Rz$. Then
$$
 (r-a) E|z|^2\le 2 b_z\cdot c_z\le(r+a)E|z|^2 .
$$
Apply the rank-two symmetric operator $1\otimes R+R\otimes 1$ on scalar $L^2$ to each coordinate. Its extrema on the two-dimensional span are $r\pm a$ and the constant-R case follows by Cauchy. Also
$$
 |c_v-b_v|^2-2b_v\cdot c_v
 \ge-[ (2a-h^2)_+ + \sqrt{3\omega}] Q .
$$
Indeed the operator for the left side is $(R-2)\otimes(R-2)-3(1\otimes1)$. On the same span it has trace $B_0-2r$ and determinant $-3\omega$, so its negative part has norm at most $(2r-B_0)_++\sqrt{3\omega}$. The constant case follows directly.

Expand $m-n=2(R+R')+u\cdot u'-v\cdot v'$ and discard the last squared difference, obtaining
$$
 E(m-n)^2/4\ge 2a^2+2r^2 +2 b_u\cdot c_u-2 b_v\cdot c_v.
$$
In $E m^2,E n^2$ keep the base squares $A^2,B_0^2$ and the cross terms $2|c_u+b_u|^2,2|c_v-b_v|^2$. Since $P\le A,Q\le B_0$, these estimates give
$$
 V\ge4a^2-2\omega+(A/2+r-a)P+
 [B_0/2-(2a-h^2)_+-\sqrt{3\omega}]Q ,
$$
$$
 D\le w^2+[2(a-r)-A/2]P+[2(a+r)-B_0/2]Q .
$$
Here $(A^2+B_0^2)/2-4a^2-4r^2=w^2$. The P terms can be discarded because $A/2\ge 2(a-r)$ by completing a square and $r\ge1$.

## 3. Closing the variance condition

Assume $\omega\le Q/1000$. Since $Q\le B_0=h^2+2(a-r)\le h^2+\omega$, we have $Q\le1.002 h^2$ and $\sqrt{3\omega}\le .056h$. Put
$$
 c= h^2/2-(2a-h^2)_+-.056h-.002,\quad
 l=\min(4a^2,4a^2+1.002h^2c),\quad
 d_0=8a+h^2/2 .
$$
Then
$$
 V\ge4a^2+cQ\ge l,\quad D\le w^2+(4a-h^2/2)Q,\quad
 g^2\le w^2-.998(h+2)^2Q=:j^2.
$$
For the last inequality use $AB_0=w^2+4\omega$, $A\ge(h+2)^2-\omega$, and $\omega+.004\le .002(h+2)^2$ from the bound on Q. Take $j\ge0$. Thus $D-j^2\le d_0 Q$. If $h=0$ then $g=Q=0,D\le0,V\ge4$, as required.

For $h>0$ set $e=c+1.996(h+2)/h$. Applying $8w^3(w-j)\ge4w^2(w^2-j^2)+(w^2-j^2)^2$ gives
$$
 V-4(1+j)\ge e Q+\frac{.998^2(h+2)}{2h^3}Q^2 .
$$
Here are all remaining univariate comparisons. The [exact ledger](spectra.csv) certifies them with both branches of c, and both choices of l:
$$
 e>0;\quad 2e>d_0\ (h\le .5);\qquad
 l>8,\quad le>2d_0\ (h\ge .5);
$$
$$
 l(e+1.98/h)>4d_0\ (.5\le h\le 2),\qquad le>4d_0\ (h\ge2).
$$
In the first two comparisons involving e the positive h denominator is cleared. The same applies on the larger intervals. Each polynomial is checked on rational subintervals by substituting $h=(a+bz)/(1+z)$, multiplying by the positive denominator and testing every coefficient, or $h=a+z$ on a terminal half-line. The second reader reconstructs each identity from degree plus one rational evaluations and checks full interval coverage.

For small h this yields $V-4(1+j)\ge (D-j^2)/2$. Replacing j by g preserves this since $j\le w\le1.25$. For larger h use the second branch of (1) at j. In particular when $h\le2$ the sum of 1 and the quadratic term in Q is at least $1.98 Q/h$ by a square. Replacing j by g preserves both products by $V\ge4(1+j)$ and $0\le g\le j$. This proves (1) without any lower or upper cutoff on R or exclusion of multiple roots.

## 4. An eleven-point positive index witness

Start with the ten Clifford words W. Split the mass of $U=\operatorname{diag}(1,1,-1,-1)$ equally between two shapes with eigenvalues
$$
 1+\sqrt2\pm p,\ 1+\sqrt2\mp p,\ 1-\sqrt2,\ 1-\sqrt2
$$
in that fixed basis. All other shapes keep their original probabilities. For the forty rational values $p=j/100$, $1\le j\le40$, the **pure action matrix is positive definite of size eleven**. It is therefore outside the index-ten hypothesis of 23. The theorem above applies directly by grouping the two new shapes. The iid prices are strictly higher than W.

Here are the formulas for [the data](fixture.csv). Set $r=\sqrt2,b=r-1$. For each new atom the self variance and squared mean are
$$
 s_s=8+(6+6r)p^2+p^4/4,\quad t_s=(3+p^2/2)^2 .
$$
For the two new atoms against each other they are $s_x=(2r-p^2/2)^2$, $t_x=(3-p^2/2)^2$. Against the opposite word they are $s_o=b^2p^2/2,t_o=1$. Each of the other eight words has a unitary off-diagonal involution since it anticommutes with U. Changing only the negative basis reduces that unitary to identity. The two product blocks then have traces $2\pm p$, determinants $1\pm bp$. The plus block has two positive real roots, the minus block two conjugates. Hence with $u=1+p/2,v=\sqrt{1-bp}$,
$$
 s_c=(p^2+4p(1-b))/8+(u-v)^2/4,\qquad t_c=(u+v)^2/4.
$$
The total s is $.72+(s_s+s_x+4s_o+32s_c)/200$, and t uses $1.53$ in place of $.72$ and t entries throughout. The ordinary nine-by-nine variance block is $8I$. Its Schur complement has eigenvalues $s_s-s_x$ and $s_s+s_x-(s_o^2+8s_c^2)/4$. The [directed reader](fixture.py) bounds these strictly above $p^2$ and 10 respectively. The column rank_min_bound is the common lower bound on those two pivots. The s,t,L values are lower decimal endpoints with error below $10^{-13}$, by rational square root enclosures. The computations verify the example and add no hypothesis to the theorem.

[Generator](check.py) · [Independent reader](replay.py) · [First log](check.log) · [Second log](replay.log) · [Index controls](fixture.log) · [Lean scalar steps](Packets.lean) · [Dependencies](lean.log). Run each Python script here with assertions enabled, and Lean 4.36.0 with matching Mathlib. The Pauli and measure arguments are written proofs. The unrestricted lower crossing remains open.

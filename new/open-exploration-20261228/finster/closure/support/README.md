# 57 · All singular laws lose, at every radius

[Original restricted result, 45](../../cross/split/README.md) · [Indefinite pairing](../../geometry/README.md#products-in-indefinite-signature) · [Normalization](../../support/mixed/README.md) · [Finite alternative](../../hinge/capacity/README.md) · [Coefficients](marks.csv) · [Coverage](coverage.csv) · [Rational proof](check.py) · [Sturm replay](replay.py) · [Lean](Support.lean)

## 1. A global determinant requirement

At $\kappa=7/172$ use the trace-four normalization of Report 15. In the probability μ on these shapes put
$$
 M_X=\operatorname{tr}X^2,\qquad g_X=\sqrt{\det X},\qquad
 G=\mathbb E_\mu g,\qquad \chi=\Pr_\mu(M_X<23/2).
$$
For independent X,Y write $r_i$ for the four root moduli of $XY$, $C=.215\sum r_i^2-.045(\sum r_i)^2$. Thus $L=\mathbb E C=64(S+\kappa T)/(1+4\kappa)$ on the representatives $X/4$. All finite decimals here are exact.

**Theorem.** Without any hypothesis on the radius, orientation, splitting, relative position of the sign groups, correlations inside a draw, or number of atoms, one has
$$
 \boxed{L\ge .9401+.0009\chi-.4234G^2+\|\mathbb EV-J\|^2.} \tag{1}
$$
The positive defect uses three weighted matrix powers defined below. At infinite price the exclusion of cheaper laws is immediate, and we state the moment formula for finite price. For an original admissible law with mean physical trace one, normalize by weighting positive traces by their squares and dividing the corresponding matrices by one quarter of their traces. Multiply the normalized bound by the square of the total weight, which is at least one. Omitted pairs have nonnegative cost.

In particular **all singular laws cost strictly more than W and D**, including mixtures across both contacts with arbitrary angular dependence. The earlier [45](../../cross/split/README.md) result needed $M_X\ge23/2$ almost surely and a moment of $\sqrt{M_Xg_X}$ for its extension to nonsingular laws. The estimate here forces
$$
 L\le.94\quad\Longrightarrow\quad G^2\ge(1+9\chi)/4234 .
$$
At a stationary witness with this price, every supported determinant root satisfies $g_X<437$ by $.14g_X G\le.94$. If also $G\le.09$, every $M_X<2200$ by §5. Neither conclusion bounds the number of points in a general witness. W and D have $G=1,3/2$ respectively, well outside the range settled by the determinant floor alone.

## 2. Collapsing one product pair

Write $h_j(r)$ for the complete homogeneous symmetric polynomial of degree j, and $e_j(r)$ for the elementary one. Let $s=\sum r_i$. For nonnegative A,B,D,
$$
 \mathcal R(r)=C-A s-Bh_2(r)-Dh_3(r)
 =(.17-B-Ds)s^2-As-(.43-B-2Ds)e_2-De_3 .
$$
The shape groups are $1+R\pm p,1-R\pm q$ with $R\ge1$, $0\le p\le1+R$, $0\le q\le R-1$, with zeros padded. Put $U_X=(R+1+p)(R-1+q)$. The [pairing theorem](../../geometry/README.md#products-in-indefinite-signature) gives a partition $(a,b),(c,d)$ of the moduli with **both** products at most $U_XU_Y$. Take $ab\le cd$. Then $ab\le g_Xg_Y$. Replace the first pair by $(a+b,0)$ and retain the second pair. This preserves s. Direct subtraction gives
$$
 \mathcal R(a+b,0,c,d)-\mathcal R(a,b,c,d)
 =ab[.43-B-D(2a+2b+c+d)]\le .4234g_Xg_Y \tag{2}
$$
whenever $B\ge.0066$. The ordered size of the three survivors is irrelevant. Importantly, the retained pair still satisfies the spectral cap. This removes the earlier loss proportional to the first power of the smallest root. It applies even when several roots vanish or coalesce.

## 3. A single feature for all shapes

Use the direct sum of Hermitian operators on the first three symmetric powers, with ordinary Hilbert–Schmidt inner products. Define
$$
 V_X=(a_X X,\ b_X\operatorname{Sym}^2 X,\ d_X\operatorname{Sym}^3 X),\qquad
 J=(.195I_4,\ (.01/\sqrt{.0066})I_{10},\ .18I_{20}).
$$
Write $E_X$ for a scalar allowance. Our two obligations are
$$
\begin{aligned}
 C+(E_X+E_Y)/2+.4234g_Xg_Y&\ge\langle V_X,V_Y\rangle,\\
 2\langle J,V_X\rangle-\|J\|^2-E_X&\ge.9401+.0009\,\mathbf1_{M_X<23/2}. \tag{3}
\end{aligned}
$$
For the first take $(A,B,D)=(a_Xa_Y,b_Xb_Y,d_Xd_Y)$ in (2). Triangularizing the product gives $\operatorname{tr}\operatorname{Sym}^j(XY)\le h_j(r)$, real by Hermitian factors and multiplicativity. Thus it suffices to check $\mathcal R+(E_X+E_Y)/2\ge0$ on the three survivors. The sum $s\le\sqrt{M_XM_Y}$ by Cauchy in a Schur basis.

**High marks** ($M\ge23/2$). Use exactly [45 §§2–5](../../cross/split/README.md#2-the-joint-spectral-test), namely
$$
 b=\sqrt{.0066},\quad E=.01818,\quad a=\sqrt{.03986-.33d^2},\qquad
 d^2=\min(.09/M,.01875/u-.00838/u^2),\quad u=\max(1.5,U).
$$
Set d to zero before evaluating a if $H=\operatorname{tr}\operatorname{Sym}^3X<0$. Report 45 proves the second inequality of (3) on these marks. Its three-root inequality (3) proves the needed comparison when both marks are high, since $a_Xa_Y\le .03986-.33d_Xd_Y$. That proof bounds the expression in terms of $s$, a distinguished survivor t, and the geometric mean w of the remaining two, using only $w\le\sqrt{U_XU_Y}$ and $2w\le s-t$. No step needs t to be largest, as is also seen in §4. Both old high-region verifiers are included in the replay.

**Low marks** ($8\le M<23/2$). Take $i=\lfloor20(M-8)\rfloor$ in $0,\ldots,69$. [marks.csv](marks.csv) specifies the four rational numbers $a,b,d,E$ on each whole interval $[m,m+.05]$, $m=8+i/20$. In particular $b\ge.099$. For the pair cap put $h=R-1$. We have exactly
$$
 (M-8)/2-U=(h+2-p)(h-q)+(p-q)^2\ge0 .
$$
The trace identities for degrees two and three are $8+M/2$ and $H=8+3M+2R(p^2-q^2)$. For fixed M replace $R,q$ by $v,v-1$ satisfying $4v^2+2(v-1)^2=4R^2+2q^2$. Then $1\le v\le R$ and
$$
 v(v-1)^2-Rq^2=(R-v)(2R(R+v)-(v-1)^2)\ge0 .
$$
Thus $H\ge8+3M-2(1+t)t^2$, where $8+8t+6t^2=M$ and $t\ge v-1$. This lower bound increases through the low interval by substitution ($32+24t+16t^2-2t^3$ with $0\le t<1/2$). At its left endpoint m round $\sqrt{64+24(m-8)}$ up to the next multiple of $10^{-8}$ and take $\hat t$ equal to that value minus 8, divided by 12. The second inequality of (3) follows from the following rational test on each row, using $.24618\le .02/\sqrt{.0066}$,
$$
 1.56a+.24618(8+m/2)b+.36d[8+3m-2(1+\hat t)\hat t^2]-\|J\|^2-E\ge .941 .
$$

## 4. Low-low and low-high interactions

Here $S,W$ denote upper bounds on the modulus sum s and retained geometric mean w after any scaling specified below. Write $[x]^\uparrow=(1+\lfloor10^8\sqrt{x}\rfloor)/10^8$. This is the rounded **square root** of x. Let $M_i=8+(i+1)/20$, $U_i=(M_i-8)/2$.

* For two low marks use $S=[M_i M_j]^\uparrow$, $W=[U_i U_j]^\uparrow$, the actual A,B,D and $E=(E_X+E_Y)/2$. Put $P(s)=E-As$.
* For a low X and high Y set $v=d_Y$. For $v>0$, multiply the three moduli by v and the inequality by $v^2$. Use s,t,w for these scaled variables. The high coefficient satisfies
$$
 0\le v\le.089,\qquad v^2 M_Y\le .09,\qquad v^2 U_Y\le .01875-.446v^2.
$$
  Indeed $v^2u\le .01875-.00838/u$ and $.446\cdot .01875<.00838$. Split $[0,.089]$ into 24 closed equal intervals $[l,r]$. On each take
$$
\begin{aligned}
 S&=[.09 M_i]^\uparrow,\quad W=[U_i(.01875-.446l^2)]^\uparrow,\\
 A&=a_X[.03986-.33l^2]^\uparrow,\quad B=.08125 b_X,\quad D=d_X,\quad E=(E_X+.01818)/2,\\
 P(s)&=\min_{l\le v\le r}(Ev^2-Avs).
\end{aligned}
$$
  Here $.08125>\sqrt{.0066}$. We rounded the linear and quadratic feature coefficients upwards against **nonnegative modulus polynomials**. The minimizer is $As/(2E)$ clipped to the interval. The case $v=0$ follows by continuity with positive v decreasing to zero at fixed marks. All three upper bounds used here hold for sufficiently small positive v, even when the prescribed coefficient is exactly zero.

In both cases put $\alpha=.43-B-2Ds$, positive throughout $[0,S]$ by the ledger checks, and $N=(.17-B-Ds)s^2+P(s)$. The expression to prove nonnegative is bounded below by
$$
 N-\alpha(w^2+t(s-t))-Dtw^2,\qquad 0\le w\le W,\quad t\ge0,\quad 2w\le s-t .
$$
The following three polynomials suffice on the indicated intervals intersected with $[0,S]$.
$$
\begin{array}{c|l}
 s\le3W & N-\alpha s^2/3-Ds^3/27\\
 3W\le s\le4W & N-\alpha(2Ws-3W^2)-D(s-2W)W^2\\
 4W\le s & 4\alpha(N-\alpha W^2)-(\alpha s+DW^2)^2
\end{array} \tag{4}
$$
The first uses equal-root upper bounds on $e_2,e_3$. In the second, for $t\le s-2W$, set $w=W$ and increase t to $s-2W$. This increases the payment by $(s-2W-t)[\alpha(2W-t)+DW^2]\ge0$. For $t\ge s-2W\ge s/3$ set $w=(s-t)/2$. Both elementary symmetric polynomials now decrease with t, giving the same upper bound. In the third line set $w=W$ and complete the square in t, using $4\alpha>0$.

**Certificate.** Cut (4) also at $2lE/A,2rE/A$ on mixed pairs. The resulting polynomials have degree at most four. Divide out any leading power of s, which is nonnegative also at the origin. [check.py](check.py) expands the polynomials and certifies positivity on closed intervals by rational Bernstein signs and midpoint subdivision, with endpoint checks. Degenerate cuts are covered by continuity. [replay.py](replay.py) separately constructs the complete homogeneous polynomials from survivor power sums, interpolates the resulting scalar at five integer arguments, and counts real roots on each interval by exact Sturm sequences. It also reconstructs the primary leaf counts via midpoint de Casteljau subdivision. At interpolation points the completed-square test uses $t=(\alpha s+DW^2)/(2\alpha)$ and multiplies the value by $4\alpha$ to cancel denominators. These are algebraic evaluations with no feasibility requirement at nodes outside the interval.

| Family | Boxes | Accepted Bernstein leaves |
|---|---:|---:|
| Low-low, unordered | 2,485 | 7,528 |
| Low-high | 1,680 | 8,528 |

The [coverage ledger](coverage.csv) contains all 4,165 boxes with no unproved cases. The independent root count checks all 15,785 segments before subdivision. The [older high-high proof](../../cross/split/README.md) is replayed separately in both paths.

## 5. Integration and uniform spectral consequences

For any bounded law, integrate (3). Independence gives $\mathbb E\langle V_X,V_Y\rangle=\|\mathbb E V\|^2$. Expand around J and apply the one-point bound to get (1), with **the same J for all spectral strata**. At finite price the second moment $\mathbb E M$ is finite by [19](../../support/rank/README.md#reduction-to-stationary-supports). The first three symmetric powers weighted as above have norms bounded by a constant times $1+M$ since $d^2 M\le .09$ on high marks. Also $g\le M/4$. Thus all expectations used in (1) exist. One may equally apply the estimate to bounded conditional laws and multiply by their squared masses before taking limits.

Take a normalized stationary law of price at most .94 and $G\le.09$. Write $e=\|\mathbb EV-J\|$. By (1), $e^2\le .4234G^2-.0001$. For each support point X the tensor row obeys
$$
 \operatorname{tr}\big(\operatorname{Sym}^2 X\ \mathbb E[b_Y\operatorname{Sym}^2Y]\big)
 \le .129\frac{10}{.14}\,\mathbb E_Y C(X,Y)\le8.7 .
$$
Indeed $b_Y\le.129$, $h_2(r)=2Q+8m^2\le10Q$ for mean square Q and mean modulus m, and $C\ge .14Q$. On the other hand the same row is at least
$$
 .123(8+M_X/2)-e M_X
$$
by Cauchy, $\|\operatorname{Sym}^2 X\|\le M_X$ and the quadratic block of J. Thus $e^2\le.00332954<.0578^2$ gives $M_X<2200$, including rank defects or resonant absolute eigenvalues. This is a uniform estimate in a determinant range. At larger G the tensor defect may be too large to yield such a norm bound. The independent obligation in [55](../../hinge/capacity/README.md) to handle arbitrary geometric lists remains open.

**Replay.** From this directory run the following with Python, python-flint, SymPy, Lean 4.36.0 and matching Mathlib on LEAN_PATH.

~~~sh
python3 -B check.py
python3 -B replay.py
lean -j1 Support.lean
~~~

[Primary log](check.log) · [Independent log](replay.log) · [Lean dependencies](lean.log). The optional flag --write on the first reader regenerates both ledgers. The Lean file checks the collapse, its loss, a cap identity, two univariate reductions and the numerical implications. The full tensor, pairing and measure arguments and the exact continuum certificates remain separate from the Lean controls.

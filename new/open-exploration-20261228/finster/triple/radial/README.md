# 38 · A nonlinear test across both contacts, conditional on a signed row error

[Original rooted identity](../../joint/conditional/README.md#2-a-family-of-necessary-conditions-on-one-common-law) · [Unconditional interval](../../boundary/lift/README.md) · [Earlier obstruction](../../boundary/lift/Seventh.md) · [Angular normalization and harmonics](../../support/codes/README.md) · [Integer checker](cert.cpp) · [Contact proof](check.py) · [Partition](mesh.csv) · [Arb replay](replay.py) · [Lean identities](Root.lean)

Changing the negative-neighbor test bypasses the obstruction of Reports 36b–c. One pointwise comparison through degree three works across both contacts, in every orientation, with constant coefficient on the price. The remaining issue is a signed product of conditional moments. We retain the exact triple reserves and give a necessary condition for a cheaper law. Report 36 remains stronger on its original interval.

## 1. Theorem

At $\kappa=7/172$ take an arbitrary law $\mu$ of balanced trace-one shapes $(I+\sqrt a H(X))/4$, X a unit oriented two-plane in six dimensions. Write $\nu=a\mu/\mathbb E_\mu a$, and take independent draws $(X,i),(Y,j)$ from this one law, with
$$
i=1-2/a\in[-1/25,11/50],\qquad 25/13\le a\le100/39.
$$
Put $m=X\cdot Y,\ \delta=|X\wedge Y|,\ q_i=\sqrt{(1+i)/2},\ t_i=\sqrt{(1-i)/2},\ s_i=(q_i+t_i)/\sqrt2,\ d_i=(q_i-t_i)/\sqrt2$. Then
$$
q=q_iq_j,\quad l=q-t_it_j=s_i d_j+d_i s_j,\quad b=q+t_it_j,\quad p=(m-l)_+,\quad n=(l-m)_+.
$$
Here $|m|+\delta\le1$. With $a_\pm=\max(q,|t_i t_j+m\pm\delta|)$ the price is
$$
J=(a_+^2+a_-^2)/2-q^2+.18(a_+-a_-)^2,\quad
G=(20+20ij-27(i+j))/100,\quad
\frac{64(S+\kappa T)/(1+4\kappa)-.94}{(\mathbb E_\mu a)^2}=\mathbb E(J-G).
$$

Use the functions
$$
P_i=(10+10i^2-27i)/100,\quad T_i=.2-P_i,\quad M_i=i+P_i,\quad N_i=T_i+iM_i,\qquad
F_{ij}=\frac{(-T_i m-M_i l)_+}{P_j}.
$$
The weight $U_i$ is a square specified below. A bar means average over the leaf conditional on the **whole** root. Define
$$
x=\overline{mF_{ij}},\quad y=\overline{s_j F_{ij}},\quad z=\overline{d_j F_{ij}},\quad B=\overline{U_j F_{ji}^2}.
$$
Set
$$
\mathcal D=\mathbb E\left[U_i\{(x+T_i)^2-2(y-s_i M_i)(z-d_i M_i)\}
-(\bar p-P_i)(B-U_iN_i)\right],\qquad
\Pi_{ij}=\frac{(i-j)^2+25i^2(.2-i)^2+25j^2(.2-j)^2}{10000}.
$$

**Theorem.** With $k=.477847$,
$$
\boxed{k\,\mathbb E(J-G)\ \ge\ \mathbb E\Pi_{ij}+\mathcal D+\mathcal A+\mathcal R.}
$$
Here $\mathcal A,\mathcal R\ge0$ are explicit angular and triple reserves below. The inequality is strict unless the mark is constant at 0 or .2. No stationarity, moment matching, radius independence or finite support is used.

The crossing follows whenever $\mathcal D\ge-\mathbb E\Pi_{ij}$, with equality exactly W or D up to common unitary by the [single-shell theorem](../../support/triples/README.md). At those laws $F=n$ on realized pairs, $x=-T_i,\ y=s_i M_i,\ z=d_i M_i,\ \bar p=P_i$. Every cheaper law on the larger band must have the two subtracted products in $\mathcal D$ exceeding the squared increment, premium and both reserves together. Whether these products can be controlled on putative minimizers is unresolved. Section 6 proves they cannot be controlled this way on all laws. For general mean-one traces apply this criterion to the positive-trace law after dividing operators by trace and weighting by trace squared as in [Report 36 §7](../../boundary/lift/README.md#7-rigidity-and-arbitrary-traces). Its total weight is at least one, with equality only at constant trace one. Infinite weight costs infinitely much since the determinant term of the pair price is uniformly positive on this compact band.

## 2. Exact triple accounting

Take a third independent draw $(Z,h)$. Subscripts identify points as well as marks. With $V=\overline{F_{ij}Y}$ define
$$
\mathcal R=\mathbb E U_i\left[\|V-xX\|^2+F_{ij}F_{ih} n_{jh}+
 p_{jh}(F_{ij}-F_{ih})^2/2\right].
$$
Expanding the projection and last square and rerooting the positive edge gives
$$
-\mathcal R=\mathbb E[U_i(x^2-2yz)-\bar p B].
$$
Keeping all products of increments gives $-\mathcal R=\mathbb E L_{ij}+\mathcal D$, where
$$
L_{ij}=U_i\left[-T_i^2+iM_i^2-N_i(p-P_i)
+\frac{(-T_i m-M_i l)_+^2}{P_j}\right].
$$
Indeed the last term inside brackets is $2(-T_i m-M_i l)F_{ij}-P_j F_{ij}^2$. Its quadratic term integrates with $U_i$ to $-\mathbb E P_i B$. Over nonnegative leaf weights this concave quadratic is maximized at our F. On the D diagonal F activates below $-1/3$ instead of $1/5$. This change of hinge and the retained rerooted product lie outside the comparison class of Report 36b.

## 3. The angular inequality

Write $\operatorname{sym}$ for averaging both orders. Our certificate proves
$$
 k(J-G)+\operatorname{sym} L_{ij}
 \ge \Pi_{ij}+C m+H(m^2+\delta^2/3-.2)+Z(m^3+m\delta^2-3m/7). \tag{1}
$$
Z now denotes a scalar kernel. The expectation of the three angular terms is $\mathcal A$, nonnegative by [harmonic positivity](../../support/codes/README.md#3-harmonic-lift-in-every-degree) and mark Gram factors. Integrating (1) proves the theorem. For the factors set
$$
 o_i=2.232817(i-.1),\quad C=c_i c_j(1+o_i o_j)/\sqrt{(1+o_i^2)(1+o_j^2)},\quad H=h_i h_j,\quad Z=z_i z_j.
$$
The five functions $(\sqrt U,k,c,h,z)$ use a signed square root in coordinate one. Write $u=9k/25,\ v=(23k-4)/40$, $a=-8.430188,\ b'=-3.620337,\ e=.641489,\ g=1.122345$. The endpoint values at 0 and .2 are the positive square roots of
$$
 (1,k^2,k-.1-4v/7,k,v),\quad (u,k^2,1187u/1050,317u/144,281u/144).
$$
The derivatives **of the squares** there are respectively
$$
 (a,0,-a/10-k-4e/7-11/25,-23k/40+17/100,e),
$$
$$
 (b',0,-1471u/600-2b'/25-16g/175,-9347u/3600-b'/10-3g/5,g).
$$
Take cubic Hermite interpolation of the functions with these data, then add $r^2(1-r)^2(A+(r-.5)B')/10^6$ where $r=5i$ and
$$
 A=(262695,0,-78040,17682,-71989),\quad B'=(-119363,0,23874,15322,-68558).
$$

## 4. Proof on every angle

Set $\delta=0$ temporarily and use $(m+b)p$ as a lower bound for J. Let W denote the resulting slack at $m=l$ with the positive-part squares omitted. For $m\ge l$ continue omitting them. The cubic then has leading coefficient $-Z<0$, nonnegative endpoint values and strictly positive right derivative at l. Concavity of its derivative proves nonnegativity throughout.

Below l put $r=l-m,\ t=1+l,\ c=H/3+lZ$. We show slack at least both zero and
$$
 (c-rZ)\min(r,t-r)^2. \tag{2}
$$
On $0\le r\le t/2$ replace each positive-part square divided by $P_j$ by the quadratic minorant from §2 with trial weight $(1+j-i)r$. Subtract either zero or $(c-rZ)r^2$. In each case the resulting polynomial is $W+r(a+r(b+dr))$ where $d=Z$ or $2Z$, respectively. We check its right endpoint and either $4d(a+2W/t)>b^2$ or $b+dt<0$. This works by replacing W by $2rW/t$, then testing the quadratic factor by its discriminant or its decreasing endpoint.

On $t/2\le r\le t$ both positive parts are active by $T_i t/2-(.2+i)l>0$ in either order. Write the exact scalar slack as $V(r)=V_0+r(V_1+r(V_2+Zr))$. The checker tests $V_0,V(t)\ge0$ and either $V_2+2Zt<0$ or
$$
 4Z(V_1+2V_0/h)\ge(V_2-V_0/h^2)^2,\qquad h=1-l.
$$
The first alternative works by replacing $V_0$ by $rV_0/t$. For the second, subtract $V_0(1-r/h)^2$ then use the quadratic discriminant. For (2) check all four cubic Bernstein coefficients of $V(r)-(c-rZ)(t-r)^2$ on each half of this interval.

Restore $\delta$. For $m\ge l$, dropping clipping in the mean square gives $(m+b)p+\delta^2$. Also $a_+-a_-\ge.96\delta$. The three possibilities for the smaller magnitude give differences $2\delta$, at least $\delta$ at clipping, or $2(m+t_it_j)\ge2q\ge.96$ past negative clipping. Hence $1.1k>H/3+Z$ suffices. For $m<l$, (2) already pays the angular increment $(c-rZ)\delta^2$ when $\delta\le r$, since $\delta\le1+m=t-r$. If $\delta=r+v>r$, the positive endpoint alone gives $J\ge qv+v^2/2$. The additional cost is covered by
$$
 2r(c-rZ)\le c^2/(2Z)<kq,\qquad c-rZ\le c<k/2.
$$
These tests are included in the verifier. The strict tests and the positive inward slack away from the two contacts give strict (1) for every other pair of marks. Independence forces one constant mark at equality.

## 5. Reproduction and scope

Run the following in this directory with Python, SymPy, python-flint, GCC and Lean 4.36 with matching Mathlib.

~~~sh
python3 -B check.py
python3 -B replay.py
lean -j1 Root.lean
~~~

The [first run](check.log) proves all needed contact zeros and zero diagonal derivatives symbolically. Symmetry gives both zero partials. They concern W and the upper endpoint at both contacts, $V_0,V(t)$ at 0 and the full discriminant at .2. The C++ calculation uses outward integer intervals scaled by $10485760000000000$, widened products, directed division, integer square roots and explicit range checks with undefined-behavior sanitization. A cell uses either its natural interval or a centered Taylor box with interval Hessian. At a vanishing test it may instead use positive definiteness of the interval Hessian on the hull with the contact. No empirical error allowance enters.

The 15,832 quadtree cells cover the entire square. Each path digit encodes the upper half in the first coordinate by bit one and in the second by bit two. Branch bits 0–4 record Hessian tests in order of slots 0,1,2,3,25 of the returned array. Bits 5–7 record discriminant choices for the full, adjusted early and unadjusted early cubics. The minimum column includes branch tests and possible curvature bounds in fixed-point units. It is **not** a claimed variational gap. The primary check regenerates the ledger byte for byte. Add --write only to replace it.

The [independent replay](replay.log) reads only the paths, checks cover, and repeats all signs with 100-bit Arb balls, direct Hermite functions and separate endpoint-derivative Bernstein formulas. It may further subdivide and fails on any unresolved test. [Lean](lean.log) verifies the envelope, row expansion, discriminant rearrangement and angular bend, separately from the interval proof and the integrals.

For a simple sufficient moment class define $Q=\overline{q_j F_{ij}}-q_i M_i$ and $R=\overline{t_j F_{ij}}-t_i M_i$. The subtracted product $2(y-s_iM_i)(z-d_iM_i)$ is exactly $Q^2-R^2$. Consequently for any $\lambda>0$ the crossing holds under
$$
 \mathbb E[U_i Q^2]+\frac{\lambda}{2}\operatorname{Var}(\bar p-P_i)
 +\frac1{2\lambda}\operatorname{Var}(B-U_iN_i)
 +\mathbb E(\bar p-P_i)\,\mathbb E(B-U_iN_i)
 \le \mathbb E[\Pi_{ij}+U_i(R^2+(x+T_i)^2)]+\mathcal A+\mathcal R.
$$
This follows by centering the second product and applying Young's inequality. It allows arbitrary correlation of the centered errors. The decisive missing step is a universal bound on the signed defects or a genuinely cheaper common law. Neither (1) alone nor a sign failure for this sufficient test supplies such a law.

## 6. A whole interval defeating the bare sign argument

Take **the directions of W**, equally weighted on the ten signed orthogonal axes of one star, but use a constant mark $i\in[1/5,11/50]$. This includes the open side beyond Report 36. Then $\mathcal A=0$ by centering, isotropy and antipodal symmetry. The only active F edge is the opposite direction with value $f=(T_i-iM_i)/P_i$. The only active p edge is self-contact. Therefore $\mathcal R=0$ since each nonzero weighted mean is on the root line, two active F leaves coincide, and a positive p edge joins identical leaves. Nevertheless
$$
\frac{\mathcal D}{U_i}
 =(T_i-f/10)^2-i(f/10-M_i)^2-
 ((1-i)/10-P_i)(f^2/10-N_i)\le-1/250.
$$
[Exact sign script](sign.py) and [log](sign.log) check this by substituting $i=(10+11z)/(50+50z)$ and inspecting numerator and denominator signs on $z\ge0$, with the endpoint by continuity. Also $\sqrt{U_i}>.2$ in §3. Indeed for $r=5i\in[1,1.1]$ the W Hermite contribution $(1-r)^2(1+2r+ia/2)$ and correction are nonnegative. The D contribution $r^2[(3-2r)\sqrt u+(i-.2)b'/(2\sqrt u)]$ is at least $.8(.4)-.02(5)=.22$. Since $\Pi_{ii}<10^{-7}$, **the entire right side of the boxed bound is strictly negative**. Even the two opposite directions alone have $\mathcal D/U=-1/50$ at .2, though there the second harmonic survives.

The ten-direction price excess is $(1-i)/5-2P_i\ge3/50$. These are exact admissible laws and do not undercut the target. They show why simply proving a sign on the existing row terms, even adding the three harmonic and triple reserves, cannot finish the unrestricted theorem. Additional pointwise slack or a condition on putative minimizers is necessary in this approach.

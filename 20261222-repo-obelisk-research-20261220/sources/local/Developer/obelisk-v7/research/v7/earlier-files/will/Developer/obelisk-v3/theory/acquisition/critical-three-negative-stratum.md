---
title: Exact branches of the critical three-negative-level quartic
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/critical-parameterized-coherence.md
  - theory/acquisition/critical-quartic-joint.md
  - engine/coherent_bridge/critical_three_negative_levels.py
  - engine/coherent_bridge/verify_critical_three_negative_levels.py
---

# Exact branches of the critical three-negative-level quartic

At $\eta=2\sqrt2$, the sufficient quartic on the entire three-occupied-negative-level stratum remains open. This note gives an exact reconstruction and an exact sign test for every compatible positive completion of each branch. It proves uniform sign on two additional continuous regions, one centered at a singular measurement map. The preserved input revision is `critical-parameterized-coherence-45316bd828f7`.

## Measurement map on all distinct triples

Keep both order-twenty pencils $[S_{i+j}\pm S_{i+j+1}]_{i,j=0}^9\succeq0$, port normalization $S(|P|^2)=I_2$, the gauge and $1/2\le s\le2/3$. Use the [exact physical realization](critical-quartic-certificate.md). The earlier zero-variance result implies $\rho>0$ whenever all three negative levels are occupied. At the three distinct occupied negative levels $y_1<y_2<y_3$ in $[-1,1]$, let $b_i>0$, $\sum b_i=1$, and $\gamma_i=u_i^*v_i$. The ports are normalized and orthogonal, so
$$
 \sum_i\gamma_i=0,qquad
 \chi=\sum_i|\gamma_i|^2/b_i\le1,qquad
 \sum_i y_i\gamma_i\in\mathbb R_{\le0}.
$$
All other levels have zero negative mass and zero coherence. Let $L$ be the matrix with columns $(1,0,-1)^T,(0,1,-1)^T$, write $\gamma=L g$ and $Y=gg^*$. With $F_b$ the matrix of conjugate filter columns at the occupied levels, set
$$
 K=F_b^*F_b,\quad c=F_b^*q,\quad v=K\operatorname{diag}(b)c-sc,quad s=c^*\operatorname{diag}(b)c.
$$
This $v$ is the vector of evaluations of $z=Bq-sq$. Define four Hermitian forms on the two-dimensional coherence coordinates,
$$
 \begin{aligned}
 H_0 &= L^*\operatorname{diag}(\bar c)K\operatorname{diag}(c)L,\\
 Q_1 &= L^*\operatorname{diag}(\bar v)K\operatorname{diag}(c)L,\\
 H_1&=(Q_1+Q_1^*)/2,\qquad H_2=(Q_1-Q_1^*)/(2i),\\
 H_3&=L^*\operatorname{diag}(1/b_i)L .
 \end{aligned}
$$
The measurement vector is $(t_0,\Re t_1,\Im t_1,\chi)=(\operatorname{Tr}(H_jY))_{j=0}^3$. In real coordinates $(Y_{11},Y_{22},\Re Y_{12},\Im Y_{12})$ the row for $H_j$ is
$$
 r(H_j)=((H_j)_{11},(H_j)_{22},2\Re(H_j)_{12},2\Im(H_j)_{12}).
$$
The executable scales the imaginary coordinates by $\sqrt2$ for rational arithmetic.

For each fixed triple this gives an explicit quartic in the masses whose nonzero set is exactly the invertible locus. Namely write $Q_1=\sum_i b_i Q_{1i}$ using $v=\sum_i b_i(K\mathbf e_i c_i-|c_i|^2c)$. Put $J_i=L^*\mathbf e_i\mathbf e_i^*L$. Then
$$
 b_1b_2b_3\det[r(H_j)]_{j=0}^3
 =\sum_i\Big(\prod_{k\ne i} b_k\Big)
 \det\begin{bmatrix}r(H_0)\\r(H_1)\\r(H_2)\\r(J_i)\end{bmatrix}.
$$
The two middle rows are linear in the masses. Together with the minors of the first three rows this is a pointwise rank test for any exact gap and mass data. With variable gaps the entries are rational functions of the normalized levels, with the strictly positive kernel denominators and the positive masses cleared in the zero test. The determinant is not identically zero on the full parameter domain, by the exact nonzero value at the off-center reference triple below.

There is a full singular branch at $(-1,0,1)$ for arbitrary positive masses $(b,c_0,d)$. On this triple $K_9$ agrees with the physical kernel. The form $Q_1$ is Hermitian, so the $\Im t_1$ row vanishes. The [symbolic checker](../../engine/coherent_bridge/verify_critical_three_negative_levels.py) verifies that a projected two-by-two minor is $128\sqrt2 c_0/2187$ in the unscaled coordinates. It also verifies the complete rank is three, by nonzero minors in the three cases $b=d$, $b+d=c_0$ with $b\ne d$, and $b\ne d$, $b+d\ne c_0$. Thus neither projected observations nor the budget may be dropped on this singular branch.

## Exact exceptional branches

* **Nonzero $t_0$, invertible map.** Solve for the affine matrix $Y(\chi)$ at fixed $t_0,t_1$. Retain exactly $0\le\chi\le1$, $Y\succeq0$, $\det Y=0$. There are at most two candidates pointwise. The determinant polynomial cannot vanish identically: $H_0$ is positive definite by independence of the three filter columns and nonvanishing of $c_i$. Whitening by $H_0^{1/2}$ makes the $t_0$ constraint a fixed trace. The derivative of the whitened affine matrix in $\chi$ is nonzero and traceless by invertibility, so its determinant is strictly negative. This is the leading coefficient of the whitened determinant polynomial.
* **Nonzero $t_0$, singular map.** Whiten by the same $H_0$, then write the resulting $Y$ as $t_0(I+r\cdot\sigma)/2$ in the Pauli basis. The rank and PSD constraints become the unit sphere $|r|=1$. The real and imaginary $t_1$ measurements impose their linear planes on this sphere and the budget imposes one linear inequality. Intersect the planes first, including an inconsistency test. With two independent plane normals the candidates are empty, one, or two points. With one or zero independent normals they are the intersection of a circle, point, or sphere with the budget half-space. At a specified $\chi$, also impose its plane, retaining every candidate when it is dependent. If a determinant vanishes identically on a parametrization of a singular branch, keep its feasible set with PSD and the budget. This sphere description does not rely on dividing by any such determinant.
* **Budget endpoints and zero observation.** At $\chi=0$, $\gamma=0$. If $t_0=0$ then positive definiteness of $H_0$ and $Y\succeq0$ also give $Y=0$, $t_1=0$, $\chi=0$. This case is covered by the established small-cross-block certificate. At $\chi=1$ there is no residual positive mass, so no completion variable remains in the sign test.
* **Mass or support degeneracy.** Delete zero negative masses before forming $H_3$. Combine coincident negative levels into a single effect, retaining distinct axes at that level as needed. The support then has at most two occupied negative levels and the established [two-level certificate](critical-two-negative-levels.md) applies on the overlap domain. Positive-only levels never enter $H_3$ and are allowed throughout.

A retained rank-at-most-one $Y$ gives $g$ up to phase. The nonpositive-real first moment fixes that phase when the moment is nonzero. If it is zero the phase remains free and must be checked, since actual $D$ can depend on it. All cases keep the same realized level effects and hence both moment pencils. The checker evaluates an exact rational fiber map, and the [query generator](../../engine/coherent_bridge/critical_three_negative_levels.py) prints the affine lift and rank equation when rational projected entries are supplied. It retains all free variables when the map is singular.

## Exact elimination of every positive completion

For each candidate coherence vector $\gamma$, let $a_i^{\min}=|\gamma_i|^2/b_i$ and $r_0=1-\chi$. Positivity of each level effect makes $r_0$ exactly the residual positive mass. Conversely it may be allocated on arbitrary perpendicular axes, including at the three occupied negative levels. Keep $B,C,l=Cq,m=Bq,n=C^*l-Bm$. Write $A_{\min}$ for the positive filter Gram block at the minimum masses and $p_0=A_{\min}l-Cm$. For a residual measure $r_0\nu$ its only contribution to $p$ is $r_0\int T_y l\,d\nu(y)$, where $T_y=f(y)f(y)^*$. Its contribution to $D$ is $r_0\int d_u(y)\,d\nu(y)$, with $d_u=(W_{11}+W_{22})/2-\Re W_{12}$. Since the exact quartic is convex in the positive marginal, its maximum over every such completion is attained on one extra axis at some $y_*\in[-1,1]$. Explicitly its value there is
$$
 \begin{aligned}
 \mathcal P(y_*)&=\mathcal P_{\min}
  +2r_0\Re[(p_0+l/6)^*T_{y_*}l]+r_0^2\|T_{y_*}l\|^2+\kappa r_0 d_u(y_*),\\
 \mathcal P_{\min}&=\|p_0\|^2-\|n\|^2+\Re(l^*p_0-m^*n)/3+\kappa D_{\min},
 \qquad \kappa=11/2700 .
 \end{aligned}
$$
This is the [exact completion argument](critical-quartic-joint.md) specialized to each reconstructed branch. It includes $r_0=0$ and a completion level coincident with an occupied level. It keeps the common positive completion that would enter $E$ through the exact identity $-\mathcal P=\mathcal L_2+2\|R_\perp\|^2$.

Multiply $-\mathcal P(y_*)$ by $|P(y_*)|^4$, the strictly positive denominator from the nine filters. The resulting polynomial $H(y_*)$ has degree at most 36. A branch is certified for **all completions** exactly when $H\ge0$ on $[-1,1]$. Equivalently it admits two real positive semidefinite coefficient matrices of orders 19 and 18:
$$
 H(y)=m_{18}(y)^T Q m_{18}(y)+(1-y^2)m_{17}(y)^T R m_{17}(y),
 \qquad Q,R\succeq0 ,
$$
where $m_k=(1,y,\ldots,y^k)^T$. To see necessity substitute $y=(t-1)/(t+1)$ and multiply by $(1+t)^{36}$, then put $t=u^2$. The result is nonnegative on the real line, hence a sum of squares of polynomials of degree at most 36 in $u$ by real factorization. Averaging the squares for $u$ and $-u$ splits them into squares of even parts and squares of odd parts. Rewriting in $t$ gives squares of polynomials of degree at most 18 and $t$ times squares of polynomials of degree at most 17. Undoing the substitution gives the displayed identity, including the endpoint by continuity. Sufficiency is immediate. This is an exact per-branch completion criterion, including branches with algebraic coherences.

The query generator emits a pure real polynomial feasibility problem for $\mathcal P(y_*)>0$, leaving the three distinct levels and masses variable or fixing a rational fiber. It parametrizes $\gamma$ directly, so the zero determinant and all gauge branches are included without a rank relaxation. It encodes the four physical axes (three negative, one positive-only), their PSD effects, the exact rational kernel and actual $D$. Both moment pencils then hold by construction. An exact substitution agreed with the independent completion polynomial at nine points, including zero gauge mean and zero spare mass. To reproduce the query, run `python engine/coherent_bridge/critical_three_negative_levels.py --export three-negative.smt2` with z3-solver installed. With Z3 5.4.1 its SHA-256 is `e5f4b81f36bbca75af0afa14ee3515e57635d48c4652ea990b882f3bd83a1390`. The global query timed out in a twelve-second Z3 run. A separate numerical search over real positions and complex ports produced no candidate with positive quartic. These attempts supply no universal sign conclusion.

## Certified continuous coverage

Take nominal negative masses $(1369,4489,4225)/10083$ and nominal coherences $\tau(96,395,-491)/1000$ for $0\le\tau\le1$. Consider the two nominal triples $(-1,-53/100,1)$ and $(-1,0,1)$. At the nominal data,
$$
 -\mathcal P\ge1/200\quad\text{and}\quad -\mathcal P\ge1/100,
$$
respectively, for every positive completion. The [exact rational checker](../../engine/coherent_bridge/verify_critical_three_negative_levels.py) interpolates the degree-at-most-six dependence in $\tau$ at seven rational points, changes to degree-six Bernstein coefficients, subtracts the claimed margin times $|P|^4$, and checks each coefficient in the four equal completion intervals by strict Bernstein positivity. It verifies all 28 coefficient polynomials for each nominal triple.

For either triple allow maximum location error $e=10^{-5}$, negative mass $\ell^1$ deviation at most $e$, and complex coherence $\ell^1$ deviation at most $e$ from the reference ray for some common $\tau$. Restrict to the original admissibility and overlap conditions. The minimum positive masses change in $\ell^1$ norm by at most $16e+8e=24e$, using $b_i^*>1/8$, $|\gamma_i|,|\gamma_i^*|\le1$, and $a_i^{\min}\le1$. Compare the actual one-site completion with the same normalized location at the nominal data, with the nominal residual mass. The difference in residual masses is at most $24e$. Since $T_y$ is $4$-Lipschitz, the full Gram block difference has norm at most $(48+4+1+4)e=57e$. The defect difference is at most $(12+(9/10)51)e$, by the $6$-Lipschitz bound on the normalized $W$ and $\|W\|\le9/10$. This uses level effects with both ports compared in their actual gauges. The quartic part $F_9$ is degree four plus degree three in the common contractive Gram block, with the lower term scaled by $1/3$. Telescoping gives Lipschitz coefficient $4+3/3=5$. Thus both nominal margins survive with explicit bounds $-\mathcal P>1/500$ and $-\mathcal P>7/1000$, respectively. This covers arbitrary complex coherences in those tubes and every compatible positive-port completion in every finite dimension.

## Remaining exact inequality

After the earlier exclusions and these two regions, the unsettled branches are all feasible affine-line determinant roots and singular sphere intersections described above, with their admissible phases. For each such candidate the missing condition is $H(y_*)\ge0$ on the full closed interval, or equivalently the stated two-matrix certificate. There is no assertion that the at-most-two regular candidates are globally fixed, or that singular fibers have only finitely many candidates. No admissible positive sufficient quartic was found.

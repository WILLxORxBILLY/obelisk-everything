---
title: Saturated phase polynomial and budget minima for three negative levels
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/critical-signed-scalar.md
  - theory/acquisition/critical-three-budget.md
  - theory/acquisition/critical-three-negative-stratum.md
  - engine/coherent_bridge/verify_critical_three_saturated.py
  - reviews/20261124-critical-midpoint-audit.md
---

# Saturated phase polynomial and budget minima for three negative levels

At the critical diameter, write $y=G/\sqrt2$ in the fixed spectral interval $[-1,1]$ and use the critical gauge. Throughout, $\kappa=11/2700$, $1/2\le s\le2/3$, and $\mathcal M=-\mathcal P=-F_9-\kappa D$. Here $F_9$ is the form with the nine-filter operator and the same unnormalized witness input $w=c(G)v$. The complete midpoint sufficient-quartic theorem and all earlier tests remain established at their source scopes. The entire surviving zero-spare branch remains open.

## Exact zero-spare phase test

At three distinct occupied negative levels $y_i$ with positive masses $b_i$, write $\overline y=\sum b_i y_i$, $V=\sum b_i(y_i-\overline y)^2$, and $k=(y_3-y_2,y_1-y_3,y_2-y_1)$. The coherence $\gamma_i=\overline u_i v_i$ obeys $\sum\gamma_i=0$, $-\sum y_i\gamma_i=g\ge0$ real, and $\chi=\sum|\gamma_i|^2/b_i=1$. In the weighted inner product with weights $1/b_i$, the particular solution $\gamma_i^{(g)}=-g b_i(y_i-\overline y)/V$ is orthogonal to the complex null direction $k$. Consequently the entire phase fiber is
$$
 \gamma=\gamma^{(g)}+\omega k,\qquad
 |\omega|^2=\frac{(V-g^2)b_1b_2b_3}{V^2},\qquad 0\le g\le\sqrt V.
$$
Here $\sum k_i^2/b_i=V/(b_1b_2b_3)$. The reconstruction is independent of the measurement determinant. It covers every regular root and every point of a singular measurement fiber without any inversion of projected entries. For $g=\sqrt V$ the fiber is a point. For $g=0$ the filtered form is constant along the circle, as $uu^*$ is phase invariant. The worst actual defect there is its diagonal part plus $|\omega|\,|\sum \sigma_0(y_i) k_i|$, since the physical gauge moment vanishes. This gives an exact test on that branch as well.

Given any seed $\gamma^{(g)}+\omega_0 k$ on the circle, let $J=i\sqrt2$, $d=1+2t^2$, and $\zeta(t)=(1-2t^2+2Jt)/d$. Write $\gamma=\gamma^{(g)}+\zeta(t)\omega_0 k$ and $K_{ij}=K^f(y_i,y_j)$ for the actual nine-filter kernel. In a basis with $v_i=\sqrt{b_i}$, the filtered $3\times3$ operator is similar by $\operatorname{diag}\sqrt b$ to
$$
 H_{ij}(t)=K_{ij}\bigl(\overline\gamma_i\gamma_j/b_i-b_j\bigr).
$$
At $\chi=1$ no part of the positive port remains outside the span of the three occupied negative axes. Axes in degenerate eigenspaces orthogonal to these three axes carry no port mass and give zero contribution. Thus one may use $H$ even with arbitrary finite ambient multiplicity.

Set $H_N=dH$, $v_N=H_N c$, and $D_N=dD$ with the actual signed defect and $c_i=c(y_i)$. Because $|\zeta|^2=1$, all entries of $H_N$ and $D_N$ are polynomials of degree at most two. The exact saturated margin is
$$
 C(1)=\frac{S_6(t)}{d^3},\qquad
 S_6(t)= - v_N^*\operatorname{diag}(b)H_N v_N
          -\frac d3 v_N^*\operatorname{diag}(b)v_N
          -\kappa d^2 D_N .
$$
The similarity uses positive $b_i$ and $d^3>0$ for real $t$. The omitted phase $\zeta=-1$ is the ratio of the degree-six coefficients of $S_6$ and $d^3$, allowing a zero degree-six coefficient of $S_6$. Equivalently, the phase minimum is attained at this omitted point or at a real zero of $dS_6'-3d'S_6$, a polynomial of degree at most six. If it vanishes identically, the ratio is constant. This test retains both phase signs. There is no use of the off-node inequality $F_9\le F$. The formula computes the exact full residual and complementary energy through the filtered cubic, with no dropped terms.

## A continuous off-midpoint region for every phase and completion

Let $\lambda=\widehat g/\sqrt V$ on a unit coherence direction, where $\widehat g=-\sum y_i\widehat\gamma_i$. On the closed box of coordinate radii $1/20000$ about
$$
 (y_1,y_2,y_3,b_1,b_2,\lambda)
       =(-856,-13,952,426,263,972)/1000,
 \qquad b_3=1-b_1-b_2,
$$
the checker gives $\mathcal M>7/1000$ at $\chi=1$ for the **entire** complex phase circle. The mass and variance are strictly positive on this box. The overlap, $V>107/1000$, and $\mu_2<23/50$ are checked on the same box. So are the signed-scalar bound $<-9/1000$ at saturation and the failure of the actual-defect forced-$q$ bound at one sampled phase at every box point. The sampled phases only show failure of that auxiliary estimate.

The uniform certificate writes $v=\sqrt b$, $a=(y-\overline y)\odot v$, and writes the positive port as
$$
 u=A+\zeta B,\qquad
 A=-\lambda a/\sqrt V,\quad B=\sqrt{1-\lambda^2}\,(v\mathbin{\times}a)/\sqrt V .
$$
The actual operator has Fourier coefficients
$Q_0=K^f\circ(AA^*+BB^*-vv^*)$, $Q_1=K^f\circ BA^*$, and $Q_{-1}=Q_1^*$.
Use convolution to compute the coefficients $m_j$ of $-w^*(X_9^3+X_9^2/3)w-\kappa D$. The defect has only frequencies $-1,0,1$ including its coherence-dependent cross contribution. The 128-bit outward-rounded calculation proves $m_0-2\sum_{j=1}^3|m_j|>7/1000$ on the whole box. Both denominators in the kernel factors and in $c$ use the fixed normalized interval, without shifting or stretching the levels.

There is also a uniform budget transfer from saturation. Fix a normalized direction $\widehat u$ on the three occupied axes and use $\chi=z^2$, $r=1-\chi$. For each $Y\in[-1,1]$ use the actual block operator
$$
 X_9=\begin{pmatrix} A_\chi&\sqrt{\chi r}\,d_Y\\
       \sqrt{\chi r}\,d_Y^*&r k_Y\end{pmatrix},
 \quad A_\chi=\chi U-B_-,\quad
 U=K^f\circ\widehat u\widehat u^*,\quad B_-=K^f\circ vv^*,
 \quad (d_Y)_i=K^f(y_i,Y)\widehat u_i,\quad k_Y=K^f(Y,Y).
$$
Here $\|U\|,\|B_-\|,\|A_\chi\|,\|d_Y\|\le1$ and $0\le k_Y\le1$ since the filter Gram is PSD and its diagonal is bounded by one. In particular $A_\chi$ is the difference of two positive contractions. The input is $w=(w_c,0)$. The exact common-amplitude expression is
$$
 F_9(\chi,Y)=w_c^*(A_\chi^3+A_\chi^2/3)w_c
    +2\chi r\operatorname{Re}(w_c^* A_\chi d_Y d_Y^* w_c)
    +\chi r(1/3+r k_Y)|d_Y^*w_c|^2 .
$$
The difference from $F_9(1)$ in the first term is bounded by $(11/3)sr$ using $A_\chi-A_1=-rU$ and telescoping matrix powers. The remaining terms cost at most $s\chi r(7/3+r)\le(7/3)sr$. The actual signed defect is $D_v+\chi D_u+r d_u(Y)+z d_1$ with $D_v=4s/3-4/9$ and $0\le D_u,d_u(Y)\le4/9$. Positivity of the original defect matrix gives $|d_1|\le 2\sqrt{D_vD_u}\le8/9$. As $1-z=r/(1+z)$,
$$
 |\mathcal M(\chi,Y)-C(1)|\le (6s+4\kappa/3)r
                 \le (4+11/2025)r.
$$
This estimate is valid also when $Y$ coincides with an occupied level, since the spare axis there is orthogonal to the negative axis inside the eigenspace. Thus the box above has $\mathcal M>1/400$ for $r\le1/1000$, every $Y$ and both phase signs. The accepted convexity in the positive marginal with fixed coherence extends this to every finite compatible completion, including multiplicities. The actual $D$ and full filtered energy enter the transferred identity.

## Partition of a fixed normalized budget ray

For fixed levels, masses, normalized coherence direction, and $Y$, the exact signed ray polynomial is
$$
 Q(z)=\mathcal M(z,Y)
  =-f_3z^6-f_2z^4-(f_1+\kappa d_2)z^2-\kappa d_1z-f_0-\kappa d_0 .
$$
The $f_j$ are the exact coefficients of $F_9$ in $\chi=z^2$ in the [budget checker](../../engine/coherent_bridge/verify_critical_three_budget.py), with $f_3=\|p_3\|^2\ge0$. The defect coefficients use the same completion:
$$
 d_0=4s/3-L(Y),\quad
 d_1=-8\widehat g/9+\operatorname{Re}\sum_i\sigma_0(y_i)\widehat\gamma_i,\quad
 d_2=L(Y)-\sum_i L(y_i)|\widehat\gamma_i|^2/b_i .
$$
These coefficients retain the signed endpoint cancellation. The completion formula remains degree at most 36 in $Y$ after its own positive denominators are cleared. The sextic in $z$ holds with $Y$ fixed.

First discard rays lacking the required $V,s,\mu_2$. Otherwise start with $z\in(\sqrt{267/500},1]$. Cut at $\sqrt{1-10^{-22}}/\widehat g$ and, if $\mu_2\ge23/50$, at $3/(4\widehat g)$, retaining the portions **below** these thresholds. At $\widehat g=0$ both threshold cuts are absent. For the signed scalar test split wherever
$A(z)=\mu_2-2s/3+2/9+(\mu_2-s)z^2$ vanishes, then use the real roots of
$$
 2[A(z)]_+^2-\frac4{27}(2/3-s)
 -\kappa\left(4s/3+z\bigl(-8\widehat g/9+(9/10)\sqrt{a_d}\bigr)\right).
$$
Retain its negative pieces. On each piece the equation for the cut is polynomial of degree at most four. Further explicitly applicable pointwise tests can remove their certified sets from the same ray, with boundary values tested by continuity or by their defining test. The condition for the new box is independent of $z$ along the ray and, when it applies, removes $z\ge\sqrt{999/1000}$. The existential small-deficit theorem supplies no numerical cut.

Use every endpoint of the closure of each surviving interval and all roots of
$$
 P'(z)=-Q'(z)=6f_3 z^5+4f_2 z^3+2(f_1+\kappa d_2)z+\kappa d_1 .
$$
A singleton is tested directly. An identically zero derivative means the value is constant on the whole ray. There is at most one **strict interior minimum with positive budget coordinate** on the entire ray. Indeed $P''(z)$ is the quadratic $30 f_3 x^2+12 f_2 x+2(f_1+\kappa d_2)$ in $x=z^2$, which is convex including the linear case. Its strictly negative set is a single interval or empty. A strict interior minimum of $Q$ requires a downward zero crossing of $P'$, and there can be only one on that interval. A crossing with $P''=0$ at the crossing is still inside the closure of the strictly negative interval, or $P'$ is locally constant and there is no strict minimum. The endpoint and all-roots test works without filtering stationary types. Boundary values in a closure are necessary by continuity whenever that boundary is approached from within the surviving interval. The earlier interior-loss example remains a statement about its original budget range.

## Unresolved implication and replay

Outside the established certificates and the new box, the saturated requirement is the nonnegativity of $S_6/d^3$ on the full phase circle for the feasible outer parameters $y_1<y_2<y_3$ in $[-1,1]$, $b_i>0$, $\sum b_i=1$, and $0\le g\le\sqrt V$ with the overlap, variance, and signed-scalar survivor cuts. The interior requirement is $Q(z)\ge0$ at the feasible endpoints and stationary minima above, for every normalized coherence direction and every $Y\in[-1,1]$. In both requirements $D$ is the actual signed defect rather than its scalar bound. Coherence-budget zero is covered by the previous budget test, and exactly zero spare mass requires the saturated test regardless of $Y$. At a level collision the effects add at the common level; the lower-support certificates apply when the merged symbol meets their hypotheses. No identity here divides by a level gap apart from the saturated coordinate chart that assumes $V>0$ and positive masses. Zero negative masses go through the same lower-support reduction. All new finite-level statements are at $\eta=2\sqrt2$.

The checker exports conservative counterexample problems retaining the exact base symbol constraints and all four new scalar-domain cuts from the signed-scalar checkpoint, including the pointwise signed-scalar exclusion. An export can contain points already covered by other certificates. It makes no assertion about solver status. Run from the repository root with Python FLINT and SymPy, and use z3-solver for the optional exports.

```sh
python engine/coherent_bridge/verify_critical_three_saturated.py --bindings
python engine/coherent_bridge/verify_critical_three_saturated.py --export saturated
python engine/coherent_bridge/verify_critical_three_saturated.py --export interior
```

The source checkpoint is `critical-signed-scalar-9efbceb8337e`. The replay compares the imported sources byte-for-byte at that revision and prints their SHA-256 fingerprints. The midpoint dependency is `critical-midpoint-closure-cc69ff9727d3` with its [audit receipt](../../reviews/20261124-critical-midpoint-audit.md) pinned at `a2321fc9b2202ff3b21fa2a3f172cd71cd48687c`. No positive admissible sufficient quartic or physical witness is established in this pass.

The replay passed the exact Cayley identities at rational phase points, the omitted phase, both gauge endpoints, and independence of a saturated collision or off-node completion. The closed-box certificate used 128-bit Arb. The parent signed-scalar checker independently replayed the two audit cuts on 512 boxes each, the improved budget cut on 1,762 boxes, the signed moment cuts, and the exact tangent coefficients and high-gauge constants. Both generated SMT-LIB queries parsed with z3-solver 5.4.1.0, with 303 assertions for saturation and 302 for the interior. Their SHA-256 fingerprints are `92c9bd548444223e525fde0d699a3ebb623ecb618e7c4bba2ed29e95f4b9a51f` and `616b100372a43a03cd2bf7fadbe2fcdf57334015e179b92b15a4c138197daedb` respectively. The checker fingerprint is `4abbe20b35e2a9366be2daec4ca2605288e2843a5aeac1a2de3608742f87f500`.

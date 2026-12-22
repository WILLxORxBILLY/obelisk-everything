---
title: Filtered complementary energy on arbitrary three-level negative support
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/critical-three-negative-stratum.md
  - theory/acquisition/critical-midpoint-high.md
  - theory/acquisition/critical-quartic-gram-residual.md
  - engine/coherent_bridge/verify_critical_arbitrary_three_energy.py
---

# Filtered complementary energy on arbitrary three-level negative support

At $\eta=2\sqrt2$ and $1/2\le s\le2/3$, two additional regions satisfy the sufficient quartic for every admissible coherence and compatible positive completion:

* Any three-negative-level measure of normalized variance $V\le107/1000$ has $-\mathcal P>1/2500$. In particular it suffices that $y_3-y_1\le13/20$, anywhere in the fixed interval.
* The dimension-independent condition $\mu_2=q^*B^2q\ge51/100$ gives $-\mathcal P>1/500$. This includes the whole coherence fiber on an explicit tube around the known off-midpoint singular measurement point.

The arbitrary-spacing three-negative-level problem was open outside the established certificates and these regions when this note was written. *(Updated 2026-12-05.)* It is now claimed closed by [`critical-three-budget-closure.md`](critical-three-budget-closure.md) (at $\eta=2\sqrt2$, any three negative levels, $1/2\le s\le2/3$; local receipt, no independent audit yet). The unrestricted-support quartic and smaller diameters remain open. The entire midpoint theorem is an input from `critical-midpoint-closure-cc69ff9727d3` and its audit in `reviews/20261124-critical-midpoint-audit.md`.

## Domain and completion polynomial

Use the gauge from [the general lift](critical-three-negative-stratum.md) at `critical-three-negative-stratum-3139d8452ebb`. Keep $-1\le y_1<y_2<y_3\le1$, $b_i>0$, $\sum b_i=1$, and $\gamma_i=u_i^*v_i$. Their exact constraints are
$$
 \sum_i\gamma_i=0,\qquad
 -\sum_i y_i\gamma_i=g\in\mathbb R_{\ge0},\qquad
 \chi=\sum_i|\gamma_i|^2/b_i\le1,\qquad
 1/2\le s=\sum_i b_i|c_i|^2\le2/3.
$$
With $\bar y=\sum_i b_i y_i$, $V=\sum_i b_i(y_i-\bar y)^2$, introduce the real vector $d=(y_3-y_2,y_1-y_3,y_2-y_1)$. There is an exact direct parametrization
$$
 \gamma_i=-g b_i(y_i-\bar y)/V+\omega d_i,
 \qquad \chi=g^2/V+|\omega|^2\sum_i d_i^2/b_i .
$$
Indeed the two linear constraints fix the first term modulo the complex null line spanned by $d$, and the cross term in the weighted norm vanishes by $\sum d_i=\sum y_i d_i=0$. Here $V>0$ since the three occupied levels are distinct. Conversely the displayed budget and $g\ge0$ give every phase-gauged coherence, including its free phase at $g=0$. At fixed observations this parametrization ranges over the same lift $\theta\theta^*$ with $\theta=(\gamma_1,\gamma_2)^T$ in the saved measurement problem, with all feasible regular determinant roots and the full singular intersections retained. In particular this calculation divides by no measurement determinant. In the direct parametrization $g$ denotes the scalar first moment.

At each core level take $v_i=\sqrt{b_i}$, $u_i=\bar\gamma_i/\sqrt{b_i}$ and add positive-only mass $r=1-\chi$. The eigenspace split into the $v_i$ direction and its orthogonal complement realizes each originally allowed effect including finite multiplicities. For fixed core data the completion affects only $p$ and $D$ affinely in its mass distribution, and the positive squared norm $\|p\|^2$ is convex. The [one-axis maximum](critical-three-negative-stratum.md#exact-elimination-of-every-positive-completion) therefore tests every completion by placing $r$ at one $Y\in[-1,1]$, keeping an orthogonal axis if $Y=y_i$. All levels stay in the fixed interval. From the saved degree-$\le36$ completion formula,
$$
 H(Y)=-A_9(Y)^2\mathcal P(Y),\qquad
 A_9(Y)=\prod_{z\in\mathcal N}(1+2(Y-z)^2)>0,
$$
where $\mathcal N$ is the nine-node set. The sign test uses this polynomial and its original degree bound. The level effects realize both moment pencils simultaneously. At zero mass or a collision of negative levels, delete the absent effect or combine the coincident effects, then apply the [two-negative-level certificate](critical-two-negative-levels.md). At $r=0$ the completion drops out.

## Exact core, spare and tail identities

Put $J=i\sqrt2$, $K_{ij}=1/(1+J(y_i-y_j))$, $\tau_i=\prod_{z\in\mathcal N}J(y_i-z)/(1+J(y_i-z))$, and $K^f_{ij}=(1-\tau_i\bar\tau_j)K_{ij}$. Use indices $1,2,3,Y$ when the fourth axis is included, and $K_3,K_3^f$ for core submatrices. Let $c_i=f(y_i)^*q$ be the original critical overlap, which is unchanged by projection since $q$ is in the span of the endpoint kernels. Set
$$
 \ell=K^f(\gamma c,0),\qquad m=K^f(bc,0),\qquad
 U_i=\bar\gamma_i\ell_i+b_i(2c_i/3-m_i)\quad(i=1,2,3).
$$
The filtered vector $\zeta=(X_9+2I/3)w$ has components $U_i/\sqrt{b_i}$ and $\sqrt r\,\ell_Y$. Thus the exact residual satisfies
$$
 \|R\|^2=U^*K_3^fU-\tfrac49\Re(c^*U)+\tfrac4{81},
$$
where $c$ in this expression is restricted to the core and $R=V_f^*\zeta-2q/9$ with $V_f$ the negative filtered port map. In particular $R$ is independent of $Y$.

For $\chi>0$, let $P_S$ project onto the core axes. As in the midpoint proof, $P_S-vv^*-u_cu_c^*/\chi$ is a rank-one projector onto the core complement. The spare projector is onto $(\sqrt{r/\chi}u_c,-\sqrt\chi)$. Here $\chi\ge g^2/V$ and the positive normalization $\chi$ is retained. Define
$$
 W_i=b_j\gamma_k-b_k\gamma_j\quad ((i,j,k)\text{ cyclic}),\qquad
 S_i=\bar W_i U_i,\qquad J_{s,i}=\gamma_i U_i/b_i,\qquad \beta=b_1b_2b_3.
$$
The norm-weighted cross product gives $S/\sqrt\beta$ before the projector normalization. Write $\Phi_f$ for the Schur map by $K^f$, and $P_0=uu^*+vv^*$. Then
$$
 I-\Phi_f(P_0)=\Phi_f(I-P_0)+\operatorname{diag}(|\tau|^2)
$$
since $K^f_{ii}=1-|\tau_i|^2$. Applying this identity to $\zeta$ gives the exact split
$$
 \begin{split}
 E&=E_c^f+E_s^f+E_d,\\
 E_c^f&=\|S\|_{K_3^f}^2/(\beta\chi),\qquad
 E_s^f=(r/\chi)\|(J_s,-\chi\ell_Y)\|_{K^f}^2,\\
 E_d&=\sum_i|\tau_i|^2|U_i|^2/b_i+|\tau_Y|^2 r |\ell_Y|^2 .
 \end{split}
$$
All pieces are nonnegative by the filtered kernel PSD constraint and orthonormal ports. At $\chi=0$ the core projection is instead $P_S-vv^*$, of rank two. Here $u_c=0$, $\ell=0$ and $\zeta_Y=0$. Its image under $\Phi_f$ and the same diagonal term give $E$ directly. This branch is covered by the established $C=0$ certificate. The two projectors and Schur formulas continue through completion collisions. They require only the orthogonality of the axes and PSD of the kernel.

There is also the equivalent physical-map split $I-\Phi_f(P_0)=\Phi(I-P_0)+\Phi(T_\tau P_0 T_\tau^*)$ with $T_\tau=\operatorname{diag}(\tau)$. The last term evaluated on $\zeta$ is
$$
 \|\bar\tau\odot(J_s,r\ell_Y)\|_{K}^2+
 \|\bar\tau\odot(U,0)\|_{K}^2 .
$$
Thus off-node negative support adds an entire negative-port tail and core-to-spare terms in the positive-port tail. The cross terms have their common phases inside PSD kernel squares. The two displays for $E$ use alternative exact partitions of the same energy. The diagonal tail in the filtered partition is accompanied by the corresponding change from $K$ to $K^f$ in the other pieces.

Relative to physical-kernel pullbacks, the core amplitude changes by
$$
 U-U^{\rm ph}=\tau\odot\left[b\odot K_3(\bar\tau\odot bc)
                  -\bar\gamma\odot K_3(\bar\tau\odot\gamma c)\right]
$$
on the core. The signed mixed terms enter $R$ and both complement signals through this same amplitude. In particular the joint constraint is the difference kernel $K-K^f=T_\tau K T_\tau^*$ and the single level-effect budget, rather than independent errors in $U$, $E$ and $D$.

A spare lower bound uniform in $Y$ follows directly with the filtered kernel. Write $J_s=(\chi/3)\gamma c+J_\delta$ and $d_Y=1-|\tau_Y|^2$. Completing the square for the variable $\ell_Y$ in $E_s^f$, then using $|K^f_{Y,S}J_\delta|^2\le d_Y\|J_\delta\|_{K_3^f}^2$, gives
$$
 E_s^f\ge\frac r\chi\left[
 \|J_s\|_{K_3^f}^2-\frac{d_Y}{d_Y-2/3}\|J_\delta\|_{K_3^f}^2\right].
$$
The [saved filter tail bound](critical-witness-remainder.md) $|\tau|^2 I\preceq W/600$ and $\operatorname{Tr}W\le9/10$ yield $d_Y\ge1997/2000>2/3$. Hence $d_Y/(d_Y-2/3)<301/100$. This gives a completion-independent test by combining the lower bound with zero, the exact core residual, $E_c^f$, and the core terms of $E_d$.

For the actual defect retain $D=D_c+r d_u(Y)$, with $D_c=\sum_i\operatorname{defect}(y_i,b_i,|\gamma_i|^2/b_i,\gamma_i)$ given by the existing rational level weight. The midpoint affine simplification of $D_c$ is specific to those three nodes. The arbitrary-spacing correction $D_{\max}-D=r(4/9-d_u(Y))$ is still exact and nonnegative, since
$$
 d_u(Y)=4/9-\frac{4(Y^2-1)(2Y^2-3)}{9(4Y^4-4Y^2+9)}
$$
on the full interval. The sufficient residual identity keeps $D$, or equivalently keeps this correction alongside $D_{\max}$.

The operator transfer $X-X_9=T_\tau X T_\tau^*$ retains both signs of $T$. If $\tau v=0$ the difference is positive by the full positive Schur map, and it annihilates $w$, yielding $F_9\le F$. This includes midpoint support and any negative support on the filter nodes. Off the nodes the one-sided sign can fail. For instance set $y=(2/3,7/10,3/4)$, $b_i=1/3$, $\gamma=(3/20,0,-3/20)$, $r=173/200$, $Y=-2/3$. The construction above gives a feasible finite-dimensional symbol in the gauge and overlap. If actual diameter equal to $2\sqrt2$ is required, unused endpoint axes can be added. The exact check gives
$$
 1/40000<F_9-F<1/38000,\qquad \mathcal P<-2/5,\qquad F<0.
$$
This is an obstruction to the one-sided transfer, with the physical form and sufficient quartic evaluated separately. The two-sided transfer $|F-F_9|\le\kappa D$ remains valid on the full domain.

## Uniform variance bound and a singular tube

Let $a_i=f(y_i)c_i$, $\mu_2=\|\sum_i b_i a_i\|^2=q^*B^2q$, and $\tau_b=\sum_i b_i|c_i|^2|\tau_i|^2$. The covariance trace is
$$
 W_b=\tfrac12\sum_{i,j}b_i b_j\|a_i-a_j\|^2=s-\tau_b-\mu_2.
$$
Port orthogonality gives $Cq=\sum_i\gamma_i(a_i-\sum_j b_j a_j)$. Thus $\|Cq\|^2\le\chi W_b$ by weighted Cauchy–Schwarz, including complex phase. If $P_y$ is the orthogonal rank-one projector onto the full unit time kernel at $y$, then $a_y$ is the nine-filter projection of $P_y q$. The rank-two projector difference satisfies $\|P_y-P_z\|^2=1-|K(y,z)|^2$. Consequently
$$
 \|a_y-a_z\|^2\le \frac{2(y-z)^2}{1+2(y-z)^2}.
$$
Condition Jensen's inequality for the concave function $2d/(1+2d)$ on pairs of distinct support sites, of weight $p=1-\sum b_i^2$. Their conditional mean squared spacing is $2V/p$. This proves $W_b\le 2V/(1+4V/p)$. For three sites $p\le2/3$.

The exact real projection is $q^*R=\|Cq\|^2-\mu_2+2s/3-2/9$. Using $\chi\le1$, $\tau_b\le(3/2000)s$ and the variance estimate gives
$$
 -q^*R\ge (1/3-3/2000)s+2/9-4V/(1+6V).
$$
For $V\le107/1000$ this is positive and substitution at the lowest allowed $s=1/2$ yields
$$
 2|q^*R|^2-T\ge\frac{7735803107}{16176984000000}>1/2500,qquad
 T=\tfrac4{27}(2/3-s)+\kappa D.
$$
Here $T\le2/81+11/1500$ by the established $D\le9/5$. Since $E\ge0$ this proves the asserted uniform result. The support-width condition follows from $V\le(y_3-y_1)^2/4$.

Independently $\|Cq\|^2\le s-\mu_2$ gives $-q^*R\ge2\mu_2-5s/3+2/9$. At $\mu_2\ge51/100$ this is at least $59/450$, giving $2|q^*R|^2-T\ge53/22500>1/500$. This proof applies to any finite support. At levels $(-1,1/2,1)$ with masses $(11,11,59)/81$, the checker verifies the singular measurement determinant and $\mu_2>131/250$. Allow each level to move by at most $1/1000$ within the fixed interval and the mass triple to change by at most $1/200$ in $\ell^1$. Retain the original admissibility constraints. From the projector bound above, $\|a_y-a_z\|\le\sqrt2|y-z|$ and $\|a_y\|\le1$. Thus $|\mu_2-\mu_2^*|\le2(1/200+3/2000)$, leaving $\mu_2>51/100$ throughout. This covers all feasible complex coherences and every compatible completion on a continuous neighborhood meeting the off-midpoint singular set.

## Remaining exact inequality

For the distinct positive-mass triples above, remove the midpoint and other established certificates, $\chi=0$, and the two new regions. For each remaining coherence keep the exact budget, the gauge, and the overlap in the first section. Equivalently keep all feasible roots on regular measurement branches and all feasible phase fibers on singular ones. The remaining sign is
$$
 2\|R\|^2+E_c^f+E_s^f+E_d
 \ \ge\ \tfrac4{27}(2/3-s)+\kappa(D_c+r d_u(Y))
 \qquad (Y\in[-1,1]).
$$
It is the existing polynomial $H(Y)\ge0$ with positive denominator $A_9(Y)^2$ and the now explicit energy decomposition. The case $r=0$ retains the exact core and diagonal energy. The projection and completion-uniform spare bounds above certify subsets of this inequality. No positive admissible quartic was certified.

Run `python engine/coherent_bridge/verify_critical_arbitrary_three_energy.py` with Python FLINT and SymPy. It checks the exact physical and filtered contractions against the saved degree-36 completion builder, the filtered and physical partitions of $E$, the budget, and the constants and singular measurement point. The fixtures exercise nonzero complex phases, the zero-budget and zero-spare branches, collisions, and interval endpoints.

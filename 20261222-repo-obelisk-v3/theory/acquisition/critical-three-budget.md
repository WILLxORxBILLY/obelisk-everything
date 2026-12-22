---
title: Coherence-budget rays of the critical three-negative-level quartic
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/critical-three-feature-curve.md
  - theory/acquisition/critical-three-negative-stratum.md
  - theory/acquisition/off-center-witness.md
  - engine/coherent_bridge/verify_critical_three_budget.py
---

# Coherence-budget rays of the critical three-negative-level quartic

At $\eta=2\sqrt2$ a new validated spacing band certifies all admissible masses, complex coherences, and budgets, including zero spare mass. Take the three normalized levels within $1/1000$ coordinatewise of $(-9/20,-1/10,9/20)$. On the previous surviving scalar domain the margin is $\mathcal M>1/1000$ for every positive completion. The previous variance and moment cuts cover their respective complements. The audited midpoint theorem, the prior tubes, the two midpoint neighborhoods, and the low-budget theorem remain inputs.

The zero-spare sign for unrestricted three-level spacing was open when this note was written. *(Updated 2026-12-05.)* It is now proved in [`critical-zero-spare-closure.md`](critical-zero-spare-closure.md) (also a local receipt with no independent audit), and the full three-negative-level problem is now claimed closed by [`critical-three-budget-closure.md`](critical-three-budget-closure.md) (at $\eta=2\sqrt2$, any three negative levels, $1/2\le s\le2/3$; local receipt, no independent audit yet). The unrestricted-support quartic and smaller diameters remain open. There is also a certified admissible budget ray with strict interior loss below **both** endpoint margins, even after recomputing every dependent coefficient and the actual defect.

## The zero-spare branch

No saved sufficient-quartic result covers the entire branch $r=0$. The [off-center three-level theorem](off-center-witness.md) proves the physical inequality in its stated centered-spectrum scope. The sufficient quartic is $F_9+\kappa D$, and passage from the known two-sided transfer would, for example, require a separate $F\le-2\kappa D$ margin. The known physical sign alone supplies no such margin. The audited midpoint and the explicitly certified subsets apply to zero spare mass at their full scopes.

On the general distinct three-level branch with $\chi=1$, use positive masses $a_i=|\widehat\gamma_i|^2/b_i$, the same filtered $A,B,C_{\rm cross}$ and $D_c$ as before, $L=C_{\rm cross}q$, $m=Bq$. The zero-spare requirement has no $Y$ dependence. In the notation of the [completion curve](critical-three-feature-curve.md), the exact remaining test is
$$
 C(1)=-\|AL-C_{\rm cross}m\|^2+\|C_{\rm cross}^*L-Bm\|^2
 -\tfrac13\Re\{L^*(AL-C_{\rm cross}m)-m^*(C_{\rm cross}^*L-Bm)\}
 -\kappa D_c\ge0 .
$$
Here and below $\kappa=11/2700$. The automatically rank-one core complement still supplies its energy, and the diagonal filter tail is included. Zero negative masses and negative-level collisions use the existing lower-support result. The bound in the final proof section resolves the entire zero-spare branch on that spacing band.

## Admissible budget rays and all energies

Fix ordered distinct $y_i\in[-1,1]$, positive $b_i$ summing to one, and a complex direction $\widehat\gamma$ with
$$
 \sum_i\widehat\gamma_i=0,\qquad
 -\sum_i y_i\widehat\gamma_i=\widehat g\in\mathbb R_{\ge0},\qquad
 \sum_i |\widehat\gamma_i|^2/b_i=1 .
$$
These are the normalized directions from the full admissible coherence space. At zero gauge moment their phases remain free. Write $x=\chi$, $\lambda=\sqrt x$, $\gamma_i=\lambda\widehat\gamma_i$, $r=1-x$. The entire interval $0\le x\le1$ is feasible at fixed negative data satisfying the overlap. The core positive masses become $x|\widehat\gamma_i|^2/b_i$, the gauge moment is $g=\lambda\widehat g$, and a single extra perpendicular axis at any $Y\in[-1,1]$ realizes the spare mass. Neither $s$, $V$, nor $\mu_2$ changes with $x$. The strict survivor budget interval is $2/25<x<1$, with $x=1$ the separate boundary. Other certified sets are removed pointwise where their own hypotheses apply. The zero-budget endpoint uses the established certificate.

At varying budget the measurement lift scales by $x$, so its observations $t_0,t_1$ scale by $x$. A slice with fixed measured values must retain their equalities, rather than allow an incompatible budget. The measurement matrix depends on the fixed levels and masses, so its singular fibers are preserved in the direct parametrization. Both moment pencils hold for every reconstructed symbol. Collisions with the completion axis keep perpendicular axes and leave the same formulas valid.

Let $\widehat\ell=K^f(\widehat\gamma c,0)$ and $m=K^f(bc,0)$ be the core-generated values on all four axes. The actual filtered amplitude is
$$
 U_i(x)=b_i(2c_i/3-m_i)+x\overline{\widehat\gamma_i}\widehat\ell_i,
 \qquad \zeta=(U_i/\sqrt{b_i},\sqrt{rx}\,\widehat\ell_Y).
$$
In the prior decomposition, let $\widehat W_i=b_j\widehat\gamma_k-b_k\widehat\gamma_j$ for cyclic indices, $\beta=\prod b_i$ and $\widehat J_i(x)=\widehat\gamma_i U_i(x)/b_i$. Then for $x>0$ the exact pieces are
$$
 \begin{split}
 R(x)&=\sum_i f(y_i)U_i(x)-2q/9,\\
 E_c^f&=\|\overline{\widehat W}\odot U(x)\|_{K_c^f}^2/\beta,\\
 E_s^f&=r\|(\widehat J(x),-x\widehat\ell_Y)\|_{K^f}^2,\\
 E_d&=\sum_i |\tau_i|^2|U_i(x)|^2/b_i+rx|\tau_Y|^2|\widehat\ell_Y|^2 .
 \end{split}
$$
The cancellation of $x$ in the two projector terms uses the scaling of their actual signals together with their normalization. At $x=0$ the original complement is the rank-two core projector, with $u_c=0$. The sum is given there directly by the unscaled Gram identity. In particular one need not assign the two limiting individual projector terms to the zero-budget core.

The actual defect has exact dependence
$$
 D(x,Y)=d_0(Y)+\sqrt x\,d_1+x d_2(Y),
$$
where $d_0=\sum_i b_i d_v(y_i)+d_u(Y)$, $d_1$ is the total off-diagonal defect of $\widehat\gamma$, and $d_2=\sum_i (|\widehat\gamma_i|^2/b_i)d_u(y_i)-d_u(Y)$. These are signed coefficients in the fixed gauge. The core data also determine the same feature projections $a_Y=\lambda\widehat a_Y$ and $b_Y=\lambda(\widehat b_{0,Y}+x\widehat b_{1,Y})$, where $\widehat a_Y=\widehat\ell_Y$ and $\widehat b_{0,Y}+x\widehat b_{1,Y}=K^f_{Y,S}\widehat J(x)$. In the completed square,
$$
 t_Y\mathcal M=t_Y C(x)+rx|t_Y\widehat a_Y-\widehat b_{0,Y}-x\widehat b_{1,Y}|^2
 -rx|\widehat b_{0,Y}+x\widehat b_{1,Y}|^2-\kappa r t_Y|c_Y|^2/2,
 \qquad t_Y=x+(1-x)|\tau_Y|^2 .
$$
On the surviving domain $t_Y>2/25$, so division is legitimate with reciprocal bounded by $25/2$. The perpendicular feature budget $|\tau_E(Y)|^2-|\tau_Y|^2$, the endpoint projection, and the joint Schur condition of the parent apply unchanged to these scaled vectors. Thus the positive square and both negative costs use the actual curve and the same completing symbol. The original unmultiplied expression covers $t_Y=0$ at the discarded low-budget endpoint. At $x=1$ the expression reduces exactly to $C(1)$.

## Sextic, chord correction, and a feasible interior loss

Use the matrices $\widehat A=\sum_i (|\widehat\gamma_i|^2/b_i)f_i f_i^*$ and $\widehat C=\sum_i\widehat\gamma_i f_i f_i^*$. Set $T_Y=f(Y)f(Y)^*$, $L=\widehat Cq$, $m=Bq$. The exact channel vectors are
$$
 p=\lambda(p_1+xp_3),\quad
 p_1=T_YL-\widehat C m,\quad p_3=(\widehat A-T_Y)L,\qquad
 n=n_0+x n_2,\quad n_0=-Bm,\quad n_2=\widehat C^*L .
$$
Then $F_9=f_0+f_1x+f_2x^2+f_3x^3$ with
$$
 \begin{aligned}
 f_0&=-\|n_0\|^2-\Re(m^*n_0)/3,\\
 f_1&=\|p_1\|^2-2\Re(n_0^*n_2)+\Re(L^*p_1-m^*n_2)/3,\\
 f_2&=2\Re(p_1^*p_3)-\|n_2\|^2+\Re(L^*p_3)/3,\\
 f_3&=\|p_3\|^2 .
 \end{aligned}
$$
Thus the exact quartic is a sextic in $\lambda$, with only the linear odd term $\kappa d_1\lambda$. The margin is its negative. Multiplication by the same positive $A_9(Y)^2$ gives a polynomial of bidegree at most $(6,36)$ in $(\lambda,Y)$. For fixed $Y$, the endpoints and every real root in $[\sqrt{2/25},1]$ of
$$
 6 f_3\lambda^5+4 f_2\lambda^3+2(f_1+\kappa d_2)\lambda+\kappa d_1=0
$$
are the candidates for the minimum margin. An identically zero derivative gives a constant. The stationary-root computation is pointwise in the remaining continuous parameters.

There is a precise sufficient chord inequality. Let $x_0=2/25$ and $\theta=(x-x_0)/(1-x_0)$. Subtracting the chord from the exact margin gives
$$
 \begin{split}
 \mathcal M(x,Y)&=(1-\theta)\mathcal M(x_0,Y)+\theta\mathcal M(1,Y)
 +(x-x_0)(1-x)\,B(x,Y),\\
 B(x,Y)&=f_2+f_3(x+x_0+1)
 -\frac{\kappa d_1}{(\sqrt x+\sqrt{x_0})(1+\sqrt x)(1+\sqrt{x_0})} .
 \end{split}
$$
This follows by factoring the chord errors of $x^2,x^3,\sqrt x$. If $B\ge0$ then verified endpoint signs suffice along that ray. More generally $B$ is bounded below by
$$
 f_2+f_3(1+2x_0)
 -\frac{\kappa(d_1)_+}{2\sqrt{x_0}(1+\sqrt{x_0})^2}
 +\frac{\kappa(-d_1)_+}{2(1+\sqrt{x_0})^2},
$$
using $f_3\ge0$ and the two signs of $d_1$. Substituting this lower bound leaves an explicit quadratic on $[x_0,1]$ whose minimum can be checked with its actual endpoint margins. This is a conditional bridge. A uniform interpolation by the endpoint minimum fails.

For an exact realization of that failure take levels $(-323/1000,-295/1000,97/100)$, masses $(8052,1142,806)/10000$ and $Y=49/50$. With $d=(y_3-y_2,y_1-y_3,y_2-y_1)$ and $J=i\sqrt2$, use the seed
$$
 \gamma^0=(-5794,9497,-3703)/100000 - J(329/2000)d ,
 \qquad \widehat\gamma=\gamma^0/\sqrt{\sum_i|\gamma_i^0|^2/b_i}.
$$
This is a common ray with strict overlap and both surviving scalar cuts. The checker evaluates the two physical forms separately, using exact rational ray coefficients and enclosing the real square roots at $x_0,49/100,1$. At $x=49/100$ it certifies
$$
 509/2000<\mathcal M<1273/5000,qquad F<-32/125,qquad
 \mathcal M+1/20000<\min\{\mathcal M(x_0,Y),\mathcal M(1,Y)\}.
$$
The derivative signs at the two endpoints also force an interior critical point. The spare mass at each comparison is $1-x$ and the weighted core ports and $D$ are recomputed. This obstruction is to the endpoint minimum and chord interpolation. Both witness forms are strictly negative at the stated interior point.

## A full-budget spacing band

Use the previous covariance inequality $\|C_{\rm cross}q\|^2\le x\lambda_{\max}(\Sigma)$, where $a_i=f_i c_i$,
$$
 \Sigma=\sum_i b_i a_i a_i^*-\Big(\sum_i b_i a_i\Big)\Big(\sum_i b_i a_i\Big)^* .
$$
For three masses write its support in the two differences $a_1-a_3,a_2-a_3$. In these columns the coefficient matrix has entries $b_i\delta_{ij}-b_i b_j$ for $i,j=1,2$, with determinant $b_1b_2b_3$. If $L_d$ is the Gram of the two differences, the nonzero eigenvalues of $\Sigma$, including a zero if needed, have sum $\operatorname{Tr}\Sigma$ and product $b_1b_2b_3\det L_d$. This follows by taking trace and determinant of the corresponding two-by-two Gram product. The larger root therefore gives an exact max-eigenvalue cap for $t_0$ uniformly in the whole coherence fiber, without selecting any phase or budget.

Use $-q^*R\ge\mu_2-\lambda_{\max}(\Sigma)-2s/3+2/9$ and the parent joint defect bound $D\le4/9+D_v+(4/3)\sqrt{xD_v}$, with $D_v=4s/3-4/9$. Setting $x\le1$ in this upper bound gives a safe target for all budgets. The checker encloses all three levels within $1/1000$ of $(-9/20,-1/10,9/20)$, and bisects the first two negative masses in $[0,1]^2$, with the third fixed by normalization. Every nonexcluded leaf proves a positive lower bound on $-q^*R$ and $2|q^*R|^2-T>1/1000$, where $T=4(2/3-s)/27+\kappa D$. Thus the preceding uniform certificate includes $x=1$, $x=0$, and every interior stationary root, for this whole band. The Arb replay at 96 bits used 631 excluded leaves, 17,061 accepted leaves and 17,691 splits. All completion levels are allowed, including collision and interval boundaries.

## Remaining tests and reproduction

On distinct triples outside the prior sets and the new band, keep the actual fixed interval and the critical overlap, $V>107/1000$ and $\mu_2<51/100$ from the same negative measure. The remaining **zero-spare** test is $C(1)\ge0$ in the first section for every feasible normalized direction. The remaining **interior** test is the exact sextic nonnegative over $2/25<x<1$ and $Y\in[-1,1]$ with all regular and singular coherence fibers retained. Its completed-square and Schur forms retain $t_Y>2/25$, the common feature curve and the exact energy. The demonstrated interior loss means even both endpoint signs alone leave a further inequality. No positive admissible quartic was certified.

Run `python engine/coherent_bridge/verify_critical_three_budget.py` with Python FLINT and SymPy. The optional `--export zero-spare` and `--export interior` switches use the saved full SMT builder and Z3 to emit the respective violation problems with both scalar cuts imposed, plus $r=0$ or $0<r<23/25$. Each tests a superset of the surviving domain by retaining the previously certified sets in the query. The queries preserve the full fixed spectral interval and actual defect.

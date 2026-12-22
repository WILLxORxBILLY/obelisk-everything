---
title: A joint completion Schur test for the critical three-level quartic
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/critical-arbitrary-three-energy.md
  - theory/acquisition/critical-three-negative-stratum.md
  - engine/coherent_bridge/verify_critical_three_joint_completion.py
---

# A joint completion Schur test for the critical three-level quartic

At $\eta=2\sqrt2$ the joint Schur test below certifies two continuous off-node tubes with $-\mathcal P>1/1000$, for all feasible coherences and all compatible positive completions. Both tubes lie inside $V>107/1000$, $q^*B^2q<51/100$ and the critical overlap interval. The full arbitrary-spacing three-negative-level problem remains open. The previous two uniform certificates and the off-node transfer obstruction are preserved at `critical-arbitrary-three-energy-095ab88bb6dc`. The audited midpoint result remains closed at `critical-midpoint-closure-cc69ff9727d3`.

## Exact cancellation in the joint margin

Retain the [three core level effects and one-axis maximum](critical-arbitrary-three-energy.md#domain-and-completion-polynomial), in the fixed interval $[-1,1]$ and the critical gauge. All notation below uses the filtered kernel $K^f_{ij}=f(y_i)^*f(y_j)$, with $K_c^f$ its three-by-three core. Use the core amplitude $U$ and completion amplitude $\ell_Y$ from the [exact filtered energy split](critical-arbitrary-three-energy.md#exact-core-spare-and-tail-identities). In particular $\zeta=(X_9+2I/3)w=(U_i/\sqrt{b_i},\sqrt r\ell_Y)$ has the actual off-node filtered amplitude. Put
$$
 J_{s,i}=\gamma_i U_i/b_i,quad
 j=\sum_i f(y_i)J_{s,i},\quad
 l=\sum_i f(y_i)\gamma_i c_i,\quad
 j_Y=f(Y)^*j,\quad \ell_Y=f(Y)^*l,
 \quad d_Y=1-|\tau_Y|^2 .
$$
All vectors use the same $b,\gamma,\chi,r$ and core kernel. The vector $j$ equals $p_0+2l/3$ in the [original one-axis formula](critical-three-negative-stratum.md#exact-elimination-of-every-positive-completion), since $J_{s,i}=a_i^{\min}\ell_i+\gamma_i(2c_i/3-m_i)$.

Summing the two filtered projectors and the diagonal tail reconstructs $I-\Phi_f(uu^*+vv^*)$. In coefficients this says
$$
 E=\sum_i |U_i|^2/b_i+r|\ell_Y|^2
       -\|(J_s,r\ell_Y)\|_{K^f}^2-\|U\|_{K_c^f}^2.
$$
Together with $2\|R\|^2=2\|U\|_{K_c^f}^2-8\Re(c^*U)/9+8/81$, one copy of the negative-channel norm cancels, along with the constant $8/81$ in the overlap target. Terms with separate projector normalizations $1/\chi$ cancel in the sum. Only the common positive-channel mixed term $-2r\Re(\bar\ell_Y j_Y)$ survives between the core and completion. The coefficient of $r|\ell_Y|^2$ is $1-rd_Y=\chi+r|\tau_Y|^2$. With $\kappa=11/2700$, define
$$
 M_c=\sum_i |U_i|^2/b_i+\|U\|_{K_c^f}^2-\|J_s\|_{K_c^f}^2
       -8\Re(c^*U)/9+4s/27-\kappa D_c .
$$
Then the exact identity is
$$
 \boxed{\quad
 \mathcal M(Y)= M_c+r\bigl[\chi|\ell_Y|^2-2\Re(\bar\ell_Y j_Y)-\kappa d_u(Y)\bigr]
          +r^2|\tau_Y|^2|\ell_Y|^2 .\quad }
$$
The core scalar is also $-\mathcal P_{\min}$ from the original formula. The identities agree by substituting $j=p_0+2l/3$ into that formula. In particular both routes use the same $D_c$ and the same, actual $r d_u(Y)$.

For clarity, the joint dependence on arbitrary changes of the amplitude at fixed ports is the quadratic form
$$
 \zeta^*(I-X_9)\zeta-\tfrac89\Re(w^*\zeta)+\tfrac4{27}s-\kappa D .
$$
This follows from $2V_fV_f^*+(I-ZZ^*)=I-X_9$ with $Z=[U_f,V_f]$. On changing the amplitude by $\delta\zeta$, the mixed part is exactly $2\Re\delta\zeta^*((I-X_9)\zeta-4w/9)$, and the quadratic remainder is nonnegative since $I-X_9\succeq0$. In particular, with $\Delta X=X-X_9$ and $\zeta_{\rm ph}=(X+2I/3)w$, the difference of the filtered and physical margins is
$$
 2\Re\delta\zeta^*((I-X_9)\zeta_{\rm ph}-4w/9)
 +\delta\zeta^*(I-X_9)\delta\zeta+\zeta_{\rm ph}^*\Delta X\zeta_{\rm ph},
 \qquad \delta\zeta=-\Delta Xw.
$$
The first and third terms are signed. The common coherence and tail kernel determine them. On the saved off-node symbol the independently contracted filtered-minus-physical margin is in $(-1/38000,-1/40000)$, while $\mathcal M>2/5$ and physical $F<0$. The exact regression makes both signed terms negative and confirms the nonnegative quadratic term. Their sum has negative sign.

## Completion Gram and a rank-two Schur test

Let $\vartheta=(1+2i\sqrt2)/3$ and $e=f(-1)-\bar\vartheta f(1)$. The endpoint kernel identity gives
$$
 d_u(Y)=\tfrac29+\tfrac12|f(Y)^* e|^2,qquad |f(Y)^* e|^2\le4/9.
$$
Indeed $f(Y)^*f(\pm1)=K(Y,\pm1)$ at filter nodes, and expansion of the squared norm gives the rational expression for $d_u$ in the previous checkpoint. Thus the exact completion quadratic is a rank-at-most-three Hermitian matrix on the **same** feature column,
$$
 A=\chi ll^*-lj^*-jl^*-(\kappa/2)ee^*,\qquad
 \mathcal M(Y)=C+r f(Y)^*A f(Y)+r^2|\tau_Y|^2|\ell_Y|^2,
 \quad C=M_c-2\kappa r/9.
$$
This identity captures the signs of the remaining mixed terms: the cross term uses both projections of a single $f(Y)$, and the defect term uses its endpoint projection. In particular those projections are not independent. For instance a sufficient Gram condition uses $\nu,\lambda\ge0$ and
$$
 C'=C-4r\nu/9+4r\lambda/9\ge0,qquad
 C'I+r(A+\nu ee^*-\lambda qq^*)\succeq0.
$$
To prove sufficiency use $\|f(Y)\|^2\le1$, $|f(Y)^*e|^2\le4/9$ and $|f(Y)^*q|^2\ge4/9$. The last bound on the critical overlap function holds throughout $[-1,1]$ by its explicit rational formula. In this condition the additional tail term is nonnegative.

The checked specialization takes $\nu=\kappa/2$, $\lambda=0$. Set
$$
 D_{\max}=D_c+4r/9,\quad L_0=M_c-4\kappa r/9,\quad
 A_2=\chi ll^*-lj^*-jl^*,\quad
 \sigma=\chi\|l\|^2-2\Re(l^*j),\quad
 \Delta_{lj}=\|l\|^2\|j\|^2-|l^*j|^2 .
$$
The difference from the exact margin is explicitly
$$
 \mathcal M(Y)=L_0+r f(Y)^*A_2 f(Y)
   +r^2|\tau_Y|^2|\ell_Y|^2+\kappa(D_{\max}-D).
$$
Here $D_{\max}-D=r(4/9-d_u(Y))$. Realize $l,j$ with the common core Gram $K_c^f$. This gives $\Delta_{lj}\ge0$ and the two possibly nonzero eigenvalues of $A_2$ have sum $\sigma$ and product $-\Delta_{lj}$. In the rank-one case include a zero eigenvalue. Thus a sufficient test for $\mathcal M(Y)\ge\varepsilon$ uniformly in $Y$ is
$$
 L=L_0-\varepsilon>0,\qquad
 L^2+r\sigma L-r^2\Delta_{lj}\ge0 .
$$
The second expression factors as $(L+r\lambda_-)(L+r\lambda_+)$ with $\lambda_+\ge0$. Since $L+r\lambda_+>0$, this proves $LI+rA_2\succeq0$. Real and imaginary parts of the core coefficients are rational functions of the levels and the common coherences. This test uses only positive clearing denominators, involves no division by $r$ or $\chi$, and includes $\Delta_{lj}=0$. Values with $L=0$ stay in the original test domain if a separate certificate has not resolved them. The uniform sign of this Schur test on the full surviving domain remains unproved.

## Validated tubes on the surviving domain

Use reference levels $(-a,-1/4,a)$ with $a=9/10$ or $49/50$, and reference masses $(9,14,9)/32$. For each tube allow all three levels and each of the first two masses to move independently by at most $10^{-4}$ from their reference values. The third mass is fixed by unit sum. Both tubes are strictly inside the spectral interval, with distinct negative levels, positive masses and strict overlap and scalar-cut inequalities. The checker proves the latter inequalities from the same intervals.

Use an orthonormal budget chart in the weighted coherence norm. With $d=(y_3-y_2,y_1-y_3,y_2-y_1)$, $S=\sum d_i^2/b_i$, and negative mean $\bar y=\sum b_i y_i$, set
$$
 \gamma_i=-\alpha b_i(y_i-\bar y)/\sqrt V+(x+i\sqrt2 k)d_i/\sqrt S,
 \qquad \chi=\alpha^2+x^2+2k^2 .
$$
All feasible phases and all budgets occur at $\alpha\ge0$, $\chi\le1$, and $g=\alpha\sqrt V$. This is the same admissible coherence fiber as in the original lift. It includes $g=0$, where the gauge leaves the complex phase free. The initial chart box is $[0,1]\times[-1,1]\times[-3/4,3/4]$. At fixed geometry and mass intervals the checker bisects only this coherence box, so every terminal box encloses the entire geometry and mass subdomain. Arb 96-bit arithmetic encloses the rational kernels, weights, and square roots. A box is discarded only when the lower bound of $\chi$ exceeds one. The interval for $r$ is intersected with $r\ge0$. It certifies each remaining box either by the exact $q$-projection lower bound with $D\le D_{\max}$ and $E\ge0$, or by the rank-two Schur test with $\varepsilon=1/1000$. Closed children exhaust each parent.

The completed replay counted the following leaves and internal splits.

| Outer level magnitude | Budget exclusions | Projection leaves | Schur leaves | Splits |
|---:|---:|---:|---:|---:|
| $9/10$ | 12,593 | 48,733 | 29,203 | 90,528 |
| $49/50$ | 38,850 | 106,240 | 380,620 | 525,709 |

On the second center, take $\gamma=(263,128,-391)/1000+i\sqrt2(7/100)d$ and $Y=1/7$. The exact checker gives
$$
 2|q^*R|^2-\tfrac4{27}(2/3-s)-\kappa D<-1/1000,
 \qquad \mathcal M(Y)>3/125,\qquad F<-3/125.
$$
Thus the scalar projection alone fails at this feasible point, while the full quartic and physical witness have strict negative signs. The exact test also covers both signs of the coherences, zero budget and zero spare mass, and completion collisions and interval endpoints. Lower-support reductions apply at vanishing masses and coincident negative levels in the original problem.

Run `python engine/coherent_bridge/verify_critical_three_joint_completion.py` with Python FLINT and SymPy. The `--exact-only` switch checks the identities and the two auxiliary obstructions without executing the covers.

## Remaining exact test

For the surviving distinct triples keep positive masses summing to one, the fixed spectral interval, the gauge and the weighted coherence budget above, and $1/2\le s\le2/3$. Require $V>107/1000$ and $q^*B^2q<51/100$ calculated from the same core. Remove the two tubes and all established certificates. At fixed observations retain every feasible regular root and the full singular fiber of the saved measurement map. The exact inequality still required for every $Y\in[-1,1]$ is
$$
 C+r f(Y)^*A f(Y)+r^2|\tau_Y|^2|f(Y)^*l|^2\ge0
$$
with the joint definitions above. Equivalently its numerator is the prior degree-$\le36$ polynomial with strictly positive denominator $A_9(Y)^2$. The projection and Schur tests certify subsets of this sign obligation. No admissible positive quartic was certified.

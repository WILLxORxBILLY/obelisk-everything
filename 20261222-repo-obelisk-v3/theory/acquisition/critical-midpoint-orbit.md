---
title: The core orbit complement certifies both midpoint phases through gauge seven tenths
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/critical-midpoint-phase.md
  - theory/acquisition/critical-midpoint-shared-budget.md
  - theory/acquisition/critical-quartic-gram-residual.md
  - engine/coherent_bridge/verify_critical_midpoint_orbit.cpp
  - engine/coherent_bridge/verify_critical_midpoint_orbit.py
---

# The core orbit complement certifies both midpoint phases through gauge seven tenths

At $\eta=2\sqrt2$, for the three occupied negative levels $(-1,0,1)$ in normalized coordinates, every admissible mass, complex coherence and compatible positive-port completion with $43/100\le g\le7/10$ satisfies $-\mathcal P>10^{-5}$. The result is dimension independent by the exact one-site completion maximum. Combined with the parent certificates, it gives the full midpoint quartic through $g=7/10$. The endpoint cutoff $g_0=\sqrt{1-1/4000000000000}$, the zero-middle-coherence branch, and the saved high-gauge neighborhood still apply.

## The common completion and its complementary energy

Let $b_i$ be the negative masses $(a,b,c)$, $a+b+c=1$, $j=c-a$, $V=1-b-j^2$ and $\beta=abc$. Set $J=i\sqrt2$, $\omega=x+Jk$, and
$$
 \gamma=(x+g/2+Jk,-2x-2Jk,x-g/2+Jk).
$$
Here $\gamma_i=\bar u_i v_i$. On the occupied axes take $v_i=\sqrt{b_i}$ and $u_i=\bar\gamma_i/\sqrt{b_i}$. Both lifted phases have the same positive core mass $\chi=\sum |\gamma_i|^2/b_i$, with spare mass $r=1-\chi$. Take the fourth axis at $Y\in[-1,1]$ with $u_Y=\sqrt r$ and $v_Y=0$. The gauge $g>0$ forces $\chi>0$. Each level effect is PSD, their sum is the identity, and the two moment pencils $[S_{i+j}\pm S_{i+j+1}]_{i,j=0}^9$ are PSD by the same spectral realization. The overlap interval is exactly $b\le3/4$ in the positive-mass midpoint stratum.

Write $\Phi$ for the full resolvent Schur map with entries $K_{ij}=1/(1+J(y_i-y_j))$, and $\Phi_9$ for the nine-filter map. Put $P_0=uu^*+vv^*$, $\zeta=(X_9+2I/3)w$, and $\kappa=11/2700$. The exact Gram complementary energy is
$$
 E=\zeta^*\Phi(I-P_0)\zeta+\zeta^*\Phi(L_{\rm tail}(G)P_0 L_{\rm tail}(G)^*)\zeta.
$$
Here $L_{\rm tail}$ is the discarded filter product. On these axes it annihilates the three core components, so the second term is exactly $r^2|\ell_Y|^2 A_{\rm tail}(Y)/A(Y)$, in the notation of the [paired-phase polynomial](critical-midpoint-phase.md). In particular the equality uses the same completion as the residual and actual $D$.

For $i$ on the core, let $(i,j',k')$ be cyclic and set
$$
 W_i=b_{j'}\gamma_{k'}-b_{k'}\gamma_{j'},\qquad
 d_i=\frac{W_i}{\sqrt{b_{j'}b_{k'}}},\qquad d_Y=0.
$$
Up to its overall sign, $d$ is the cross product of $\bar u_{\rm core}$ and $v_{\rm core}$. Thus $d\perp u,v$ and $\|d\|^2=\chi$, by $u_{\rm core}^*v_{\rm core}=0$. The key joint constraint is the rank-one projection inequality
$$
 I-P_0\succeq dd^*/\chi.
$$
The same constraint determines the signal along $d$ and forces its energy to appear after integrating the orbit. Define $c_i=f(y_i)^*q$ and, with $K_3$ the core kernel, let
$$
 \ell=K_3(\gamma_i c_i)_i,\qquad m=K_3(b_i c_i)_i,\qquad f_i^{\rm rem}=2c_i/3-m_i,
 \qquad U_i=\bar\gamma_i\ell_i+b_i f_i^{\rm rem}.
$$
The core component of $\zeta_i$ is $U_i/\sqrt{b_i}$, since $X_9 w=Xw$. If $S_i=\bar W_i U_i$ and $\Gamma=\beta\chi$, then
$$
 E_{\rm core}=\frac{S^*K_3 S}{\Gamma},\qquad
 \Gamma=\sum_i |\gamma_i|^2 b_{j'}b_{k'}>0 .
$$
Indeed $\bar d_i\zeta_i=S_i/\sqrt\beta$. There is an exact split
$$
 E=E_{\rm core}+E_{\rm spare}+r^2|\ell_Y|^2 A_{\rm tail}/A .
$$
To see this, the second unit vector in $\operatorname{ran}(I-P_0)$ is $(\sqrt{r/\chi}\,u_{\rm core},-\sqrt\chi)$. Its contribution is $E_{\rm spare}=(r/\chi)\,J_s^*K_4 J_s$ with $J_s=(\gamma_i U_i/b_i,-\chi\ell_Y)$ and $K_4$ the kernel including $Y$. This proves $E_{\rm spare}\ge0$ even when $Y$ coincides with a core level. If $r=0$ it and the tail vanish. The core expression is independent of $Y$, and its inputs still obey the common budget $r=1-\chi$.

For the saved phase pair $(a,b,c)=(9,14,9)/32$, $g=9/20$, $x=0$, $k=\pm7/50$, $r=16/5625$, $Y=1/7$, the exact checker gives $E_{\rm core}>17/1000$ and $E-E_{\rm core}<1/1000$ on the previously failing positive phase. The one-direction residual plus just $E_{\rm core}$, even after replacing $D$ by the upper bound below, exceeds $16/1000$. The large contribution is from the occupied-level constraint $d\perp u,v$, present even at zero spare mass. Positivity on the saved pair is checked independently against the completed Gram.

## Signed polynomial bound and the phase matrix

Let $h=q^*R$ be the exact real forced projection. With $w_2=x^2+2k^2$ the signed formulas are
$$
 h=\frac{6g^2+16gk+32w_2-8b^2+4b-6j^2-6}{27},\qquad
 D_{\max}=\frac89(1-g)-\frac{16w_2}{27b}-\frac{8b}{27}-\frac{32k}{27},
 \qquad D=D_{\max}+r(d_u(Y)-4/9).
$$
In particular $D\le D_{\max}$ by the saved formula for $d_u$. The term linear in $k$ is retained in each phase. Put $B=2h^2-8b/243-\kappa D_{\max}$ and $Q=S^*K_3 S$. For each sign the exact cleared numerator satisfies
$$
 \Gamma H_\pm
   = NA\left(\Gamma B+Q+
   \Gamma[2\|R-hq\|^2+E_{\rm spare}+r^2|\ell_Y|^2 A_{\rm tail}/A
                    +\kappa(D_{\max}-D)]\right),
$$
evaluating all quantities on that same sign. Thus it suffices to show $\Gamma(B-10^{-5})+Q>0$. This is polynomial after multiplying by $b>0$. In particular it couples the signed odd terms and the orbit energy at the level of each signed numerator. The equal positive phase denominators $N(Y)A(Y)$ are unchanged. The certified lower bound implies
$$
 \frac12\sum_{\pm} H_\pm
 \begin{pmatrix}1\\\pm\sqrt L\end{pmatrix}
 \begin{pmatrix}1&\pm\sqrt L\end{pmatrix}
 =
 \begin{pmatrix}H_{\rm even}&L H_{\rm odd}\\L H_{\rm odd}&L H_{\rm even}\end{pmatrix}
 \succeq 10^{-5} NA\,\operatorname{diag}(1,L).
$$
Together with the saved even inequality this settles the product test throughout the target interval. In fact $K_\phi=H_+H_->10^{-10}(NA)^2$. At $L=0$ the two signed evaluations coalesce and the same matrix bound retains the even condition.

## Validated domain cover

The full phase pair is represented by the real coordinates $(b,j,g,x,k)$ and both signs of $k$. With $a=(1-b-j)/2$, $c=(1-b+j)/2$, the exact admissible constraints are positive masses, $b\le3/4$, $g^2\le V$, and
$$
 (Vx+gbj/2)^2+2(Vk)^2\le\beta(V-g^2),
$$
with $r$ defined by equality after adding $\beta Vr$ to the left. The same mass and phase variables determine $\Gamma, Q$ and the completion. The necessary bound $w_2\le b(1-b)/4$ follows by applying the weighted Cauchy inequality to $\gamma_-+\gamma_+=-\gamma_0$ in the normalization budget. Reflection $(j,x)\mapsto(-j,-x)$ reverses and conjugates the signal $S$ and leaves $B,Q,\Gamma$ invariant, so it suffices to cover $j\ge0$ with both signs of $k$.

The C++ checker initializes a box containing $[0,3/4]\times[0,1]\times[43/100,7/10]\times[-1/4,1/4]\times[-363/2048,363/2048]$. It excludes a box only on a strict violation of a necessary constraint. It certifies each other leaf either by $B>10^{-5}$ or by $\Gamma(B-10^{-5})+Q>0$. On a box touching $b=0$, the negative term $-16 w_2/(27b)$ can be omitted from $D_{\max}$, giving a valid larger defect target for all its positive masses. The exact zero-mass strata use the established lower-support certificates. The cover does not divide by $r$, $L$, the variance budget, or a level separation. It includes both endpoints in $g$, saturation, zero spare mass, all completion collisions and $Y=\pm1$.

All range operations use binary64 with outward enlargement by one adjacent representable value, under IEEE round-to-nearest with contraction disabled. Squaring uses the range with zero as lower endpoint when needed. Splitting uses two closed children sharing the represented interior cut, so split priorities and rounding of cuts cannot leave a gap. The energy uses $Q=\|L_K^*S\|_{\operatorname{diag}(1,2/3,16/27)}^2$ with
$$
 (L_K)_{21}=(1-J)/3,\quad (L_K)_{31}=(1-2J)/9,\quad (L_K)_{32}=(2-4J)/9.
$$
The exact companion script verifies the affine formulas for $\ell,f^{\rm rem},W$ symbolically, the kernel pivots and reflection, and matches the complementary energy decomposition to the full quartic on both signs of the saved pair and on zero-spare and collision branches. The validated cover recorded 1,393,295 infeasible leaves, 52,546 projection leaves and 1,876,789 orbit leaves, with 3,322,629 internal splits. These counts exhaust the initial box.

Reproduce from the repository root.

```sh
clang++ -std=c++17 -O3 -ffp-contract=off engine/coherent_bridge/verify_critical_midpoint_orbit.cpp -o /tmp/critical-midpoint-orbit
/tmp/critical-midpoint-orbit
python engine/coherent_bridge/verify_critical_midpoint_orbit.py
```

The remaining midpoint problem is $7/10<g<g_0$ outside the saved zero-coherence and local certificates. On that domain the exact polynomial and feasibility conditions at the parent checkpoint still apply. The new cover is confined to the critical diameter and the midpoint stratum.

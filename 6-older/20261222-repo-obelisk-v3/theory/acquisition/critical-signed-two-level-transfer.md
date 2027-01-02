---
title: Signed two-level transfer at the critical diameter
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-two-negative-levels.md
  - theory/acquisition/critical-quartic-gram-residual.md
  - theory/acquisition/critical-quartic-variable-masses.md
  - engine/coherent_bridge/verify_signed_two_level_transfer.py
---

# Signed two-level transfer at the critical diameter

Fix the critical diameter and the original joint moment domain, with both moment pencils, orthonormal ports, the phase gauge and $1/2\le s\le2/3$. Let $\epsilon$ be the negative mass outside a chosen pair of levels. Then
$$
 \boxed{\mathcal P\le-\frac{43}{1350}D+\frac{81}{10}\sqrt\epsilon .}
$$
In particular the quartic is nonpositive whenever
$$
 \epsilon\le\left(\frac{10}{81}\frac{43}{1350}D\right)^2 .
$$
At fixed $D>0$ this permits more than twelve times the tail mass in the previous bound. It applies throughout the remaining deficit interval. An exact signed comparison and a computable local remainder are given below.

## Admissible comparison and its slack

Write $v=a v_0+b e$, where $a=\sqrt{1-\epsilon}$, $b=\sqrt\epsilon$, $v_0$ is the normalized projection onto the chosen levels and $e$ is the normalized tail. For $0<\epsilon<1$, use the inverse of the plane rotation $v_0\mapsto a v_0+b e$, $e\mapsto-bv_0+a e$ to obtain $u_0$ from $u$. This leaves every spectral level in place and preserves unit norms and port orthogonality. For $k_0=v_0^*u$ the raw comparison is explicitly
$$
 (u_0)_i=\begin{cases}
 u_i-(k_0/a)v_i & i\text{ on kept levels},\\
 u_i-k_0 v_i/(1+a) & i\text{ on tail levels}.
 \end{cases}
$$
Indeed $e^*u=-ak_0/b$. Regauge $u_0$ to make $u_0^*(G/h)v_0$ real nonpositive. This phase leaves its operator and witness invariant. Degenerate comparison phase when this mean is zero does not affect its defect, since the two level coherences sum to zero and have zero first moment. The two moment sequences here come from their respective orthonormal ports on the same $G$. In particular each has all its own Gram blocks coupled. The positive port in the comparison is the one obtained by rotation, including all its remaining positive mass.

Write $X_0$ for the nine-filter comparison operator, $w_0=c(G)v_0$, $s_0=\|w_0\|^2$, $D_0$ for the comparison defect, $\alpha=43/1350$ and $\gamma=\alpha+11/2700=97/2700$. Define
$$
 J=\mathcal P+\alpha D=F_9+\gamma D .
$$
The two-level physical certificate is $F_0\le-D_0/25$. The kernel-tail estimate before bounding the overlap is $|F_{9,0}-F_0|\le (11s_0/1800)D_0$. Thus
$$
 J_0\le\beta_0:=\frac{11}{1800}(s_0-2/3)_+D_0.
$$
The small extra term is needed because truncation can increase the overlap past $2/3$. In fact $s=(1-\epsilon)s_0+\epsilon\|c(G)e\|^2$, and $s_0\le27/40$, $D_0\le9/5$, so $\beta_0\le297\epsilon/40000$.

## Exact signed change and controlled remainders

Use the common Gram residual for each symbol with its own $(R,E)$, with $R=n+2m/3-2q/9$. The exact signed increment is
$$
 \Delta J=-\frac4{27}\Delta s+\gamma\Delta D
 -4\Re(R_0^*\Delta R)-2\|\Delta R\|^2-\Delta E .
$$
For instance with $Q_c=I-ZZ^*$ and $\zeta=(X_9+2I/3)w$, the last difference is exactly $2\Re[(\Delta\zeta)^*Q_{c,0}\zeta_0]+(\Delta\zeta)^*Q_{c,0}\Delta\zeta+\zeta^*(Q_c-Q_{c,0})\zeta$. This retains the complementary energy and uses the same realizations as the rotation.

An equivalent way to compute the signed change isolates the linear terms in operator and pullback increments. Put $H=X_9-X_0$, $g=w-w_0$, $\phi_0=X_0w_0$, $T_0=X_0+I/3$, $\xi=Hw_0+X_0g$, $r=Hg$ and $v_\phi=\xi+r$. Then
$$
 \begin{aligned}
 \Lambda&=2\Re(\xi^*T_0\phi_0)+\phi_0^*H\phi_0,\\
 Q_2&=2\Re(r^*T_0\phi_0)+2\Re(v_\phi^*H\phi_0)
                    +v_\phi^*(X_9+I/3)v_\phi,\\
 \Delta J&=\Lambda+Q_2+\gamma\Delta D .
 \end{aligned}
$$
This is expansion of the same exact expression and includes $E$ through the residual identity. Without contracting the last quadratic term, the computable upper remainder is
$$
 \mathcal R_{\rm signed}=\beta_0+\gamma\Delta D+\Lambda
 +2\Re(r^*T_0\phi_0)+2\Re(v_\phi^*H\phi_0)+\tfrac43\|v_\phi\|^2.
$$
Thus $\mathcal P\le-\alpha D+\min(\mathcal R_{\rm signed},(81/10)\sqrt\epsilon)$. For exact signed increments use $Q_2$ instead of its upper bound. If the comparison value is evaluated, $J_0$ can replace $\beta_0$ and its negative contribution is preserved. A purely norm-based bound on the higher terms is
$$
 |Q_2|\le \tfrac83\|\phi_0\|\|r\|
 +2\|v_\phi\|\|H\phi_0\|+\tfrac43\|v_\phi\|^2 .
$$
It is uniformly order $\epsilon$ because $\|H\|\le2\sqrt\epsilon$ and $\|g\|\le\sqrt{27/40}\sqrt{2\epsilon}$.

## Proof of the uniform constant

The raw plane rotation moves each unit vector by at most $d=\sqrt{2(1-a)}\le\sqrt{2\epsilon}$. Its real inner product with each original unit vector is at least $a$. Thus each rank-one projection changes in operator norm by at most $b=\sqrt\epsilon$. The positive subunital nine-filter map contracts Hermitian inputs, giving $\|H\|\le2b$. A telescoping bound on $X_9^3+X_9^2/3$ and the two pullback factors gives
$$
 |F_9-F_{9,0}|\le (11/3)(27/40)\,2b+(8/3)(27/40)d
 =\tfrac{99}{20}b+\tfrac95d .
$$

Before regauging, $|\Delta D|\le(18/5)d$ by $\|W\|\le9/10$ and Cauchy–Schwarz on the two port columns. The phase-sensitive part of $D$ is $\Re\sum_i\sigma(y_i)z_i$ with $y_i=x_i/h$, $z_i=u_i^*v_i$ and $\sigma=W_{11}-W_{22}+2i\Im W_{12}$. Set $J_y=9-4y^2(1-y^2)\ge8$. Directly
$$
 \Re\sigma=8y/J_y,\qquad \Im\sigma=-8h(1-y^2)/(3J_y).
$$
Since $|J_y'|\le8$, the two derivative magnitudes are at most $7/6$ and $h$, respectively. For the real derivative use $8(9+4y^2-12y^4)/J_y^2$. Hence $|\sigma'|<2$. On the comparison this cross sum is the divided difference of $\sigma$ times its raw first coherence moment $m_0$, because its two coherences sum to zero. The original first moment $m$ is real nonpositive, and $|m_0-m|\le2d$. Regauging changes $m_0$ to $-|m_0|$, moving it by at most $2|m_0-m|$. Thus the phase contribution costs at most $8d$ and $|\Delta D|\le(58/5)d$. In the one-kept-level case the comparison cross sum is already zero.

Combining yields the sharper explicit estimate
$$
 J\le\tfrac{99}{20}b+\left(\tfrac95+\tfrac{58}5\gamma\right)d+\beta_0 .
$$
Using $\sqrt2<99/70$ and $\epsilon\le\sqrt\epsilon$ bounds the coefficient of $b$ by $271909/33600<81/10$. The zero-tail case is the two-level result. For $\epsilon=1$ the stated estimate follows from $\|X_9\|\le1$, $s\le2/3$ and $D\le9/5$.

## Tested linear terms and limits of the comparison

For the four-level majorant obstruction and the midpoint attaining family, retain the endpoints and use the rotation displayed above. An [Arb interval checker](../../engine/coherent_bridge/verify_signed_two_level_transfer.py) separately encloses $\Lambda$, $Q_2$, $\gamma\Delta D$, and $J_0$ on the exact four-level symbol and on the midpoint instance with family parameter $9999/10000$. In both instances
$$
 0.082<\Lambda/\epsilon<0.085,\quad
 -0.069<Q_2/\epsilon<-0.065,quad
 -0.006<\gamma\Delta D/\epsilon<-0.005 .
$$
The complete signed change lies between $\epsilon/120$ and $\epsilon/80$, exceeding $\alpha D$ in both instances. The exact comparison credit $-J_0$ restores the strict negative quartic on both symbols. This is a limitation of using just $J_0\le0$ in the transfer.

For a continuous obstruction to a quadratic tail-mass remainder, use the midpoint attaining family with $t=(1-Q^2)/2$, $\epsilon=4t/3$ and $a=\sqrt{1-\epsilon}$. The rotated comparison has positive-only midpoint mass $(2t/3)/a^2$ and normalized coherence mean $-Q/a$. At the endpoints the mean multiplies $8/9$ in $D_0$, and the midpoint positive-only defect weight is $8/27$. Hence
$$
 D_0=\tfrac89(1-Q/a)-\tfrac4{27}\frac{2t}{3a^2}
    =\tfrac{16t}{81}+O(t^2).
$$
The comparison effects are analytic in $t$ near zero and equal the balanced endpoint measure at zero. The established exact first variation of $F$ gives $F_{9,0}=-D_0/9+O(t^2)$, since all three levels interpolate. The original $J$ is $O(t^2)$, so
$$
 \Delta J=\frac{203}{2700}\frac4{27}\,\epsilon+O(\epsilon^2).
$$
In particular the signed change cannot be bounded by $O(\epsilon^2)$ along even this family.

The general rotation can have a square-root tail-mass term. At normalized levels $(-1,0,1)$ take the comparison $v_0=(3,0,4)/5$, $u_0=(12,20,-9)/25$, and rotate along $e=(0,1,0)$ by a small positive angle $\theta$. The phase gauge holds in a neighborhood of zero and $s=(2/3)\cos^2\theta+(4/9)\sin^2\theta$. Direct interval evaluation of the derivative of $J$ at zero gives $0.062<J'(0)<0.063$. Since $\epsilon=\sin^2\theta$, no uniform $O(\epsilon)$ bound on the signed change is possible for this comparison. This concerns the transfer increment. It gives no positive quartic or physical witness.

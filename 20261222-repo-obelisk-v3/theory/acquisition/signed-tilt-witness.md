---
title: The Two Signs of the Real Tilt at the Threshold
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/off-center-witness.md
  - engine/coherent_bridge/verify_signed_tilt_witness.py
---

# The two signs of the real tilt at the threshold

At $h=\sqrt2$, write $s=\theta/h$, $y=s^2$, $p=\sin^2\psi$ and $D=(\theta^2-1)^2+8$. In level order $(-h,\theta,h)$ take
$$
 v=(\sqrt{(1-q)/2},\sqrt q,\sqrt{(1-q)/2}),\quad
 L=(1,0,-1)/\sqrt2,\quad N=(-\sqrt{q/2},\sqrt{1-q},-\sqrt{q/2}),
 \qquad u=L\cos\psi+N\sin\psi .
$$
Let $F=(Xc(G)v)^\dagger(X+I/3)Xc(G)v$. The signed factor $\rho=s\sqrt q\sin\psi\cos\psi$ survives in $F$. For instance, take $s=1/2$, $v=(1,2,1)/\sqrt6$ and $p=3/5$. The two tilts $u=(0,1,-2)/\sqrt5$ and $u=(2,-1,0)/\sqrt5$ give, respectively,
$$
 F=-\frac{13390952}{99235125},\qquad F=-\frac{695032}{9021375}.
$$
Thus the same $(q,\theta^2,p)$ gives two different values. Even if $\psi$ is restricted to be positive, reversing $\theta$ exchanges these values by endpoint exchange and complex conjugation.

**Identity.** There are polynomials $A(q,y,p), B(q,y,p)$ of multidegrees $(4,4,3)$ and $(3,2,2)$ such that
$$
 -81D^2 F=A+\rho B,\qquad C=A^2-qyp(1-p)B^2 .
$$
In squared coordinates alone, the two values of $T=81D^2 F$ are exactly the roots of $T^2+2AT+C=0$. The larger of the two values of $F$ is $-C/[81D^2(A+|\rho B|)]$ wherever $A+|\rho B|>0$. Both values vanish if that denominator vanishes.

To specify the polynomials compactly, take the [phase matrix](off-center-witness.md#hermitian-matrices-for-the-phase) $H_0$ at $k=t=1$, set $b=\sqrt{2q/(1-q)}$, $\zeta=\tan\psi\sqrt{(1-q)/2}$ and $m=(\zeta^3,\zeta^2,\zeta,1)^T$. The matrix identity in that certificate gives
$$
 -81D^2 F=\frac{(1-q)^4(1-p)^3}{64}\,m^\dagger H_0(b,s)m.
$$
Indeed the unnormalized squared port norms are $2/(1-q)$ and $2/(1-p)$. In the real expansion every monomial $b^i s^j\zeta^n$ has $i,j,n$ of the same parity. Collect the even terms into $A$ and divide the odd terms by $\rho$ to obtain $B$, including the displayed prefactor in each. These polynomial expressions extend to $p=1$. Coefficient comparison gives $A(q,y,0)=qP(q,2y)$ with exactly the [odd-port polynomial](three-level-witness.md#one-off-center-level-odd-port-at-the-threshold).

**Bernstein certificate.** The following polynomials have nonnegative Bernstein coefficients on the unit cube. The last two rows cover $q\le p$ and $p\le q$, including their common boundary. The divisions are exact.

| Polynomial in the indicated variable order | Bernstein degrees |
|---|---|
| $A(q,y,p)$ | $(8,8,7)$ |
| $C(xp,y,p)/p^2$ in $(x,y,p)$ | $(9,9,13)$ |
| $C(q,y,qx)/q^2$ in $(q,y,x)$ | $(12,8,6)$ |

Consequently $A\ge0$ and $C\ge0$, so $A\ge|\rho B|$ and both real tilts give $F\le0$. The checker constructs $A,B$ from the resolvent matrix and recomputes every coefficient in the table. [Exact checker](../../engine/coherent_bridge/verify_signed_tilt_witness.py)

For $u=L\cos\psi+e^{i\alpha}N\sin\psi$, replace $\zeta$ by $e^{i\alpha}\zeta$ in the same matrix identity. Its prefactor is unchanged and the certified positive semidefinite $H_0$ gives the sign for every phase, with $p=1$ obtained by continuity. The existing certificate covers the full diameter interval on these three levels. [Off-center theorem and certificate](off-center-witness.md)

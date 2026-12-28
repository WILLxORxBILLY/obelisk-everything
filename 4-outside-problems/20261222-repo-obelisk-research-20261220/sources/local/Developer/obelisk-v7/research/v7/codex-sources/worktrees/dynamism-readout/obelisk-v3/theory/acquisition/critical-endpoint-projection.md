---
title: Endpoint projection identities at the critical defect
status: conditional-result
layer: acquisition
sources:
  - engine/coherent_bridge/verify_critical_joint_margin.py
  - theory/acquisition/critical-equality-scale.md
---

# Endpoint projection identities at the critical defect

At $\eta=2\sqrt2$, write $c(x)=(2+i\sqrt2\,x)/(3-2x^2+2i\sqrt2\,x)$ and
$$
 G(a,x)=\overline{c(a)}c(x)/(1+i\sqrt2\,(a-x)).
$$
With $q(y)=9-4y^2+4y^4$ and
$$
 \sigma(y)=(1-y^2)\big(32y^3/9-8i\sqrt2/3\big)/q(y),
$$
the checker gives $G(1,y)-G(-1,y)=4y/9+\sigma(y)/2$ and $\|f_1-f_{-1}\|^2=8/9$. The centered remainder satisfies
$$
 2(4/27)^2-|\sigma(y)+4i\sqrt2/27|^2
 =\frac{128y^2(1-y^2)(2y^2+1)(4y^4-6y^2+5)}{81q(y)^2},
$$
so that remainder is at most $(21/100)^2$. An explicit affine combination of the reference weight, the signed weight, and $(4+2z)/q(z)$ is nonnegative on $[0,1]$ and zero at $z=1$.

Two comparison polynomials in the overlap $s\in[1/2,2/3]$ exceed $1/6000$. That positivity is not yet the physical margin $\mathcal M$. The collar comparisons in the same checker are rational bounds, not a finished exclusion.

On the stored norm-obstruction symbol the quadratic path term exceeds $(289/2700)D$, the signed excess is between $8/100$ and $81/1000$ of the tangent polynomial, and the one-direction projection score is negative while $\mathcal M$, $F_9$, and $F$ stay negative. A second explicit symbol has $\mathcal M/B\in(266/1000,267/1000)$. The collapsed input $y=(-1,1/100,1)$, masses $(373,253,374)/1000$, and $\lambda=1$ has projection score below $-1/200$ and margin above $1/100$, with the scalar lower test negative and $g=\sqrt V$. The four stored tangential charts have $\mathcal M/B$ inside $(99/100,101/100)$.

The zero-spare sign outside the earlier certified regions remains open.

---
title: Shared endpoint projection and the low-gauge margin
status: conditional-result
layer: acquisition
sources:
  - engine/coherent_bridge/verify_critical_joint_margin.py
  - engine/coherent_bridge/verify_critical_joint_phase_path.py
  - theory/acquisition/critical-equality-scale.md
  - theory/acquisition/critical-endpoint-projection.md
---

# Shared endpoint projection and the low-gauge margin

At $\eta=2\sqrt2$ and $1/2\le s\le2/3$, the signed defect and the endpoint feature $e=a(1)-a(-1)$ share the coefficient $\sigma_0$. The checker gives $\|e\|^2=8/9$ and
$$
 e^*a(y)=4y/9+\sigma_0(y)/2.
$$
The centered disk $2(4/27)^2-|\sigma_0+4i\sqrt2/27|^2$ is the nonnegative rational recorded in the endpoint-projection note, so $|K_\sigma|\le21/100$ whenever $\sum\gamma_j=0$ and $\sum|\gamma_j|\le1$.

The same support inequality, integrated and completed at $a_0=19/160$, gives
$$
 -q^*R\ge h_0(s)-2g^2/9+gK_\sigma/2,
$$
$$
 h_0(s)=2s^2-(5/3+179/200)s+2/9+737/900-8(19/160)^2.
$$
Dropping the nonnegative energy and the diagonal defect correction,
$$
 C\ge 2\bigl(h_0-2g^2/9+gK_\sigma/2\bigr)^2-4(2/3-s)/27-\kappa(4s/3-8g/9+K_\sigma).
$$
For $1/25\le g\le37/200$ the derivative in $K_\sigma$ is positive, so the worst value in the disk is $K_\sigma=-21/100$, and that expression decreases in $g$. For $0\le g\le1/25$, $h_0\le1/6$ and the linear coefficient of $K_\sigma$ is at most $\max\{\kappa,2/(150)-\kappa\}$ in modulus. Both resulting quartics in $s$ exceed $1/6000$ on $[1/2,2/3]$. Thus $\mathcal M>1/6000$ for $0\le g\le37/200$, in every finite dimension. The saturated branch with larger gauge remains open.

Deleting a negative mass $\epsilon\le H_*^2/40000000$ into a two-level comparator leaves $\mathcal M\ge H_*/8000$. Moving one level by at most $H_*/25000$ leaves $\mathcal M\ge H_*/2000$. Both constant comparisons are in the checker. Exact zero mass and exact collisions stay with the older lower-support certificates.

On one fixed three-level port family, with middle level moving through $(-7/8,7/8)$, a fixed Gram selector certifies the phase circle after subtracting $1/20000$. The cover has $27{,}581$ leaves on $(-7/8,43/50)$ and $256$ leaves on $(43/50,7/8)$. That is one path, not the unrestricted sextic.

The stored norm obstruction still has negative $F$, and the three-node projection on $y=(-1,0.586,1)$ with a tiny middle mass is negative by about $6.4\cdot10^{-10}$ while the full margin stays positive by about $5.6\cdot10^{-9}$. Sharpening only that three-node projection does not close the complement.

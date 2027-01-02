# 186A · A cheaper angular test still exposes W and D

[Definitions and rooted proof 36](../../boundary/lift/README.md) · [Mean row](../../boundary/lift/Bootstrap.md) · [Scalar bound 33](../../boundary/radial/README.md) · [Verifier](cert.py) · [Second proof](replay.py) · [Transfer](README.md)

Use the compact marked simple-unit-bivector space of 36. For $r^2,t^2\in[2,5/2]$ put
$$
 i=1-2/r^2,\quad j=1-2/t^2,\quad q=\sqrt{(1+i)(1+j)}/2,\quad l=q-1/(rt),\quad b=q+1/(rt),\quad G=.2+.2ij-.27(i+j).
$$
Write m for the dot product, d for the wedge norm, $|m|+d\le1$, $a=m-l$, $h=k d$, $k=.999$. For $0\le s\le d$ define
$$
 j_s=\begin{cases}
 0&a\le-s,\\
 q(a+s)+.68(a+s)^2&-s\le a\le s,\\
 a(2q+a)+1.72s^2&a\ge s .
 \end{cases}
$$
This uses inputs $q+(a\pm s)_+$ in the quadratic of 36 §1. Lower the price further,
$$
 J_*=\begin{cases}
 a(2q+a)+.98h^2 & a\ge h,\quad h\le.01,\\
 j_h &\text{otherwise}.
 \end{cases}
$$
**Theorem.** For iid pairs of any law $\nu$ on this space, $E(J_*-G)\ge0$, with equality exactly W or D up to one common unitary.

## Changes to the rooted proof

Use 36 §§1–6 retaining $g(x)=(x+b)(x-l)_+$, $p(x)=(x-l)_+$, $V,\Phi,E,F,R,H,Z,t,A,B,\gamma$. Here t in a coefficient denotes the row multiplier of 36, separate from the radius.

1. Minimize the new expected excess. The downward jump is on a closed set, so the cost is bounded lower semicontinuous and a minimum exists by compactness and weak convergence of product probabilities. Variation toward each atom bounds its row below by the minimum, hence the row equals the minimum almost surely.
2. Use the direct sum of $\sqrt{1-k}$ times the original bivector and $\sqrt{k}$ times its spinor image. One spinor is common to each rooted inequality. This gives unit vectors with inner products $x=m+h\xi$ with the old density. The actual spinor average of g and the auxiliary uniform average over $[m-h,m+h]$ are bounded by $J_*$. Use convexity and the endpoint formula except on the cheaper piece where the gains are $h^2/5$ and $h^2/3$.
3. At a nonpositive minimum apply the scalar bound in 33 §1 to the latter uniform average. Replacing d by h in the quadratic and cubic moments costs at most $(.833/3+.556)(1-k^2)$ since $|m|\le1,d\le1$. By the three original positive kernels
$$
 E(m^2+d^2/3-.2)\le \frac{.04+(.833/3+.556)(1-k^2)}{.833}<.051 .
$$
The projection in 36a now bounds the averaged squared row mean by $E m$ times at most $.2+\sqrt{(.8+4/27)\,.051}<4/9$. Indeed its spinor variance term decreases by the factor $k^2$. Rerooting, Jensen and row payments of 36 §2 apply with $J_*$ throughout.
4. Thus it suffices to prove (3) of 36 with this x, this price and right side $h^2(\widehat H/3+m\widehat Z)$ where $(\widehat H,\widehat Z)=(H,Z)/k^2$. The original harmonic kernels remain unchanged. Retain unscaled H and Z in $V(m)$ and all its derivatives.

## Modified pointwise proof

On $m\le l$ use $c=\widehat H/3+l\widehat Z-2E/5$, $T=1+l$ and $f=5(l+b)\gamma/16$. With $\rho=l-m,\ v=(h-\rho)_+$, the sufficient lower bound becomes
$$
 V(l-\rho)-(c-\rho\widehat Z)h^2+fv+(.58\gamma-R/10)v^2 .
$$
The endpoint test in 36 §4 applies. Verify $V\ge0$ and
$$
 V(l-\rho)\ge(c-\rho\widehat Z)\min(\rho,T-\rho)^2 .
$$
The first half in $\rho$ now tests the quadratic with coefficients $V_1+2V_0/T,V_2-c,Z+\widehat Z$, and the two quarters on the second half use the actual cubic difference. For $v>0$ subtract the bound at $h=\rho$ and divide by v. The remainder is affine in $v\in[0,T-2\rho]$. At zero it is positive by $2\widehat Z f>c^2$. At $T-2\rho$ it is affine in $\rho$ with positive endpoints $f-T(c+R/10-.58\gamma)$ and $f-T(c-\widehat Z T/2)$.

On $l\le m\le l+h$ outside the cheaper piece, use (6) of 36 §5, substituting hats on H and Z in (6) alone. For $m\ge l+h$ outside the cheaper piece verify $(t+A-R)/5+1.52\gamma>\widehat H/3+\widehat Z$. On the cheaper piece the multiplier is $.78$ in place of $1.52$. The three additional tests are
$$
 V'_+(l)>.003,\quad -V'(1)>.003,\quad .14+(t+A-R)/5+.78\gamma>\widehat H/3+\widehat Z .
$$
For $u=m-l,\ L=1-l$, the cubic on $[l,1]$ has nonnegative endpoint values, and its interior Bernstein coefficients are $V(l)+LV'_+(l)/3$ and $V(1)-LV'(1)/3$. Hence $V(m)\ge.003u(L-u)/L\ge.0015 h$, since $h\le\min(u,L-u)$. This pays $.14 h^2$ on that entire closed piece.

All tests including the original unscaled V tests pass on [5,233 cells](mesh.csv). The primary proof uses 96-bit Arb midpoint values with interval derivative bounds, exact corner identities as in 36 §6 and positive downward-rounded ledger margins. The second proof reconstructs signs from a dyadic tiling with integer intervals at scale $10^{24}$ and directed square roots using 272 extra quarterings. It checks separate power expansions of the lower cubics and interpolates (6). Only the first checker uses the reported margins. The ledger minimum concerns constituent tests or inward derivatives, never the variational gap.

## Rigidity

The pointwise inequality is strict off the two mark corners as in 36. It is also strict when $d>0$. For $m\ge l$ use the strict upper tests. For $m<l$ the case $v>0$ is strict by the endpoint argument. Otherwise $0<\rho<T$ when $d>0$, and the strengthened cubic inequality is strict there by its quadratic tests and the positive internal Bernstein controls. If $c-\rho\widehat Z<0$ use $V\ge0$ directly with $h>0$. For $d=0$ use the unchanged V tests. Nonnegative harmonic expectations and the rooted inequality therefore force one constant endpoint mark and zero wedge almost surely by independence. At a constant mark $b=1$, so negative activation is absent and the weakened cost coincides with the true balanced angular cost on those pairs. The [common-shell theorem 14](../../support/triples/README.md) gives exactly W and D. This rules out negative minima and applies to every equality law.

# 34B · Sharp radial repulsion and stronger split bounds

Use the normalized costs, shapes, and symbols of [Report 34](../README.md) at the same supplied crossing. The new constants replace its sufficient thresholds. No support in a single Clifford star is assumed.

## A sharp radial slope

For every balanced probe $Y=I+\sqrt{1+r^2}H(\beta)$, $r\ge0$ and $\beta$ any oriented two-plane,
$$
 \boxed{\Phi_W(Y)\ge47/50+(4/25)|r-1|.}
$$
The coefficient is best possible. The only contacts are W itself at $r=1$, and the **32** sign directions in the W star at $r=3$. These outer contacts have price $63/50$ and give no new minimizers.

Write W as the signed planes $u\wedge e_i$ and $\beta=u\wedge p+R$, with $R$ supported in $u^\perp$. For each i put $m_i=p_i$, $d_i=|u\wedge e_i\wedge R|$. Then $\sum_i d_i^2=3|R|^2$ by counting the three unused coordinates of each edge. Average over the five coordinates and both block signs with $x=\sqrt{2(1+r^2)}|m_i\pm d_i|$. Thus
$$
 \mathbb E x^2=\frac{2(1+r^2)}5(1+2|R|^2).
$$
Averaging the two opposite words as well, the [two-block formula](../../../support/codes/README.md) gives
$$
 \Phi_W\ge7r^2/50+\tfrac12\mathbb E F_r(x),\qquad
 F_r(x)=[(1+x)^2-r^2]_++[(1-x)^2-r^2]_+.
$$
Only a nonnegative variance was discarded.

For $r\le1$ dropping the positive parts gives $\Phi_W\ge47/50+(23/50)(1-r^2)$. For $r\ge1$ use the chord
$$
 r F_r(x)\ge (r+1)(x^2-(r-1)^2).
$$
Below $r-1$ the right side is nonpositive. On $[r-1,r+1]$ the difference is $(x-r+1)(r+1-x)$. Above $r+1$ it is $(r-1)(x^2-(r+1)^2)$. Consequently
$$
 \Phi_W\ge47/50+\frac{(r-1)(-8r^2+27r+15)}{50r}.
$$
Up to $r=3$ this suffices because $-8r^2+19r+15=(3-r)(8r+5)$. From $r=3$ on use $7r^2/50$ alone, strictly sufficient beyond three. At one apply Report 34. At three equality requires every $x\le2$ and the second moment forces $R=0$ and every $x=2$. Thus $|p_i|=1/\sqrt5$. Conversely these probes have identical block moduli, giving exact equality.

In particular on the entire D shell $r=\sqrt{3/2}$, the chord gives $\Phi_W\ge23/50+r/2>107/100$. Even a population with uniform W fraction $17/20$ and the rest **any W-radius law** therefore has cross price strictly above $47/50$ against **any D-radius law**, since residual pairs cost at least $21/100$ by the same block formula. The uniform fraction may itself mix arbitrary rotated W frames. Both self prices are covered by [Report 14](../../../support/triples/README.md).

## Stronger mixed theorem

For every probe in the small-cap class $d\le1/5600$, including every interleaved probe, the improved bounds are
$$
 \boxed{\Phi_D>102/100,\qquad \Phi_W>115/100.}
$$
In [Report 34 §§3–4](../README.md) change just the term $2(u-\theta)v$ in the lower bound and in F to $2(b-\theta)v$. This retains the gap against g since
$$
 bA+cg-\theta A-2(b-\theta)v=(b-\theta)(A-g-2v)+(b+c-\theta)g\ge0.
$$
Use the same $v=399/400$ and set h to the new thresholds, $\lambda=0$. The large-determinant branch there also suffices since $g>12$. The identical closed-chamber certificate method with fresh rational weights gives the following complete coverage.

|Frame|Cones|Strict polars|Positive leading minors|Least normalized polar|
|---|---:|---:|---:|---:|
|[D](dmix.json) · [ledger](dmix.csv)|176|3696|3520|3180789961/10240000000000|
|[W](wmix.json) · [ledger](wmix.csv)|373|7833|7460|3613532413/9000000000000|

Both matrix reserves are at least $1/10000$. In this folder run [python3 -B check.py](check.py), [python3 -B replay.py](replay.py) and [lean -j1 Plus.lean](Plus.lean) with the Report 34 dependencies. The [integer](check.log) and [Pauli](replay.log) readers check the full cone proof. [Lean](lean.log) covers scalar inequalities.

Thus the three-population theorem of Report 34 holds with uniform fractions **$\gamma_W=94/115$ and $\gamma_D=47/51$**. Within each radius the remaining mass may have arbitrary orientation. Indeed cross prices with the small-cap population exceed $47/50$ by multiplying by the respective uniform fractions alone. Between the two balanced populations, use W against the entire D shell, then uniform D against the W residual by Report 34. This gives at least
$$
 \gamma_W(107/100)+(1-\gamma_W)\gamma_D(47/50)>47/50.
$$
The self bounds, rigidity and trace reduction are unchanged. These are sufficient conditions on the squared-positive-trace weighted law. Arbitrary residual mixtures across scales remain open.

[Radial data](radial.csv) tabulates the analytic lower envelope and sharp line for $0\le r\le4$ in exact steps of $1/100$. The envelope is a certified lower bound, with actual contacts proved only as described above.

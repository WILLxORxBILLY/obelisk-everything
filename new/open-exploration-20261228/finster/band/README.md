# Arbitrary radii with split eigenvalues

**Theorem.** Let $\mu$ be any admissible Borel probability with mean trace 1. Use the [normalized coordinates](../geometry/README.md) on the positive-trace part. Impose **no additional restriction on w**. Suppose almost surely there that
$$
 \max(\xi,|d|)\le r(1-w^2)+a,
 \qquad r=2^{-18},\quad a=2^{-56}.
$$
Then the [two-sided supporting theorem and stability bound](../interval/README.md) hold throughout $|\kappa-1/8|\le10^{-6}$. In particular the unique minimum for $T\le9/80$ in this class is $1/80$, attained at the equally weighted ten words up to a common unitary.

This is a thin neighborhood extending over the entire interval $0<w\le1$ with its limit at zero. It contains the whole free-radius class $I+\tau U$ in trace-four units, since $w=1/\tau$ and $\xi=d=0$ for every traceless Hermitian involution U and $\tau\ge1$. Both eigenvalue pairs may now split and move off center. Shapes need not be identical and may have all four eigenvalues different. The [earlier free-radius result](../history/earlier.md) allows a wider multiplier range on its smaller class. Independently, the [.01 theorem](../cells/README.md) permits much larger splitting near the words. Do not take a union of the two support conditions without also checking mixed pairs.

## Retain both products

Use the [pole notation](../cells/README.md), in particular $s=\sum|\lambda|$, $U=m_1m'_1$, $V=m_2m'_2$. For $s>0$ the [pairing theorem](../geometry/README.md) gives paired products $V\le p'\le p\le U$. In the pole identity one can replace the bound $\sqrt U/2$ by the following sharper one:
$$
 \frac{p-p'}s\le\frac{\sqrt p-\sqrt{p'}}2
 \le\frac{\sqrt U-\sqrt V}2\le\frac{\sqrt{U-V}}2.
$$
The first step uses $s\ge2(\sqrt p+\sqrt{p'})$. This saves the whole correction from this term when the two paired products coincide.

Specifically, write $t=|\operatorname{tr}(AA')|$, $\sigma$ for its sign before taking the absolute value (either convention at zero). Denote the pole kernels with trace $\sigma s$ and $-\sigma s$ by $P_+,P_-$. The [pole identity][id] after the cross-term estimate gives
$$s K\le\tfrac{s+t}2 P_++\tfrac{s-t}2 P_--s(cX+bY),$$
where $X,Y\ge0$, $X+2Y=s^2-t^2$, $c=D+\sigma At$, $b=D+E+\sigma Bt-|g|\sqrt{U-V}/2$. Here A and B in the coefficients refer to kernel tables. Put $m=\min(0,c,b/2)$. It suffices that $L-P_++2s(s-t)m\ge0$ and $L-P_-\ge0$. See [Sign.lean](Sign.lean), including this implication, and [axioms](lean.log). At $s=0$ all eigenvalues vanish and the two poles evaluate the same polynomial directly.

## A rigorous two-variable enclosure

Set $e=r+a$, $J=1-w^2$, $u=J/2-d^2$, $v=\xi-wd$. Then $m_1=(u+v)/2,m_2=(u-v)/2$. In particular $0\le u\le1/2$ and $0\le v\le2e$. Therefore
$$
 |(U+V)-JJ'/8|\le3e^2,\qquad 0\le U-V\le e.
$$
For the lower spectral endpoint, $16m_1m_2=(J-2d^2)^2-4v^2\ge (1-40r^2)J^2-40a^2$. Subadditivity of the fourth root yields $(16m_1m_2)^{1/4}\ge(1-40r^2)\sqrt J-3\sqrt a$. Multiplying the two estimates, or using the trivial nonnegative bound if a factor on the right is negative, gives a lower bound for $4(UV)^{1/4}$. Replace each square root by its nonnegative chord on its w interval. Thus a valid spectral range is
$$
 (1-80r^2)\operatorname{chord}(\sqrt J)\operatorname{chord}(\sqrt{J'})-6\sqrt a
 \ \le s\le 1+(w^2+w'^2)/2.
$$
The upper end follows from the trace norm and arithmetic-geometric mean inequalities.

The [checker](radii.py) subdivides only the unit square in w and its partner plus the spectral interval. It uses Arb ball arithmetic. On each dyadic square it stores a constant, two linear terms in centered coordinates of magnitude at most one, and an absolute remainder. Multiplication charges the constant times the other remainder on each side plus the product of both nonconstant bounds. The eight tables are translated by binomial matrices before bounding. Their parts linear in splitting or offset are bounded by the sum of absolute translated coefficients times e, using symmetry to transpose the partner terms. Higher parts use $|w-1/\sqrt2|\le1/\sqrt2$ on the whole interval. [The kernel check](../kernel/check.py) and the symmetric perturbation ensure symmetry exactly.

For each pole check $P>0$, $P+gs/2>0$ and use the free vertex bound from [the contact proof](../cells/README.md) everywhere, including by continuity when products vanish. One may also maximize the quadratic in the pair sum directly and use $p+p'\le U+V$ and $p-p'\le U-V$. The cubic Bernstein test is the same as in [strip.py](../cells/strip.py) with $U+V$ enclosed as above. Charge $|g|^2e^2/(4\inf P)$ and $2e^2|R|$. For each of the two sign losses take the lower endpoints l and f of the constant and slope of the affine function of t. For a spectral subinterval of upper bound B, its worst cost is bounded by the maximum of zero and
$$
 -B(B-t)(l+ft),\qquad 0\le t\le\min(B,\sup(1+\sigma ww')).
$$
Indeed whenever the loss is positive it increases with s for fixed t. Evaluate endpoints and, for $f<0$, the vertex if inside. Double the first loss and take the larger of the two. This proves both corrected inequalities if all four Bernstein coefficients exceed the combined loss. Otherwise split the spectral interval or the w square. Exchange symmetry halves the latter work. Only boxes fully inside the .01 neighborhood may use the previous theorem.

From this folder run `sh replay.sh /absolute/path/to/eleven/kernel_all.json` with python-flint 0.9.0, after the checks in [interval](../interval/README.md). Run `lean Sign.lean` in the Mathlib v4.36.0 environment. [Replay](replay.log) lists the number of ordered squares at each scale. Plus, minus and P mark subdivisions. Local means delegation to the proved neighborhood. All leaves closed for both endpoints and the central kernel. Interpolation and the [measure proof](../geometry/README.md) give the assertion. The failure to certify a wider trial box by the same coarse estimates would not imply an actual violation.

[id]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/nine/Forced2.lean#L6-L29

# 10 · A certified onset for the exact rate

The countable mesh limit in [09](09-converse.md) is analytical. Evaluating the resulting single real infimum is a separate task. For the ten vertices the change to the constant branch occurs at
$$
 \boxed{0.109445<c_*<0.109446.}
$$
In particular $r/T=0.1+o(1)$ gives strictly smaller rate and $r/T=0.11+o(1)$ gives exactly $\ln(4/3)$. The base in dimension is $\exp(\mathcal R(c))$. All numbers here use natural logs.

**Certificate.** For $s\ge1$ the minimum over $0\le p\le1$ of $\max\{1+p^s,2(1-p)^s\}$ is at the unique crossing, and is nonincreasing with $s$ by pointwise comparison. Thus $g$ is nonincreasing, with no assumption about the number of stationary points of the optimized expression. On $[l,u]$,
$$
 \frac{g(0)-g(s)}s\le\frac{g(0)-g(u)}l,\qquad
 sc+g(s)\ge lc+g(u).
$$
For the threshold use $g(0)/3$ beyond 3. A single dyadic slope near 2.0824 proves the strict lower bound. For each positive rate sample at $c=j/400$, $j=1,\ldots,60$, $129c>g(0)$ rules out the tail from 129 onward. Include the constant branch separately. At 0 the answer is exact by the theorem.

[rate.py](rate.py) recursively proves the threshold upper bound on 1,704 intervals, and rate lower bounds on 33,092 intervals below onset. It checks both root signs on a rational enclosure for $p_s$ at each endpoint by 140-bit Arb arithmetic. All accepted log enclosures are checked against integer endpoints before subdivision. Floating point search proposes the crossing bracket and a candidate upper value. Every inequality depends on the subsequent directed checks. The [rate data](certificates/rate.json) store each sample as index, lower and upper endpoints in units of $10^{-10}$, and number of subdivisions at the leaves. Each interval has width at most $0.000002$. The plot joins sample midpoints for display only. The threshold line is drawn at the midpoint of its enclosure.

**Independent finite controls.** [intervals.py](intervals.py) checks the determinant identity, ordered-eigenvalue inequality and paired interval comparison on 9,135 rational noncommuting instances with exact eigenvalues of the average. It also checks 6,544 side-pair roundings and the tails of the merged lists at three powers for 30 ideal update steps. Here ideal means the multiplicative part $v,pv,(1-p)v$ without the finite additive mark error. The theorem charges that error. [Boundary.lean](Boundary.lean) includes the capped scalar inequality, the integer rounding identity and the max threshold equivalence. These finite controls do not formalize the operator argument or the asymptotic limit.

### Sharpness and residual questions

The plateau is reached **strictly earlier** than the sufficient scale in 07 for the full dimension bound with a constant prefactor. For fixed positive $c$ the exact rate theorem gives $D_Q=\exp(T\mathcal R(c)+o(T))$. At sublinear $r$ the equivalence in 01 covers the high-precision interior, including $r=T^{1/2}$. The new linear rate proof takes the slope cutoff fixed and then to infinity. It cannot simply be applied with a diverging cutoff to settle the remaining logarithmic factor near the square-root regime. Even at fixed $c$ it gives no new constant dimension prefactor. The Bloch problem has a different terminal geometry and still has a nonzero interval.

# Calibrate the selected state using only accepted hits

## 1. What is forced

The [deferred comparison experiment](PRICE.md) supplies exact repair alphabets. Take **exactly one accepted hit per step**, no identity letter. In the rooted closed experiment let $Z_{2m}$ be the sum of the separate minimum alphabets over the starting subsets, with the menu separating successors. Thus $Z_{2m}=\operatorname{tr} A^{2m}$. For $m=0$ take $Z_0=2^n$. Form
$$
r_m=\sqrt{Z_{2m+2}/Z_{2m}} .
$$
No sign is hidden in this number. It is the nonnegative root. The count comparison can be performed with integers by squaring nonnegative candidates.

**Scalar theorem.** For fixed even size the ratios increase weakly to $L$. Among arbitrary normalized positive states on the finite orientation algebra, the inequality
$$
\omega(A)\ge r_m
$$
at arbitrarily large $m$ is equivalent to the unique selected sea. One **positive exchange** reading is needed, not the degree or the magnitude of that reading. The largest half-trace distance from the sea among states passing one such test to tolerance $\eta\ge0$ is exactly
$$
\min\left(1,\sqrt{\frac{L-r_m+\eta}{\Delta}}\right),\quad
\Delta=2\sin\!\frac{\pi}{2(n+1)}. \tag{1}
$$
The class allows all pure superpositions. A superselection restriction can change this optimum.

*Proof.* The singular spectrum gives $r_m^2$ as the weighted mean of squared eigenvalues with weights proportional to $|\lambda_j|^{2m}$. Cauchy–Schwarz makes the moments log convex. Extremal absolute value is $L$. The positive top ray is unique, the negative one has score $-L$, and the positive gap is $\Delta$ by the [earlier finite spectrum](../selection/VACUUM.md). Therefore the weight outside the top line is at most $(L-r_m+\eta)/\Delta$. Trace distance to the pure target is bounded by the square root of that weight by decomposing into pure states and applying Cauchy–Schwarz. A superposition of the top two score eigenvectors attains the bound, clipped by taking the second alone.

### Sharp scale of the information certificate

For even $n\to\infty$ let $m/n^2\to\alpha\in(0,\infty)$. Then
$$
\boxed{\quad
\frac{L-r_m}{\Delta}\ \longrightarrow\
2\sum_{j=0}^{\infty}
\frac{2j+1}{1+\exp(\pi^2\alpha(2j+1))}.
\quad} \tag{2}
$$
Thus the largest error certified by the ideal test vanishes **iff** $m/n^2\to\infty$. With tolerances also require $\eta=o(\Delta)$. The condition is necessary for worst-case certification by this reading. It is not a lower bound on preparation time.

*Proof.* Write $N=n+1$. Relative to the top occupation vector each mode error costs $e_j=2\sin((2j+1)\pi/(2N))$ for $0\le j<n/2$, with two modes per $j$. The score of a mistake set $F$ is $L-d_F$, $d_F=\sum_{j\in F}e_j$, counting the two copies separately. Complementation gives $d_{F^c}=2L-d_F$ so both signs of the extreme spectrum contribute identically. For $m>0$ retain just $d_F<L$ with weights $w_F=(1-d_F/L)^{2m}$. Then exactly
$$
\frac{L-r_m}{\Delta}
=\frac{2L}{L+r_m}
\frac{\sum_F w_F(d_F/\Delta)(1-d_F/(2L))}{\sum_F w_F}.
$$
For fixed finite $F$ the weight tends to $\exp(-\pi^2\alpha\sum_{j\in F}(2j+1))$, since $L/n\to2/\pi$. Also $e_j/\Delta\to2j+1$ and $e_j/\Delta\le2j+1$. The bound $e_j\ge2(2j+1)/N$ gives a summable majorant $\exp(-c_\alpha\sum_{j\in F}(2j+1))$ even multiplied by the sum of odd indices, by convergence of the corresponding product and first moment. Dominated convergence gives $r_m/L\to1$ and the limiting normalized first moment is (2) by factoring the product. For $\alpha=\infty$ compare with every fixed positive ratio by monotonicity, then send the fixed ratio to infinity. For $\alpha=0$ comparison from below with arbitrarily small fixed ratios gives divergence. The same subsequence argument proves necessity for oscillating depths.

## 2. What is supplied

The orientation module is the integer difference reading of the repaired order classes. Positivity of a normalized state and access to $\omega(A)$ remain extra. All count calibration operations belong to a finite calculation of required information. The hardware price would include frame installation, actual accepted requests and refusals, monitoring, repeated preparations, exchange probes, precision and clocking. No joules, seconds, temperature or state probabilities are input to $K_m$.

## 3. Minimum repair and countermodel

Even powers of the hit adjacency alone have a two-ray top space. On every subset multiply amplitudes by $(-1)^{\sum_{j\in S}j}$ to conjugate $A$ to $-A$. The two pure extremal states have identical diagonal observations, identical counts and identical absolute score. In the class where absolute saturation has independently been established, **one sign bit** is necessary and sufficient to select between those pure eigenrays. If the only observation is $\omega(A^2)=L^2$, arbitrary states on the two-dimensional top space remain, so a sign of a nonmaximal expectation alone is insufficient. The full one-sided scalar criterion avoids both ambiguities. Earlier [positive counts with a stay](../selection/VACUUM.md) remain a different route with an at-most-one clock and a specific marked reading.

## 4. Next irreducible reduction

The unresolved physical step is why an actual carrier should satisfy this one-sided comparison or an equivalent stability test, for example the [integer edit criterion](../selection/PASSIVITY.md). The original judgment evaluates that demand once specified. It does not make a state realize it. The bulk projection and calibrated modular $2\pi$ from the preceding studies apply only under their further length, state and velocity assumptions.

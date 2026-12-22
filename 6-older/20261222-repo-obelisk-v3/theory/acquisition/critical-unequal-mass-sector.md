---
title: Critical zero-spare Schur certificate for an unequal outer-mass sector
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-schur-domain.md
  - theory/acquisition/critical-balanced-mass-bernstein.md
  - engine/coherent_bridge/verify_critical_schur_domain.py
  - engine/coherent_bridge/verify_critical_unequal_mass.py
---

# Critical zero-spare Schur certificate for an unequal outer-mass sector

At $\eta=2\sqrt2$ with zero spare mass and raw negative ratios $(1,b,k)$, the actual lifted Hermitian Gram is positive definite throughout the following box of ordered normalized levels and mass amplitudes:
$$
[-0.975,-0.945]\times[0.155,0.185]\times[0.915,0.945]
\times[0.435,0.465]\times[0.735,0.765].
$$
In the critical gauge and overlap $1/2\le s\le2/3$ this certifies $\mathcal P\le0$ for every compatible complex phase in this sector. The finite-dimensional support and multiplicity reductions are those of the saved zero-spare branch. The already certified equal-outer-mass branch retains its scope.

Independently, the lifted Gram has normalized eigenvalue floor $1/20000$ on the **all-spacing** unequal-mass sector
$$
 0<b\le1/2,\qquad |k-3/4|\le10^{-8}.
$$
This sector gives the same sufficient-quartic and physical conclusions for every admissible spacing, complex phase, and finite multiplicity. It includes the full continuous middle-amplitude interval at $k=3/4$.

## Actual block and numerator

The direct checker uses the same physical Gram and the same signed cap as the [certified Schur domain](critical-schur-domain.md). It orders the constant phase mode last and verifies the pivots of the actual lower block $B$ and of the full matrix. The cleared signed Schur numerator is $N=G_{00}\det B-c^*\operatorname{adj}(B)c=\det G$ with $c=G_{1:4,0}$. Multiplying the five positive outward-certified pivots gives a strictly positive lower bound for $N$ on each accepted leaf. The complete box passed in 523 leaves, with least certified numerator greater than $0.00045933$ in the checker's raw phase normalization. The check uses no overlap or mass pruning on this box. Reflection and conjugation give the reflected box using $(b,k)\mapsto(b/k,1/k)$.

At $b=9/20$, $k=3/4+10^{-9}$, levels $(-0.96,0.17,0.93)$, $g/\sqrt V=0.88$ and circle phase $-0.44$, the independent 192-bit physical replay certifies
$$
\mathcal P\approx-0.01162715344,\qquad
F_9\approx-0.01197056013,\qquad F\approx-0.01197063259.
$$
The overlap is about $0.64644$, $g$ is about $0.76165$, and the saved signed-scalar lower test is negative at this point. All input decimals here are exact. In the certified region the physical sign follows separately from the cap estimate when $g\ge37/200$. For lower gauge the established low-gauge and two-sided transfer give $F\le F_9+\kappa D=\mathcal P\le0$.

## All-spacing spectral floor with variable middle mass

Use the same nonnegative spectral chart and positive clearing factor $\mathscr D$ as in the [spectral polynomial proof](critical-schur-domain.md#an-all-spacing-spectral-coefficient-certificate). Let $P=\mathscr D G_{\rm raw}$ and $n_0=1+k^2$, $n_v=1+b^2+k^2$. At $k=3/4$ evaluate the exact spectral coefficient matrices of
$$
 P-\frac{\mathscr D n_0^3n_v^4}{10000}
           \operatorname{diag}(1,n_v,n_v^2,n_v^3,n_v^4).
$$
The phase diagonal is exactly the normalization from raw to orthonormal coordinates. The subtractand therefore tests an actual uniform floor for the Gram. Keep $b$ symbolic. The exact polynomials have 2791211 real terms and 1683608 imaginary terms. Each of the 20825 spectral coefficients has mass degree at most 16. Hermitian symmetry and the common integer clearing factor $1944000\cdot4^{22}\cdot10000$ are verified coefficientwise. All 17 Bernstein controls per coefficient are certified positive by outward Hermitian LDL on the entire unsplit interval $0\le b\le1/2$. Since every spectral monomial of the chart is nonnegative, the orthonormal phase Gram exceeds $I/10000$ for every ordered spacing at $k=3/4$. Continuity retains the floor at the spectral collisions.

At fixed $b$ the saved variation bound $\|\Delta G\|\le4800|\Delta k|$ applies to the actual normalized Gram for the same levels. Hence the indicated $k$ interval retains the floor $1/10000-4800\cdot10^{-8}>1/20000$. In this normalization $B\succeq I/20000$ by restriction and $N\ge(1/20000)^5$ by the product of the five actual Gram eigenvalues. This is a uniform statement on the full closed box in $(b,k)$ before the physical overlap cut. The mass-zero boundary uses the saved lower-support certificate. Reflection gives the corresponding all-spacing sector with ratios $(1,b/k,1/k)$.

A strictly positive uniform floor on the **uncut** spectrum for all $b$ at $k=3/4$ cannot hold. At the collision $(-1,1,1)$ and $b=\sqrt7/4$ the levels aggregate into the balanced two-level pair. Indeed $b^2+k^2=1$ and the unit positive port proportional to $(1,-b,-k)$ is orthogonal to the negative port. In the two-dimensional support, $Xw=-w/3$ exactly. Both levels are filter nodes, giving $F_9=F=0$, and the actual defect $D$ as well as its cap vanish. Thus $\mathcal P=0$ and the Gram has a zero phase contraction. This obstructs the stronger uniform positive floor over the uncut collision closure. The sufficient quartic and physical witness signs hold at this symbol.

## Replay

```sh
.venv/bin/python engine/coherent_bridge/verify_critical_schur_domain.py --direct --box -0.975 -0.945 0.155 0.185 0.915 0.945 0.435 0.465 0.735 0.765
.venv/bin/python engine/coherent_bridge/verify_critical_unequal_mass.py --max-depth 0
.venv/bin/python engine/coherent_bridge/verify_critical_unequal_mass.py --physical-only
```

The direct and all-spacing controls passed, as did the independent physical and collision receipts. The new checker has SHA-256 `f7b52ed40b3abf28aa6d4b61c6b092768ae02d8dc468a4eb9f21004fbb2a61fc` and binds the earlier generators and pivot checker by source hashes. The remaining unequal-mass complement requires $B\succ0$ and $N\ge0$ for the actual selector wherever that certificate is used. For singular PSD $B$ retain the range and pseudoinverse conditions. The phase test remains available for points or regions where a stronger selector fails. No commit or tag was made.

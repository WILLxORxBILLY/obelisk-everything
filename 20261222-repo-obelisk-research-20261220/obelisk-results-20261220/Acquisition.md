# When two readings cost more than one

[All results](Results.md) · [Historical register](Heritage.md) · [Search](index.html) · [Independent calculation](gap_check.py) · [Output](gap-check.txt)

The question is how many fresh measurements a particular readout costs relative to the most informative single direction in the whole space. The most interesting finding is the separation between throwing away total power and keeping it. The two readouts have the same threshold, different departures from it and different large-scale limits. A second experiment that retains the field between taps changes what can be identified.

## What is being compared

Use the stationary calibrated Gaussian model at coupling g = 0. Normalize a finite Hermitian generator G to spectral diameter at most η. For orthonormal physical ports e and f put u = (e+f)/√2 and v = (e−f)/√2. Let T = uu†−vv†, P = T², and solve X + i[G,X] = T. In a spectral basis this divides entry Tᵢⱼ by 1+i(θᵢ−θⱼ). Let S = Tr(X²) and J = Tr(PX).

* Contrast alone has overhead Rq = 4‖X‖²op/S².
* Keeping both measurements with equal allocation gives R = 4‖X‖²op/(S²+J²).

The extra term is squared information in the common level of the two variances. Losing this term can change the optimum even when both designs use exactly the same physical ports. These are local Fisher information ratios. Converting a ratio into a finite-sample confidence guarantee needs a separate analysis. See [V3-074](file:///Users/will/Developer/obelisk-v7/research/v7/codex-sources/worktrees/dynamism-readout/obelisk-v3/theory/acquisition/probability-fold.md#L18) and [V3-003](file:///Users/will/Developer/obelisk-v7/research/v7/codex-sources/worktrees/dynamism-readout/obelisk-v3/theory/acquisition/coactivity-overhead-bound.md#L16).

## Five statements to keep together

1. **Exact range.** The worst case of both ratios over all finite dimensions is 1+η² precisely for 0 ≤ η ≤ 2√2. The proof forces the extreme eigenvalues of X on opposite sides of ±1/√(1+η²). An endpoint pair attains the bound. Above the transition three modes suffice to exceed it. [V3-091](file:///Users/will/Developer/obelisk-v7/research/v7/codex-sources/worktrees/dynamism-readout/obelisk-v3/theory/acquisition/unrestricted-threshold.md#L13)
2. **Sharp departure.** Put δ = η²−8. As δ decreases to zero through positive values, the contrast supremum exceeds 1+η² by δ²/384 + o(δ²). The full-pair excess is δ²/784 + o(δ²). The supremum allows arbitrary finite dimension at each η. This is an asymptotic expansion. [V3-082](file:///Users/will/Developer/obelisk-v7/research/v7/codex-sources/worktrees/dynamism-readout/obelisk-v3/theory/acquisition/sharp-unrestricted-onset.md#L13) · [Audit-082](file:///Users/will/Developer/obelisk-v7/research/v7/codex-sources/worktrees/dynamism-readout/obelisk-v3/reviews/20261123-sharp-onset-audit.md#L1)
3. **A finite comparison.** At η = 3, the baseline is 10. For the full pair the three-dimensional optimum obeys **10.001174053854020 < F₃(3) < 10.001174053854021**. The four-dimensional result gives F₄(3) = F₃(3), with equality described by extending the stationary three-mode solution by an unused eigenline, subject to the symmetries and degeneracies in the theorem. The result leaves larger dimensions at this diameter unsettled by these two certificates. [V3-060](file:///Users/will/Developer/obelisk-v7/research/v7/codex-sources/worktrees/dynamism-readout/obelisk-v3/theory/acquisition/eta3-three-mode-certificate.md#L12) · [V3-059](file:///Users/will/Developer/obelisk-v7/research/v7/codex-sources/worktrees/dynamism-readout/obelisk-v3/theory/acquisition/eta3-four-mode-equality.md#L18)
4. **Asymptotic cost.** For contrast, sup Rq divided by η² tends to (3+2√2)/4. For the full pair, R < η²+2 at every finite diameter and sup R − η² tends to 2. A single constant smaller than 2 eventually fails already in dimension three. [V3-081](file:///Users/will/Developer/obelisk-v7/research/v7/codex-sources/worktrees/dynamism-readout/obelisk-v3/theory/acquisition/sharp-coactivity-asymptotic.md#L14) · [V3-066](file:///Users/will/Developer/obelisk-v7/research/v7/earlier-files/will/Developer/obelisk-v3/theory/acquisition/full-pair-ceiling.md#L15)
5. **Sign from time.** In the two-mode model A = kI + (−g+iΩ)T with exchange T and circular driving, a settled one-port reading loses the sign of g. A delayed cross-quadrature statistic after a nondestructive tap can retain it. The imaginary part of the two off-diagonal factors multiplied together is −2gΩ. Setting Ω = 0 removes this mechanism. The experiment requires continued evolution of the same field. [V3-087](file:///Users/will/Developer/obelisk-v7/research/v7/codex-sources/worktrees/dynamism-readout/obelisk-v3/theory/acquisition/temporal-fold.md#L17)

## Checking the tiny excess above 10

I used the source's analytic reduction and proposed multipliers. I checked the resulting inequalities by a different exact subdivision argument and computed the lower witness with rational arithmetic. The two endpoints are only 10⁻¹⁵ apart. The polynomial check avoids relying on floating-point optimization at that scale.

**Reduction.** After changing the overall sign if needed, diagonalize X/‖X‖ as D = diag(1,−r,r−1), 0 ≤ r ≤ 1/2. Center G to norm ≤ 3/2 and choose phases so G₁₃ = iy with y ≥ 0. Set u₀ = |G₁₂|², z₀ = |G₂₃|², k = Re(G₁₂G₂₃) and let K have diagonal u₀,z₀ and off-diagonal k. Then 0 ≤ K ≤ fI with f = 9/4−y². For the upper inequality, restrict G² ≤ (9/4)I to real combinations of coordinates 1 and 3. The two imaginary entries contribute y² times the squared input length, the real diagonals contribute nonnegative squares, and the middle output contributes the form K.

Write a = 1+r, b = 2−r, c = 1−2r, p = r(1−r), ℓ = 1−p. Expanding U = D+i[G,D] gives

    E = (1−r)a²u₀ + rb²y² − c²z₀
    det U = p + E − 2abc yk = 0
    d = Tr(U²)/2 = ℓ + a²u₀ + b²y² + c²z₀
    j = Tr(DU²) = 3p + E
    R = 4d²/(4ℓ²d + j²)

Here U is proportional to a rank-two signed difference of projections, which explains the determinant constraint. Dropping j² would change the quantity under study.

**Upper endpoint.** Use the proposed upper endpoint Q and the exact decimals t and g₀ in [the calculation](gap_check.py). Apply j²/d ≥ 2tj−t²d and subtract g₀ det U. It suffices that (1+Qt²/4)d − Qℓ² − Qtj/2 − g₀ det U is negative. It is affine in K, of the form O + Tr(NK). Maximizing over all 0 ≤ K ≤ fI picks the positive eigenvalues of N. The alternatives are neither eigenvalue, both, or the largest alone. These cases reduce to positivity of −O, −O−f Tr N and the two leading principal minors of −OI−fN.

After substituting x = 2r and z = (2y/3)² these four tests are polynomials on the unit square. On each dyadic cell I rescaled about its center to coordinates in [−1,1]² and cleared denominators. A constant term greater than the sum of the absolute values of all remaining coefficients certifies positivity. I split undecided cells in four. The covers took **31, 28, 31 and 871 leaves**, respectively, with maximum depths 8, 8, 8 and 27. The code also checks that each cover accounts for unit area. The source uses Bernstein coefficients instead.

**Lower endpoint.** At energies 0, 3/2, 3 I orthogonalized the archived integer port vectors exactly and computed a Rayleigh quotient for a specified third vector. Substituting this lower bound on the norm into R yields a rational number beginning 10.001174053854020231201354. Exact rational comparisons put it inside the bracket. Compactness after centering gives the strict bound for the maximum.

**Limits.** This calculation independently checks the numerical certificate given the reduction. It leaves the four-dimensional proof to the archived analysis. The earlier [Audit-060](file:///Users/will/Developer/obelisk-v7/research/v7/codex-sources/worktrees/dynamism-readout/obelisk-v3/reviews/20261124-eta3-three-mode-certificate.md#L1) concerns three modes. The later [Audit-059](file:///Users/will/Developer/obelisk-v7/research/v7/codex-sources/worktrees/dynamism-readout/obelisk-v3/reviews/20261124-eta3-four-mode-equality-audit.md#L1) accepts earlier localization, stationary and boundary inputs to check the closing implication. I checked the local four-mode ZIP against that audit's SHA-256 and all 59 member CRCs. Those are file integrity checks. I did not replay its proof pipeline. Run `python3 -B gap_check.py` with SymPy and the named local ZIP to repeat my calculation.

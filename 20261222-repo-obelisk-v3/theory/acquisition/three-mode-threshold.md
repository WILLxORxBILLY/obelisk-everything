---
title: Three-Mode Acquisition Threshold for Arbitrary Complex Ports
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/coactivity-overhead-bound.md
  - engine/coherent_bridge/test_three_mode_threshold.py
---

# Three-mode threshold

**Theorem.** In ambient dimension three at `g=0`, for any Hermitian `G` of diameter at most `η ≤ 2√2` and any orthonormal complex ports `e,f`, both the coactivity-only and full-pair overheads are at most `1+η²`. The opposite-endpoint pair attains both bounds. Together with the three-mode violations above `2√2` in [the coactivity note](coactivity-overhead-bound.md) and [the full-pair note](probability-fold.md), this fixes the threshold in dimension three. The negative-eigenvalue floor and the same threshold in every finite dimension, for arbitrary complex ports, repeated spectra, and the endpoint `η = 2√2`, are the [dual Riccati certificate](unrestricted-threshold.md). Just above threshold, separately tuned three-mode ports realize the leading excess of each unrestricted supremum ([sharp unrestricted onset](sharp-unrestricted-onset.md)). That onset theorem stays closed and does not give an optimizer at a fixed positive distance from the threshold. At diameter exactly three, the three-mode full-pair maximum `F3(3)` satisfies `10.001174053854020 < F3(3) < 10.001174053854021` ([eta3 certificate](eta3-three-mode-certificate.md)). Dimension four at that diameter is not this bracket.

## 1. Put the rank constraint in the eigenbasis of the response

Write `X+i[G,X]=T=ef†+fe†`, `P=T²`. Here `T` has spectrum `1,0,−1`; `X` is nonzero, Hermitian, and traceless, but need not have rank two. Let `m=‖X‖op`. Negate both `T` and `X` if necessary to make an extremal eigenvalue positive. The other two eigenvalues then sum to `−m` and neither has magnitude exceeding `m`, so both are nonpositive. In an orthonormal eigenbasis,

```
D=X/m=diag(1,−r,r−1),       0 ≤ r ≤ 1/2.
a=1+r,  b=2−r,  c=1−2r,    p=r(1−r),  l=1−p=Tr(D²)/2.
```

Center `G` by a scalar so `‖G‖op ≤ h=η/2`. A diagonal rephasing preserves `D` and makes `G₁₃=iy`, `y≥0`. Write `x=|G₁₂|`, `z=|G₂₃|`, `k=Re(G₁₂G₂₃)`, and `Q=a²x²+b²y²+c²z²`. Since the commutator has zero diagonal here, `Tr(T²)/2=m²(l+Q)=1`. Consequently

```
Rq = 4m²/(Tr X²)² = (l+Q)/l².
```

The rank constraint is `det(D+i[G,D])=0`, not `det D=0`. Expanding it gives

```
0 = p + (1−r)a²x² + rb²y² − c²z² − 2abc yk.                 (1)
```

The cycle term has this sign because the entries in slots `12,23,31` are `−iaG₁₂, −icG₂₃, by`.

## 2. Use the diameter budget without dropping the cycle phase

Set `K=[[x²,k],[k,z²]]`. For real `s,t`, the squared magnitude of the second component of `G(s,0,t)ᵀ` is `(s,t)K(s,t)ᵀ`. The imaginary parts of its first and third components alone contribute `y²(s²+t²)`, since the diagonal of `G` is real. The norm bound therefore gives

```
0 ≤ K ≤ (h²−y²) I₂.
```

Subtract (1) from `Q+p` to obtain

```
Q+p = B y² + Tr(MK),
B=(1−r)b²,        M=[[ra², abc y],[abc y, 2c²]].
```

We claim the sum of the positive eigenvalues of `M` is at most `B`. First,

```
B−Tr M = (1+r)(2+r)c ≥ 0.
```

Both diagonal entries of `M` are nonnegative, so `BI−M` has nonnegative diagonal. Using `y² ≤ h² ≤ 2`, its determinant is at least

```
(B−ra²)(B−2c²)−2a²b²c² = 3r(1−r)(1+r)c(2+4r−r²) ≥ 0.
```

Thus `M ≤ BI`. If both eigenvalues of `M` are positive, their sum is bounded by the trace estimate; if only one is positive it is bounded by `B`. Testing `K` in the eigenbasis of `M` now gives `Tr(MK) ≤ B(h²−y²)`, **including when `M` is indefinite**. Hence `Q+p ≤ Bh²`.

## 3. Close the overhead bound

Since `4l²−B = r²(4r²−7r+7) ≥ 0` and `l−p = l²−p²`, the result includes an explicit deficit:

```
(1+η²) − Rq ≥ [p² + h² r²(4r²−7r+7)]/l² ≥ 0.
```

The full-pair ratio cannot exceed `Rq`, because its denominator also includes `(Tr PX)²`. For sharpness take `G=diag(−h,0,h)` and use the first and last coordinate vectors as ports. The only nonzero entries of `X` are its conjugate endpoint edges of magnitude `(1+η²)^−1/2`; `Tr(PX)=0`, and both overheads equal `1+η²`.

Everything above uses the norm on the entire three-dimensional space. Repeated eigenvalues and `r=0,1/2` require no limiting argument. Three **distinct eigenvalues of G in a larger ambient dimension** are not the same hypothesis: the one-parameter representation of `D` used here relies on three-dimensional tracelessness. The [exact algebra checks](../../engine/coherent_bridge/test_three_mode_threshold.py) cover the scalar identities, including the cycle sign; the matrix inequalities are proved above.

Lean checks the scalar half, the 2×2 comparison, the cycle determinant, and the passage from the quadratic form of `K` to the matrix budget in `lean/Mathlib/ObeliskMathlib/Acquisition.lean`: `three_mode_trace_gap`, `three_mode_det_gap`, `three_mode_overhead_gap`, `three_mode_l_minus_p`, `three_mode_quad_pos`, `three_mode_signs`, `three_mode_deficit`, `quadForm_nonneg`, `quadForm_le`, `eigen_trace_split`, `weighted_eigen_le`, `three_mode_cycle_det`, `psd_entries_of_form`, `offdiag_block_budget`, `diameter_leaves_room`, `middle_component_sq`, `outer_components_cost`, and `norm_budget_for_block`.

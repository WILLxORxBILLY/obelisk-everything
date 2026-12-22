---
title: Sharp Negative-Eigenvalue Floor in Every Finite Dimension
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/coactivity-overhead-bound.md
  - lean/Mathlib/ObeliskMathlib/Acquisition.lean
---

# Sharp negative-eigenvalue floor

**Theorem.** Let `e,f` be orthonormal complex vectors, let `G` be Hermitian of spectral diameter at most `η`, and let `X + i[G,X] = ef† + fe†`. In every finite dimension, for `0 ≤ η ≤ 2√2`,

```
λ_min(X) ≤ −1/√(1+η²).
```

The opposite-endpoint pair attains equality. The middle-ray family lifts the floor for every `η > 2√2` at sufficiently small positive amplitude, so the interval is sharp. The two ratio bounds were already proved independently. [Middle-ray crossing, Theorem 9](coactivity-overhead-bound.md) · [Ratio proof](small-gap-ratio.md)

Write `Φ = (I+i ad_G)⁻¹` and `Φ* = (I−i ad_G)⁻¹` for its adjoint under the trace inner product. Put `h = η/2`, `σ = √(1+4h²)`. A scalar shift centers `G` so that `‖G‖op ≤ h`. The proof first bounds the gap between the two largest eigenvalues of `Φ*(zz†)`. It then chooses the pure input `z` so that the leading eigenvector points in a prescribed direction.

## 1. The spectral gap of a pure input

For any unit vector `z`, set `Y = Φ*(zz†)`. The integral of `exp(itG) zz† exp(−itG)` against `exp(−t) dt` on `[0,∞)` gives `Y ≥ 0` and `Tr Y = 1`. We claim

```
λ₁(Y) − λ₂(Y) ≥ 1/σ,     λ₁ ≥ λ₂ ≥ ⋯.
```

In an eigenspace of `Y` of eigenvalue `d`, the compression of `Y − i[G,Y] = zz†` gives `dI = z_block z_block†`. Every positive eigenvalue is therefore simple. In the eigenbasis of `Y`, choose phases so that `z_j = √d_j`. Between two positive eigenvalues `d_i > d_j`, the off-diagonal entry is

```
G_ij = −i √(d_i d_j)/(d_i−d_j).
```

Thus all entries above the diagonal on the positive subspace have the same imaginary sign. In this basis `J = (G−conj(G))/2` is Hermitian with zero diagonal and norm at most `h`, since entrywise conjugation preserves the operator norm. It retains these entries.

Rank one gives the claim immediately. Otherwise divide the positive eigenvalues by `d₁` and write them as `1,r,t₃,…`, with `0 < r < 1`, `0 < t_j < r` and `S = Σ t_j`. The entries of `J` above are invariant under this common rescaling. For `S > 0`, compress `J` to the first two coordinates and the unit tail vector with entries `√(t_j/S)`. The three upper entries are `−i` times the positive numbers

```
p = √r/(1−r),
q = (1/√S) Σ t_j/(1−t_j) ≥ √S,
k = √(r/S) Σ t_j/(r−t_j) ≥ √(S/r).
```

The tail vector is real, so its diagonal expectation of the imaginary skew-symmetric matrix is zero. The characteristic polynomial of this three-dimensional compression is `λ(λ²−p²−q²−k²)`. Its norm is at most `h`, giving the budget

```
r/(1−r)² + (1+1/r) S ≤ h².                                    (1)
```

When `S = 0`, the first two coordinates alone give (1). Zero eigenvalues of `Y` contribute neither to the compression nor to the trace.

Since `h² ≤ 2`, (1) implies `0 ≤ 2(1−r)²−r = (1−2r)(2−r)`, hence `r ≤ 1/2`. Set `U = σ(1−r)`, `V = 1+r`. Subtracting the first term of (1) from the budget gives

```
U²−V² = 4h²(1−r)²−4r ≥ 4(1−r)²(1+r)S/r.
```

Here `σ ≤ 3`, so `U+V ≤ 4−2r`. The required coefficient comparison follows from

```
4(1−r)²(1+r) − r(4−2r) = (1−2r)(4−2r²) ≥ 0.
```

Consequently `(U−V)(U+V) ≥ S(U+V)`. Dividing by `U+V > 0` gives `1+r+S ≤ σ(1−r)`. The trace normalization is `d₁(1+r+S)=1`, so `d₁−d₂ = (1−r)/(1+r+S) ≥ 1/σ`.

## 2. Prescribing the leading eigenvector

Fix a unit vector `v` and diagonalize `G`. Work on the coordinates where `v_j ≠ 0`, and let `p_j = |v_j|²`. On this support, the adjoint resolvent acts by entrywise multiplication by the Hermitian matrix

```
K_jk = 1/(1−i(g_j−g_k)).
```

For real log weights `t_j`, put `D_t = diag(exp(t_j/2))`, `Y_t = D_t K D_t`, and `L(t) = λ_max(Y_t)`. This is the output for the unnormalized input vector with entries `exp(t_j/2)`. Its top eigenvalue is positive and simple by the eigenspace argument in §1, also for repeated levels of `G`. Consider

```
F(t) = log L(t) − Σ p_j t_j.
```

It is invariant under adding a common constant to the `t_j`. On `Σ t_j = 0`, it attains a minimum. Indeed `K_jj = 1` gives `log L(t) ≥ max t_j`, hence `F(t) ≥ (min p_j)(max t_j−min t_j)`. This tends to infinity along unbounded sequences in that hyperplane. The single-coordinate case has a one-point hyperplane.

For a unit top eigenvector `w` of `Y_t`, differentiation of the simple eigenvalue gives `∂_j L = w† (∂_j Y_t) w`. With `E_j` the coordinate projection, `∂_j Y_t = (E_j Y_t + Y_t E_j)/2`, so `∂_j log L = |w_j|²`. At the minimum, all components of `∇F` are equal and their sum is zero. Thus `|w_j|² = p_j` for each coordinate.

Choose diagonal phases taking `w` to `v` on its support. They commute with `G`, so applying them to the input conjugates the output by the same phases. Extend the input by zero on the remaining coordinates and normalize it to obtain a unit vector `z`. The output scales by a positive constant and has a zero block on the omitted coordinates. Its leading eigenvector is `v`.

## 3. A readout for the floor

Write `u = (e+f)/√2`, `v = (e−f)/√2`, so `T = uu†−vv†`. Choose `z` by §2 for this `v`. In `Y = Φ*(zz†)`, the `v` expectation is its largest eigenvalue and the orthogonal `u` expectation is at most its second largest. Trace adjointness now gives

```
λ_min(X) ≤ z†Xz = Tr(Y T) = u†Yu − v†Yv ≤ −1/σ.
```

For opposite-endpoint coordinate ports the two nonzero response eigenvalues are `±1/σ`, including at zero gap. This establishes sharpness in every dimension admitting two ports.

The proof chooses `z` by diagonal scaling. The sign of the separate prescribed test vector `Xξ` remains a question about that vector. An independent dual Riccati probe proves the same floor, and both ratios, for every complex port, including repeated spectra and the endpoint `η = 2√2` ([`unrestricted-threshold.md`](unrestricted-threshold.md)). Lean checks the scalar implication from (1) in `pure_state_gap_of_budget`. The operator compression, scaling argument and trace duality are proved here.

## Local wing

The same threshold governs the second derivative at the attaining pair. Add one level `θ`, `|θ| ≤ η/2`, with first-order amplitudes `e, f`. Then

```
λ_max = 1/√(1+η²) + P|e|² + R|f|² + Re(γ conj(e) f) + O(3),
P = −1/(2√s) + (√s/2)/(1+(θ−η/2)²),
R = −1/(2√s) + (√s/2)/(1+(θ+η/2)²),
```

`s = 1+η²`, and `γ = −1 + √s ζ conj(A) B` with `A, B` the resolvent entries from `θ` to the two ends and `ζ = (1+iη)/√s`. Both `P` and `R` are nonnegative on `|θ| ≤ η/2`. The discriminant is

```
4PR − |γ|² = −η² (η−2θ)(η+2θ)(η²+1)(η²−4θ²−8) / Δ,    Δ > 0.
```

Inside the spectrum the form is positive semidefinite for every `θ` exactly when `η ≤ 2√2`. For `η > 2√2` it is indefinite once `4θ² < η²−8`. Replacing `f` by `−f` turns `λ_max − 1/√s` into `−(λ_min + 1/√s)`, so the floor gap has a negative semidefinite second variation on the same range. A small lean pushes the bottom eigenvalue down while `η ≤ 2√2`, and pushes it up through the floor once `η` exceeds `2√2` and the new level is close to the middle. At `η = 2√2` and `θ = 0` the discriminant vanishes, so the middle direction is flat at this order. Checked by `wing_coefficients` against the exact `3×3` eigenvalue at amplitude `10⁻³`.

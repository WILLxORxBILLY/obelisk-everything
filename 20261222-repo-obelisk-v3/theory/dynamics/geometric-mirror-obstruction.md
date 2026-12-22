---
title: The amplitude mirror is not an operator on the current mode space
status: conditional-result
layer: dynamics
sources:
  - engine/coherent_bridge/obelisk_system.py
  - engine/coherent_bridge/smooth_profiles.py
  - engine/coherent_bridge/test_geometric_mirror.py
breaks_ceilings: []
---

# The amplitude mirror does not act on the current modes

On the historical two-sided domain the norm-preserving amplitude mirror is

```
(Uf)(r, θ, D) = √(D / r) f(D, θ, r),    D = 1 − h.
```

That swaps the interior `r < D` with the exterior `r > D`. The current field inner product is the interior quadrature: every sample has `r ≤ D`, and the weights sum to `π/3`, the interior volume. `J` on a legacy system is the identity on the cell coefficients. Those coefficients multiply interior restrictions of the profiles.

Zero-extend an interior field. Its mirror image is supported in the exterior, hence orthogonal to every field this inner product can see. There is no operator `M` on the active modes with `UJ = JM`, `M† M = I`, and `M² = I`. The two parity sectors are not both present: the represented space is the interior side only. A native port is a vector in that space, so `b† P_-` with `P_- = (I − M)/2` is not a reading this realization can make. Commutation of a generator with `M` is likewise not a statement about the current dynamics.

Evaluating the profile formula at the swapped, exterior point and restricting the result to the interior is a different embedding. On the four-cell fixture that pullback has a nonzero component in the span, and about six percent of its energy stays outside the span. Points nearest the surface swap to points nearest the surface; the image is still on the exterior side of `r = D`. The coefficient map of the part that lands in the span fails both `M² = I` and `M† M = I` in the quadrature inner product (`test_geometric_mirror.py`). Compressing the same amplitude weight onto the orthonormal mode basis `F` instead of the raw profile columns leaves a larger relative residual, about `0.25` on the native fixture (`mode_mirror.py`). That is a different numerical check of the formula extension, not this six-percent figure. Adopting either pullback would be a change to the model, not a property of the current representation.

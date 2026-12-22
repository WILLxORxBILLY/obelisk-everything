---
title: Three-mode certificate at diameter three
status: pass
target: Von eta3 certificate
---

# Three-mode certificate at diameter three

**Verdict: PASS** for the three-mode bracket. **The four-mode question stays open.** The audited onset theorem is unchanged.

Checked against `theory/acquisition/eta3-three-mode-certificate.md` and `engine/coherent_bridge/verify_eta3_three_mode.py`.

The reduction covers every admissible complex three-mode symbol. After centering, `‖G‖ ≤ 3/2`. In the eigenbasis of `X`, with the extremal eigenvalue made positive, `D = diag(1,−r,r−1)` for `0 ≤ r ≤ 1/2`, including the double eigenvalue `r = 1/2` and `r = 0`. A diagonal rephasing makes `G13 = iy` with `0 ≤ y ≤ 3/2`. For complex `G12, G23` and a real diagonal, the quadratic form of `K = [[|G12|², Re(G12 G23)],[Re(G12 G23), |G23|²]]` on real vectors `(s,t)` is the squared middle component of `G(s,0,t)`, and the imaginary parts of the outer components contribute `y²(s²+t²)`. Hence `0 ≤ K ≤ (9/4−y²)I`, including `y = 3/2`. A nonzero diagonal of `G` only shrinks the feasible set. Repeated eigenvalues of `G` never enter, because the basis is that of `X`.

The cycle identities `d` and `j` match `U = D+i[G,D]` at `r ∈ {0,1/5,1/2}` with a complex phase and a nonzero diagonal, and `det U` equals the stated constraint. The slack equals `O+Tr(NK)` exactly. Completing the square `j²/d ≥ 2tj−t²d` is an identity for `d > 0`. Positive-definiteness of `−OI−fN` controls one positive eigenvalue of `N`; the separate trace inequality controls two. Both are certified on the whole square, which contains the boundary.

Reran `verify_eta3_three_mode.py`. The witness Rayleigh is the rational whose decimal begins `10.001174053854020231201`. The four Bernstein covers have `12, 12, 12, 92` positive leaves at depths `11, 11, 11, 50`. So

```
10.001174053854020 < F3(3) < 10.001174053854021.
```

This is not an upper bound in dimension four. A floating four-mode score about `2×10⁻¹⁴` above the upper endpoint was not a certified counterexample.

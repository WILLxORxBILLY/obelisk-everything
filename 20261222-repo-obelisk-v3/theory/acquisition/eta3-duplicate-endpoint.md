---
title: Local resolution of a duplicated endpoint at diameter three
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/eta3-three-mode-certificate.md
  - lab/eta3-finite-challenge/stationary-proof.md
  - lab/eta3-finite-challenge/endpoint_jet.py
---

# A positive variance response, but a negative feasible splitting response

The saved `floating.json` has an exactly repeated lower energy. Its two restricted signed port columns have Gram determinant `273950853951412802813957064 / 50000000000069020206414679504445866325792171`, positive. For raw columns `v,b`, this is `|v₁b₂−v₂b₁|²/(‖v‖²‖b‖²−|v†b|²)`: orthogonalizing and normalizing only multiplies the exterior product by the inverse square root of the denominator. Changing signed ports to declared ports is a two-column unitary and leaves the determinant invariant. This particular instance does not compress exactly; the theorem below describes its nearby limiting mechanism, not a presumed exact stationary point at this rational instance.

Use the attained three-mode maximum in the [stationary certificate](../../lab/eta3-finite-challenge/stationary-proof.md), signed drive `T`, `P=T²`, response `X`, and a unit vector `L` at its lower endpoint. Add a fourth direction there. Diagonalize the endpoint port-mass matrix (left singular vectors of the two port rows); call its large and small directions bright and dark. For a split of size `h≥0` the generator in this plane, relative to the lower level, has diagonal entries `μ=hs`, `ν=h(1−s)`, and off-diagonal `χ`, with `|χ|²=h²s(1−s)` and `0≤s≤1`. Thus `μ` shifts the bright level inward, which a three-mode experiment could also do. Only `χ` couples it to a distinct energy direction.

These coordinates do not freeze the port motion. Polar-decompose the two columns restricted to the three bright coordinates: the exact ports come from a three-mode isometry followed by a rotation of a port-plane unit vector `H` into the dark direction. The dark row has norm `|u|`, the sine of this rotation; `u` is complex. Orthogonality of the two endpoint rows implies `H⊥L` in the three-dimensional space (the positive square root in the polar decomposition preserves the right singular direction of the dark row). Thus `HH†=P−PLL†P/(L†PL)`. Any remaining choice of phase is carried by `u`. Ordinary changes of the three-mode ports or of the middle energy are still free.

## The second-order term at fixed three-mode parameters

First absorb the bright shift `μ` into the three-mode comparison. The remaining second-order expansion in `(u,χ)` around an unused dark mode is computed as follows. At contact put `K=(I+i(G−θ_low I))⁻¹`, `Φ=(I+i ad_G)⁻¹`, and use `q` for the unit dominant readout with simple positive eigenvalue `m`. The first top-right response and second occupied-block response, with order included in the variables, are

```
J=χ L,   B=K(u T H+i X J),
A₂=Φ(−|u|²{HH†,T}/2−i(JB†−BJ†)).
```

These are successive blocks of `X+i[G,X]=T`. The corresponding eigenvalue, squared trace `S=Tr X²`, and common-power `C=Tr(PX)` corrections are

```
m₂=q†A₂q+|q†B|²/m,
S₂=2Tr(XA₂)+2‖B‖²,
C₂=Tr(PA₂)−|u|²H†XH+2 Re((uH)†B).
```

Substitute in `R₂=R[2m₂/m−2(SS₂+CC₂)/(S²+C²)]`. The resulting Hermitian form is `a|u|²+2 Re(c χ conjugate(u))+b|χ|²`. The [interval checker](../../lab/eta3-finite-challenge/endpoint_jet.py) encloses `a` near `−90.30418`, `b` near `−2.6452602`, and `|c|` near `28.854`. At fixed ports the variance costs score. Optimizing the **complex** rotation instead gives

```
R₂,profile = (b−|c|²/a)|χ|²,    6.573914 < b−|c|²/a < 6.573917.
```

Ordinary three-mode tangent variables do not subtract a further mixed Hessian term here: the first derivative in `(u,χ)` vanishes at `(0,0)` identically for every three-mode base (dark-coordinate phase symmetry). Equivalently, use the expansion about the shifted three-mode comparison separately for *each* nearby choice of the other ports and levels. The coefficient tends to the displayed one as this base tends to the optimizer. Ordinary three-mode changes to the centroid score at order `μ²` are not part of the variance coefficient.

## Why the positive term is not a feasible local win

The inward derivative of the full-pair score is between `−6.014` and `−6.013` at contact. It follows by differentiating `X` to get `Φ(−i[LL†,X])`. It remains strictly negative for every base in a sufficiently small neighborhood. Compare to that same base with its bright level at the *unshifted* endpoint. Increase the bright level by `μ` and keep the unused dark level offset by `ν`; with an unused dark mode its diagonal energy has no effect. The resulting three-mode score drops by at least `5μ` locally by continuity. The transverse optimized gain is bounded by `8|χ|²` locally: the eigenvalue is simple, so the Taylor remainder is uniformly `o(|u|²+|χ|²)` as the variables and the base approach contact; the strictly negative `|u|²` coefficient allows completion of squares even if `|u|/|χ|` is unbounded. The same argument at `χ=0` gives a strict loss for nonzero small `u`.

Since `|χ|²≤hμ`, for every sufficiently small positive feasible split there is **no gain above the three-mode maximum**, even after ordinary three-mode reoptimization. Comparison with the unshifted base is feasible: it restores the actual lower endpoint and does not increase the physical diameter past three. Locally the equality directions transverse to the three-mode problem are coordinate rotations inside an unsplit eigenspace or moving a completely unused mode (`u=χ=μ=0`); these are exactly flat, not merely quadratic zeros. This statement is local to the duplicated-endpoint maximizing branch; it is not a four-mode upper bound for finite separations or for other degeneracies.

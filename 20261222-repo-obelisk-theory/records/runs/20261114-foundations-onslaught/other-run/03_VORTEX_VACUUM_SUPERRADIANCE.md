# Track 3. Why a free lump does not sit still, and what a winding changes

Candidate mechanism. W-099, as pasted, says the receiving surface runs up to the apex as a punctured cone and that the apex itself is the vacuum nothing lands on. The calculations below do not adopt that sentence. They show a field equation in which the axis is forced to vanish, and a boundary condition whose energy flux changes sign at `ω = mΩ`.

Checker: `track3_verify.py`.

## Derrick, on one lump

Take `φ(r) = exp(-r²/2)` in three dimensions and `V(φ) = φ⁴`. Dropping `4π`, the radial integrals match the closed forms `T = 3√π/8 ≈ 0.665` and `V = √π/(4 · 2^{3/2}) ≈ 0.157`. If the energy uses `(1/2)|∇φ|²`, the scaling derivative at `λ = 1` is `-T/2 - 3V ≈ -0.802`. Quoting `-T - 3V` drops that factor of one half. One Gaussian with `V > 0` and `T > 0` cannot be a static solution, and the same sign holds for every such profile, so the single number does not test the general no-go. Derrick's statement is about a self-interacting scalar in dimension three or more. The bound state in the next section is a different problem: a linear radial operator in a fixed external well, in the plane, with a wall at finite radius. A fixed well breaks the scaling. It does not answer Derrick, and Derrick does not forbid it.

## A bound vortex with no bulk loss

Write `f(r) e^{i m φ}` and `u = √r f`. For `m = 1` the radial operator becomes the Hermitian one-dimensional operator

`-u'' + ((m² - 1/4)/r²) u + V u`,

with `V = -6` for `r < 2` and `V = 0` outside, Dirichlet at the ends of `(0, 14)`, `500` interior nodes. There is no imaginary potential and no `μ` sink. Inverse iteration gives `E ≈ -3.533` with eigen-residual `3×10⁻¹³` and unit `L²` norm of `u`. Because the matrix is real symmetric, the Schrödinger evolution it generates conserves that norm.

`κ = √(-E) ≈ 1.880`. Between `r = 6` and `r = 9` the logarithmic slope of `u` is `-1.883`. That is the exponential tail, the discrete stand-in for `√r K_1(κ r)`, which decays as `e^{-κ r}`. The peak of `f²` is at radius `1.17`, inside the well and off the axis. Near the origin `f / r^m` changes by under `25%` between the first and third nodes, which is the Frobenius behavior `f ∼ r^{|m|}` for `m ≠ 0`. The axis sample is suppressed because of the centrifugal weight, not because a cell was forbidden by hand.

This does not derive W-099. The operator is the flat radial operator, not the Laplace–Beltrami operator of a cone. For `m = 1` the regular solution goes as `r`, and on this grid the peak sits at radius `1.17`. The same grid does not show the `m = 0` contrast: a Dirichlet condition on `u = √r f` suppresses the axis sample even when the continuum solution `J_0` is largest there. The continuum fact is that `J_0(0) = 1`. This checker does not demonstrate it.

## Where a uniform shadow lights the cone

Separate functional: the linear illumination of surface radius `σ` by a uniform density of intervals. The integrand is symmetric under `σ → 1-σ`, and the two halves of the computed profile agree to `10⁻¹⁴`. The peak is at `σ = 1/2` by that symmetry. A grid argmax of `0.502` is the tie between two equal bins. It is not a shift toward the rim, and it says nothing about where a nonlinear resting state peaks. Track 5 shows that the store-and-reply sending peak stays on the apex band.

## Zel'dovich, reduced to a damper

A wave `e^{-iωt}` on a string `x < 0`, wavenumber `k = ω`, meets a damper at `x = 0`. The boundary condition that produces the reflection below is `ψ' = +i γ (ω - mΩ) ψ`. The condition with a minus sign in front of `i` produces the reciprocal reflection `(1+β)/(1-β)` and the wrong sign for an ordinary damper. With the plus sign,

`R = (1 - β)/(1 + β)`, `β = γ (ω - mΩ)/ω`.

Then `1 - |R|² = 4β/(1+β)²` whenever the expression is defined. With `γ = 0.7` and `m = 1`:

| `ω` | `mΩ` | `R` | absorbed fraction |
|---|---|---|---|
| 1.2 | 0.4 | 0.364 | +0.868 |
| 0.5 | 0.4 | 0.754 | +0.431 |
| 0.4 | 0.4 | 1 | 0 |
| 0.5 | 0.8 | 2.448 | -4.994 |
| 0.3 | 1.0 | -4.158 | -16.29 |
| 2.0 | 0.2 | 0.227 | +0.948 |

Absorption in the lab frame is positive when `ω > mΩ`, zero on the line, and negative when `ω < mΩ`. Negative absorption is the string gaining energy from the damper: the superradiant side. The threshold is exact for this boundary condition. It was not coupled to the cone's gain scan, and the numbers above are not the `2.9` least-gain threshold. Whether that scan's switch is this inequality is open.

## What the geometry suggests, without being adopted

The centrifugal zero at `r = 0` and the harmonic 1-cochain around a puncture (Track 1) point at the same place: the apex is where a winding cannot sit, and where a loop around the missing point is topologically allowed. Making that the content of W-099 would be an adoption. It is not made here.

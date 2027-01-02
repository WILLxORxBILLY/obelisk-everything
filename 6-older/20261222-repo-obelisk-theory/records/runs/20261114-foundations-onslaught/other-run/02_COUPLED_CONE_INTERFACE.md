# Track 2. The cone interface as a layer, and what reflection does by itself

Candidate constitutive closures. W-095 remains an open conjecture: whatever the cone does not reflect, it absorbs, and absorbed energy is work on the interior. The calculations test stated closures. They do not integrate that sentence into the approved text.

Checker: `track2_verify.py`.

## The layer

The squared wavenumber

`k²(z) = (k_in² + k_out²)/2 + (k_out² - k_in²)/2 · tanh(z / (2L))`

is the Epstein layer with scale `m = 1/L`. The magnitude of the reflection coefficient is

`|R| = |sinh(π L (k_in - k_out)) / sinh(π L (k_in + k_out))|`.

A right-going Helmholtz integration from a pure transmitted wave, decomposed on the incoming side, reproduces this magnitude with relative error `3.4×10⁻⁸` at `(k_in, k_out, L) = (1.6, 1.0, 0.35)` and `1.3×10⁻¹⁴` at `(1.4, 0.8, 0.15)`. The flux identity `k_in(|A|² - |B|²) = k_out` holds at `10⁻¹⁴` relative to `|A|²`. For a lossless layer the absorbed fraction in the wave channel is `0`, and `R_power + T_power = 1` with `R_power = |R|²` and `T_power = (k_out/k_in)|T|²`.

As `L → 0` the formula tends to the Fresnel step `|(k_in-k_out)/(k_in+k_out)|`. At `k_in = 1.7`, `k_out = 0.9`, `L = 10⁻⁴`, the two agree within `10⁻³`. A thicker layer reflects less: `|R|` at `L = 2` is below `|R|` at `L = 0.2`, which sits at or under the Fresnel value.

## The sign

Let `u = π L`, `δ = k_in - k_out`, `σ = k_in + k_out`, and `r = sinh(u δ)/sinh(u σ)`, so `ρ = r²` when `δ > 0`. Differentiating in `k_in` gives

`∂r/∂k_in = u sinh(u σ - u δ) / sinh(u σ)² = u sinh(2 u k_out) / sinh(u σ)²`.

For `k_out > 0` and `L > 0` this is positive, and so is `∂ρ/∂k_in = 2 r ∂r/∂k_in`. Finite differences on `ρ` agree to a relative `10⁻⁴` on the four samples `(1.4,1,0.3)`, `(2,0.5,0.8)`, `(1.1,1,2)`, `(3,2.5,0.05)`.

If instead the interior wavenumber is the smaller one, increasing it toward the exterior wavenumber lowers `|R|`. The throttling sign `∂R/∂E_in > 0` holds when absorbed work increases the mismatch, and it reverses when absorbed work closes the mismatch. W-095 does not choose between those two.

## Self-limiting balance, with a linear leak

Closure under test, named as a closure:

- `k_in(E) = k_out + E` with `k_out = 1`, so mismatch grows with stored work.
- `L = 0.02`, near the sharp-layer regime.
- Of the non-reflected flux, a fraction `α = 1/2` is taken as structural work and the rest is transmitted: `R_power = ρ`, `A = α(1-ρ)`, `T = (1-α)(1-ρ)`. These three sum to `1` by arithmetic. The `A` here is not ohmic loss inside the Epstein solution. The Epstein solution itself is lossless. `A` is the split of the transmitted channel into work, which is the candidate reading of the surface sentence.
- `dE/dt = A · I - γ E` with `I = 1`, `γ = 0.2`.

Because `∂ρ/∂E > 0`, the right-hand side is strictly decreasing in `E` on the grid that was checked, positive at `E = 0` and negative at large `E`. There is one root: `E* ≈ 1.912`, `ρ* ≈ 0.235`, so `R ≈ 0.235`, `T ≈ 0.382`, `A ≈ 0.382`. The derivative of the balance at the root is `-α I ρ' - γ ≈ -0.262 < 0`, so the root is linearly stable. If `ρ` were held at `0`, the same leak would put the root at `α I / γ = 2.5`. Reflection moves it from `2.5` to `1.912`. The linear leak does most of the bounding. There is no `storeRate` cap. There is a leak.

A sweep that carries `E` from one incident flux to the next, rather than re-solving a single-valued root, has loop area `-0.538` on a fast sweep and `-0.076` when the sweep is eight times slower. The area falls with the rate. It is lag on a unique branch. Comparing two evaluations of the same root function would have returned area `0` for a bistable closure as well, so that comparison is not the test.

## Where hysteresis actually appears

The triangle sweep of `m' = -m³ + m + h` has area `-1.715` at duration `400` and `-1.587` at duration `1600`. The convex law `m' = -m + h` has area `-0.0106` and `-0.0026` at those durations: it falls when the sweep slows, which is lag. The cubic loop does not. Below the spinodal that cubic loop disappears. So a nonconvex on-site potential is one way to get a rate-independent loop.

It is not the only way. The closure `k_in = k_out + 30/(1+E⁸)`, which closes the mismatch as stored work grows, changes the sign of the energy balance three times on `(0, 4)` and, when `E` is carried through a sweep, has loop area `-2.00`. No nonconvex on-site potential is in that equation. `∂ρ/∂k_in > 0` does not by itself produce that loop. A closure whose stored work decreases the mismatch can.

## The interface is a projection, and that is not a fusion rule

On `n = 4` the explicit kernel basis has `6` vectors and the diagonal places span a `4`-dimensional kept sector. Subtracting the kernel part of a vector does not change its shadow, doing it twice changes nothing further, and the result is not the original vector. The map is idempotent, with eigenvalues `0` (multiplicity `6`) and `1` (multiplicity `4`). It projects onto the diagonal places along the kernel. The angular weights make it oblique, so it is not the orthogonal projector onto the complement of the kernel. Applying it recovers the band data and deletes the kernel. It does not restore the exterior field.

Archive turn 14 records the Ising duality defect `D ⊗ D = 1 ⊕ η`, whose quantum dimensions satisfy `(√2)² = 1 + 1`. That arithmetic identity holds. It is not the projection above. One sector here is annihilated. In the fusion rule both sectors on the right-hand side are symmetry objects. The exterior field is a non-invertible image of itself under this landing, in the linear-algebra sense that the landing has no left inverse. It has not been shown to be a non-invertible topological defect of a quantum field theory, and the geometric mirror in `ConeMirror.lean` is an involution, which is invertible.

## What was not built

A full 2D axisymmetric telegrapher across the diagonal `r = 1-h`, and a Navier–Stokes–Korteweg or Gross–Pitaevskii evolution of a self-formed `tanh` layer, are not in the checker. The layer here is prescribed. Its thickness and the two wavenumbers are inputs, then, in the closure, functions of `E`. A self-formed layer would be a further model, and this note does not pretend to have integrated one.

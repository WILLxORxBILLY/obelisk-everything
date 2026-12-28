# Executive note

Candidate mathematics only. Nothing here is adopted theory, and nothing in `/Users/will/Developer/obelisk` was written. Every number below is produced by the scripts in this directory. Where a hoped-for claim failed the script, the failure is the result.

## What is actually proved

The 90° shadow of an exterior point `(r, h)` is the cone-surface interval `[1-h, r]`, not two samples. Uniform angle across that right angle pushes forward with density

`λ(σ) = (r + h - 1) / [(r - σ)² + (σ - (1 - h))²]`

on the open interval, and the integral of `λ` is `π/2` (Riemann sum error about `2×10⁻⁴` on 4000 panels). The endpoints recover `(r, h)`, so a single source is not hidden from its own shadow.

On the `n`-band exterior triangle both landings have rank `n` and kernel dimension `n(n-1)/2`. At `n = 8` they share `22` of those `28` dimensions. Adjacent bands carry the same weights, so those kernel vectors coincide. Each kernel has `6` private directions. Data processing for any stochastic map still applies to the angular landing. The product-projection identities do not. A kernel vector on exterior places alone changes one plaquette increment by `1.5` and leaves the shadow at `0`. A supplied band source fed back through the round trip reaches norm `0.738` by tick 10, against `0.375` for ten equal kicks with no feedback.

`d² = 0` and the lattice rule are not the same statement. The circulation of any vertex gradient around a square is `0`. The mixed difference `rectInc` is not. `rectInc(i·j) = 1`, while every split field `F(i)+G(j)` has `rectInc = 0`. On a discrete annulus (the punctured cone's topology, Euler characteristic `0`) the harmonic 1-cochain space is 1-dimensional. On a contractible rectangle it is `0`.

The Epstein magnitude

`|R| = |sinh(π L (k_in - k_out)) / sinh(π L (k_in + k_out))|`

matches a Helmholtz integration through the `tanh` layer to a relative error of `3×10⁻⁸` and `1×10⁻¹⁴` on the two tested layers, and the discrete flux residual `k_in(1-|R|²) - k_out|T|²` is `10⁻¹⁴`. For `k_in > k_out > 0` and `L > 0`,

`∂ρ/∂k_in = 2 r · π L · sinh(2 π L k_out) / sinh(π L (k_in+k_out))²`

with `ρ = r²` and `r > 0`, so the derivative is positive. Raising the smaller wavenumber toward a match lowers `|R|`. The sign that throttles absorption is the sign of a constitutive choice: absorbed work must push the two wavenumbers apart. The approved surface sentence (W-095) does not say which way the interior moves the wavenumber.

Under the mismatch-increasing closure there is one stable root, `E* ≈ 1.912`, `ρ* ≈ 0.235`, slope `-0.262`. With reflection held at zero the same leak would sit at `2.5`. A carried sweep of this closure has lag area `-0.538` when fast and `-0.076` when eight times slower. The gap-closing closure `k_in = k_out + 30/(1+E⁸)` changes sign three times and has carried loop area `-2.00`, with no nonconvex on-site potential. The cubic on-site loop stays near `-1.6` when slowed. The convex loop falls from `-0.0106` to `-0.0026`.

The Gaussian integrals match `T = 3√π/8` and `V = √π/(4·2^{3/2})`. With a factor one half on the gradient, the scaling derivative is `-0.802`. That is one profile, not a proof of Derrick's theorem. The winding-1 well is a different problem, a linear operator in a fixed well: `E ≈ -3.533`, tail slope `-1.883` against `-κ = -1.880`, peak radius `1.17`. This grid does not show a winding-0 profile peaking on the axis.

The reflection `R = (1-β)/(1+β)` solves `ψ' = +i γ(ω - mΩ) ψ`. The absorbed fraction `4β/(1+β)²` has the sign of `ω - mΩ`, including the row `ω = 0.5`, `mΩ = 0.8`, where `R = 2.45` and the absorbed fraction is `-4.99`. It is a switch of this damper. It is not shown to be the cone's gain threshold.

Mean coupling and the holonomy scalar `C = 1 - cos Φ` depend on disjoint arguments, so their cross derivatives are zero. The pairs `(J, C) = (3, 1.999)` and `(3, 0)` both occur. That does not make either number activation. W-082 sets aside effort, resources, and capacity, and a coupling is capacity-like. W-055 keeps the value given from outside. Computing it from a triangle of cells is the computation that ruling excludes.

A target potential returns the field as `e^{-t}` (Euler error `0.004` at `t = 1.4`). Squared distance falls from `5.24` to `0.314`; the `L²` distance falls from `2.29` to `0.56`. A disturbance of `0.8` decays the same way. Positions are not variables of the state. W-054 still says an agent moves cells. This flow is one open reading of that verb, not a decision of it.

An Allen–Cahn sweep above the spinodal (`0.55` against `0.385`) has loop area `-1.757` with coupling and `-1.754` without it. The wall count ends at `0`. The loop is one-site bistability. Below the spinodal, amplitude `0.3`, the area is `-0.263` only when a wall and the coupling are both present, and a sweep four times slower changes that area to `+0.034`. It is a rate-dependent transient. It is not stable interface memory. An earlier sentence in this note that put the branch on the interface is withdrawn.

If the place update is any function of the round trip `Sᵀ S`, the band image `A = S e` is an autonomous Markov state. Two place-fields that differ by a kernel vector have identical `A` for 12 further steps. The kernel coefficient is predictively irrelevant for every surface observable.

## What was not proved

Replacing the two-point weights by the angular profile inside the existing store-and-reply scan does not reproduce the other session's Shadow numbers. The two-point scan at `n = 4` returns least gain `3.3409`. The angular values at `n = 4, 6, 8` are `3.307`, `3.271`, `3.256`, with the sending peak on band `0`. That range of `n` is too small to discuss `2.95`: the two-point family itself is dark at `2.95` and lit at `3.0` when `n = 16`. The angular substitution is dark at `3.15` and lit at `3.25` for `n = 12` and `n = 16`, and dark at `3.2` and lit at `3.3` for `n = 24`, still with the sending peak on band `0`. The linear illumination is symmetric under `σ → 1-σ`, so its peak is at `1/2`. A grid argmax of `0.502` is a tie. That functional is not the nonlinear resting state.

Three noisy readings of one pitchfork trajectory, passed through a sigmoid, are largest at the lowest gain on the grid (`γ = -0.5`), not at the bifurcation. That is one state read three times, not a disagreement between coarse-grainings. Subcritical linear variance `σ²/(2|γ-1|)` does rise as `γ` approaches `1` from below (`0.102`, `0.204`, `0.408` at the noise used). Unconditional stationary variance about `0` keeps rising through `γ = 2`, because the two wells move apart. A finite-time sample variance peaked at `γ = 1.4` and then collapsed at `γ = 2` because the trajectory stayed in one well. None of these is a spike pinned at `2.95`.

The shadow projection is idempotent and oblique: eigenvalues `0` with multiplicity `n(n-1)/2` and `1` with multiplicity `n`. It is not the orthogonal projector, and it is not the Ising fusion rule. The cone interface has not been shown to be a non-invertible duality defect.

## Status

| Track | Script | Exit |
|---|---|---|
| 1 kernel, curl, Hodge | `track1_verify.py` | pass |
| 2 Epstein, feedback, hysteresis contrast | `track2_verify.py` | pass |
| 3 Derrick, vortex, Zel'dovich sign | `track3_verify.py` | pass |
| 4 orthogonality, return after a disturbance, corrected hysteresis controls | `track4_verify.py` | pass, after the interface claim was withdrawn |
| 5 sufficiency, and the claims that failed | `track5_verify.py` | pass, with the failures recorded as findings |

# Track 1. Discrete exterior calculus, the shadow kernel, and the round trip

Candidate encoding. Adopts nothing. Checker: `track1_verify.py`.

The lattice rule in `WaveOnLattice.lean` says `φ(i+1,j+1) = φ(i+1,j) + φ(i,j+1) - φ(i,j)`. `CheckWavesInsideCone.lean` writes the same stencil as the rectangle increment

`rectInc φ i j i' j' = φ(i',j') - φ(i',j) - φ(i,j') + φ(i,j)`,

the `(+,-,-,+)` pattern named in the 2026-11-12 note. That stencil is the discrete mixed difference. It is not the identity `d² = 0`.

## Two different statements

Let `α = dφ` be the edge differences of a vertex field. Around a unit square the circulation of `α` is

`(φ_{i+1,j}-φ_{i,j}) + (φ_{i+1,j+1}-φ_{i+1,j}) - (φ_{i+1,j+1}-φ_{i,j+1}) - (φ_{i,j+1}-φ_{i,j})`.

Every term cancels. On 20 random fields and every square of a 4×4 patch the residual was below `10⁻¹²`. That is `d₁ ∘ d₀ = 0`. It holds for every vertex field, including fields that are not split.

`rectInc` on the same square equals `1` for `φ = i·j`, and the mean absolute value on the random sample was not zero. A field `F(i)+G(j)` has `rectInc = 0` on every square tested from `-3` to `3`. So the lattice rule is the extra condition that the mixed difference vanishes, which by the Lean theorem `latticeRule_iff_split` is the split into a row part and a column part. Archive turn 13's `d² = 0` is the cancellation above. Both are true. They are not the same sentence.

## Hodge on the punctured complex

An annulus built as two `n`-cycles joined by radial edges has `V = 2n`, `E = 3n`, `F = n`, Euler characteristic `0`. The stacked matrix of `d₁` and `d₀ᵀ` has nullity `1` at `n = 6`: one harmonic 1-cochain. A contractible `3×3` vertex grid has harmonic nullity `0`, and `d₁ d₀ = 0` there as well. The harmonic mode is the circulation around the hole. It is the discrete counterpart of a loop around the apex that is neither a gradient nor a plaquette coboundary. W-099's punctured cone is the geometric picture this complex copies. The calculation does not adopt that wording as a theorem about activation or about the field.

## The shadow operator

Cast geometry already has the strip between the two landing points: down lands at radius `r` and height `1-r`, across lands at radius `1-h` and height `h`, and for an exterior point `1-h ≤ r`. The shadow used here is the whole interval of surface radius `[1-h, r]`, with measure the pushforward of uniform angle on the right angle between the horizontal ray and the vertical ray.

A ray from `(r, h)` at angle `θ` from the horizontal, into the quadrant of decreasing `r` and decreasing `h`, hits the surface at

`σ(θ) = r - δ cos θ / (cos θ + sin θ)`, `δ = r + h - 1`.

Then `θ = arctan((σ - (1-h))/(r - σ))` and

`dθ/dσ = δ / [(r-σ)² + (σ-(1-h))²]`.

At the endpoints the density tends to `1/δ`. At the midpoint it equals `2/δ`. A 4000-panel sum from `0.2` to `0.7` equals `π/2` within `2×10⁻³`. The support determines the source: left endpoint `1-h`, right endpoint `r`. One exterior point has no null direction in the map from points to intervals.

## Exact kernel on the band lattice

Places are the exterior triangle `(i, j)` with `0 ≤ j ≤ i < n`, the same index convention as `least_gain.py`: `i` is the down-arm band, `j` the across-arm band. Bands run from the apex side (`k = 0`) to the rim.

On the cone, place `(i, i)` lands as the unit vector `e_i`. Those `n` columns already span the band space, so the landing has rank `n` for any weights that do this, including both the two-point split and the angular shadow. With `P = n(n+1)/2` places,

`dim ker = P - n = n(n-1)/2`.

Checked for `n = 2,…,8`. An explicit basis: for each `i > j`,

`v^{(i,j)} = e_{(i,j)} - Σ_{k=j}^{i} w_k e_{(k,k)}`,

where `w` is that place's landing profile, normalized to sum to `1`. Each such vector is killed by the landing (residual under `10⁻⁹`), the off-diagonal pivots are `1` and do not overlap, and there are exactly `P-n` of them.

The sampled angular weights on adjacent bands are exactly `(1/2, 1/2)`, the same as the equal two-point split, so those kernel vectors coincide. At `n = 8` the two kernels share `22` of their `28` dimensions. Each has `6` private directions, which is `n - 2`. The two-point basis vector on `(7, 0)` has shadow norm `0.682` under these sampled weights. The dimension is the same. Most of the subspace is the same. The private directions are the places whose landing interval covers an intermediate band.

The weights are samples of `dθ/dσ` at band centres, renormalized to sum to `1`. They are not the integral of that density over each band. The kernel dimension does not depend on that difference. The norm `0.682` does.

`HiddenInformation.lean` has two kinds of result. `relEnt_push_le` is data processing for any finite stochastic map. The angular landing, nonnegative and summing to `1` on each place, is such a map, so that inequality applies to it. The Pythagorean identity and the product-projection results are about the out-and-back factorization into two arms. Those do not transfer to a profile that charges the bands in between.

## Curl versus landing, and the minimal mix

On the square with corners `(0,0), (1,0), (1,1), (0,1)` and values `(+1,-1,+1,-1)`, `rectInc = 4`. Setting the off-triangle corner `(0,1)` to `3` changes that increment to `0`. The landing does not read that corner, so the unchanged shadow is true by construction. A case that is not vacuous: the shadow kernel vector on place `(2,1)`, whose four neighbouring corners `(1,0), (2,0), (2,1), (1,1)` all lie in the exterior triangle, has rectangle increment `1.5` and shadow `0`. Curl the landing cannot see already lives in the exterior kernel.

The unmixed round trip is the adjoint. `Sᵀ S v = 0` for every explicit kernel vector (checked at `n = 5`).

One encoding that writes a source back is

`e ← e + ε Sᵀ (S e + α c B)`,

with `B` chosen, not derived. It is linear in `c` (doubling ratio `2`). With `ε = 0.05` the first tick has norm `0.0375`. Ten equal kicks with no feedback would reach `0.375`. The feedback through `Sᵀ S` reaches `0.738` by tick 10. That is amplification of a supplied source, not a proof that this mix is minimal, and not a proof that an interior curl must be stored as a separate scalar.

## What this does not say

It does not say the harmonic annulus mode is activation, a law of motion, or the content of W-099. It does not compute the continuous integral operator's kernel on `L²` of the exterior triangle beyond the atomic measures sitting on the band lattice, where the kernel is exactly the span written above.

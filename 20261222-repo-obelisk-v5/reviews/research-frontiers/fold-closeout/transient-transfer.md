# A transient that distinguishes the sealed cone from its folded heat model

At revision `48e62f5`, a balanced write and one signed pooled read at diffusion time (1/32) gave (+0.00312004) on the 256-bin equal-half cone. The nominal folded table gave (+0.00000390). The integrated-area convention gave (+0.00311918) and (+0.00000378). The plateau is zero on the cone because each sealed half starts with zero net perturbation.

## Instrument and design

The coordinates are radius and depth on the unit square. A signed drive denotes a small temperature perturbation around a uniform baseline. The detector computes a signed weighted spatial average. All patterns are invariant under swapping the coordinates, so the source and detector use the same pair address for both sites. The volume-weighted norms of write and read are both one. The assumed error is 0.001 per normalized scalar reading. A gap above 0.002 separates the two bounded-error reading intervals.

For integers i and j, use the symmetric sum of the cosine products of radius frequency i and depth frequency j and the transposed pair. A repeated-frequency pair uses just one product. See [the frozen coefficients](mode_frozen.json). The write uses frequencies 1, 3 and 5, and the receiver uses 0, 2 and 4. All write functions have zero global volume integral on either cone. The coefficient of the (1,1) term is adjusted from site volumes alone to set the exterior integral to zero, which also zeros the interior integral. Both patterns are then normalized. The finest equal-half adjustment in that coefficient was 0.00207933. All other relative coefficients and the read time were frozen before evaluation. The protocol grants the same signed spatial control to each host. Error of the physical patterned actuator and receiver requires separate measurement.

The depth-uniform cylinder preserves depth cosine frequency, so the return vanishes for every constant diffusivity. The same conclusion extends to aligned diagonal axial and radial conductivities and heat capacity varying only with radius, with reflecting axial ends. Each uniform flat triangular half implements reflections of the symmetric square modes. Its heat flow also gives zero transfer for every pair of constant half diffusivities and constant half capacity scales. The exact single-field folded table retains the sealed cone's pooled masses and conductances. Its unit-rate generator is the compressed microscopic generator on pair-address fields. A time-homogeneous linear model using just that full coarse state and matching its complete initial generator has the same propagator as the table.

## Design, holdout and stress test

The first cosine pair gave 0.00027229 at the primary time on 128 bins, below the assumed error. For the second test a deterministic search on 32 bins selected write and read coefficients subject to separate compartment balance and zero response of the nominal folded model. Its training return was 0.00311974. The freeze hash was 560d4c6f4447158b330839f8d6d50e93c2019498b3fc87442078789d04213c1e. These are model predictions and mesh and stencil holdouts on a specified material law.

| Bins | Equal-half cone | Equal-half folded | Integrated-area cone | Integrated-area folded |
|---:|---:|---:|---:|---:|
| 64 | 0.003119932 | 0.000002968 | 0.003106062 | 0.000001123 |
| 128 | 0.003120019 | 0.000003710 | 0.003116550 | 0.000003249 |
| 256 | 0.003120043 | 0.000003896 | 0.003119176 | 0.000003781 |

As a subsequent stress test, earlier aperture A data permitted folded diffusivities only within [0.95243, 0.98389] using the early calibration read. A rate of 0.96803 fits both earlier reads. Taking the full early-fit outer interval conservatively gives an upper forecast of −0.00002432 on the finest equal-half test. The resulting gap exceeds 0.003144. Without calibration the folded table can get as high as 0.001626 over rates [0.25,4], so its exclusion under two independent errors of 0.001 uses the earlier calibration. The rate bounds enclose the continuous interval by spectral interpolation in log diffusivity. The magnitude of the second derivative is bounded by 1 for unit-norm patterns. Truncation of the Chebyshev heat expansion costs less than 1e-13 in exact arithmetic, and direct dense exponentiation cross-checked the 16-bin outputs of the four hosts within 1e-12.

The previous A and B windows deposit exterior and interior amounts proportional to (11,5) and (7,1) respectively. Their determinant is nonzero. A single simultaneous linear combination of those two window writes has zero heat in both compartments only for the zero drive. The new test uses a larger set of smooth spatial patterns. The finite results distinguish the specified dynamic models. Graded two-sheet materials reproducing the microscopic volumes and conductances remain observationally equivalent, and one response supplies no general count of observable hidden modes.

## Replay

Use Python with NumPy and SciPy and the pinned checkout configured in the [earlier replay](folding_forecast.py). From this directory these commands write new result files.

```sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
python -B transient_mode.py > pilot-replay.json
python -B mode_holdout.py train > freeze-replay.json
python -B mode_holdout.py score mode_frozen.json 560d4c6f4447158b330839f8d6d50e93c2019498b3fc87442078789d04213c1e > holdout-replay.json
python -B mode_clock.py > clock-replay.json
python -B mode_calibrated.py > calibration-replay.json
```

[First pattern](transient_mode.json) · [Mesh and stencil holdout](mode_scores.json) · [Free diffusivity sweep](mode_clock.json) · [Previously calibrated diffusivity](mode_calibrated.json)

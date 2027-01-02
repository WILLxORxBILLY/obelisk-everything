# Same-generator point pads

[Forecast and scoring rule](point-pad-forecast.md) · [All runs](point-pad-readings.csv) · [Replay](point_pads.py) · [Registered exterior follow-ups](point-pad-followups.md)

## Results

All values are fitted floats under the frozen two-exponent procedure. The mesh columns report the leading fitted exponent. Read fit residuals and second fitted exponents are in the CSV.

| Host, sheet, area convention | Reference | 512 | 1024 | 2048 | Mesh changes shrink | 5% band at 2048 |
|---|---:|---:|---:|---:|---|---|
| 40-E-half | 0.749494 | 0.769094 | 0.769877 | 0.770008 | yes | in band |
| 40-E-area | 0.749494 | 0.767019 | 0.769304 | 0.769855 | yes | in band |
| 40-I-half | 2.275396 | 2.278091 | 2.278197 | 2.278204 | yes | in band |
| 40-I-area | 2.275396 | 2.277969 | 2.278165 | 2.278195 | yes | in band |
| 45-E-half | 0.721788 | 0.745225 | 0.745882 | 0.745962 | yes | in band |
| 45-E-area | 0.721788 | 0.742893 | 0.745233 | 0.745788 | yes | in band |
| 45-I-half | 2.000000 | 2.005034 | 2.004880 | 2.004806 | yes | in band |
| 45-I-area | 2.000000 | 2.005033 | 2.004880 | 2.004806 | yes | in band |
| 50-E-half | 0.698036 | 0.723450 | 0.724017 | 0.724057 | yes | in band |
| 50-E-area | 0.698036 | 0.720728 | 0.723253 | 0.723850 | yes | in band |
| 50-I-half | 1.783375 | 1.790926 | 1.790639 | 1.790517 | yes | in band |
| 50-I-area | 1.783375 | 1.791032 | 1.790667 | 1.790524 | yes | in band |
| cylinder | 1.000000 | 1.024835 | 1.024347 | 1.024112 | yes | in band |
| flat | 4.000000 | 3.992032 | 3.998690 | 3.999695 | yes | in band |

14/14 finest-mesh rows pass the 5% band. The maximum relative omission bound was 0.000499, requiring up to sector m=11. The maximum reported linear residual was 4.14e-12.

The 45° E/half fit of 0.745962 is closest to the 40° reference.

The 45° E/area fit of 0.745788 is closest to the 40° reference.

The 45° I/half fit of 2.004806 is closest to the 45° reference.

The 45° I/area fit of 2.004806 is closest to the 45° reference.

## How the Fourier tail was bounded

In angular units dθ/(2π), a source at θ=0 has coefficient 1 in every complex Fourier mode. Evaluating the mode at θ=0 gives u₀+2∑ₘ≥₁uₘ after pairing ±m. Write Kₘ=K₀+m²W for the stiffness on each ring-weighted host. The diagonal of Kₘ is Dₘ(s)=d(s)+m²W(s), with d(s) the sum of unshunted link weights. For m≥1 the inverse has a positive walk expansion. Every walk from the source to a read at graph distance at least L contains at least L+1 factors of Dₘ⁻¹. With z=maxₛ d(s)/W(s), each factor in the m mode divided by the corresponding factor in mode M≤m is at most (z+M²)/(z+m²).

For a consecutive pair of reads k and k+1, both are at least L=2(n/2−k−1) links from the drive. Because both sector responses are nonnegative, the magnitude of their difference is bounded by the larger response. The omitted angular sum in that difference is therefore bounded by

    2 max(u_M(k), u_M(k+1)) · (π/2) √[(z+M²)/(L+1)].

For the final factor, write m=M+j, use (m²−M²)≥j² and Bernoulli's inequality, and bound the sum of [1+(L+1)j²/(z+M²)]⁻¹ over j≥1 by its integral from zero. The inequality is exact given the exact cutoff Green entries. Here its inputs are computed in double precision. The CSV reports the bound relative to each run's smallest applicable margin through the maximum over all fit-window differences. It also records the maximum linear residual. Neither number is a bound on continuous pad-model error.

On the open cylinder the depth path is diagonalized in the discrete cosine basis. Each depth eigenvalue then gives a radial tridiagonal solve. The axisymmetric solve uses the compensating rim sink and subtracts the ground potential. The cone and flat responses use the existing sparse stiffness and factorization. At n=8, 32 and 64 and m=0, 1, 4 and 12 the cylinder backend agrees with the existing sparse solver within 3×10⁻¹⁴ in its diagonal reads. As a separate tail check, at n=128 the explicitly summed m=9–28 differences on the 45° exterior and 40° interior stay below 0.23% of the bound evaluated at M=8.

Run `python -I -B arena/sectors/point_pads.py` with NumPy and SciPy. Use repeated `--case` or `--size` options to reproduce a subset. The static point source is idealized on both sealed traces and uses the same setpoint family and angular-mean rim extraction as the sector host. The flat meridian has no angular coordinate. The experiment does not establish how a physical cell realizes either drive or read.

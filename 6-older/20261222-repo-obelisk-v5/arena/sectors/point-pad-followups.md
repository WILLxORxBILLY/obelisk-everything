# Exterior point-pad follow-ups

[Forecast registered at 165276d](point-pad-followup-forecast.md) · [Original fits](point-pad-readings.csv)

The original nearest-continuum-reference verdict at 45° remains a fail. At 2048 bins the equal-half exterior fits exceed their references by +0.02051, +0.02417 and +0.02602 at 40°, 45° and 50°. The last equal-half mesh changes are 0.000131, 0.000080 and 0.000039. Adjacent fits remain separated by 0.02405 and 0.02191, much greater than those changes. The follow-ups ask separately whether the estimator produces an offset on a continuum mixture and whether calibrated fits predict held-out angles.

## A. Synthetic sector series

All numbers in this section are floating-point evaluations of a separated continuum series. For x=cos θ on [0,cos β], solve the angular eigenproblem with natural Neumann conditions,

    −[(1−x²) P′]′ + m²/(1−x²) P = ν(ν+1) P.

Normalize each eigenfunction in dx. If the read-to-drive radius ratio is q<1, the Green contribution of a unit source at relative radius a is

    P(cos β)² q^ν a^(−ν−1) / (2ν+1).

This follows by matching the regular branch q^ν and the decaying branch q^(−ν−1) through the unit flux jump. An insulated sphere of relative radius R adds ((ν+1)/ν) R^(−2ν−1) a^ν to the outer radial factor a^(−ν−1), so its derivative vanishes at R. Subtract the ring extraction at a=R in sector zero. The constant angular mode gives a radially constant response below both sources and drops out of adjacent differences. Double the m≥1 terms for the two signs of m at zero azimuth difference. The wall normalization uses the point source and receiver on the same face.

Eigenpairs were evaluated in an orthonormal Legendre basis mapped to the angular interval, with Gaussian quadrature of twice the basis order. The basis order was doubled from 48 to 96, the angular cutoff raised from 14 to 22, and the radial power cutoff raised from 42 to 66. Leading fits agree to the eight displayed decimals. The lowest m=1 angular roots also agree with the tabulated continuum references within 7×10⁻⁷.

| Half-angle | Arena offset, equal halves | Infinite wedge offset | Insulated cap offset | Cap m=1 only offset |
|---|---:|---:|---:|---:|
| 40° | +0.02051 | +0.03144 | +0.02365 | +0.000111 |
| 45° | +0.02417 | +0.03695 | +0.02733 | +0.000018 |
| 50° | +0.02602 | +0.03963 | +0.02883 | −0.000005 |

The primary unbounded-wedge test misses the registered 45° magnitude band [+0.019,+0.029]. The insulated spherical cap lands inside it. The wedge's isolated m=1 fits have absolute offsets below 0.000160. A point mixture can therefore generate an offset of the arena's size through fitting alone, and the size is sensitive to the outer closure. The arena wall is cylindrical. The contributions of that wall and arena discretization remain unresolved.

## B. Held-out angle calibration

The runner wrote four opaque fit rows. The scoring stage saved fit-to-angle predictions before joining the target labels. The interpolation is fixed by the 40°, 45° and 50° calibration fits and uses each area's own anchors.

| Area convention | Target | Frozen fit interval | Observed fit | Predicted angle | Error |
|---|---:|---|---:|---:|---:|
| Equal halves | 42.5° | [0.75598480, 0.75998480] | 0.75760086 | 42.57984° | +0.07984° |
| Equal halves | 47.5° | [0.73300937, 0.73700937] | 0.73485175 | 47.53598° | +0.03598° |
| Integrated area | 42.5° | [0.75582164, 0.75982164] | 0.75743878 | 42.57954° | +0.07954° |
| Integrated area | 47.5° | [0.73281900, 0.73681900] | 0.73466292 | 47.53557° | +0.03557° |

All four fits fall inside the correct preregistered band, outside the other band, and within the 0.5° error threshold. None of the fixed anchors, the slope-blind predictor, the fixed open cylinder or the flat-sheet predictor covers these fits at the registered ±0.002 width. This resolves angle within the two tested interpolations of the declared isotropic sealed family. A connected table with the same exterior stiffness and ports has the same sealed exterior response. Free material pullbacks likewise leave the physical angle unidentified.

# Registered exterior point-pad follow-ups

The original #43 angle verdict stays a fail under the frozen nearest-continuum-reference rule. At 2048 bins the equal-half fits 0.770008, 0.745962 and 0.724057 sit above their references by about +0.0205, +0.0242 and +0.0260. They remain ordered and the last mesh changes are about 10⁻⁴. This motivates a test for bias in fitting an angular mixture and a separate test for recovery after calibration.

## A. Fit a synthetic continuum sector series

Use the Neumann exterior wedge β≤θ≤π/2, unit source angle difference zero, and radial read / drive ratios (k+½)/(n/2+½) at n=2048. Sum the separated, regular-at-A Green series over m and angular eigenmodes, with the exact same two-exponent fitting function and OLS initialization as in #43. The primary comparison uses the unbounded wedge with a compensating axisymmetric ring extraction at radius ratio (n−½)/(n/2+½). A second comparison uses an insulated spherical cap at that same radius, with the ring extraction on it, to probe sensitivity to the downstream boundary. The arena instead has a cylindrical outer wall. Both synthetic closures preserve the angles, local operator, source location and fit window.

Run all three angles, fit the m=1 sector alone as a control, and double spectral order and raise the angular and radial truncations once. Accept numerical stabilization when the leading fits change by less than 10⁻⁵. At 45° a point-mixture offset in [+0.019,+0.029] reproduces the observed +0.0242 at the registered tolerance. An offset of this size in exact continuum data shows that discretization is unnecessary to produce the bias. Smaller or closure-sensitive offsets limit how much of the arena bias the synthetic cases explain. No choice of fit window or estimator will be adjusted after looking at the results.

## B. Predict held-out angles

Use the committed n=2048 exterior fits at 40°, 45° and 50° as the only calibration inputs. Fit-to-angle is monotone piecewise-linear interpolation, separately for each diagonal convention. Freeze ±0.002 fit units around the interpolated predictions at the two held-out midpoint angles (the half-width covers roughly 0.4–0.46°). At n=2048 the frozen bands are

| Midpoint | Equal halves | Integrated area |
|---|---|---|
| 42.5° | [0.75598480, 0.75998480] | [0.75582164, 0.75982164] |
| 47.5° | [0.73300937, 0.73700937] | [0.73281900, 0.73681900] |

Score a row as passing only if its fitted exponent falls in the registered band for its true angle, outside the other midpoint band, and yields an angle within 0.5° of its true value. Run the arena stiffness, source, receiver, mesh, angular cutoff rule and fit unchanged. A runner will save opaque host IDs and fit values, then an independent scoring stage will infer angle from each fit before joining the labels. The midpoint set is known in advance. Neither fit rows nor revealed labels will enter calibration.

Fixed-angle rivals get the same fit budget and ±0.002 bands around their calibration anchors. A slope-blind constant predictor receives all three anchors and predicts their mean for both cases. The fixed open cylinder and flat controls retain their registered exponents and share the same read/drive rule. The angle claim is conditional on the declared isotropic sealed cone family. A free coordinate-pullback material can realize the same normalized operators and ties this test, even with held-out cells. This test does not score timing or physical coupling.

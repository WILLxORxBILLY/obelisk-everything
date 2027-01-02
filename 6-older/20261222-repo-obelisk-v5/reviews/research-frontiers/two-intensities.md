# One more intensity at the locked pre-mixer edge

The second-intensity replay excludes every fixed spatial attenuator on the calibrated drive under the specified error budget. The same test excludes a fixed spatial profile with a freely fitted common power gain at each intensity, shared by both apertures. The reported sensitivity is conditional. No experimental source-repeatability or detector-linearity measurements were supplied.

## Freeze and score

Base `39ebaff`. Keep anonymous buttons 1 and 2, original source order, the right edge of width one, the original bucket detector and the forward-isolated tap before mixing. Keep the original full-drive bypass and enabled readings; remove and reinsert the same edge for the open and masked readings at the new level. From the previous bypass calibration choose the smallest dyadic amplitude for which the local model guarantees the dimmest measured enabled power is at least 0.005 detector units. Half amplitude clears the floor (certified minimum 0.010146); quarter amplitude fails it. Buttons go from (1/2,1/4) to (1/4,1/8). Each input power and the nominal bypass power are scaled by 1/4.

The forecast program reads the bypass calibration and the recorded four readings from the original full drive. Its only source of input-dependent uncertainty information is the bypass observables, and its local prediction uses the declared equal-arm source range and curvature bounds. No half-amplitude enabled trial enters forecast generation. Both hypotheses' prediction intervals were sealed before the scoring run under SHA-256 `915c669c864627a42b91f215c1fe945f4434e8b3b5d521ae6822ff303a00ec47`.

| Intensity | Open bypass | Masked bypass | Open enabled | Masked enabled |
|---|---:|---:|---:|---:|
| Original | 0.659375 | 0.0483125 | 0.38999770996 | 0.03574970049 |
| Quarter power | 0.16484375 | 0.012078125 | 0.12886753265 | 0.01044317464 |

Use S=(M_enabled/U_enabled)_full / (M_enabled/U_enabled)_reduced. Since nominal bypass shape is fixed, its aperture fraction cancels, avoiding the noise of dividing by four additional readings. The two reduced-drive bypass readings are still acquired as scale and mask checks. They both scaled by exactly 1/4 in this simulation.

| Observable | Frozen fixed attenuator | Frozen local saturation | Scored |
|---|---:|---:|---:|
| Reduced open enabled/bypass | [0.56711, 0.61687] | [0.75715, 0.80344] | 0.78175565 |
| Reduced masked enabled/bypass | [0.70918, 0.77209] | [0.83769, 0.88975] | 0.86463542 |
| S, also allowing a free global gain per level | [0.95857, 1.04322] | [1.06025, 1.21052] | 1.13115293 |

Displayed intervals are rounded outward. A fixed attenuator can choose any per-spot transmission compatible with the full drive. Its ideal per-aperture enabled/bypass ratio stays constant. The separate channel predictions require that constancy. For S the rival gets an additional arbitrary common factor at the new intensity, which cancels. It must be common across the two acquisitions at that intensity except for the explicitly bounded drift. A second enabled signal below the brightness gate cannot match the forecast local data. Above the gate the displayed bounds hold.

## Error budget

| Quantity | Treatment |
|---|---|
| Edge spill, unknown static collection gains | Included by inferring brightness fractions from the original open and masked bypass singles and coherent double. Open dim fraction lies in [0.1394, 0.1546], masked dim fraction in [0.8617, 0.9059]. Possible overlap contributes at most 4.33% and 4.46% respectively. Edge registration and spill profile are stable between intensities. |
| Local response | fᵢ(x)=x−κᵢx²/2, with each κᵢ in [0.99,1.01]. The interval calculation allows the endpoint of this range to differ across levels. |
| Source repeatability | Each nonzero local amplitude may vary independently by ±0.25% per exposure and setting around its intended value, with no new illuminated sites. A bound on total launch power alone does not establish this. |
| Gain drift | ±0.2% per acquisition about a fixed calibrated response. |
| Detector departure from linearity | Residual ±0.25% of power per reading across the entire range, after correcting the nominal response. The error can vary independently with incident power. |
| Detector floor | Dark subtraction and remaining additive error ±0.00001 detector units per raw reading. |
| Provenance | Readings, bypass-derived spill intervals, and the scale check were obtained in the simulated fixture. All numerical bounds on curvature, drift, repeatability, detector nonlinearity and additive error are assumptions for a hardware run. |

The multiplicative read/ideal bounds before the additive floor are the products of (1±0.0025)², (1±0.002) and (1±0.0025). The source factor applies to nonnegative power addition with a fixed spatial attenuator. It also bounds f because f is increasing and its amplitude elasticity is at most one on the operating range. A fixed spatial power-collection kernel with nonnegative weights may be included in the static weights. A coherent interferometer in which small input errors can be magnified by cancellation would require a different sensitivity bound.

For a measured power y, invert these bounds and the additive error to enclose its nominal value. In an aperture with nominal bypass readings X,Y,Z for button 1 alone, button 2 alone and their sum, the dim fraction is (X+5Y−Z)/(4Z), and the 3/4-overlap fraction is 9(Z−X−Y)/(4Z). Form their interval enclosure using the raw read bounds. If a source amplitude class is x, its ideal on/bypass power ratio at drive scale t is (1−κtx/2)². Average this over the fractions. The same unknown nominal fractions appear in the high and low intensity averages. Their ratio is linear-fractional in the class weights when the curvature endpoints are fixed, so evaluating the vertices of their feasible polygon gives a rigorous enclosure. Curvature correlation can be relaxed independently in numerator and denominator. With spill and curvature alone the ideal local S is in [1.10607,1.16037]. The final intervals additionally apply the four enabled-reading error factors, using the recorded first-level brightness and the conservative second-level gate.

The **smallest certified interval gap is 0.01704627 in S**, after all the listed errors and including the global-gain rival. An additional absolute error below 0.00852313 in S under either hypothesis preserves separation. Equivalently an additional symmetric relative error below 0.2026% per enabled power is sufficient with all previously priced errors present (use the exact ratio of the interval endpoints). A raw-unit comparison is also possible. At the already recorded full reading the reduced masked/open enabled ratio must be ≥0.08786932 for the fixed-plus-global rival and ≤0.08645662 for local saturation. The local reduced open enabled power is at least 0.12530109. The max-norm distance between the corresponding *two reduced enabled powers* is therefore at least 0.00016271 detector units: divide the ratio gap times this open-power floor by 1.08786933. Leaving the brightness gate costs more. This permits an additional error strictly below 0.00008135 per reduced enabled reading on either side with the original data fixed. These are conservative certified separations, not optimization claims.

## Why the hardware calibration matters

A perfect fixed rival for the first test has per-spot enabled amplitude transmission 1−κᵢxᵢ/2, fixed at the original drive. At half amplitude and with an ideal detector its enabled powers are exactly one quarter of the original enabled powers. Without an independent full-range detector calibration, a single monotone detector can make this fixed rival fit the new readings exactly. Set its response to the identity at all original readings and at the open, selected-edge and preceding rejected-edge bypass singles and doubles at both drive levels. Map the two remaining low-drive enabled inputs as follows.

| Fixed rival's incident power | Reported power |
|---:|---:|
| 0.00893742512 | 0.01044317464 |
| 0.09749942749 | 0.12886753265 |

All anchors are strictly ordered, as checked in exact arithmetic. Piecewise-linear interpolation gives one fixed, increasing response fitting both intensities. Its departures exceed the allowed ±0.25%. The bypass scale check alone cannot rule it out. Likewise the two aggregate bypass channels cannot certify per-mode repeatability where two spots have the same mask transmission.

This test establishes intensity-dependent upstream action along one fixed drive profile under the calibrated nuisance class. A device sensing total power could vary a spatial attenuation pattern to follow the same one-dimensional curve. Other source directions would be needed to distinguish that mechanism. The upstream result is host-independent; the replay additionally checks linear scaling of the fixed rival through all eight downstream hosts. An independent reviewer reproduced the powers, inspected the interval code, and checked the gain and brightness conditions.

Run from the blind-pairing worktree with a fresh output path:

```sh
scratch_dir=$(mktemp -d)
python3 reviews/research-frontiers/two_intensities.py forecast "$scratch_dir/frozen.json"
python3 reviews/research-frontiers/two_intensities.py score "$scratch_dir/frozen.json"
```

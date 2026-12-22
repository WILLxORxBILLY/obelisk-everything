# Frozen forecast for a four-pad mixed return with one anchor

**Conditional on decision 1.** Both sheets are sealed. On each sheet separately, an occupied cell adds a passive spring or conductance between its two point pads. The two sheets do not exchange values or flux. Their contributions can be read separately, or summed with equal positive weights. This is a specified candidate readout law.

The four pad depths in bin-centre units are λ, 3λ, 9λ and a fixed mid-depth. The two radial addresses are pads 1 and 2. I occupies (1,3),(2,4) and II occupies (1,4),(2,3). Both preparations are admissible and have equal radial and vertical totals separately. All pads and the source and return are on one generator. Use one collocated source/receiver dipole, from depth 3/4 to the rim, of unit flux. Both probe depths are independent of λ. A point projected to meridian sectors has all Fourier orders, with weights 1 for m=0 and 2 for positive m at equal azimuth. The common factor 1/(2π) is suppressed on rotational hosts.

Let G be the sealed static Green operator on a sheet and s the probe. Set H_i = (Gs)_i, L_ij = e_i−e_j. Each occupied link adds t L_ij L_ij^T to the stiffness. Define the reading as s^T(K+loads)^−1s, and subtract the two singleton readings and add the empty reading. In the weak-load limit the mixed coefficient after dividing by t² is exactly
`D(A,B) = 2 (L_A^T H) (L_B^T H) (L_A^T G L_B)`.
Take t→0 at fixed λ first. A finite fixed load at ideal points would require self-response normalization and need not obey these powers. The weak-load expression contains only distinct-pad Green interactions and remote responses. A ground choice in sector zero cancels in dipoles. The m=0 sector needs the return at the rim.

For A joining two shrinking pads, the constant mode in H cancels. If ν is the first sourced nonconstant exponent, this factor is O(λ^ν). For B joining one moving pad to the anchor, the factor tends to H(A)−H(anchor). The cross Green pairing includes two source–receiver interactions between distinct shrinking pads. Their difference is O(λ^−1) in three dimensions by apex homogeneity. At a flat wedge the logarithmic common term cancels, leaving O(1). Generically the same leading powers hold for I, II and I−II, subject to checking that their coefficients survive. The I−II coefficient is a difference of distinct products, not fixed by the angular eigenvalues alone. Report cancellations as failures of this forecast.

| Host | Sheet | Leading power | Second power in fit |
|---|---|---:|---:|
| 40° | exterior | −0.250506 | 0.498988 |
| 45° | exterior | −0.278212 | 0.443576 |
| 50° | exterior | −0.301964 | 0.396072 |
| 40° | interior | 1.275396 | 3.090469 |
| 45° | interior | 1 | 2.633239 |
| 50° | interior | 0.783375 | 2.273969 |
| Open cylinder | single sheet | 0 | 1 |
| FlatMeridian | either wedge | 4 | 8 |

The exterior second power is 2ν−1 from the near correction to the anchor factor. The interior second power is ν(m=2)−1, less than 2ν−1 and ν(m=0)−1 at the registered angles. The cylinder has a tie between these two sources of the second power. On a flat wedge an arbitrary reference constant in the logarithmic Green function drops out of the cross pairing. The sum of the two sealed 3D sheets is exterior-led when both leading coefficients survive.

Run n=512,1024,2048. For each n use nine linearly spaced indices k from ceil(n/256) through floor(n/40), rounded to unique integers. Use λ=(k+1/2)/n and the exact aligned centres for 3λ and 9λ. This is a fixed physical window, so the fitted slope need not converge to the exact apex exponent with refinement. Compare m≤2,3,4 and 5 for the point-pad expansion. Require less than 2% maximum disagreement of I−II samples between m≤4 and m≤5 for the truncation check. Use the same probe, geometry and windows on both area conventions, the 40° and 50° slope hosts, the open cylinder and the two flat wedges. For the flat fixture there is no azimuthal order. Use signed, relative-weighted two-power fits with independent amplitudes, profiled over a common power shift ±0.35 from the two tabulated powers. Report a fit as unresolved if the amplitude of the leading power is consistent with zero under the truncation difference, the shift hits its search bound, or reversing the truncation changes the conclusion. Numerical discrimination requires 45° to differ from each rival at the finest grid by more than the sum of each one's 1024→2048 shift and its m≤4 versus m≤5 fit shift. Report even if this fails. Signs and separation are forecasts, not mathematical guarantees of a nonzero coefficient.

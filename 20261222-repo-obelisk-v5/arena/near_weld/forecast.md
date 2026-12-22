# Forecast for near-weld contact discrimination

Frozen before running the jump-contact calculation or the combined test. The earlier local note checked only the delta contact in sectors 1 and 2. Will supplied the jump-contact first-order prediction.

## Model and signs

Use the Euclidean spherical hemisphere with a regular pole, Neumann equator, and a circular interface at half-angle a. In each nonzero angular sector m take the first eigenvalue branch continuing m(m+1) and define d_m = nu_m - m, with nu_m(nu_m + 1) the angular eigenvalue. The delta law has continuous value and derivative jump cY. The resistance law has continuous derivative and value jump cY', with jumps taken as exterior minus interior and c positive. In physical coordinates these laws have strengths c/rho and c rho, respectively.

## Numerical test and failure criteria

Use independent shooting from the pole and equator, with two ODE tolerances. Sweep half-angles 30, 35, 40, 45, 50, 55, 60 degrees and positive c = 0.01, 0.003, 0.001. Compare all three sector shifts to first-order slopes, including the predicted positive sign for delta and negative sign for resistance. At c = 0.001 require relative slope errors below 2%, errors below 0.025 for d2/d1 and d1*d3/d2^2, and decreasing error from c = 0.01 to 0.001 for the three first-order slopes at every angle. Require agreement between tolerances within 2e-8 in each exponent. Welded controls must recover 1, 2, 3 within 2e-8.

Delta predictions: d2/d1 tends to (3/4) sin^2(a), and d1*d3/d2^2 tends to 10/9. Resistance predictions: d2/d1 tends to 3 sin^2(a), and d1*d3/d2^2 tends to 5/8. The target is a conditional classification within these two contact families. A sampled pass does not give an interval certificate. The uniform bound must address continuous angle and strength and state which readout assumptions it needs. The two signs are reported separately because reversing a contact convention reverses its slope but leaves the ratios intact.

## Conductivity contrast extension

Frozen before implementing or running conductivity shooting. The advisory deep review flagged the missing conductivity coupling and supplied its first-order prediction. Use conductivity 1 on the interior cap and κ = 1 + ε on the exterior band. The value is continuous and Y′ on the cap equals κ times Y′ on the band, with derivatives in the same polar direction. The top remains Neumann.

Use the original sectors, angle and strength grid, pole start, root tolerance, both ODE tolerances, and all pass criteria above, with ε in place of c. For ε > 0 the shifts must be negative. Their first-order coefficients are −m sin^(2m)(a) cos(a) / ((2m+1) I_m), where I_m is the integral of sin^(2m+1)(β) on [0, π/2]. Test the limits (3/2) sin²(a) for d2/d1 and 5/6 for d1*d3/d2². The invariant is the geometric mean of the two prior limits. The old two contact rows remain controls and must still pass. The welded exponent controls also apply to conductivity at κ = 1.

At 45° check sector 1 at κ = 1, 10, 100, 1000, 10000 and 1000000. The exponent must decrease strictly, remain above the exterior Neumann-band root, and for κ = 1000000 differ from the published rounded exterior root 0.721788 by less than 5e-6. Compute the limiting band root in the same ODE harness by setting the exterior derivative to zero at the interface, and require it to round to 0.721788 to six decimal places. Require the original 2e-8 agreement between ODE tolerances for every reported exponent, including the band root. These criteria test the specified placement of the contrast, the first-mode branch and its limit; they do not certify a finite strength interval.

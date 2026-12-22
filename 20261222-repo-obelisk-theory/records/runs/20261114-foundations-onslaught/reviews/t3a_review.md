# Review of T3a (what holds a field together; what empties it at A)

Reviewer: independent; did not write any of T3a. Files reviewed: `OUT/work/t3a/T3A_RESULTS.md`, `OUT/work/t3a/t3a_verify.py`.
My files: `OUT/checks/t3a_independent.py` (+ `.out`, 35 s), `OUT/checks/t3a_independent_evo.py` (+ `t3a_evo1.out`, `t3a_evo2.out`, `t3a_evo3.out`, about 2 min in total), `OUT/checks/t3a_make_mutants.py`, `OUT/checks/t3a_mutant_1.py` to `_9.py` (+ `.out`), `OUT/checks/t3a_owner_run.out`.

## Verdict: pass with changes

The mathematics holds up: the stationary states, the core and tail laws, the exponent table, the cap-base peak table, the counterexample and the guide cutoffs all reproduce by other methods. Every time-evolution verdict holds at a different grid, box, time step, perturbation size and shape, run length, and with an absorbing layer. Four statements in the first paragraph and the V3b/V4 text go beyond the evidence or are wrong as worded:
- the "opposite of a vacuum" sentence;
- the r^2 sentence;
- the "exactly when" condition for an empty A;
- the outside region, which is silently not the records' outside part.

Three checks verify nothing: two of my planted errors survive the owner's checks, and a third is caught only indirectly.

## Findings (most severe first)

**F1 (major; V4b, and the last sentence of the first paragraph).** The claim: "under the zero-value surface condition outside the cone with no winding, what crosses the surface grows without bound toward A, the opposite of a vacuum." It is wrong three ways.
- (a) The quantity computed is (du/dn)^2 at the wall. Under a zero-value condition the flux through the wall, Im(conj(u) du/dn), is zero, so nothing crosses the surface.
- (b) The field itself vanishes at A here: nu = 0.463 > 0, so |u|^2 ~ R^0.926 -> 0. By the piece's own V3 criterion ("density at A is zero exactly when the lowest admissible nu is > 0") A is a vacuum in this case.
- (c) The divergence needs nu < 1. That holds only in the owner's "outside" (theta > 45 deg, which includes the whole region above A). In the records' outside part 0 <= D <= r (the wedge between the surface and the plane through A) I get nu = 1.43047 (plane zero slope) or 3.46202 (plane zero value). Then (du/dn)^2 ~ R^0.861 or R^4.924, which tends to 0.

Evidence: `t3a_independent.out` Part B, wedge table (FD Sturm-Liouville, n = 2000 and 4000 agree to 5 decimals).

Correction: "Outside the cone, taking the whole complement including the region above A, with a zero-value surface and no winding, the wall slope squared (du/dn)^2 grows like R^(-1.07) toward A while the field itself vanishes there. In the records' outside part (closed by the plane through A) it tends to 0."

**F2 (major; V3b outside column, V4 outside entries, the 6-of-24 count).** The shared geometry's outside part is 0 <= D <= r <= 1. The owner's outside is theta in (45, 180] deg; the FD box is r <= 1, |h - 1| <= 1, and `fd_mode` admits D < 0. This is not flagged as a departure. In the records' wedge the exponents are different, with the plane condition as an extra free choice:

| m | surface D, plane D | surface D, plane N | surface N, plane D | surface N, plane N |
|---|---|---|---|---|
| 0 | 3.46202 | 1.43047 | 1.69533 | 0 |
| 1 | 3.61178 | 1.69533 | 2.00000 | 0.72179 |
| 2 | 4.03084 | 2.34475 | 2.74315 | 1.77561 |

Effect on the band count:
- With a cap base on this wedge, 3 of 12 cases fall in [1/3, 1/2]; the owner's outside gives 2 of 12.
- Mutant 9 cuts the owner's FD outside to D >= 0 with a zero-value plane. Its flat/box count becomes 8 of 24, not 6.

Correction: state the region used. Either recompute the outside results on 0 <= D <= r with a stated plane condition, or label them "full complement of the cone, not the records' outside part".

**F3 (major; V3b paragraph "Which hypotheses force W-099's strict vacuum at A", and the wording the brief asks about).** The piece says "the density at A is zero exactly when ... (i) the winding m is not 0 ... or (ii) the surface condition is zero value". This is true only for the lowest mode, and only in the owner's two regions. Counterexamples:
- (a) Records' outside wedge, m = 0, zero-slope surface, zero-value plane D = 0: nu = 1.69533 > 0. A is empty with no winding and no zero-value surface.
- (b) Any field with no level angular component also empties A. One example is the second m = 0 zero-slope angular mode, nu = 4.405329 inside and 1.245077 outside; my series confirms both as the next roots. Mode choice is then a third hypothesis.

So "follows only if we assume winding, or a zero-value surface" is too narrow a list. Correction: "In this wave-and-wall picture, A is empty for the lowest mode if and only if m != 0 or some boundary through A carries a zero-value condition (the cone surface, or in the records' outside part also the plane through A). It is also empty for any field chosen without the level angular component. The geometry alone (m = 0, zero slope on every boundary through A) leaves the field level at A." The rest of that paragraph stands: winding empties the whole axis, and "nothing moves into A" does not distinguish modes.

**F4 (major; first paragraph, the sentence correcting the brief's C^1 claim).** "A C^1 field with winding 3 can vanish only like r^2" is false as worded. The counterexample (x + iy)^3/r is valid; I confirmed C^1, winding 3.000000 and |psi|/r^3 = 1/r. But r^(1+e) exp(3 i phi) is C^1 for every e > 0: its gradient is homogeneous of degree e and tends to 0, while |psi| = o(r) gives derivative 0 at the origin. My check: r^1.1 exp(3i phi) has max |grad| of 1.89, 1.50 and 1.19 at r = 1e-2, 1e-3 and 1e-4 (falling like r^0.1), and |psi|/r^2 = 3981 at r = 1e-4. V3a's "C^1 gives O(r)" is true but not sharp; the sharp statement is o(r).

Correction: "C^1 forces only |psi| = o(r) on the axis, whatever |m| is (r^(1+e) e^(3 i phi) is C^1 for every e > 0). The r^|m| law needs |m| derivatives or an equation such as a second-order elliptic one."

**F5 (minor; first paragraph, Derrick).** "A still, timeless field in two or more dimensions cannot hold together" drops two qualifications. At n = 2 the conclusion (U = 0 means vacuum) needs V >= 0, which the V1 text states and the headline omits. At n >= 3, stationary points exist but are unstable to rescaling. Correction: "with a non-negative potential, cannot exist at n = 2, and is unstable to shrinking or swelling at n >= 3."

**F6 (minor; V2c and the first paragraph).** "Without saturation, the wound state collapses within a few time units." This was tested at beta = 0.5 only, and the time scales like 1/beta. In my runs (own code, pure cubic, m = 1) the peak passed 4x at:
- t = 2.0 for beta = 1;
- t = 8.0 for beta = 0.25;
- t = 14.0 for beta = 0.25 with a 0.1% cos 2 phi perturbation and no noise.

The verdict itself (collapse) is robust. Correction: "within a few multiples of 1/beta".

**F7 (minor; first paragraph, item 2).** "What binds is a conserved amount ... together with a self-interaction that attracts ... and saturates" is shown for this one equation (Pohozaev identity plus the runs). The piece's own table lists other escapes (gauge fields, higher derivatives) that are not tested. Correction: "In this equation, what binds is ...".

**F8 (minor; checks that verify less than they say).**
- (a) The cap-base peak table and the "6 of 24" count are not tested against anything independent. In mutant 3 the zero-value surface quantity changes from J^2/x^3 to J^2/x^2, and the cap peaks move (in D m = 0: 0.508 -> 0.570; out D m = 1: 0.237 -> 0.400). All 12 checks of that run still pass, and the count stays 6 by coincidence. My independent computation confirms the owner's actual numbers, so the table is right, but the script does not show it.
- (b) The V5-m0 tolerance (5% x (V/0.5)^2 + 1%) does not pin the constant: replacing exp(1/4 - gamma) by exp(0.30 - gamma) passes (mutant 4). My independent check confirms 3.57%, 0.59% and 0.26%, so the stated formula is right.
- (c) V3-NU-N0 evaluates P' at nu = 1e-12, where P = 1 trivially, so it cannot fail. V3-NU-N0, V3-NU-POS and V3-NEG-GEOM all pass when the m = 0 zero-slope exponent is set to 0.3 (mutant 7); only V3-FD-EXP catches that.
- (d) V4-NEG-OUT-D0 checks the small-argument power of J_(nu+1/2), not the physics.
- (e) The count is resolution-sensitive. Two flat-base entries, 0.494 (inside, zero slope, m = 1, counted in band) and 0.512 (inside, zero value, m = 1, counted out), lie within one and two grid cells (h = 1/160 = 0.00625; argmax quantised to h) of the band edge 0.5. The owner's own two-grid change is 0.0063. The count is uncertain by about one case at this resolution.

**F9 (minor; V4 method).** The results file does not state the closure conditions it relies on:
- the flat base carries a zero-value condition at D = 1;
- the box walls are zero value;
- the cap carries a zero-value condition under both surface conditions.

These are further choices that move the peak, and they belong in the list of "choices nothing of Will's fixes".

## What I confirmed (independent numbers)

- Stationary states, by my own shooting: no c2 in the start, a different integrator start radius, and truncation where the two bracketing trajectories separate.
  - Norms match the owner to every printed digit: m = 0: N = 15.0623 (beta = 0.05), 23.7404 (0.10); m = 1: 58.7156, 80.5096.
  - New values at beta = 0.16: m = 0, N = 153.329; m = 1, N = 271.676.
  - All are nodeless; Pohozaev residual at most 6e-10 relative.
- Core law: c2 fitted from the solution matches the formula.
  - m = 0, beta = 0.05: fit -0.035721, formula -0.035732.
  - m = 1, beta = 0.05: fit 0.0062496, formula 0.00625.
  - beta = 0.16: m = 0, 5.116e-4 vs 5.117e-4; m = 1, 0.019999 vs 0.02.
- Tail law: R/K_m(sqrt(beta) r) has spread 2e-7 to 1.2e-5. R/K_(m+1) has spread 2e-2 to 6e-2, so the order is pinned.
- Pure cubic: N = 11.70090 (m = 0) and 48.29835 (m = 1) at both beta = 1 and beta = 0.25.
- Evolution: my own Strang split-step, nonlinear-linear-nonlinear order (the owner uses linear-nonlinear-linear).

| run | grid / box / dt | perturbation | outcome |
|---|---|---|---|
| m = 1, beta = 0.05 | 288 / 150 / 0.05 | 0.5% cos 2phi + 0.1% noise | breaks up: asym > 0.3 at t = 65, 0.79 at t = 300 |
| m = 1, beta = 0.05 | 288 / 150 / 0.05, absorbing layer | 5% cos 3phi | breaks up: asym > 0.3 at t = 45, 0.98 at t = 300 |
| m = 1, beta = 0.10 | 288 / 150 / 0.05 | 2% + 1% | breaks up by t = 40 (not in the piece) |
| m = 1, beta = 0.16 | 288 / 150 / 0.05 | 5% cos 2phi + 2% noise | survives: asym falls from 0.049 to 0.009, t = 400 |
| m = 1, beta = 0.16 | 384 / 120 / 0.025, absorbing layer | 5% cos 3phi + 2% | survives: asym from 0.050 to 0.028, t = 300 |
| m = 0, beta = 0.05 | 288 / 150 / 0.05 | 5% + 2% | survives: asym from 0.054 to 0.021, t = 400 |

  Every verdict of V2d is robust to grid, box, time step, perturbation size and shape, reflections and a run length up to 1.6 times longer. None looks like an artefact.
- Exponents nu, by hypergeometric series 2F1(-nu, nu+1; 1+m; sin^2(theta/2)), a method different from the owner's ODE and lpmv: all 12 table entries agree to at most 4.4e-7. nu = 2 inside, zero slope, m = 1 is the first root. Only m = 0 with zero slope gives nu = 0, in the owner's regions and also in the records' wedge (where the plane must be zero slope too).
- Cap-base peak fractions: all 12 agree to 5e-4. 2 of 12 cap cases fall in the band.
- Guide: the smallest V with a guided m = 1 or m = 2 mode is 2.406 and 3.832, against j_(0,1) = 2.4048 and j_(1,1) = 3.8317. The m = 0 asymptotic matches to 3.57%, 0.59% and 0.26%, with core shares 0.172, 1.0e-2 and 1.5e-5.
- The owner's script reruns at 38/38. Its output is byte-identical to the block in the results file, apart from the runtime line.

## Proofs read

- V3a (topology): correct. Only "O(r)" for C^1 is not sharp; it should be o(r) (F4).
- V3b, nu = 0 is lowest for m = 0 with zero slope (Rayleigh quotient): correct.
- V5a, cutoff J_(m-1)(p) = 0 from q K_m'/K_m -> -m: correct. The small-V asymptotic with the e^(1/4) term is re-derived and correct.
- V2b, Pohozaev in 2D: correct.
- V3d, flux O(eps^(2nu+1)): correct for separable modes.

I found no gap in these. Rellich is cited, not re-proved, and not verified by me.

## Mutation table

| # | planted change | caught by |
|---|---|---|
| 1 | c2 for m >= 1: beta/(4(m+1)) -> beta/(4m) | V2-CORE (ratio 4.0, not 16), V2-NEH |
| 2 | tail K_m -> K_(m+1) in V2-TAIL | V2-TAIL (spread 4.4e-2) |
| 3 | zero-value surface quantity J^2/x^3 -> J^2/x^2 (peak table) | NOT CAUGHT (12/12 pass; peaks move up to 0.16) |
| 4 | guide asymptotic exp(1/4 - gamma) -> exp(0.30 - gamma) | NOT CAUGHT (3/3 pass) |
| 5 | c2 for m = 0: /4 -> /2 | V2-CORE, V2-CUBIC-SCALE |
| 6 | cutoff constants -> 2.40, 3.83 | V5-CUTOFF |
| 7 | m = 0 zero-slope exponent 0 -> 0.3 | V3-FD-EXP only (V3-NU-N0, V3-NU-POS, V3-NEG-GEOM pass) |
| 8 | Legendre eigenvalue nu(nu+1) x 1.01 in the angular ODE | V3-NU-AGREE, V3-NU-EXACT |
| 9 | (adversarial region, not a formula error) outside cut to D >= 0 with a zero-value plane | V3-FD-EXP fails, as expected for a different region; band count becomes 8 of 24 |

## Not checked by me

- The flat-base and box-closure FD peak positions; I relied only on the owner's two-grid comparison.
- The FD exponent fits.
- The m = 2 stationary states and N(beta) slopes (V2-NSLOPE).
- The Nehari identity.
- Derrick quadrature and Rellich beyond reading.
- The beta threshold between break-up and survival for m = 1: OPEN in the piece; I add only that beta = 0.10 breaks up.
- The V5b statement for the actual 45 degree cone, which the piece marks as a heuristic.
- The Shadow band numbers (given in the brief) and the archive transcripts.
- Whether any of this is Will's picture: not a question for checked numbers.

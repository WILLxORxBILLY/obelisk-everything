# Independent review: kernel bridge probes

Scope: mathematics and measurement design of `../protocol.md` and `../configuration.json`. Not the activation-reading project. Main's executable results did not exist when this review was written, so they were not inspected. Independent exact checks: [exact_checks.py](exact_checks.py), [exact-checks.json](exact-checks.json), [exact-checks.log](exact-checks.log): PASS, exit 0, rational arithmetic over all 3 centres × 5 radii × 8 patterns.

## Verdict

All seven predeclared mathematical claims are correct as conditional identities. They hold for any implementation, so passing numerics only verify the code. They provide no evidence about Obelisk or about the A-to-channel mapping.

## Derivation

Let E = Σe_j, μ = Σx_j e_j/E, s² = Σ(x_j−μ)²e_j/E. Expand g about μ. The first-order term vanishes under e-weighting, so

P = E·g(μ) + E·⟨g''(ξ_j)(x_j−μ)²/2⟩ = E·[g(μ) + g''(μ)s²/2] + E·⟨g'''(ξ_j)(x_j−μ)³/6⟩.

- Constant and affine g: g''=0, so P = E·g(μ) exactly.
- Quadratic g: g'''=0, so the variance correction is exact.
- g = 1/(1+x): g''/2 = (1+ξ)⁻³ and |g'''|/6 = (1+ξ)⁻⁴. ξ lies between x_j and μ, both within the support hull, so it is at least x_min > −1. Both stated bounds follow. The centroid bound is **one-sided**: g is convex, so P − E·g(μ) ≥ 0 (Jensen). The centroid underestimates power, and the review checks the sign as well as the size.
- Dynamics: de/dt = −g·e gives dE/dt = −P, and dμ/dt = (Σx·ė − μ·Ė)/E = −Cov_e(x, g). It is zero when g is constant on the support of e. It is ≥ 0 for decreasing g and ≤ 0 for increasing g (quadratic on x>0, and the step).
- Affine closure fails exactly: E(t) = e^{−at}·Σe_j e^{−b x_j t}. This is the moment-generating function of the whole excitation distribution, so no finite moment list closes the dynamics. Moment equations form a hierarchy (μ̇ = −b·s², ṡ² involves the third moment, and so on).

## Matched controls (c=1, R=½)

- Centre vs ends under affine g: equal E=2, μ=1, P(0)=4. Ends retain more energy for every t>0 (AM–GM): E(1) = 0.2707 vs 0.3052.
- Outer vs inner: equal E, μ, s²=1/16 and third central moment 0. Fourth central moments differ (1/64 vs 1/256). Inverse coupling separates them: P = 61/60 vs 64/63. Under affine g, E(t) still diverges, e.g. at t=4: 1.134e−3 vs 1.035e−3. So the pair is a matched control through three moments, not just two.

## Design corrections

1. **The contact step's tie point sits on a compartment.** At c=1 the u=0 compartment is exactly at x=1 for every R, so the `x>=1` convention decides its rate. The "center" pattern then shows zero centroid error at every R, an artefact of the tie. For outer, P is 71/4 under `x>=1` and 17/4 under `x>1`. The scale-failure conclusion survives under both conventions: the ends error stays at ∓9 at every R. Report both conventions as a labelled sensitivity follow-up, without retuning the batch.
2. P2 is undefined for the step. Report it as N/A, not with g''=0, which would silently equate P2 with Pc.
3. Define x_min as the minimum position carrying energy (or over all compartments; both are valid) and require x_min > −1.
4. Single-compartment patterns (centre, near_side, far_side) make μ̇ = 0 trivially and are exact for every centroid summary. Exclude them from the drift and approximation-quality summaries, or label them degenerate.
5. Fixed mass and fixed positions are model assumptions. Asserting them tests the code, so report them as invariants, not findings.
6. The "matter/geometry only" refutation is true by construction: P depends on e by definition. Don't report it as a discovery.
7. Describe centroid drift as differential depletion (energy remains where loss is slow), not as migration, force or motion.

## Strongest allowable inference

Under one passive, linear loss per compartment with a known position-dependent coupling, how compact a summary can be depends on how g varies across the kernel's support:
- E alone suffices iff g is constant there.
- E and μ suffice for instantaneous output iff g is affine there.
- Adding s² suffices if g is quadratic.
- For smooth g, the error scales like (curvature × spread).
- Retained energy over time needs the full excitation distribution, even for affine g.
- Discontinuities defeat small-kernel arguments.

The position dependence was put in by the chosen L = 1+x mapping. So "location matters" is an input, not a result, and nothing here identifies Obelisk, L2, A's physics or the activation–shape relation.

## Next discriminating step (priority)

Fix the response of interest and its coupling's curvature over a kernel width (roughly g''R²/g, plus any discontinuities) before choosing a summary. Then run the decisive contrast: hold E and μ fixed and vary spread (centre vs ends). If only instantaneous power is declared and g is near-affine, the contrast cannot discriminate. Retained energy at a later time can.

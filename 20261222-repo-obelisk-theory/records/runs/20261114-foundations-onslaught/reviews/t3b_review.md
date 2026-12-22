# Review of T3b (turning absorber, Zel'dovich amplification, onset with a reflector, the cone as a stack, the trunk)

Reviewer: independent; I did not write any of the piece. Scratch mathematics outside the repository; no tracker issue by design.
Owner's files (read only): `/tmp/obelisk-foundations-onslaught-20261114/work/t3b/T3B_RESULTS.md`, `/tmp/obelisk-foundations-onslaught-20261114/work/t3b/t3b_verify.py`.
My files: `/tmp/obelisk-foundations-onslaught-20261114/checks/t3b_independent.py` (+ `.out`), `t3b_probe.py`, `t3b_probe2.py`, `t3b_probe3.py`, `t3b_make_mutants.py`, `t3b_mutant_{1..7,9..13}.py` (+ `.out`), `t3b_owner_run.out`.

## Verdict: pass with changes

The wave mathematics holds. I checked it by methods other than the owner's, and every number I could reproduce agrees. One headline argument is unsound as worded: the claim that rotation cannot act on the records' trunk *because* counting round the axis keeps only the m = 0 part of a field. The conclusion that a match to 2.95 is not established stands. The reason given does not.

## What I checked independently (before reading the owner's script)

| claim | my method | result |
|---|---|---|
| Z1.2/Z1.3 closed form \|R\|^2 - 1 = -(8g/(pi x))/\|H1'+igH1\|^2 | Wronskian rederived by hand (Im(H1' conj H1) = JY' - J'Y = 2/(pi x); \|p ± igq\|^2 = \|p\|^2 + g^2\|q\|^2 ± 2g Im(p conj q)); numerically, the boundary condition applied in an ODE integrated from r = a out to large r and matched to H1, H2 there; Hankel functions built from jv/yv | max rel diff 6.1e-10 over 379 resolved random points with m in -4..5 and Omega in [-3, 4] (the owner tested only m >= 0, Omega >= 0); sign rule wrong at 0/379; Wronskian rel err 1.4e-15; \|R\|^2 = 1 at omega = m Omega to 4e-16; \|R\| -> 1 as beta -> 0 and as beta -> infinity |
| Z1.1 absorbing sign is -i under exp(i(m phi - omega t)) | a body at rest, in the frequency domain (ODE) and in the time domain (my own leapfrog, m = 1, closed outer wall) | -i: max \|R\|^2 = 0.9991 at rest; time-domain energy 3.460 -> 2.099, with no rise above 2.4e-5 E0, and that discretisation wobble falls 7x when h is halved. +i: min \|R\|^2 = 1.0009; time-domain energy blows up (to 1.3e13 by t = 3 at h = 0.02, 450 at h = 0.04). **Confirmed, and stronger than stated**: with beta = 1 the +i condition is ill-posed, not merely emitting. |
| Z1.5/Z1.6 damped layer, one case on each side of the threshold | my own leapfrog (central in time, semi-implicit damping, not the owner's RK4); my own ODE for \|R(omega)\|^2 | m=1, Omega=1.5: E_out/E_in = 0.7587 (owner 0.7586); m=1, Omega=6: 1.7148 (owner 1.7147). Fresh cases: m=3, Omega=1.2 (m Omega = 3.6 > 3): 1.0218, amplifies; m = -1, Omega = 6 (winds against the body): 0.2125, absorbs. Per-frequency rel err <= 4.3e-4. All five owner \|R\|^2 values reproduced to 4 digits |
| Z2.1 budget dE/dt = Omega dL/dt - Q, Q >= 0 | proof reread line by line (correct; the boundary terms vanish because psi = 0 on the circular walls); the time-domain budget in my leapfrog | residual (dE - Omega dL + int Q)/E_in <= 2.7e-4 in four runs; heat > 0 in every run, including 0.713 E_in in the amplifying run; L/E = 0.3325 for m = 1, against 1/3 |
| Z3.3 onset with a reflector | a finite-difference quadratic eigenproblem (linearised, n = 300), not root finding; my own leapfrog cavity | Omega_c = 1.13813 / 1.06401 / 2.25322 / 0.69467 (owner 1.13806 / 1.06386 / 2.2531 / 0.6945); omega_c = 0.83821, 1.61440. Time-domain growth rates at 0.9, 1.1, 1.25 Omega_c: -0.01117, +0.00974, +0.02153, each equal to the eigen value to 4 digits. Omega = 0: largest Im omega = -0.0551. m = 0 is independent of Omega |
| Z3.4 more return lowers the onset | the eigen method at eta = 0, 0.05, 0.1, 0.2, 0.35, 0.5, 0.7, 0.9 | Omega_c = 0.2904, 0.6947, 0.9763, 1.1381, 1.4841, 2.2532, then crosses between Omega = 3 and 5 (eta = 0.7) and between 8 and 12 (eta = 0.9): monotone. My first run printed "DISAGREE" here; that came from my eigenvalue window \|Re omega\| < 6, and widening it removed it |
| Z4.2, Z4.3 near A, slow turning | the exact form at x = 1e-3; direct grid maximisation of the exact gain | agree (m=0: -6.263e-3 against the leading -6.283e-3; m = 1..3 agree to 6 digits). Slow-turning maxima agree to 9.7e-3, 1.3e-3, 2.2e-4, 3.4e-5. Gains at V = 1, 2: 1.0588, 7.7054 |
| Z5.1 ring counting sees no rotation | the ring-summed \|u\|^2 (a non-negative amount counted round the axis) of an m = 1 pattern in my cavity run | rate -0.02015 at Omega = 0 and +0.02153 at 1.25 Omega_c. **A ring-counted amount does see the rotation** (finding 1) |

The owner's script reruns to identical output (36/36, 60 s).

## Findings, most severe first

**1. Major: Z5.1 and headline (2), "proved" is unsound as worded.**
The claim reads: "The trunk counts everything all the way round the axis, which keeps only the part of a field that is the same in every direction round it (m = 0), and on that part the rotation drops out of the equations exactly (proved)". It also says "rotation cannot change anything in the trunk's ring encoding".
- What is proved: the ring average of a *field amplitude* is its m = 0 Fourier part, and Omega d/dphi averages to zero. That is linear algebra.
- What the inference needs: that the trunk's quantities are linear ring averages of a wave amplitude. Nothing argues this, and it is false for the trunk as recorded. The trunk's amounts are non-negative. Its store law and its answer gamma b/(1+b) are nonlinear (C-080 header). A ring total of a non-negative or nonlinear quantity collects a contribution from every winding: the ring total of psi^2 is the sum over m of \|u_m\|^2/2.
- Counterexample in the owner's own model: the ring-summed \|u\|^2 of an m = 1 pattern decays at rate -0.0202 at Omega = 0 and grows at +0.0215 at 1.25 Omega_c. Rotation changes a ring-counted amount.
- The argument also carries the wave picture's Fourier split over to the trunk's picture of amounts without a map between the two. The table itself labels Z5.1 "applied to the wave picture".
- What remains true: the trunk as encoded (C-059 rings, C-080) has no angular resolution and no rotation parameter, so rotation does not enter it. That is a fact about the encoding, not a proof that rotation cannot act on counts made round the axis.
- Correction: replace Z5.1 with "the trunk's encoding has no variable for winding round the axis and no rotation, so rotation cannot appear in it as encoded. Linear ring averages of a field keep only m = 0, on which Omega drops out (proved). Ring totals of non-negative or nonlinear amounts collect every winding, and these do respond to rotation (checked: the m = 1 ring energy decays at Omega = 0 and grows above Omega_c)". Mark the statement "governs the threshold near 2.95" as not established. It is not ruled out by the m = 0 argument. The "ruled out inside the trunk's encoding" part holds only in the sense that the encoding lacks the variables. The four additions listed under "What would have to be added" stand.

**2. Minor: the Z5-a and Z5-NEG checks cannot fail.**
- Z5-a compares an array's mean with its FFT zero mode, and the mean of a spectral derivative with zero. Both are identities. Mutant 13 replaced the rotation operator by a second derivative and was NOT CAUGHT.
- Z5-NEG compares `layer_shoot(0, w, 0)` with `layer_shoot(0, w, 7)`, where the code multiplies Omega by m = 0. It fails only if the model itself is broken (mutant 10).
- Neither check touches the step that finding 1 disputes.
- Correction: call them "identities", not checks of Z5.1. Add a check of what the ring counts of non-negative quantities do.

**3. Minor: Z4-a's tolerance passes a wrong m = 0 constant.**
Mutant 12 (2 pi changed to 2.01 pi, 0.5% off) was NOT CAUGHT: rel err 8.1e-3 at x = 1e-3, under tol 1e-2 and still falling. The m = 0 correction is O(pi x), about 3e-3 at x = 1e-3, so the test cannot see a 0.5% error. Correction: test at x = 1e-5, where the correction is about 3e-5, with tol 1e-3. Or fit the O(x) correction.

**4. Minor: the Z4-b check is tautological.**
It tests the sign of `R2m1_closed`, which equals -sign(g) times a positive number by construction. It adds nothing beyond Z1.3, since the sign does not depend on a. Z4.1 is a corollary of Z1.3. Correction: say so, and drop the "checked" label, or check against the direct solve at each height.

**5. Minor: headline (3), "A turning model gives no lasting lit state of its own", rests on one run.**
The evidence is one free-rotor run (I = 50, eta = 0.2, m = 1, linear wave). A rotor with infinite inertia (driven) grows without bound, and saturation by nonlinear effects was not examined. Correction: "in the one free-rotor run made, the rotor spins down below Omega_c and the wave then dies away; no lasting lit state was found".

**6. Minor: headline "lights up once the rotation passes a definite rate" needs a qualifier for weak mirrors.**
- At a = 1, b = 6, beta = 1, onset for eta = 0.7 needs Omega a between 3 and 5, and for eta = 0.9 between 8 and 12. Both are surface speeds above the wave speed, where the slow (Galilean) rest frame the owner uses is outside its range.
- In that model the gain is unbounded in the surface speed: max \|R_1\|^2 = 8.7, 81, 375, 1572 at V = 2, 5, 10, 20. These maxima sit near omega = m Omega/2, where the body's condition matches an outgoing wave.
- Correction: "for a mirror that returns enough (checked at eta <= 0.5, surface slower than the wave at eta <= 0.2), the room lights up past a definite rotation".

**7. Minor: the Z3.1 equivalence D = 0 iff R_m rho_b = 1 has an unstated condition.**
It holds where H1'(x_a) + i g H1(x_a) != 0 and H2'(x_b) - i eta H2(x_b) != 0 at the complex root. Nicholson's argument covers real omega only. Correction: state the condition, or keep D = 0 as the definition.

**8. Note, strengthening the refutation Z1.1.** With beta = 1 the "+i" condition is ill-posed: the time-domain energy growth gets faster when the grid is refined, and \|R\|^2 is unbounded as x -> infinity. Add this to Z1-BC-NEG.

## Mutation table (owner's script copied; one planted error each)

| # | change | caught by |
|---|---|---|
| 1 | direct solve's absorbing sign -i -> +i | Z1-BC-a, b, b2, c |
| 2 | closed form \|R\|^2-1 times (1 + 0.02 sin 5x) | Z1-BC-b2 |
| 3 | slow-turning optimum x* = 2m^2V/(2m+1) -> /(2m+2) | Z4-c |
| 4 | heat taken in the lab frame \|psi_t\|^2 instead of the body frame | Z2-TD-a, Z2-TD-b |
| 5 | layer flux identity factor (omega - m Omega) -> omega | Z1-L-a |
| 6 | rotor torque sign flipped | Z3-g |
| 7 | reflector sign flipped in D(omega) | Z3-a, c, d, e, f, g |
| 9 | near-A constant 8 pi -> 8.032 pi (m >= 1) | Z4-a |
| 10 | rotation acting on m = 0 in the layer ODE (w - (m+1) Omega) | Z1-L-a/b, Z1-TD-*, Z5-NEG |
| 11 | angular momentum weight m -> m + 1/2 | Z2-TD-a, b, c |
| 12 | near-A m = 0 constant 2 pi -> 2.01 pi | **NOT CAUGHT** (Z4-a tolerance) |
| 13 | Z5 rotation operator d/dphi -> d^2/dphi^2 | **NOT CAUGHT** (Z5-a is an identity) |

(There is no mutant 8; that slot was left unused.)

## Proofs read

- **Z1.3:** correct, given Nicholson's monotonicity of \|H_m\|^2. The owner cites that result and checks it on a grid; I did not prove it.
- **Z2.1:** correct, as checked line by line above.
- **Z3.2:** correct. The boundary terms are -pi a beta Re(conj u_t (u_t + i m Omega u)) - pi b eta \|u_t\|^2, both <= 0 at Omega = 0.
- **Z1.4 / Z1.5 flux identities:** correct by the same computation.
- **Z5.1:** gap as in finding 1. Its linear-algebra step is correct, but the trunk's quantities are never identified with linear averages of a field.

## Wording of the first paragraph

| sentence | assessment |
|---|---|
| "sends back more than it receives for every wave that winds round it more slowly than it turns" | Established, in the Galilean candidate model with beta > 0 |
| "proved twice over ... checked three ways" | Established |
| "The extra energy is paid for by the body's spin, while the body still warms in its own frame" | Established (Z2.1, Z2.2) |
| "lights up once the rotation passes a definite rate" | Narrower: shown for eta <= 0.5. Weaker mirrors need a surface faster than the wave (finding 6) |
| "same shape ... roles swapped" | A fair comparison |
| (1), the "+i" refutation | Established, and stronger than stated (finding 8) |
| (2), cannot govern the trunk threshold because counting round the axis keeps m = 0 | Not established as reasoned (finding 1). Only "the trunk's encoding has no rotation" is true |
| (3), no lasting lit state | One run only (finding 5) |
| "Where this could break" list | Accurate |

## What I did not check

- Nicholson's formula, beyond relying on it.
- The vertical-wavenumber extension (k_z) of Z4.
- Anything relativistic.
- The stack-of-discs approximation against a true conical body.
- The finite-inertia rotor run Z3-g with my own solver.
- The steady-state torque formula of Z2.2, beyond the time-domain L/E.
- The 2.95 figure and the trunk's Lean modules; I read only C-080 and C-059.
- Whether the onset is a single crossing in Omega for every eta. I sampled Omega up to 8 at eta = 0.2.

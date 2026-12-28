# Review of T2b (simulation fixtures), independent reviewer, 2026-11-14

Owner's files: `/tmp/obelisk-foundations-onslaught-20261114/work/t2b/T2B_RESULTS.md`, `/tmp/obelisk-foundations-onslaught-20261114/work/t2b/t2b_verify.py`.
My files: `/tmp/obelisk-foundations-onslaught-20261114/checks/t2b_independent.py` (+ `.out`, written before I read the owner's script), `t2b_loop_robust.py` (+ `t2b_loop_robust_{a..e}.out`), `t2b_owner_copy.py` (+ `.out`), `t2b_mutant_1..11.py` (+ `.out`).

Checked numbers show that the arithmetic is right. They do not show that any of these models is Will's theory.

## Verdict: pass with changes

The mathematics holds up. I re-derived the corrected rotation-walk equation and confirmed it with my own walk code. I reproduced the amount-walk limit share, the Epstein and kink results, and the reduced closed-loop model independently, and they agree to many digits. Most of my mutants were caught.

The changes are about wording and disclosure in the closed-loop part (2c):
- The fold gains 51.2 and 70.6, and the bistability itself, hold only inside a window of the freely chosen parameters, and nothing says so.
- No check verifies the fold numbers. A mutant that moved them by 8 and 10 percent passed.
- Two claims marked "proved" rest on numbers.

## What I checked independently, and the agreement

- **B2 / B4: corrected long-wave equation (proved; I agree).**
  - Hand derivation: with f = u+v and g = u-v, f' = i w g - m f and g' = i w f + m g. Eliminating g gives f'' + (w^2 - m^2 + m') f = 0 exactly. The brief's psi'' + (w^2 - m^2) psi = 0 holds for none of u, v, f or g when m varies. For u, I get u'' - (m'/m) u' + (w^2 - m^2 + i w m'/m) u = 0.
  - Numbers at w = 1.2, m_in = 0.8, L = 0.5 with m^2 logistic: my Dirac ODE gives R = 0.037207, Schrodinger with W = m^2 - m' gives 0.037207, and with W = m^2 + m' also 0.037207 (supersymmetric partner). With W = m^2 (the brief's equation) it gives 0.009440, which equals Epstein, 0.009440.
  - With m solving m' = m^2 - V, the Dirac share equals Epstein to the printed digits, 0.00944011 against 0.00944011.
  - Sharp step: (w-k)/(w+k) = 0.14590 against its square 0.02129. This agrees with the owner.
- **Other cases** (not tested by the owner). In each, the corrected Dirac share equals Epstein and the naive one does not:
  - w = 2, m = 1.5, L = 1: corrected 1.905524e-4, Epstein 1.905524e-4, naive 2.42e-4.
  - w = 1.05, m = 1, L = 0.3: corrected 0.2573017, Epstein 0.2573017, naive 0.4421.
- **B6 / B7: second order (checked; I agree).** I wrote my own rotation walk, with packet sigma = 10 instead of 15 and h = 0.16, 0.08, 0.04, 0.02 instead of 0.1, 0.05, 0.025.
  - Corrected angle: errors against my band-averaged continuum are 3.48e-5, 8.69e-6, 2.17e-6, 5.47e-7, orders 2.00, 2.00, 1.99. The limit is 0.0106373, which equals the band-averaged Epstein value 0.0106373.
  - Naive angle: errors 9.54e-5, 2.38e-5, 5.96e-6, 1.49e-6, orders 2.0, 2.0, 2.0. The limit is 0.0399511, about 3.8 times Epstein.
  - The h = 0.02 numbers come from the `Bfine` option; the default run stops at h = 0.04 to stay under 8 minutes.
- **A0: variance formula.** It equals the exact Fraction variance of the two-heading walk for a in {1/5, 3/7, 9/10} and t in {1, 2, 5, 13, 25}, as exact rational numbers.
- **A3: limit share sqrt(De)/(sqrt(De)+sqrt(Di)), D = (1-a)/(2a).** I simulated my own walk with other parameters and starts, and extrapolated in t^-1/2 and t^-1 from t = 4000, 16000 and 64000:

  | a_ext, a_int, thickness, start | extrapolated | predicted |
  |---|---|---|
  | 0.3, 0.08, 0, -3 | 0.31056 | 0.31056 (difference -3e-7) |
  | 0.3, 0.08, 25 | 0.31054 | 0.31056 |
  | 0.12, 0.45, 0, start inside the layer (+7) | 0.71012 | 0.71010 |
  | 0.7, 0.2, 5, -20 | 0.24551 | 0.24661 (slow approach) |

  The claim holds. Thickness does not enter.
- **C3: flat slice.** In my own four-heading walk with a different coin (a and b from 0.05/0.2 and 0.15/0.03), the share at t = 14 is 0.745199562250 at four starts along the surface, identical to 12 digits. Near A it is 0.7258.
  - Round the axis, with my own Metropolis turn-round code: the shares are 0.7549, 0.7581, 0.7536 and 0.7526, so they depend on the start. The ring-weighted uniform state is settled to 3.6e-15.
  - The exact ring-weighted exterior fraction at n = 40 is 2133/3200 = 0.666562, matching C1r.
- **E1 / E2.**
  - Epstein agrees with my ODE in three new cases, for example kin = 2.5, kout = 1, L = 0.7: 1.1417775179e-2 in both.
  - The kink: phi' = sqrt(b/2kappa) phi (phi0-phi) holds to 1e-15 with L = (2/phi0) sqrt(2 kappa/b).
- **L2 / L3 / L6: reduced closed loop.** My own frequency-domain solver uses an outgoing wave at x = 40 and no sponge.
  - At phi0 = 5 it gives R 0.006557, T 0.209359, A 0.784084, identical to the owner's quasi-static values.
  - Fixed-drive root: 3.8404. Folds at S = 2.5: (4.606, 70.58) and (6.777, 51.22). Unsaturated maximum: g = 61.67 at phi0 = 4.459 (owner: 61.58 on a grid point at 4.50).
- **Full-simulation robustness**, using an unchanged copy of the owner's Loop2c:
  - Two states at g = 60 survive grid spacing. At dx = 0.08 the two starts end at 4.2123 and 7.8586; at dx = 0.02 at 4.2039 and 7.8425 (owner at 0.04: 4.2052 and 7.8450).
  - Both states also exist at g = 53 (4.121 and 7.372) and g = 68 (4.389 and 8.120), just inside the reduced window.
  - Sweep rate, at dx = 0.08 and 3600 time units per gain: the up-jump falls between g = 70 and 75 and the down-jump between 50 and 45. This brackets the folds 70.58 and 51.22. At 1200 per value the jumps arrive at g = 90 and 40, as the owner says. At 600 per value the up-sweep never completes the jump (phi0 is 5.15 at g = 90).
  - So the reported jump gains depend on the sweep rate, which the owner does say ("jumps arrive late").
  - Time step: dt is tied to dx (Courant number 1), because the exact incoming-wave boundary needs it. So dt cannot be changed on its own, and I did not change it.
  - The budget at dx = 0.08 is 1.8e-3 against 4.8e-4 at 0.04, consistent with second order.

## Findings, most severe first

1. **Major. L6, L6b, L8 and the headline "The folds are at gain 51.2 and 70.6".**
   - What is wrong: the bistability and the fold gains are properties of one freely chosen parameter set, and the results do not say how the parameters were chosen or that the effect lives in a window.
   - Evidence from my reduced model:
     - Saturation S = 1.0 and S = 1.5 give no folds at all, so there is one state at every gain. S = 2.0 gives folds at 73.8 and 65.0, S = 3.5 at 67.6 and 34.6, and S = 5 at 65.6 and 22.9.
     - The fold gains also depend on where the "measured system" ends, which is a bookkeeping choice: moving the edge from x = 15 to x = 10 gives folds at 149.7 and 85.1; moving it to x = 20 gives 49.9 and 41.4.
     - The absorption constant matters as well: gamma = 0.03 gives 202.2 and 105.1, gamma = 0.08 gives 41.8 and 37.1.
   - Consequence: the two printed numbers have no meaning outside this parameter set (S = 2.5, gamma = 0.05, edge 15, c = 2.5). Their selection is not disclosed.
   - Correction: state that the bistability exists for S above about 2 (at these other values) and not for S at or below 1.5. State that the fold gains scale with the measured-system edge and with gamma. Say how S = 2.5 was chosen, or call the numbers "at this illustrative parameter set".
2. **Major. L6: the fold numbers themselves are not verified by any check.**
   - Evidence: mutant 11 multiplied the reported folds by 1.08 and 0.9 (76.2 and 46.1). All 36 checks still pass.
   - Why: L6 only asks that each sweep jump arrives at or after 0.97 x fold (or 1.03 x fold going down). L6b tests branch roots at g = 40, 60 and 100, not the folds.
   - The numbers are in fact correct: my independent solver reproduces 70.58 and 51.22. But that agreement comes from my check, not the owner's.
   - Correction: add a check that compares the folds with a second computation, for example a finer phi0 grid with parabolic refinement, or a sweep slow enough to bracket them (3600 per value brackets them, as above).
3. **Minor to major. L3 "proved for the reduced model on [2,10] (bound + monotonicity)" and the stability criterion.**
   - The bound phi0 in [phi_b, phi_b + c] is a proof.
   - The monotonicity step "c x max A' = 0.29 < 1" is a finite-difference maximum of a numerically solved A on a 121-point grid. It is not a bound on A' between grid points. So uniqueness is checked, not proved.
   - The stability criterion (stable where g(phi0) rises) is correctly derived for the one-variable reduced model. It ignores the filtered-heard-power loop (time constant 20), which is a second variable.
   - Correction: relabel L3 as "checked (numerical derivative on a grid)", or supply a bound on A'. State the one-variable assumption with the stability rule.
4. **Minor. L1: an identity "on an evolving medium" is claimed exact per step, but only the frozen medium is checked.**
   - `energy_check=True` is only passed in the frozen run at dx = 0.08. The restructuring-work term `Wpar` is never tested step by step.
   - Mutant 7 deleted `Wpar` from the budget. L7 still passed (residual 2.6e-3 against tol 5e-3). L5 failed only narrowly (6.0e-3 against 5e-3).
   - So the evolving-medium budget can barely tell whether the restructuring work is booked.
   - Correction: run the per-step identity, including the parametric term, on an evolving run. Or relabel L1 "frozen medium" and tighten L5 and L7 to about 2e-3, which the owner's residuals of 4.8e-4 and 4.9e-4 easily meet.
5. **Minor. Headline: "If the answer does not saturate, no second bounded state exists. Above a threshold the source runs away."**
   - The headline is unconditional. The evidence is the reduced model on phi0 in [2, 30] only, and the table correctly marks L8 "conditional".
   - Correction: add "in the reduced model, for phi0 up to 30" to the headline.
6. **Minor. Headline: "closes at all times to second-order discretisation error".**
   - The evolving-run budget is a window average over 100 to 200 time units, not a check at all times.
   - The second-order rate is shown only for the frozen medium (L2). For evolving runs the owner checks one dx; my dx = 0.08 run (1.8e-3) together with his 0.04 run (4.8e-4) supports second order.
   - Correction: say "window-averaged" and cite both spacings.
7. **Minor. A3: the tolerance is loose.**
   - The tolerance is 3e-3 while the method can reach 1e-5; my own extrapolation hits the prediction to 3e-7 to 1.4e-5.
   - Mutant 10 added 0.002 to the predicted share. A3 passed at 2.97e-3. Only A4 caught it, because A4 happens to use the same prediction.
   - Correction: use longer times or a tighter fit, and a tolerance of about 3e-4.
8. **Minor. B7: the order is claimed but not asserted.** The results say naive theta "converges at order 2.00", but B7 checks only the finest relative error, not the order. The claim is true by my own runs (orders 2.0, 2.0, 2.0). Correction: assert the order, as B6 does.
9. **Minor. 2b and 2c: the picture names two of the brief's cone options in one model.**
   - The labels are "cone = denser region of the structure field, reflects and absorbs", and two motions, downhill and like a wave.
   - The brief lists "reflects and absorbs" and "is a denser region of one field" as different cone pictures and says pictures are not mixed inside one model.
   - The owner does declare 2c a single two-field picture. That is defensible physically, but it should be named as a composite of two of the brief's options, not as one of them.
10. **Minor. A quotation is shortened without marking.**
    - W-095 is quoted as "whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is work that then changes the interior structure".
    - The sentence in `theory/CURRENT-POSITION.md` line 267 begins "i think, just broadly speaking, the "rule" would be something like a tie in to the conservation of energy:". The excerpt is faithful, but it is presented as an exact quote without an ellipsis. Correction: add "...".
11. **Minor. Headline: "a structure field relaxing downhill from a rough start actually forms" the logistic interface.**
    - This holds in one dimension, with the two end values pinned at 0 and phi0 (Dirichlet ends) and with one uniform-noise start.
    - The ends impose the two phases; only the position and shape form freely. Correction: say so in the headline.

## Mutation table

| # | planted error | caught by |
|---|---|---|
| 1 | sign of m' flipped in the B2 residual (f'' + (w^2 - m^2 - m') f) | B2 |
| 2 | Riccati m' = m^2 - 1.05 V | B3, B6, C5 |
| 3 | sharp-step Dirac prediction replaced by its square | B4-NEG |
| 4 | A3 prediction with D = 1/a instead of (1-a)/(2a) | A3, A4 |
| 5 | kink thickness L = (2/phi0) sqrt(2.2 kappa/b) in F1 | F1 |
| 6 | reduced-model answer law with S scaled by 1.15 (simulation unchanged) | L6, L6b |
| 7 | restructuring work Wpar dropped from the budget | L5 (narrowly: 6.0e-3 against tol 5e-3); L7 NOT caught |
| 8 | ring acceptance min(1, sqrt(w'/w)) | C1r |
| 9 | reflected power at the probe computed with 0.99 x incident | L2, L4, L5, L6, L6b, L7 |
| 10 | A3 prediction + 0.002 | A3 NOT caught; A4 caught |
| 11 | reported fold gains x1.08 and x0.9 | NOT CAUGHT (36/36 pass) |

The unchanged owner copy passes 36/36. It took 276 s under parallel load, against 69 s claimed.

## Proofs read

- **B2 (continuum Dirac, second-order equation).** Followed and re-derived. No gap. The continuum limit of the walk itself is first-order consistent. The observed second-order convergence is a checked fact, not proved.
- **A3 (similarity solution).** Followed. Gap: the interface condition "rho continuous" is taken from the settled uniform state. It is not derived for a sharp change in the walk. A Fickian versus an Ito-type interface would change the answer. The walk confirms the continuity version numerically, by me to about 1e-5. Convergence of every start is disclosed as checked, not proved.
- **C1r (lifted Metropolis keeps the ring-weighted uniform state).** Followed. The inflow computation is correct; I re-derived it and checked it to 3.6e-15.
- **L3 (one steady state).** Gap as in finding 3: the monotonicity rests on a grid estimate.

## What I did not check

- The Lean `total_walk` and C-048 citations.
- The 2D staircase norm walk (C5, C6) by my own code. The 1/width^2 rate rests on two widths.
- The round-the-axis claim C4 beyond confirming dependence on the start with my own coin. It is a property of a candidate rule.
- The F2 order and the W2 and W3 wave-packet refinements by my own code. My E checks cover only the exact formulas.
- Changing the time step independently of dx in 2c: the boundary condition forbids it.
- The unsaturated branch beyond phi0 = 10 by my own solver; the owner's range is [2, 30].
- Whether any of this is Will's theory. Nothing here is adopted.

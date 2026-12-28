# Adversarial check, Track 2 (coupled cone interface)

Reviewer: starscream (independent). Nothing under `/Users/will/Developer/obelisk` was edited. Scratch scripts: `adv/adv_track2.py`, `adv2.py`, `adv3.py`, `adv4.py` in this folder (stdlib only; numpy is not installed here).
`track2_verify.py` was rerun: exit 0, no failures, and every number quoted in `02_COUPLED_CONE_INTERFACE.md` matches its output (3.4e-8, 1.3e-14, E* 1.912, rho* 0.235, slope -0.262, loop areas -1.715 / -0.011). That is reproduction, not corroboration. The items below are my own.

Verdict: the numerical claims survive. Two things in the script do not test what they claim to, and one section heading in the markdown overreaches.

## Survived

1. **Epstein magnitude and the sign of d(rho)/dk1.**
   - Differentiating by hand: dr/dk1 = u sinh(2 u k2) / sinh(u(k1+k2))^2 with u = pi L. It is strictly positive for k1 > k2 > 0 and L > 0, so d(rho)/dk1 = 2 r dr/dk1 > 0.
   - I checked this on 20,000 random (k1, k2, L) points against a central difference of rho. The analytic value was never <= 0.
   - The 85 disagreements with the finite difference all sit where the derivative is at or below 1e-10. That is double-precision noise where rho is saturated. For example, one point has an analytic derivative of 1e-26.
   - Companions: d(rho)/dk2 < 0 (-0.0745 at k1=2, k2=1, L=0.3). |R| is symmetric under swapping k_in and k_out. The derivative goes to 0 as k1 goes to k2, and as k2 goes to 0 (rho goes to 1).
   - Caveat: "positive" can be vanishingly small. The sign claim is exact, but it has no strength claim attached.
2. **Epstein formula, independent of the script's RK4.** I wrote a different integrator: about 60,000 constant-k slabs and a two-solution decomposition. It agrees with the sinh/sinh formula to 2e-8 relative at (1.6, 1.0, 0.35), 1e-8 at (2.5, 0.7, 0.2) and 1e-5 at (1.2, 1.1, 1.0). Flux conservation holds. |R| is monotone decreasing in L over L = 1e-3 to 1e3.
3. **Sharp-layer Fresnel limit.**
   - The error is exactly quadratic: R(L) - (k1-k2)/(k1+k2) = -3.0975 L^2 at (1.7, 0.9), constant across L = 1e-1 to 1e-6.
   - So the limit is real. The script's 1e-3 tolerance is loose, but the truth is much tighter.
4. **Unique stable fixed point for the monotone closure.** I drew 400 random (beta, L, alpha, gamma, I) points with k_in = k_out + beta E. Every one had exactly one root, and it was stable. The root for the markdown's own parameters is E* = 1.9119 with slope -0.2623.
5. **Hysteresis present for the cubic and absent for the convex law.**
   - Rate scaling separates them cleanly. The convex area goes -0.0405, -0.0104, -0.0026, -0.00066 for T = 100, 400, 1600, 6400, falling as 1/T, so it is pure lag.
   - The cubic area goes -2.03, -1.72, -1.59, -1.53 and converges to about -1.5. That is a rate-independent loop.
   - Below the spinodal (h_amp = 0.3 < 0.385) the cubic loop vanishes. That is the expected control.
6. **Projection and the Ising rule.**
   - I built the full 10x10 matrix for n = 4. It is idempotent exactly (error 0). Its trace and rank are 4, so the eigenvalues are 0 (x6) and 1 (x4). It annihilates every `kernel_vector`.
   - Nothing in it uses an Ising fusion rule. It is the shadow map composed with its diagonal section.
   - The markdown disclaims "non-invertible defect" explicitly. The (√2)² = 1+1 line is arithmetic and is not used by the projection.

## Failed or overclaimed

1. **The "monotone closure has zero loop area" check is a tautology (script bug).**
   - `check_feedback` computes `Estar(I)` by bisection and compares an "up" list with a "down" list. Both are values of the same deterministic state function of I. Any state function gives zero area, bistable or not.
   - Demonstration: I built a closure with a gap-closing step. It has three roots at I = 1.0 (stable 0.577, unstable 1.207, stable 2.5) and a real dynamic loop with max |up - down| = 1.92 when E is integrated through a slow sweep with the state carried over. The script's own method returns area 0.0 on that closure.
   - The claim "traces the same branch" is true for the markdown's closure, but because of the analytic monotonicity, not because of this test. A real test integrates dE/dt over a sweep. I did that for the md closure: loop 6e-14.
2. **Dependence on the constitutive assumption: it is real, and the markdown understates it.**
   - Your example closure, k_in = k_out/(1+E), is not an opposite closure. It still raises the mismatch as E grows. It gives a unique stable root at E = 1.906 (slope -0.264), the same as the markdown's.
   - The sign only flips when work closes the gap, so that k_in - k_out falls as E rises. Then d(rho)/dE < 0 and the balance slope -alpha I rho' - gamma can become positive.
   - Weak versions (k_in = k_out + 0.3/(1+E)) stay unique and stable. A steep, large-gap closure (k_in = k_out + 30/(1+E^8), alpha = 0.5, gamma = 0.2) gives bistability for I near 1 and a genuine hysteresis loop, with no nonconvex free energy anywhere.
   - So the uniqueness and stability result is a theorem about the sign of the closure, which the markdown names but treats as optional. The markdown also says "The throttling sign reverses". It does not say that reversal can produce bistability and memory.
3. **"Where hysteresis actually appears" over-restricts.**
   - It says multistability is the nonconvex on-site potential and "is not implied by d(rho)/dk_in > 0". The second half is true. But the section reads as if reflection feedback can only throttle.
   - Under the opposite closure (item 2), reflection plus a linear leak alone produces hysteresis. Soften the section, or add the counterexample.
4. **"Without a hand-coded cap" is generous.** gamma E is a linear leak, and it supplies most of the saturation. With rho = 0 the fixed point is alpha I / gamma = 2.5. Reflection only moves it to 1.912. Reflection feedback on its own does not bound E. Also, rho itself saturates at e^(-4 pi L k_out) squared = 0.778 for finite L, not at 1. The markdown does not say this.
5. **A is imposed.** A = alpha (1 - rho) splits the transmitted channel by fiat, and the Epstein solution is lossless. The markdown says so. But the "self-limiting balance" then rests on the assumed alpha, gamma and k_in(E) all at once. Units are also loose: E, a stored work, is used directly as a wavenumber increment with beta = 1.

## Bugs and nits in the script

- `check_sign`: `deriv_low` is computed and unused. The "opposite direction" test is d(rho)/dk2 < 0, which is a separate fact from the one in the docstring.
- `check_projection_sectors`: the docstring says "projection onto the orthogonal of ker(S)". That is wrong. The map is oblique (asymmetry 0.5 for the angular weights, 0.7 for the two-point weights). It is a projection onto the diagonal places along ker S, and it is not the orthogonal projector onto (ker S)^perp. The markdown says only "projection", so it is unaffected.
- `killed_sector_dim` is `len(off)`, tautological. `ising_dimension_identity` is `sqrt(2)**2 == 2`, unrelated to the projection, so it is decoration. Idempotence is tested on one vector only (it is exactly true for all of them).
- `rk4_helmholtz`: tolerances (3%) are about 10^6 times looser than the actual agreement. This is harmless, but a regression would have to be large to be caught.
- The hysteresis test thresholds (0.2 and 0.05) are fixed at T = 400. The convex area scales as 1/T, so a shorter sweep would trip the "convex" check. Use rate scaling instead.
- `track2_verify.py` writes `track2_results.json` into its own folder. This is fine, and it is not under the repo.

## Not checked

2D or axisymmetric reflection, a self-formed layer (the markdown says it is not built), complex k (evanescent or lossy cases), and whether W-095 is read correctly. The Archive turn 14 citation was not opened, and I did not review the other four tracks.

REVIEW: pass with changes (4 findings: tautological loop test, closure sign dependence understated, "hysteresis only from nonconvexity" overreach, "no hand-coded cap" wording). Path: `/tmp/obelisk-foundations-onslaught-20261114/adversarial_track2.md`

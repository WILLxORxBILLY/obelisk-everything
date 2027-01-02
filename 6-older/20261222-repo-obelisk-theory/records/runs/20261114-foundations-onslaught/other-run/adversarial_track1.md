# Adversarial check, track 1 (DEC, shadow kernel, round trip)

Reviewer: starscream (adversarial checker), 2026-11-14. Inputs read: `track1_verify.py`, `common_num.py`, `01_DEC_HODGE_SHADOW_KERNEL.md`, and the cited Lean sources `WaveOnLattice.lean`, `CheckWavesInsideCone.lean`, `HiddenInformation.lean` (read only, not built). Independent recomputation: `adv1_check.py` in this folder (stdlib, exact `Fraction` rank where it matters). No tracker number was given for this check; nothing under the Obelisk repository was edited.

**Verdict: pass with changes.** The script runs and exits 0 (`failures: []`), and every number it reports reproduces. No mathematical statement in the markdown is false as computed. But several checks cannot fail by construction, and the markdown overclaims in four places: the size of the "moved subspace", the reach of `HiddenInformation.lean`, the word "pushforward", and the words "minimal" and "integrates" for the round trip.

## Claims that survived

1. **d² = 0 is not rectInc = 0 (question 1).** The distinction is right. The circulation of `dφ` around a unit square is identically zero. `rectInc` is not: it is 1 for `φ = i·j` and nonzero on random fields, and zero on split fields. I add one precision: `rectInc` is exactly `d₁` applied to the j-direction half of `dφ` (checked to 1e-14). So it is a coboundary of a projected 1-form, not a second application of `d`. The Lean `rectInc` definition and `latticeRule_iff_split` (ℤ², not the cone region) match the markdown's wording.
2. **Kernel dimension n(n−1)/2 for both landings (question 2).** I computed the rank independently from the matrix rather than taking the hard-coded `"rank": n`. Angular and two-point ranks are both n, and both nullities are n(n−1)/2, for n = 2…10. The shadow basis vectors are killed (residual under 1e-9). I also checked what the script never checks: the two-point basis vectors are killed by the two-point landing (residual 0). The n = 8 cross norm of 0.6819 reproduces.
3. **Angular integral = π/2 (question 3).** The closed form is exact: θ runs from 0 to π/2. The dθ/dσ formula, the endpoint limit 1/δ and the midpoint value 2/δ all check by hand. Simpson's rule with 4000 panels and 3-point Gauss–Legendre on 200 panels both give π/2 to 1e-14, on (0.2, 0.7) and on three other intervals. The script's own sum is off by −2.5e-4 because it drops the endpoint halves (not a trapezoid rule, despite the comment). That is well inside its tolerance of 2e-3, which is loose.
4. **The interior-corner edit (question 4).** Changing the corner (0,1) moves rectInc from 4 to 0 and leaves the exterior shadow unchanged. True, but see bug B1: the check is true by construction.
5. **Annulus harmonic dimension is 1 (question 5).** It is not an artifact of the rank routine. Exact rational rank gives harmonic nullity 1 and β₁ = E − rank d₀ − rank d₁ = 1 for every n = 3…10. The rectangle grids 2×2, 3×3 and 4×5 give 0. A mutant with one face sign flipped is caught by the script's d₁d₀ check. This is the discrete Hodge theorem working as expected (β₁ of an annulus is 1), a check of construction rather than a finding.
6. **The round-trip arithmetic.** SᵀSv = 0 on kernel vectors. The first-tick norm 0.03747 equals ε‖Sᵀ(αcB)‖, the mix is linear (ratio 2) and the tick-10 norm is 0.7377. The kernel component of the visible state stays at zero (largest dot product with a kernel vector: 3e-17).

## Claims that failed or need narrowing

- **F1. "The dimension of the hidden space is unchanged. The subspace moved."** This is technically true but materially misleading. The two kernels share a subspace of dimension P − 2n + 2 (22 of 28 at n = 8; 37 of 45 at n = 10). Only n − 2 directions differ. For every adjacent place (i − j = 1) the "angular" profile equals the two-point profile exactly, (½, ½), so those kernel vectors are identical. The markdown should state the size of the shared part.
- **F2. "Those proofs [HiddenInformation.lean] … do not apply to a landing whose profile charges every band."** This is wrong for the general result. `relEnt_push_le` (section 2 of that module) is data processing for *any* finite stochastic map. The angular landing, with nonnegative weights each summing to 1, is such a map, so it applies. Only the product results fail to transfer: `pythagoras` and the other out-and-back projection results, and `sharedInfo_push_le` through `kron`. The module also states that it sits outside the build root and was compiled standalone, so "proves" rests on that standalone build. I did not rebuild it.
- **F3. "with measure the pushforward of uniform angle."** The code does not use the pushforward. `angular_weights` samples the density dθ/dσ at band centres and renormalizes. The true pushforward, θ increments over each band cell, differs by up to 0.035 per band at n = 8, place (7,0). The kernel dimension does not depend on this, but the 0.682 figure and the "twice as high in the middle" picture belong to the sampled weights.
- **F4. "The minimal mix" and the script's "visible sector integrates the source."** Nothing shows the mix is minimal: it is posited. The update `e ← e + εSᵀ(Se + αcB)` is positive feedback. The largest eigenvalue of SSᵀ is 3.36, so each step grows by up to (1 + 0.168), and by tick 10 the norm is 0.738 against 0.375 for pure integration. That is amplification, not integration. "Kernel component held fixed" holds, but only trivially (the state starts at 0 and every increment lies in the range of Sᵀ), and the script never checks it.
- **F5. "The curl is an independent interior scalar in this encoding."** This is an encoding choice, written in as `B`, not a result.

## Bugs and weak checks in the script

- **B1 (tautologies).** These checks cannot fail:
  - the d² circulation (an algebraic identity);
  - `endpoint identity` (`1/(b−a) − (b−a)/(b−a)²`);
  - `support not injective` (compares `1−(1−h)` with `h`);
  - `interior curl leaked into exterior shadow`, because `ext_vec` only reads `places(2)` and (0,1) is not among them;
  - the unmixed round trip (Sᵀ0 = 0);
  - mix linearity.
- **B2.** `"rank": n` in the kernel rows is hard-coded, not computed. The basis count is `P − n` by construction.
- **B3.** The script never checks that the two-point kernel vectors are killed by the two-point landing; it only checks them against the shadow. They are killed (my check).
- **B4.** `end = lam(a + 1e-12, a, b)` is computed and never used. The trapezoid comment is wrong: the sum is a midpoint-free Riemann sum missing its endpoints.
- **B5.** The growth check `growth[-1] > 5*growth[1]*0.5` is arbitrary and would pass for most growing sequences.
- **B6 (counterexample to the framing of question 4, not to the arithmetic).** Curl hidden from the landing does not need an off-triangle corner. Adding the exterior-only shadow kernel vector on place (2,1) at n = 3 changes rectInc on the fully exterior square (1,0),(2,0),(2,1),(1,1) by 1.5, with zero change in the shadow. The landing's kernel already carries plaquette curl inside the exterior triangle. The markdown's "stored in the interior corner" is one instance, not the mechanism.

## Is the script's exit 0 trustworthy?

Yes, as an honest report: it exits 1 whenever `FAIL` is non-empty, and every number reproduces. But it carries less weight than it looks. About half of its checks are tautologies (B1, B2). The checks that carry content are:

- the shadow kernel vectors killed;
- the cross norms between the two landings;
- random rectInc nonzero;
- the angular sum;
- the annulus and rectangle nullities.

All of these survived independent recomputation.

## Not checked

- I did not run any Lean build, so `HiddenInformation.lean` and `latticeRule_iff_split` were read, not compiled. The repository's reproduce log does show `latticeRule_iff_split` with the standard axioms only.
- "Archive turn 13".
- Whether the band-lattice index convention matches `least_gain.py`.
- The continuous-operator kernel on L², which the markdown itself excludes.

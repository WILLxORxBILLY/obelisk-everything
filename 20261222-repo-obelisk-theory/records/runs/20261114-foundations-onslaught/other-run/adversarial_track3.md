# Adversarial check, Track 3 (agent-written; starscream, 2026-11-14)

Scope: `track3_verify.py` and `03_VORTEX_VACUUM_SUPERRADIANCE.md` (plus the Track 3 lines of `00_EXECUTIVE_BREAKTHROUGHS.md`). Nothing under `/Users/will/Developer/obelisk` was touched. All my code is in `adv3/` (`adv3.py`, `adv3b.py`) beside the track files. Pure stdlib; there is no numpy here.

Side effect to know about: running the checker rewrites `track3_results.json` (same numbers as before, new mtime).

No tracker number was given and none applies (scratch review in /tmp, no repo commit).

## Verdict

**Pass with changes.** The numbers reproduce and the physics claims are right. Three things need fixing before this is cited: a sign error in the written Zel'dovich boundary condition, a Derrick check that cannot fail, and an m=0 contrast that the code's own grid cannot show.

## Reproduction

`python3 track3_verify.py` exits 0 with `failures: []`. Every number quoted in the markdown matches the output: T=0.665, V=0.157, 1.135, E=-3.533, resid 3e-13, slope -1.883, kappa 1.880, peak r=1.17, sigma 0.502, the Zel'dovich table.

## What survived

**1. Derrick numbers and sign.** Closed forms: T = 3√π/8 = 0.66467 and V = √π/(4·2^1.5) = 0.15666. Both match the quadrature to 1e-15. The scaling exponents are right for φ(λx) in d=3 (gradient λ^-1, potential λ^-3), so dE/dλ at 1 is negative. For a static solution of ∇²φ = 4φ³ I shot the radial ODE from φ(0)=1: it blows up at r≈1.29 and never decays, so there is no localized static solution of this field either.

**2. Radial eigenvalue, done another way.** I solved the continuum problem with Bessel functions (J1 inside, K1 outside, log-derivative match at R=2). The unique bound state is E = -3.5358, κ = 1.8804. The code's -3.5327 is off by 0.003 (0.09%), which is grid error. A Sturm count on the code's own matrix shows exactly one eigenvalue below 0, and it is the one the code found, so it is the ground state. The Rayleigh quotient of the exact Bessel trial function sampled on the code's grid is -3.53266. That is above the grid ground state -3.53268, as the variational principle requires. Grid energy against N: -3.4996, -3.5327, -3.5223, -3.5309 for N=250, 500, 1000, 2000. It is non-monotone because the step at R=2 sits at a different place in each cell. The converged value is the continuum one.

**3. Tail slope against kappa.** The exact log-slope of √r·K1(κr) between r=6 and 9 is -1.8838. That is slightly steeper than -κ because of the 3/(8κr) correction. The code gets -1.8828 and the markdown says -1.883, so it agrees to 0.05%. The code's pass window is ±15% of κ. That is far looser than the data, but the data pass tightly.

**4. Frobenius and off-axis peak for m=1.** With a proper finite-volume discretization (cell-centred, f regular, not the code's u=√r f with Dirichlet), m=1 gives f(first)/f_max of 0.037, 0.019, 0.0094 at N=250, 500, 1000. That halves each time N doubles, as r^1 should. The peak is at r≈1.17 and the energy converges to -3.54. The "f/r^m changes under 25%" claim is true and in fact the change is 3.7%.

**5. Zel'dovich closed form.** `1-R² = 4β/(1+β)²` holds with max error 5e-10 over 10⁵ random β in (-5,5) (excluding the pole at β=-1). The sign of `1-R²` equals the sign of β in all 10⁵ cases (0 mismatches). Since β = γ(ω-mΩ)/ω with γ,ω>0, absorption is positive for ω>mΩ, zero at ω=mΩ and negative for ω<mΩ. The table rows reproduce by hand.

**6. The shadow-illumination peak is not sold as the nonlinear lit state.** The markdown ("It is not the nonlinear resting state") and the executive summary (line 43, "a different functional") both say so, and Track 5's numbers back them up (the sending peak stays on band 0). I found no overclaim there.

## What failed or is weaker than stated

**F1 (medium). The Zel'dovich boundary condition as written gives the opposite R.** The markdown says the BC is `ψ' = -iγ(ω-mΩ)ψ` for a wave `e^{-iωt}` incident from x<0 as `e^{ikx}`, with `R = (1-β)/(1+β)`. I solved that BC directly. With ψ = e^{ikx} + R e^{-ikx} it gives R = (1+β)/(1-β). At ω=1.2, Ω=0.4 that is 2.75 (absorbed fraction -6.56) instead of 0.364 (+0.868). The sign is also wrong at Ω=0, where an ordinary damper would amplify. The claimed R satisfies `ψ' = +iγ(ω-mΩ)ψ`, which I checked numerically. That is also the physically correct one: a massless end with F = Tψ_x(0) and damper force -γ(∂_t+Ω∂_φ)ψ = +iγ(ω-mΩ)ψ. So the formula and table are right and the stated BC has a typo. The `.py` never uses the BC, only R, so the checker cannot catch this. Fix the sign in the markdown.

**F2 (medium). The Derrick "test" cannot fail.** The checker computes T+3V for one Gaussian and requires it to be positive. With T>0 and V>0 that is true of every nonzero profile. Across 20 random two-bump profiles, min(T/2+3V) = 0.25. So "this lump is not a solution" is true but trivial (a Gaussian is not a solution of anything here), and the number 1.135 adds nothing. Two smaller points:
- The code and markdown drop the ½ on the gradient energy. The scaling derivative is -(T/2) - 3V = -0.802, not -1.135. The sign survives, but the "1.135" is quoted as if it were dE/dλ, and it is not for the standard energy.
- The markdown says the lump is obstructed "by the scaling". The scaling argument is a general no-go theorem for static finite-energy solutions with V≥0 in d=3, and it is not demonstrated by one trial profile.

**F3 (medium). The Derrick step and the vortex step are different problems.** Derrick is a statement about a self-interacting field in d=3, where the scale transformation is a symmetry of the functional family. The vortex calculation is a linear radial problem in a hand-placed external square well in 2D polar form (`m²/r²` is the 2D centrifugal term), with Dirichlet walls at r=14. A fixed external well breaks scale invariance, so Derrick does not constrain it. Nothing in the file connects the two (no self-consistent nonlinear field, no cone geometry). The sentence "then builds a bound state that lives below the continuum" reads as if the second answers the first. It does not. The mixing of d=3 and 2D polar is not flagged.

**F4 (medium). The m=0 contrast cannot be shown on the code's grid.** I ran a one-off m=0 in /tmp with the code's discretization (u=√r f, Dirichlet, -1/(4r²) term). The result is E = -4.81 (exact -5.013) and a peak of f at r = 0.587, **off the axis**, with f(first)/f_max = 0.525. At N=250, 500, 1000, 2000 the ratio is 0.60, 0.53, 0.47, 0.42 and the peak radius is 0.61, 0.59, 0.55, 0.52. So the code's own grid makes m=0 look suppressed at the axis, and it converges to the correct f(0)=max only like 1/ln N. This is the Hardy-critical m=0 case, where the Dirichlet-on-u grid has a log-slow error. The finite-volume discretization gets m=0 right: peak at the first cell, f0/fmax = 1.0 at N=250, 500, 1000, and E = -5.027, -5.004, -5.015 against exact -5.013. So the physics claim in the markdown ("a winding-0 profile is allowed to be nonzero at r=0") is true, because J0(0)=1. The code just cannot demonstrate the contrast, and the `peak stuck at the axis` and `apex not suppressed` checks are written only for m=1. If anyone reuses this checker to claim that m≠0 vanishes and m=0 does not, the grid will not show it.

**F5 (low). Hard-coded fields presented as results.** `"norm": 1.0` and `"bulk_loss_mu": 0.0` are literals in the returned dict. They are not measured, and no time evolution is run. "Conserves norm because H is real symmetric" is true but follows from construction, not from a check. The residual (3e-13) is a measured quantity and fine.

**F6 (low). The "theorem of this ansatz" is a standard regularity fact on the plane.** For m≠0 the regular solution of the radial equation goes as r^{|m|} (Frobenius). This is correct. But the code uses the flat-plane operator, not a cone. On a cone with total angle 2πα the effective index is |m|/α; the vanishing at the apex survives for m≠0, but the code does not test it. The markdown says "if the field on the cone carries azimuthal winding", which is honest. Calling it "the vacuum at the axis" is a statement about |ψ|=0 at a point, which does not by itself say nothing "lands" there.

**F7 (low). Zel'dovich is a boundary condition built to switch sign.** The factor (ω-mΩ) is assumed in the BC. The sign change is the input, so the "superradiant side" is a consequence of the assumed BC, not an independent derivation. The markdown does say it is a boundary switch for this damper and not shown to be the cone's gain threshold. The table has no row with -1<β<0 (R>1 positive). The one amplifying row has β<-1, where R<0 (phase flip). The identity holds in both ranges (the random sweep covers them), but the table shows one. The pole at β=-1 (ω-mΩ = -ω/γ, i.e. mΩ = ω(1+1/γ)) is where an outgoing wave exists without incident wave (onset of instability); the markdown says "whenever defined" but never names it.

**F8 (low). Shadow peak is fixed by symmetry, and "0.502" is a roundoff tie.** The kernel (b-a)/((b-s)²+(s-a)²) with uniform measure on a<s<b is symmetric under σ→1-σ. I(σ) is unimodal with its peak exactly at σ=0.5 (I(.49)=I(.51)=1.130918, I(.5)=1.131320). On the 240-point grid, σ=0.49792 and 0.50208 differ by 7e-15, and the argmax picked 0.50208 by roundoff. The markdown reports "≈0.502", which reads as slightly past halfway. It is just 0.5. Because symmetry forces the result, it carries no information about apex versus rim and cannot be compared with the 'lit peak a third to half way down'. The markdown already keeps the two apart; I would also add that the peak is a symmetry consequence. The midpoint quadrature also underestimates I(.5) by about 0.06% (1.13114 on 160x160, 1.13175 on 600x600, because of the 1/r corner singularity at a=b=s).

## Markdown overclaims, in order

1. "The obstruction is the scaling, not a friction term" and "This lump is not a solution", presented as a Derrick result, are trivial for the chosen lump (F2).
2. The Derrick paragraph flows into the bound-state paragraph as if one answers the other (F3).
3. The BC `ψ' = -iγ(ω-mΩ)ψ` is stated with a sign that does not give the stated R (F1).
4. "The axis sample is suppressed because of the centrifugal weight, not because a cell was forbidden by hand" is true for m=1, but the grid has Dirichlet on u at the first node and, for m=0, mimics suppression too (F4).
5. "0.502" for the shadow peak (F8).
6. The executive summary line "the first sample tracks `r^m`" is correct for m=1 only.
7. The `00` table row "pass" is for the checker. The checker does not exercise F1, F2 or F4.

## Not checked

- Rellich's theorem itself (the markdown does not claim to prove it; its wording "square-integrable on open space vanish" is loose, since the theorem is about solutions that decay faster than r^{-(d-1)/2} outside a ball).
- Anything in Tracks 1, 2, 4, 5 beyond the one Track 5 sentence quoted above.
- The cone geometry and whether the flat radial operator is the right model for it.
- Whether the angular kernel `common_num.angular_weights` is the right density; I only used it as given.
- Lean, the repository checks, and W-099's wording. No claim here was tested against approval records.

REVIEW: pass with changes (4 medium, 4 low findings), /tmp/obelisk-foundations-onslaught-20261114/adversarial_track3.md

# Review of F0 (trunk rebuild with Two points and Shadow)

Reviewer's files, all in `/tmp/obelisk-foundations-onslaught-20261114/checks/`:
- `f0_blind_trunk.py` and `.log`, `f0_blind_trunk_96.log`: the blind rebuild, written before I opened `trunk_model.py` or `f0_verify.py`.
- `f0_independent.py` and `.log`: independent checks of the claims.
- `f0_run_compare.py` and `.log`: my own RK4 integrator compared with `run()`.
- `f0_adversarial.py` and `.log`: adversarial cases.
- `f0_mutant_1..7.py` and `.out`, `trunk_model_m2/3/4/7.py`, `make_mutants.py`: the mutants.
- `f0_owner_run.log`: the owner's script, run by me: 50/50, exit 0, 60 s.

## Verdict: pass with changes

The arithmetic holds. My blind rebuild comes from the records and Lean alone, and it calibrates on all nine of C-079's floats. It then reproduces every headline number the owner reports for the two-point landing and for the Shadow landings:
- Two points, κ = 1, λ = 0.75: 3.02361, 2.97828, 2.70249, 2.49895 on 6, 12, 24, 48 bands. The owner has 3.02362, 2.97828, 2.70249, 2.49895.
- Shadow, length-even: limit 2.94121 (owner 2.9412).
- Shadow, area-even: limit 2.98192 (owner 2.9819).
- Shadow, angle-even: limit 2.91884 (owner 2.9188).

The three proofs I read (R2, R4, R18) are correct. The required changes are to scope and wording. One refutation (R6) is stronger than its evidence. One limit claim (R3, and the headline "heading for 2") is stated without the parameter range it needs, and it is false outside that range. Several checks cannot fail on errors they claim to cover.

## Blind rebuild against the owner (special step)

**Calibration.** κ = λ = 1, even split, two points. My rebuild gives 3.8284, 3.4458, 3.3664, 3.3409, 3.3249, 3.3195, 3.1333, 2.9889, 2.8119 on 1, 2, 3, 4, 6, 8, 12, 16, 24 bands. Every value matches C-079's two-decimal list. They also match the four-decimal list in `records/runs/20261113-reply-conservation/RESULTS.md` line 86.

**Model read from the records.** All agree with the owner's module, line for line:
- place weights tri·mid_i/n²;
- band areas mid_k/n;
- castK at p = ½;
- I_k = A_k/area_k;
- rest share κI/(κI+λ);
- reply heard b_x = Σ_k K_xk σ_k A_k/F_k;
- answer γb/(1+b).

**Two points at κ = 1, λ = 0.75.** No difference beyond 1e-5. I did not compute 72 or 96 bands.

**Shadow at κ = 1, λ = 0.75.** I used three overlap conventions:
- A: the stretch runs from the cell-centre across point to the cell-centre down point, with exact overlap with the bands.
- B: bands j..i inclusive, weighted equally (length-even) or by mid_k (area-even).
- C: average over the place cell, weighted by r, with 6×6 Gauss points. This is the owner's convention.

| profile | conv | n = 12 | 24 | 48 | 96 | difference ratio | limit |
|---|---|---|---|---|---|---|---|
| length-even | A | 2.94932 | 2.94332 | 2.94174 | 2.94133 | 3.78 | 2.94121 (2nd order) |
| length-even | B | 2.97359 | 2.95827 | 2.95004 | 2.94572 | 1.86 | about 2.9414 (1st order) |
| length-even | C | 2.94936 | 2.94329 | 2.94172 | | 3.88 | 2.94120 |
| area-even | A | 2.99329 | 2.98495 | 2.98269 | 2.98211 | 3.68 | 2.98194 |
| area-even | B | 3.03183 | 3.00854 | 2.99569 | 2.98893 | 1.81 | about 2.982 (1st order) |
| area-even | C | 2.99215 | 2.98457 | 2.98258 | | 3.81 | 2.98192 |
| angle-even | A | 2.92657 | 2.92082 | 2.91934 | 2.91896 | 3.87, 3.96 | 2.91884 |

My convention C differs from the owner's by less than 5e-5 at n = 12, which is quadrature (6 against 10 points). Convention A agrees with C to 1e-4 at every n. Convention B differs by up to 0.024 (length-even) and 0.039 (area-even) at 12 bands. It converges at first order, not second, but it heads for the same limit to about 3e-4.

So, to the question asked: the Shadow numbers on a given lattice depend on the overlap convention, and so does the order of convergence. The limits do not, as far as 96 bands show. No difference traces to an error on either side, and none to a different reading of the records.

## Findings, most severe first

**F1 (major, R6 and the headline "fails narrowly").** The claim reported as refuted, "Shadow settles between 2.92 and 3.06", is given at two-decimal precision.
- *Evidence.* The angle-even limit is 2.91884. My extrapolations from 12–48 and from 24–96 both give 2.91884, and the owner's gives 2.9188. That rounds to 2.92. It lies below 2.92 only if "2.92" is read as an exact number, and then only by 0.0012. On 12 and 24 bands the angle-even values are 2.9266 and 2.9209, inside the range. Under the inclusive-band convention B, the length-even value is still 2.9457 at 96 bands. That shows a convention can keep finite-lattice values above 2.92 at every size tested.
- *Correction.* "Holds at the stated precision for all three profiles. The angle-even limit, 2.9188, sits at the lower end, 0.0012 below 2.92 if 2.92 is taken as exact." Do not list it as a refutation.

**F2 (major, R3 and the headline "The sequence is heading for 2").** The claim is stated without parameters, and it is false for part of the parameter range.
- *Evidence.* The least gain is at most the proved upper end 1 + 2√(2λ/κ) on every lattice (C-079 item 4). Whenever λ/κ < 1/8 that upper end is below 2. At κ = 1, λ = 0.1 I get 1.7596, 1.7565, 1.7563 on 6, 24, 96 bands (upper end 1.8944). At κ = 8, λ = 0.09 I get 1.2585, 1.2576, 1.2575.
- *Correction.* "At κ = 1, λ = 0.75 the two-point least gain falls toward 2 (checked to 96 bands). In general its limit, if it exists, is at most min(2, 1 + 2√(2λ/κ)). The gathered bound U(n) → 2 holds for all parameters."

**F3 (minor, R5 and the headline "settles at second order in the cut").** Second order is a property of the convention (cell average, or midpoint stretch), not of the Shadow model.
- *Evidence.* Under the inclusive-band convention the difference ratios are 1.86 (length-even) and 1.81 (area-even).
- *Correction.* "Under the cell-average convention the least gain settles at O(n⁻²). Other conventions change the lattice values (by up to 0.04 at 12 bands) and the order, not the limit as far as checked."

The limits themselves are Richardson extrapolations. They are stable: 2.94121 from 12–48 against 2.94119 from 24–96, and 2.91884 against 2.91884. At other parameters the ratio is still about 4: 3.71 at κ = 1, λ = 0.2, and 3.84 at κ = 0.5, λ = 3.

**F4 (minor, R20).** No check can fail if `run()` ignores the per-place rates τ.
- *Evidence.* In mutant 2 the place equation drops τ, and all 50 checks pass. G1 compares `run()` with `greatest_rest()`, both from the same module, and resting states do not depend on τ.
- *What does hold.* `run()` itself is right. My own fixed-step RK4 of the records' law (placeRateW, storeRateW, countSys, famPatch), with random per-place rates 0.3–2.5, agrees with `run()`:
  - two points, n = 6: to 2.6e-11 (e) and 6.4e-12 (stores) at t = 0.5, and to 6e-12 at t = 3;
  - two points, stores starting above one: to 2e-9;
  - length-even, n = 8: to 1.4e-6, which is the landing-table quadrature difference of 6.6e-6.
- *Correction.* Add a check of a short run against an independent integrator with non-uniform τ.

**F5 (minor, R9 check E9).** The tolerance (2e-3 relative) is about 80 times looser than the agreement achieved (2.5e-5), so it does not pin the closed form.
- *Evidence.* Mutant 6 multiplies the length-even integrand by (1 + 0.001 t) and passes all 50 checks (E9 rel 6.3e-4). Mutant 4 makes the length-even profile non-uniform (density 1 + 0.01(1 − 2s)) and is caught only by E9, at 2.5e-3 against the 2e-3 tolerance.
- *What does hold.* The closed forms are right. My direct double integrals agree with the owner's length-even and area-even forms to 2e-13 at ρ = 0.05, 0.2, 0.5 and 0.8. The direct c(1e-4) is 1.00044 (length-even), 0.63757 (angle-even, against 2/π) and 1.9e-3 (area-even). The maxima are at 0.173, 0.447 and 0.320.
- *Correction.* Tighten E9 to about 1e-4.

**F6 (minor, R5 check C1 and check C4).** The extrapolation order is not pinned, and C4's window was copied from the output.
- *Evidence.* Mutant 1 replaces the second-order Richardson step d/3 by the first-order step d/1. It passes all 50 checks, while the stated limits move by 3–5e-4. C4's window [2.918, 2.983] is the output range rounded outward.
- *Correction.* State the limits as Richardson under assumed O(n⁻²), with a size of ±1e-4, and drop C4's copied window.

**F7 (minor, headline "reproduces all nine of C-079's least gains (to the four decimals given)").** C-079 gives two decimals. The four-decimal values are in `records/runs/20261113-reply-conservation/RESULTS.md` line 86. Correct the attribution.

**F8 (minor, headline "within 0.07% of that bound by 96 bands").** At 96 bands, (U − g*)/U = 1.0e-4, which is 0.010%. The 0.07% is the slack relative to U − 2. Say which.

**F9 (minor, R18 "every landing").** The proof needs every row of K to sum to one. It fails for the module's own non-conserving `shadow_flat`. E8 tests only the four conserving landings. The statement is also an identity: column sums are one by construction, and the matrix is similar to a symmetric matrix.
- *Correction.* "Every conserving landing."
- *Independent check.* Exact Fractions give column sums of one at n = 5. In floats, the column sums and the spectral radius are 1 to 4e-15 for two points, convention A, convention B and convention C at n = 3, 12, 30.

**F10 (minor, R2 "on every lattice").** True, but the bound is vacuous for n ≤ 5 at κ = 1, λ = 0.75, where U ≥ 3.5492 exceeds the proved upper end 3.4495. Say that it is informative from 6 bands.

**F11 (minor, R4).** The proof needs every band to be fed (F_k > 0), since it divides by the feed and uses min c > 0. The claim that the lit gains form the closed interval [g*, ∞) is not argued at g* itself. That part is not needed for the bisection.

## Proofs read

**R2 (the gathered bound).** Verified, no gap:
- The feeders of band 0 are exactly the places (i, 0), so A₀ = q·F₀ and c₀ = n/2. I checked c₀ = n/2 in exact Fractions for n = 1, 2, 3, 5, 8, 12.
- A column place hears at least ½σ₀q, and the diagonal place hears σ₀q.
- The sub-solution condition is γ ≥ 2 + q + 2λ/(κc₀q). Its minimum is 2 + 4√(λ/(κn)).
- Knaster–Tarski on [e₀, γ] then gives a lit rest.
- My exact check: for four (κ, λ) pairs and n = 1 to 12, at a rational q and γ_q ≥ U (excess at most 8e-13), the column sending is an exact sub-solution.
- My numerical check: on 14 random (n, κ, λ), g* ≤ U with no violation.

**R4 (the bracket for any conserving landing).** Verified, apart from F11:
- With E the largest sending: A_k/F_k ≤ E, I_k ≤ E·max c, and b ≤ Eσ_max (rows sum to one). From these, λ ≤ κME(γ − 1 − E).
- The level q = √(λ/(κ min c)) is a sub-solution once γ ≥ 1 + 2q.
- Ten random row-stochastic landings showed no violation.
- At n = 1 the two ends meet: g* = 3.449490.

**R18 (the shared-out round trip).** Verified, apart from F9: column sums Σ_l Σ_x a K_xl K_xk / F_k = 1.

## Claims checked independently, against the owner

| claim | my method | result |
|---|---|---|
| R1 | blind rebuild, own bisection | agree to 1e-5. The second sequence is not reproduced. |
| R2 | exact Fractions plus random numerics | agree (proved). Vacuous for n ≤ 5 (F10). |
| R3 | adversarial parameters | true only at κ = 1, λ = 0.75 (F2) |
| R4 | random landings | agree |
| R5 | three conventions, to n = 96 | limits agree. Order depends on convention (F3). |
| R6 (refuted) | own angle medium, n = 96 | number agrees (2.91884). The refutation is over-read (F1). |
| R9 | direct double integrals | agree to 2e-13 |
| R10 (refuted) | direct c(1e-4) | agree: length-even → 1, angle-even → 2/π, area-even → 0. The refutation stands. |
| R11 (refutes the round-trip conjecture in the slice) | eigenvalues, n = 30 | agree: 0.5 and 0.25 |
| R12 | exact diagonal, n = 9 | agree: S_kk = c_k/2 + 1/(4n) |
| R18 | Fractions plus eigenvalues | agree (F9) |
| R20 | my own RK4 | agree (F4 is about the checks) |

## Mutation table

| # | change | caught by |
|---|---|---|
| 1 | script: Richardson limit `d[2]/3` → `d[2]/1` | NOT CAUGHT (50/50) |
| 2 | module `run()`: place equation drops τ | NOT CAUGHT (50/50) |
| 3 | module `dark_bound` × 10 | A4, A5, C1-area, C1-angle, C3, C3-NEG, C4 (43/50) |
| 4 | module length-even CDF s → s + 0.01 s(1 − s) | E9 only (49/50), narrowly |
| 5 | script R2 constant 4 → 4.01 | B3, B4 |
| 6 | script c_len integrand × (1 + 0.001 t) | NOT CAUGHT (50/50) |
| 7 | module two points: diagonal places land only half | A2–A6, B1, B4, E1 and more |

## Wording of the first paragraph

These sentences are supported as worded:
- The gate passes, except for the attribution (F7).
- The first sequence is reproduced and the second is not.
- The upper bound 2 + 4√(λ/(κn)) is proved, though vacuous for n ≤ 5 at these parameters (F10).
- The stores 0.889, and 0.82, 0.80, 0.82 (I spot-checked these only through the owner's own output).
- Arrivals per unit of surface fall to zero toward A only under the area-even profile (the R10 refutation).
- The flat-slice round trip is 1/2, and round the axis it grows like n/4.

These sentences need narrowing:
- "heading for 2": only at κ = 1, λ = 0.75 (F2).
- "settle, at second order": second order is the cell-average convention's (F3), and the limits are extrapolations.
- "fails narrowly for the angle-even profile": does not fail at the stated precision (F1).
- "within 0.07%": see F8.

## What I did not check

- Two-point least gains on 72 and 96 bands.
- R7 and R8 store positions, beyond reading the owner's D table.
- R13 to R17: the Sturm–Liouville value 0.195532, the Hilbert–Schmidt claims, and the top patterns at A.
- G5, the noise runs.
- An angle-even profile under the inclusive-band convention.
- Smoothness or existence of the continuum limits. These are not proved by the owner either, and are stated as checked.

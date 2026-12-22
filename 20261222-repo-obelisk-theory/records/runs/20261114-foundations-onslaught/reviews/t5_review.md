# T5 review (independent; reviewer did not write the piece)

Checked numbers show the arithmetic is right; they do not show that any model here is Will's theory.

**Verdict: pass with changes.** The closure theorem and its noise extension are correct: proved, and they reproduce from scratch, including in exact rational arithmetic. The map of the switch also reproduces by other methods: the Shadow folds, the drive-0.01 S-curve, and 7 and 13 folds under Two points. The D(t) verdict reproduces with a new seed. Five things need correcting. The fast-places statement is false as worded at zero sending. The D-timing wording overstates what the sweeps show. The Itô hypotheses are misnamed. The upper-bound nature of the replica estimate is not said. Several checks do not pin the numbers they print.

Files: `/tmp/obelisk-foundations-onslaught-20261114/checks/t5_independent.py` (+ `.log`), `t5_independent_b.py`, `t5_independent_c.py`, `t5_gainfeature.py`, `t5_sweeps_newseed.py` (logs `_2027`, `_11`), `t5_mutant_1..6.py` (+ `.out`), `t5_exp_m5.py`.

## Independent checks (written before reading the owner's script)

| claim | my method | result |
|---|---|---|
| T5-1 closure | own RK4 of full law vs own closed law; random pairs in ker Kᵀ from my own SVD; time-varying gain, uneven drive; Shadow-len, Two points, Shadow-angle at n = 3 and 24 | pair separation ≤ 2.5e-15, closed vs full ≤ 5e-15; unequal rates (log-normal 0.5) separate by 1e-4 to 1e-2. AGREE |
| T5-1 / T5-1d | **exact Fractions**, n = 4 Two points, hand-built kernel vector | equal-rate dA/dt of both members identical and equal to the closed law exactly; unequal-rate difference = −Kᵀ[(τ−τ̄)∘Δu] exactly for an arbitrary τ̄ (−1/30, 1/60, 1/60, 0). AGREE |
| T5-1c noise | own Euler–Maruyama, common draws, noise 0.3 (sendings go to −0.69); also `trunk_model.run` with one seed for both | 2.2e-16 both; unequal 2.1e-3. Statistical (independent noise, 4000 replicas each): mean Y(t+4) differs by 1.5e-4, 4 s.e. = 7e-4. AGREE |
| T5-1g totals | owner's pair re-run with my own lit rest and RK4; own second pair along the unstable left vector at the middle rest | owner's pair: 0.5103 vs 0.0000 (works at scale 0.40, not at 0.35 or 0.45: a knife-edge but valid). Mine: 0.0000 vs 0.5103 (with negative sendings). AGREE |
| T5-1f fast places | same stores, sendings at the lit rest vs all zero vs 1e-8 × lit, τ = 10, 40, 160 | **DISAGREE**: zero sendings give store separation 0.676 at every τ (see F1) |
| T5-0b folds | extended Newton system (A, v, γ) by fsolve, own Jacobian | 2.943289, 2.921087 (residuals 1e-16). AGREE |
| T5-0c drive | bisection with monotone iteration from below (least rest) and from above | up 4.92661 / 4.89739, down 2.89502 / 2.87241. AGREE to 5 digits |
| T5-0a silence | finite-difference Jacobian at silence, gains 0.5 to 1e4 | largest real part −0.75 (my first run printed 0 because of my own initialisation bug, fixed in `t5_dbg_sil.py`). AGREE. Basin shrinks: smallest uniform lighting sending 0.52, 0.10, 0.028 at gains 3.2, 9, 30 |
| T5-0d Two points | own pseudo-arclength in log A | 7 turning points on 24 bands, 13 on 48, at the owner's gains to 4 digits. AGREE (my first run, in linear coordinates, missed a pair; the log-coordinate run is decisive) |
| T5-3d misfit reading | added the gain g(t) as an input (Zg, ZBg), 5 settings and 2 seeds | Zg/Z log ratio ≈ 0 (−0.006 to +0.49); ZBg/Zg still −0.13 to −2.8. The hidden part's "gain" is not information about the unseen gain path. The owner's misfit reading survives this test. AGREE |
| T5-3 / T5-3b D vs variance, new seed | `t5_sweeps.py` copy, seed 2027, n = 24 sections A–C (43 settings) | D > 2× baseline at −4 leads 17% vs variance 57%; Kendall > 0.3 16% vs 56%; Z+hidden beats Z in 87%. Seed 11 on the same subset: 22% / 61%, 16% / 56%, 78%. Qualitatively reproduced |

## Findings, most severe first

**F1 (major, T5-1f).** "Fast places: the stores alone are sufficient up to O(1/τ)" is false as stated. Take two states with the same stores (the lit rest at gain 3.5): sendings at the lit rest, and all sendings zero. Their store separation at t = 3 is 0.676 at τ = 10, 40 and 160. With no drive, A = 0 is a fixed point of the fast law, so the zero state stays dark while the stores decay. The bound is also not uniform near zero: at 1e-8 × lit the separation is 0.676, then 2.7e-2, then 3.6e-3, which shrinks faster than 1/τ but only after an escape time of order log(1/|A|)/τ. Krasnoselskii's theorem gives attraction of the positive fixed point only for A(0) ≠ 0. Correction: "for A(0) with every component positive (or f > 0), and with a constant depending on min A(0), away from the Perron-one surface". P1-FAST cannot catch this, because it uses arrivals of ±40%.

**F2 (major, wording of T5-3 bullet 1 and of the first paragraph).** "D's largest value follows the jump, not the fold, and usually comes after the jump" does not match the owner's own sweeps log.
- In the lit→dark Shadow sweeps (section A, the brief's ~2.95 case), D's median argmax comes before the jump in 18 of 28 settings.
- Pooled over the 74 equal-rate settings: before the jump in 33. Per test run, 39% before, 7% at, 54% after.
- At rate 5e-2, D's argmax sits at the fold crossing in gain: offsets +0.027, +0.040, −0.007, +0.035 in four settings. This may be a start-up transient, since the fold is crossed 5 time units after the sweep starts.
- Pooled, D's argmax is a median **+0.037 in gain** from the fold.
- "After the jump" is also censored: the argmax search ends at +5 leads, and 11 of 74 settings sit exactly on that cap (+10 t or +25 t).
- The "range [−20, +5] leads" equals the whole offset grid.

Correction: "measured in time, D's largest value lies between the fold crossing and up to 5 leads after the jump (the end of the window), before the jump in 33 of 74 settings. Measured in gain, it is within 0.05 of the fold at slow sweeps, because there the jump itself is within 0.04 of the fold. Its position is not invariant across rate, noise and lead." The refutation of "an invariant early warning at the threshold" stands on non-invariance and on D's weak pre-jump rise. It does not stand on "not at the threshold".

**F3 (major, scope of the refutation).** "On the trunk that claim is false on every count" is stated for the trunk. The evidence covers one forecaster family: Tikhonov least squares on [x, x²], penalty chosen on the last 20% of training rows in time, which is the post-jump stretch. It also covers three fixed descriptions, leads 2 and 5, one window rule and one start state per setting. The "does not establish" section says this, but the first paragraph does not. Correction: "with one stated forecaster family and these descriptions, D does not ..."

**F4 (minor, T5-3b).** "Variance warns more often (59% vs 23%)" reproduces: 57% vs 17% with seed 2027. But at noise 0.003 the variance's rise is mostly the curvature of the deterministic path inside the detrending window, with profiles of 6.5e2 to 4e3 times baseline. The owner says so in P3 but not in the first paragraph. The pooled counts also mix the lead-5 repeats of section A settings. The −4-lead fraction is printed with the −2-lead denominator (74), although some settings are nan at −4. The pooled set is 74, not 76, and 76 is the count for the 80% statistic. Correction: state that the comparison is against a window variance that includes deterministic curvature, and give the denominators.

**F5 (minor, T5-1 and T5-1c proofs).** "Lipschitz right side" and "Itô's theorem for Lipschitz drift" overstate the hypotheses. The products clamp(σ)·A and (1 − clamp σ)·A are only locally Lipschitz in A. Under noise, A and e leave the bounded box: e reached −0.69 at noise 0.3. The conclusion still holds, because the drift is locally Lipschitz with linear growth (φ is bounded), so the standard localised existence and uniqueness theorem applies. Correction: name that version. The proof covers exactly the records' noise: additive and state-independent, with any constant per-coordinate intensity. It fails for state-dependent noise. Mutant M6 (noise ∝ 1 + e) breaks equal-Z pairs at 3.8e-5, so say that the noise must not depend on the hidden part.

**F6 (minor, T5-2).** The replica "information the hidden part adds" compares f_full with f̃. Here f̃ averages over hidden parts drawn from other ensemble members, that is, from the marginal of h, not from its law given Z. Then E[(f_full − f̃)²] = I + E[(E[f_full | Z] − f̃)²] ≥ I. So the reported 0.24% and 0.71% are upper bounds on the information, not estimates of it. The swapped hidden parts can also make sendings negative. With equal rates both sides are zero, so P2-REP-EQ is unaffected. Correction: call them upper bounds.

**F7 (minor, check strength).**
- No check pins the claimed fold constants. With LAM changed from 0.75 to 0.76 (M4), every P0-MAP and P0-DRIVE check passes, because each compares the code with itself (continuation against `least_gain`). Only the 0.002 window on the first Two-points fold catches it. My C4 pins them independently, so the numbers are right; the script, though, does not show it.
- P0-PASS accepts any exponent from about 0.57 to 0.73. With the expected exponent set to 0.6 (M3), the up-sweep check still passes.
- P3-D-NEG cannot fail on D's definition. With D replaced by the square of one forecaster's prediction (M5), it still prints CONFIRMED; only P3-VAR catches the change.
- The table cites P3-D-NEG for "D peaks at or after the jump", but its own verify numbers have D peaking 8.85 and 7.2 time units **before** the jump in the two down-sweeps.

**F8 (minor, T5-1g wording).** "Totals alone are never enough" rests on one knife-edge counterexample at one gain; it reproduces at scale 0.40 but not at 0.35 or 0.45. It establishes "(total sending, total store) is not a sufficient summary in general", which is what the claim table says. "Never" should be read only that way.

## Proofs read

- T5-1 (closure): followed and verified, also exactly in rationals. There is no gap beyond F5.
- T5-1b (spectrum): the block-triangular argument in (A, σ, h) is correct. P − n = dim ker Kᵀ because K has full column rank: surface rows are unit vectors.
- T5-1c (noise): correct, given the localised theorem (F5). The future of Z is a function of Z_t and the future increments of B, which are independent of the past, so E[F | full history] = E[F | Z_t].
- T5-1d: the rate formula is correct, exactly. "Linear in the spread" is checked only to first order (ratio 1.989); it is not proved beyond first order.
- T5-0a: correct. The clamp·A term is o(|(A, σ)|), so the one-sided issue is harmless.
- T5-1f: the Krasnoselskii and Tikhonov route is not rederived by the owner, and not verified by me; it is false at A(0) = 0 (F1).

## Mutation table (t5_verify.py, 40 checks)

| # | planted error | caught by |
|---|---|---|
| M1 | closed Z law: A-relaxation coefficient 1 → 1.001 | P0-SIL ×3, P0-SPEC, P0-PASS-up, P1-CLOSE ×2 (33/40) |
| M2 | rate-difference formula sign flipped | P1-RATE (39/40) |
| M3 | expected slow-passage exponent 2/3 → 0.6 | P0-PASS-down ×2; **P0-PASS-up NOT CAUGHT** |
| M4 | loss λ 0.75 → 0.76 | P0-TWO ×2 only; **every Shadow P0-MAP and P0-DRIVE check NOT CAUGHT** (the claimed constants are not pinned) |
| M5 | D replaced by one forecaster's squared prediction | P3-VAR only; **P3-D-NEG NOT CAUGHT** |
| M6 | multiplicative noise on the sendings (1 + e) | P1-NOISE, P3-B-DIRECT |

## Adversarial inputs tried

- Smallest size, n = 3: closure holds, and unequal rates separate.
- Strong noise 0.3, with negative sendings: closure holds.
- Gain 1e4 for silence: the linear part is unchanged at −0.75.
- A(0) = 0 for fast places: the claim fails (F1).
- Fresh seed 2027 for the sweeps: the result reproduces.
- The gain given as an input: the misfit reading survives.
- Scales 0.35 and 0.45 for the totals pair: no separation.

## Not checked

- The 48-band sweeps and sections D and E with a new seed (runtime).
- Area-even Shadow.
- P2 Tikhonov numbers.
- The P0-NOISE ignition fractions.
- The rate^(2/3) law itself, beyond the owner's numbers.
- Global completeness of the branches: disconnected branches.
- The P0-STAB 499/499 count.
- F0's calibration gate.
- Whether the Krasnoselskii and Tikhonov hypotheses hold away from zero.

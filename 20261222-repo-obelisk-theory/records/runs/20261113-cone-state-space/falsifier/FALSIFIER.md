# Falsifier report, Gate 0: T1 and T2 (tracker #203)

Agent-written 2026-11-13 by the falsifier subagent of the worker session in worktree `claude/cone-state-space-af3d66` (Ratchet role, software only). Everything here is computation on the records' encoding. Nothing is adopted. No law, normalisation or cell weighting is chosen. Where the result depends on such a choice, the report says so and leaves the choice open. No commits, no network, no downloads. Python: `/Users/will/Developer/obelisk/package/.venv/bin/python -I` (numpy 2.5.4, scipy 1.18.1). The dynamics use exact `fractions.Fraction` wherever a statement is exact. Floats are used only for logarithms, matrix exponentials and fits.

## Findings first

1. **On the records' own discrete step, T1 is refuted.** Under item 5's conditions, the records' step `flowStep τ (halfRate p q)` raises H, and it does so at every step size, including every size at which the step matrix is nonnegative. The cleanest case starts from an exact folded product, where H = 0. If the marginal m is not stationary, one step gives exactly U' = m'm'ᵀ − τ²δδᵀ, with δ = Gm and m' = m + τδ. That is not a product, so H > 0 after one step. Its size is ½τ⁴(Σδᵢ²/m'ᵢ)² to leading order: the ratio to that prediction is 1.000000 at small τ, for n = 3..7 (`f4` A). In the runs (`f2`), the first step from an exact folded product takes H from 0 to between 1.8e-8 and 7.7e-6 at τ = τ₀/10, and to between 2.7e-4 and 5.4e-2 at τ = τ₀. Here τ₀ = 1/(largest out-rate), the largest step whose matrix is nonnegative. Random and adversarial starts also rise. Counting runs with any rise above 1e-12, out of 186: 66 at τ₀/10, 75 at τ₀/2 and 77 at τ₀. The largest single rise was 0.53 (a point mass at n = 7, τ = τ₀). At 3τ₀/2 and 3τ₀ most runs leave positivity, and H stops being defined.
   - The reason is exact. On the square the records' step is I + τ(G⊕G) = ½(K⊗I) + ½(I⊗K), with K = I + 2τG (`f4` B, exact). Each branch is a product channel, so data processing applies to each one. The mixture of the two is not a product channel, so data processing says nothing about it. The product step (I+τG)⊗(I+τG) never raised H on the same starts (`f4` C). That step is not the records' law, and nothing here proposes it.
2. **In continuous time, and in rate form, T1 holds on the records' encoding, and it holds by construction.** The tests were:
   - **Continuous runs:** 186 runs of v(t) = exp(tM)v₀, with M the generator of `halfRate p q`. They covered n = 3..8, positive rational rates, random starts and adversarial ones: wall-heavy, wall-light, near-product at 1e-3 and 1e-6, amounts of 1e-9, a point mass, a cone product, a stationary product and a reflection-symmetric start. The largest rise of H was 8.1e-30 (`f2`).
   - **Rate form:** dH = Σ U̇ log(U/(m mᵀ)) along the records' own rate `netFlow halfRate` is ≤ 0 at every one of 252 starts. The largest value was −1.4e-7, and it is exactly 0 at folded products. It agrees with a central difference of exp(tM) to 6 or more digits (`f5` A).
   - **Why this is automatic:** the monotonicity is the data-processing inequality for two independent walkers, and it needs nothing from the cone beyond item 5. Item 5 (re-verified exactly, `f1` A) plus the square's generator being exactly G⊗I + I⊗G (`f1` B) make the unfolded run two independent copies of the one-line chain. In 240 runs with dense random generators, not birth-death and not reversible, the same or different on the two coordinates, H never rose: the largest rise was 8.4e-32 (`f4` D).
   - **The zero set:** "zero exactly on folded products" is Gibbs' inequality.
3. **The late decay ratio of 4 holds for generic starts only.** In continuous time the dependence in mode (a,b) has a fixed coefficient d_ab = c_ab − c_a0 c_0b, so the late rate of H is 2·min{λ_a + λ_b : d_ab ≠ 0}. That equals 4λ₁ exactly when d₁₁ ≠ 0.
   - **Generic starts:** for all 144 generic runs, the exact prediction is 4.0000. The fits give 3.92 to 4.20, because they use finite windows and in some cases λ₂ is close to λ₁.
   - **Reflection-symmetric starts:** when the rates are reflection-symmetric, starts with the same symmetry give 4λ₂/λ₁. The values were 6.0, 13.66, 104.93, 28.74, 4.26 and 4.13 (`f2`). With every rate one they were 12.000, 13.657, 14.472 and 14.928 for n = 3..6 (`f4` G).
   - **Starts with d₁₁ = 0:** float starts built with d₁₁ = 0 give 2(λ₁+λ₂)/λ₁, namely 8.21, 7.58 and 6.67, until round-off brings mode (1,1) back.
   - **The discrete step:** the exact mode formula c_ab(1−τ(λ_a+λ_b))^t − c_a0 c_0b((1−τλ_a)(1−τλ_b))^t matches simulation to 3.6e-8 (`f4` H). For τ ≤ τ₀/2 the asymptote is −4 ln(1−τλ₁)/τ, which is 4λ₁(1 + O(τλ₁)). Over practical windows the rate is instead −2 ln(1−2τλ₁)/τ, because the two factors differ only by τ²λ₁², and the asymptote takes over only after about 1/(τλ₁)² steps. At τ = τ₀, in 17 of 144 generic runs the late decay is set by a high mode near −1, with ratios as low as 2.56. At 3τ₀/2 the ratios go as low as 0.27.
4. **T2: when the fold's conditions are broken, hidden information is created at second order from exact products.** It is created at every product tried, under every broken law and by both measures (`f3`; n = 3..7, two rate draws). The cases tested:
   - **Two measures:** H_unf is the shared information of the unfolding. D_OB is the relative entropy to C-074's out-and-back, computed by C-074's closed form. Alternate scaling on the region agrees with the closed form to 3e-16 (`f1` F).
   - **The three ways of breaking the conditions:** (i) half cells with two profiles; (ii) whole cells with one profile; (iii) the plain triangle with moves across the diagonal blocked. On the records' encoding, (iii) *is* (ii). The square's rates restricted to the places equal `wallRate p q p q` exactly, for n = 2..7 (`f1` G). A fourth law was added: whole cells with two profiles, which is C-072 items 1 to 4's law.
   - **How much:** each measure grows as κt² from its own products. κ was checked against exp(tM) at t = 1e-2, 1e-3 and 1e-4, and converges. The ranges were: for H_unf, κ from 0.31 to 11.2 for (i), from 0.35 to 6.3 for (ii), and from 0.32 to 14.6 for whole cells with two profiles; for D_OB, from 0.03 to 12.1. The long-time values are the stationary states. Under (ii), H_unf tends to a positive value between 1.9e-3 and 5.1e-2, and D_OB tends to 0. Under (i), both stay positive: H_unf between 2.9e-2 and 0.43, D_OB between 1.5e-3 and 1.5e-2.
   - **Where, at first order:** the measure of creation is the rate of each unit square's log difference of +1 −1 +1 −1 (`f3c`).
     - Whole-cell laws with D_OB: every wall square, and no deeper square. That is exactly C-072 item 3; the rate −Q/u was re-verified exactly in `f1` E.
     - Half cells with two profiles, with H_unf: every wall square, no deeper square, and the square's diagonal half-squares (k,k),(k+1,k+1) against (k+1,k). Those half-squares are not among C-069's squares, but the unfolding needs them. One of 10 cases had one of these rates at zero by coincidence.
     - **When the measure's notion of product and the law's cell weighting disagree:** this covers the half-cell laws with D_OB, and the whole-cell laws with H_unf. The first order then also reaches every square one row in from the wall (b = a − 1), and nothing beyond it. This holds in all cases with n ≥ 4.
   - **From random starts (60 per law, continuous time):** under (i), H_unf rose in 58 and D_OB in 45. Under (ii), H_unf rose in 46 and D_OB in 41. Under whole cells with two profiles, H_unf rose in 57 and D_OB in 35. Under the fold law itself H_unf never rose, but **D_OB rose in 41 of 60**, and κ > 0 from every cone product.
5. **The two zero sets differ by C-057's area weight. This is an encoding choice the software cannot make.** H_unf is zero on folded products: v = m_k² on the surface and 2m_d m_a below it. D_OB is zero on C-074's products f(d)g(a), with every place counted once. A uniform pattern has D_OB = 0 but H_unf from 0.040 to 0.059 for n = 3..7. A folded product has H_unf = 0 but D_OB > 0. At n = 2 every positive pattern is a C-074 product, so D_OB ≡ 0. The exact relation (`f4` F, agreement to 8.9e-16) is a Pythagorean identity: H_unf(v) = KL(v‖v*) + KL(v*‖folded product with v*'s marginal), where v* is the fit of (area weight) × (cone product) to v's two readings. So T1's H is C-074's "what the readings lose" only after the surface row is re-weighted as half cells, plus a term for the asymmetry between the two factors. This bears on T4 and T5 and is left to the session.
6. **Item 5 allows any real rates, and with a negative rate T1 fails.** With p[0] = −1/5, all 80 positive starts left positivity within t = 5, and in 79 of them H rose before that (`f4` E). T1 needs nonnegative rates.

**Gate verdict.** As stated, "never increases under the cone's law" is false for the records' discrete step. It is true in continuous time, which the Lean encoding does not define, and in rate form along `netFlow halfRate`. In both of those forms it is true by construction (data processing plus item 5). I recommend restating T1 before any Lean work. The rate form needs only finite sums: the part of dH due to each walker is Σ_j of the derivative of KL(U(·,j) ‖ m·m_j) under that walker's generator. The terms in log m_j and (Gm)ᵢ cancel, and each part is ≤ 0 by the log-sum inequality. Alternatively, T1 can be restated for a product of one-walker stochastic maps. Applying "data processing for finite stochastic maps" to `flowStep` on the square would target a false statement. The late ratio of 4 should be stated as generic (d₁₁ ≠ 0), not universal.

## What is automatic and what is not

- **Automatic once item 5 holds**, which needs only positive rates. Monotonicity in continuous time follows from data processing. Zero exactly on folded products is Gibbs' inequality. The late rate 4λ₁ for d₁₁ ≠ 0 follows from the spectral structure of two independent copies. The marginal m following the one-line law is item 6 itself. None of these uses anything about the cone except item 5.
- **Not automatic, and false:** monotonicity under the records' discrete step. The ratio 4 for every start. The identification of T1's H with C-074's out-and-back divergence. Monotonicity with negative rates.
- **Not automatic, and true (T2):** creation when the fold's conditions break. It happens at second order, with κ > 0. At first order it sits at the wall squares (plus the diagonal half-squares for the unfolding measure), and one row deeper when the measure and the law weight the surface differently. Stationary states carry positive hidden information unless the measure matches the law's cell weighting.

## Encoding reproduced first (part 1)

`f1_encoding.out` has 68 checks, all of which pass, and all are exact rationals unless marked float:
- **Item 5:** `fold_netFlow`, and `fold_flowStep` at τ = 1/7, −3/2, 5 and 1/1000, for positive and for signed patterns, n = 2..6. Read-back by `unfold_inv`.
- **The square's law:** the generator equals G⊗I + I⊗G exactly. The cone run exp(tM)v₀ unfolds to P U₀ Pᵀ (float, relative error ≤ 4.4e-15).
- **Item 6:** addArr(½) = rowTot(fold), and addArr after a step equals the one-line step.
- **Item 6's two counterexamples:** `wholeCells_not_law` and `twoProfiles_not_law` reproduce, with the Lean patterns, at τ = 1, 1/3 and −5/2.
- **Item 4:** the wall rate is (n+1)/((k+1)(n−k)), it times u is n+1, and deeper squares are 0, for n = 3..8.
- **Item 3:** −Q/u at wall squares and 0 deeper, with four random profiles.
- **C-074:** the closed form against alternate scaling, with equal readings and zero minors.
- **(iii) = (ii):** shown exactly.

The transcription is in `cone_lib.py`. Each function names the Lean definition it copies: `nbRate`, `rectRate`, `coneRate`/`wallRate`, `halfRate`, `halfRate4`, `sqRate`, `netFlow`, `flowStep`, `fold`, `coneA`, `dnL`/`acL`/`addArr`, the corners `c0..c3`, and `outBack` by `outBack_explicit`.

## Files

- `cone_lib.py`: the encoding, information measures, the one-walker spectrum, and mode predictions for continuous and discrete time.
- `f1_encoding.py` / `.out`: part 1.
- `f2_t1_fold.py` / `.out`: part 2. Continuous and discrete runs, per-case lines, then a summary.
- `f3_t2_broken.py` / `.out`, `f3c_parse.py` / `.out`: part 3.
- `f4_automatic.py` / `.out`: part 4. Creation identity, mixture identity, product step, data processing, negative rate, zero sets and Pythagorean identity, non-generic decay, discrete mode formula.
- `f5_rate_form.py` / `.out`: T1 in rate form, broken laws in rate form, and the Taylor behaviour of the discrete step.
- `debug/dbg_disc.py` / `.out`: one case of discrete local decay rates against the mode prediction. A debugging aid, kept as evidence.

## How to reproduce

From any directory:

    PY=/Users/will/Developer/obelisk/package/.venv/bin/python
    D=/Users/will/Developer/obelisk/.claude/worktrees/cone-state-space-af3d66/records/runs/20261113-cone-state-space/falsifier
    $PY -I $D/f1_encoding.py > $D/f1_encoding.out
    $PY -I $D/f2_t1_fold.py  > $D/f2_t1_fold.out     # about 28 s
    $PY -I $D/f3_t2_broken.py > $D/f3_t2_broken.out  # about 20 s
    $PY -I $D/f3c_parse.py   > $D/f3c_parse.out      # reads f3_t2_broken.out
    $PY -I $D/f4_automatic.py > $D/f4_automatic.out
    $PY -I $D/f5_rate_form.py > $D/f5_rate_form.out

Seeds are fixed. A rerun on 2026-11-13 reproduced every `.out` byte for byte, apart from the header line and the `elapsed` line.

## Run log (what was overwritten, and what remains unverified)

- **f2:** first a smoke test on n = 3,4, written to the session scratchpad and not kept. Then two full runs. The first full run fitted over the window H₀·[1e-15, 1e-4] and had no exact discrete prediction. Its continuous generic fits were 3.97 to 4.20, with a largest difference of 5.06e-2 from the mode prediction. The second full run moved the fit window later and added the exact discrete prediction. The first full run's `.out` was overwritten. Its verdicts were the same: no continuous rise, and the same counts of discrete rises (66, 75, 77, 53 and 23). The one difference was at 3τ₀/2, where it counted 159 runs leaving positivity against 160 now, because the float run's stopping rule changed.
- **f3:** run three times. The changes were the t = 1e-4 κ check, the list of deeper squares hit, and the how-much summary. Seeds are fixed, and each earlier output was a subset of the next.
- **f4:** first run, part H divided the error by the dependence after it had decayed to float zero, and printed a relative difference of 8.74e+275 for n = 3, τ = τ₀. This was a measurement artefact. The fix compares only while the dependence is above 1e-8 of its start, and the corrected value is 3.6e-8. The first output was overwritten. Parts A to G were unchanged.
- **Not verified:**
  - n > 8, and rates outside [1/6, 6].
  - Continuous time is computed by `scipy.linalg.expm`, not exactly. Its monotonicity rests on data processing and on the rate form; the floats only corroborate it.
  - The second-order coefficients are exact rationals for D_OB (an exact central difference with h = 1e-40) and for H_unf. The checks against exp(tM) are float.
  - The meaning of (iii) is my reading. On the records' encoding it coincides with (ii). If the brief meant a different law, the lead should say so.
  - Nothing here touches Lean. No claim is made about prior art.

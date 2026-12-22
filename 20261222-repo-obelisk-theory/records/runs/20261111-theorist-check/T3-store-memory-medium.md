# T3: the inside's store, the memory example, the medium (theorist check)

Agent-written (alpha-trion), 2026-11-11, **tracker #163**. Worker session on branch `claude/activation-l2-answer-0de6a4`; this report adopts nothing and changes no record.

**Read:** `records/runs/20261111-structure-methods/FINDINGS.md` section 2 (C-045 and C-042 paragraphs), `review-A.md` findings 5 and 16, `review-B.md` finding 18, sweeps 1, 3, 4, 7 and 8 at the named sections; records C-042, C-045, C-049 and the Lean modules `InteriorStore`, `CoupledMemory`, `MediumWalk` on branch `claude/session-e13cf057-20261111` at commit `c2a9ea2e92ae182f13f659b474896ab0d7a53133`. The main checkout is at that same commit and the three module sources there are byte-identical to the branch, so the built library is the branch's. `records/runs/20261111-surface-questions/coupled_example.py` for the added two-speed law.

**Files:** Lean `lean/T3_StoreMemoryMedium.lean` (sha256 `360206607a9b…c160c9`); exact checks `t3_checks.py` (standard library, `fractions`; sha256 `1c838cfab74d…d36688`).

**Lean build.** `sh records/runs/20261111-theorist-check/leancheck.sh records/runs/20261111-theorist-check/lean/T3_StoreMemoryMedium.lean`, Lean 4.34.0 (commit `293d5d0c`), against the main checkout's built library (read only). Exit 0; no errors, no warnings. 70 `#print axioms` lines (55 new theorems and 15 record theorems relied on), every one `[propext, Classical.choice, Quot.sound]`. No `sorry`, `admit`, `axiom` or `native_decide` in the file. Log sha256 `8d202287c666…f40b40`. `python3 -I t3_checks.py` ends `ALL PASS`.

**Standing.** Every law used here is unapproved. `plainRate`, `storeRate`, `answer`, `placeRate`, `step`, `walk` and `walkRem` are the records' ADDED candidate encodings. The definitions added here (`plainStep`, `plainIter`, `steppedNoLoss`, `steppedLoss`, `leakIter`, `levyArea`, `headingPath`) are marked `ADDED candidate encoding, adopts nothing` in the file. Three laws here are not on file and are stated as "if this law is added": light that varies in time, the stepped forms, and the place's two-speed motion. Nothing is read as activation. No application motivates anything here.

---

## 1. A test needing no knowledge of the uptake constant

**Before and after, in plain words.** Take two patches with the same loss rate. One takes in strongly under bright light, the other weakly under dim light. Before the identity, you would have to know each patch's uptake constant to say anything about how they relax. After it, take each patch's room left below full at rest and multiply it by its speed of return. The two products are the same number, the loss rate. The surviving shape is unchanged: one rest per light level, reached along one exponential. What the identity adds is a check that needs no uptake constant.

**1. Exact statement.** Let κ, I, λ be real with κI + λ ≠ 0, ρ* = κI/(κI + λ) (`plainRest`) and θ = κI + λ. Then (1 − ρ*)·θ = λ. If κI + λ > 0 (implied by κ > 0, λ > 0, I ≥ 0), every run of dρ/dt = `plainRate κ I λ ρ` on [0, ∞) satisfies ρ(t) − ρ* = (ρ(0) − ρ*)e^{−θt}.

*Stepped version (an added law).* ρ_{n+1} = ρ_n + τ·`plainRate`(ρ_n). The rest is the same ρ*, and the deviation is multiplied by f = 1 − τθ at each step: ρ_n − ρ* = f^n(ρ_0 − ρ*). The observable identity becomes **(1 − ρ*)(1 − f) = τλ**, the share lost per step, again free of κ and I. Where it makes sense:
- For 0 < τθ ≤ 1 (0 ≤ f < 1), each step is a weighted average of the current value and ρ*. The iterate stays in [0, 1] and approaches monotonically. This is the range where "factor per step" reads as a return speed.
- For 1 < τθ < 2 the iterate still converges but overshoots, and it can leave [0, 1]. Example: κ = I = 1, λ = 3, τ = 3/7, start at 1; one step gives −2/7.
- For τθ ≥ 2 the deviation never shrinks.

The identity holds algebraically for every τ.

**2. Verdict: TRUE AS STATED** (FINDINGS: "one minus the rest level, times the speed of return, equals the loss rate, whatever the arrivals"), provided the arrivals are steady over the measuring window, as FINDINGS says. Review A 16's wording, "needing no knowledge of κ, with arrivals held steady", is the exact one.

**3. Proof.** On paper: 1 − ρ* = λ/θ, so (1 − ρ*)θ = λ. `plainRate_eq` gives plainRate = −θ(ρ − ρ*), so the continuous deviation solves x' = −θx and the step multiplies it by 1 − τθ. Then 1 − f = τθ and (1 − ρ*)τθ = τλ.

Lean:
- `room_times_speed` and `room_times_speed_same`: two patches with equal λ have equal products.
- `deviation_decay`, which restates the record's `plain_closed_form`.
- `plainStep_dev`, `plainIter_closed`, `stepped_identity`.
- `plainStep_mem`: [0, 1] is kept for 0 ≤ τθ ≤ 1.
- `plainIter_tendsto`: convergence for 0 < τθ < 2.
- `plainIter_no_decay`: no decay for τθ ≥ 2.
- `plainStep_leaves`: the exits from [0, 1].

**4. Numbers.** Three exact (κ, I) pairs at λ = 1/2 give the product 1/2. The stepped closed form and identity hold exactly for three step sizes each (`t3_checks.py` §1).

**5. For the record (proposal).** C-045 item 1 could add the identity: "(1 − ρ*)(κI + λ) = λ: patches with equal loss under steady light have equal (room left) × (speed of return), whatever their uptake constants; in a stepped reading with per-step factor f, (1 − ρ*)(1 − f) = τλ, meaningful as a return speed for 0 < τ(κI + λ) ≤ 1." It is a consequence of item 1's law, not new evidence. ρ* and θ are estimated quantities in any use, and the law has a fixed light.

---

## 2. When the clock matters

**Before and after.** Two patches receive the same total light, one in two equal doses and one in a single dose. Under the continuous law with no loss they end equally hard. Stepped, the single dose leaves the patch harder. With loss, the patch that got its light last is harder. So "only the total matters" survives in exactly one of the three readings.

**1. Exact statements.** Varying light is an extension, not on file: `plainRate` has I fixed, as review A 5 notes.

(a) Let I be any function with antiderivative J (J' = I). Then ρ(t) = 1 − (1 − ρ_0)e^{−κ(J(t)−J(0))} solves ρ' = κI(t)(1 − ρ). Every solution on [0, ∞) has this form. Two lights with the same total J(T) − J(0) and the same start give the same ρ(T). For continuous I, J(t) = ∫₀ᵗ I.

(b) Stepped, no loss: ρ_{n+1} = ρ_n + κa_n(1 − ρ_n). Then 1 − ρ_N = (1 − ρ_0)∏(1 − κa_n), so any reordering gives the same result. The total does not determine the result: for every κ ≠ 0, ρ_0 ≠ 1 and S ≠ 0, the splits (S, 0) and (S/2, S/2) differ by exactly (1 − ρ_0)κ²S²/4, with (S, 0) harder. Reviewer's example: κ = 1/2, ρ_0 = 0, (1, 1) gives 3/4 and (2, 0) gives 1.

(c) With loss, order matters. Stepped with per-step loss share μ: ρ_{n+1} = ρ_n + κa_n(1 − ρ_n) − μρ_n. With κ = μ = 1/2 and ρ_0 = 0, arrivals (1, 0) give 1/4 and (0, 1) give 1/2. Continuously: light I for one unit of time and then none, against none and then I, gives ρ(2) = ρ*(1 − e^{−θ})e^{−λ} against ρ*(1 − e^{−θ}). They differ whenever λ > 0 and κI > 0.

**2. Verdict.** FINDINGS (as corrected by review A 5): **TRUE AS STATED.** Sweep 4's original "(exact in the stepped form)" is **FALSE**, with counterexample (1, 1) against (2, 0). FINDINGS omits the loss case: with loss, order and timing both matter, in both forms.

**3. Proof.** (a) (1 − ρ)e^{κ(J−J(0))} has derivative e^{κ(J−J(0))}(−ρ' + κI(1 − ρ)) = 0, so it is constant. Its existence follows from differentiating the formula. (b) 1 − ρ_{n+1} = (1 − ρ_n)(1 − κa_n), and multiplication commutes. The split difference is (1 − κS/2)² − (1 − κS) = κ²S²/4. (c) Direct computation.

Lean:
- (a) `noLoss_formula_solves` (any antiderivative), `noLoss_formula_solves_integral` (∫₀ᵗ I for continuous I, by the fundamental theorem of calculus), `noLoss_closed_form` (uniqueness), `noLoss_only_total`.
- (b) `steppedNoLoss_prod`, `steppedNoLoss_perm` (any list permutation), `steppedNoLoss_example`, `steppedNoLoss_split_matters`.
- (c) `steppedLoss_order_matters`.
- The continuous case with loss is on paper only. A Lean run across the switch time needs a piecewise derivative, which I did not build.

**4. Numbers.** 3/4, 1 and 175/256 ≈ 0.684 (four steps of 1/2), against 1 − e^{−1} ≈ 0.632 continuous. All 24 orders of four arrivals give one value. The product form and the split difference hold at two parameter sets. With loss: 1/4 and 1/2 stepped; continuously (float) 0.3141 and 0.5179.

**5. For the record (proposal).** If C-045 ever takes a varying light, it should say: "with no loss, under the continuous law, the final hardness depends on the light only through its total; stepped, it depends on how the total is split but not on order; with loss, order matters as well."

---

## 3. The memory example is a fold

**Before and after.** A patch and the one place that lights it, with the gain γ (how strongly the place answers what comes back) turned up slowly. Below a threshold gain the only rest is silence. At the threshold γ_c = 1 + 2√(λ/κ), a single lit rest appears at once with sending √(λ/κ) > 0, not growing from zero. Just above it, that rest splits into an upper lit state and a lower divide. Silence stays a rest, and stays stable, throughout. The surviving shape changes from one basin to two at a finite jump, which is a fold.

**What C-049 already proves** (checked: the theorems exist in the built library, which matches the branch, and their axioms are the three standard ones):
- `general_rest_iff` (κ, λ > 0, γ ≥ 1): the rests are silence, or e > 0 with κe² − κ(γ−1)e + λ = 0 and ρ(κe + λ) = κe.
- `general_two_roots` (strict discriminant): the two formulas e± are positive, distinct roots.
- Example only (κ = 1, λ = 3/4, γ = 3): `example_rest_iff`, `silent_attracting`, `lit_attracting` (with explicit neighbourhoods), `divide_saddle`, `divide_separates`.
- General: `two_slope_condition`, `jac_det_identity` / `saddle_iff_two_slope` (an algebraic identity in symbols), `coupled_three_rests`.

C-049 does not prove:
- the case 0 ≤ γ < 1;
- the "iff" for existence;
- the fold, or that e± are the only rests;
- the Jacobian entries or stability signs outside the example. C-049 item 6 says so itself: "derived in Lean for the worked example only".

**1. Exact statement** (patch `plainRate κ e λ ρ`, place `answer γ (ρe) = e`, κ, λ > 0, **γ ≥ 0**, over the whole (ρ, e) plane):
- (i) Silence (0, 0) is a rest for every γ.
- (ii) Every other rest has e > 0, is a root of the quadratic, and has ρ = κe/(κe + λ) ∈ (0, 1).
- (iii) A non-silent rest exists iff γ > 1 and (γ − 1)² ≥ 4λ/κ.
- (iv) At equality the non-silent rest is unique, at e = (γ − 1)/2 = √(λ/κ) > 0.
- (v) For (γ − 1)² > 4λ/κ there are exactly two, e± = ((γ−1) ± √((γ−1)² − 4λ/κ))/2, with ρ± = κe±/(κe± + λ) and κe₋² < λ < κe₊².

*Correction:* the hypothesis γ ≥ 0 is needed. With γ = −3, κ = 1 and λ = 4 there is a non-silent rest at (ρ, e) = (−1, −2), off the meaningful region.

*Stability under the added two-speed law.* The records have no law of change for the place. `CoupledMemory.placeRate` is the research session's addition: e' = τ(g(ρe) − e), with τ the "fast" speed ratio in `coupled_example.py`. The patch moves by ρ' = `plainRate κ e λ ρ`, with q = g′(ρe) = γ/(1 + ρe)².
- (vi) At silence the partial derivatives are −λ, κ (patch) and 0, −τ (place). The matrix [[−λ, κ], [0, −τ]] has determinant λτ > 0 and trace −(λ + τ) < 0 for every γ and every τ > 0. Its eigenvalues −λ and −τ do not depend on γ.
- (vii) At every non-silent rest, qρ = 1/(1 + ρe) < 1. The determinant satisfies det·(κe + κe² + λ) = τ(κe + λ)(κe² − λ), and the trace is < 0. So the upper state has det > 0 and trace < 0 (both eigenvalues in the left half-plane), and the lower state has det < 0 (a saddle), for every τ > 0. At the fold det = 0.

*C-049's general condition* k·r′·E·(q − 1) > λ(1 − q·r), on a branch with q·r < 1. The symbols:
- k: uptake constant (κ).
- r: share sent back at the store. Here the hardness is the share, r = ρ, so r′ = 1.
- E: the place's resting sending at that store (e).
- q: slope of the place's answer at what comes back, r·E.
- λ: loss rate.

On this family, the branch condition q·r < 1 holds automatically at every non-silent rest. The condition holds exactly when κe² < λ, which is the lower state: C-049's saddle. At the divide it holds and at the lit state it fails, which agrees with `example_two_slopes`.

**2. Verdict: TRUE WITH CORRECTION.**
- (a) The existence statement needs γ ≥ 0 (counterexample above), or restriction to e ≥ 0.
- (b) "Silent is stable at every gain" is linear stability, under the added law. A full attracting neighbourhood is proved only for the example (C-049 `silent_attracting`). For general γ it follows from the linearisation theorem, which is not in Lean here.
- (c) The rest of the FINDINGS sentence is correct as consequences of (vi) and (vii), under the added law:
  - "Appear together at finite size": e = √(λ/κ) > 0.
  - "No early warning" from silence: the rates at silence do not depend on γ.
  - "Going out from lit slows down first": the upper state's det → 0 as γ falls to γ_c.
  - "The example needs the place to be supplied from outside": the assumption is in the `CoupledMemory` header (review B 18).
- The lead's report that the example is proved in Lean as C-049 is **verified** for the example.

**3. Proof.**
- (ii) If ρe ≤ 0 the answer is 0, so e = 0 and then λρ = 0. If ρe > 0, cancelling e gives γρ = 1 + ρe. If ρ ≤ 0 this contradicts γ ≥ 0. So ρ > 0 and e > 0, and the patch's rest gives ρ < 1. For γ < 1, γρ < 1 < 1 + ρe, so there is no non-silent rest. For γ ≥ 1 this is C-049's `general_rest_iff`.
- (iii) A positive root forces γ > 1, since otherwise every term of the quadratic is positive. κ(2e − (γ−1))² = κ(γ−1)² − 4λ ≥ 0. Conversely, e₊ is a positive root.
- (iv) A double root.
- (v) Factorisation, plus e₊e₋ = λ/κ.
- (vi) Along both axes ρe = 0. Fully: |g(ρe)| ≤ γ|ρ||e| (`answer_le_mul`), so the place's rate is −τe plus terms of second order.
- (vii) With 1 + ρe = γρ, q = 1/((1 + ρe)ρ). Substituting ρ = κe/(κe + λ) gives the determinant identity. The trace is −κe − λ + τ(qρ − 1) < 0.
- The C-049 check uses `saddle_iff_two_slope` with r′ = 1.

Lean:
- `rest_iff_nonneg_gain`, `silence_rest`, `negative_gain_rest`.
- `nonsilent_exists_iff`, `fold_unique`, `fold_value`, `two_rests_exactly`, `roots_straddle`.
- Partial derivatives for general γ: `patch_hasDerivAt_ρ`, `patch_hasDerivAt_e`, `place_hasDerivAt_ρ`, `place_hasDerivAt_e`, `silence_partials`.
- `silence_det_trace`, `branch_condition`, `nonsilent_det_trace`, `nonsilent_det_sign`, `upper_stable_lower_saddle`, `two_slope_on_family`.
- Not in Lean: the full (Fréchet) derivative at silence, and nonlinear stability for general γ.

**4. Numbers.** Exact for six (κ, λ, e) points, each with γ = 1 + e + λ/(κe), including the example's (1, 3/4, 1/2) and (1, 3/4, 3/2) and a fold point (1, 1, 1). Each is checked at τ ∈ {1/100, 1, 20, 1000} for: the rest, the determinant identity, trace < 0, the sign rule, C-049's condition ⟺ det < 0 ⟺ κe² < λ, and qρ < 1. Also the fold at κ = 4, λ = 1 (e = 1/2), and the negative-gain witness.

**5. For the record (proposal).** C-049 could add a general-family statement for γ ≥ 0:
- the existence criterion, the fold value γ_c = 1 + 2√(λ/κ), e_c = √(λ/κ), and the two closed forms;
- under the added two-speed law, for every speed ratio: silence is linearly stable with rates −λ, −τ independent of γ; the upper state is linearly stable and the lower a saddle, by the determinant identity;
- its item 6 qualifier ("derived in Lean for the worked example only") could then be narrowed to "general γ, κ, λ with r = ρ".

All of this rests on unapproved laws.

---

## 4. A leaking store and the simplest excitation kernel

**Before and after.** Two arrivals reach a store that leaks. A plain leaking store responds to both together with the sum of its responses to each. The hardening store responds with less than the sum, because the first arrival has used up some of the room. And what it holds multiplies what comes back, instead of adding to a rate.

**1. Exact statement.** If s' = −λs + a(t) on [0, ∞) with a continuous, then s(t) = e^{−λt}s(0) + ∫₀ᵗ e^{−λ(t−u)}a(u)du: the convolution with the kernel e^{−λt}. Discrete (an added law): s_{n+1} = (1 − λτ)s_n + τa_n gives s_N = Σ_{n<N}(1 − λτ)^{N−1−n}τa_n + (1 − λτ)^N s_0. It is additive in the arrivals.

The hardening store differs in two ways, as exact formulas from `InteriorStore`:
- (i) The intake carries the factor for the room left: `plainRate κ I λ ρ` = −λρ + (1 − ρ)·κI, against −λs + a. In general, `storeRate k I λ r s` = k(1 − r(s))I − λs. As a result it is sub-additive: stepped, from 0, arrivals x then y give κx + κy − κ²xy.
- (ii) The store is the share sent back, which multiplies what arrives. In the memory example the place receives ρ·e (`placeRate` reads `answer γ (ρ * e)`). In the kernel reading, the store adds to a rate.

**2. Verdict: TRUE WITH CORRECTION.** FINDINGS's "they have the same form" holds only for the leak term and for intake linear in arrivals at fixed ρ. The two differences must be stated, as review B 18 says; FINDINGS carries them.

**3. Proof.** e^{λt}s(t) − ∫₀ᵗ e^{λu}a(u)du has derivative zero, so it is constant. The discrete form follows by induction. (i) and (ii) follow by expansion. Lean: `leak_conv` (continuous), `leakIter_conv`, `leakIter_additive`, `hardening_subadditive`, `hardening_vs_leak`.

**4. Numbers.** Random rational arrivals: the convolution and additivity hold exactly. The sub-additivity defect is exactly κ²xy.

**5. For the record (proposal).** A sentence for C-045 if wanted: "with ρ held fixed, the store's leak is the exponential kernel of a linear self-exciting process; the hardening store is a saturating, state-dependent variant: its intake is scaled by the room left (sub-additive), and it multiplies what comes back." It is a resemblance, not evidence.

---

## 5. The medium's two-heading walk (C-042)

**Before and after.** Follow only how much is heading down and how much is heading across, ignoring where. Before: a two-dimensional record over time. After: the pair always sums to what was sent, so it moves back and forth along one straight line. It encloses no area, and its whole course is fixed by one number per step, (1 − 2a)^t.

**(a) What `step` is.** The state is amounts at (strip index k, heading). The rules:
- At (k, down) after a step: (1 − a)·(down at k − 1) + a·(across at k − 1), and 0 at k = 0.
- At (k, across) after a step: (1 − a)·(across at k) + a·(down at k).

This is exactly the forward (master) equation μ_{t+1}(y) = Σ_x μ_t(x)P(x, y) of a walk whose heading keeps its value with chance 1 − a and switches with chance a, and which then moves: down raises k by one, across keeps k. The transition chances are P((k,D),(k+1,D)) = 1 − a, P((k,X),(k+1,D)) = a, P((k,X),(k,X)) = 1 − a and P((k,D),(k,X)) = a. These are chances only for 0 ≤ a ≤ 1 (`heading_matrix_stochastic`). Outside that range `step` is still a linear map on amounts.

The heading totals obey D_{t+1} = (1 − a)D_t + aX_t and X_{t+1} = aD_t + (1 − a)X_t, i.e. the matrix [[1 − a, a], [a, 1 − a]]. Its values are 1 on (1, 1) and 1 − 2a on (1, −1). **TRUE AS STATED.** Lean: `headingTot_step`, `heading_matrix_eigen`. The decay on (1, −1) is the record's `imbalance`; `downTot_eq` and `acrossTot_eq` are the closed forms. The transition-kernel restatement is on paper: it is the definition read line by line. As review A 16 says, the heading is "hidden" only when headings are not recorded, and the hidden state for arrivals is the pair (k, heading).

**(b) No order information at the second level.**
- Exact statement: the path t ↦ (D_t, X_t) lies on D + X = pD + pX (`walk_mass`). For any polygonal path on a line x + y = c, the discrete signed (Lévy) area between any two times is zero. **TRUE AS STATED, and stronger.** A path confined to a line has signature exp(increment) at every level, so it carries nothing beyond its end points.
- Definition (ADDED, `levyArea`): ½Σ_{m≤n<N}[(x_n − x_m)Δy_n − (y_n − y_m)Δx_n], which is exact for polygonal paths because the ½ΔxΔy terms of each piece cancel. It is not identically zero: (0,0) → (1,0) → (1,1) gives 1/2, checked in the script.
- Lean: `levyArea_line`, `headingPath_area_zero`, `headingPath_closed` (the path is a function of (1 − 2a)^t and the split alone).
- The "exp at every level" remark is on paper. Write the path as P_0 + f(t)v; the n-th iterated integral is v^{⊗n}(Δf)^n/n!.

**(c) Three estimates of the switching chance.** Sweep 1's P6 names three:
- (1) Baum–Welch with the heading hidden;
- (2) the slope of the log cast-point share against distance;
- (3) the decay of the heading imbalance.

The module has exact identities for (2) and (3), at cast length d = t + 1:
- `cast_point_share`: (pD + pX)(1 − a)^{d−1}. This determines a when pD + pX ≠ 0, d ≥ 2 and 0 ≤ a ≤ 1.
- `imbalance`: (1 − 2a)^{d−1}(pD − pX). This determines a only if pD ≠ pX. With an even split it is identically zero and carries nothing (`imbalance_even_split`).

The module has a further identity:
- `sq_step`: the sum of squares falls by exactly 2a(1 − a)Σ(down − across)². This gives only a(1 − a), which cannot tell a from 1 − a (`sq_fall_symmetric`).

(1) is not an identity of the module. It is a statistical fit that needs individual walker tracks with randomness and an emission model, and the module tracks deterministic amounts. **TRUE WITH CORRECTION:** "three estimates" should read "two exact identities of the module (the imbalance and the cast-point share), and one statistical estimator (Baum–Welch) that needs a noise model". On the module itself the two identities are deterministic functions of the same a and cannot disagree. Statistical independence is not defined there and nothing shows it, as review A 16 says. Lean: `three_identities`, which bundles the record's theorems.

**4. Numbers.** Exact for a ∈ {1/5, 2/3, 1/2} over ten steps: the totals matrix, the imbalance, the cast share, the squares identity, and zero area for every pair of times.

**5. For the record (proposal).** C-042 item 4 could say: "the heading totals follow the two-state chance matrix [[1 − a, a], [a, 1 − a]] (values 1 and 1 − 2a); their path lies on a line and carries no order information beyond (1 − 2a)^t". Its item 2/4 pair could then be named "two exact readings of a; the imbalance reading needs an uneven split".

---

## 6. Removal and the kernel's total

**Exact statement.** With removal e^{−γ} per step, the same on both headings, the amount at every index and heading at d = t + 1 is e^{−γd} times the smearing law (`removal_factorises`). So the total arriving is e^{−γd}(pD + pX) (`removal_total`), strictly below pD + pX when γ > 0 and pD + pX > 0 (`removal_lowers`). Smearing alone keeps the total (`walk_mass`) and only redistributes it over strip indices, which land at distinct heights (`landing_in_strip`).

**Verdict: TRUE AS STATED.** The citations hold. Two qualifications. "Patches" stands in for landing points; how strip indices group into patches is an encoding step that is not on file. And "a self-exciting reading" is sweep 8's reading (Judgment), not the record's.

**Numbers.** With q = 2/3 standing for e^{−γ}, the total is q^{t+1}(pD + pX) exactly for t < 8.

---

## Summary

| Candidate | Verdict | Paper | Lean (new theorems) | Not proved |
|---|---|---|---|---|
| 1 Test free of κ (continuous and stepped) | TRUE AS STATED (arrivals steady) | yes | `room_times_speed`, `room_times_speed_same`, `deviation_decay`, `plainIter_closed`, `stepped_identity`, `plainStep_mem`, `plainIter_tendsto`, `plainIter_no_decay`, `plainStep_leaves` | none |
| 2a Continuous, no loss, total only | TRUE (extension of the law, not on file) | yes | `noLoss_formula_solves`, `noLoss_formula_solves_integral`, `noLoss_closed_form`, `noLoss_only_total` | none |
| 2b Stepped, no loss: order no, split yes | TRUE AS CORRECTED; sweep 4's "exact in the stepped form" FALSE | yes | `steppedNoLoss_prod`, `steppedNoLoss_perm`, `steppedNoLoss_example`, `steppedNoLoss_split_matters` | none |
| 2c With loss, order matters | TRUE (absent from FINDINGS) | yes | `steppedLoss_order_matters` | continuous case with loss in Lean |
| 3 Memory example is a fold | TRUE WITH CORRECTION (needs γ ≥ 0; stability is linear and under an added law) | yes | `rest_iff_nonneg_gain`, `negative_gain_rest`, `nonsilent_exists_iff`, `fold_unique`, `fold_value`, `two_rests_exactly`, `roots_straddle`, partial-derivative theorems, `silence_det_trace`, `branch_condition`, `nonsilent_det_trace`, `nonsilent_det_sign`, `upper_stable_lower_saddle`, `two_slope_on_family` | Fréchet derivative at silence; nonlinear stability for general γ |
| 4 Leaking store = exponential kernel; two differences | TRUE WITH CORRECTION (the differences are needed) | yes | `leak_conv`, `leakIter_conv`, `leakIter_additive`, `hardening_subadditive`, `hardening_vs_leak` | none |
| 5a `step` is the forward equation; totals matrix | TRUE AS STATED | yes | `headingTot_step`, `heading_matrix_eigen`, `heading_matrix_stochastic` | the kernel restatement (definitional, on paper) |
| 5b No second-level order information | TRUE AS STATED (stronger: none at any level) | yes | `levyArea_line`, `headingPath_area_zero`, `headingPath_closed` | "every level" remark (paper) |
| 5c Three estimates of a | TRUE WITH CORRECTION (two identities and one statistical fit; imbalance blind at even split) | yes | `three_identities`, `imbalance_even_split`, `sq_fall_symmetric` | Baum–Welch (not a module identity) |
| 6 Removal lowers, smearing conserves | TRUE AS STATED (citations hold) | yes | `removal_total`, `removal_lowers` | none |

## Statements in FINDINGS that are false or need correction (this group)

1. Sweep 4's "(exact in the stepped form)" is false, as review A 5 found. FINDINGS's corrected sentence is right. It omits that with loss, order matters too.
2. Memory example: the existence condition "γ > 1 and (γ − 1)² ≥ 4λ/κ" needs γ ≥ 0 (counterexample γ = −3). "The silent state is stable at every gain" should read "linearly stable at every gain and every speed ratio, under the added two-speed law; attracting with an explicit neighbourhood proved only for the example".
3. C-042: "three estimates" is two exact identities and one statistical estimator. The imbalance reading gives nothing at an even split, and the squares identity gives only a(1 − a).
4. The kernel resemblance ("they have the same form") needs the two differences: room left (which makes it sub-additive) and the multiplicative share. FINDINGS carries them; the sweep's bare phrase would not.

## What I did not check

- The continuous law with loss and varying light, in Lean.
- Nonlinear stability of silence and of the upper state for general γ. The linearisation theorem is not used in Lean.
- The Fréchet derivative at silence, beyond the paper bound.
- Any statistical property of the three estimators.
- Sweep 8's lag claims about kernel peaks (P5).
- Any claim outside this group.

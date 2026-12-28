# T1, the loop's switch: the theorist's check (tracker #163)

Agent-written 2026-11-11 by `alpha-trion` (theorist check, tracker #163), in the worker checkout on branch `claude/activation-l2-answer-0de6a4`. Nothing here is adopted, approved or proposed as theory. It is a check of candidate statements in `records/runs/20261111-structure-methods/FINDINGS.md` section 2 ("C-044, the loop", first five bullets) and the hysteresis claim behind section 1 row C2 and section 6. No record, theory text, approval, ledger or tracker was changed. Nothing is committed.

**Commits read.** Records and Lean on `claude/session-e13cf057-20261111`: first at `c2a9ea2e92ae182f13f659b474896ab0d7a53133`, then, after the coordinator's message, at `5b543b9472e776776dacd1187c75e1eaab64b31e`. `Obelisk/SurfaceLoop.lean` is identical at both and identical to the main checkout's copy, which the compile reads. The later head adds C-051 (`Obelisk/RecordSharpenings.lean`) and C-052. C-051 was read and is cited below; it is not imported, so this file depends only on `Obelisk.SurfaceLoop`.

**Files.** Lean: `lean/T1_LoopSwitch.lean` (1001 lines, sha256 `7315269426665907579fa7fe3e29442941f14f4dc4951827029eca57f46a8370`). Script: `t1_checks.py` (sha256 `3c058b72293c506a62eac68751dc7277afff21c5873b764d712f7af84c273e40`, standard library only; it prints `ALL PASS`).

**How to check.** From the worktree root: `sh records/runs/20261111-theorist-check/leancheck.sh records/runs/20261111-theorist-check/lean/T1_LoopSwitch.lean` (Lean 4.34.0, commit `293d5d0c`; it reads the main checkout's built library; about 5 s). Result: exit 0, no errors, no warnings, and 34 axiom reports, every one `[propext, Classical.choice, Quot.sound]`. Log sha256 `e54ec350c34fb23f5b722a4f6e498cb57abb7ec73ad660b375528babecdb0935`. The file has no `sorry`, `admit`, `native_decide` or `axiom`. Then `python3 -I records/runs/20261111-theorist-check/t1_checks.py`. No `lake` was run.

## The picture first

Think of one place on the cone whose output comes back to it, multiplied by the round trip λ and answered through a response g that starts with slope γ and then levels off. Before the switch (γλ < 1) whatever is sent fades: silence is the only resting state. Push gain times return past one and a lit state appears. The question in candidates 2 to 4 is what that lit state looks like just past the switch. Is it a straight ramp out of zero, a steep square-root rise, or a flat start? And how slowly does a disturbance die out near the switch?

The answer does not change the surviving shape. At every gain there is still at most one lit pattern, it rises out of zero continuously (no jump), and for many places it lies along the leading pattern v of the round trip. What changes with the response is only how fast the lit pattern grows out of zero: in proportion to ε = γλ − 1, as √ε, or as ε². The record's class allows all three.

## Overlap with C-051 (read at `5b543b94`)

C-051 (agent-written, `proved`) already proves the following for **one place**: membership in the class and the size of the lit state for `γy/(1+y)` (exactly ε/λ), `γy/√(1+y²)` (exactly √(ε(2+ε))/λ) and `γy/(1+√y+y)` (between ε²/((1+ε)²λ) and ε²/λ); two one-sided power bounds (`lit_pow_ge`, `lit_pow_le`); the **weighted** ceiling Σ w·e ≤ γ Σ w·f /(1 − γλ) and its one-place form (`below_switch_weighted`, `below_switch_one`, `bound_loose_example`); and that uniqueness needs coupling (`diag_three_states`). C-051 says the following are proved nowhere: the many-place size law, the place-by-place ceiling, the tanh identification, and slowing down.

My `rat_state`, `response_rat`, `response_root` and `root_state_bounds` are independent re-proofs of C-051 item 1. They were written before the coordinator's message and are kept only as cross-checks. They agree with C-051. My lower bound for the square, (ε − ε²)² ≤ λe, is slightly weaker than C-051's ε²/(1+ε)², because (1−ε)(1+ε) ≤ 1. Everything else below is new relative to C-051.

## Candidate 1. One response gives the mean-field magnet

**1. Exact statement.** For γ > 0, g(y) = tanh(γy) on all of ℝ satisfies every clause of `Response g γ`: it is monotone, zero at zero, bounded above (by 1), tanh(γy)/y is strictly decreasing on y > 0, and tanh(γy)/y → γ as y → 0⁺. No extension off the non-negative reals is needed. With it, the loop map is e ↦ tanh(γ(Te + f)). Under e ↔ m, T ↔ J, γ ↔ β, f ↔ h this is the naive mean-field equation m = tanh(β(Jm + h)), restricted to m ≥ 0, J ≥ 0, h ≥ 0. For symmetric J ≥ 0 with a positive leading vector, the record's switch γλ = 1 (`switch_on_iff_symm`) is the mean-field critical point β λ_max(J) = 1. The same holds for g(y) = γ max(y,0)/(1 + max(y,0)) with γ > 0.

**2. Verdict.** TRUE WITH CORRECTION. The corrections: γ > 0 is needed (at γ = 0 the ratio is constant, not strictly decreasing). The identification holds only on the non-negative states with non-negative couplings and field. The magnet's negative branch and its first-order flip in a field have no counterpart in C-044 (review B finding 4). It is one member of the class, a SPECIAL CASE, not SAME.

**3. Proof.** Lean: `response_tanh`, `response_rat` (also `response_root`, the reviewer's response). This Mathlib has no derivative of tanh, so `hasDerivAt_tanh` (derivative 1/cosh²) is proved from sinh and cosh. Monotonicity follows from a non-negative derivative. Strict concavity on [0,∞) follows from the strictly falling derivative (cosh rises), which gives `tanh_div_strictAntiOn`: tanh x / x strictly decreasing, by concavity with tanh 0 = 0. The slope is the derivative at 0 read as a limit of slopes. Paper: identical.

**4. Numerical.** A grid check of strict decrease, and the limit at 0⁺, in `t1_checks.py`. Both pass.

**5. For the record.** C-044 could note: "With the response tanh(γ·), γ > 0, which is in this record's class (Lean, theorist check T1), the loop equation on non-negative states is the mean-field equation of a magnet with non-negative couplings, and the switch is its critical point. The class does not share the magnet's critical behaviour (see the size law)."

## Candidate 2. Size just above the switch

**1. Exact statements.** One place: e = g(λe), λ > 0, ε = γλ − 1 > 0, e > 0.

- (a) If g is twice differentiable at 0⁺ with g''(0) < 0, then e = 2ε/(−g''(0)λ²)·(1 + o(1)). Here g(y)/y = γ + (g''(0)/2) y + o(y).
- (b) If g''(0) = 0 and g'''(0) < 0, then e = √(6ε/(−g'''(0)λ³))·(1 + o(1)). For tanh(γy), g''' (0) = −2γ³, so e = √(3ε)/(γλ)^{3/2}·(1+o(1)) → √(3ε).
- (c) g(y) = γy/(1+√y+y) is in the class and λe = s², where s + s² = ε, s = (√(1+4ε) − 1)/2. Hence λe ∈ [(ε−ε²)², ε²] for 0 < ε ≤ 1, and λe/ε² → 1.
- Exact closed forms. For γy/(1+y), e = (γλ − 1)/λ, and this is the only non-zero state. For tanh, with K = γλ ∈ (1, 5/4): 3(K−1)/K³ ≤ m² ≤ 3(K−1)/(K²(2−K)).

Many places: T ≥ 0 with T v = λ v, v > 0.

- (Order law, rigorous.) If γ − c₂y ≤ g(y)/y ≤ γ − c₁y on (0, δ) with 0 < c₁ ≤ c₂, then for small ε every positive state satisfies ε/(c₂λ²v_max)·v ≤ e ≤ ε/(c₁λ²v_min)·v. With γ − c₂y² ≤ g/y ≤ γ − c₁y², the same holds with order √ε. This needs neither symmetry, nor irreducibility, nor a simple top value; it needs only a positive characteristic vector.
- (Exact constant, paper.) If in addition λ is a simple eigenvalue (for example T irreducible) with left vector w > 0, then e = αv + O(ε²) with α = ε(w·v)/(−(g''(0)/2) λ² Σᵢ wᵢvᵢ²) in case (a), and e = αv + O(ε^{3/2}) with α² = ε(w·v)/(−(g'''(0)/6) λ³ Σᵢ wᵢvᵢ³) in case (b). For symmetric T (w = v) these are Σv³ and Σv⁴. At one place (v = w = 1) they reduce to (a) and (b). (Added after review-1 finding 5b: the error terms O(ε²) and O(ε^{3/2}) need one more order of smoothness of g at 0⁺ than is assumed here, a third-order remainder in case (a) and a fourth-order one in case (b). Under the stated hypotheses the honest statement is e = αv(1 + o(1)). The leading constants are unaffected; the reviewer confirmed them numerically, including on a non-symmetric T with w ≠ v.)

**2. Verdict.** TRUE WITH CORRECTION, as the reviewer corrected it (review B finding 3). Two further sharpenings. (i) For many places, the order of growth needs only a positive leading vector. Irreducibility with a simple top value is needed only for the exact constant. FINDINGS gives the stronger hypotheses for both. (ii) The constants are the ones above. FINDINGS gives none.

**3. Proof.**

- *Lean, one place:* `tanh_state_bounds` (new). It needs `tanh_lower` (x − x³/3 ≤ tanh x) and `tanh_upper` (tanh x ≤ x − x³/3 + 2x⁵/15) on x ≥ 0, both by derivative comparison, and an a priori bound x = Km < 1 that comes from tanh 1 ≤ 4/5 < 1/K and the strict decrease of tanh x/x. Cross-checks of C-051: `rat_state`, `root_state_bounds`.
- *Lean, many places:* `lit_between` (the sandwich), `lit_order_one`, `lit_order_two`. If s·v is pushed up by the loop map Φ(e) = g(Te) and S·v pushed down, then because Φ(cv) = g(λcv) and Φ is monotone, there is a fixed point between them (the record's `exists_fixed_between`). The rows are lit because Tv = λv > 0, so the record's `fixed_unique` makes every positive state equal to it. Pushing up: g(λsvᵢ)/(λsvᵢ) ≥ 1/λ ⇔ c₂λ²svᵢ ≤ ε, which holds for all i when c₂λ²s v_max ≤ ε. Pushing down is the same with c₁ and v_min.
- *Paper, one place, (a) and (b):* apply the sandwich with v = 1 and c₁, c₂ = −g''(0)/2 ∓ η (respectively −g'''(0)/6 ∓ η) on a small (0, δ). This gives λe/ε ∈ [1/(c₂λ), 1/(c₁λ)] for every η, hence the limit.
- *Paper, many places, constant:* normalise w·v = 1 and write e = αv + z with w·z = 0. The subspace {w·z = 0} is T-invariant. On it, I − γT is invertible with a bound uniform in γ near 1/λ, because λ is simple and every other eigenvalue μ has μ ≠ λ. From the sandwich, e = O(ε) (case a). Write e = γTe + R, with R = g(Te) − γTe = O(ε²) componentwise. Then (I − γT)z = R + εαv. The left side lies in the complement, so it equals Q R, where Q = I − v wᵀ is the projection onto the complement; Q R = O(ε²), so z = O(ε²) and y = Te = αλv + O(ε²). Projecting e = γTe + R onto w gives −ε α = w·R = (g''(0)/2)α²λ² Σwᵢvᵢ² + o(ε²), which is the constant. Case (b) is the same, with e = O(√ε) and R cubic.

**4. Numerical.** One place: ε = 0.01 gives λe = 9.80×10⁻⁵ for (c); λe/ε² = 0.839, 0.980, 0.998 at ε = 0.1, 0.01, 0.001. Tanh at K = 1.01 gives m = 0.171662 (the reviewer's 0.17166), inside the Lean bounds; m/√(3ε) = 0.991 and 0.9991 at K = 1.01 and 1.001. Many places: a declared symmetric T on 3 places (λ = 1+√3, v = (0.4597, 0.6280, 0.6280)). The predicted α v matches the iterated state to 1.2% at ε = 0.01 and 0.12% at ε = 0.001, for both γy/(1+y) and tanh. The Lean sandwich holds for γy/(1+y) with δ = 0.2.

**5. For the record.** C-044's open sentence "For many places it is still not proved" could become: "For many places, with a positive leading pattern v, the lit state is of the order set by the response's bend along v (Lean, T1 `lit_order_one`, `lit_order_two`, under two-sided bounds on g(y)/y near zero). The exact constant along v, which needs a simple largest value, is derived on paper and checked numerically, not in Lean."

## Candidate 3. An upper limit below the switch

**1. Exact statement.** Let T ≥ 0, f ≥ 0 and `Response g γ`, with a positive weighting w such that wT ≤ λw and γλ < 1. Then:

- the straightened loop u = γ(Tu + f) has exactly one solution, and it is non-negative;
- every non-negative state of e = g(Te + f) satisfies e ≤ u **at every place**.

For T ≥ 0 the weighting hypothesis is equivalent to ρ(γT) < 1 (paper: given ρ(γT) < 1, take w = 1ᵀ Σₖ (γT)ᵏ; then wγT = w − 1 < w). The solution u is then (I − γT)⁻¹γf = Σₖ (γT)ᵏ γf.

Looseness, exact, at one place with γy/(1+y), T = λ, K = γλ < 1, ε = 1 − K, f > 0, bound u = γf/ε. The state satisfies λe² + (ε+f)e = γf, and the ratio r = e/u is exactly r = ε/(ε + f + λe). Moreover 1/(1 + f/ε²) ≤ r ≤ 1/(1 + f/ε); the Lean form of the lower bound is ε²/(ε² + (ε+K)f), with ε + K = 1. So r → 1 exactly when f/ε² → 0 (the bound is tight). With f = cε², r tends to a limit below one. At fixed f with ε → 0, r ≤ ε/(ε+f) → 0 (the bound is useless).

**2. Verdict.** TRUE (the entrywise form is stronger than C-051's weighted form, which it implies by multiplying by w and summing). FINDINGS needs one correction: "a tenth of a percent below the switch, the true state is a tenth of the bound at a small drive". The drive there (10⁻⁴) is a hundred times ε², so it is not small in the sense that matters. Say "at drive 10⁻⁴; the bound is close only when the drive is small compared with the square of the distance from the switch".

**3. Proof.** Lean: `le_zero_of_le_gain`, the comparison step: if d ≤ γTd then d ≤ 0. Take p = max(d, 0). Then p ≤ γTp, so w·p ≤ γλ w·p, which forces w·p = 0 and so p = 0. With it come `below_switch_bound` (using `le_slope`: e = g(Te+f) ≤ γ(Te+f), so e − u ≤ γT(e − u)), `lin_unique`, `lin_exists` (a least-upper-bound fixed point of the straightened map on the set {0 ≤ u ≤ Ψu}, bounded through w), and `rat_ratio` (the identity and both bounds). Paper: the same argument.

**4. Numerical.** In Decimal at 60 digits: K = 0.9, f = 10⁻³ gives r = 0.9154; K = 0.9, f = 0.1 gives 0.2403; K = 0.999, f = 10⁻⁴ gives 0.0947; K = 0.999, f = 10⁻⁶ gives 0.6179. All match review B. The identity holds to 10⁻⁴⁰ and the bounds hold. On 3 places with a drive, e ≤ (I − γT)⁻¹γf entrywise.

**5. For the record.** C-044's added sentence on the ceiling could say: "place by place, the driven state below the threshold is at most (I − γT)⁻¹γf, which is the straight-line loop's state (T1 `below_switch_bound`). It is close only when the drive is small compared with the square of the distance below the threshold; at one place the exact ratio is ε/(ε + f + λe) (T1 `rat_ratio`)."

## Candidate 4. Slowing down near the switch, under an ADDED law

The records have no law of change. Everything in this section is conditional: **if** the law de/dt = −e + g(Te + f) is added, then the following holds. Here "rate" means the slowest rate of return of a small disturbance, that is, minus the largest real part of the linearisation's eigenvalues.

**1. Exact statements.**

- *Below the switch, f = 0.* If g is differentiable at 0, its derivative there is γ (`deriv_zero_eq`), and the linearisation at silence is −I + γT. For any T ≥ 0 the rate is exactly 1 − γρ(T), because Re μ ≤ |μ| ≤ ρ(T) for every eigenvalue μ and ρ(T) is itself an eigenvalue. This needs neither symmetry nor irreducibility. Caveat: the extensions by zero, γ max(y,0)/(1+max(y,0)) and the reviewer's, are not differentiable at 0. For non-negative disturbances, which are the only ones the records consider, the right derivative γ gives the same 1 − γρ(T).
- *Above the switch, f = 0, lit state.* At one place, wherever g is differentiable at y⋆ = λe⋆, the rate equals −λ y⋆ h'(y⋆) ≥ 0, where h = g(y)/y. So the lit state is never linearly unstable, though the class does not exclude a rate of zero where h' vanishes. To first order in ε the rate is pε when h(y) = γ − c y^p + o(y^p). That gives multiple 1 in case 2(a), multiple 2 in case 2(b), and multiple 1/2 for the reviewer's response. Exactly: for γy/(1+y) the rate is 1 − 1/K = ε/(1+ε); for tanh it is 1 − K(1 − m²), between (K−1)(3/K² − 1) and (K−1)(3/(K(2−K)) − 1), both 2ε(1+O(ε)). Many places (paper): with λ simple, the leading eigenvalue of −I + diag(g'(y⋆))T is −p·ε + o(ε) (corrected after review-1 finding 5a; the text first read "−ε + p·ε", which contradicts the rate pε stated here), by first-order perturbation with w and v and the constant α of candidate 2. The other eigenvalues have real part at most −1 + γ Re μ < 0, bounded away from zero. So the multiples are the same as at one place, and they do not depend on T.
- *With a drive.* At one place, at a state with f > 0 and g differentiable, the rate is at least f/(λe + f) > 0 at every gain, including γλ = 1. Many places (paper): diag(g'(y⋆))T ≤ diag(h(y⋆))T entrywise, because g' ≤ h (`deriv_le_ratio`) and g' ≥ 0. The matrix A = diag(h(y⋆))T has A e⋆ = e⋆ − h∘f ≤ e⋆, with e⋆ > 0 and inequality somewhere, so for irreducible T, ρ(A) < 1 (Collatz–Wielandt) and the rate is at least 1 − ρ(A) > 0.

**2. Verdict.** TRUE WITH CORRECTION (as review B finding 7 corrected it, plus: the multiple is p, not stated in FINDINGS, and below the switch g must be differentiable at 0 or the disturbances non-negative).

**3. Proof.** Lean, one place: `added_law_deriv`, `deriv_le_ratio` (from strict decrease of g(y)/y: the slopes from the right are below h(y)), `deriv_zero_eq`, `rate_at_silence`, `rate_lit_nonneg`, `rate_driven_ge`, `rat_rate_lit` (the exact linearisation −(1 − 1/K) at e⋆ = (K−1)/λ), and `tanh_rate_lit`. The many-place statements are on paper only: the perturbation and spectral steps need eigenvalue perturbation and Perron–Frobenius, which are not available here in reasonable effort.

**4. Numerical.** One place: tanh rate/ε = 1.9976 at ε = 10⁻³; reviewer's rate/ε = 0.50000. Driven at γλ = 1: rate 0.181 ≥ 0.095 for f = 0.01. On 3 places: lit rate/ε = 0.9990 for γy/(1+y) and 1.9976 for tanh at ε = 10⁻³. The rate at silence equals 1 − γλ to 10⁻⁹.

**5. For the record.** If a law is ever added, a record could say: "with the relaxation law, the rate of return at silence is 1 − γρ(T) exactly; just above the threshold, it is p·ε to first order, where p is the order at which the response bends at zero; a drive keeps it at least f/(λe + f) at one place." The FINDINGS §6 row then tests the added law, not C-044.

## Candidate 5. Sharp at every finite size

**1. Exact statement.** For every finite set of places, `no_switch` (positive w with wT ≤ λw and γλ ≤ 1 leave only silence) and `switch_on` (a non-negative v ≠ 0 with Tv ≥ λv and γλ > 1 give a state at or above a positive multiple of v) give `switch_on_iff`: with both vectors present for the same λ, a non-zero non-negative undriven state exists **if and only if** γλ > 1 (`switch_on_iff_symm` for symmetric T with a positive characteristic vector). "Sharp" means exactly this: whether a lit state exists changes at γλ = 1 and nowhere else. It does not mean the size jumps. New here: the size is **continuous** at the switch for every response in the class. At one place, for every δ > 0 there is η > 0 such that 1 < γλ < 1 + η forces λe < δ (`onset_continuous`). For many places the sandwich upper bound S·v → 0 does the same under the bend hypotheses. Only the power of growth depends on candidate 2. The FINDINGS phrase "continuous or not according to candidate 2" should read "always continuous, with a power set by candidate 2".

**2. Verdict.** TRUE (with the meaning of "sharp" stated, and continuity added). The resemblance to fluctuating magnets is not checked, as instructed.

**3. Proof.** The record's theorems as cited. `onset_continuous` (new) uses the strict decrease of h: at a lit state h(λe) = 1/λ. If λe ≥ δ, then 1/λ ≤ h(δ) < γ, which is impossible once γλ < γ/h(δ).

**4. Numerical.** Not applicable beyond candidate 2's tables.

**5. For the record.** C-044 items 4 and 5 could add: "the size of the lit state goes to zero at the threshold for every response in the class (T1 `onset_continuous`), so the switch is a point where a state appears out of zero, not a jump."

## The hysteresis check (FINDINGS §1 C2, §6)

**1. Exact statement.** Suppose `Response`, T ≥ 0 irreducible on at least two places (which lights every row, `rows_lit_of_irreducible`), and a fixed drive f ≥ 0. Then:

- at each setting of the parameters there is at most one non-zero non-negative state (`at_most_one_lit`, from the record's `state_unique`), and it is positive (`fixed_pos`);
- with f = 0 and γλ ≤ 1 there is only silence (`no_switch`);
- with g continuous, the iterates of the loop map from every positive start converge to the positive state (`attracting`); so silence attracts no positive start once a lit state exists;
- under the ADDED law with g differentiable at 0, silence has rate 1 − γρ(T) < 0 above the switch, so it is unstable.

So two stable lit states are impossible because there are never two lit states, and stable silence beside a stable lit state at f = 0 is impossible under the added law. A jump with hysteresis, meaning two branches over a range of the setting, is therefore excluded for the loop alone. The size also leaves zero continuously.

**2. Verdict.** TRUE WITH CORRECTION. (i) Irreducibility, or every row lit, is needed: with two uncoupled places each past its switch there are three lit states (C-051 `diag_three_states`). (ii) "Stable" has no meaning in the records without a law of change (C-051 correction 2). `attracting` is a statement about the iterated map, not a law, so the stability half holds only under an added law or for the iteration. (iii) The exclusion rests on the class's strictly falling ratio g(y)/y. Responses that answer only once enough arrives, and a round trip that depends on the state (C-049's memory, a fold, C-051 item 5), lie outside it and do produce a jump. Corrected wording: "Under C-044's class with every place coupled, the loop alone has at most one lit state at each setting and it leaves zero continuously; so a jump with dependence on history, if seen, rules out the loop alone with a fixed round trip."

**3. Proof.** Lean: `at_most_one_lit`, `rows_lit_of_irreducible`, `onset_continuous`, plus the record's `state_unique`, `fixed_unique`, `no_switch` and `attracting`. Not checked: what reducible T does to stability (beyond counting states).

## Summary table

| Candidate | Verdict | Paper | Lean (theorem) | Not proved |
|---|---|---|---|---|
| 1 tanh in class; mean-field form | TRUE WITH CORRECTION (γ > 0; non-negative states; special case) | yes | `response_tanh`, `response_rat` (`hasDerivAt_tanh`, `tanh_div_strictAntiOn`) | the identification with the magnet is by inspection, not a theorem |
| 2 size, one place | TRUE WITH CORRECTION (review B) + constants 2ε/(−g''λ²), √(6ε/(−g'''λ³)) | yes | `tanh_state_bounds` (new); `rat_state`, `root_state_bounds` (re-proofs of C-051) | general (a)/(b) constants in Lean (they follow from `lit_order_one/two` with v = 1 plus Taylor, done on paper) |
| 2 size, many places | TRUE WITH CORRECTION: order needs only v > 0; constant needs a simple λ | yes | `lit_between`, `lit_order_one`, `lit_order_two` | exact constant along v (paper + numerics only) |
| 3 ceiling, entrywise | TRUE | yes | `below_switch_bound`, `lin_exists`, `lin_unique`, `le_zero_of_le_gain` | the equivalence with ρ(γT) < 1 (paper) |
| 3 looseness | TRUE; FINDINGS wording "small drive" corrected | yes | `rat_ratio` | — |
| 4 slowing (ADDED law) | TRUE WITH CORRECTION (conditional on the law; multiple p; differentiability at 0) | yes | `rate_at_silence`, `rate_lit_nonneg`, `rate_driven_ge`, `rat_rate_lit`, `tanh_rate_lit`, `deriv_le_ratio`, `deriv_zero_eq` | many-place rates (paper) |
| 5 sharp at finite size | TRUE; plus always continuous | yes | record's `switch_on_iff`, `no_switch`, `switch_on`; new `onset_continuous` | many-place continuity in Lean beyond the sandwich hypotheses |
| hysteresis excluded | TRUE WITH CORRECTION (irreducible; stability needs an added law; rests on the falling ratio) | yes | `at_most_one_lit`, `rows_lit_of_irreducible`; record's `state_unique`, `attracting` | stability for reducible T |

## Statements in FINDINGS.md that are false or need correction (T1's scope)

1. §2 bullet "One response gives the mean-field magnet": add γ > 0 and "on non-negative states with non-negative couplings"; it is a special case.
2. §2 "Size just above the switch": for many places the order law needs only a positive leading pattern, and the constant needs a simple largest value (not irreducibility for both); give the constants.
3. §2 "Slowing down": the first-order factor is p (1, 2, 1/2 in the three examples); below the switch the exact rate is 1 − γρ(T) for any T ≥ 0 if g is differentiable at 0 (or for non-negative disturbances).
4. §2 "An upper limit below the switch": "at a small drive" is wrong for the example quoted (f = 10⁻⁴ = 100 ε²); the bound is close only when f ≪ ε². The bound also holds place by place, not only in total.
5. §2 "What happens if places fluctuate": "sharp" should be explained as "existence changes at γλ = 1"; add that the size is continuous for every response in the class.
6. §1 C2 row and §6: "a jump with hysteresis rules out the loop alone" needs every place coupled (irreducible T), a fixed round trip, and, for "stable", an added law of change.

## What I did not check

- The resemblance to fluctuating magnets (by instruction), the rank and similarity-matrix bullets of §2, and every other record's candidates (other groups).
- The many-place exact constants and rates are on paper (with 3-place numerics), not in Lean. Perron–Frobenius itself is assumed, as in C-044.
- C-051's Lean was read by declaration name and record text only. It was not compiled or imported here, and its proofs were not reviewed.
- No independent review of this file has been made. The reviewer must not be its owner.

STATUS: done, not run: Lean for the many-place exact constants and many-place rates (paper and numerics only); no independent review

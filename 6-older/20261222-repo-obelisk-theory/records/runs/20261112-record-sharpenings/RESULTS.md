# Results: the research findings' candidate sharpenings of the records, checked and proved (tracker #165)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Owner: alpha-trion. Reviewer: starscream (not yet run). Brief: `brief.md` in this folder. Nothing here is adopted. Nothing here is Will's; no approval carrier, conjecture record, check configuration or tracker entry was touched; nothing is committed.

**Standing.** Every statement below is a research consequence of agent-written candidate encodings (C-044 to C-050 and the encodings added here). None is approved theory. "Proved" means proved in Lean in `theory/proofs/lean/Obelisk/RecordSharpenings.lean` from the stated hypotheses, with the build and axiom report in the receipt below. The carriers (`theory/CLAIMS.jsonl`, `theory/APPROVALS.jsonl`, the records) were not changed and do not yet mention any of this. No definition here is motivated by Canonicle or any other application. Nothing is read as, or measures, activation. The responses of statement 1 and the rates of statement 7 are examples that show a dependence, not candidates for the theory.

**Files.**
- `theory/proofs/lean/Obelisk/RecordSharpenings.lean` (new, 996 lines, outside the core build; imports `Obelisk.SurfaceLoop`, `Obelisk.CoupledMemory`, `Obelisk.BalancedOrDriven` and changes none of them; one module was enough).
- `theory/proofs/lean/check/RecordSharpeningsAxioms.lean` (new; 123 declarations from an environment scan of the module).
- `build.log`, `axioms.log` in this folder.

## Summary table

| # | Statement | Verdict | Main theorems |
|---|---|---|---|
| 1 | Size just above the switch | **True** (one place, both closed forms; reviewer's third power confirmed; a general one-place power statement added). Many places: **not done** | `answer_response`, `sqResp_response`, `rootResp_response`, `answer_lit_iff`, `sqResp_lit_iff`, `sqResp_lit_sq`, `rootResp_lit_bounds`, `rootResp_lit_exists`, `lit_pow_ge`, `lit_pow_le` |
| 2 | Upper limit below the switch | **True** in the weighted form; one-place form true; the componentwise `(I − γT)⁻¹γf` form **not proved** | `below_switch_weighted`, `below_switch_weighted_strict`, `below_switch_one`, `bound_loose_example` |
| 3 | Round trip as a table of inner products | **True for `loopM` only**, not for the general `T` of the loop theorems | `loopM_gram`, `loopM_quad_nonneg`, `loopM_cancel`, `loopM_quad_eq_zero_iff`, `nonneg_cancel_zero` |
| 4 | No second lit state; what C-049 adds | **Corrected**: true for states positive at every place with every row lit (`SurfaceLoop.fixed_unique`); false for non-zero states without coupling. The ingredient outside the class is identified and proved outside | `diag_three_states`, `memEff_rests`, `memEff_not_response` |
| 5 | Store test without the uptake constant | **True**, with "rate of return" made exact | `store_identity`, `store_return_rate`, `store_rate_slope`, `store_test` |
| 6 | The memory family is a fold | **True** for the count and placement of rests; the stability claims of the input are **not proved** for the family | `silent_rests`, `rest_low_gain`, `fold_below`, `fold_at`, `fold_above`, `fold_threshold` |
| 7 | A field read at the two ends can make a law balanced against nothing | **True**, and the input's reason is **corrected**: the difference form is not what balances the collecting law | `endsRate_*`, `diffRate1_*`, `ratio_balanced`, `diffRate_balanced` |
| 8 | Balance as symmetry of the one-step table | **True** for every `τ ≠ 0`, no other condition; **false at `τ = 0`** | `stepTable`, `flowStep_eq_table`, `balanced_iff_table_symm`, `table_zero_symm` |
| 9 | More than one moment | **True** | `one_moment_not_enough`, `two_moments_determine`, `stack_determines_iff`, `stack_static` |
| (a) | Shared outside supply | True; exact example below (no Lean) | |
| (b) | Saturated state looks driven | True; exact example in Lean | `lit_looks_driven` |
| (c) | Settled current | Confirmed: C-050 and C-046's test sentence say it | (C-050) |
| (d) | Recovery under noise | What can and cannot be said, with an exact example (no Lean) | |

Statements 1 to 9 were all attempted; none is left half-built.

---

## 1. Size just above the switch (C-044)

**Picture.** One place, whose sending comes back to it multiplied by the round trip λ, answers with a response g whose slope at zero is γ. Below γλ = 1 nothing lights; above it, a lit state appears. The question is how big that lit state is just past the switch. Before: the record says only that a lit state exists (`switch_on`) and that its size is not proved. After: the size is fixed by how the response bends at zero, and the record's class allows every power. The surviving shape changes in kind, not only in amount: with a response that bends at second order the lit state grows like a straight line out of the switch; with one that is straight to second order it rises like a square root (a vertical tangent at the switch); with the reviewer's response it leaves the switch tangentially, like a square.

**Exact small case first** (Python, fractions where possible, λ = 1): ε = 1/100 gives 1/100 for γy/(1+y), 0.14177 for γy/√(1+y²) (√(ε(2+ε)) = 0.14177), and 9.80 × 10⁻⁵ for γy/(1+√y+y) (ε² = 10⁻⁴). Each was substituted back into e = g(λe) and checked.

**Proved.** All three responses are in the record's class `SurfaceLoop.Response g γ` (non-decreasing, zero at zero, bounded above, g(y)/y strictly decreasing on y > 0, tending to γ), for γ > 0, each extended by 0 below zero (`answer_response`, which is `CoupledMemory.answer γ`; `sqResp_response`; `rootResp_response`; a shared tool `response_of`). For one place with round trip λ > 0:

- `answer_lit_iff`: for g(y) = γy/(1+y), (0 < e and e = g(λe)) exactly when γλ > 1 and e = (γλ − 1)/λ. So the lit state is ε/λ exactly, with ε = γλ − 1 (`answer_lit_linear`).
- `sqResp_lit_iff`: for g(y) = γy/√(1+y²), (0 < e and e = g(λe)) exactly when γλ > 1 and e = √(γ²λ² − 1)/λ. `sqResp_lit_sq`: e² = ε(2+ε)/λ² exactly, so 2ε/λ² ≤ e², and e² ≤ 3ε/λ² when ε ≤ 1.
- `rootResp_lit_bounds`: for g(y) = γy/(1+√y+y), any positive state has γλ > 1 and ε²/((1+ε)²λ) ≤ e ≤ ε²/λ (written in Lean with γλ = 1 + ε). `rootResp_lit_exists`: such a state exists whenever γλ > 1 (from `SurfaceLoop.switch_on`).
- **General one-place statement.** At any positive state, g(λe)/(λe) = 1/λ, so the response's fall below its slope at the point λe is exactly γ − 1/λ = ε/λ. `lit_pow_ge`: if γ − g(y)/y ≤ C·yᵖ for all y > 0 (C > 0), then (λe)ᵖ ≥ (γ − 1/λ)/C. `lit_pow_le`: if c·yᵖ ≤ γ − g(y)/y on (0, y₀) (c > 0) and λe < y₀, then (λe)ᵖ ≤ (γ − 1/λ)/c. So a fall like yᵖ gives (λe)ᵖ proportional to the distance past the switch, e ∝ ε^(1/p): p = 1 for γy/(1+y), p = 2 for γy/√(1+y²), p = 1/2 for the reviewer's example (giving the square). This is the reviewer's "g(y) ≈ γy(1 − c yᵖ) gives e ∝ ε^(1/p)", proved as two one-sided bounds. Hypotheses: exactly those written; no smoothness of g is assumed.

**Not done.** The many-place form ("the same along the leading pattern when T is irreducible with a simple top value") is not proved; it needs a perturbation argument with a spectral gap that this run did not attempt. The input's sentence on tanh (the mean-field magnet) was not checked in Lean.

## 2. An upper limit below the switch (C-044)

**Picture.** Below the switch, a place driven from inside settles at some level. The class's own property g(y) ≤ γy says the response never exceeds its straight-line start, so the settled level is at most what a straight-line (self-exciting) loop would give. Before: only existence and uniqueness of the driven state (`forced_exists`, `forced_unique_pos`). After: a ceiling on it, which is close to the true level only far from the switch.

**Proved.**
- `below_switch_weighted`: for the loop e = g(Te + f) with T ≥ 0, f ≥ 0, g in the class, a positive weighting w with w·T ≤ λ·w (the record's left-vector form of `no_switch`), γλ < 1, and any non-negative state e: Σₓ wₓ eₓ ≤ γ (Σₓ wₓ fₓ)/(1 − γλ). Proof: eₓ = g(aₓ) ≤ γ aₓ (`Response.le_slope`), sum against w and use w·T ≤ λ·w.
- `below_switch_weighted_strict`: strict when some fₓ₀ > 0 (`Response.lt_slope`).
- `below_switch_one`: one place, round trip λ ≥ 0: e ≤ γ f/(1 − γλ).
- `bound_loose_example`: one place, g(y) = y/(1+y) (γ = 1), λ = 999/1000 (a tenth of a percent below the switch), f = 1099/9900000 ≈ 1.11 × 10⁻⁴. The state is exactly e = 1/100, it is the only positive state (via `SurfaceLoop.fixed_unique`), the bound is exactly 1099/9900 ≈ 0.111, and e = (99/1099) × bound, less than a tenth of it. (The reviewer's own numbers, f = 10⁻⁴ giving about 0.0095 against 0.1, have an irrational state; the drive here was chosen to make the state rational. The conclusion is the same.)

**The many-place form that is true and proved** is the weighted one above. The componentwise form e ≤ (I − γT)⁻¹ γ f (reviewer B's finding 6) is also true when the spectral radius of γT is below one, but it needs the Neumann series and is **not proved here**.

## 3. The round trip as encoded is a table of inner products (C-044, `loopM`)

**Picture.** Each place is drawn as the list of how much of it lands on each patch of the surface. The round trip between two places is how much their lists overlap, patch by patch, weighted by what each patch sends back. Before: `loopM_symm` and `loopM_quad` were proved but the shape was not named. After: the round trip is a weighted table of inner products, so nothing comes back from a sending pattern whose parts cancel on every patch.

**Which encoding.** `SurfaceLoop.loopM K w ρ x y = Σₛ K x s · w s · ρ s · K y s`, that is B·D·Bᵀ with B = K (places by patches) and D = diag(wρ). This is F4's overlap operator. It is **not** the general T of the F3 loop theorems (`no_switch`, `switch_on`, `fixed_unique`), which need be neither symmetric nor of this form: the non-negative symmetric T = [[0,1],[1,0]] is allowed by C-044's assumption line and has the characteristic value −1, so it is no such table.

**Proved.** `loopM_gram` (the B·D·Bᵀ form, entrywise); `loopM_quad_nonneg` (the quadratic form is never negative when w s·ρ s ≥ 0 for every patch); `loopM_cancel` (if Σₓ K x s uₓ = 0 at every patch, the round trip returns 0 to every place); `loopM_quad_eq_zero_iff` (with every w s·ρ s > 0, the form vanishes exactly on such cancelling sendings); `nonneg_cancel_zero` (with K ≥ 0 a non-negative sending that cancels at every patch is zero at every place that lands on some patch, so the cancelling sendings are signed differences of sendings, reviewer B's wording point). The "full ordering of every characteristic value" (Courant–Fischer) remains not proved, as in C-044.

## 4. No second lit state, and what the memory example adds (C-044, C-049)

**Picture.** Before (the input): "the class by itself has no second lit state, no jump, no dependence on history". After: that is right for patterns lit at every place when every place is coupled to the rest, and wrong otherwise. Two places that do not see each other, each past its own switch, can each be lit or dark independently: three different non-zero resting patterns for the same (zero) drive.

**Proved / confirmed.**
- `SurfaceLoop.fixed_unique` (existing): two states positive at every place coincide, given T ≥ 0, f ≥ 0, g in the class, and every row lit (some T x y > 0 or f x > 0 for each x). `SurfaceLoop.state_unique` (existing): under irreducibility as well, any two non-zero non-negative states coincide. Nothing was missing for this.
- `diag_three_states` (correction): T = identity on two places (no coupling between them), g(y) = 2y/(1+y), no drive: (1, 0), (0, 1) and (1, 1) are three distinct non-negative non-zero states. So the uniqueness needs the record's own "when every place is coupled to the rest" (C-044 item 5); FINDINGS "In short" 5 should carry that condition. Silence is also always a state with no drive, so above the switch there are always at least two rests. Whether any of this is a "jump" or "hysteresis" cannot be stated from C-044, which has no law of change; only the number of rests can.
- **The ingredient of C-049 outside C-044's class.** In C-044 the round trip T is a fixed table. In C-049 the share sent back rises with the store, and with the patch at rest under the light e the share is ρ*(e) = κe/(κe + λ), so the place effectively answers e ↦ γ·ρ*(e)e/(1 + ρ*(e)e): a round trip that depends on the state. `memEff_rests`: in the example (κ = 1, λ = 3/4, γ = 3) the two non-silent rests (2/5, 1/2) and (2/3, 3/2) are fixed points of this effective answer with the patch at its rest share. `memEff_not_response`: the effective answer takes the same value of g(y)/y (namely 1) at y = 1/2 and y = 3/2, so it is in the class for no slope; the class's strictly decreasing g(y)/y is exactly what forbids a second positive rest at one place. In words: the state-dependent share is what lies outside, and it shows as an effective response that starts flat (slope 0 at silence) and bends upward before it saturates.

## 5. A test of the store's law needing no uptake constant (C-045)

**Picture.** A patch hardens under steady light and relaxes back. Two numbers can be read from its record: where it comes to rest, and how fast it returns there after being disturbed. Before: the closed form (`plain_closed_form`). After: the two readings and the loss rate satisfy one identity that never mentions the uptake constant κ or the light I.

**Proved.** Under dρ/dt = κI(1 − ρ) − λρ with constant light and κI + λ > 0:
- `store_identity`: (1 − ρ*)(κI + λ) = λ, with ρ* = κI/(κI + λ).
- "Rate of return" made precise in two equivalent ways: `store_rate_slope` (the law's rate has slope −(κI + λ) in ρ at every ρ), and `store_return_rate` (along any run that does not start at rest, for every t > 0, −log((ρ(t) − ρ*)/(ρ(0) − ρ*))/t = κI + λ exactly).
- `store_test`: along any such run, ρ(t) → ρ* and (1 − ρ*)·(the rate read at any t > 0) = λ.

**Assumptions and limits.** Steady light (the Lean light is a fixed number); the law is C-045 item 1's, itself unapproved. The test needs λ (the loss rate) known, or it reads the identity as a measurement of λ; it needs neither κ nor I. A record that departs from it rejects this law with steady light, not the theory.

## 6. The memory family is a fold (C-049)

**Picture.** Raise the place's gain γ. Below a threshold only silence rests. At the threshold, a second resting state appears out of nothing at a positive level. Above it, that state splits into two, a lit state and a divide between it and silence, moving apart. Silence stays a rest throughout. So the lit state does not grow continuously out of silence as in C-044: it is born at finite size.

**Exact small case first.** κ = 1, λ = 3/4: threshold γ* = 1 + 2√(3/4) ≈ 2.732, new rest at e = √(3/4) ≈ 0.866, matching reviewer B's re-derivation; at γ = 3 the two rests are e = 1/2 and 3/2 (C-049).

**Proved** (κ, λ > 0; `CoupledMemory.general_rest_iff`, `general_two_roots` reused):
- `silent_rests`: silence rests at every gain.
- `rest_low_gain`: for 0 ≤ γ ≤ 1 only silence rests.
- `fold_below`: for γ ≥ 1 and (γ − 1)² < 4λ/κ, the rests are exactly silence.
- `fold_at`: for (γ − 1)² = 4λ/κ, the rests are silence and exactly one more, at e = (γ − 1)/2 > 0, with ρ(κe + λ) = κe.
- `fold_above`: for (γ − 1)² > 4λ/κ, the rests are silence and exactly two more, e = ((γ − 1) ∓ q)/2 with q = √((γ − 1)² − 4λ/κ) > 0; the lower is positive and they are q apart.
- `fold_threshold`: for γ ≥ 1 the three cases are γ < γ*, γ = γ*, γ > γ* with γ* = 1 + 2√(λ/κ), and at γ* the new rest sits at e = √(λ/κ) > 0.

**Not proved here.** The input's stability statements (silence stable at every gain, lighting from silence needs a finite push, going out from lit slows first) are proved in C-049 only for the one example (`silent_attracting`, `lit_attracting`, `divide_saddle`, `divide_separates`), not for the family. "Slows first" is not proved anywhere. The example's assumption that the place is supplied from outside with what the patch takes in (C-049's assumption line) applies throughout.

## 7. A field read at the two ends can make a law balanced against nothing (C-046)

**Picture.** Three places in a row of the field, with values 0, 1, 2. Let the ease of passing from one place to the next depend on the field at both ends. Before (the input's reason): "the collecting law uses the difference of the field, so its loops cancel". After: the field read at the two ends can make a lasting stir round the triangle, and so can a field read only through its difference; what makes the collecting law balanced is a specific ratio between the two directions, not the difference form.

**Exact small case first.** Field (0, 1, 2). Rates 1 + Φᵢ·Φⱼ²: products round the loop 5 one way, 3 the other. Rates 1 + max(Φⱼ − Φᵢ, 0), which depend only on the difference: 4 one way, 3 the other. Unequal products rule out balance against any positive pattern (`BalancedOrDriven.balanced_loop_product`).

**Proved.**
- `endsRate_pos`, `endsRate_connected`, `endsRate_balanced_eq_zero`, `endsRate_loop_products`: rates 1 + Φᵢ Φⱼ² on field3 = (0, 1, 2) are positive, the places are connected, and the law is balanced against no pattern but zero (in particular against no positive pattern); loop products 5 and 3.
- `diffRate1_pos`, `diffRate1_connected`, `diffRate1_balanced_eq_zero`, `diffRate1_loop_products`: the same for 1 + max(Φⱼ − Φᵢ, 0), a function of the difference alone; loop products 4 and 3.
- `ratio_balanced`: rates c i j·F(Φᵢ, Φⱼ) with c symmetric are balanced against p∘Φ whenever F(x, y)·p(x) = F(y, x)·p(y).
- `diffRate_balanced`: rates c i j·G(Φⱼ − Φᵢ) with c symmetric and G(d) = G(−d)·e^{βd} for every d are balanced against e^{βΦ}. The collecting law `DriftDiffusion.driftRate` is G(d) = e^{βd/2} (existing `driftRate_balanced`).

**Correction to the input.** FINDINGS section 2 (C-046, "A field can make curvature") says the collecting law's loops cancel because it uses the difference of the field. False as a reason: `diffRate1` uses only the difference and is balanced against nothing. The precise statement: C-046 item 4's result rests on the collecting form's ratio condition (forward over backward rate equal to e^{β(Φⱼ−Φᵢ)}), which C-046's assumption line ("rates that may depend on a field read at the two ends") does not impose. That the ratio condition is also necessary for every field on every connected set is not proved.

## 8. Balance as symmetry of the one-step table (C-046, C-050)

**Picture.** One step of the law moves a share of what is at each place to its neighbours. Lay the shares out as a table: row i, column j holds the share of what is at j that is at i after the step. Fill each place with the pattern π and look at what the step carries between each pair of places. Balance against π says exactly that the step carries as much from j to i as from i to j.

**Proved.** `stepTable τ k i j = [i = j](1 − τ Σₗ k i l) + τ k j i`; `flowStep_eq_table`: one step is this table applied to the amounts. `balanced_iff_table_symm`: for every τ ≠ 0 and every pattern π (no sign, connectivity or step-size condition), `Balanced k π` holds exactly when stepTable τ k i j · πⱼ = stepTable τ k j i · πᵢ for all i, j. In matrix terms this is P·Π symmetric, with P acting on columns of amounts (reviewer A's Π(I + τQ) in the row convention). `table_zero_symm`: at τ = 0 the weighted table is symmetric for every law, including the triangle `triRate`, balanced against no positive pattern (`tri_not_balanced`); so τ ≠ 0 is needed.

**Related, cited.** Symmetry of a single later lag is not enough: `BalancedOrDriven.oneway_period_three` (three steps of the one-way loop are the identity, symmetric) with `oneway_balanced_eq_zero`. **Not done:** the continuous-time "at every lag" form, and the positive-definiteness remarks.

## 9. More than one moment (C-047)

**Picture.** An inside of two parts is read at one outside place as their sum. One reading cannot tell "all in the first part" from "all in the second". If the second part is known to double each step, a second reading tells them apart.

**Proved.** `one_moment_not_enough`: (1, 0) and (0, 1), both non-negative, give the same reading a + b. `two_moments_determine`: readings a + b now and a + 2b after one step of the law (a, b) ↦ (a, 2b) determine the inside. General: `stackRead C A n` is the linear map x ↦ (C x, C A x, …, C Aⁿ⁻¹ x); `stack_determines_iff`: the stacked readings determine the inside exactly when only zero reads zero at all n moments; `stack_static`: for an inside that does not change (A = 1) and n ≥ 1 moments, the stack determines the inside exactly when one reading does. No record supplies a known linear law for C-047's weights (reviewer A, finding 7); the statement applies once one is declared.

## Cautions on tests (section 3 of the input)

**(a) Co-movement under a shared varying outside supply: true.** Smallest exact example: two places with no link at all, each settling in one step to what the outside supplies, uᵢ(n+1) = s(n), with the shared supply s = 0, 1, 0, 1. Both series are 0, 1, 0, 1: perfectly correlated with zero coupling. So co-movement between directions is evidence about the inside only after shared outside supply is controlled. (Not in Lean; elementary.)

**(b) A saturated self-sustaining state looks driven to a local-slope fit: true.** `lit_looks_driven`: one place, round trip 1, response 2y/(1 + y), no drive at all. The lit state is 1, the local slope there is 1/2, and the linear self-exciting form e = (λ·slope)·e + μ matched to that level and slope needs μ = 1/2 > 0: an outside rate is inferred where there is none. Derived, not in Lean: for any differentiable response of the class, g′(y) ≤ g(y)/y (since g(y)/y does not increase), so at a one-place lit state λ g′(λe) ≤ 1 and the inferred outside rate e(1 − λg′(λe)) is never negative. Telling the two apart needs the outside input to change.

**(c) The settled current: confirmed.** C-050 items 1 and 2 (`driveLoop_settled`, `settled_not_balanced_loop`) prove that a lasting current at a settled state leaves every amount unchanged, and C-046's test sentence (corrected 2026-11-12) and C-050's tests line say it needs what passes along links to be recorded. The input's wording ("At a settled state, a lasting current round a loop leaves every amount unchanged, so settled amounts cannot show it") matches.

**(d) Recovery of the inside under noise (C-047).** What can be stated without choosing a profile: for a finite inside, if the reading map is injective the inside is recovered exactly from noise-free readings and the error in the recovered weights is at most a fixed multiple of the reading error (any injective linear map on a finite-dimensional space has a bounded left inverse); how large that multiple is depends entirely on the profile and the placement of points and readings, which C-047 leaves free. So "severely unstable" cannot be asserted or denied from the record alone. Exact example: two inside points, two readings, profile values [[1, 1], [1, 1 + δ]]. The inside (1, 1) reads (2, 2 + δ); raising the second reading by δ gives the reading of (0, 2). A reading error of δ moves the inside by (−1, +1), however small δ is. The input's statements about continuous insides (non-uniqueness for potential-type profiles; reviewer A's finding 3 on the module's own profile) were **not checked** here.

## Anything false as stated in the input

1. Section 2, C-046, "A field can make curvature": "The collecting law uses the difference of the field between the two ends, so its loops cancel." False as a reason (`diffRate1_balanced_eq_zero`). Corrected in statement 7.
2. "In short" 5 and the input's statement 4 ("no second lit state, no dependence on history" for the loop's class): true only for states positive at every place with every place coupled to the rest; false for non-zero states without coupling (`diag_three_states`). Dependence on history needs a law of change, which C-044 does not have, so it cannot be asserted either way from the class.
3. Statement 8 as briefed ("exactly when the one-step table weighted by π is symmetric"): needs τ ≠ 0 (`table_zero_symm`).

Nothing else checked was found false.

## What this does not establish

No result is adopted; none changes `theory/CLAIMS.jsonl`, `theory/APPROVALS.jsonl` or any record. The records C-044 to C-050 do not yet mention these results and were not edited; whether and how to fold them in is the session's and Will's. None of the example responses or rates is proposed as the theory's. No law of change is added to C-044. Nothing about continuous time, many-place growth laws, stability in the memory family, the variational form, signatures, rank statements, or the other section-2 items outside the nine statements was checked.

## What was not done

- Statement 1, many places along the leading pattern.
- Statement 2, the componentwise (I − γT)⁻¹ form.
- Statement 6, stability of the rests in the general family.
- Statement 8, the continuous-time and positive-definiteness parts.
- Caution (d), the continuous-inside statements.
- Lean for cautions (a) and (d) (elementary, given exactly above).
- Independent review (starscream) has not been run.

## Build receipt

- Host: macOS arm64, main checkout `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD `0a71af284750bd2399324fe5146a926f1df51914` (the input modules and records are unchanged from `41de7929`: `git diff --stat 41de7929 HEAD -- theory/proofs/lean theory/conjectures` is empty). Two new untracked files, nothing committed.
- Toolchain: `~/.elan/bin`, `leanprover/lean4:v4.34.0` (Lean 4.34.0, arm64-apple-darwin24.6.0, commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`); Mathlib at the manifest revision `5ed2965256430c3649e86755f9576b54eca72435`, already built locally. Nothing was downloaded; `lake exe cache get` was not run; `OBELISK_FETCH_CACHE` was not set.
- Commands (from `theory/proofs/lean`): `lake build Obelisk.RecordSharpenings` → `Build completed successfully (8931 jobs).`, exit 0. `lake env lean check/RecordSharpeningsAxioms.lean`, exit 0. The declaration list was produced by an environment scan of the module (a scratch file outside the repository, run with `lake env lean`), excluding `_redArg`/`_boxed` code-generation auxiliaries.
- Warnings: none in `Obelisk/RecordSharpenings.lean`. The 11 warnings in the log are replayed from `Obelisk/BalancedOrDriven.lean` (unused simp arguments, unused variables, a `<;>` lint), unchanged.
- Axiom report: 123 declarations (every declaration the module adds, including the equation lemma `Obelisk.InteriorStore.plainRate.eq_1` generated here, proof auxiliaries and match auxiliaries). 94 depend on `[propext, Classical.choice, Quot.sound]`, 29 on `[propext]` only. None names `sorryAx`. No `sorry`, `admit` or `axiom` in the module.
- SHA-256: `build.log` `34b3dbd44fad8baaa78b2fe52cffe106f8dcc47e3b93b8ed88966f7bffd5d727`; `axioms.log` `0bc6f3bcf1c0261963922c0544a470c56879d06356c22d3cdd42555872ff096c`; `Obelisk/RecordSharpenings.lean` `ef7f769172721a342a185ef27d036ab50c17ac54c8fdfbe108e3fbb2dbe009e5`; `check/RecordSharpeningsAxioms.lean` `3094cf11ca70e79e582a3dd19376cd023ed8b0c6f88a455fbad29fdf3d4601d3`.
- Not done by design (the brief forbids it): no step added to `theory/proofs/reproduce.sh`, no entry in `check_proofs.py` or `claim-map.json`; the session does that.

**How to check.** From `theory/proofs/lean`: `lake build Obelisk.RecordSharpenings`, then `lake env lean check/RecordSharpeningsAxioms.lean`; every line should name only `propext`, `Classical.choice`, `Quot.sound`. Read each theorem's statement against the hypotheses listed above; the module's header lists the contents in plain words.

A passing build shows that the stated Lean theorems follow from their encoded assumptions. It does not show that any application meets those assumptions, and it does not ratify the theory.

STATUS: done, not run: starscream review; statement 1 many-place form, statement 2 componentwise form, statement 6 family stability, statement 8 continuous-time and positive-definiteness parts, caution (d) continuous insides

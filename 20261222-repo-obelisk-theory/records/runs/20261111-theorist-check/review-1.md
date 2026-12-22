# Review 1 of the theorist's check: the loop (T1) and the round trip (T2) (tracker #163)

Agent-written 2026-11-11 by `starscream` (independent review; not the owner of any file reviewed). Part 1 of two; a second reviewer covers T3 to T5. Adopts nothing, approves nothing. No file other than this one was written in the run folder; nothing committed; `lake` not run.

**Version reviewed.** The run folder is uncommitted by design. It was reviewed as a version frozen by SHA-256. These hashes were confirmed at the start and again at the end of the review:

```
092028d43c76d57cadf6668e2e5f607a6f7bc956c2b62cbc7d9e851773dae383  RESULTS.md
b545c40ab91841cb0a867dc120181187c85828bf4b799fbe4805dd416050b337  brief.md
a669718413e98b944214d068de739c1aff819ba5191a6da0fc4214b4d8f3aea3  leancheck.sh
1fdadf6a5b6f91e1b65d81376c4b8b9e6d98bdfca0f4c2384627e056123a0450  T1-the-loops-switch.md
5a80037aabeba24962ba0dc28ee82fc6f96e6b6697448b2e195c0573557ee306  T2-the-round-trips-structure.md
7315269426665907579fa7fe3e29442941f14f4dc4951827029eca57f46a8370  lean/T1_LoopSwitch.lean
898956f0b199d150cb3188fcee6553e379e7c630617f5380b5248a9bc3c56e78  lean/T2_RoundTrip.lean
```

**Records read.** On `claude/session-e13cf057-20261111`, now at `d5b01b116796172acb2a4c8b0d984f51b89c8b2d` (the checks read `5b543b94`): C-041, C-044, C-051, C-052, and `SurfaceLoop.lean`, `CastGeometry.lean`, `RecordSharpenings.lean`, `WholeSystem.lean`. Between `5b543b94` and `d5b01b11` the first three modules did not change. `WholeSystem.lean` changed in one comment line only. C-052's text changed in item 5's prose; finding 1 covers that. The main checkout's source for all four modules matches the branch head, and its built library is what the compile read.

## Verdict: pass with changes (7 findings and 1 note)

The Lean says what the reports say, and the statements are not vacuous. No hypothesis is stronger than the report admits, apart from the narrowings in findings 3, 4, 6 and 7. The counterexample g₈ is correct. The main structural claim, that a patch may straddle two directions, is a real gap and not a misreading. Every finding below concerns how RESULTS.md compresses the reports, or small errors in the paper-only parts. None of them changes a verdict.

## Findings, most serious first

**1. The "unstated assumption" bullet (RESULTS §3, first bullet) is right about C-044 but misdescribes C-052, and it is stale against the branch head.**
*Claim:* "C-044 item 8 and C-052 item 5 … both need that no patch straddles two directions. C-041 item 5 is about surface points."
*Evidence:* The gap itself is real. `CastGeometry.strip p` is a set of surface points with `SameRay ℝ q.1 p.1`, so a strip lies on one ray. `Place.direction : Real.Angle` is a continuum (`Geometry.lean` l. 40). `cell_strips_disjoint` gives disjoint strips, that is, disjoint point sets. `loopM K w ρ` takes any `K`, and no record theorem ties `K x s` to strips. So a patch of positive area crossed by the strips of two places in nearby directions gives `K x s > 0`, `K y s > 0` and `loopM x y > 0`. T2's `OwnDirection`, `cast_cross_zero` (single-ray patches) and `ownDirection_of_sectors` are the right repair. The bullet is wrong in two ways, though.
- For C-044, the theorem cited in item 8, `strict_fails_across`, is a fixed 2×2 counterexample. It needs no assumption, and it does refute strictness. What rests on the unstated assumption is item 8's prose ("because directions share no surface (C-041)") and the "Why it matters" independence prediction.
- For C-052, the assumption is stated: item 5 begins "If the tables respect directions", and that is `RespectsDirections`. The defect is the prose that credits C-041 with supplying it. At the branch head `d5b01b11` that prose now reads: "C-041 gives the first half of that condition, that casts in different directions land on no common patch". That is exactly the sentence T2 shows is not a consequence of C-041.

*Correction:* replace the bullet with: "C-044 item 8's prose and its independence test, and C-052 item 5's sentence 'C-041 gives the first half of that condition, that casts in different directions land on no common patch' (branch head `d5b01b11`), credit C-041 with a fact about patches. C-041 item 5 proves only that strips (sets of surface points) in different directions are disjoint. Whether two directions share a patch depends on how patches are drawn. The needed hypothesis is that each patch lies within one direction (or within one sector, which then is what 'direction' means): T2 `OwnDirection`, `cast_cross_zero`, `ownDirection_of_sectors`. C-052 does state the hypothesis as `RespectsDirections`; only its credit to C-041 is wrong. C-044's `strict_fails_across` is unaffected."

**2. RESULTS §3 leaves out a record-level correction that T2 makes: the C-044 and C-051 cautions are false as general statements.**
*Evidence:* T2 candidate 8, point 5, and its "Statements … false" item 1. C-044's caution bullet ("a lit state with no drive, fitted with a straight-line loop that sees only the local slope, is read as driven from outside") and C-051's caution (line 45 of C-051 at `d5b01b11`) are worded for the whole class. `g8_counterexample` is a member of the class whose local gain at the lit state is exactly 1, so the fit infers zero outside drive. I checked g₈ by hand and in exact rationals (`review_checks.py`, below):
- monotone, with derivative 8 − 4p³ − 3p² > 0 for p = y − 1 ∈ (−1, 1];
- g(0) = 0 and bounded by 14;
- g/y = 8 − (y−1)³ on (0, 2] and 14/y above 2, strictly decreasing and continuous at 2 (value 7);
- the limit at 0⁺ is 9;
- g₈(1) = 8, so e = 8 at λ = 1/8 with γλ = 9/8 > 1;
- g₈′(1) = 8, so the gain is exactly 1.

RESULTS §2 item 4 lists this only as an error in FINDINGS.
*Correction:* add to §3: "C-044's caution bullet and C-051's caution on reading a self-sustained state are true for their example and for γy/(1+y), not for the whole class. They should read 'is read as driven from outside, or at most as exactly at the switch; never as above it' (T2 `lit_local_gain_le`, `g8_counterexample`)."

**3. The many-place size row claims more generality than `lit_order_one` and `lit_order_two` give.**
*Claim (RESULTS row "Size just past the switch, many places" and §2 item 6):* "the order of growth needs only a positive leading pattern (no symmetry, no connectedness, no single largest value)".
*Evidence:* The conclusion of `lit_between`, `lit_order_one` and `lit_order_two` (T1 l. 757–758, 801–802, 875–876) is about `∀ e, (∀ x, 0 < e x) → loopMap T 0 g e = e → …`. It covers only the state that is positive at every place. Without connectedness, other lit states exist that are zero at some places. Take T = identity on two places, v = (1, 1) > 0: the states (a, 0) and (0, a) are lit and are not ≥ s·v (C-051 `diag_three_states`). Each lit place still grows at order ε, but the theorem does not say so. The theorems also need two-sided bounds on g(y)/y near zero (`hbend`), which the record's class does not supply by itself. On non-vacuity I instantiated `lit_order_one` at one place with γy/(1+y), γ = 101/100, λ = 1, c₁ = 101/200, c₂ = 101/100, δ = 1, s = 1/101, S = 2/101. It compiles (scratch file below, standard axioms), so the hypotheses can all hold at once.
*Correction:* "the order of growth of the state that is positive at every place needs only a positive leading pattern and two-sided bounds on how the response bends near zero; without connectedness there are also lit states that are zero at some places, which these theorems do not cover."

**4. The continuity row drops "one place".**
*Claim (row "Sharp at every finite size"):* "the size of the lit state goes to zero at the switch for every response in the class".
*Evidence:* `onset_continuous` (T1 l. 922–924) is for one place: `e = g (lam * e)`, scalar e. γ is fixed and λ varies (1 < γλ < 1 + η gives λe < δ). T1 itself says "At one place", and for many places only "under the bend hypotheses" through the sandwich, on paper.
*Correction:* "New: at one place, for every response in the class, the size of the lit state goes to zero at the switch (`onset_continuous`); for many places, the same follows from the sandwich under the bend bounds of finding 3."

**5. Two errors in T1's paper proofs (constants unaffected).**
- (a) T1 l. 88: "the leading eigenvalue of −I + diag(g′(y⋆))T is −ε + p·ε + o(ε)". This should be **−pε + o(ε)**. At p = 1 the printed formula gives 0, contradicting T1's own rate of pε. At one place, λg′(y⋆) = 1 + λy⋆h′(y⋆) = 1 − pε. My check on a non-symmetric irreducible 3-place T gives rate/ε = 0.9901 at ε = 10⁻² and 0.9990 at ε = 10⁻³ for γy/(1+y), matching p = 1.
- (b) T1 l. 47 and 56: "e = αv + O(ε²)" in case (a) needs a remainder of order y³ in g (for example g three times differentiable at 0⁺). Under the stated hypothesis (twice differentiable) the projection step gives α only to o(ε), so the honest statement is e = αv(1 + o(1)). The same holds for "O(ε^{3/2})" in case (b) without a fourth-order remainder. The leading constants are correct.

*Constants re-derived and tested:* at one place, g(y)/y = 1/λ at y = λe gives e = 2ε/(−g″(0)λ²) and e = √(6ε/(−g‴(0)λ³)). Numerically, the ratio of true to predicted is:
- 1.0000667 at ε = 10⁻⁴ for γ(1 − e^{−y}), with γ = 2 and γ = 1.3;
- 1.000075 for γy/√(1+y²);
- 1.00006 for tanh(3y).

The many-place constant α = ε(w·v)/(−(g″/2)λ²Σwᵢvᵢ²) holds on a non-symmetric T with w ≠ v: relative error 1.1% at ε = 10⁻² and 0.11% at 10⁻³. T1 tested only a symmetric T.

*Correction:* fix (a) in T1. Qualify (b), or add the smoothness hypothesis.

**6. Lean-versus-paper boundaries blurred in two rows.**
- Row "How loose that limit is": `rat_ratio` proves the identity r = ε/(ε + f + λe) and the two bounds. "Close *exactly* when f ≪ ε²" also needs the converse, which is a paper consequence of the identity and the quadratic. I confirmed it numerically: with f = cε², r → 1/(1 + λa) with λa² + a = γc, giving 0.6180 at c = 1 and 0.3904 at c = 4. Add "the 'only when' half on paper".
- Row "Slowing near the switch": `rat_rate_lit` gives multiple 1 and `tanh_rate_lit` multiple 2 (for 1 < K < 5/4). The multiple one half (γy/(1+√y+y)) is numerics only. `rate_at_silence` needs g differentiable at 0, which the zero-extended responses (`ratResp`, `rootResp`) are not. T1 says both things; the row should too.

**7. The shared-supply row omits T2's caveats.**
*Evidence:* `shared_drive_equal` covers two uncoupled places with the same self-return λ > 0, the same response and the same positive drive, and gives equal resting states for each drive value. `shared_drive_comonotone` uses an ADDED per-place step `loopMapP` with no round trip at all (T = 0). Nothing is shown for places with self-returns and different responses, and "move together" means resting states across drive values; there is no law of change. T2 states all of this (candidate 7, point 2); RESULTS says only "TRUE". For a caution (co-movement does not show coupling), one example is enough, so the verdict stands.
*Correction:* "TRUE as a caution: identical uncoupled places have equal resting states at every shared drive; places with no round trip move the same way for any non-decreasing responses; not shown for unequal responses with self-returns; resting states only, no law of change."

**Note (no correction needed in RESULTS).** T2's build record says the main checkout was at `5b543b94`. It is now at `d5b01b11`. The only change in what T2 imports is a comment line in `WholeSystem.lean`. My rebuild against the current library passes (below).

## What I checked

- **Build.** I re-ran both files through `leancheck.sh`.
  - T1: exit 0, 0 error lines, 34 `#print axioms` lines.
  - T2: exit 0, 0 error lines, 21 warning lines, 52 `#print axioms` lines.
  - Every axiom line in both is `[propext, Classical.choice, Quot.sound]`.
  - Neither source contains `sorry`, `admit`, `native_decide` or `axiom`.
  - Theorem counts are 41 and 54, as in RESULTS.
  - Every theorem named in the two loop tables of RESULTS §1 has its own axiom line. `OwnDirection` is a definition. The helpers named in the reports (`le_zero_of_le_gain`, `g8_hasDerivAt`, `hasDerivAt_tanh`) are covered through the theorems that use them.
- **Statements read against their claims** (hypotheses and conclusions):
  - `response_tanh`, `response_rat`: full `Response` with slope γ, γ > 0. tanh is negative for y < 0; `ratResp` is 0 there; both remain monotone.
  - `below_switch_bound`, `lin_exists`, `lin_unique`: entrywise, for every non-negative fixed point. "γλ < 1" is the record's own λ convention, a positive w with wT ≤ λw.
  - `rat_ratio`; the `lit_*` family; `onset_continuous`; `at_most_one_lit` (irreducible and at least two places); the four rate theorems.
  - `eigenvalues_mono` and `Mρ_eigenvalues_mono`: Mathlib's `IsSymmetric.eigenvalues` are decreasing (`eigenvalues_antitone`, which the proof uses on both sides); `eigenvalues₀` unfolds to them; the k-th is compared with the k-th; the hypotheses are only w ≥ 0 and ρ ≤ ρ′. So C-044's limits line "Only the largest value is compared in item 7" is indeed superseded, by a candidate proof outside the tree. A search of the pinned Mathlib for Courant–Fischer or min-max found nothing relevant either.
  - `loopM_kills_iff`: it is sharper than C-051's `loopM_cancel` (cancellation at every patch) and `loopM_quad_eq_zero_iff` (needs every wρ > 0).
  - `respects_iff_own` against `WholeSystem.RespectsDirections` (l. 647–648).
- **Paper parts:**
  - re-derived the one-place constants and the many-place constant;
  - checked the place-count-equals-rank remark (standard for real symmetric matrices);
  - checked T2's many-place local-gain argument (0 ≤ J ≤ A, Ae⋆ = e⋆, e⋆ > 0, so ρ(J) ≤ ρ(A) = 1): correct.
- **Overlap with C-051:** confirmed that the place-by-place ceiling is stronger than `below_switch_weighted`, that `loopM_kills_iff` is sharper than C-051's form, and that C-051 has no tanh response.
- **Limits:** nothing is read as activation, and no held item is given a meaning. The relaxation law appears only as "if added". Nothing is built on an angle at A: the direction labels are the place's own coordinate. No market claim. No Lean proof is presented as adoption.
- **Reviewer's files**, in the session scratchpad, not in the run folder:
  - `/private/tmp/claude-501/-Users-will-Developer-obelisk--claude-worktrees-activation-l2-answer-0de6a4/d37b11a3-31a7-46dc-a3c4-cd0d14939ba2/scratchpad/rev1/review_checks.py` (standard library; prints ALL PASS);
  - `/private/tmp/claude-501/-Users-will-Developer-obelisk--claude-worktrees-activation-l2-answer-0de6a4/d37b11a3-31a7-46dc-a3c4-cd0d14939ba2/scratchpad/rev1/lean/R1_T1Copy.lean` (a copy of T1 with `review_nonvacuous` appended; exit 0, standard axioms).

## What I did not check

- T3, T4 and T5, and RESULTS rows outside the two loop tables (the second reviewer's part).
- `t1_checks.py` and `t2_checks.py` were not re-run or read line by line; I wrote my own checks instead.
- The proofs inside C-051, C-052 and the record modules (only their statements).
- Whether some later record defines patches that would discharge `OwnDirection`. I found none among the records read.
- T1's tanh bounds (`tanh_lower`, `tanh_upper`, `tanh_state_bounds`) beyond the fact that they compile with the stated hypotheses.
- Stability for reducible T, and the many-place rates beyond one numerical case.

REVIEW: pass with changes (7 findings)


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** `RESULTS.md`, T1 and T2, frozen by sha256 (tracker #163). The folder was first committed in `b7a8733e`. `RESULTS.md` §5 there says "All 17 findings are applied in this page" and gives no recheck mark.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. The "unstated assumption" bullet | closed | §3 first bullet: what C-044 and C-052 credit to C-041, and the needed hypothesis (`OwnDirection`). |
| 2. C-044 and C-051 cautions false in general | closed | Bullet added: "never as above it" (`lit_local_gain_le`, `g8_counterexample`). |
| 3. Many-place generality | closed | The row is narrowed to "the state that is positive at every place", with the bend bounds. Lit states that are zero at some places are named as not covered. |
| 4. Continuity drops "one place" | closed | Row "Sharp at every finite size": "at one place … `onset_continuous`"; for many places, under the two-sided bounds. |
| 5. T1 paper slips | closed | `T1-the-loops-switch.md` line 88: "−p·ε + o(ε) (corrected after review-1 finding 5a …)". Line 47 carries the smoothness qualification ("Under the stated hypotheses the honest statement is e = αv(1 + o(1))"). |
| 6. Lean against paper in two rows | closed | The looseness row gives the "only when" half on paper. The slowing row says which multiples are Lean and which numerics, and gives the differentiability caveat. |
| 7. Shared-supply caveats | closed | Row (line 50): "TRUE as a caution … Not shown for unequal responses with self-returns. Resting states only; no law of change". |

RECHECK: 0 open

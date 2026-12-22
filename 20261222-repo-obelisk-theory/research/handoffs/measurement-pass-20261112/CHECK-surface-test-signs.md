# Check of SURFACE-TEST-SIGNS.md (agent-written, independent checker, 2026-11-12)

Checked: `scratchpad/notes/SURFACE-TEST-SIGNS.md`. Sources read: C-045, `InteriorStore.lean`, C-040, C-049,
C-052, C-056. Numerical checks: `scratchpad/tools/check_signs/check.py`, `conv.py` (standard library only).
Nothing in the repository was changed.

## Verdict

1. The law is quoted correctly, and Step 1 (the integral form) is exactly right. It holds along any run, whatever drives I.
2. P1 and P2 hold exactly only when conditioned on the **whole** kept-work history and the starting hardness. With a finite window, the law itself makes recent sent-back work predict the chance. It can also turn the sign of kept work negative once arrivals are controlled for, and C-040's design controls for recent activity. This is the main defect.
3. P2's "adds nothing" is too strong: the weight is e^(−λa), never zero, and without a fixed λ the claim cannot be falsified. Its rival ("memory needs softening, by item 3") misreads C-045 item 3.
4. P3 needs κ > 0, which item 1 does not state. P4 holds but cannot tell the law from the "recent activity" rival.
5. Missed: exact linearity (no flattening) in the weighted kept sum; zero floor; kept rate saturates at λ/κ; relaxation rate κI+λ and the identity (1−ρ*)(κI+λ) = λ already in C-045.

## The law as recorded

- Lean, `InteriorStore.lean` line 141: `def plainRate (κ I lam ρ : ℝ) : ℝ := κ * (1 - ρ) * I - lam * ρ`. Line 145: `plainRest = κ * I / (κ * I + lam)`. The derivation's formula matches. The comment at lines 129–130 calls ρ "hardness (the share it sends back)" under "steady light I".
- C-045 item 1 (line 18): dρ/dt = κI(1 − ρ) − λρ, one rest ρ* = κI/(κI + λ), every run converges.
- Theorems used:
  - `plain_rest_iff` (l.154) needs only `0 < κ*I + lam`.
  - `plain_closed_form` (l.171) gives ρ t = ρ* + (ρ0 − ρ*)e^{−(κI+λ)t} for t ≥ 0, with I a **constant real number**.
  - `plain_globally_stable` (l.184).
  - `plainRest_mem` (l.164) puts ρ* in [0,1] when κI ≥ 0 and λ ≥ 0.
- Item 2 (l.207): `storeRate k I lam r s = k*(1 - r s)*I - lam*s`.
  - `storeRest_unique` (l.243) needs r continuous, monotone and valued in [0,1], with kI ≥ 0 and λ > 0.
  - `storeRest_strictMono_light` (l.309) needs k > 0, I < I′ and r s < 1.
- Item 3: `second_rest_needs_softening` (l.327) and `rest_unique_of_mild_softening` (l.345) are statements about **rest states under a fixed I**.
- What is proved, and under what conditions:
  - One patch. I is a fixed constant: the steady light does not answer the patch.
  - Solutions are given, not shown to exist (l.29–31).
  - κ > 0 is **not** assumed for item 1. Only κI + λ > 0 is assumed.
  - That ρ stays in [0,1] along a run is not proved. It is true when ρ0 ∈ [0,1], I ≥ 0, κ ≥ 0 and λ ≥ 0 (at ρ=0, ρ′ = κI ≥ 0; at ρ=1, ρ′ = −λ ≤ 0), but it is unproved.
  - Nothing covers a time-varying I. The derivation says so correctly.

## Step 1

- The integral form is an exact identity along any solution. Writing T(s) = (1−ρ(s))I(s) for the realized intake, ρ′ + λρ = κT holds pointwise, and variation of constants gives the stated formula with no approximation. Treating T as "given" is legitimate for an identity about a realized run. It is not a solution formula.
- An equivalent exact form, which the derivation omits, uses arrivals:
  ρ(t) = ρ0·e^{−∫(κI+λ)} + ∫ κI(s)·e^{−∫_s^t (κI+λ)} ds.
  So the same law can be read as "all arrivals harden, and arrivals also speed forgetting". "Sent back does not enter" is true only of the kept-work representation, and only conditionally.
- Numerical check: I(t) = 2 + sin 1.7t + a square pulse; κ = 1.3, λ = 0.4; ρ0 = 0.8; T = 12.
  - Euler gives ρ(12) = 0.90119123.
  - The discrete kept-kernel sum gives 0.90119123, equal to the Euler value.
  - The arrival form, discretised exactly, agrees to 1e−12 at every dt tried (`conv.py`).
  - ρ stayed within [0.797, 0.935].
- The conclusion "hardness now is a decaying sum of past taken-in work" is **exact, but only with the term ρ(t₀)e^{−λ(t−t₀)} included**. That term is what breaks P1/P2 in finite windows.
- The same identity holds for item 2's family, with s in place of ρ and ρ = r(s). The store is then linear in the kept history, for hardening and for softening r alike.

## P1 to P4 one by one

**P1 (kept, not bounced).**
- Exact under the law, conditional on ρ(t₀) and the full time profile of kept work since t₀ (not just its count).
- In practice the window is finite and ρ(t₀) is unobserved. Recent sent-back work B over the window is ρ·I integrated, so B/(K+B) is the recent average hardness, and that is a direct proxy for ρ(t₀). The law therefore *predicts* a positive "sent-back" coefficient whenever kept work is held fixed only over a window comparable to or shorter than 1/λ.
- Simulation: 300 patches; κ = 1, λ = 0.5; random ρ0 and random piecewise arrivals. Regressing ρ(t) on window kept K and window sent-back B:

| Window w | Coefficient on B | Coefficient on K | Kernel-weighted K, with B |
|---|---|---|---|
| 1 (= 0.5/λ) | +0.08 to +0.13 | +0.01 to +0.06 | B coefficient still +0.08 to +0.13 |
| 6 (= 3/λ) | about +0.01 | (not reported) | B ≈ 0.001; weighted-K coefficient ≈ 0.94–0.96 ≈ κ |

- What "holding kept work fixed" requires:
  - kept work weighted by e^{−λ·age};
  - over a span of several 1/λ, or with the hardness at the window start controlled;
  - and therefore λ, or a scan over λ.
- A "sent-back effect" found otherwise does not contradict the law, and P1 is not a clean discriminator against the activity rival unless this is done.

**P2 (forgetting).**
- Under the law, older kept work adds exactly κ·e^{−λa} per unit, which is small but never nothing. "Much older than 1/λ" has to mean a ≫ 1/λ, for example a ≥ 3/λ (weight below 5%).
- Since λ is not fixed by the record, a long memory just reads as a small λ. Stated as "adds nothing", P2 cannot be falsified.
- The testable form is the **shape**: one exponential kernel, so that w(2a)/w(0) = (w(a)/w(0))². Equivalently, a single λ fits all ages.

**P3 (sign).**
- Needs κ > 0. That is an added assumption: item 1 assumes only κI + λ > 0, and κ > 0 appears in `storeRest_strictMono_light` and in C-051 item 7.
- Also needs ρ0 ∈ [0,1] and I ≥ 0. Holds then as ρ = ρ(t₀)e^{−λ·} + κ·(weighted K).
- **Sign hazard.** If the analysis controls for recent arrivals (as C-040's design does, "after controlling for recent activity") and uses an unweighted short window, the law predicts a **negative** coefficient on kept work. At fixed I, low kept work means high past ρ, and ρ persists.
- Simulation, w = 1, regressing ρ on K and I: K coefficient −0.117 (I level fixed across patches) and −0.019 (I level varying). It is positive again at w = 6 and with the kernel-weighted K.
- So a negative kept-work sign in such a test would be read as "softening" while being produced by the hardening law. The derivation must state the window and weighting conditions under which P3's sign is predicted.

**P4 (busier is harder).**
- ρ* = κI/(κI+λ) rises with I iff κ > 0 and λ > 0. With λ = 0, ρ* = 1 for every I > 0.
- Holds only at rest (steady I sustained ≫ 1/(κI+λ)) and only across patches sharing κ/λ: ρ* depends on κI/λ alone. The derivation names a common λ; a common κ is needed too.
- The "recent activity" rival predicts the same sign. P4 is a consequence of the law but not a test that separates it from that rival.

## Missed consequences

1. **Exact linearity, no flattening, zero floor.** ρ(t) − ρ(t₀)e^{−λ(t−t₀)} = κ·Σ kept·e^{−λ·age}, which is linear in the weighted kept sum with slope κ.
   - The bound ρ ≤ 1 is enforced because kept work itself dries up as ρ → 1, not by a flattening in that variable. A model linear in probability is the law's form; a logistic fit is a misspecification.
   - A spot with no kept work for ≫ 1/λ must have revert chance → 0. Any baseline revert rate contradicts the law as written, so the test must say whether it adds a floor.
2. **Kept rate saturates.** At rest the kept flow is λI/(κI+λ) → λ/κ as I grows, while sent-back flow grows without bound. Numerically, with κ = 1 and λ = 0.5, the kept rate goes 0.25, 0.33, 0.40 … 0.496 as I runs 0.5 … 64. Busier spots should show bounded kept work and nearly all extra arrivals undone. At rest, ρ* = (κ/λ)·kept rate.
3. **Faster approach under more arrivals.** The return rate to rest is κI + λ. C-045 already lists the test (1 − ρ*)·(κI + λ) = λ (line 32, citing C-051 item 6), which needs neither κ nor I. It was checked numerically and holds at every I.
4. **Exponential kernel shape** (under P2) as the falsifiable version of forgetting.

## Rivals

- **C-045 item 3 does not say what the derivation says.**
  - Item 3 (line 20) concerns a *second rest state under a fixed light*: "history can matter only if taking in softens", meaning the rest reached depends on the start. It says nothing about old kept work mattering with recent kept work fixed.
  - Under item 2's family, softening or not, the store is still an exact e^{−λa} sum of kept work (Step 1). So softening does **not** make P2 fail when kept history is held fixed. It makes history matter when *arrivals* are held fixed, through intake = (1 − r(s))I.
  - A P2 failure points instead to more than one time scale or more than one store, which the record does not cover.
  - Also, a small λ alone gives long dependence. C-049 line 40: "Slow response is not memory".
  - Fix: the memory rival is "same recent arrivals, different distant past → different lasting chance" (C-049 item 3, line 38: "two systems under the same conditions with different pasts"). It is not a P2 failure.
- **C-049** does say memory can arise when places answer what comes back (items 4, 5, 7; line 34: "A patch together with a place that answers it can remember"). It also says this needs the place's slope above one *and* strict hardening (item 7). The derivation's attribution is correct but too loose.
- **"Watching".** C-040 (line 36) names the rival as "recent activity alone explains it", with controls for "recent activity, tools and ownership". "Watching" is the derivation's gloss on a mechanism; it should be cited as C-040's "recent activity alone". C-040 also names the softening reading ("under a softening one it falls"), which matches the derivation's softening rival.
- **"No dependence".** Fine.

## Many patches and answering places

- **The light answering the patch (C-049; C-052 item 1).**
  - The per-patch law ρ′ = κ(1−ρ)I − λρ is unchanged; only I becomes endogenous. The kept-work identity of Step 1 holds for any I path, so P1–P3, conditioned on the full kept history and ρ(t₀), survive exactly.
  - But the statistical problem in P1 gets worse. Sent-back work raises later arrivals (the place answers), which raises kept work and hardness, so B predicts the future chance through I unless kept history is fully controlled.
  - P4's association survives: C-049's rests have larger e with larger ρ. But the direction can run harder → busier, and with several rests two spots under the same outside supply can differ. P4 then tests the loop, not the patch law alone.
  - Unsteady I also voids the "at rest" premise of P4.
- **Many patches (C-052, C-056).**
  - Each patch has its own store, and there is "no exchange between stores inside the cone" (C-040 line 42). Kept work at one patch does not harden another.
  - If the test's "spot" (an article) spans several patches, its revert share is an arrival-weighted mix of patch hardnesses. Arrivals shifting toward harder patches (as answering places would do, since harder patches send more back) raise the article's revert share and correlate it with sent-back work without any hardening.
  - So P1–P3 at article level require the spot to be one patch, or a homogeneity assumption.
  - C-052 and C-056 cover hardening patches only (C-052 l.44, C-056 l.48); C-056 is discrete time and adds nothing for one patch watched over time.

## What must be added to the derivation

1. State the conditioning required for P1 and P2: kept work weighted by e^{−λ·age} over a span of several 1/λ, or hardness at the window start controlled. State that otherwise the law itself predicts a positive sent-back coefficient.
2. State the sign hazard for P3 when arrivals are controlled with a short unweighted window. Name κ > 0, ρ0 ∈ [0,1] and I ≥ 0 as assumptions.
3. Reword P2: "older kept work adds κe^{−λa}, one exponential with a single λ", not "adds nothing". Give the kernel-shape test.
4. Correct the memory rival: C-045 item 3 concerns rest states under fixed light. Softening leaves the kept-work kernel exponential; it shows up when arrivals, not kept work, are held fixed.
5. Mark P4 as a consequence of the law (at rest, with common κ/λ) that does not separate it from the activity rival.
6. Add the missed consequences: linear in the weighted kept sum with a zero floor; kept rate saturating at λ/κ; the C-045 identity (1−ρ*)(κI+λ) = λ.
7. Note endogenous arrivals and multi-patch spots, and the assumption that a spot is one patch.
8. Name the assumptions:
   - the per-arrival chance equals ρ (already noted);
   - the share of amount equals the share of arrivals, i.e. revert chance independent of arrival size, given that work is counted in words;
   - send-back happens at arrival, while real reverts come later.

Classification:

| Prediction | Status |
|---|---|
| P1, P2 (kernel form) | Consequences of the law, given the conditioning above. They hold for item 2's whole family (hardening or softening), so they test "one store fed by kept work, single exponential loss", not hardening. |
| P3 | A consequence given κ > 0 (or r increasing in item 2). This is the hardening test. |
| P4 | A consequence at rest given common κ/λ. Too weakly tied to the law to count as a test of it against "recent activity". |

## Not checked

- No Lean was built, and the theorems were not re-verified.
- C-051, C-055, C-060, C-063 and C-065 were not read, apart from what the read records quote.
- The measurement notes cited in C-040 were not read.
- The simulations are mean-field (they regress the chance, not Bernoulli outcomes) and use one parameter set. They show that the signs are possible under the law, not how large the effects would be on a real record.

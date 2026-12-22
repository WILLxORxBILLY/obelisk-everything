# Results: a share sent back that depends on the arrival as well as the store (tracker #202)

Agent-written 2026-11-13 (UTC) by alpha-trion, a subagent of the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream (not yet run). Brief: `brief.md` in this folder. Everything here is about encodings. Nothing is adopted and no law is chosen. Nothing says the share does depend on the arrival in any system, and nothing is said about rain, soil, an encyclopedia or any real record. A "kind" is any partition of arrivals and has no meaning given to it. Activation is not used, and no meaning is proposed for anything Will is holding.

## Picture first

Take a doorway with a queue behind it, the store being how full the room is.

**Before (C-045, C-076).** The door's answer depends on the room alone. If that answer changes continuously with the room, the share turned away cannot jump when a crowd arrives. It only drifts as the room fills, because the room fills continuously. At rest the room's level fixes what is let in. So two different crowd rates can never be let in at one and the same positive rate: a rest curve that is exactly flat with something taken in is impossible.

**After, B1 (the answer depends on the crowd's rate too).** Now the share turned away can jump the instant the rate steps. It jumps exactly when the door's answer at that room level differs between the two rates. One member is a doorway that passes at most c(s) a minute. Its rest curve is the broken line min(I, C): it rises with the arrival rate up to C and is exactly flat from there on, at a positive value. This changes the shape of the rest curve, not just a reading of it. Every store-only member's curve keeps rising, however little, while anything is taken in. The capacity member's curve has a corner and then a true shelf. What B1 does not change: under a share that never falls as the room fills, one rate still has at most one rest.

**After, B2 (kinds).** Members and strangers each have their own share of the one room. The law is then exactly C-045's law with the share pooled over everyone, weighted by arrival rates. The shape of the law is unchanged; what changes is that the pooled share now depends on the mix. Two consequences follow, both exact.

- **Reversal.** One room can turn away more members *and* more strangers when it is fuller, and still look as if it turns away fewer overall, because the mix changed.
- **Memory depends on the kind.** At one total rate, a room with only "hardening" arrivals has one resting level, while the same room with only "softening" arrivals has three. With one tenth hard and nine tenths soft it has two.

## Module

The module is `theory/proofs/lean/Obelisk/ArrivalShare.lean`, namespace `Obelisk.ArrivalShare`, outside the core build. Its header reads "ADDED candidate encoding, adopts nothing". It brings in `Obelisk.StoreRestRise`, and through it `Obelisk.InteriorStore`, and changes nothing in either. It has 53 written declarations (17 definitions and 36 theorems). Counting auxiliaries and equation lemmas, it adds 106 declarations to the environment; one of these is the equation lemma `Obelisk.StoreRestRise.takenIn.eq_1`, which is generated here. It declares no instances.

Each added definition is an ADDED candidate encoding that adopts nothing:
- `stepRate t0 I I' t`: the arrival rate is I before t0 and I′ from t0 on.
- `capShare c s I`: the capacity member, equal to 0 when I ≤ c s and to 1 − c s / I otherwise.
- `kindRate k λ I r s = k·Σᵢ (1 − rᵢ s)·Iᵢ − λ s`: the B2 law.
- `pooled I r s = Σᵢ Iᵢ·rᵢ s / Σᵢ Iᵢ`: the pooled share.
- `kindRateUptake λ k I r s = Σᵢ kᵢ·(1 − rᵢ s)·Iᵢ − λ s` and `pooledUptake k I r s = Σᵢ kᵢ·Iᵢ·rᵢ s / Σᵢ kᵢ·Iᵢ`: kinds with their own uptake constants.
- The worked cases: `shareA` (1/20 + s/100), `shareB` (1/2 + s/100), `twoShares`, `mix1` = (20, 80), `mix2` = (5880/47, 1960/141), `hardKind` = `plainShare` (the level cut off at 0 and 1), `softKind` = 1 − `plainShare`², `hardSoft`, `allHard` = (2, 0), `allSoft` = (0, 2), and `mixNineTenths` = (1/5, 9/5).

Setting: `storeRate k I λ r s = k(1 − r s)I − λ s` and `takenIn r I s = (1 − r s)·I`. Under B1 the law at rate I is `storeRate k I λ (fun x => r x I)`.

## Per statement

**1. The jump: TRUE.**
- (a) `storeOnly_share_continuousAt`. Hypotheses: r is continuous at s(t0), and the path s is continuous at t0. Conclusion: t ↦ r(s t) is continuous at t0. No arrival rate appears.
- (a), along a run: `storeOnly_share_continuousAt_run`. Hypotheses: r is continuous, and s has a derivative at t0 equal to `storeRate k (Ipath t0) λ r (s t0)`, for any rate path Ipath, stepped or not. Conclusion: the same.
- (b) `stepShare_left`. Hypotheses: x ↦ r x I is continuous, and s is continuous at t0. Conclusion: the share along the path under `stepRate t0 I I'` tends to r(s t0, I) along 𝓝[<] t0.
- (b) `stepShare_right`. Hypotheses: x ↦ r x I′ is continuous, and s is continuous at t0. Conclusion: the share tends to r(s t0, I′) along 𝓝[≥] t0.
- (b) `stepShare_continuousAt_iff`. Hypotheses: both of the above. Conclusion: the share along the path is continuous at t0 if and only if r(s t0, I) = r(s t0, I′). So it jumps exactly when the two differ.
- Continuity is needed only at the two rates used, not at every rate.

**2. A fixed capacity is a member, and no store-only share is one: TRUE.**
- (a) `storeOnly_two_rates_rest`. Hypotheses: k ≠ 0, I ≠ I′, and the level s is a rest at both I and I′. Nothing is assumed about r: it need not be monotone, continuous or bounded. Conclusion: r s = 1, and the rate taken in is 0 at both rates.
- (a) `storeOnly_equal_intake_zero`. Hypotheses: k > 0, λ ≠ 0, I ≠ I′, rests s at I and s′ at I′, and equal rates taken in. Conclusion: both rates taken in are 0. Nothing is assumed about r.
- (b) The member, `capShare`, and its properties:
  - `capShare_eq_max`: for I > 0 it equals max 0 (1 − c s / I).
  - `capShare_takenIn`: for I > 0, what is kept is min I (c s).
  - `capShare_monotone`: for c antitone and I > 0, the share never falls with the store.
  - `capShare_mem`: for I > 0 it lies in [0, 1] wherever c s ≥ 0.
  - Where c s < 0 the share is above 1. That never happens at a rest. At I = 0 the law does not depend on the share at all.
- (b) `capLevel_existsUnique`. Hypotheses: k > 0, λ > 0, c continuous and antitone, c 0 > 0. Conclusion: there is s_c > 0 with k·c(s_c) = λ·s_c, and no other level, positive or not, solves that equation. **No further hypothesis on c is needed.** Continuity is used only here, for the intermediate value step.
- (b) `capacity_rest`. Hypotheses: k > 0, λ > 0, c antitone, k·c(s_c) = λ·s_c, s_c > 0, I ≥ 0. Conclusion: there is exactly one rest at rate I, and the rate kept there is min I C, with C = λ·s_c/k. Continuity of c is not needed once s_c is given. The rest is k·I/λ when I ≤ C and s_c when I > C.
- (b) `capacity_flat`. Hypotheses: those of `capacity_rest`, with C ≤ I and C ≤ I′, and rests at both rates. Conclusion: the rates kept are equal and positive. Combined with (a), no share of the store alone does this.

**3. Never two rests at one rate: TRUE.**
- `rate_share_rest_le_one`. Hypotheses: x ↦ r x I is monotone, k > 0, I ≥ 0, λ > 0. Conclusion: two rests at that rate are equal. No continuity or bounds are needed. It comes from `same_rate_same_rest`.
- `rate_share_rest_unique`. Hypotheses: also x ↦ r x I continuous with values in [0, 1]. Conclusion: exactly one rest. It comes from `storeRest_unique`.

**4. The mix is the law: TRUE.**
- `kindRate_eq_storeRate`. Hypothesis: T = Σ Iᵢ > 0. Conclusion: `kindRate k λ I r s = storeRate k T λ (pooled I r) s`.
- `pooled_mul_total`. Hypothesis: T > 0. Conclusion: pooled·T = Σ Iᵢ·rᵢ s, so the pooled share is the share of all arrivals sent back.
- `pooled_monotone`: if every Iᵢ ≥ 0, T > 0 and every rᵢ is monotone, the pooled share is monotone.
- `pooled_continuous`: if every rᵢ is continuous, so is the pooled share (no condition on the rates).
- `pooled_mem`: if every Iᵢ ≥ 0, T > 0 and every rᵢ is in [0, 1], so is the pooled share.
- `kindRate_rest_le_one`. Hypotheses: k ≥ 0, λ > 0, Iᵢ ≥ 0, T > 0, every rᵢ monotone. Conclusion: at most one rest.
- `kindRate_rest_unique`. Hypotheses: also every rᵢ continuous and in [0, 1]. Conclusion: exactly one rest.
- General weights: `kindRateUptake_eq_storeRate`. Hypothesis: K = Σ kᵢ·Iᵢ > 0. Conclusion: the law with per-kind uptake is `storeRate 1 K λ (pooledUptake k I r)`, which weights each kind by kᵢ·Iᵢ.

**5. Pooled counts can read hardening as softening: TRUE.** `pooled_reverses` proves the following, with no hypotheses (an exact case):
- `shareA` and `shareB` are strictly increasing.
- With k = 1 and λ = 49/10, the store 10 is a rest under `mix1` and the only one, and the store 20 is a rest under `mix2` and the only one.
- Each kind is sent back strictly more at 20 than at 10.
- The pooled share is 51/100 at the first rest and 59/200 at the second, which is strictly lower.

These shares are not bounded by 1 everywhere: `shareA` exceeds 1 above store 95 and `shareB` above 50. At both rests they are inside [0, 1], and the reversal uses only their values there.

**6. Whether a place can remember can depend on what arrives: TRUE, and exact.**
- `hardKind_continuous`, `hardKind_monotone`, `hardKind_mem`, `softKind_continuous`, `softKind_antitone` and `softKind_mem` show that both kinds are continuous with values in [0, 1]; the first never falls and the second never rises.
- `memory_depends_on_kind`. With k = λ = 1 and total rate 2: under `allHard` the rests are exactly {2/3}, and under `allSoft` they are exactly {0, 1/2, 2}.
- The mixed case: `memory_mixed_ninetenths`. With one tenth hard and nine tenths soft, the rests are exactly {1/3, 9/5}. At 1/3 the rate touches zero without changing sign; on [0, 1] it is (3s − 1)²/5.
- Count along the mix (worked by hand, **not proved in Lean** except at soft share 0, 9/10 and 1). Let p be the soft share at total rate 2.
  - The rate is 2p − s above store 1 and 2(1 − p) − s below 0. On [0, 1] it is the quadratic 2p·x² − (3 − 2p)·x + 2 − 2p, whose discriminant 20p² − 28p + 9 vanishes at p = 1/2 and at p = 9/10.
  - Number of rests: 1 for p < 9/10, 2 at p = 9/10, and 3 for 9/10 < p ≤ 1.
  - This was confirmed exactly at eight sampled values of p (`numerics/after_proof.py`, `.log`).

**7. Anything false: nothing.** Every statement holds as briefed, with the hypotheses named above. The refinements are listed under "Corrections to the brief".

## Corrections to the brief

These are refinements; nothing in the brief is false.

1. Statement 1(b) needs continuity in the store only at the two rates I and I′. The "continuous path" can be supplied by the store law itself: a derivative at t0 under any rate path is enough (`storeOnly_share_continuousAt_run`).
2. Statement 2(a): the first part needs only k ≠ 0, nothing on λ. The consequence needs k > 0 and λ ≠ 0.
3. Statement 2(b):
   - Existence of s_c needs nothing beyond the brief's hypotheses (continuous, never rising, positive at 0).
   - s_c is unique among all levels, not only positive ones.
   - Once s_c is given, the rest statement does not use continuity of c.
   - As the review noted (P12), the share exceeds 1 where c < 0, which is harmless at rest.
4. Statement 4: monotonicity and the [0, 1] bound of the pooled share need every rate Iᵢ ≥ 0; continuity does not.
5. Statement 6: the rest sets are exact (not "at least three"). The mixed case brings a touching rest at soft share 9/10, where the count goes from 1 to 3.

## What this does not establish

- No law is chosen, and nothing says any share depends on the arrival anywhere. The capacity member is one member of B1, not the B1 law.
- Statement 1 is about one patch under one kind with an exogenous step. The review's points stand (P6): a pooled reading jumps under store-only laws whenever a step changes the mix (that follows from statement 4), and a steep store-only share can follow a step faster than any reading interval. Neither point is formalized here.
- Statement 6 is about rests only. Nothing is proved about stability, convergence of runs or forgetting when the pooled share is not monotone. The softening-condition route of C-045 item 3 (`second_rest_needs_softening`) is not used. The mix is held fixed in time.
- The count of rests along the mix (1, 2, 3) is proved only at soft shares 0, 9/10 and 1. Elsewhere it is a hand derivation checked at sampled points.
- B1's falling rest curve (review P7, a capacity that shrinks with the crowd) is not formalized.
- Existence of solutions of the time laws is not proved; statement 1 is about whatever path is given.

## Build receipt

- **Toolchain:** Lean 4.34.0 (arm64-apple-darwin24.6.0, commit 293d5d0c0c3f3dded4688b3ccd6a33939ac5102b), with Mathlib pinned from the project manifest. No cache download was made and `OBELISK_FETCH_CACHE` was not set.
- **Checkout:** `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD `e8e2ee8c` at build time. The two new Lean files and this folder's new files are uncommitted. Nothing was committed or staged by this run.
- **Build:** `cd theory/proofs/lean && lake build Obelisk.ArrivalShare`. Result: `✔ [8926/8926] Built Obelisk.ArrivalShare (26s)`, `Build completed successfully (8926 jobs)`, 0 warnings. Log `build.log`, sha256 `52695ca002efedbfac5f3fada4fecebe942d7e149e7114e91f39ce37834fa8b9`.
- **Axiom report:** `lake env lean check/ArrivalShareAxioms.lean` writes `axioms.log`, sha256 `ed95ca7e8fb421b0d5d4f0583cb946c56539faf4a931c18516256592be7327e3`.
  - It covers all 106 declarations the module adds to the environment, found by an environment scan of the built module (a module-index match on `env.constants`; the scan script was kept in the session scratchpad, not in the repository). There are no private auxiliaries.
  - 72 declarations depend on `[propext, Classical.choice, Quot.sound]` and 34 on `[propext]`. There is no `sorryAx` and no other axiom.
- **Source checks:**
  - There is no `sorry`, `admit`, `native_decide`, `axiom` or `instance` declaration.
  - No line of any comment or docstring begins with the word "import"; the only such lines are the two real header lines.
  - Obelisk/MarginFacts.lean was not built or touched, and no existing file was edited.
- **File hashes (sha256):**
  - `Obelisk/ArrivalShare.lean`: `d087d6b25478de6d5865ef708e1b2c247be09396e73a2fa0cbb12659ca720d08`
  - `check/ArrivalShareAxioms.lean`: `c05d0c6fe97280d463ed36a15c467157f747c3b75c186d508a1f59bda9895b86`
  - `numerics/after_proof.py`: `ba0f2a92edcfe071fa4e0f7375f293e3cc36cb731ac9e9e5cdc932fd30337113`
  - `numerics/after_proof.log`: `44769d38e76e86460aefe0f7b76f371a0e387307928ae510e211b2a30d8d6e2d`

## How to check

1. `cd theory/proofs/lean && lake build Obelisk.ArrivalShare`
2. Run `lake env lean check/ArrivalShareAxioms.lean`. Every line should name only `propext`, `Classical.choice`, `Quot.sound`, or none.
3. `python3 -I records/runs/20261113-arrival-share/numerics/after_proof.py`

## Not done

- **No step was added to `theory/proofs/reproduce.sh`**, because the brief forbids editing existing files. The lead may add these lines:
  - `echo "project-build: compiling out-of-root module ArrivalShare (tracker #202)"`
  - `lake build Obelisk.ArrivalShare`
  - `echo "axiom-report: check/ArrivalShareAxioms.lean"`
  - `lake env lean check/ArrivalShareAxioms.lean`
- No candidate record or dated note was written into C-045 or C-076, which are existing files.
- The starscream review has not been run.

**Added 2026-11-13 by the session `e13cf057` (not the theorist), after the review (`records/runs/20261111-formal-edition/review.md`, findings 230 to 239).** Correction 1 above, and the description of `storeOnly_share_continuousAt_run` in the module ("stepped or not"), present a stronger hypothesis as a weaker one: a rate of change at the moment implies continuity there, and at the step itself a path following the store law has none whenever the step changes what is taken in, so there continuity is assumed, not derived. The module is left unchanged so that its hash stays the one reviewed. The `reproduce.sh` step and the record were added by the session in `8f9b9596`; the review has been run.

STATUS: done, not run: starscream review; reproduce.sh step (existing file, left for the lead)

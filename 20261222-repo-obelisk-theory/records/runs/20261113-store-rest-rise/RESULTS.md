# Results: how little the rest curve can rise under C-045 item 2 (tracker #200)

Agent-written 2026-11-13 (UTC) by alpha-trion, a subagent of the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream (not yet run). Brief: `brief.md` in this folder. Nothing here is adopted, no law is chosen, no meaning is given to anything Will is holding, and nothing is said about soil, rain or any real record. Activation is not used.

## Picture first

Take the bucket of the brief, its lid closing as it fills (the share sent back, r, never falls as the store grows). Before, under the plain law: the lid closes in proportion to the level, so going from a gentle arrival rate to a hard one moves the resting level a long way. In the exact case of the pre-brief check (k = λ = 1, base 65, top 180, fitted to take in 45.5 at the base), what is taken in at rest rises by about 37 from base to top.

After, with the ramp: the lid stays wide open up to level 35, then shuts over a stretch of width w. Every resting level at any arrival rate above 35 is now inside that stretch. What is taken in at rest equals what leaks, λ·s/k, so it is fixed by the resting level, and it can move by at most λ·w/k however hard the arrivals become. With w = 1/100 the rise from 65 to 180 is 0.0034, two ten-thousandths of the plain law's. The surviving shape changes: the rest curve is no longer a rising saturation curve but a near-flat shelf at λ·s0/k with a rise of at most λ·w/k across all strong arrival rates. It never goes completely flat, though: while anything at all is taken in, harder arrivals settle strictly higher and take in strictly more. A completely flat shelf (a fixed capacity) is only a limit of the family, not a member. A lid that snaps shut at one level has no resting level at all under strong arrivals.

## Module

`theory/proofs/lean/Obelisk/StoreRestRise.lean`, namespace `Obelisk.StoreRestRise`. It is outside the core build and has the header "ADDED candidate encoding, adopts nothing". It brings in `Obelisk.InteriorStore` and changes nothing in it. It adds 39 written declarations (6 definitions, 33 theorems); with auxiliaries and equation lemmas, the module adds 70 declarations to the environment. It declares no instances.

Added definitions, each an ADDED candidate encoding that adopts nothing:
- `takenIn r I s = (1 − r s)·I` is the rate taken in.
- `ramp s0 w s = min 1 (max 0 ((s − s0)/w))` is the ramp share.
- `rampRest k I λ s0 w = k·I·(w + s0)/(λ·w + k·I)` is the ramp's rest.
- `jump s0 s` is 1 when s0 ≤ s and 0 otherwise.
- `plainShare s = min 1 (max 0 s)` is the plain share as a member of the family. It equals `ramp 0 1` (`plainShare_eq_ramp`).
- `plainIntake m I = m·I/(m + I)` is the plain law's rest intake.
- `plainFit I0 T0 = T0·I0/(I0 − T0)` is the plain law's fitted level.

Common setting: `storeRate k I λ r s = k(1 − r s)I − λs` from `InteriorStore`. "Hardening" below means `Monotone r` and `∀ s, 0 ≤ r s ∧ r s ≤ 1`.

## Per statement

**1. At rest, what is taken in is what leaks: TRUE.** `takenIn_eq_leak`. Hypotheses: k > 0 and `storeRate k I λ r s = 0`. Conclusion: `takenIn r I s = λ·s/k`. Nothing is assumed about r, I or λ.

**2. The rest curve never falls, and rises by at most the extra arrivals times the share taken in: TRUE.** All three parts assume hardening, k > 0, 0 ≤ I < I′, λ > 0, s a rest at I and s′ a rest at I′.
- `takenIn_mono`: `takenIn r I s ≤ takenIn r I' s'`.
- `takenIn_strictMono`: with also r s < 1, the inequality is strict. It uses `storeRest_strictMono_light`.
- `takenIn_rise_le`: `takenIn r I' s' − takenIn r I s ≤ (1 − r s)(I′ − I)`.

**3. The band: CORRECTED (one hypothesis added), with the general form.**
- `rest_mem_band` is the general form. Hypotheses: k ≥ 0, I ≥ 0, λ > 0; r ≤ a at every level s ≤ s0; r ≥ b at every level s ≥ s1; λ·s0 ≤ k(1 − a)I; k(1 − b)I ≤ λ·s1. Conclusion: every rest s satisfies s0 ≤ s ≤ s1. It uses neither monotonicity nor continuity of r.
- `rest_mem_band01` is the brief's form, with r = 0 up to s0, r = 1 from s1 on, k I ≥ λ s0, k ≥ 0, I ≥ 0, λ > 0, **and 0 ≤ s1**. Conclusion: every rest lies in [s0, s1].
- `takenIn_band_diff` gives the consequence. With k > 0, the hypotheses above at two rates I and I′ (both ≥ 0, both with k·I ≥ λ·s0), and rests s and s′: `|takenIn r I' s' − takenIn r I s| ≤ λ(s1 − s0)/k`.
- **Correction:** the brief's statement 3 is false without 0 ≤ s1 (it says s0 ≤ s1 but not that the levels are non-negative). The counterexample is `band_needs_nonneg`: the ramp from −2 to −1 is continuous, non-decreasing, with values in [0, 1], 0 up to −2 and 1 from −1 on. It has a rest at s = 0 for every k, I and λ, because there r = 1 and nothing is stored, and 0 is not in [−2, −1]. The brief's condition k·I ≥ λ·s0 holds there for every k·I ≥ 0. With non-negative levels, as the brief evidently meant, the statement is true as written.

**4. As small as one likes: TRUE.**
- `ramp_continuous`, `ramp_monotone` (w > 0), `ramp_mem`, `ramp_of_le`, `ramp_of_ge`, `ramp_of_mem` show that the ramp is a continuous hardening member, with its three pieces.
- `ramp_rest`. Hypotheses: λ > 0, w > 0, 0 ≤ s0, λ·s0 < k·I. The hypothesis k > 0 is not needed here. Conclusions: s0 < `rampRest` < s0 + w (strictly inside the climb); `rampRest` is a rest; every rest equals it. `rampRest_eq_brief` shows it equals the brief's k·I·(1 + s0/w)/(λ + k·I/w) for w > 0 and λw + kI ≠ 0.
- `rise_arbitrarily_small`. Hypotheses: k > 0, λ > 0, ε > 0, 0 ≤ s0, λ·s0 < k·I, I < I′. Conclusion: there is an r that is continuous, monotone and [0, 1]-valued (the ramp from s0 with w = ε·k/(2λ)). It has a rest at I and a rest at I′, and for every pair of rests, 0 < `takenIn r I' s' − takenIn r I s` < ε.
- The brief asks for s0 > 0. The theorem allows s0 ≥ 0, which is weaker.

**5. Never nothing: TRUE, with one refinement for the jump.**
- `takenIn_strict_of_pos`. Hypotheses: hardening, k > 0, 0 ≤ I < I′, λ > 0, rests s at I and s′ at I′, and `0 < takenIn r I s`. Conclusion: `takenIn r I s < takenIn r I' s'`. No continuity is used.
- `no_fixed_capacity`: under the same hypotheses, the two rates taken in are not equal, so a fixed positive capacity is not in the family.
- `const_one_takes_nothing`: a zero rise does occur at zero intake. The member r ≡ 1 rests at 0 at every rate and takes in nothing. This is the only kind of flat stretch the family allows.
- `step_rest`. Hypotheses: r = 0 below s0, r = 1 above s0, any value at s0, 0 < s0, λ > 0, λ·s0 < k·I. Monotonicity and continuity are not assumed. Conclusion: any rest is s0 itself, and then k(1 − r s0)I = λ·s0.
- `step_no_rest`: if r s0 is 0 or 1 (either way of placing the jump), there is no rest at any rate with k·I > λ·s0.
- `jump`, `jump_monotone`, `jump_mem`, `jump_no_rest`: the brief's jump (value 1 at s0) is monotone and [0, 1]-valued but not continuous, and it has no rest for 0 < s0, λ > 0 and k·I > λ·s0.
- **Refinement (not a falsity in the brief, but worth knowing):** a jump whose value at s0 is some c strictly between 0 and 1 does have a rest, at s0, but only at the single rate I = λ·s0/(k(1 − c)) (`step_rest`). That one-off rest is how a discontinuous lid can "balance" one arrival rate. It cannot give equal intake at two rates.

**6. Against the plain law, from the same base: TRUE.**
- `plain_takenIn`. Hypotheses: k > 0, λ > 0, I ≥ 0, and s a rest of `plainShare`. Conclusion: `takenIn plainShare I s = λ·I/(k·I + λ)`. It uses `plainRest_mem` and `plain_rest_iff`.
- `plain_fit_reproduces`. Hypotheses: k > 0 and 0 < T0 < I0. With λ = `plainFit I0 T0`·k, the plain member takes in exactly T0 at rest at I0, and `plainIntake (plainFit I0 T0) I` at rest at any I ≥ 0.
- `plain_rise_pos`: for 0 < T0 < I0 < I1, the fitted plain law's rise P = `plainIntake (plainFit I0 T0) I1 − T0` is positive.
- `ramp_beats_plain`. Hypotheses: k > 0, λ > 0, 0 < T0 < I0 < I1, ε > 0. Conclusion: there are s0 ≥ 0 and w > 0 such that the ramp with these k and λ has rests at I0 and at I1, and every pair of rests satisfies |intake at I0 − T0| < ε and 0 < rise < ε·P. The construction is s0 = k·T0/λ and w = min(ε, εP)·k/(2λ).

**7. Same rate, same rest: TRUE, and sharpened.**
- `same_rate_same_rest_of_unique` is the brief's form, from `storeRest_unique`. Hypotheses: r continuous and hardening, k·I ≥ 0, λ > 0. Conclusion: two rests at one rate are equal and take in the same.
- `same_rate_same_rest` is the sharpening. It needs only `Monotone r`, k·I ≥ 0 and λ > 0: no continuity and no bounds, because `storeRate_strictAnti` already makes the rest unique when it exists. Continuity is needed only for existence.

**8. Anything false: one item.** Statement 3 needs 0 ≤ s1 (see above, `band_needs_nonneg`). Nothing else in the brief is false. Two sharpenings: the hypothesis k > 0 is not needed for the ramp's rest, and statement 7 does not need continuity.

## Corrections to the brief

1. Statement 3: add 0 ≤ s1 (non-negative levels). Counterexample: `band_needs_nonneg`.
2. Statement 5, the jump: "no rest" holds when the value at the jump is 0 or 1. With an intermediate value c, there is exactly one rate, λ·s0/(k(1 − c)), at which it rests (at s0).
3. Statement 7: continuity is not needed for "two rests at one rate are equal" (`same_rate_same_rest`).
4. Answer to the brief's question "Is a rise of exactly zero inside the family, or only its limit?": with positive intake, only its limit (`takenIn_strict_of_pos`, `no_fixed_capacity`). With zero intake, a zero rise occurs (r ≡ 1, `const_one_takes_nothing`).

## What this does not establish

- It does not say which law any place follows, and it says nothing about the rain-plot record or any other record. It shows only that C-045 item 2's family contains members whose rest curve is as flat as one likes above a threshold, so a small observed rise does not by itself rule item 2 out, while it does strain item 1's plain law fitted at the same base. Whether such a steep lid is plausible anywhere is not addressed.
- It is about rests only: nothing about how fast runs approach a rest under the ramp. The general bound, |s(t) − s*| ≤ |s(0) − s*|e^{−λt}, is `store_globally_attracting` in `InteriorStore`.
- It covers no history effects: a gap between two runs at the same rate, both at rest, falls outside the family (statement 7). A run not yet at rest is not covered.
- The plain law comparison in statement 6 matches the base intake to within ε, not exactly.

## Build receipt

- Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit 293d5d0c0c3f3dded4688b3ccd6a33939ac5102b), pinned Mathlib from the project manifest. No cache download and no `OBELISK_FETCH_CACHE`.
- Checkout: `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`. HEAD at the time of the build was `a541c995` (it moved from `203ce248` during the run because the lead committed the brief). The two new Lean files are uncommitted, and nothing was committed by this run.
- Build: `cd theory/proofs/lean && lake build Obelisk.StoreRestRise`. To force a fresh compile for the log, only this module's own `.trace` file in `.lake/build` was removed first. Result: `✔ [8925/8925] Built Obelisk.StoreRestRise (8.0s)`, `Build completed successfully (8925 jobs)`, 0 warnings. Log: `build.log`, sha256 `ee82b8f835010f437cc2a58fb313dc946fb5a83a1ff1dfdd1c002b46a0879346`.
- Axiom report: `lake env lean check/StoreRestRiseAxioms.lean` writes `axioms.log`, sha256 `f5d37b406bad9b0fa6341daba7d4576ba63c880fae8a1a8570e000b80acebce8`.
  - It covers all 70 declarations the module adds to the environment. They were found by an environment scan of the built module (module index match on `env.constants`; scan script kept in the session scratchpad, not in the repository): 39 written declarations plus auxiliaries and equation lemmas, with no private auxiliaries.
  - 46 declarations depend on `[propext, Classical.choice, Quot.sound]` and 24 on `[propext]`. There is no `sorryAx` and no other axiom.
- Source checks: no `sorry`, `admit`, `native_decide`, `axiom` or `instance` declaration. No line of any comment or docstring begins with the word "import"; the only such lines are the two real header lines.
- File hashes (sha256): `Obelisk/StoreRestRise.lean` `98cb8d380da074a210575f605aff672a3ae949324c7fb60fea31c082371ac0b6`; `check/StoreRestRiseAxioms.lean` `470ade446c8c6b02476d11b376080ecdd15ac52ad88b58721af952ac28241f70`.
- Exact numerics after the proof: `numerics/after_proof.py` and `.log` (plain Python fractions, no numpy). They check the ramp rest and its two forms, the plain member's rest intake, the fit identity and statement 6's construction on small exact cases. All checks pass.

## How to check

1. `cd theory/proofs/lean && lake build Obelisk.StoreRestRise`
2. `lake env lean check/StoreRestRiseAxioms.lean`, and confirm that every line names only `propext`, `Classical.choice`, `Quot.sound`, or none.
3. `python3 -I records/runs/20261113-store-rest-rise/numerics/after_proof.py`

## Not done

- **No step was added to `theory/proofs/reproduce.sh`**, because the brief forbids editing existing files. The lead may add these lines (in the form of the OutAndBack step):
  - `echo "project-build: compiling out-of-root module StoreRestRise (tracker #200)"`
  - `lake build Obelisk.StoreRestRise`
  - `echo "axiom-report: check/StoreRestRiseAxioms.lean"`
  - `lake env lean check/StoreRestRiseAxioms.lean`
- C-045's record (`theory/conjectures/C-045-the-interiors-store.md`) is not updated. A candidate dated note for the lead: "Item 2's family contains members whose rest intake rises by less than any ε above a threshold (`rise_arbitrarily_small`), but never by zero while intake is positive (`takenIn_strict_of_pos`); Obelisk/StoreRestRise.lean, tracker #200."
- The starscream review has not been run.

**Added 2026-11-13 by the session `e13cf057` (not the theorist), after the review (`records/runs/20261111-formal-edition/review.md`, findings 217 to 229).** The step in `reproduce.sh` and the pointer in C-045 were added by the session in `3c02e76c`; the review has been run. Two phrases above say more than is proved and are left as written: "only a limit of the family" and "a completely flat shelf ... is only a limit". What is proved is that the rise can be made smaller than any positive amount and is never nothing while anything is taken in; nothing is proved about a limit of the laws (their limit, a share that jumps, has no rest) or of their rest curves.

STATUS: done, not run: starscream review; reproduce.sh step (existing file, left for the lead)

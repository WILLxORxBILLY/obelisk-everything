# Lean results: how the inside of the cone might change, and how it might be coupled to the outside

Agent-written 2026-11-11 by Alpha Trion (Opus 5.5), a subagent of the Claude Code session `62d1a55c`. **No tracker issue**: Will's rules for this line of work do not use the tracker (the brief says so). Nothing was committed. Nothing is adopted. No theory text, carrier (`CURRENT-POSITION.md`, `RULES.md`, `CLAIMS.jsonl`, `APPROVALS.jsonl`), ledger, `Obelisk.lean` or existing Lean file was touched. Files written: `theory/proofs/lean/Obelisk/InteriorDynamics.lean`, `theory/proofs/lean/check/InteriorDynamicsAxioms.lean`, and this file.

Input: `DELIBERATION.md` in this folder, §4 (eleven statements). The module is outside the build root.

## A picture first

Take the cone as it always is: unit height, base radius 1, sides at 45°, the same for every A. Inside it, put one weighted point: a quarter of a unit from the axis, at half height, weight 1. Just outside the cone, at half height and three quarters of a unit from the axis, sits one fixed place that reads the field the inside gives off (the field falls off with separation from the point; at that place it reads 4/5).

*Before (door shut).* The weight never changes. The place reads 4/5 at every moment, whatever the place does. The outside is the outside alone, driven by a constant field.

*After (door open, one labelled update).* The weight is reset each moment to whatever the place showed. Start the place at 0: at moment 0 the place reads 4/5; at moment 1 the weight has become 0 and the place reads 0. The cone did not move and its shape did not change. A did not change. Only what the inside holds changed, and with it the field. That is the whole shape of the results below: **the surviving shape (the cone) is the same in every case; what moves is the contents, the field, and the states at fixed places.**

## What is Will's, what is a consequence, what the Lean checks

- **Will's (quoted in the module header, ledger rows named):** the cone "the same for every A"; line 15, "If the axiom under operative observation changes, so too does the interior space, definitionally"; "the shape of the cone is fixed as we know. but the field it generates (as in physics) is very much determined by its innards"; "we should leave the door open to there being at least some sort of feedback mechanism between interior and exterior dynamics"; the inclusion bar; the angle test from A out (W-091); activation given from outside (W-055). None of these is a ruling about interior dynamics; there is none.
- **Research consequences (agent's):** every theorem below, each of an agent-written encoding.
- **Carriers:** nothing written. No carrier encodes interior dynamics, so nothing here is stale against a carrier, and no carrier is stale against this.
- **Lean:** every statement listed as proved is proved, builds, and has only the standard axioms (summary at the end).

Every definition's docstring says: ADDED candidate encoding, adopts nothing; the hypothesis it encodes (or "none: a tool only"); what would test it. Nothing uses `Interior.pair`, `fromA`, `pairKernel`, `pairGen`, `resultant` or a dual interior (checked by search of the file; the instances use `TwoPartState.falloffGen`, `JNear`, `p0`, `oneLattice`, `backSys`, none of which rests on the pairing). Nothing is named "distance": Lean's `dist` appears only as the metric Mathlib's fixed-point theorem needs on the space of weights and states. Nothing touches activation; stored quantities are "dormant pressure" (in the innards) or "dormant excitement" (at outer places), and the Lean does not decide which. Nothing updates A.

## Results, by DELIBERATION §4 item

**Item 1. Line 15 cannot be about the cone's region alone.** (§1)
- `Line15 interior`: different axioms always have different interior spaces (the one-direction reading of line 15). `line15_iff_injective`: that is injectivity.
- `region_reading_fails`, `region_reading_fails'`: if the interior space of each axiom is read off the cone's region alone (the existing `cone` takes no axiom), line 15 fails as soon as there are two axioms.
- `content_reading_iff`: read as region plus contents, line 15 holds exactly when different axioms have different contents.
- `one_direction_allows_motion`: a witness that line 15 in one direction lets the contents move while A is fixed (region always the cone; contents `2n` for one axiom, `2n + 1` for the other; never equal across axioms, changing over time under each).
- *Shown:* "interior space" in line 15 must carry more than the region. *Not shown:* what it carries (contents, ownership, or both), or that line 15 should be read in one direction rather than as "if and only if". The region fact is near-trivial once stated; its use is that it is now checked, not argued. Hypothesis and test: line 15 says at least "A changes, so the interior space changes"; exhibit two axioms with the same interior space under a reading to refute that reading.

**Item 2. Door shut gives a constant field, for every generator.** (§2)
- `coupledStep`, `coupledRun_eq_iterate`: `ConeField.coupledRun` is the iterate of one joint step.
- `DoorShut K`: the update leaves the innards as they are. Hypothesis: while A is fixed nothing inside changes. Test: any change of the field over a stretch with A fixed and no outside event refutes it.
- `doorShut_innards_const`, `doorShut_field_const`: the innards, and so the field, are the same at every moment, whatever the generator. `doorShut_state`: the state follows the response law under the one constant field.

**Item 10 (brief's 6). A is untouched; the cone is untouched.** (§7)
- `stepWithA`, `A_untouched`: give A a slot in the state and let every part of the coupled system depend on A; every iterate keeps A as it was, and the rest is the coupled run under that A. Near-definitional: `Coupled` has no slot through which an update could reach A.
- `cone_untouched`: along every coupled history, every fact of the innards sits in the one fixed `cone` at every moment, whatever the update.

**Item 8 / brief's 7. Back-action without the angle test.** (§3)
- Referenced, not re-proved: `TwoPartState.oneWay_lookalike_same_history` (under any update that ignores the state, innards that look alike on the lattice give identical outside histories) and `TwoPartState.backAction_parts_lookalikes` (under one labelled back-action update they part at moment 2).
- New: `doorOpen_field_moves`: under `TwoPartState.backSys`, from `JNear` and state 0, the field at the place is 4/5 at moment 0 and 0 at moment 1, so `backSys` is not door-shut. This is the picture above. Witness only; the update is not put forward. Hypothesis (back-action, as in `TwoPartState`): the inside responds to the state of expression. Test: a change of the field at a place that follows a change of the outside state, with no other input.

**Item 3. Weak loop: one settled state, and every history returns to it.** (§4)
- `Settled`, `WeakLoop F K k` (the joint step is a contraction with factor `k < 1`, Mathlib's `ContractingWith`; innards and states in complete metric spaces, finitely many places), `settledState` (Banach's fixed point).
- `weakLoop_settled`: the settled state is settled. `weakLoop_unique_settled`: it is the only one (no lock-in, no choice by history). `weakLoop_converges`: every coupled run converges to it. `weakLoop_perturb_return`: two runs from any two starts (a settled state and a disturbed copy) are at most `k^n` times their starting separation apart at moment `n`.
- Concrete instance, scalar weights: `scalarLoop a b` (one weight on the fixed point a quarter from the axis at half height, the fall-off field, the reading place, update "weight = a × state + b"). `scalarLoop_step` (one step is `(w, e) ↦ (a e + b, (4/5) w)`), `scalarLoop_weak` (a weak loop with factor 4/5 whenever `|a| ≤ 4/5`), `scalarLoop_settled` (the settled state is weight `5b / (5 − 4a)`, state `4b / (5 − 4a)`), `scalarLoop_example_settled` (`a = 1/2, b = 1`: weight 5/3, state 4/3).
- Hypothesis: disturbances of the outside, carried into the inside and back out, die out. Test: perturb the outside briefly and see the system return to the same settled state; two settled states, or a removed disturbance that leaves a lasting change, refute it.
- *Limit:* the metric is the largest-component one, so the hypothesis asks each one-step gain (weight to state, state to weight) to be below 1. The round-trip gain here is `|a| × 4/5`, and a round trip below 1 with one leg above 1 is not covered. A weighted metric would cover it; not done.

**Item 9 (extra). Lock-in, the contrast.** (§8)
- `lockStep p x = max(−1, min(1, 2x + p))`, a one-number toy map with gain 2 and a floor and ceiling. `lock_in`: for every push in `[−1, 1]` both −1 and 1 are settled (so uniqueness of the weak loop fails); low stays settled until the push exceeds 1, high until it falls below −1, so the forward and backward switching pushes differ (hysteresis). Toy map, labelled, not a coupled system of the `ConeField` form.

**Items 4 and 5. Dormancy: none without carried state; three shapes with it.** (§5)
- Added outside input: `quietThen q τ` (quiet for `q` moments, then a trigger `τ`); `responseAfter` (the reading one moment after the trigger). `ConeField.Coupled` has no input of its own, so the trigger is an addition, stated as such. The step law acts on any joint state `X`, which may be innards and places together.
- `Memoryless step`: the next joint state depends on the present input alone (nothing carried, in innards or at places). `memoryless_no_dormancy`: then the response is the same whatever the length of the quiet and whatever the start. `dormancy_needs_memory`: if the response depends on the length of the quiet, the law carries state. Test of memorylessness: any such dependence refutes it.
- A hidden part and a shown part (`hiddenStep`, `hidden_quiet`, `hidden_response`: the response after `q` quiet moments is the trigger times the gain of the hidden part after `q` quiet moves). Three labelled witnesses, toy numbers, not data:
  - Stored charge (D1), `chargeStep`, `stored_charge`: response `τ (1 + q/50)`, strictly increasing in the quiet, without bound.
  - Recovery after exhaustion (D4), `recoveryStep`, `recovery`: response `τ (1 − (1/2)^q)`, strictly increasing, always below the fresh response `τ`, tending to it.
  - Fading memory of an earlier episode (D3), `memoryStep`, `fading_memory`: with an earlier trace `m > 0`, response `τ (1 + m (1/2)^q)`, strictly decreasing in the quiet; with no earlier episode, `τ` for every quiet length.
  - `witnesses_carry_state`: none of the three is memoryless.
- The three shapes predict opposite things about one observation (response to a like trigger against the length of the quiet), which is the test DELIBERATION §3 names. Where the hidden part lives (inside, as dormant pressure, or at outer places, as dormant excitement) is not encoded.

**Item 6. Pure accretion is a ratchet; with decay it need not be.** (§6)
- `Accretes upd`: the update keeps the innards' places and never lowers a weight (new facts are places already present with weight 0 that gain weight; the type of places is fixed). Hypothesis: what the outside expresses is written into the inside and stays. Test: any fall of a weight or of the total refutes it.
- `accretion_total_monotone`: the total weight never decreases along any coupled history. `accretion_field_monotone`: for any kernel generator with a non-negative kernel, the field never decreases at any point. `accretion_falloff_monotone`: so for the fall-off field.
- `decaySys`, `decay_not_ratchet`: with "halve and add 1/10", from weight 1 the total falls to 3/5 in one moment; that update is not accretion.

## Skipped, and why

- **Item 7, minimal revision is local.** Needs a notion of a conflict between what the inside holds and what reaches it. No existing object carries one, and inventing it here would be a new theory term with no reading of Will's behind it to test.
- **Item 11, the surface coupling factors.** As a Lean statement, "the coupled update factors through the surface states" is the hypothesis itself; the conclusion would restate it. The informative version (conditional independence given surface states) needs a probability structure the encoding does not have.
- **Item 8, general part.** Already proved in `TwoPartState` (referenced above); not duplicated.
- **Reproduction step.** The system's standing practice adds a step to `theory/proofs/reproduce.sh` for a new module; the brief said "Write nothing else", so it was not added. The command is below.

## What this does not establish

None of it says how the inside of the cone actually changes, or whether it does while A is fixed (that is the first question DELIBERATION §5 puts to Will). The weak loop, lock-in, accretion, decay and the three dormancy shapes are each one candidate encoding with a labelled witness; none is put forward. The numbers (4/5, 1/50, 1/2, 1/10) are constructed. No data was used.

## How to check it

From `theory/proofs/lean` (no download; `lake exe cache get` not run):

```
lake build Obelisk.InteriorDynamics
lake env lean check/InteriorDynamicsAxioms.lean
grep -n "sorry\|admit\|native_decide\|^axiom" Obelisk/InteriorDynamics.lean   # no output
```

## Build summary

- Toolchain: Lean 4.34.0 (`leanprover/lean4:v4.34.0`, commit `293d5d0c`), pinned Mathlib (`v4.34.0`), arm64 macOS.
- Repository commit `ce12dcf22607995785521c5a3f7d67e3da3df00d` with a dirty working tree (the modules imported here, `ConeField`, `TwoPartState` and their imports, are untracked files in it).
- `lake build Obelisk.InteriorDynamics`: success, 8962 jobs, the new module built in 14 s. 43 warnings, all from replayed existing modules (deprecations, linters); **0 warnings in `InteriorDynamics.lean`**. Build log sha256 `7c6351e024cec0fbd129498224acb8d2f37cdac53c802ff8b1ed7a68fdaac238` (kept in the session scratchpad, not in the repository).
- File hashes (sha256): `Obelisk/InteriorDynamics.lean` `dbdf633ba0de4ab81ba17bb8032552b1e0b750d330f025973def52874d3a6e13` (621 lines); `check/InteriorDynamicsAxioms.lean` `3a8874758e29ac87b376ba92c7d6a7e76e859faca32679bae5827869d23b5aa0`.
- Declarations: 58 written in the source (19 `def`, 39 `theorem`/`lemma`); 85 in the environment from an environment scan (with generated auxiliaries and equation lemmas, among them four equation lemmas of `ConeField.coupledRun` and `ConeField.readResp` generated on first use here).
- Axiom report: 82 declarations printed (all but three private match auxiliaries of `ConeField.responseRun`, which cannot be named): 73 `[propext, Classical.choice, Quot.sound]`, 5 `[propext]`, 2 `[propext, Quot.sound]`, 1 `[Classical.choice]`, 1 none. No `sorryAx`, no new `axiom`, no `sorry`, `admit` or `native_decide`. Axiom log sha256 `66995f83d7816fbd57d886a412becf8e600f81c07c37354dd4fda6b240882d2b`.

STATUS: done, not run: reproduce.sh step (brief said write nothing else), DELIBERATION §4 items 7 and 11 (skipped, reasons above)


## Corrections after review (head, session 62d1a55c; agent wording; no proof changed)

`review.md`: pass with changes, nine wording findings, none blocking. Applied here:
1. Line 15 is a dilemma, not a derivation. `region_reading_fails` is true by definition (a function that ignores A is not injective). The other horn was not disclosed: line 15's next sentence ties the edges of the local domain to the axiom, so reading "interior space" as the region puts line 15 in tension with the cone being "the same for every A", rather than simply failing. Under W-088 the region of the model may be the cylinder, not `cone`. Added to register R-16.
2. `content_reading_iff` restates the reading; `one_direction_allows_motion` is an existence witness only, tied to no dynamics.
3. `memoryless_no_dormancy` is true by definition.
4. The three dormancy witnesses are scalar toys, not tied to `Innards` or `Coupled`; they check the arithmetic of constructed laws. Charge and recovery both rise with the quiet; recovery is capped, charge is not. Two of the deliberation's mechanisms have no witness.
5. `Accretes` encodes only "never lowers" (`upd = id` satisfies it); no non-trivial accreting example is given.
6. `A_untouched` and `cone_untouched` hold by construction; an A placed inside the innards type would also pass untouched.
7. `WeakLoop` is a sufficient condition for one metric (the larger of the two components); the only instance is the scalar loop.
8. `decay_not_ratchet` is a sharpness witness: it shows that the hypothesis of `accretion_total_monotone` cannot be dropped; it is not a finding about the inside. (Added 2026-11-13 by alpha-trion for the Claude Code session `b7231f99`, tracker #211, from the recheck in `review.md`, finding S7; agent wording; the docstring of `decay_not_ratchet` carries the same sentence, and the docstrings now also carry findings S1, S4, S6, S8 and S9 in the recheck's wording. No proof changed.)
Missing from the axiom check file: `region_reading_fails'` (noted; checked separately by the head below).

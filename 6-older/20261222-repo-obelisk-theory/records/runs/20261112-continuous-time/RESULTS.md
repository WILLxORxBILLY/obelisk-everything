# Results: runs of the whole system in continuous time (tracker #176)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Owner: alpha-trion. Reviewer: starscream (not yet reviewed). Brief: `brief.md` in this folder. Nothing here is adopted, no law is chosen, and no approval carrier was touched. The relaxation law of the places is C-049's addition and an encoding choice, not a law of the theory; the store law is C-045's, unapproved. Nothing here is read as, or measures, activation. No definition is motivated by Canonicle or any other application.

## The picture first

Take two copies of the same cone, one started at or below the other at every place and every store. Before (C-056), the lower copy was proved to stay below only when time moves in small enough steps. After: in continuous time it stays below with no step size at all, as long as no answer and no share can rise faster than a fixed slope on the box. Without that slope bound the statement is false, and the failure is easy to picture. Give one place an answer that rises like a square root from zero, `min(√b, 1)`, and let its patch send back everything. From silence the place can either stay silent for ever or light up along `(1 − e^{−t/2})²`. Both are honest solutions from the same start, and the lit one overtakes the silent one. So the surviving shape changes in a specific way: with the slope bound, the band between the copy from silence and the copy from the top holds every copy at every time, and each copy is pinned between the resting states around it; without it, a single start can split into futures that go to different resting states, and the band says nothing.

The box itself (sendings between zero and their bound, stores between zero and their top) is kept with no slope bound: each coordinate is fenced on its own, because the answer is between `0` and `G` and the share between `0` and `1` everywhere.

For C-049's memory family: a start strictly above the middle state in both sending and store goes to the upper state; one strictly below in both goes to silence. This now holds in continuous time. For C-049's own example (κ = 1, λ = 3/4, γ = 3) the two quarters around the divide `(ρ, e) = (2/5, 1/2)` are decided for every rate `τ > 0`: above in both goes to the lit state `(2/3, 3/2)`, below in both goes to silence. That is wider than C-049's lenses. The two mixed quarters stay undecided.

## Where it lives

- Module: `theory/proofs/lean/Obelisk/WholeSystemFlow.lean`. It sits outside the core build, has the header "ADDED candidate encoding, adopts nothing" and brings in only `Mathlib` and `Obelisk.WholeSystemRuns`. That module in turn brings in `WholeSystem` and `CoupledMemory`. It changes none of them.
- Axiom report: `theory/proofs/lean/check/WholeSystemFlowAxioms.lean`.
- Size: 66 theorems and 10 definitions or structures in the source, 1232 lines. An environment scan finds 127 declarations, counting structure auxiliaries, equation lemmas and five private match auxiliaries.

## The encoding (definitions, none a claim)

- `field W c z`: the rates of the whole at a state `z`. Each place has the rate `placeRateW c` (C-049's relaxation at rate `c x`) and each store has the rate `storeRateW` (C-045's law). C-056's step is `z + h · field` (`step_eq_add_field`).
- `IsFlow W c z`: at every `t ≥ 0`, every coordinate of `z` has a derivative equal to its rate. This is the form of `CoupledMemory.IsRun`: a two-sided derivative at every `t ≥ 0`, so at `t = 0` too. **Existence of solutions is not proved.** Every theorem is about the solutions it is given.
- `FlowLip W G c Lg Lr`: the assumptions of the comparison theorem, listed under statement 2.
- `lipM`: a tool. It is the matrix that bounds how fast each rate rises with each coordinate.
- Section 8 has the counterexample's patch and system (`sqPatch`, `sqSystem`) and its two solutions (`silentFlow`, `litFlow`). Section 9 has `ofRun`, which packs a C-049 run as a state of the whole.

## Statement by statement

### 1. The box is kept: **true, with fewer hypotheses than the brief expected**

`flow_inBox`. Every hypothesis: C-052's standing hypotheses `Hyp G` (non-negative tables, hardening patches, answers non-decreasing and between `0` and `G`) and rates `c x ≥ 0`. A solution that starts in the box stays in it at every later time. No slope bound and no uniqueness are used. The proof fences each coordinate on its own with a one-sided Grönwall barrier (`nonneg_of_deriv_ge`):

- A sending never falls faster than `c x` times itself, because the answer is at least `0`.
- Its distance below `G x` never falls faster than `c x` times itself, because the answer is at most `G x`.
- A store never falls faster than `λ` times itself, because the share is at most `1` and arrivals are non-negative.
- Its distance below the top `k A / λ` never falls faster than `λ` times itself, because arrivals are at most `A`.

### 2. Order is kept: **true with a slope bound; false without one (counterexample)**

`flow_compare`. Every hypothesis:

- (a) `Hyp G`.
- (b) rates `c x ≥ 0`.
- (c) for each place `x`, a slope `Lg x ≥ 0` such that the answer `g x` rises by at most `Lg x` times the rise of its argument. This is required only on the range the box allows: from the drive `f x` up to the drive plus what returns at the top of the box.
- (d) for each patch `s`, a slope `Lr s ≥ 0` such that the share rises by at most `Lr s` times the rise of the store, for stores between `0` and the top. This is the same bound as C-056's `StepBound.lip`.
- (e) two solutions `u` and `v` that both start in the box, with `v 0 ≤ u 0` at every place and store.

Conclusion: `v t ≤ u t` at every `t ≥ 0`. No step size appears. Positive rates are not needed: `c ≥ 0` is enough.

The route was a comparison theorem for cooperative fields, `compare_fields`, proved from scratch as mathematics only. Measure how far the lower copy has crossed the upper one by `φ(t) = Σ_i min(u_i − v_i, 0)²`, which has a derivative. At a coordinate `i` where the copies have crossed, compare through the state `m = min(u, v)`. Cooperativity (C-052's `kamke_place` and `kamke_store`) gives that `u`'s rate at `i` is at least `m`'s rate. The slope bound gives that `m`'s rate falls short of `v`'s by at most the matrix times the crossing. Together these give `φ' ≤ K φ`, and since `φ(0) = 0`, Grönwall (Mathlib's `le_gronwallBound_of_liminf_deriv_right_le`) gives `φ = 0`. The abstract theorem also covers one-sided solutions: a super-solution above a sub-solution. That is what makes the floor and ceiling statements and the quarters work (`le_flow_of_up`, `flow_le_of_down`).

One finding: the store coordinate needs no slope bound at all, since its own rate falls with the store and rises with arrivals by at most `k` times their rise. The slope bounds enter only through what returns to the places (`field_lip`).

**Without (c) the statement is false.** This is `comparison_needs_slope_bound`, the brief's item 9. The system has one place and one patch, `K = R = 1`, a patch with `k = λ = 1` and share `r ≡ 1`, and the answer `g(b) = min(√b, 1)`. There is no drive, the bound is `G = 1` and the rate is `c = 1`. Every standing hypothesis of C-052 holds, and the answer is continuous. From silence there are two solutions: the silent one, and the lit one with sending `(1 − e^{−t/2})²` and an empty store. They agree at time `0`, and at time `1` the lit one is strictly above the silent one. The same example shows that without (c) a solution from silence need not go to the quietest resting state, since the lit one goes to the sending `1`. Only the slope bound fails, at `b = 0`; this last point is stated in words and not proved in Lean.

### 3. A resting state is a floor and a ceiling: **true**

`rest_le_flow` and `flow_le_rest`. Every hypothesis: (a) to (d) above, and rates `c x ≠ 0`. The rate condition ensures, through C-052's `rest_iff`, that resting states lie in the box (`rest_inBox`). A solution that starts in the box at or above (or at or below) a resting state stays there. The resting state is used as a constant solution. More generally, any state of the box that the field pushes up is a floor, and any state it pushes down is a ceiling (`le_flow_of_up`, `flow_le_of_down`).

### 4. From silence up, from the top down: **true (solutions given, not constructed)**

`flow_from_bottom` and `flow_from_top`. Every hypothesis: (a) to (d), rates `c x > 0`, each answer `g x` continuous, and a solution given that starts at silence (or at the top of the box). The solution from silence never decreases in time and converges to `restState (least G)`, the quietest resting state of C-052 with its stores at rest. The solution from the top never increases and converges to `restState (greatest G)`, the loudest.

The proof follows the route the brief suggested. Compare the solution with its own time-shift (`flow_monotone_of_up`, `flow_antitone_of_down`). Each coordinate is then monotone and bounded, so it converges (`flow_tendsto_of_monotoneOn`). The limit is at rest because the rate at the limit is the limit of the derivatives, and a convergent function whose derivative converges has derivative tending to `0` (`flow_limit_field_zero`, using `CoupledMemory.deriv_limit_zero`). This needs only continuity of the answers, not uniform continuity of the derivative. Being at or below every resting state above the start (statement 3), the limit is the least.

The general form, `flow_up_limit` and `flow_down_limit`, covers any start that the field pushes up (or down). The solution moves monotonically and converges to the least resting state at or above the start (or the greatest at or below it).

### 5. Every solution is held between those two: **true (solutions given)**

Every hypothesis: (a) to (d), and given solutions from silence and from the top. The theorems:

- `flow_between`: at every time, any solution started in the box lies between the solution from silence and the solution from the top.
- `flow_limit_between`, which further assumes `c > 0` and continuous answers: along any sequence of times going to infinity along which a solution converges, the limit lies between the quietest and the loudest resting state.
- `flow_tendsto_of_unique`: if the quietest and the loudest coincide, every solution in the box converges to that resting state.

### 6. The memory family: **true for the two quarters, with an existence hypothesis**

`fam_flow_upper_quarter` and `fam_flow_lower_quarter`. Every hypothesis:

- one place and one patch of C-049's family (`famSystem`) with `κ > 0`, `λ > 0`, `γ ≥ 1` and the gain above the fold, `4λ/κ < (γ − 1)²`;
- rate `c > 0`;
- the given solution starts in the box;
- `hex`: solutions exist from every start in the box. It is used for exactly two starts. For the upper quarter these are the top of the box and one state with its store at rest, lying between the middle state and the start. For the lower quarter they are silence and one such state between the start and the middle state.

Conclusion: a solution starting strictly above the middle state in both sending and store converges to the upper state, and one strictly below in both converges to silence. The family satisfies `FlowLip` with answer slope `γ` and share slope `1` (`fam_flowLip`, via `answer_lip` and `clamp01_lip'`). Its resting states in continuous time are silence, the middle state and the upper state (`fam_flow_rest`).

**Still undecided:** the two mixed quarters, where one coordinate is above the middle state and the other below. As in C-056, the line dividing the two fates runs there, and its shape is not proved. Also not proved: the continuous-time analogue of C-056's 7(f), that no run reaches the middle state from a start the field moves up or down other than the middle state itself.

### 7. The join with C-049: **the same law, the same constants; combined statement proved (with existence)**

C-049's example is C-056's `c049W`, the family with `κ = 1`, `λ = 3/4`, `γ = 3`. The law is the same with one difference of form. In the family the share is the store clamped to `[0, 1]`; in C-049 the share is the store itself. The two agree while the store stays in `[0, 1]` (`c049_field`). Every C-049 run started with share in `[0, 1]` and sending at least `0` keeps them so for `τ ≥ 0` (`run_mem`). Such a run is a flow of `c049W` with rate `τ` (`ofRun_isFlow`). The family's middle state is C-049's divide `(2/5, 1/2)` and its upper state is C-049's lit state `(2/3, 3/2)` (`c049_values`, `c049_mid_store`, `c049_zUp`).

The combined statements are `c049_upper_quarter` and `c049_lower_quarter`. Every hypothesis: rate `τ > 0`, existence of solutions of the whole from every start in the box (used for two starts), and a C-049 run `IsRun τ ρ e`. For the upper quarter the run starts with `2/5 < ρ(0) ≤ 1` and `1/2 < e(0) ≤ 3`, and then tends to the lit state `(2/3, 3/2)`. For the lower quarter it starts with `0 ≤ ρ(0) < 2/5` and `0 ≤ e(0) < 1/2`, and then tends to silence.

Recorded together with C-049, the approach to each attracting state is eventually exponential. Once the run has converged it enters the explicit neighbourhoods of `CoupledMemory.silent_attracting` and `lit_attracting`, where those theorems give the exponential bound. That last chaining is stated here in words and not written as one Lean theorem.

Compared with C-049's own results: C-049 covered the lenses and small neighbourhoods. These cover the whole quarters, beyond the lenses, at the cost of the existence hypothesis.

### 8. The discrete result as a consequence or not: **independent (no new proof)**

C-056 item 2 does not follow from statement 2 here, and statement 2 does not follow from it.

- The continuous theorem is about solutions of the rates and says nothing about the forward-Euler map at any finite step. C-056's own exact cases show that order fails above its bound (`c049_order_fails_store`, `c049_order_fails_place`) for a system where continuous order holds at every rate.
- The two hypothesis sets also differ in a telling way. C-056 item 2 needs no slope bound on the answers, because a step is a single map and its runs are unique. The continuous theorem cannot do without one (section 8).
- Getting the continuous statement from the discrete one would need an existence and convergence theorem for the Euler scheme, which neither module has.

What the two share is the cooperativity lemmas of C-052 and the resting-state machinery of C-056. This module reuses these (`kamke_place`, `kamke_store`, `step_fixed_iff`, `fixed_inBox`, `restState` facts, the family's gap identities).

### 9. Anything false in the brief: **see corrections below**

The one false statement is statement 2 without a slope bound on the answers. The brief anticipated this and asked for the assumption to be stated. The counterexample is in Lean.

## Corrections and refinements to the brief

- Statement 1 needed no Lipschitz assumption and no uniqueness. The brief allowed for it to be stated as an assumption instead; it is proved.
- Statement 2 needs the slope bound on the answers (`Lg`) and on the shares (`Lr`), but only on the box's ranges, and only rates `c ≥ 0`, not `c > 0`. The store coordinate needs no slope bound of its own.
- Statement 4 needed only continuity of the answers. This works through the derivative converging to the rate at the limit, not through uniform continuity of the derivative.
- Statements 4 to 7 assume the solutions they use, because existence is not proved. Statements 4 and 5 take the solutions from silence and the top as given. Statements 6 and 7 assume solutions from every start in the box, used for two starts. The brief allowed this.
- C-056's limit line "Discrete time only. The continuous-time comparison theorem was not attempted." is now stale relative to this module. That is carrier text and was not edited. Candidate replacement for the lead to consider: "The continuous-time analogue, under a slope bound on answers and shares, is in `WholeSystemFlow.lean` (tracker #176); it is false without the slope bound."

## What this does not establish

- **No existence of solutions.** Global existence for the whole on `[0, ∞)` was not attempted. It would need local existence from Picard–Lindelöf on a Lipschitz extension of the field off the box, plus gluing. So statements 4 to 7 are conditional on the solutions they name.
- **No uniqueness theorem stated as such.** It follows from statement 2 applied both ways (two solutions from one start in the box agree), but it is not written as a separate theorem.
- **Not covered:** the mixed quarters of the memory family, which resting state holds what is near it for many places and patches, patches that soften, and answers or shares without a slope bound.
- The two-sided derivative at `t = 0` in `IsFlow` follows `CoupledMemory.IsRun`. It asks slightly more than a right derivative there.
- Nothing about whether the cone moves by this law. The relaxation law is an encoding choice.

## Build receipt

- Toolchain: Lean 4.34.0 (`arm64-apple-darwin24.6.0`, commit `293d5d0c`), Mathlib at `5ed2965256430c3649e86755f9576b54eca72435` (lake-manifest), from `~/.elan/bin`. No cache was downloaded and `OBELISK_FETCH_CACHE` was not set.
- Repository: branch `claude/session-e13cf057-20261111`, HEAD `280bcd1f06833c6fde41f5d8f08190c84d6221d5` at build time. The brief was written at `ed22ed68`. The module and the axiom report are uncommitted new files.
- Build command: `cd theory/proofs/lean && lake build Obelisk.WholeSystemFlow` → "Build completed successfully (8934 jobs)". The module had 0 warnings and 0 errors. The only warnings in the log are replayed ones from the existing module `Obelisk.BalancedOrDriven`, which is not mine. Log: `build.log`, sha256 `797f9dc4ac8b747bb4c13014006d4258381f9d6e1c702c5df13d7e6885b220c4`.
- Axiom command: `cd theory/proofs/lean && lake env lean check/WholeSystemFlowAxioms.lean` exited 0 with 122 reports:
  - 101 use `[propext, Classical.choice, Quot.sound]`;
  - 19 use `[propext]`;
  - 1 uses `[propext, Quot.sound]`;
  - 1 uses none;
  - no `sorryAx` and no other axiom.

  The five private match auxiliaries of `lipM` cannot be named. `lipM` and its equation lemmas, which use them, are listed, following `check/TwoPartStateAxioms.lean`. Log: `axioms.log`, sha256 `33730a788fe50eb872e89cff6565ca8163102f7f9a46e73e5c6dd8fa4b88892b`.
- No `sorry`, `admit` or `axiom` declaration in the module. No comment or docstring line begins with the word `import`.
- File hashes (sha256): module `643adc6c010e853e1a12ad1baa628cc6543474cad0ecfc874e6a49ac4b6641a2`, axiom report `236087f391b04f72f7646ab89f3fb8983fead38d3329a55ced59624a345aedc5`.
- `theory/proofs/reproduce.sh` was **not** edited, because the brief says to edit no existing file. The step to add, in the form of the existing ones:

```
echo "project-build: compiling out-of-root module WholeSystemFlow (tracker #176)"
lake build Obelisk.WholeSystemFlow
echo "axiom-report: check/WholeSystemFlowAxioms.lean"
lake env lean check/WholeSystemFlowAxioms.lean
```

## How to check it

Run the two commands above from `theory/proofs/lean`. Then confirm that the axiom log names only the three standard axioms, and grep the module for `sorry`.

STATUS: done, not run: reproduce.sh step (not added, the brief forbids editing existing files); global existence of solutions (assumed where used); independent review

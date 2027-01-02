# Results: joining the wave that carries a field to the first-order law (tracker #168)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Brief: `brief.md` in this folder. Reviewer named in the brief: starscream; not yet reviewed. Nothing here is adopted, no law is chosen, nothing is read as activation or measures it, and no meaning is proposed for any held item. The two laws related here (the two-heading walk of C-048 and the first-order flow of C-046 and C-050) are both candidates.

## The picture first

Take three places in a row, 0, 1, 2, with the ends reflecting.

*Before: the walk with memory.* Put one unit at place 0, heading right, and let nothing ever turn. It travels 0, 1, 2, bounces at 2, comes back 2, 1, 0, bounces again, and is exactly where it started after six steps. It never spreads. That is C-048 item 7: the headings remember which way the amount was going.

*After: no memory.* Now let every place turn whatever arrives so that, at each place, an amount leaves rightward with chance aL(x) and leftward with chance aR(x) whichever way it came. That is the condition aR(x) + aL(x) = 1. With all chances 1/2 the same unit goes (1, 0, 0), then (1/2, 1/2, 0), then (1/2, 1/4, 1/4), then (3/8, 3/8, 1/4), and so on toward (1/3, 1/3, 1/3). The headings are still there, but they no longer carry anything the totals do not: the totals obey a law of their own, one step at a time. That law is a first-order flow of exactly C-046's kind.

*What survives and what changes.* The settled shape does not change. For given turning odds, the settled total of the walk (C-048 item 2) and the settled state of the first-order law are the same profile, place by place (`settled_occ_eq_profile`). What changes is how the amount gets there: a wave that can travel and reflect for ever, against a spreading that forgets direction. So removing memory alters the dynamics, not the surviving shape.

*One correction to the picture in the brief.* The brief expected the no-memory law to alternate between even and odd places for ever, because every place sends out everything. That is true at inner places only. At a reflecting end, the share that would leave the line stays put: place 0 keeps aR(0) of what it holds, place N keeps aL(N). In the example above, place 0 keeps half at the first step, so the run does not alternate; on two places with chances 1/2 it is even after one step and stays even (`two_places_settle`). The run alternates for ever exactly when the ends keep nothing (aR(0) = 0 and aL(N) = 0) (`parity_alternates`, `parity_not_tendsto`).

*The whole family in one sentence.* Every step of the walk is a mixture of two steps, exactly and for every state: where the memory share 1 − aR − aL is the same number k at every place, one step is (1 − k) times a no-memory step with the same bias aL/aR, plus k times the pure wave (`memory_mix`, `occ_memory_mix`). With equal chances a this reads 2a times the averaging step plus (1 − 2a) times the pure wave (`uniform_mix`). The first-order law is the k = 0 end, the a = 1/2 member; the pure wave is the k = 1 end.

## What was checked on small exact cases first

`WaveToFlow-explore.py` (rational arithmetic, run with `python3 -I WaveToFlow-explore.py`) checked, before any Lean was written: the first-order law at the no-memory point on 1 to 6 places with random chances and random signed states (all equal); the converse on 4 places with memory at one place (two states with equal totals split: (0, 1/2, 0, 1/2) against (0, 2/3, 0, 1/3)) and its failure on one place; the profile's balance and its equality with C-048's settled total on 6 places; the field profile (balanced against exp(βΦ(x)) + exp(βΦ(x+1)), not against exp(βΦ), except for a straight field); the two-place example and 30 steps of parity alternation when the ends keep nothing; the lazy limit against the profile's share on 5 places (agree to 9 decimals); the non-lazy limit with chances in (0, 1) (also agrees: not proved in Lean, see below); and the mixture identity. Every check passed, and the one check that went against the brief (alternation) is statement 5's correction.

## The statements, one by one

Lean: `theory/proofs/lean/Obelisk/WaveToFlow.lean` (843 lines; outside the core build; header "ADDED candidate encoding, adopts nothing"). It imports `Obelisk.FieldWave` and `Obelisk.BalancedOrDriven` (hence `DriftDiffusionConvergence` and `DriftDiffusion`), uses their definitions unchanged (`step`, `walk`, `turnR`, `turnL`, `occ`, `total`, `Settled`, `odds`, `keep`, `FieldTurning`, `flowStep`, `flowRun`, `netFlow`, `Balanced`, `Settled`, `Connected`, `Linked`, `driftRate`), and edits none of them. New definitions, each an ADDED candidate encoding or a tool: `NoMemory` (aR x + aL x = 1 at every place x ≤ N), `nmLaw` (the first-order law on totals), `ClosedLaw` (two states with equal totals have equal totals one step later), `nmR`/`nmRate` (rates aL x to the right neighbour, aR x to the left one, nothing else), `nmProfile` (∏_{k<x} odds(k) / aR(x)), `fieldTotal` (exp(βΦ x) + exp(βΦ(x+1))), `lineLinks`, `lazyStep`/`lazyWalk`.

### 1. The no-memory point is a first-order law. TRUE; converse TRUE on two or more places, FALSE on one place (corrected)

- `occ_step_nm`. Hypothesis: `NoMemory N aR aL`. For every state u and every place y ≤ N, the total after one step is `nmLaw N aR aL (occ u) y` = [y = 0 ? aR(0)·p(0) : aL(y−1)·p(y−1)] + [y = N ? aL(N)·p(N) : aR(y+1)·p(y+1)]. In words: what leaves x goes right with chance aL(x) and left with chance aR(x); at each end the share that would leave the line stays. No sign or range condition on the chances is needed. Helpers `turnR_nm`, `turnL_nm`.
- `closedLaw_of_noMemory`. Hypothesis: `NoMemory`. Then `ClosedLaw`.
- `noMemory_of_closedLaw`. Hypotheses: `1 ≤ N`, `ClosedLaw N aR aL`. Then `NoMemory N aR aL`. Proof: one unit at place x on one heading against the same unit on the other heading.
- `closedLaw_zero` (no hypothesis: on one place every walk has a closed law, the total is kept) and `closedLaw_zero_not_noMemory` (on one place with no turning, a closed law and aR + aL = 0 ≠ 1). So the converse as asked is false on one place; this is the correction.
- Compared with `FieldWave.no_closed_law`: that theorem is about a two-step law (totals at two moments not determining the third); this one is about a one-step law, and gives the exact condition for it.

### 2. It is a law of C-046's kind. TRUE at inner places; at the ends the encodings differ exactly as stated

- `flowStep_nm`. Hypothesis: `NoMemory`. For every function p and every place i of `Fin (N + 1)`, `DriftDiffusion.flowStep 1 (nmRate N aR aL) p i = nmLaw N aR aL p i`.
- `occ_step_eq_flowStep`, `occ_walk_eq_flowRun`. Hypothesis: `NoMemory`. The totals of every run of the walk are a run of `flowRun 1 (nmRate N aR aL)` from the starting totals.
- `nm_out_inner`. Hypotheses: `NoMemory`, 0 < i < N. Then `1 · ∑_j nmRate i j = 1`: every inner place sends out everything, the boundary step of C-050 item 6.
- `nm_out_zero`, `nm_out_last`. Hypothesis: 0 < N. Place 0 sends out aL(0), place N sends out aR(N). So at an end the step is strictly inside the boundary whenever that end keeps a share (aR(0) > 0, resp. aL(N) > 0). This is the one place where the encodings differ: the reflecting end of the walk is, in the flow law, a place that keeps a share. `flowStep_offdiag` (no hypothesis beyond finiteness) shows a rate from a place to itself changes nothing in `flowStep`, so writing the kept share as a self-rate (and then "every place sends out everything" literally) gives the same law.
- `nm_out_le` (hypotheses: `NoMemory`, chances ≥ 0 at places ≤ N) and `nmRate_nonneg` (chances ≥ 0): no place sends out more than it holds.

### 3. It is balanced, and its settled pattern is C-048's. TRUE

- `link_balanced`. Hypothesis: aL(x)·π(x) = aR(x+1)·π(x+1) for every x < N. Then `Balanced (nmRate N aR aL) π`.
- `odds_nm`. Hypothesis: aR x + aL x = 1. Then C-048's odds (1 − aR)/(1 − aL) equal aL/aR.
- `nmProfile_link`, `nm_balanced`. Hypotheses: `NoMemory`, aR(x) > 0 at places ≤ N. The law is balanced against `nmProfile`.
- `nmProfile_pos`. Hypotheses: `NoMemory`, aR > 0 and aL > 0 at places ≤ N (equivalently no chance is 0 or 1).
- `nm_connected`. Hypotheses: aR > 0 and aL > 0 at places ≤ N. Every place reaches every other.
- `settled_occ_eq_profile`. Hypotheses: `NoMemory`, aR > 0 at places ≤ N, u settled in C-048's sense (`FieldWave.Settled`). Then occ u x = u.1(0)·nmProfile(x) at every place. That is, C-048's settled total (from `settled_closed_form`, the sum of the two headings) is exactly the flow's balanced profile.
- `flow_settled_iff`. Hypotheses: `NoMemory`, aR > 0, aL > 0. The flow law's settled states are exactly the multiples of `nmProfile` (from `DriftDiffusion.settled_iff_smul`).

### 4. With a field. TRUE as follows; nothing new about the settled total, something new about the rates

- `field_nm_chances`. Hypotheses: `NoMemory`, `FieldTurning N aR aL β Φ` (C-048 item 4: odds(x) = exp(β(Φ(x+1) − Φ(x)))). Then aR(x) = 1/(1 + e(x)) and aL(x) = e(x)/(1 + e(x)) with e(x) = exp(β(Φ(x+1) − Φ(x))): the field fixes the chances completely, and none is 0 or 1 (`field_nm_pos`).
- `field_nm_link`, `field_nm_balanced`. Same hypotheses. The law is balanced against exp(βΦ(x)) + exp(βΦ(x+1)); across every link the current each way at that pattern is exp(βΦ(x+1)). `field_flow_settled_iff`: the settled states are its multiples. So the settled total at the no-memory point is the same as C-048 item 4 gives for any memory: the field's exp profile at the place plus at the next place to the right. The no-memory point adds nothing to the settled shape.
- `field_nm_balanced_exp_iff`. Same hypotheses. Balanced against C-046 item 4's exp(βΦ) if and only if β(Φ(x+2) − Φ(x+1)) = β(Φ(x+1) − Φ(x)) for every x < N (the last of these uses the boundary value Φ(N+1)): exactly where the field is straight, as C-048 item 5 says for the total.
- `straight_field_drift`. Hypotheses: `NoMemory`, `FieldTurning`, β(Φ(x+1) − Φ(x)) = s at every place x ≤ N. Then `nmRate N aR aL = driftRate (lineLinks N (1 / (exp(s/2) + exp(−s/2)))) β Φ`: at a straight field the no-memory law is C-046's reading (a) exactly, with symmetric neighbour links of strength 1/(2 cosh(s/2)). This is new. Away from a straight field it is a law of C-046's general balanced kind but not reading (a).

### 5. At the boundary it alternates. FALSE as stated (corrected); the lazy version converges, TRUE

- `end_keeps`. Hypotheses: 0 < N, `NoMemory`, the starting total zero at every place but 0. After one step place 0 holds aR(0)·(its starting total). With aR(0) > 0 the run is not confined to alternate parities. `two_places_settle` (no hypothesis): two places, chances 1/2, one unit at place 0 heading right; the totals are (1/2, 1/2) at step 1 and at every later step.
- `parity_alternates`. Hypotheses: `NoMemory`, aR(0) = 0, aL(N) = 0, the starting total zero on places of one parity. Then after t steps the total is zero on places of the parity shifted by t. With these hypotheses every place sends out everything, the ends included (`nm_out_zero`, `nm_out_last` give aL(0) = 1, aR(N) = 1).
- `parity_not_tendsto`. Same chance hypotheses, one unit at a place x0 ≤ N and nothing elsewhere. The totals do not converge at every place: the amount on places of x0's parity is 1 at even steps and 0 at odd steps. This is alternation for ever. Period two in the strict sense (the run returns) holds only on two places (the swap of C-050); on more places the run spreads within each parity class; that it settles into a two-step cycle is not proved.
- `occ_lazyWalk_eq_flowRun`. Hypothesis: `NoMemory`. The lazy walk (each amount stays, on its heading, with chance s; otherwise one walk step) has totals equal to `flowRun (1 − s) (nmRate N aR aL)` from the starting totals.
- `lazy_tendsto`. Hypotheses: `NoMemory`, aR > 0 and aL > 0 at places ≤ N, 0 < s < 1. The step is strictly inside the step condition ((1 − s)·∑ ≤ 1 − s < 1), so by `DriftDiffusion.flowRun_tendsto` every run converges, place by place, to total(start)/total(nmProfile) · nmProfile(i), which is C-048's settled total with the same total.

### 6. Away from the no-memory point, and the family. TRUE in the following exact sense

- `turn_split` (no hypothesis). At every place, turning sends aL(x)·total right and aR(x)·total left, and keeps keep(x) = 1 − aR(x) − aL(x) of each heading on its heading.
- `step_mix` (no hypothesis). One step is linear in the chances: the step at chances c·(aR₁, aL₁) + (1 − c)·(aR₂, aL₂) is c times the first step plus (1 − c) times the second, at every place, for every state.
- `memory_mix` (hypothesis: k ≠ 1). One step at (aR, aL) is (1 − k) times the step at (aR/(1 − k), aL/(1 − k)) plus k times the pure wave. `memory_mix_noMemory` (hypotheses: k ≠ 1, aR + aL = 1 − k at places ≤ N): the rescaled chances have no memory and the same bias aL/aR. `occ_memory_mix` (same hypotheses, y ≤ N): the totals after one step are (1 − k) times the first-order law of the rescaled chances plus k times the pure wave's totals, at every place including the ends.
- `uniform_mix` (no hypothesis). Equal chances a: one step is 2a times the step at a = 1/2 plus (1 − 2a) times the pure wave. Here 1 − 2a = keep is the memory share and 2a is the damping rate of C-043 item 4's telegraph law; at a = 1/2 the memory share is zero and the step is the first-order averaging law.
- `uniform_closed_iff`. Hypothesis: 1 ≤ N. The uniform walk's totals obey a law of their own if and only if a = 1/2.
- What this does and does not say. The mixture is per step: an iterated mixture is not the mixture of the iterates, so the walk at k ≠ 0 is not "first-order law with probability 1 − k" over whole runs. For k ≠ 0 there is no one-step law in the totals (`noMemory_of_closedLaw`), and C-048 item 8 (`FieldWave.second_order_closed`, cited, not reproved) gives a closed second-order law at inner places where the memory share is the same two places apart. At k = 0 that second-order law reduces to the first-order law applied one step later (a consequence, not stated as a separate theorem).
- An agent's note, not in Lean: at k ≠ 0 C-048's odds (1 − aR)/(1 − aL), which fix the settled headings, and the mixture's bias aL/aR are different quantities (with aL/aR = e, the odds are (e + k)/(1 + ke)); they coincide at k = 0 (`odds_nm`). So "the field" of C-048 item 4 and "the bias of the first-order component" are the same thing only at the no-memory point.

### 7. Anything false as stated in the brief

1. Statement 1, converse: false on one place (`closedLaw_zero_not_noMemory`); true on two or more.
2. Statement 5: "a run from one place alternates between even and odd places for ever" is false whenever an end keeps a share, which is always the case when no chance is 0 or 1 (`end_keeps`, `two_places_settle`). It holds exactly when aR(0) = 0 and aL(N) = 0 (`parity_alternates`, `parity_not_tendsto`).
3. Statement 2's identification is exact, but "every place sends out everything" is true at inner places only; at the ends it holds only if the kept share is written as a self-rate (`nm_out_zero`, `nm_out_last`, `flowStep_offdiag`).

No carrier is touched. Nothing in C-043, C-046, C-048 or C-050 is shown false by this work. One sentence in C-043 item 6 ("At a = 1/2 ... each step is a plain averaging over the two neighbours") is about the infinite line; on the reflecting line the ends keep half, which is consistent with it and worth saying if C-043 is ever read as being about the finite line.

## What this does not establish

- Which law, if either, is the theory's: nothing is chosen. Whether a field acts on turning, and whether the medium remembers heading, are open and Will's.
- Convergence of the non-lazy no-memory walk when an end keeps a share. It converges in the exact small cases (the chain is irreducible and, through the ends, aperiodic), but no Lean proof is given: `flowRun_tendsto` and `flowRun_tendsto_any` both need the strict step condition at every place, which fails at inner places. A route is noted for later: two steps of the walk are a flow law strictly inside the step condition at every place, connected through the ends.
- That the alternating run (ends keep nothing) settles into a two-step cycle; only non-convergence is proved.
- Any continuum limit; anything off the line; anything about energy; any reading of β or of the amounts as activation.

## Build receipt

- Host: macOS arm64 (Darwin 25.6.0). Toolchain: Lean 4.34.0 (commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`), elan in `~/.elan/bin`, pinned Mathlib built locally. Nothing was downloaded; `lake exe cache get` was not run; `OBELISK_FETCH_CACHE` was not set.
- Checkout: main checkout `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD `5b543b94` at the time of the final build. The two new Lean files and this folder's files are uncommitted (the brief says commit nothing).
- Commands, from `theory/proofs/lean`, after deleting only this module's own build outputs so that it compiled afresh:
  - `lake build Obelisk.WaveToFlow`: `Build completed successfully (8928 jobs)`, exit 0, 05:25:47Z to 05:26:36Z on 2026-11-12 (module 44 s). Log: `build.log`, SHA-256 `e5290b6a0350f1a34767c2c5828c17cba81edc2eacf05505aea1cbe7cd1e8dd3`.
  - Warnings: 11, all replayed from `Obelisk/BalancedOrDriven.lean` (existing linter warnings); none in `Obelisk/WaveToFlow.lean`.
  - `lake env lean check/WaveToFlowAxioms.lean`: exit 0. Log: `axioms.log`, SHA-256 `fa0ffe78628eb79e8b366f22cd9ab631c1251b6050efe5eaa51a2ae8e2ae8fb5`.
- Axiom report: 152 declarations (all 151 the module adds, from an environment scan, plus `lazyWalk.eq_def`). 75 depend on `propext`, `Classical.choice`, `Quot.sound`; 54 on `propext`, `Quot.sound`; 22 on `propext`; 1 (`lazyWalk.match_1`) on none. No report names `sorryAx`. The source contains no `sorry`, `admit` or `axiom` declaration.
- File hashes: `Obelisk/WaveToFlow.lean` `5efc8503a14df49eebeb51a0cd80394291265aab44762545f206dc362b0406c0`; `check/WaveToFlowAxioms.lean` `2339254d73e5ae2a5fb137ed4826f30fc7ecc7801b38075c1e3b4190914cd9e7`.
- Not done because the brief forbids editing existing files: the matching step in `theory/proofs/reproduce.sh`. Proposed lines, after the RecordSharpenings step:

  ```sh
  echo "project-build: compiling out-of-root module WaveToFlow (tracker #168)"
  lake build Obelisk.WaveToFlow
  echo "axiom-report: check/WaveToFlowAxioms.lean"
  lake env lean check/WaveToFlowAxioms.lean
  ```

## How to check

From `theory/proofs/lean`: `lake build Obelisk.WaveToFlow` then `lake env lean check/WaveToFlowAxioms.lean`; every line should name only the three standard axioms or none. The small cases: `python3 -I records/runs/20261112-wave-to-flow/WaveToFlow-explore.py`.

## Carrier candidates (for the lead; not applied)

A record of this join, if wanted, would be a new conjecture record citing C-046, C-048 and C-050, with the three corrections above. The dependency-order page lists the join as open; with this module it is proved in the sense stated in items 1 to 4 and 6, with item 5 corrected. No record, approval or claim carrier was edited.

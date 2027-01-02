# Review: TwoPartState.lean (two-part state, fall-off field, back-action)

Reviewer: Starscream (independent; did not write it). No tracker issue, per the brief. Reviewed: the working-tree file `theory/proofs/lean/Obelisk/TwoPartState.lean` and `check/TwoPartStateAxioms.lean`. Both are untracked, so there is no commit to name. Base HEAD is `ce12dcf`, and the imported `ConeField.lean` is itself uncommitted.

**Verdict: pass with changes.** The Lean is sound and the numbers are right. One prose claim is false as written, and the one-part impossibility is more rigged than its disclosure says.

## Reproduced
- `lake build Obelisk.TwoPartState` succeeds. No warnings come from this file.
- `lake env lean check/TwoPartStateAxioms.lean` names only `propext`, `Classical.choice` and `Quot.sound`, with no `sorryAx`. Six constants sit on subsets.
- The file has no `sorry`, `admit`, `axiom` or `native_decide`.
- I recomputed every number by hand, and all match.
  - `ISym` at `p0` is 4/5 + 1/2 = 13/10. `IAxis` is 2 × 16/25 = 32/25.
  - `JNear` and `JFar` both read 4/5 at `p0`. At the base centre `sepSq` = 5/16 for both, giving 16/21 and 8/5 × 16/21 = 128/105.
  - At moment 2 the weights are reset to 1, which gives 4/5 and 1/2.
- The weighted sums are both (0, 1) and the total weights are both 2. Both innards are inside the cone by construction (`q_mem` is a structure field).

## Findings

### Blocking (wording; the Lean itself needs no change)
**B1. "Highly excited" is chosen so that the impossibility is true, and the results note says a weaker reading gives the same result. It does not.**
- `ExcitedWithoutBound` (excitation passes every level infinitely often) forces the excitation to change, and a change of excitation is a change of state. That is the whole content of `one_part_excited_updates`.
- Under the weaker reading the Choices section mentions, "excitation above a fixed level", a one-part place sitting constantly at a high excitation does not update. Excited and not updating is then satisfiable in one part with a constant state.
- So the lean-RESULTS.md sentence "a weaker reading ... gives the same results through `excitation_change_is_update`" is wrong. `excitation_change_is_update` needs the excitation to change, and a constant high level does not.
- The docstring says "taken as strongly as possible". That presents the choice as generosity to the opponent when it is what makes the theorem true.
- Two things should be stated. (a) Without unbounded or varying excitation, one part already holds Will's sentence trivially. (b) The result is about *driven* excitation: a place whose excitation keeps changing. Correct the Choices sentence and say this in the module header.

### Should fix
**S1. The class of one-part laws is "update := the whole state changes", and the dichotomy lives entirely in that definition.**
- Read on the product state, a `TwoPart` place would count as updating whenever its fast part moves. `Updates` and `UpdatesLasting` differ only by which projection is looked at.
- The disclosure ("close to definitional", "a change of *part*") is fair and I accept it. The header item 1 and the results note still read as "one-part laws cannot carry his sentence" with no qualifier. They should say that the theorem is about the definition of update, not about the law class.
- `one_part_excited_updates` holds for any reading `exc`, injective or not, which is good and stated. `witness_not_one_part` uses injectivity and says so. This part is honest.

**S2. The scaling-update limit is not in the Lean text.**
- It appears only in lean-RESULTS.md, under "My choice, stated". The docstrings of `backSys` and `backAction_parts_lookalikes`, and the module header item 4, do not mention it.
- The header says back-action "makes look-alike innards part". Put the limit in the module: an update that scales all weights keeps the look-alikes alike by superposition. The witness parts them only because it *sets* the weights.
- This disclosure sits next to the test statement "seeing look-alike innards part is evidence of back-action". It is evidence only of a state-setting back-action.

**S3. "Look-alike on the lattice" is a single place with one tuned weight.**
- The lattice has one place (`oneLattice`), and the 8/5 is chosen to match 4/5 at that place. Any two innards can be tuned to agree at one place.
- Say so. The one-way theorem is general, which is its real content. The look-alike is cheap.

### Notes
- `gate_can_open` is non-vacuous. At field −1 the gate opens at moment 1 and the lasting part goes 0 → −1. `excited_without_updating` works because `growing ≥ 0` keeps `f < l` false from `l = 0`. That is a witness of existence and nothing more, which the text says.
- `same_excitation_different_updates` only exhibits a hidden variable: start lasting parts 0 and 5. Any model with an unobserved state does this. The hypothesis is therefore weak as a test, since it says only that a second variable exists and does not say what it is.
- `same_wsum_different_fields` holds for essentially any non-affine kernel. It does not need the fall-off, only that the kernel is not linear in the point. The test text ("falls off ... read differently") slightly overstates what the profile does. The numbers and the lattice statement are fine.
- `weightFromState` uses the state from one step earlier. At moment 2 the reweight is by the moment-0 state (1), as the proof shows. The docstring's "the state reset the weights" is fine. I mention the lag because "the state at the one place" could be read as same-moment.
- Imports: no forbidden piece is used. A grep finds none of `pair`, `fromA`, `pairGen`, `pairKernel`, `resultant` or `dual`. The words appear only in the "not used" list, which is fine. `open Obelisk.Interior` is unnecessary and can be dropped. `ConeField` imports the whole chain transitively, and `pairGen` is defined in that same file, so those names are in scope but unused.
- No term "distance" is used. No landing or aperture constraint. No tie to activation. All definitions carry "ADDED candidate encoding" and a hypothesis or "a tool only", with a test (or "none needed").
- `sep` as Euclidean length is called "separation" and described as mathematics only. This is fine.

## Not checked
- Whether `ConeField.lean` itself, which is uncommitted, complies with W-091. I took its own note that the cited pieces do not rest on the angle test.
- That `qLeft_strict` and similar proofs avoid the angle test (they are cone-membership data).
- Whether any other existing theorem was weakened. The module adds only new declarations and touches no existing file.
- `reproduce.sh` (no step added, per the brief).

REVIEW: pass with changes (4 findings: 1 wording-blocking, 3 should fix)


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The untracked `TwoPartState.lean` over `ce12dcf`. The fixes are in the module's comments and in `lean-RESULTS.md` ("Applied by the lead in the module's comments and here"), first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| B1. "Highly excited" chosen to make it true | closed | The Lean §1 docstring (lines 70–76) says it is "about **driven, changing** excitation … for constant excitation his sentence already holds in one part". `lean-RESULTS.md` line 69 has the same. |
| S1. The dichotomy is in the definition | closed | Lean line 73: "the result is about the definition of "update" …, not about classes of laws". |
| S2. Scaling-update limit not in the Lean | closed | Lean line 590: "Limit (lead, after review): this update sets the weights from the state; an update that only …". `lean-RESULTS.md` line 62 says the same. |
| S3. Look-alike is one tuned place | **not closed** (low) | It is not among the three items the review section lists as applied. The text now says "a one-place lattice" (header item 4) and that the far fact is "heavier by just enough that, at the one fixed place, …" (`lean-RESULTS.md` §3, line 55). It does not say the look-alike is cheap, or that the one-way theorem is the real content. Fix, in `lean-RESULTS.md` §3 and the header item 4 of `theory/proofs/lean/Obelisk/TwoPartState.lean`: "Any two innards can be tuned to agree at a single place, so the look-alike is cheap; the general content is the one-way theorem (`oneWay_lookalike_same_history`)." |

The notes (an unneeded `open Obelisk.Interior`, the lag in `weightFromState`, the hidden-variable test) asked for nothing that is required.

RECHECK: 1 open

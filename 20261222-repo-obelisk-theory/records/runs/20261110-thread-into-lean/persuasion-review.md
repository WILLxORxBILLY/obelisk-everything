# Review: PersuasionCoupling (module 1), Starscream, 2026-11-10

Agent-written review. No tracker issue (Will's rules for this work do not use it). The module and check file are untracked and uncommitted (`git status`: `??`), reviewed as they stand on disk at HEAD `ce12dcf`.

## Verdict: pass with changes (0 blocking, 6 non-blocking)

## What I reproduced

- `lake build Obelisk.PersuasionCoupling`: "Build completed successfully (8952 jobs)". Warnings are upstream deprecations only.
- `lake env lean check/PersuasionCouplingAxioms.lean`: 185 `#print axioms` lines. 153 depend on exactly `[propext, Classical.choice, Quot.sound]`, 32 on no axioms, 0 mention `sorryAx`, `ofReduceBool` or `trustCompiler`. This matches the claimed tally.
- Coverage: all 114 declared names in `PersuasionCoupling.lean` (theorem, def, structure, inductive) appear in the check file, which also lists generated constants (184 distinct names). No declared name is missing.
- `grep` for `sorry`, `admit`, `native_decide` or `axiom` in the module: no hits. No existing theorem was edited; the diff is two new files.

## Does each statement say what it claims?

Mostly yes. Checked in the file:

- Gate class (`PersuasionGate`, line 123): nonneg on [0,1]², `zero_left`, `symm`. `zero_right` follows by symmetry. `productGate` and `minGate` are proved instances, and `OpensGate` instances are proved too. As claimed.
- `persuasive_must_be_persuadable` (322): "if j reaches some i at n, then π j n > 0". The quantifiers are right and π is read at the persuasion moment n. It is immediate from the gate's zero, and the docstring says so ("forced by the gate's zero, not assumed").
- Unpersuadable results (300-317), `change_needs_two_persuadable`, `loop_needs_both`, `robust_loop_both_persuadable`: correct as stated.
- `closed_forever_iff` (477) and `piNext_zero_eq_zero_iff` (448): both need `Admissible` and `PiFollows`, which are stated. `excited_forever_closed_forces` follows correctly. The reopening witness `reopen_then_update` (628) is consistent, and the build proves it.
- `no_new_version`, `all_stale_of_adopt`, `stay_in_group`, `uniform_group_persists`, `split_persists`, `adopt_unique`, `bridge_two_step`, `adopted_from_persuader`: each takes `hA : AdoptsPersuader` as an explicit hypothesis, and the docstrings and the RESULTS table say so. `inflowFree_of_partition` and `inflowFree_of_closed_frontier` need no adoption rule, and the table says "none". Correct.
- `current_breaks_group` (942): the witness has no inflow at moment 0 and `b` takes a version no member of {a,b} held, under `AdoptsCurrent`.
- "Persuasion moves no place": honestly worded as an encoding fact. `exists_over` and `transport` are structural. `joint_places_independent` carries `_P` and `_P'` unused, and its docstring says that is the content.
- Quotations T8 and T9 match TRANSCRIPT.md lines 604 and 661 verbatim. The Gemini turns are not attributed to him. No drawing or tent is used. The piStep order is stated to be Gemini-written (lines 56-57, 439-440, RESULTS line 59). "Activity is not activation" is stated in the header and RESULTS, and the witnesses call the quantity `exAct`.

## Findings

1. **Non-blocking. The excited-without-updating witness is not tied to the reused step, and RESULTS does not say so.** `persuasion-RESULTS.md` row (3) and `PersuasionCoupling.lean:378-430`. `exPi false = 0` for all n by fiat and `exAct = n` is a free function. `PiFollows` is not assumed for `exP`. By the module's own `excited_forever_closed_forces` (497), no `PiFollows` model with α>0 can realize this witness: excitation would reopen the gate. So row (3) shows only that the combination is consistent when π is given from outside. The lasting case is possible under the reused step only if α=0 or nobody reaches the cell. RESULTS consequence 1 states the second fact. It should also say, next to row (3), that the witness is not a `piStep` model and "excited" there is not `GateInputs.E`. Same text in the header, line 78-80 ("grow without bound").

2. **Non-blocking. "Very persuasive" versus "persuades at all".** His T9 says "very persuasive of other cells must itself be persuadeABLE". `persuasive_must_be_persuadable` covers any positive-strength event, not degree. The module's flag (two-sided gate stronger than "in order for the loop of persuasion to be robust") is stated as a flag, not decided, in the header (36-38) and RESULTS (55). Good. Add that "very" is also not encoded. "Perceived" in "high potential perceived for two way persuasion" is not modelled either: `Reaches.reverse` (222) is only the gate being open both ways given a positive reach back, nearly a restatement of symmetry. RESULTS row (2) wording "Potential for two-way" should say this.

3. **Non-blocking. A misquoted source.** RESULTS line 55 puts "gated by the persuadability of BOTH" in quotation marks as "the brief's requirement". `brief.md` line 26 says only "gated both ways". Either quote the brief's actual words or drop the quotation marks. Whether the longer phrase came from the launching message is not checkable from the files.

4. **Non-blocking. Moment wording in the picture.** RESULTS line 17: "B's persuadability reopens. One moment later A's arrow counts; one moment after that B can be on a new version." The witness (`reopen_then_update`, line 628) and row (4) show the arrow counts at the same moment the gate reopens (π>0 at 1, persuaded at 1) and the version changes between 1 and 2. The picture is one moment too long. Fix the picture.

5. **Non-blocking. The "neither rule alone" consequence (RESULTS line 67) is about two named rules only.** Theorems: `split_persists` (adopt-persuader) and `current_breaks_group` (adopt-current). `take` is left free, so a third rule or an external version source is not excluded. The sentence is fair if read as "of these two". Say "of the two named rules" to avoid it being read as a general result. Also: `current_breaks_group` shows a group with no inflow changing version at moment 0 only (`InflowFree … 0 1`), a one-step witness, which is what the text says.

6. **Non-blocking. Timing note.** Persuasion uses π(n), `GatedSlide`'s slide rate uses π(n+1). Recorded in header, RESULTS line 57, and unresolved, as promised. `joint_closed_cell_frozen` does not depend on it, because the cell is zero at every moment. No more needed.

## Adversarial check

I tried a bad input mentally against the theorems that matter: a gate `g` that fails symmetry or `zero_left` cannot construct a `PersuasionGate`, so the closure theorems do not apply to it. A reach `w` that is negative is blocked by `w_nonneg` in the structure. A law with `take` returning a version above `cur` is blocked by `S.held_le_cur` through `step`. The `exists_over` construction is vacuous on versions (every cell keeps `cur 0`); it shows only that persuadabilities and reaches are unconstrained by places, which is the claim. I found no leakage of the Gemini content into the module, no application leakage, and no adoption claim.

## Not checked

- The CandidateLawFacts, GatedSlide, StaleFactspace and CylinderModel imports beyond the lemmas this module cites (their own reviews are out of scope).
- The other two modules (InsideInfluence, SignalNoise) and their reviews.
- Whether the file's full 1092 lines each match the prose: I read all theorem statements and the first 130 lines of docstring; I did not re-derive the Gemini-adopted `piStep` against any source.
- `reproduce.sh` (not edited, as RESULTS notes). No clean-checkout rebuild; I used the existing build cache.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The untracked `PersuasionCoupling.lean` over `ce12dcf`. The fixes are in `persuasion-RESULTS.md` ("findings 1 to 5 applied") and in the Lean docstrings and header, first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. Witness not tied to `piStep` | closed | Row (3), line 38: "**Not a piStep model**: π is given from outside (no `PiFollows`) … not `GateInputs.E`. By `excited_forever_closed_forces`, no `PiFollows` model with α > 0 realizes it". |
| 2. "very" and "perceived" not encoded | closed | Line 55: "Two more of his words are not encoded: 'very persuasive' … and 'perceived'". Line 36 says this "is close to a restatement of the gate's symmetry". |
| 3. Misquoted brief | closed | Line 55 now quotes the brief's actual words ("gated both ways"). |
| 4. Picture one moment too long | closed | Line 17: "At that same moment A's arrow counts; one moment later B can be on a new version". |
| 5. "Neither rule alone" | closed | Line 67: "Of the two named rules, neither alone …". |
| 6 | no change asked | — |

RECHECK: 0 open

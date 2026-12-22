# Review, round 2: `VersionReadings2.lean` and `lean-round2.md`

Reviewer: Starscream (independent; did not write the work). 2026-11-10. No tracker issue (Will's rules for this work do not use the tracker). Reviewed the uncommitted working copy: HEAD `ce12dcf`, `Obelisk/VersionReadings2.lean` (1033 lines), `check/VersionReadings2Axioms.lean`, `lean-round2.md`. Agent-written review.

## Verdict: pass with changes (no blocking findings)

The Lean says what the docstrings say, on Obelisk's own objects. I rebuilt it and read every statement named in the brief. The defects are wording: three overstated or unflagged claims, one miscount in the report, and one tension with Core that the file understates. None changes a theorem.

## Reproduced

- `lake build Obelisk.VersionReadings2`: "Build completed successfully (8946 jobs)". The warnings I saw are in `Cells.lean`, not in this module. No `sorry`, `admit`, `axiom ` or `native_decide` in the source (grep).
- `lake env lean check/VersionReadings2Axioms.lean`: 181 `#print axioms` lines, and the trailer "constants scanned: 185 / axioms used (union): [Quot.sound, Classical.choice, propext] / constants with an axiom outside the standard three: []". No `sorryAx` anywhere.
- My count of the 181 lines: 37 "does not depend on any axioms". 144 depend on a subset of the three. Of those 144: 131 use all three (130 on one line, 1 wrapped over three lines), 4 use `propext` and `Quot.sound` only, 9 use `propext` only. 131 + 4 + 9 = 144. The 4 private compiler-generated declarations (`mHeld` match lemmas) cannot be named by `#print axioms` and are covered only by the `collectAxioms` scan, so 181 + 4 = 185.
- What is true: "every one of the 185 constants uses at most the three (37 use none, 131 use all three), and the union is exactly the three; nothing else, no `sorryAx`." `lean-round2.md` lines 234-241 already state the 144/37 split correctly. The loose "all 185 use only the three" is in the prover's report, not in the file. Finding 1.

## Findings

1. **Not blocking. Axiom wording.** "All 185 use only the three" should be "at most the three" (37 none, 4 of them private and checked only by the scan). Whatever carries the sentence upward should say that. `lean-round2.md:234-241` is correct as it stands.

2. **Not blocking. `moves` is understated against Core.** `VersionReadings2.lean:49` says "Which labels an agent moves is a separate field (`moves`), not what the agent is", and `lean-round2.md:182-186` says "a reader could see it as close to the line §2 draws". It is not a field of any structure; it is a plain function argument `moves : Agent → Set Label` (declared at line 243, used in `SolelyMovedBy` line 223 and `FollowsAgents` line 230). It is exactly the agent-to-cells map that `Core.lean:53-55` says is deliberately absent ("no field maps an agent to a cell or to a set of cells, so an agent is not one cell and not a cluster of cells"). Reading (A) cannot be stated without it, and `toCoreAgents` (line 198) is only honest because `moves` is kept outside. `lean-round2.md` does flag the tension, so it is not hidden. But the Lean file's header does not mention Core's omission at all, and "field" is a misnomer. Fix: say in the header that `moves` is the map Core withholds, that (A) needs it, and that whether it is allowed is Will's meaning question. §2 does say an agent "moves cells", so the relation may be implied; that is for him.

3. **Not blocking. `conflict_underdetermined` (356-374) is true but nearly tautological, and its framing should say so.** `FollowsAgents` imposes no constraint on a cell with two movers (by definition at line 233), so any two runs satisfy it. The theorem exhibits two different runs, `cfRun true` and `cfRun false`, with the same start, agents, `cfAV`, `cfPat`, `cfMoves` and rate 1/2, and shows they differ at moment 1 (height). So it is a genuine non-uniqueness from the same start, agents and versions. But it reflects the choice that the law is silent there, not a finding about the theory. The text "the law leaves it undetermined" is accurate; "shows" is stronger than the content. The second conjunct (the two runs are the labelled `FollowsPrevail` runs) is correct and is what makes the point; it also shows `FollowsPrevail` is a family indexed by a given function `prevail`, not a rule that selects. It is labelled "ADDED ... (agent's)" at lines 236-237 and 52-54, so the labelling is honest.

4. **Not blocking. `gap_persists` and `split_never_merges` depend on the added `adopt` rule but their statements and prose do not say so.** The proof of `gap_persists` (872-886) uses `P.adopt`. Without it, a persuaded cell may jump to any version at most `cur`, and the gap result fails. The header (lines 104-109), `lean-round2.md:114-119` and the docstrings label only `held_from` and `all_stale` as "under the added adoption rule". Note that `adopt` is a field of `Confidence`, so the dependence is visible in the type, and `lean-round2.md:66-68` labels the rule where (D) is introduced. Fix: add "(under the added adoption rule)" to the `gap_persists` and `split_never_merges` lines. Without it the "groups more than δ apart never merge" headline reads like a property of bounded confidence rather than of bounded confidence plus adoption.

5. **Not blocking. `constraint_not_enter` is narrower than "a cell never enters a place its own version closes off".** The statement (652-662) uses the version held at moment `n` for the place at `n + 1`. If the cell is persuaded at `n` and holds a different version at `n + 1`, the claim says nothing about that version's excluded set. Docstring and `lean-round2.md:106` read as if "its version" were fixed. Fix: "the version it holds at `n`".

6. **Not blocking. "Plateau" is a lower bound only in the witness.** `constraint_stale_stalls` / `constraint_current_stalls` prove `1/4 ≤ departure` for all n, not that the cell reaches and stays at 1/4 (that would need `constraint_stays` applied at m = 1; it holds but is not invoked). The table at `lean-round2.md:154` says "stops at it" and "a plateau at the floor". Say "never goes below the floor; `constraint_stays` gives the stop once at the floor". Also, per the standing check on effects that follow from the equations: the stale-stalls versus current-stalls result is built in by which version gets floor 1/4 and which 0 (`wFloor`). It shows the encoding can represent either order, which the file says ("both orders are shown"), not that the Deacon lens predicts either. The wording "which stalls depends on which version closes more" is accurate, and nothing is claimed beyond that.

7. **Not blocking. (B) witness never exercises the dormant phase.** `dormant_can_raise` (541-552) disturbs the moving cell from moment 0 (`wDist`), so the volume rise is the aim step from the start and is round 1's witness re-read. The companion (rate 0, never disturbed) trivially slides at rate 0. The contrast with the undisturbed step (last conjunct, `straightIn_step_no_raise`) is real and is the only content that is specific to (B). The statement is a one-step witness for each drawing, as claimed; it is not a statement that dormancy and disturbance produce a rise in general.

8. **Not blocking. "Can rise" claims are what they say, with one caveat.** Checked: `agent_can_raise D`, `dormant_can_raise D`, `rankTop_can_raise D` are each quantified over `D : Drawing` (tent, sector, sweep through `SlideLaw.Drawing`) and each reuses `step_contrast D`, which is a strict rise from moment 0 to 1 for a hand-built run. `dormant_volume_le_of_undisturbed D` and `constraint_volume_le D` also quantify over `D`. None is stated as a general law, and `lean-round2.md:220-221` says so. Caveat: (E)'s `rankTop_can_raise` uses a move map defined from round 1's aim map, so it is round 1's witness again, not an independent (E) phenomenon. The independent (E) content is `rankTop_outward` (departure can rise, which is a different quantity), and `lean-round2.md:141-142` does separate them.

9. **Not blocking. Claims checked and found accurate.**
   - `agent_cohort_converges` (275-294): hypotheses are one-agent-alone, agent never persuaded, rates in [ε,1] with ε>0. It concludes departure, height and signed angle gaps to the place in the agent's start-version pattern tend to 0. "Whatever version the cell holds" holds because `agentSrc` does not read `S.held`; it is true but by construction, and `lean-round2.md:92-93` says so.
   - `cellSrc_iff_followsAim` (299-308): iff with round 1's `FollowsAim (fun k l => pat k a l)`, which is `FollowsTarget (aimRule aim)` (`VersionCandidates.lean:525`); both directions use `hall` correctly.
   - `FollowsPrevail.toAgents` (248-253): correct under `hp`.
   - (B): `dormant_iff_slide` has `hnd` and holds for every `S` and `aim`; `dormant_same_until` has `hq : ∀ k < N, ¬dist l k ∧ ¬dist l' k`, matching its prose and not reading versions; `dormant_part` needs both engaged at `n`, same place, same positive rate, targets of different height, and it proves a height difference at `n + 1`; `dormant_converges` needs `dist l m`, never persuaded, rates in [ε,1], and the target is `aim (S.held l 0) l`. The prose "they part" holds only when the held versions' targets differ in height, which the lemma and `lean-round2.md:102-104` both state.
   - (C): `clipDep` = `max ((1-r)d) (min d φ)` gives the stop-at-floor and do-not-go-deeper behaviour; `constraint_floor_holds`, `constraint_stays` and `constraint_open_tendsto` have the hypotheses their prose says. `FollowsConstraint` is `FollowsSlide` at `clipRate`, so `constraint_volume_le` follows from `FollowsSlide.volume_le`. A rate outside [0,1] is the no-move fallback of `slideBy` (`SlideLaw.lean:80-84`), so no extra hypothesis is needed there.
   - (D): `held_from`, `all_stale`, `gap_persists` and `split_never_merges` are proved as stated (given `adopt`). `near_can_merge` is one witness (`mSF`, `mConf`, two genuine cells, `δ = 1`), and its docstring says so.
   - (E): `rankTop_outward` has hypotheses `h0 : held l n = 0`, `h1 : held l' n ≠ 0` and concludes departure +1 for the first and 0 for the second. Its docstring correctly says the statement does not need the cells to share a place.

10. **Not blocking. Adopted, Will's choice, and his words.** Nothing is presented as adopted, selected or Will's choice; the header (lines 11-33 and 35-42) and `lean-round2.md:3-8, 21, 209-211` say all three are ADDED encodings and nothing is selected. The three quotations are verbatim: turn 8 matches `TRANSCRIPT.md` line 604 exactly; the two ledger quotes match `dec-20261110-factspace-version-research-it` and `dec-20261110-research-and-deliberate-not-ask`. "He calls turn 8 a hypothesis" is his own word ("my hypothesis is"). The ledger rows' "session reads this as" is labelled the session's. The reference to "his turn-9 words on persuasiveness and persuadability" (`lean-round2.md:204`) is accurate (turn 9 is his). No application leakage found; sources are the lenses and prior art, and `lean-round2.md:26-28` says so. W-082/W-083 are respected: persuasion is explicitly not L2 activation.

11. **Not blocking. Bookkeeping.** `RESULTS.md` has no pointer to `lean-round2.md` or `VersionReadings2.lean` (grep for "round 2" and the file name finds nothing there). Add one if `RESULTS.md` is meant to index the run. The two Lean files and this note are untracked; the review reflects the working copy as hashed in `lean-round2.md:242-248`, which I did not recompute.

## Adversarial case tried

Could a bad input pass the (A) conflict statement? Yes, by design: any run satisfies `FollowsAgents` for a cell with two movers, so the law cannot rule anything out there (finding 3). For `agent_cohort_converges`, giving `hr` rates that are not in `[ε,1]` is rejected by the hypothesis; giving a cell with two movers is rejected because `SolelyMovedBy` fails. A persuaded agent is rejected by `hnp`.

## Not checked

Round 1's `SlideLaw.FollowsSlide.volume_le` and `step_contrast` (inherited; round 1's review and the build cover them); the SHA-256 values and the scratchpad logs; that the three drawings `Drawing` encode tent, sector and sweep as named (taken from `SlideLaw`); the prior-art and lens content; whether `Confidence.near`'s index distance is a sensible distance (the file calls it the agent's choice).


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** `VersionReadings2.lean` and `lean-round2.md` on the uncommitted working tree over `ce12dcf`. The fixes are in `lean-round2.md` ("findings 1 to 8 applied") and in the Lean header and docstrings, first committed in `6dc5ee22`. The `RESULTS.md` pointer came at the seal (`de2e8b1a`).

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. Axiom wording | closed | `lean-round2.md` line 265: "Every constant uses at most `propext`, `Classical.choice`, …". |
| 2. `moves` understated against Core | closed | Lean lines 80–81: "not a field of any structure. It is exactly the agent-to-cells map that `Core.Agents` deliberately leaves out". |
| 3. `conflict_underdetermined` framing | closed | Now "exhibits this silence of the definition; it is not a finding". |
| 4. `adopt` dependence | closed | "under the added adoption rule" is on `gap_persists` and `split_never_merges` (Lean lines 917 and 953; `lean-round2.md` line 154). |
| 5. `constraint_not_enter` | closed | Now "the version it holds at moment `n`" (Lean line 709; `lean-round2.md` line 121). |
| 6. Plateau is a lower bound | closed | `lean-round2.md` lines 129–132 and the table row at line 179: "never goes below it (`constraint_stays` gives the stop once at it)", and the floors are said to be chosen. |
| 7. (B) witness never exercises dormancy | closed | Line 156: "round 1's witness run follows (B) with the moving cell disturbed from" moment 0. |
| 8. (E) reuses round 1's witness | closed | Line 165: "round 1's witness run again". |
| 9, 10 | checks, no action asked | — |
| 11. No pointer from RESULTS | closed | `RESULTS.md` line 7 now points to the round-2 files. |

RECHECK: 0 open

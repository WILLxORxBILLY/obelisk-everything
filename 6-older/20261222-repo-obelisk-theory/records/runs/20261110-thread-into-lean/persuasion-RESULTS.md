# Persuasion between cells, gated both ways: results

Agent-written 2026-11-10 by the Claude Code session `62d1a55c` (prover for module 1 of `brief.md`). No tracker issue (the brief says so). Everything here is the agent's candidate encoding and its research consequences; nothing is adopted, nothing is Will's except the quotations.

Lean: `theory/proofs/lean/Obelisk/PersuasionCoupling.lean` (outside the build root). Axiom report: `theory/proofs/lean/check/PersuasionCouplingAxioms.lean`.

## His words this answers to (verbatim, `research/handoffs/gemini-thread-20261109/TRANSCRIPT.md` lines 604 and 661)

T8: "some agientic cells on the outside cluster and move etc on the basis of stale factspace, and it is only through persuasion that they are activated to orient around an updated projection of order or factspace"

T9: "a cell can be highly excited and still not update its priors. i believe that a cell that is very persuasive of other cells must itself be persuadeABLE in order for the loop of persuasion to be robust (or at least there is high potential perceived for two way persuasion)"

## The picture first

Picture the cells standing in the ring between the cone and the cylinder wall. Each one carries two numbers that are not places: which version of factspace it is oriented to, and how persuadable it is right now (from 0, shut, to 1, wide open). Put a thin arrow from one cell to another whenever the first is addressing the second; the arrow's thickness is the reach. An arrow only counts as a persuasion when the gate at both ends is open: its strength is the reach times a gate that is zero if either end is shut.

Before: cell A is on the new version, cell B on an old one, B shut. A shouts at B as loudly as you like, and B's own activity can climb without end. Nothing happens to B's version, and B's staleness grows by one every time factspace moves on. After: B's persuadability reopens (by rest, or by excitation if excitation is allowed to open it). At that same moment A's arrow counts; one moment later B can be on a new version. Throughout, nobody moved: every cell is exactly where the slide (or whatever law moves cells) put it, inside the cylinder. Persuasion, as encoded, changes what a cell is oriented to and nothing about where it is.

Two groups on two versions with no counting arrow between them stay on their two versions, with no third cell holding them apart. One open cell standing between them, reached from one side and reaching the other, is enough to carry a version across, provided a persuaded cell takes its persuader's version. That proviso matters: under the other natural choice (take the newest version), a group cut off from everyone can still change version on its own.

## Results

Every result is proved in Lean 4.34.0 with Mathlib for the general admissible gate (`PersuasionGate`: nonnegative on [0,1]², zero when either side is zero, symmetric) unless it says otherwise, and instantiated for `CandidateLawFacts.productGate` (and `minGate`).

| Brief item | Statement in plain words | Lean name(s) | Needs which version-taking choice |
|---|---|---|---|
| gate | The product and the cut minimum are admissible gates and open when both sides are open | `productGate_persuasionGate`, `productGate_opens`, `minGate_persuasionGate`, `minGate_opens` | none |
| tie to factspace | `StaleFactspace.persuaded` is refined to "some other cell reaches it with positive strength"; a persuaded cell takes `take n l`, a parameter | `PersuasionLaw` (fields `persuaded_iff`, `step`) | `take` left free |
| (1) | Both ends of every persuasion are persuadable at that moment | `Reaches.pos`, `reaches_pos` | none |
| (1) | A closed cell is not persuaded and keeps its version; closed over an interval, same version over it | `not_persuaded_of_closed`, `held_succ_of_closed`, `held_eq_of_closed_on` | none |
| (1) | Unpersuadable throughout: never persuaded, start version forever, staleness unbounded if factspace moves, never persuades anyone | `unpersuadable_never_persuaded`, `unpersuadable_held_const`, `unpersuadable_staleness_unbounded`, `unpersuadable_never_persuades` | none |
| (1) | **If j persuades another cell at n, then π_j(n) > 0** | `persuasive_must_be_persuadable` | none |
| (1) | Every version change takes two persuadable cells | `change_needs_two_persuadable` | none |
| (1) | The version a cell changes to came from a persuadable cell | `adopted_from_persuadable` | adopt-persuader |
| (2) | A two-way loop needs both persuadable at each moment either direction fires; sustained over an interval, both persuadable throughout | `loop_needs_both`, `robust_loop_both_persuadable` | none |
| (2) | Gate open both ways: if j persuades i and i has any positive reach back, i persuades j at that moment too. This is close to a restatement of the gate's symmetry and positivity; "perceived" potential is not modelled | `Reaches.reverse` | none (needs an opening gate) |
| (2) | The gate factor is the same both ways; strengths differ only through the reaches | `gate_same_both_ways`, `strength_cross` | none |
| (3) | Witness inside the cylinder: activity and incoming reach grow without bound, the persuader is wide open, the cell is shut: its version never changes and its staleness is n at moment n. **Not a piStep model**: π is given from outside (no `PiFollows`), and its "excited" is the free activity `exAct` feeding the reach, not `GateInputs.E`. By `excited_forever_closed_forces`, no `PiFollows` model with α > 0 realizes it: excitation would reopen the gate | `excited_without_updating` | none |
| (4) | From shut, the reused step stays shut exactly when the resting term λ·π₀ and α·E are zero | `piNext_zero_eq_zero_iff`, `closed_forever_iff` | none |
| (4) | **Excited at some moment and shut forever forces α = 0** (and λ·π₀ = 0) | `excited_forever_closed_forces` | none |
| (4) | Reopening by rest or by excitation; a change needs the gate open at that moment; closed before m means same version through m | `reopen_of_rest`, `reopen_of_excitation`, `change_implies_open`, `held_eq_while_closed`, `closed_never_persuades_piStep` | none |
| (4) | Witness: shut at 0, reopened at 1, not persuaded at 0, same version to 1, persuaded at 1, changed between 1 and 2 | `reopen_then_update` | adopt-persuader (the witness's rule) |
| (5) | **No new version ever enters**; once factspace is past every start version, every cell is stale for good | `no_new_version`, `all_stale_of_adopt` | adopt-persuader |
| (5) | A group with no inflow keeps its versions within its start set; a uniform group stays uniform; two such groups stay split (no counter-cell) | `stay_in_group`, `uniform_group_persists`, `split_persists` | adopt-persuader |
| (5) | No crossing for a partition is inflow-freedom; a frontier where every link has zero reach or a shut end blocks inflow | `inflowFree_of_partition`, `inflowFree_of_closed_frontier` | none |
| (5) | Sole persuader's version is taken; a two-step bridge carries a version across | `adopt_unique`, `bridge_two_step` | adopt-persuader |
| (5) | Witness on three cells inside the cylinder: a and c differ, a never reaches c, only b reaches c, c ends on a's version | `bridge_carries_version` | adopt-persuader |
| (5) | Witness: under adopt-current, a group with no inflow still moves to a version none of its members held | `current_breaks_group` | adopt-current (shows split persistence needs adopt-persuader) |
| (6) | Every cell stays in the cylinder whatever the persuasion record; the record transports to any other cell history; any model history carries any persuadabilities and reaches | `places_in_cylinder`, `PersuasionLaw.transport`, `exists_over` | none |
| (6) | Same cells, same persuadabilities, reaches and events, different version rules: different versions, same places | `version_rule_matters` | compares adopt-persuader with keep-version-0 |
| (6) | Joined with the gated slide on the same persuadability: a shut cell (π₀ = 0, start 0, no excitation) never moves, never changes version, never persuades; places of two gated runs with the same start agree whatever persuasion rides on them; joined runs exist inside the cylinder | `joint_closed_cell_frozen`, `joint_places_independent`, `exists_joint_model_run` | none |

## What is the agent's (choices that shape the results)

- **The two-sided gate is what makes item (1) a theorem.** "Persuasive must be persuadable" follows because the gate is zero when the persuader's side is zero. That is the brief's requirement (`brief.md`: "gated both ways"), not his words. His words are weaker: a persuasive cell must be persuadable "in order for the loop of persuasion to be robust". Under this encoding a shut cell cannot persuade at all, not merely not robustly. Two more of his words are not encoded: "very persuasive" (the theorem covers any cell that persuades at all, not degree) and "perceived" in "high potential perceived for two way persuasion" (`Reaches.reverse` is only the gate being open both ways, close to a restatement of gate symmetry). A reading closer to his words (a one-sided gate, persuasion possible from a shut cell but not sustained) is not encoded; flagged as a place where the encoding is stronger than what he said.
- The strength formula `reach × gate(π_j, π_i)`, the reach `w` itself (given from outside, may depend on activity in any way), and excluding self-persuasion.
- Timing: persuasion at moment n uses π(n). `GatedSlide`'s slide rate uses the updated π(n+1). Recorded, not resolved; the joined theorems hold as stated under this difference.
- The version taken is a free parameter. Two named choices are properties, not laws: `AdoptsPersuader` and `AdoptsCurrent`. Which results need which is in the table.
- The persuadability step `CandidateLawFacts.piStep` (close-then-open) was written by the Gemini agent and forwarded by him; it is reused from `GatedSlide`, not his. Item (4)'s "α = 0" finding is about that step.
- Activity/excitation is `GateInputs.E` or whatever `w` is built from. It is not L2 activation (W-082, W-083) and not persuadability.
- Witness numbers (π = 1, reaches 0/1, versions 0/1, places at `basePlace 0` or `twoCellsModel`) are the agent's.

## Research consequences worth the head's attention

1. **T9 and the reused step pull against each other.** Under `piStep`, excitation opens the gate whenever α > 0, so a cell "highly excited and still not update its priors" through being shut can only be momentary. For it to last, either α = 0 (excitation never opens) or nobody reaches the cell. `excited_forever_closed_forces` is the exact statement.
2. **Adopt-the-persuader cannot bring in an updated projection.** `no_new_version`/`all_stale_of_adopt` repeat, for the gated law, the defect `DELIBERATION.md` found in reading (D): with cells only persuading cells and taking each other's versions, no version newer than the start ones ever appears. T8's "updated projection" needs a source other than cell-to-cell persuasion, which is module 2's question (the inside reaching the outside).
3. **Split persistence and "updated projection" want different rules.** Splits persist without a counter-cell under adopt-persuader (`split_persists`) and fail under adopt-current (`current_breaks_group`). Adopt-current brings in new versions but lets isolated groups update with no crossing event. Of the two named rules, neither alone serves both T8's updating and lasting splits (`take` is left free, so a third rule or an outside source of versions is not excluded).

## Which readings in `DELIBERATION.md` would make persuasion move cells

As encoded, persuasion moves no place (`exists_over`, `transport`, `joint_places_independent`): the version record is not read by any motion law here. Persuasion would move cells only if joined with a motion that reads the held version. Of the deliberation's readings:

- **Would move cells:** the per-cell target (round 1, reading 1 with an aim map: the version picks where the cell heads); (A2) agent target read through each cell's version; (B) dormant target, once disturbed; (C) closed routes (the version's floor changes when the version changes, so a cell may go deeper or stall); (E) top of a ranking (the version picks the move); strength (round 1, reading 2: the version sets the rate, so persuasion changes timing).
- **Would not:** the cone-only target (proved to ignore the version); (A1) agent holds the version (a cell's own persuasion does not reach its agent unless a link is added); "nothing about motion"; (D) who-can-persuade-whom (no motion).

None of these joins is encoded here.

## What is not established

- Which version-taking rule is right; what the reach is; where new versions come from.
- Any link from a cell's version or persuasion to its motion; anything about L3, V, the State Law or H1; anything about drawings (none used).
- The weaker, "robust loop" reading of T9 (persuasion possible from a shut cell, not sustained).
- That persuadability is the right name for the gate input, or which clock a moment is.

## How to check

```bash
cd theory/proofs/lean
lake build Obelisk.PersuasionCoupling
lake env lean check/PersuasionCouplingAxioms.lean
grep -n "sorry\|admit\|native_decide" Obelisk/PersuasionCoupling.lean   # expect no hits
```

Not done, by the brief's file restriction: no step was added to `theory/proofs/reproduce.sh` for this module.

## Build receipt

Rebuilt after the review (`persuasion-review.md`, pass with changes, 0 blocking): findings 1 to 5 applied to docstrings, header and this file only; no statement or proof changed.


- Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit 293d5d0c0c3f3dded4688b3ccd6a33939ac5102b), Lake 5.0.0-src+293d5d0, pinned Mathlib (`v4.34.0`, from the lakefile); no cache fetch, no update.
- Repository HEAD at build: `ce12dcf22607995785521c5a3f7d67e3da3df00d` (the module and check file are new and uncommitted; no git writes made).
- `lake build Obelisk.PersuasionCoupling`: exit 0, "Build completed successfully (8952 jobs)", the module itself built in 140 s (other provers were building concurrently). 43 warnings in the log, all from replayed upstream modules; **0 warnings or errors in `PersuasionCoupling.lean`**.
- `lake env lean check/PersuasionCouplingAxioms.lean`: exit 0. 185 `#print axioms` lines, one for every constant the module declares (including Lean-generated ones): 153 depend on `[propext, Classical.choice, Quot.sound]`, 32 depend on no axioms, none on `sorryAx` or any other axiom. One warning in the check run: `#print axioms` on the auto-generated `brFrom.match_1` is flagged as referring to an auxiliary declaration (kept for complete coverage).
- No `sorry`, `admit`, `native_decide` or `axiom` declaration in either file.
- SHA-256: `PersuasionCoupling.lean` `1f17fca4ff19526ee5764f9a0697c18c00f160f4b251910cc3656ea8d8e74ead`; `check/PersuasionCouplingAxioms.lean` `d39d32fbac7cc53326c77609bf126d5f9021529ad7b0a932adb9721779f815b7`; build log `aea580335b05c24c55354cd3cf6973167b4319a4cec2de3063d5e9a2daa33c64`; axiom log `08652c7398ab3cd66c63f28bd532d18525dd9f2f0ea817ba5d468e5f16fa0b23` (logs kept in the session scratchpad, not in the repository, by the brief's file restriction).

# Lean notes for MUST-DO item 17 (tracker #132)

Agent-written 2026-11-11 by a subagent of the Claude Code session `62d1a55c`, at the seal, tracker #132. Scope: MUST-DO item 17 as left open in `records/runs/20261111-session-accounting/MUST-DO.md` ("State of section B at the seal"), with `records/runs/20261111-seal/MISSED.md` and `records/runs/20261111-session-accounting/SURVEY-lean.md` items 3, 12 and 13 as inputs. Only comments and docstrings changed, in 23 files under `theory/proofs/lean/Obelisk/`. Nothing committed, no tracker write, `claim-map.json` not touched (no inventory count changed). Every note opens "Note 2026-11-11 (agent-written, seal, MUST-DO item 17, tracker #132)". The only words quoted as Will's are verbatim from `theory/APPROVALS.jsonl` (W-021, W-022, W-031/W-040 by key only, W-085, W-086, W-087, W-090, W-092).

## What was added

**1. TC-032 notes (the tent and the drawings archived, W-085 to W-087)** in the module header, right after the title, on 8 modules: `Cells`, `WeekFacts`, `NeverRaisesInstances`, `Heredity`, `CellAdmissibility`, `Wedges`, `Attraction`, `ReachInSweep`. Each note quotes W-085 ("the tent is dead. kill the tent."), W-086 in full, and W-087's scope sentence ("i said the tent and the envelope measurement basis we had landed on have to go. L3 is L3 nothing has changed."). Each one names which of the module's results are about the archived drawings and which name no drawing. It also says that L3, V, the State Law and the residual volume are not touched, and that the results stand as mathematics and history. The `ReachInSweep` note adds that W-040 and W-031, which its text cites, are among the rulings whose sentences TC-032 moved to history. (That module had no TC-036 note either; adding one was not in scope.)

`ConeDynamics` was **not edited**. Its note of 2026-11-11 (review of ConeDynamics, #140) already covers W-085 to W-087 and names `tentGap_adds` as resting on the tent.

**2. W-090 notes ("yes, cell is "a fixed place".")** on the 13 out-of-root modules that move cells and had none: `CylinderModel`, `Expressionspace`, `GatedSlide`, `InsideInfluence`, `InsideToOutside`, `LevelMotionFacts`, `MoveKinds`, `PersuasionCoupling`, `SignalNoise`, `SlideLaw`, `StaleFactspace`, `VersionCandidates`, `VersionReadings2`. Each note names the declarations that move a cell's place. It then says the results describe cells that move, a basis W-090 withdrew, and that they stand as mathematics under that assumption. Whether any can be re-read as a change in what fixed places carry is left open, with a pointer to `FixedCells`.
- `StaleFactspace` gets a different sentence. It is stated over a `Cells` history, but no field or result moves a cell (`transport`: the encoding constrains no places), so its results hold for fixed histories too.
- How the 13 were chosen. I grepped all 25 modules in `OUT_OF_ROOT_MODULES` for move/slide/step and for an existing W-090 or "fixed place" note.
  - Already noted: `ConeField`, `PixelNodes` and `TwoPartState` quote W-090. `FixedCells` is the W-090 module itself. `ContentLink` and `InteriorDynamics` work on fixed places.
  - No cell motion found: `CandidateLawFacts` (values at fixed ring sites), `DepartureMeasures`, `FactSaturation`, `OutsideComplexity` (its own text: "Places never move under these runs"), `RightAngleLaw`, `WedgeLorentz`.
  - The 13 that remain match SURVEY-lean item 13's list.

**3. `CellRules.lean`: correction notes on the R6 wording.**
- What I added:
  - one header note;
  - a paragraph appended to the docstring of `residuals_oppose_needs_mixed_cell` (old line 719);
  - a paragraph appended to the docstring of `cdirMonotone_not_strictly_radial` (old line 914);
  - a one-sentence addition to the docstring of `sector_gap_towardA_lt` (old line 1681).
- The attribution. "Will's ruling that distance from A is measured change" and "Will's ruling that such motion is measured change (R6)" are an agent's paraphrase. His words are:
  - W-021 (R6): "Well yes L3 will have measurably changed but that's the point", answering an agent-written question about a cell that "slides along its ray from A";
  - W-022 (R7): "We can use distance from A as the way to measure and then triangulate our way to "3" (a message cut off).

  Neither says that distance from A is measured change.
- The status of R6. The 2026-11-10 notes calling it "open and is Will's, reconciliation register R-17" are stale. `records/runs/20261110-reconciliation/REGISTER.md` R-17 closed it as moot on his statement of 2026-11-10 (ledger `dec-20261110-line-from-a-not-a-question`).
- The old notes are kept and not reworded.

**4. `RightAngleLaw.lean` title.**
- Was: "The right-angle law: the cylinder derived, not assumed".
- Now: "An agent's ADDED candidate encoding of Will's right-angle statement (a statement, not a ruling)".
- A note under the title gives the old title, and says:
  - `Law` is an agent's candidate encoding of his statement, which the ledger records as a statement, not a ruling (`dec-20261110-no-cylinder-only-right-angle-law`);
  - `law_iff_cylinder` derives the cylinder from that encoding together with two of the agent's readings (`coneSurface` ends at height 0; the across arm stops at the axis);
  - the cylinder is no longer part of the model (W-092, "No cylinder. No need for it").

## Checks (all run after the edits, on the working tree)

- **Comment-only.** For each of the 23 files, I compared `git show HEAD:<f>` with the working copy after stripping nested `/- -/` blocks, `--` comments and string literals, and splitting on whitespace. The code is identical in all 23. `check_proofs.declaration_counts` is equal in all 23. No added line starts with a declaration keyword: a grep of the added diff lines against the `DECL_RE` keyword set, plus `example`, found none.
- `lake build` in `theory/proofs/lean`: exit 0 (8952 jobs).
- `lake build Obelisk.<M>` for each edited out-of-root module (`RightAngleLaw` and the 13 above): exit 0, 14 of 14. `lake exe cache get` was not run.
- `python3 .github/scripts/check_proofs.py`: exit 0 (PASS). The inventory needed no change.
- `make check`: exit 0.
- `node .github/scripts/check_research.mjs`: exit 0.

## Not done here (outside this brief, or not .lean)

- The brief's misquote of his "no cylinder" words, named in original item 17, is in a non-Lean record. Not touched.
- SURVEY-lean item 11 is not covered. `Cells.lean` and `CellRules.lean` (both in the root) still present W-024 to W-026 as his rulings with no W-090 note, and `Cells.place` lets a cell's place change between moments. Item 17's brief named only out-of-root modules for W-090 notes.
- The stale "W-088 not yet in APPROVALS" notes were already marked stale under TC-037 (`DepartureMeasures.lean:38`, `Expressionspace.lean:75`). MUST-DO records this part as done.

STATUS #132: item 17 done; files 23; checks lake build 0, 14 out-of-root builds 0, check_proofs 0, make check 0, check_research 0

## SURVEY-lean item 11 and the ReachInSweep TC-036 note (tracker #132)

Agent-written 2026-11-11 by a subagent of the Claude Code session `62d1a55c`, at the seal, tracker #132 (SURVEY-lean item 11, MUST-DO 17). Only comments and docstrings changed, in 3 files under `theory/proofs/lean/Obelisk/`. Nothing committed, no tracker write. Every new note opens "Note 2026-11-11 (agent-written, seal, tracker #132)". The only words quoted as Will's are verbatim from `theory/APPROVALS.jsonl`: W-090 ("yes, cell is "a fixed place"."), W-024 ("Can change"), W-025 ("Different heights at different moments"), W-026 ("same cell").

**`Cells.lean` (root).**
- Header note, right after the title. It says W-090 (applied as TC-035) withdraws W-024, W-025 and W-026, which the text below gives as his rulings, and that W-093 confirms it. Their rows stay as the record that he said them.
- It names what changes a cell's place between moments: the `place : Label → M → Place` field, the `Turned` bookkeeping, and the witnesses `moveModel` and `turnModel`. Results stated over cells that change place describe a basis since withdrawn; they stand as mathematics under it. Whether any can be re-read as a change in what fixed places carry is left open, with a pointer to `FixedCells`.
- A short parenthetical note after the paragraph that states the three answers (old lines 59 to 64). It adds that W-017 itself is not withdrawn by W-090.
- A short note in the section 5 heading ("The azimuth turn (D1: azimuth "Can change")").

**`CellRules.lean` (root).**
- Header note in the same form. It names the declarations that compare or move a labelled cell's place between moments: `TurnedIn`, `TurnedOut`, `ADrewIn`, `ADrewOut`, the two-route results and the mixed move. It says the results about a fixed set of places do not depend on that basis: the union rules, heredity, `distA` and the gap facts.
- A short note inside the paragraph that states "Can change" and "same cell" (old line 58).

**`ReachInSweep.lean`.**
- The module does not use the angle test: its names are `Reach`, `reachCl`, `drawn`, `unionRule` and `sweep`. The TC-036 notes in `Interior.lean`, `CellRules.lean` and `WeekFacts.lean` list each of these as not resting on it.
- So, following the brief, it gets a short note saying TC-036 does not touch it, placed after the TC-032 note.

**Checks (run after the edits, on the working tree).**
- **Comment-only.** For each of the 3 files, I compared `git show HEAD:<f>` with the working copy after stripping nested `/- -/` blocks, `--` comments and string literals, and splitting on whitespace. The code is identical. `check_proofs.declaration_counts` is equal: Cells 93, CellRules 155, ReachInSweep 8. No added line starts with a declaration keyword.
- `lake build`: exit 0 (8952 jobs). `lake exe cache get` was not run.
- `python3 .github/scripts/check_proofs.py`: exit 0 (PASS).
- `make check`: exit 0.
- `node .github/scripts/check_research.mjs`: exit 0.

Not done: the code still lets `Cells.place` change between moments, and re-encoding it is class (c), register R-13. No other file was touched.

STATUS #132: Cells/CellRules/ReachInSweep notes done; checks lake build 0, check_proofs 0, make check 0, check_research 0

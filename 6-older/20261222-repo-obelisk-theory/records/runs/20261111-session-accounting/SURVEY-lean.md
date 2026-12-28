# Survey: consistency of the Lean in `theory/proofs/lean/`

Agent-written, 2026-11-10/11, by Starscream (independent reviewer role), for session 62d1a55c's session accounting. No tracker issue: the brief says the owner's rules for this line of work do not use the tracker. This is a read-only survey, not a review of one result.

**What I surveyed.** The working tree of the main checkout on `ce12dcf`, uncommitted. The 21 out-of-root modules added on 2026-11-10/11 and their `check/` files are **untracked**. 24 tracked module files have uncommitted comment-only edits. So nothing below names a commit for those files. I wrote only this file. I committed nothing, downloaded nothing and did not run `lake exe cache get`.

## What I ran (reproduced, not taken from reports)

- `lake build` (root, 27 modules): `Build completed successfully (8952 jobs)`.
- `lake build Obelisk.<M>` for each of the 25 out-of-root modules: every one ends `Build completed successfully`. No `declaration uses 'sorry'` in any log.
- `lake env lean check/<M>Axioms.lean` for all 25 out-of-root reports and all 23 root reports (`Axioms`, `CellEraUpdateAxioms`, `InteriorAxioms` and the 20 per-module ones). Every report exits 0. Out of root, 2,205 lines name axioms, and every one is a subset of `[propext, Classical.choice, Quot.sound]` (2,092 name all three, 51 `[propext]`, 50 `[propext, Quot.sound]`, 11 `[Quot.sound]`, 1 `[Classical.choice]`). The rest say "does not depend on any axioms". No `sorryAx`. Every root report is the same: standard axioms only.
- A grep of all 52 modules for `sorry`, `admit`, `axiom`, `native_decide`, `opaque`, `implemented_by` and `@[extern]` outside comments finds nothing. The only hits are prose ("admit" as an English verb in ContentLink, FactSaturation and InsideToOutside, and "axiom" in an InteriorDynamics docstring).
- Coverage check. For each out-of-root module, a Lean script listed every constant defined in that module (theorems, definitions, inductives, excluding auto-generated `casesOn`/`recOn`/`noConfusion`/`mk.inj`/`congr_simp`/`eq_def` and matchers). I set that list against the names in its `#print axioms` lines. The scripts are in the session scratchpad and are not committed.
- `python3 -I .github/scripts/check_proofs.py`, the repository's own proof-structure check (it writes nothing): **exit 1, `FAIL: 105 proof-structure error(s)`**.
- Docstring quotes. I extracted every quoted string of 4 or more words within 200 characters of "Will", "his", "ruling" or a W-number, in all 52 modules, and searched for it in `theory/APPROVALS.jsonl`, `research/history/decisions.jsonl`, `theory/CURRENT-POSITION.md` and the superseded file. 25 strings were not found. I read each one by hand: all were parse artefacts, agent text correctly labelled as agent text, or quotes that do appear once line breaks and ellipses are allowed for. The two real attribution problems are findings 4 and 12.

## Findings

Ranked by severity within each class. Class: **(a)** bookkeeping the head can fix; **(b)** needs Will's word; **(c)** research or proof work.

### Needs Will's word (b)

1. **The cylinder is written as a requirement on cells and labelled "his ruling", though W-088 leaves that question open; it also contradicts `RightAngleLaw` and his "i don't yet want to impose any rule".** Class (b), with an (a) wording fix.
   - Where the requirement and the label are written:
     - `Obelisk/CylinderModel.lean:21-22`: "**That cells sit inside the cylinder is his ruling.**"
     - `Obelisk/CylinderModel.lean:52`: "its one added field, the cylinder bound, is his".
     - `Obelisk/Expressionspace.lean:43-44`: "that cells sit inside it is his ruling".
     - `Obelisk/Expressionspace.lean:141-142`: `structure WallCells ... inside_wall : ∀ l s, (place l s).axisDist ≤ 1`.
     - `Obelisk/FixedCells.lean:62-63` lists "Cells sit inside the cylinder (W-088 ...)" under "**Approved text used, unchanged**". The approved text (`CURRENT-POSITION.md:69`) quotes W-088 only and says nothing about where cells sit.
     - `Obelisk/FixedCells.lean:228-231`: `FixedModelCells`.
     - `Obelisk/DepartureMeasures.lean:17`: "The cylinder is his ruling".
     - `Obelisk/InsideInfluence.lean:31`: same.
   - What W-088's own binding says (`theory/APPROVALS.jsonl`): "Not decided by this ruling: … whether every cell must lie inside the cylinder".
   - The other side: `Obelisk/RightAngleLaw.lean:26-33` says the law is "only a predicate … not a field of any structure, not a requirement on places or cells". It cites Will (relayed): "i don't yet want to impose any rule on whether the cast from expressionspace onto the cone can't land on "nothing"" (ledger `dec-20261110-cast-landing-on-nothing-not-ruled`). It also quotes his "there is no cylinder. there is only the law …" (`dec-20261110-no-cylinder-only-right-angle-law`).
   - Why they clash: `RightAngleLaw.cell_law_iff_inWall` (line 197) proves that for cells the law is exactly `InWall`. So `WallCells.inside_wall` is the right-angle law imposed as a structure field, the thing `RightAngleLaw` says is not done.
   - Needed from Will: whether cells must lie in the cylinder, and whether "there is no cylinder" replaces W-088's wording. The label "his ruling" should be reworded now whatever he decides.

2. **`ConeDynamics` is in the build root but encodes what later rulings took out (register R-8).** Class (b).
   - What it encodes:
     - `Obelisk/ConeDynamics.lean:35-38` and `:47-53`: the `Cell` structure has no height bound ("A cell of the law may leave the slab (`h < 0`)").
     - Every result is about moving cells (`move`, `applyRates`), against W-090's "a fixed place".
     - `:303-308`: `tentGap_adds` is a tent (`shadowOf`) result, against the W-085/W-086 archive.
   - What the header carries: only the angle-test note (lines 9-28). There is no note on fixed places and none on the archive.
   - How it entered the root: on "idk what the problem is here", which the head read as consent (ledger `dec-20261110-conedynamics-build-root`, which says "That reading is the head's").
   - It also bears on finding 3: `RightAngleLaw`'s cylinder needs the cone to stop at height 0, and `ConeDynamics` lets cells go below that.
   - Needed from Will: whether a module whose law leaves the theory's space stays in the root.

3. **`RightAngleLaw`'s title says "the cylinder derived, not assumed", but the derivation rests on two of the agent's readings.** Class (b), with an (a) wording fix.
   - `Obelisk/RightAngleLaw.lean:4` is the title. The readings: `coneSurface` (`:76`) includes the base bound `0 ≤ q.2`, and the across-arm stops at the axis (`:40-44`).
   - The radius-1 bound comes only from the drop needing to land on a cone that ends at height 0. If the cone did not end there, every drop would meet it.
   - So "derived" means derived from the bounded cone plus the agent's readings. The module's own text is careful ("ADDED candidate encoding, adopts nothing"). The title is not.
   - On the brief's wording: the survey brief's "his later statement that the cylinder follows from the right-angle law" is not what the ledger records. His words are "there is no cylinder. there is only the law …", followed by a question ("what are the outer bounds of expressionspace?"). Whether that replaces W-088 is "not stated" (ledger row and `RightAngleLaw.lean:17-18`).

4. **Nothing of the 2026-11-10/11 Lean is in a commit except the five modules of `63f6847` and the root import of `ConeDynamics` (`ce12dcf`).** Class (b): Will says when to commit.
   - Untracked (`git status`): 21 modules (`ConeField`, `ContentLink`, `CylinderModel`, `DepartureMeasures`, `Expressionspace`, `FactSaturation`, `FixedCells`, `GatedSlide`, `InsideInfluence`, `InsideToOutside`, `InteriorDynamics`, `OutsideComplexity`, `PersuasionCoupling`, `PixelNodes`, `RightAngleLaw`, `SignalNoise`, `SlideLaw`, `StaleFactspace`, `TwoPartState`, `VersionCandidates`, `VersionReadings2`) and their 21 `check/` files.
   - Modified: 24 tracked module files.
   - Every review of them reviewed an uncommitted, mostly unhashed version.

5. **`Obelisk/Interior.lean` (header): "Formerly ADDED, now RULED by G33: the common unit for height and distance from the axis" is left as current.** Class (b). TC-036 lists the one-unit sentence for Will's word (`records/runs/20261110-angle-test-out/LEAN-NOTES-RESULTS.md`, "Assumptions"). I list it so it is not lost. It is not a new finding.

### Bookkeeping the head can fix (a)

6. **The repository's own proof check fails: `check_proofs.py` reports 105 errors.** Class (a): its configuration is the head's alone, though landing it on `main` needs Will's word.
   - The checker requires every `Obelisk/*.lean` to be imported by `Obelisk.lean` and listed in its inventory. It reports, for each of the 25 out-of-root modules: "Obelisk.lean does not import X", "No inventory entry", and "Axiom report … is not covered: add … to AXIOM_REPORT_MODULES".
   - It also flags **`ConeDynamics`, which is in the root**: "No inventory entry: Obelisk/ConeDynamics.lean", "No inventory entry: check/ConeDynamicsAxioms.lean", and the report not covered.
   - So the committed `ce12dcf` already fails the check. The "outside the build root" arrangement has no place in the checker.

7. **`theory/proofs/reproduce.sh` has no step for any of the 25 out-of-root modules.** Class (a).
   - The last step is `ConeDynamics` (`reproduce.sh:117-119`).
   - The default `lake build` target is `Obelisk`, which does not import them, so reproduce.sh builds none of these 25 modules and runs none of their axiom reports:
     - `CandidateLawFacts`, `ConeField`, `ContentLink`, `CylinderModel`, `DepartureMeasures`
     - `Expressionspace`, `FactSaturation`, `FixedCells`, `GatedSlide`, `InsideInfluence`
     - `InsideToOutside`, `InteriorDynamics`, `LevelMotionFacts`, `MoveKinds`, `OutsideComplexity`
     - `PersuasionCoupling`, `PixelNodes`, `RightAngleLaw`, `SignalNoise`, `SlideLaw`
     - `StaleFactspace`, `TwoPartState`, `VersionCandidates`, `VersionReadings2`, `WedgeLorentz`
   - Commit `63f6847` says this for its five modules ("none is in reproduce.sh"). The other 20 have no record of it.

8. **`ConeDynamics` has never been independently reviewed, though a commit message says it was.** Class (a).
   - Commit `63f6847`: "Two independent reviews: pass with changes, applied", for five modules including `ConeDynamics`.
   - `records/runs/20261110-fold-in/review.md:146`, under "Not checked": "`ConeDynamics.lean` beyond its use here (`Cell`, `move`, `applyRates`, `witnessCell`)". The same review ran no `lake` (line 5).
   - No other `review.md` reviews it. `20261110-angle-test-out/review.md` and `downstream-review.md` cover only the comment notes, and `20261110-cone-field/review.md` only mentions it.
   - It is a root module written on 2026-11-09 by another agent (`research/handoffs/cone-dynamics-20261109/`).

9. **`Obelisk/ReachInSweep.lean:6-12` (root) carries no note at all, and states the archived W-040 in the present tense.** Class (a); register R-9 says how to mark it is Will's.
   - The text: "Will's ruling W-040 (2026-10-27, "The four") keeps four drawings in play: the tent …".
   - W-040 was archived by W-085/W-086 (TC-032). `CLAIM-MAP.md:561` has the TC-032 note. The module does not.
   - It got no angle-test note either, correctly, since it does not use the test.

10. **Root modules on the drawings carry the angle-test note only, with no archive note (R-9).** Class (a).
    - Modules: `WeekFacts`, `NeverRaisesInstances`, `Heredity`, `CellAdmissibility`, `Wedges`, `Attraction`, `Cells` (hull, shadow and H1 parts) and `ConeDynamics`.
    - A grep for `W-085`/`W-086`/`archiv` in their headers finds nothing. Only `Interior.lean:29` and `CellRules.lean:49-50, 916, 1680` mention the archive.
    - The risk: their W-091 note says that "every tent and sweep result" does "not rest on" the angle test, which a reader can take to mean that the tent results stand as theory.

11. **`Cells.lean:44-49` and `CellRules.lean:43-45` (root) still give the withdrawn 2026-10-22 answers as Will's rulings, with no W-090 note.** Class (a) for the note; (c) for re-encoding, register R-13.
    - The text: "azimuth "Can change"", "Different heights at different moments", "a turned cell is the "same cell"".
    - W-090 withdraws W-024, W-025 and W-026.
    - `Cells.lean:147` `place : Label → M → Place` still lets a cell's place change between moments. `CellRules.lean:49` mentions W-090 only inside the R6 parenthesis.

12. **The R6 notes in `CellRules.lean` say it is open, but the register has closed it, and they put the agent's paraphrase forward as Will's ruling.** Class (a).
    - The open-question notes: `CellRules.lean:49-51`, `:916-917` and `:1680-1682` say "whether R6 still stands is open and is Will's, reconciliation register R-17". But `records/runs/20261110-reconciliation/REGISTER.md:29` records R-17 as "closed as moot", on his "that's just a line in a model. nothing says we can or cant or should or shouldnt measure it." (ledger `dec-20261110-line-from-a-not-a-question`).
    - The paraphrase: `CellRules.lean:719` ("Will's ruling that distance from A is measured change") and `:914` ("Will's ruling that such motion is measured change (R6)") present the agent's wording as his. His words (W-021) are "Well yes L3 will have measurably changed but that's the point", answering a question that used "slide", which he calls "a made up convention".
    - This is the one place where "distance" or "slide" is attributed to him as a ruling.

13. **13 out-of-root modules that move cells have no W-090 note, and `CylinderModel` presents motion laws as the model.** Class (a) for notes.
    - Modules: `CylinderModel`, `Expressionspace`, `GatedSlide`, `InsideInfluence`, `InsideToOutside`, `LevelMotionFacts`, `MoveKinds`, `PersuasionCoupling`, `SignalNoise`, `SlideLaw`, `StaleFactspace`, `VersionCandidates`, `VersionReadings2`.
    - A grep finds `W-090`/"fixed place" only in `ConeField`, `ContentLink`, `FixedCells`, `InteriorDynamics`, `PixelNodes` and `TwoPartState`.
    - The tension: `CylinderModel.lean` "Results" 2 says that "every law keeps every present cell inside", on moving `Cells`. But `FixedCells.lean:624` proves that "The only fixed histories the slide admits never move".

14. **Two carrier notes in the modules are stale.** Class (a).
    - `Expressionspace.lean:45-48` and `DepartureMeasures.lean:19` say W-088 is "in the ledger only; … not yet in `theory/APPROVALS.jsonl`". W-088 is now in `APPROVALS.jsonl` and quoted in `CURRENT-POSITION.md:69` (working tree, uncommitted).
    - `Residual.lean:181, 267` ("Will's fixed cylinder … (G11 candidate)") has no in-file W-088 note. `LEAN.md:33` and `CLAIM-MAP.md:308` have one. The normalization is still a candidate, so this is minor.

15. **Four axiom reports do not cover every declaration.** Class (a), low severity.
    - All 25 out-of-root reports cover every user-written theorem. These four miss definitions or structure fields:
      - `check/CandidateLawFactsAxioms.lean`: 89 prints, all of the module's 89 theorems. It misses 91 definitions, structures and fields (`LawParams`, `LawState`, `lawStep`, `lawRun`, `AdmissibleGate`, `StatedGate`, `e4Params` and so on).
      - `check/LevelMotionFactsAxioms.lean`: misses 10 (`LevelBelow` and its fields, `exitRate`, `exitThreshold`, `highCell`, `secCellP`, `secCellP'`, `secNbP`, `tilt`).
      - `check/StaleFactspaceAxioms.lean`: misses 4 structure fields (`cur`, `held`, `persuaded`, `version`).
      - `check/ExpressionspaceAxioms.lean`: misses 2 (`WallCells.inside_wall`, `WallCells.toCells`).
    - The other 21 reports cover all non-auto-generated declarations.
    - Definitions cannot hide a `sorry` from the theorems that use them (those theorems' reports would show it), so this is about completeness, not soundness.

16. **`theory/formalization/LEAN.md` is stale on which modules exist and how to build them.** Class (a).
    - `:15`: the build path `cd ~/Developer/canonicle/oversight/obelisk/theory` does not exist on this machine.
    - `:26-37`: the §1 "Files" table lists 8 of the 27 root modules (`Core` … `Cells`). There is no row for `Consequences` through `ConeDynamics`.
    - No line says the root excludes 25 modules or names any of them.
    - `:20-24`, "Status (2026-10-11) … no warnings", is dated. The root build now prints 43 distinct linter and deprecation warnings (`Interior`, `Cells`, `CircleSegment`).

17. **`theory/proofs/CLAIM-MAP.md` is stale on the build root.** Class (a).
    - `:7`: "`Obelisk.lean` now imports every module, so `lake build` checks them all" is false for 25 modules.
    - `ConeDynamics`, a root module, has no section in `CLAIM-MAP.md` and no entry in `claim-map.json` (0 mentions in each). That matches finding 6.
    - `:567` ("The interior module's own header distinguishes the ruled core …") predates W-091. The interior core is no longer theory.
    - The many per-module "`reproduce.sh` builds it explicitly" lines are covered by `:7`'s caveat. They are not a separate finding.

### Research or proof work (c)

18. **Two incompatible cell domains are each labelled as encoding Will's rulings.** Class (c).
    - `CylinderModel.ModelCells` = `Expressionspace.WallCells`: moving `Cells` plus the cylinder bound (W-088).
    - `FixedCells.FixedCells` / `FixedModelCells` and `ConeField`: fixed places (W-090).
    - `FixedCells` proves that the motion laws `CylinderModel` checks cannot hold of fixed cells except trivially (`FixedCells.lean:624`).
    - Nothing yet says which domain later work builds on, or carries `CylinderModel`'s results over to `FixedModelCells` (`FixedCells.lean:87-88` gives only the bijection and the cylinder membership).

## Checked and found clean

- **Builds.** Every one of the 52 modules builds. There is no `sorry`, `admit`, `axiom` or `native_decide` anywhere, and every axiom report shows standard axioms only.
- **"fill".** `FixedCells.lean:45-58` quotes his "who ever said fills?" and his own earlier "it's just what fills them" correctly. The second is in `decisions.jsonl` once, and register R-13 records it.
- **"slide".** `SlideLaw.lean:38-40` labels the "slides straight in" picture as the head's wording, with Will's answer "A.". That matches ledger `dec-20261110-move-question-answer-A`.
- **"distance".** `InteriorDynamics`, `RightAngleLaw`, `TwoPartState` and `PixelNodes` avoid it explicitly.
- **Reviews.** Every one of the 25 out-of-root modules has a review on file (the root module `ConeDynamics` does not; finding 8), each "pass with changes":
  - `ConeField`: `cone-field`
  - `ContentLink`, `FactSaturation`, `InsideToOutside`: `inside-to-outside` (`content-review`, `saturation-review`, `review`)
  - `CylinderModel`: `cylinder-invariant`
  - `DepartureMeasures`: `departure-measures`
  - `Expressionspace`: `expressionspace`
  - `FixedCells`: `fixed-cells`
  - `GatedSlide`: `gated-slide`
  - `SlideLaw`: `slide-law`
  - `StaleFactspace`: `stale-factspace`
  - `VersionCandidates`, `VersionReadings2`: `factspace-version-research` (`review`, `review-round2`)
  - `InsideInfluence`, `OutsideComplexity`, `PersuasionCoupling`, `SignalNoise`: `thread-into-lean` (four reviews)
  - `InteriorDynamics`, `PixelNodes`, `TwoPartState`: the three 2026-11-11 folders
  - `RightAngleLaw`: `inventory/right-angle-review`
  - `CandidateLawFacts`, `LevelMotionFacts`, `MoveKinds`, `WedgeLorentz`: `fold-in`, statement fidelity only, no build. My rebuild now covers the build.
  - The 2026-11-10 comment notes: `angle-test-out/downstream-review.md`.

## Not checked

- Whether each review's "changes" were applied. I did not diff the modules against the reviewed versions, which have no hashes.
- Proof terms. I re-derived no statement except reading the `RightAngleLaw` definitions behind finding 3.
- Whether the angle-test notes' rest-or-free lists are right. They come from a static scan, by their own account.
- The `history/` Lean copies.
- Root modules' axiom-report coverage, declaration by declaration. I ran the root reports but compared declarations only for the out-of-root modules.
- The Python package.
- Hermes comments.
- The tracker.

## Counts

- (a) bookkeeping the head can fix: 12 (findings 6-17)
- (b) needs Will's word: 5 (findings 1-5)
- (c) research or proof work: 1 (finding 18)

SURVEY: lean consistency, 18 findings (a 12, b 5, c 1); every module builds, standard axioms only, no sorry; repository proof check fails (105 errors); `records/runs/20261111-session-accounting/SURVEY-lean.md`

# Review: the cylinder as an invariant of the model

Reviewer: Starscream (Sonnet 5.5), 2026-11-10. Session 62d1a55c, no tracker issue (Will's rules for this work do not use the tracker). Reviewed the untracked working copy at base commit ce12dcf; the files are uncommitted, so this review names the version read, not a commit. Agent-written.

## Verdict: pass with changes (0 blocking, 4 non-blocking)

The Lean statements say what their docstrings and RESULTS say. The weakness is wording about L3, plus a few places where the statement is narrower than the prose reads.

## Reproduced

- `lake build Obelisk.CylinderModel`: `Build completed successfully (8951 jobs)`. Warnings seen are in pre-existing modules only.
- `lake env lean check/CylinderModelAxioms.lean`: 57 `#print axioms` lines. Every one reads `[propext, Classical.choice, Quot.sound]`. A filter for any other line returned nothing. The module has 57 declarations by `grep` (theorems, defs, abbrev), so the report covers all of them.
- `grep` for `sorry`, `admit`, `native_decide`, `axiom` in both files: nothing.
- Existing theorem statements are untouched: the module only imports. I did not diff the imported modules, since the brief forbade editing them and `VersionReadings2.lean` was said to be edited by another agent (see "Not checked").

## Findings

### 1. L3 is listed among killed things (non-blocking, should fix; it contradicts Will's correction)

Will's correction (`dec-20261110-l3-unchanged-only-tent-and-envelope-basis`): he said nothing about L3; only the tent and the envelope measurement basis go; "L3 is L3 nothing has changed"; L3, V, the State Law, the residual volume and H1 stay.

- `CylinderModel.lean:33-41`: under the heading "Work Will has killed", the module says it "proves and restates nothing about ... L3 or H1 read as a gap". The statement "nothing proved about L3" is true. Putting L3 under the killed heading makes it read as killed.
- `RESULTS.md:9`: same, inside the "Killed by Will" bullet.
- `RESULTS.md:87`: "It says nothing about drawn regions, volumes, gaps, L3 or H1 as a gap (killed work)." The parenthesis reads as covering L3.
- The wording never says L3 is withdrawn, so this is not the stronger error. It does leave the reader free to infer it. Fix: say "L3 is untouched by this work (his correction: L3 is unchanged)" outside the killed list, and quote the correction, which is not quoted anywhere in the module, brief or RESULTS. Neither is his second ruling ("no i mean kill it entirely. archive it...") though only the first is cited as "killed".
- The brief (`brief.md:17`) instructed the agent to drop "L3 ≥ 0" and treat L3 as part of the killed work. The mistaken framing came from the head's relay, not from the prover. The brief itself should carry the correction.

### 2. "Present cell" versus "every label" (non-blocking, wording)

`ModelCells` is `WallCells`, whose field `inside_wall` (`Expressionspace.lean:96`) bounds `axisDist ≤ 1` for every label at every moment, present or not. RESULTS and the header describe the domain as "every present cell". RESULTS row 1 and `ModelCells.toPoint_mem_cylinder` do say "present or not", so the table is accurate. The law theorems (`slide_inWall` and the rest) conclude only for present cells. A run that satisfies a law and starts inside therefore keeps its present cells inside, but nothing proves it is a `ModelCells`: absent labels may sit anywhere. `runModel` and `tRunModel` close the gap only for the constructed runs, by parking absent labels at `restCell`. So "the law keeps the cylinder" holds for present cells; "the law keeps the model's domain" is shown only for the constructed runs. Say so in RESULTS section 2.

### 3. `agents_inWall` hypothesis is stated at moment 0 only (non-blocking, wording)

`hsole` (`CylinderModel.lean:228`) asks for one mover per present cell at moment 0. The proof carries this to every moment through `present_eq` and the fixed `moves` map (`CylinderModel.lean:233`). RESULTS says "every present cell has exactly one mover". That is the same thing here, since `moves` is static and presence is constant, but the proof depends on both facts. A one-line note would be enough.

### 4. Counterexamples are genuine, with two caveats (non-blocking)

- `aim_can_leave` (`:310-323`): a genuine run. It is `FollowsAim` with rate 1, from `basePlace 0` (inside, `basePlace_inWall`), present at 0, and its cell is outside at moment 1 (`downPl_not_inWall`). It does depend on `MoveKinds.downPl`, which RESULTS line 74 itself places in the killed drawing work. It is used only as an outside place, as RESULTS says; confirmed.
- `agents_can_leave` (`:343-347`): genuine but vacuous in the law's terms. `leaveCells` satisfies `FollowsAgents` only because `cf_not_solely` says no agent solely moves the cell, so the clause never fires. It shows silence of the definition, which the docstring says. RESULTS row "Agents, a cell with two movers: can leave" is accurate, with the caveat that the "run" is any path at all.
- `rankTop_hMv_can_leave` (`:351-360`): genuine from the inside start `basePlace 0` holding version 0. `rankTop_hMv_leaves` is stated for version 0 only, which matches RESULTS ("any present cell holding version 0").
- No bad input passed: `outPlace_not_inWall` (`:149`) shows the outward move leaves from every cell; `witnessPlace_not_inWall` (`:461`) shows the old witness is outside. Both have real proofs (`axisDist_pos`, `2 ≤ 1` false).

## Checked, no finding

- Hypotheses of the "keeps" theorems match RESULTS: targets inside (`target_inWall`, `aim_inWall`, `prevail_inWall`, `dormant_inWall`), one mover (`agents_inWall`), move map inside (`rankTop_inWall`); none for slide, gated, cone rule, strength, nothing, constraint. All quantify over `∀ n, ∀ l ∈ C.present n` with `h0` an inside start at moment 0.
- `unpersuadable_not_invariant_inWall` (`:466-483`) is a real re-proof: model cells, inside start `basePlace 0`, departure strictly drops, place changes. `exists_gated_model_run` supplies the cells.
- Witness audit: `restCell` (distance 1), `basePlace` (3/4), `wQ` (3/5), `cfLow` (3/4), `cP` (1) bounds hold by `norm_num`/`le_rfl`; `cfRun_inWall` and `cRun_inWall` are inductions with inside steps, not just the start. `twoCellsModel` is genuine.
- Header (`:13-31`) says the cylinder bound is his ruling, and every other definition ADDED and adopting nothing. The `InWall` choice is flagged as the agent's. Both open questions are left open: surface (`:24-30`) and whether more than cells is confined (`:30-31`). Nothing about drawings, volumes, gaps or L3 is proved. His cylinder quote is verbatim (matches the ledger evidence quote); the tent quote is verbatim.
- The cylinder is `Obelisk.cylinder` (`Geometry.lean:182`: `0 ≤ z ≤ 1`, `‖x‖ ≤ 1`); `toPoint_mem_cylinder` goes through `exprRegion_subset_cylinder` (`Expressionspace.lean:132`) and is a real statement.
- No application leakage. No simulation assumption promoted. No adoption language: the module says it adopts nothing, and RESULTS says "Nothing committed. No independent review yet".

## Not checked

- Imported modules other than their statements as used (no diff against earlier versions); `VersionReadings2.lean` was edited by another agent during the work, and I built whatever is on disk, not the SHA-256 RESULTS cites.
- The SHA-256 values in RESULTS (not recomputed).
- That the pre-ruling picture in RESULTS (the floor, the cone's side) matches Will's geometry; I read the numbers only.
- That a ruling of "invariant" means a hypothesis on cells rather than a property each law must establish; the module implements the first and audits the second, which is a sensible split but is the agent's reading.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The untracked working tree over `ce12dcf`. The fixes are in `RESULTS.md`, in `brief.md` and in `CylinderModel.lean`, first committed in `6dc5ee22`. The cylinder itself was later taken out of the model (W-092), which does not change what is rechecked here.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. L3 listed among the killed things | closed | `CylinderModel.lean` lines 74–76, and `RESULTS.md` line 10, carry "Not killed: L3, V, the State Law and H1 are unchanged", with W-087 quoted in full. `RESULTS.md` line 88 says L3 is "unchanged and simply outside this module's scope". `brief.md` line 19 carries the correction. |
| 2. Present cells versus every label | closed | `RESULTS.md` §2 (line 33): the laws conclude for present cells only, and only `runModel` and `tRunModel` are shown to be `ModelCells`. |
| 3. One mover per cell at moment 0 | closed | `RESULTS.md` row "Agents, reading (A)": the one-mover hypothesis is stated at moment 0 and carried forward by `present_eq` and the fixed `moves` map. |
| 4. Counterexample caveats | closed | RESULTS row "Agents, a cell with two movers": "a silence of the definition … any path at all satisfies it". `downPl` is described as "used only as a place outside the wall". |

RECHECK: 0 open

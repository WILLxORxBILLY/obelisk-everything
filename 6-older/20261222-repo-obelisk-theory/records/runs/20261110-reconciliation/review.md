# Review: reconciliation register (tracker #123)

Agent-written 2026-11-11 by starscream (independent reviewer; not the owner). Nothing adopted, nothing committed, no tracker write, no Lean build (another agent was building).

## Version reviewed

Working tree on top of `6dc5ee2`, uncommitted, pinned by sha256 because the lead asked for the working tree (my standing rule is to review a commit; this verdict holds only for these hashes):

- `REGISTER.md` `87aab2739957139f47f309c511b819309be70dcc1addbd2a12a121e4c0cf41dc` (tracked, modified)
- `LEAN-SIDE.md` `4aa0ab2befe922de91a84e097882b6881291f3bed0e873f8be6eac15e3d4bd1e` (tracked, modified)
- `brief.md` `528e7c2ec12142f8f5e81ce9e67975d600d38558a1b5adf6db56ce92128a2e6d` (untracked; read as context only, not reviewed as a deliverable)

## Verdict: pass with changes (8 findings)

No quotation of Will in the register is misattributed, and the Settled rows are copied verbatim from `HEAD`. But the open table has not been brought up to date with the 2026-11-11 rulings: W-094 answers R-2 and R-3, W-093 / TC-038 answer R-7, and W-092 makes R-16's reference to W-088 stale.

## Findings, by severity

1. **Medium. R-2 and R-3 contradict W-094** (`REGISTER.md:14`, `:15`). Both rows still say "held with R-1". Each then adds Will's "do nothing with them". His full sentence (W-094, verbatim) ends "idk why you even brought them up if there are no conflicts". W-094's binding is: lines 71 and 75 "stay exactly as they are, with no note". The register lists them as open conflicts, and his word on exactly these lines says there is nothing to settle. *Fix:* move R-2 and R-3 to Settled with "W-094 (no change)". The one thing still open is what L3 is read from, so carry that as part of R-1, which stays held.
2. **Medium. R-7 is stale against W-093 / TC-038** (`REGISTER.md:17`). Side 1 says CP 59, 65, 71 and 283 "still say expression(s)", and the status is "open; wording". TC-038, applied in the working tree, put "expressions" back at CP 27 and 31 on W-093. `TC-038-a-cell-is-one-fixed-spot.md:123` says "R-7 is answered in the direction of "expression"", and `records/runs/20261111-cell-pixel-expression/DOWNSTREAM.md:83` says the same. *Fix:* cite W-093 and TC-038 in R-7. Either move it to Settled, or narrow it to what is left (the Lean names `Expression` and `exprInterior`).
3. **Medium-low. R-16 treats W-088 as live** (`REGISTER.md:23`). It says "under W-088 the model's region may be the cylinder". W-092 ("No cylinder. No need for it", TC-037) replaced W-088. *Fix:* cut that clause, or add "(W-088, replaced by W-092)".
4. **Low. The source line overstates how current LEAN-SIDE is** (`REGISTER.md:7`). "90 sentence groups, 56 agree" is the right count of `LEAN-SIDE.md` §4 (I recounted: 90 rows, 56 under "agrees"). But LEAN-SIDE read the approved text with only TC-032 to TC-034 applied (`LEAN-SIDE.md:5`). Its rows 7 (CP 25), 22 (CP 65, archived by TC-036) and 24 (CP 69, W-088 "this is the model") predate TC-035 to TC-038. "(to be merged when verified)" is also stale, since the S-items are merged. *Fix:* add "snapshot of 2026-11-10, before TC-035 to TC-038", and delete the merge clause.
5. **Low. R-8 and the inventory disagree on the 2026-11-09 level motion** (`REGISTER.md:18`; `records/runs/20261110-inventory/MERGED.md:12`). The register has "open, to put to Will". MERGED §1 has it "thrown out" by W-090. *Fix:* say in R-8 that the motion falls under W-090, and that only whether `ConeDynamics` stays in the build root is his.
6. **Low. R-9 and R-12 describe a state that has since changed** (`REGISTER.md:19`, `:21`). R-9 says the listed root modules "carry no archive note". `Interior.lean:29-30` now notes the archiving (TC-032), `CellRules.lean:50`, `:916` and `:1680` carry archive notes, and nine of the eleven modules carry TC-036 notes (`ReachInSweep` has none). Both halves of R-12 are done: `formalization/STATUS.md:8` carries an "Overtaken 2026-11-10" note, and the W-016 Lean comments TC-034:62 held are gone (only the range citation at `Cells.lean:45` remains). *Fix:* reword R-9 to name the modules that still lack a TC-032 note, and move R-12 to Settled.
7. **Low. R-10's line references have drifted** (`REGISTER.md:44`, both the status cell and the "Settled by" cell). `WHERE-EVERYTHING-STANDS.md:104` is now `:106`, and `CONNECTIONS.md:60` is now `:62`. I checked that the dated corrections are there. *Fix:* cite the new lines, or cite by the note's text.
8. **Low. Bookkeeping:**
   - `REGISTER.md:5` says "Items R-1 to R-9 are this session's", but the items run to R-17.
   - `:42-43` (R-4, R-5) give W-092 / TC-037 as the settling authority without saying that they, W-093, W-094 and TC-038 are uncommitted. R-13's row does say this of its own authority.
   - `:51` reads "Note note".

   *Fix:* correct the three.

## What I checked

- **Every double-quoted phrase attributed to Will** in REGISTER.md and in brief.md, scripted and then by hand, against `research/history/decisions.jsonl` and `theory/APPROVALS.jsonl`. All of his are there verbatim, modulo line breaks: R-1 (S45's "if the space has shrunk…", "no. no signed change…", the L3 hold), R-6 and R-7 (the charge / misnomer / reflection quote), R-13, R-15, R-17, S-1, S-2, and W-085 to W-094. None is Gemini's or an agent's text presented as his. The quotations of the approved text at CP 15, 35, 75, 126, 130 and 138 match `theory/CURRENT-POSITION.md`. The CP 65 and 91 text (R-14) is no longer in the file, which the row discloses (TC-036).
- **Every ledger id and W-key cited** exists.
- **Every Lean name in the register** exists in the module named: `WindowData.L3` (`StateLaw.lean:116`), `H1_SurfaceAsymptoticLimit` (`Core.lean:122`), `Geometry.lean:182` (cylinder docstring, now carrying a TC-037 note), `interior_two_routes_cell_dir`, `distA`, `halfWidth`, `irvL_eq_irv`, `cdirMonotone_not_strictly_radial`, `sector_gap_towardA_lt`, `CylinderModel.ModelCells`, `ConeField.pairGen`. The build root imports 27 modules, and 25 modules sit outside the root, which matches R-11's corrected count.
- **The Settled table.** By script against `git show HEAD:…/REGISTER.md`, R-4, R-5, R-10, R-13, R-15 and R-17 are verbatim plus one column. W-090 and TC-035 are in `6dc5ee2`, as R-13 says.
- **S-1, S-2 and the strikes** against `SEAMS-VERIFIED.md` in the notes folder: 2 kept (A1+B3, A3+B2), 7 struck (A2, A4, A5, A6, B1, B4, B5). They match.
- **The three ids.** The transcript `cee128fc-….jsonl` exists, the notes folder exists with exactly the eight files listed, and `local_32401ea9` matches W-090's input field.
- **Adversarial case.** I looked for Gemini-forwarded text recorded as his (R-10). `TRANSCRIPT.md` 4318-4360 lie inside an assistant turn that begins at line 4310, so the correction is right.

## What I did not check

- No Lean build or axiom run (as instructed). I did not check that the theorems' statements say what the prose says.
- I did not reread LEAN-SIDE's 90 rows against the Lean; I only recounted its summary.
- I did not check R-8's claims about `ConeDynamics` heights, or R-11's "none is connected to a theory sentence".
- I did not check the tracker itself: I have no tracker access, and #132 and #123 are taken as given.

REVIEW #123: pass with changes (8 findings)

## Fixes applied (2026-11-11, agent-written)

Agent-written 2026-11-11 by the Claude Code session `62d1a55c` (seal), a subagent applying this review on the lead's brief. Dated notes labelled agent-written; historical text kept, with corrections added beside it rather than deleted. Nothing committed, no tracker write. All in `REGISTER.md`.

1. R-2 and R-3: removed from the open table and added to Settled, copied as they stood, with "W-094 (no change)" and his W-094 sentence verbatim; what L3 is read from is carried as a note on R-1, which stays held.
2. R-7: dated note citing W-093 ("1st") and TC-038, quoting TC-038:123; narrowed to what is left (the Lean names `Expression`, `exprInterior` and the rest of TC-038's lines). Left in the open table.
3. R-16: "(W-088 replaced by W-092, "No cylinder. No need for it", TC-037)" added to the W-088 clause.
4. Source line: correction note that `LEAN-SIDE.md` is a 2026-11-10 snapshot before TC-035 to TC-038, naming rows 7, 22 and 24, and that "to be merged when verified" is overtaken.
5. R-8: note that the level motion falls under W-090 and that only `ConeDynamics`'s place in the build root is his.
6. R-9: note naming what now carries archive notes and the nine modules still without a TC-032 note (checked by grep on 2026-11-11). R-12: moved to Settled as done, citing `formalization/STATUS.md:8` and `Cells.lean:45`.
7. R-10: note giving the current lines, `WHERE-EVERYTHING-STANDS.md:106` and `CONNECTIONS.md:62` (checked), with the note's text.
8. Correction to "R-1 to R-9" (they run to R-17); notes on R-4 and R-5 that W-092 to W-094, TC-037 and TC-038 are uncommitted; "Note note" corrected to "Note".


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The working tree over `6dc5ee2`, pinned by sha256. The fixes are in `de2e8b1a` (seal), as the "Fixes applied" section above says.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. R-2, R-3 against W-094 | closed | Both are in Settled (`REGISTER.md` lines 45–46) with "W-094 (no change)" and his sentence verbatim. What L3 is read from is carried under R-1. |
| 2. R-7 stale | closed | Line 15 cites W-093 and TC-038 and is narrowed to the Lean names. |
| 3. R-16 treats W-088 as live | closed | Line 20: "(W-088 replaced by W-092, …)". |
| 4. Source line | closed | Line 7: "a snapshot of 2026-11-10, … before TC-035 to TC-038", and the merge clause is overtaken. |
| 5. R-8 against the inventory | closed | Line 16: "the motion falls with today's motion laws" under W-090. |
| 6. R-9, R-12 | closed | The R-9 note names the modules with and without TC-032 notes. R-12 is moved to Settled (line 47). |
| 7. R-10 line drift | closed | Line 41 cites `WHERE-EVERYTHING-STANDS.md:106`. |
| 8. Bookkeeping | closed | "the R-items run to R-17" (line 5). The uncommitted notes are on R-4 and R-5. "Note note" has 0 hits. |

RECHECK: 0 open

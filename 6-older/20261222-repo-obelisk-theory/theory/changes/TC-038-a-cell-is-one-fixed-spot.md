# TC-038 A cell is one fixed spot; expression is what sits in the space

```text
id: TC-038
status: applied
from: [TC-020, TC-026, TC-029, TC-035]
touches: [CURRENT-POSITION.md lines 23 (his words added), 25 (words removed), 27 (one word), 31 (one word); history/CURRENT-POSITION-superseded.md (appended block); CLAIMS.jsonl CL-005 key re-pinned]
level: core
ruling: W-093 (Will, 2026-11-11, typed in the Claude Code session 62d1a55c), verbatim below
tracker: #136
```

*Note (2026-11-11, agent-written, seal, final verification F10): the draft sections below give the re-pin keys of the five-line draft (CL-005 `448ef96f3a4524cb`, CL-022 `df51c3cb69f888fa`). As applied (four lines), only CL-005 was re-pinned, to `1efd2fad98494d66`, the key the builder computes for the applied line 23; CL-022 was not touched. The statement check went from 64 to 62 differences.*

**Applied 2026-11-11 by the Claude Code session `62d1a55c` (agent wording)** on Will's words "i dont really care that much about your wording lines. those are fine." (ledger `dec-20261111-wording-lines-fine-get-to-substance`), read by the session as his word to apply; reversible by his "undo". Applied as revised below: lines 23, 25, 27, 31 only. The "Findings first" and options sections below are the draft as reviewed and describe the five-line version; the revision note governs.

**Revised 2026-11-11 by the head after review (`review.md`, pass with changes; agent wording).** Line 23 now keeps W-018's quotation whole and only adds his words of W-093 before it (nothing on line 23 is archived; W-018 stays as the record of what he said then). Line 61 is left unchanged: rewording it would put the only new agent word into the text, and what compatibility is now is open research (MUST-DO item 23). Lines changed: 23 (his words added), 25, 27, 31. The settlements in `SETTLEMENTS.md` are the head's proposals, put to Will with the apply question, not decisions. Line 27 now reads "expressions may sit" beside "cell domain" and "occupant"; read with W-093, the occupant is what sits. At apply time CL-005's key (line 23) is re-pinned; CL-022 (line 61) is not affected.

**Applied** (status: applied; see the frontmatter above and the index row in `theory/changes/README.md`; not yet committed at the time of this note). Note agent-written 2026-11-11 by the Claude Code session `62d1a55c` at the seal, tracker #132: the draft paragraph below, which says "Nothing applied", is kept as written.

*Note (2026-11-13, agent-written by alpha-trion for the Claude Code session `b7231f99` (head), tracker #211, from the recheck in `records/runs/20261111-cell-pixel-expression/review.md`, finding 4):* On line 23 the first two quotations are statements, not rulings (ledger `dec-20261110-expression-sits-cell-is-unit`, `dec-20261111-pixel-voxel-cell-canvas`); W-093 is "1st". This note changes no line of `CURRENT-POSITION.md`: a note on line 23 itself would be theory text and needs Will's word.

Draft, agent-written 2026-11-11 by an Opus 5.5 drafter for the Claude Code session `62d1a55c` (lead), in `records/runs/20261111-cell-pixel-expression/`, tracker #136. Nothing applied, nothing committed. When applied, this file becomes `theory/changes/TC-038-a-cell-is-one-fixed-spot.md` and gets an index row in `theory/changes/README.md` (a TC file missing from the index fails `claims_register.py check`); its `status` becomes `applied`. Every sentence in this record is agent wording except where Will's words are quoted, and those are copied from `research/history/decisions.jsonl` or `theory/APPROVALS.jsonl`, or, for the question he answered, from the session transcript.

## Findings first

1. Five lines of the approved text change (23, 25, 27, 31, 61); 293 lines before and after; no line number changes. Only one new sentence is the session's: the attribution of the question that his "1st" answers, on line 23. Three of the other four changes put back the word of the earlier approval that TC-020 replaced ("expressions" at line 27, from S49; "expressions" at line 31, from S54; and on line 25 TC-020's words "both what persists and what is placed; it is" are removed without replacement). Line 61 is the one rewording with a new word: "An expression" for "A cell", where the earlier approved word was "Content".
2. Twelve items on nine other lines read either way and are left as they are for his word (`LINE-TABLE.md`): the most consequential is the agent definition (line 35), which he chose in the form "moves cells"; W-054's own binding says "cells" stood there for "content and expression as the things worked on".
3. Applying needs two re-pins in the same step: the register rows CL-005 (line 23) and CL-022 (line 61) have match keys pinned to the whole line, and without the re-pin the statement check stops at INCOMPLETE. With them, the check goes from 64 to 62 differences: the S54 state row CL-193 matches its line again (`DOWNSTREAM.md` §3).
4. Outside the approved text, the ontology (`Cell`: "The fundamental unit placed in the geometry"; `Expression`: superseded, "Kept as history"), THEORY.md lines 20, 47 and 53, SIGNATURE Σ-S9, SYNTAX line 14 and five Lean module headers in the build root still say the cell is what is placed and expression is gone; the Lean `Cells` structure places a label at a point per moment, which under W-093 is closer to an expression at a spot than to a cell (`DOWNSTREAM.md` §1–2).

## Context

On 2026-10-22 Will said: "expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units." (W-018). TC-020 carried it into the text as a cell that is "both what persists and what is placed", and renamed "expressions" to "cells" where the text said what sits on the surface (line 27) and what a configuration is (line 31). W-018's recorded scope says "'Expression' survives only in historical quotations and unrenamed Lean identifiers."

On 2026-11-10 he said a cell is "a fixed place" (W-090, TC-035), and later the same day corrected the session: "i'm pretty sure that expression is still the word for what sits in the space. "cell" is the unit of space." (ledger `dec-20261110-expression-sits-cell-is-unit`). He also made three statements, not rulings: calling cells fixed is, "in the physics sense", a coordinate transformation (`dec-20261110-fixed-is-coordinate-transformation`); what the coordinates "fundamentally represent is gradients of energy" (`dec-20261110-coordinates-represent-gradients-of-energy`); cells are to be thought of "in terms of the state of their expression" (`dec-20261110-state-of-expression-not-ruling`); and, as recorded in the reconciliation register (R-7), that "content" "was always a misnomer".

On 2026-11-11, asked whether the wording change should use "pixel", he asked "Did you decide pixel isn’t very good?" and then said: "Pixel/voxel sounds good. We don’t have to strike cell altogether… just needs to be understood that cell is essentially the fixed canvas right?" (`dec-20261111-pixel-voxel-cell-canvas`). The session answered with two readings and asked: "Which do you mean: each cell is one fixed spot, the same as a pixel or voxel, or "cell" is the whole canvas?" He answered "1st" (`dec-20261111-cell-is-one-fixed-spot`). That is W-093.

The session's message before the question also said "Expression is what sits at each spot and changes: its state, its charge, its magnitude." Those are the session's words, not his. In particular "changes" is not his: this record does not put into the text that expression changes between moments.

### The picture, before and after

Draw the cone with A at its top point, and around it a fine grid of little boxes filling the space outside the cone, below A's level, like the pixels of a screen but in three dimensions (voxels). Somewhere out in that grid, one box is lit.

- **Before**, the text said the box and the light were the same thing: the cell was "both what persists and what is placed", the cells were what "may sit exactly on the surface", and a configuration was "the cells present at the moment, each at its position". It quoted Will dropping the word "expression" altogether.
- **After**, the boxes are the cells: each box is one fixed spot, a pixel or voxel, and the grid of all of them is the canvas. The light in a box is the expression: the word for what sits in the space. So what may sit exactly on the surface is expressions; a configuration is the expressions present at the moment, each at its position; and the thing that is compatible with A when it can be placed in A's space is an expression, since a box is already part of A's space. Nothing here says how bright the light is, whether it changes, or whether two lights can share a box.

## Routing evidence

Read before drafting:

- `theory/CURRENT-POSITION.md` in the working tree (293 lines, sha256 `95cdcd1ffafbf7334801e39c24a7ad3fc8b16d28ed0596c122426a0f4258750e`; `6dc5ee2` with TC-037 applied, uncommitted). Every line with "cell", "expression", "content", "occupant" or "placed" is in `LINE-TABLE.md` with its disposition (found by script).
- `theory/APPROVALS.jsonl`: W-018 (verbatim and scope), W-020, W-050, W-054 (its binding: "cells in place of content and expression as the things worked on"), W-090 to W-092 (house form; last order 2480). W-093 occurs nowhere in the repository; TC-038 occurs only in the ledger row that names it as open work.
- `theory/current-source/s53/CURRENT-POSITION.md` lines 27 and 61 (S49's "expressions may sit exactly on the surface"; S51's "Content is compatible with A ..."); `theory/history/CURRENT-POSITION-superseded.md` (838 lines, sha256 `1c6e8254b6d9aa01…`): the TC-029 entries for lines 25, 27, 31 and 61 record the TC-020 renames ("expressions" before TC-020).
- `theory/changes/TC-020`, `TC-026`, `TC-035`, `TC-036`, `TC-037`, `TEMPLATE.md`, `README.md`; `records/runs/20261110-angle-test-out/` (TC-036's draft files, house form).
- Ledger rows named in Context; the session transcript for the exact question and the readings put to him.
- `theory/CLAIMS.jsonl` and `.github/scripts/claims_register.py` (`match_key`, `clean_statement`, the refusal guard), run on scratch copies (`DOWNSTREAM.md` §3).

## The change

| line | what moves | what is added or reworded | why |
|---|---|---|---|
| 23 | his words of W-018 before its last sentence: `expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too.` | **his words**, at the start of the line: the two statements and "1st", with `[W-093]`; **the session's**: `Asked "..." (the session's question),` before "1st". His last W-018 sentence stays, re-quoted (`Will: "it's "cells" and those are the fundamental units."`), with `The cell is the one unit; expression and content are no longer units. [W-018]` | "we'll just ditch expression altogether" is what W-093 reverses; "1st" cannot be read without the question, and "cell is essentially the fixed canvas" alone reads the other way |
| 25 | `both what persists and what is placed; it is` | nothing; the sentence now reads `A cell is located at a point outside the cone ...` (**for his word**: the sentence is re-formed by removal) | TC-020's rendering that makes the cell the occupant ("what is placed") |
| 27 | `cells` (in `- cells may sit exactly on the surface`) | `expressions` (S49's approved word) (**for his word**) | "sit" is his word for what expression does |
| 31 | `cells` (in `Configuration (the cells present at the moment, ...)`) | `expressions` (S54's approved word) (**for his word**) | a spot of space is not "present at a moment"; what sits is |
| 61 | `A cell` (in `A cell is compatible with A when it can be placed in A's space at all.`) | `An expression` (**for his word**; the earlier approved word was "Content", which no ruling restores) | a cell is a spot of A's space, so it is not "placed in" it |

Counts: **5 lines change; 1 line gains his words; 2 lines lose words (23, 25); 4 words or phrases replaced (lines 23's attribution, 27, 31, 61), each marked for his word; 0 sentences of his reworded; no line number changes.** The file stays at 293 lines. The words "fills", "charge" and "changes" (of expression) do not appear in anything added.

### For his word (rewordings and the items left as they are)

The rewordings, each kept small and each undoable by putting the old line back from the history block:

1. Line 23: the question quoted beside "1st", labelled as the session's.
2. Line 25: "both what persists and what is placed; it is" removed; "what persists" goes with "what is placed", so nothing now says what persists.
3. Line 27: "cells may sit" becomes "expressions may sit".
4. Line 31: "the cells present at the moment" becomes "the expressions present at the moment".
5. Line 61: "A cell is compatible" becomes "An expression is compatible".

Left as they are, each with both readings in `LINE-TABLE.md`: whether W-018 is superseded only in "ditch expression altogether" or wholly (line 23), and whether "The cell is the one unit; expression and content are no longer units." stays (line 23); "one point per moment at which it is present" (line 25); "not an occupant" and "the occupant domain" (lines 27, 273); the agent definition "moves cells" and "whether it has a cell counterpart" (lines 35, 37); "the cell's departure" against S49's "the expression's departure" (line 49); "the cell's current height" (line 61); "cell identity across records" (line 102); "two cells at one point ("unclear")" (line 273); "how cells move" (line 275).

## New prediction

None. No reading, gap, departure or proved statement changes. The text stops saying that a cell is what is placed or what sits, and says again that expression is.

## Options

1. **Apply as drafted** (recommended): the five lines as in `CURRENT-POSITION.PROPOSED.md`; the twelve listed items stay until he speaks; in the same step, the register rows CL-005 and CL-022 are re-pinned (bookkeeping) and TC-038 gets its index row.
2. As 1, but W-018 superseded wholly: line 23 holds only his words of W-093, ending at `[W-093]`; the rest of W-018's quotation and the sentence "The cell is the one unit; expression and content are no longer units." move too. CL-005's statement then leaves the text, and the row retires in a rebuild instead of being re-pinned (W-018's `rules_on` must then be answered, or the check stays INCOMPLETE).
3. As 1, but no session wording on line 23: his two statements only, "1st" and the question staying in the approval row. The session advises against it: "cell is essentially the fixed canvas" read alone says the cell is the whole canvas, the reading he did not choose.
4. As 1, but line 61's sentence kept as it is (read as: a cell is in A's space at all) or archived whole, instead of reworded.

## Recommendation

Option 1. It puts his words in the text where the old unit ruling stood, takes out only the words that make the cell the thing that sits, puts back the approved word wherever one exists, and leaves every sentence whose conflict is a reading to him.

## Will's ruling (verbatim)

- 2026-11-10, typed in session `62d1a55c`: "i'm pretty sure that expression is still the word for what sits in the space. "cell" is the unit of space."
- 2026-11-11, typed in session `62d1a55c`: "Did you decide pixel isn’t very good?", then "Pixel/voxel sounds good. We don’t have to strike cell altogether… just needs to be understood that cell is essentially the fixed canvas right?"
- 2026-11-11, typed in session `62d1a55c`, answering the session's question "Which do you mean: each cell is one fixed spot, the same as a pixel or voxel, or "cell" is the whole canvas?" (the session's wording; its first reading was "Each cell is one fixed spot on the canvas, the same thing as a pixel or voxel. "Cell" and "pixel" are then two names for one unit, and "the canvas" is all of them together."): **"1st"** (W-093).

W-093 is the next free key after W-092 (TC-037), order 2490. Its row, with the session's binding and scope marked as the session's, is in `APPROVALS-DRAFT.jsonl`. W-018's row stays as the record that he said it.

## What this record does not touch

L3, V, the State Law and H1 (tracker #138, #139); activation and L2 (lines 108–122); the residual space and the state space (lines 71, 283; tracker #141); the cone, its surface, departure, height, direction, A as the apex; W-090's words on line 25; his statements on coordinate transformation, energy gradients and the state of expression; every other section. *Note 2026-11-13 (agent-written; an alpha-trion subagent of the head session `b7231f99`, tracker #212), tracker #152:* his words on coordinate transformation are now in the approved text, as line 27, beside line 25's "a fixed place" (W-101, TC-042); his statements on energy gradients and on the state of expression stay statements.

## What stays open

- The twelve items listed for his word.
- Whether expression changes between moments, and what about it changes (the session's "and changes" is not his).
- Whether at most one expression sits at a cell; cell (pixel, voxel) size.
- What an agent moves, now that cells are fixed spots (W-054; R-13).
- Whether "voxel" should stand in the text beside "pixel" (the model has three axes; his words say "Pixel/voxel").
- The carriers, the ontology, the register rows and the Lean headers that still say the cell is what is placed or that expression is gone (`DOWNSTREAM.md`): a later step.

## Consequences

- **Carrier.** `theory/CURRENT-POSITION.md`: 5 lines change; 293 lines before and after; no line number changes. Proposed text in `CURRENT-POSITION.PROPOSED.md` (sha256 `52ba074e0ac2ab5ecb62a8135f98d2170a07c54bdaf16027f1ca861229b30552`), diff in `CURRENT-POSITION.diff` (`git apply --check` passes against the working tree).
- **History.** The block in `SUPERSEDED-ADDITIONS.md` (5 entries, one per changed line, each with the line as it stood) is appended to `theory/history/CURRENT-POSITION-superseded.md`. Earlier entries that cite W-018 are history and are not edited.
- **Approvals.** One row, W-093.
- **Register.** Re-pin CL-005 `key` to `448ef96f3a4524cb` and CL-022 `key` to `df51c3cb69f888fa`; then the statement check reports 62 differences (from 64), CL-193 no longer gone; `--citations` passes. Snapshot pins in `check_all.py` and `test_claims_register.py` need re-pinning (they are already off before this change).
- **Ledger.** `dec-20261111-cell-is-one-fixed-spot` names TC-038 as its open work; on application its disposition and `current_paths` follow, with those of `dec-20261110-expression-sits-cell-is-unit` and `dec-20261111-pixel-voxel-cell-canvas`.
- **Reconciliation.** R-7 is answered in the direction of "expression"; R-13 is not answered (`DOWNSTREAM.md` §4).

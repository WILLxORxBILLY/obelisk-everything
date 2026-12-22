# TC-047 The formal companion pages state the current model; their history moves out of the way

```text
id: TC-047
status: applied
from: [TC-045]
touches: [formalization/GAPS.md; formalization/ONTOLOGY.json; formalization/ONTOLOGY.md; formalization/TRACE.md; formalization/SIGNATURE.md; formalization/SYNTAX.md; formalization/REVIEW.md; formalization/STATUS.md; history/FORMAL-PAGES-history-20261114.md (new); changes/README.md (index row); the files make pins regenerates]
level: carrier
ruling: none new. The pages restate the approved text, each restated line following the approved line quoted beside it; the job was done on Will's typed direction of 2026-11-14, ledger dec-20261114-b7231f99-msg-9637: "we need the whole repo to be on the same page and not regressive and entropic", which approves no wording. That no wording is put to him is the head session's reading of his message of the same day (ledger dec-20261114-b7231f99-msg-8360), agent-written; it is not in W-105's approvals row; tracker #233
```

**Applied 2026-11-14.** Agent-written by an alpha-trion subagent of the head session `b7231f99` (tracker #233). **The approved text is unchanged**: `theory/CURRENT-POSITION.md`, `theory/APPROVALS.jsonl` and `theory/claims-bindings.json` are untouched, and no approval row is added. This record changes eight companion pages so that each states the current model, with the passages of ended pictures moved, word for word, into one history file. No claim is added, no law is chosen and nothing is given a meaning; every sentence written into a current page restates a line of the approved text or says, in its words, that something is open. Will was asked nothing. RULES.md, LEAN.md, THEORY.md and current.md are other jobs' files and are not touched here (tracker #224 part B writes TC-046 and W-106 for RULES.md and THEORY.md).

## The picture, before and after

Cut the cone through its centre line: A at the top, the 45° side running to the rim, the cells on a fixed grid outside it.

- **Before.** The eight pages already said, here and there, that a cell is the same point at every moment, that expression is what sits at a cell and that there is no content (TC-045). But each still opened with a stack of dated notes, and their bodies still carried October's pictures in place: content filling the space and fixing a ray; a cell whose height and direction could change; an agent as a cluster of content; Will's cylinder as a candidate normalization; the angle test from A with its dual interior, interior residual and share; the drawing rules (tent, sector, sweep, fin) as candidates; "no modeled interior". Many lines carried a "History:" marker; about 118 did not (the drift check of tracker #229). GAPS.md was a transcript of the 2026-10-11 questions with the rulings inside it.
- **After.** Each page opens by saying what it is and that the current model is stated in `theory/current.md` and in the approved text. Its body states only what holds now: the cell grid, expression at cells, no content, an agent that drives what is expressed across cells, the interior field, the expressionspace and the boundary in Will's words with no law chosen, no cylinder, no angle test (except W-103's one 45° condition), L3 in the approved form. GAPS.md is a table of each gap and the answer that stands now, in the approved words. Everything taken out is in `theory/history/FORMAL-PAGES-history-20261114.md`, under the page and heading it came from.
- **Does the surviving shape change?** No. The cone, A, the 45° side, the cells, the State Law and every Lean result are as they were. What changes is that the pages no longer describe the ended pictures as if they held.

## Authority

- His typed message of 2026-11-14 to the head session (ledger `dec-20261114-b7231f99-msg-8360`), read by the head session, agent-written, as his word to carry the propagation through the companion documents without putting wording to him. W-105's approvals row itself says nothing of the kind (corrected 2026-11-14 by the head session after the review of TC-046 made the same point).
- Will's typed direction of 2026-11-14 (ledger `dec-20261114-b7231f99-msg-9637`): "we need the whole repo to be on the same page and not regressive and entropic".
- Each restated line follows the approved line quoted beside it below. The rulings that ended the pictures are those named by `theory/superseded-pictures.json` (tracker #229): W-055, W-085 to W-087, W-089, W-090, W-091, W-092, W-093, W-105.

## How each line was cleared

Three ways, in this order of preference (the brief of tracker #233):

1. **Removed to history**: the passage only recounted what used to be so; it is moved word for word into the history file, and the page keeps only what holds now.
2. **Restated**: a current statement worded in the old picture, now in the approved text's words (the approved line quoted).
3. **Marked**: kept in place with a history marker, only where a machine-read structure needs the entry (ONTOLOGY.json nodes, edges and invariants whose ids other entries reference).

The exact operations, each old text found exactly once, are in `records/runs/20261114-formal-pages/tools/apply.py`; its log, one line per operation with old and new text, is `records/runs/20261114-formal-pages/evidence/apply-log.txt`. GAPS.md and STATUS.md were rewritten by hand and their old text moved by the same script. The drift check's hits per line at the base `5ad45be9`, with their disposition, are below; hit counts are in `records/runs/20261114-formal-pages/COUNTS.md`.

### GAPS.md (24 hit lines; all removed to history, the page rewritten)

Lines 20, 58, 109, 112, 120, 177, 180, 182, 185, 187, 257, 282, 295, 321, 364, 367, 372, 374, 376, 383, 386, 394, 407, 417 (content filling and fixing a ray, expression as the unit or as how content manifests, agents as clusters of content, the cylinder, the moving cell, the interior adoption): **removed to history** with the whole question-by-question record (status paragraph, the old table, every gap's section, lines 3 to 422 at the base). The new page has a table "As it stands now", one row per gap, restating the approved lines:

- G01: "a known positive L2 means the window's A is operative. With S28: wherever L2 is known, L1 = 1 exactly when L2 > 0." G02: "an incompatible pairing (L1 = 1 with known L2 = 0, or L1 = 0 with known L2 > 0) is contradictory data. It gets no verdict and is flagged; this is checked first." G03: "known L2 lies in [0, 1]; while A is operative, 0 < L2 ≤ 1." with the State Law's "V(W) = L2(W) · L3(W) ∈ [−1, 1]".
- G12: "if the gap has shrunk, L3 is positive. L3(W) = n(gap at t′ − gap at t)." G11: "every normalization gives 0 for no change, rises strictly, and stays in [−1, 1]. No formula is selected." with "V(W) = 0 ⇔ L3(W) = 0" and Will's "No cylinder. No need for it" (W-092). G16: "L3 is read from the record at the start and the record at the end of the window only." G13: "L3 is read from what the two records show; record accuracy is each application's measurement matter." G05: "W = (t′, t] as written. ..." G06: "an invocation is one use of the model on one A's space over a stretch of moments. ..." G14: "the theory receives L2 as one value per window, or missing, and never computes it." with "Keep it given from outside" (W-055). G04: "The general theory uses moments in order and nothing more; ..."
- G07: "i'm pretty sure that expression is still the word for what sits in the space. "cell" is the unit of space." (W-093) and "A cell is located at a point outside the cone with coordinates on the three axes, the same point at every moment at which it is present." G08: "the residual space is the state space minus the cone. ..." and "Containment of every cell is not settled ... "Idk yet"" (W-029). G09, G10, G18, G29: the S49 lines, and "The meaning of the 45° angles remains open." G21: "A state at a moment is what the next moment depends on" and the configuration sentence (S47, S54). G24: "Compatibility is not entailment (S31); the geometry supplies no entailment." and "Departure measures compatibility: ... A cell is compatible with A when it can be placed in A's space at all. Whether departure should be read along the ray from A through the cell (reading (c)) is not ruled." G25: "no rule on whether the gap reaches zero. H1 (hypothesis): ..." G27: "an agent is whatever drives what is expressed across cells toward a target pattern and back to it when disturbed, and is not itself a cell." with S48's lines. G26 and G28 keep their ruled text.
- The interior construction (G32, G33): Will's "the angle test from A has no meaning. it does not belong in the theory." (W-091), its Lean results as mathematics, and W-103's one condition with "no meaning is given here to the pairing".

The section "Open in the approved text" (O1 to O8, TC-045) is kept as it stood.

### ONTOLOGY.json (23 hit lines)

- `node_types.Normalization.candidates` (the fixed cylinder, line 351): **removed to history** (the whole list; nothing reads it).
- `Compatibility.plain` (460): **restated**: "Departure measures compatibility: zero departure is full, and greater departure is lower." and "A cell is compatible with A when it can be placed in A's space at all."
- `DualInterior`, `InteriorResidual`, `IRV`, `Iota` `.plain` (470, 481, 491, 501): **marked** ("History: " prefix). Reason: the edges insideOf, accountedBy, shareOf, volume, interiorResidualOf and the invariants I26 to I32 reference these ids.
- `DrawingRuleCandidate.status_note` (531; the path the check prints is edge_types.53 because the first forty characters match that edge's note too): **marked**. Reason: the edge conditionFor references the node.
- `mayDisaggregate.status_note` (1084) and `I24.status_note` (1517): **restated**: "Keep it given from outside" (W-055) and "Agents are where an application may break L2 down and measure it; L2 is never computed from agents in the theory." (S48).
- `clusterOf.plain` and `.status_note` (1092, 1099): **marked**. Reason: the edge joins Agent to the Content node, both referenced elsewhere.
- `locatedIn.status_note` (line 730 at the base, reported by the earlier version of the check): **restated** as a history note naming TC-020 and W-105, pointing to placedAt.
- `compatibilityOf.plain` and `.status_note`: **restated**: "Departure measures compatibility"; "Departure is measured from the surface at the cell's height (d = r − (1 − h))"; "Whether departure should be read along the ray from A through the cell (reading (c)) is not ruled."
- `insideOf`, `accountedBy`, `opposes`, `shareOf` `.plain`, and `accountedBy`, `opposes` `.status_note` (1173, 1186, 1191, 1199, 1204, 1251): **marked**. Reason: edges of the marked nodes; ids kept stable.
- `I20.status_note` (1473): **restated**: "Containment of every cell is not settled: asked "must the envelope contain every cell?", Will: "Idk yet"" (W-029).
- `I25.plain` and `.status_note` (1522, 1528), `I27.plain` (1543), `I31.status_note` (1590), `I32.plain` (1595): **marked**. Reason: invariant ids I25 to I32 are cited by RULES.md, TRACE.md and LEAN.md.
- **I23 `formal`** (not a drift hit; found by tracker #220's extended formula guard): `L3 W = n(rv(record at start W) − rv(record at stop W))` -> `L3 W = n(gap at t′ − gap at t)`, **restated** in the approved names: "L3(W) = n(gap at t′ − gap at t)." (CURRENT-POSITION §4). The same quantity; the old value is in the history file.

Every replaced JSON value is in the history file. The file still parses; no id, `from`, `to` or count changed (42 node types, 54 edge types, 34 invariants).

### ONTOLOGY.md (7 hit lines)

- The header stack (status note of TC-045, the JSON note, the 2026-10-22 cell-rulings note): **removed to history**; one current paragraph now says what the page is, where the current model is, and that the JSON keeps history entries the diagram does not draw.
- Diagram: the Content node, the edges fills, associated content, locatedIn, expresses, and the whole interior layer (pairing, dual interior, interior residual, IRV, ι, the drawing-rule candidates): **removed to history** (as mermaid lines). The comment "%% filling layer" is now "%% cell layer"; the note beneath the diagram: **removed to history**.
- Line 166 "filling layer", and the walk-through's "**Filling layer.** (The name is kept for the layer; nothing fills a cell.)": **restated** as "**Cell layer.**", since nothing fills a cell (W-090, W-105); its inline history clause: **removed to history**.
- Lines 160 to 165 (the interior layer of 2026-10-12, with Will's working ontology of that time): **removed to history**; a short paragraph "Inside the cone" says the approved text gives the inside in Will's words and chooses no law of it (W-105), and that the interior layer built on the angle test from A, which W-091 ended.

### TRACE.md (12 hit lines)

- The two reading notes at the top: **removed to history**; a current opening paragraph.
- Row 5 (line 25, "no modeled interior"): **restated**: "The cone and its interior are theoretical reference geometry." (C05), with the inside in Will's words and no law chosen (W-105).
- Row 11 (31): **restated**: "The cell is the one unit; expression and content are no longer units." (W-018), expression at cells (W-093); the Lean `Cells` named as older than W-090. Row 12 (no hit; stale since TC-016): **restated** with "A state at a moment is what the next moment depends on" (S47, S54). Row 15 (no hit): **restated** with W-055.
- G07 (59): **restated** (W-093, W-018, W-090). G24 and its TC-030 line (70, 71): **restated** (S31, S51); the TC-030 line removed to history. G27 and its TC-030 line (73, 74): **restated** with the approved agent sentence (W-054, TC-044); the Lean `Agents` named as older than TC-044's wording. G11 (no hit): **restated** (S45, W-092). G21 (no hit): **restated** (S47, S54).
- Section C, the interior (84, 85, 87): **removed to history**; one paragraph names W-091.
- Part 2, the TC-030 line under Core.lean (107): **removed to history**. Residual.lean (110, `cylinderNorm`): **restated**: kept as mathematics, with W-092 quoted.

### SIGNATURE.md (6 hit lines)

- Σ-C5 (57, "being filled outside of the theoretical cone"): **restated**: "the exterior is the expressionspace with its own dynamics." (W-105); the old row moved.
- §6, the interior accounted from outside (130 to 135: the pairing, "opposes", the dual interior, the interior residual and ι, Cdir, the drawing rules, Σ-P16): **removed to history** (the whole section). Σ-F29 (`fromA`) stays as a quantity only, with Will's words on the measures from A; one paragraph names W-091 and W-086 and states W-103's one condition.
- Not hits, cleared under the same rule: the header note (moved; one current paragraph); the inline History clauses of Σ-S8a, Σ-S9, Σ-S15, Σ-C1, Σ-F7, Σ-F18, Σ-P11 (moved); the Σ-F26/Σ-F28 paragraphs and their TC-030 lines (moved; Σ-F27 and Σ-P14, which stood inside them, restated as table rows: "Agents may contain smaller agents." and the approved agent sentence); Σ-F8 (`expresses` moved; `exprMoment` kept); Σ-P11's gloss -> "placeable in A's space at all"; Σ-S9 -> "expression and content are no longer units (W-018, W-093)" (approved line 26: "The cell is the one unit; expression and content are no longer units."); §5's "No interior quantity" -> "The inside of the cone has no symbol here." (an encoding fact; the wording "no modelled interior" ended by W-089).
- Σ-S8 (`Content`) and Σ-P10 (`HasState`) stay as rows **marked** History, as they were: their ids are cited by ONTOLOGY.json's `signature` fields and by RULES.md.

### SYNTAX.md (3 hit lines)

- Interior terms (62 to 64: T-Pair, T-Opp, T-Int, with T-Iota): **removed to history**; one paragraph names W-091.
- Not hits, cleared the same way: the header note (moved); the History clauses of the sort list, T-Pl and `GoalDirected` (moved; T-Pl now names the Lean `Cells` as older than W-090); the withdrawn T-Ray row (moved); the sort list now says "expression and content are no longer units (W-018, W-093)".

### REVIEW.md (the earlier version of the check reported line 25)

- "Items 3 and 4 reopened in part (2026-10-22)": **removed to history**; a section "Items 3 and 4 now" restates W-020 ("A cell is never level with A"; "The cell domain is height < 1"), the cell's point (W-018, W-090), and W-029 ("Containment of every cell is not settled ..."). "Item 3 notes" (the cylinder and content reasoning of the review): **removed to history**, the Lean bullet kept. An opening paragraph says what the page is.

### STATUS.md (1 hit line)

- The whole page as it stood (title "October 12, 2026", its dated notes, the closeout build record and sources): **removed to history**. The new page restates S52, W-091 (with W-103's one condition), the State Law's no-verdict line, W-103's "None of the six is a law of the theory", what a passing build establishes, the approved "Historical proof acceptance does not transfer to this edition. ...", and line 22 as: the circle-segment formula and its bound "rest on the angle test from A, which W-091 ended; they stay proved as mathematics".

## State Law formulas

`python3 .github/scripts/check_state_law.py` (the guard on this branch): 27 formulas compared, 0 differing before; 28 compared, 0 differing after. Tracker #220's extended guard (reads ONTOLOGY.json too): before, 42 compared, 1 differing (ONTOLOGY.json I23); after, 43 compared, 0 differing (50 after merging `main` at `6cc2c06c`, whose current.md adds 7). Per page, before -> after: SIGNATURE 5 -> 5, SYNTAX 0 -> 0, ONTOLOGY.md 3 -> 3, ONTOLOGY.json 9 -> 9, GAPS 11 -> 12. No formula kind vanished from a page that states the law.

## What this does not change

- The approved text, the approvals, the bindings, any claim, any Lean file; RULES.md, LEAN.md, THEORY.md, current.md.
- Any ruling's meaning. What stays open stays open in TC-044's words: what L3 reads beside its approved definition; his question whether A "measures whether the system has state or not"; how the two fields and the boundary behave, which "is to be derived from how such things work in the natural world and then tested"; the energy balance at the boundary; whether anything vanishes at A; the meaning of the 45° angles; containment, two cells at one point, coverage beside L2, cell size and a cell with activation 0; the drawing rule.

## After review (review-233, 2026-11-14)

Independent review: `records/runs/20261114-formal-pages/review.md` (starscream, at `2bdfaa5c`: pass with changes, 13 findings, 1 must-fix). Its point: some current pages read more settled than the record, because a qualifier that still holds went to history with the October text around it. Every finding is applied on the head's decisions; where this section and the sections above differ, this section governs. Round 2 of the pages is `records/runs/20261114-formal-pages/tools/round2.py` (applied by `apply.py` as each page is written) and, for GAPS.md, `tools/gaps_round2.py`.

- **Finding 1 (REVIEW.md, must-fix).** Restored on the page, in RULES.md's terms: A10 is withdrawn (RULES.md marks it "**WITHDRAWN 2026-10-22**"); D9 and D10 have no referent; A6's containment of every cell is not settled ("Idk yet", W-029); A13 is narrowed for cells to height < 1 (W-020); "the 2026-10-11 approvals of those parts stand as history and are not re-approved; the affected encodings are marked in RULES.md". The table's status cells for items 3 and 4 now say the same. "Untouched" is scoped to what TC-020 touched: "no later ruling is checked here for those three".
- **Finding 2 (STATUS.md).** Restored: "The earlier blanket PROPOSED headers do not reverse the approval", with the parts of items 3 and 4 that no longer stand as approved.
- **Finding 3 (STATUS.md, ONTOLOGY.md).** Restored: the circle-segment formula "is proved for one expression at height below 1 with positive departure, and its sharp Lipschitz bound in relative departure ρ ≥ 0 is proved"; "An early blanket statement about every window must be read with that condition." Each of the six proved results is named with its stated conditions, quoted from the approved text (items 1 to 3 "results about one instrument"; "where the least gain with such a state lies between them is not proved"; "checked by computer arithmetic, not proved"; one flat slice; "That such curves exist is assumed, not proved"). ONTOLOGY.md: "Every well-formed window gets one verdict"; the incompatible pairing "gets no verdict and is flagged" (G02); the diagram's verdict edge and the T1 sentence say "per well-formed window".
- **Finding 4 (GAPS.md status).** The status line now gives the table's count, computed by the script from a new "Standing" column: 22 rows, 15 ruled, 1 ruled with a part reopened (G08: containment, W-029), 2 ruled with a part ended (G11: the cylinder, W-092; G24: lines P1 to P3), 3 answered again (G07: W-018, W-093; G14: W-055 after D5; G27: W-054), 1 approved install (G26), 1 closed without a ruling (G28).
- **Finding 5 (GAPS.md G27).** The row quotes the approved sentence whole ("Agents may contain smaller agents. [S48] Since an agent is not a set of cells (W-054), one agent containing another cannot be read as one set of cells inside another; what it does mean is not yet said."), and the other open lines ("Nothing here says how what is expressed at cells changes (W-050) or whether agents persist across moments."; whether the earlier definition's clause has a cell counterpart is not yet said, its words not repeated since W-105 ended the content they use). His words of 2026-10-11 on G27, verbatim, are back on the page in a section "G27: Will's words of 2026-10-11, logged here as he asked (history)", since his formal wording ends "log my words in GAPS under G27." They also stay in the history file.
- **Finding 6 (ONTOLOGY.json).** Every node, edge and invariant is now either current or marked "History: " in every prose field (`plain`, `status_note`, `referent_note`, `name_status`, `definition`); none is in between (census in `tools/round2.py`). History: nodes Content, DualInterior, InteriorResidual, IRV, Iota, Pairing, DrawingRuleCandidate (7 of 42); edges fills, expresses, clusterOf, recognizedBy, dualInteriorOf, insideOf, accountedBy, opposes, originOf, interiorResidualOf, volumeOfInterior, shareOf, conditionFor (13 of 54); invariants I19, I25, I27, I28, I29, I30, I31, I32, I34 (9 of 34). Current: 35 nodes, 41 edges, 25 invariants. Current entries lost their inline "History:" clauses to the history file (ReferenceCone, Exterior, Expression, Cell, L2, placedAt, presentAt, the top-level `status_rule`; Agent's `referent_note` field moved whole) and were restated where needed: Expression's note, "The cell is the one unit; expression and content are no longer units." (W-018); AggregateExpression and I20, the state space "surrounds the cone and the configuration's expressions, stays between base and apex levels, and has finite volume" with "Containment of every cell is not settled" (W-029); locatedIn's note, expression at a cell (W-093). Ids, `from`, `to` and counts are unchanged.
- **Finding 7 (ONTOLOGY.md).** "Geometric aggregate and residual constructions use configuration only" ("interior" dropped: W-091); the edge is named as the diagram draws it, "config projection" (`contains` in the JSON), and its label now reads "the expressions present, each at a cell" (S47).
- **Finding 8 and the row-by-row comparison (GAPS.md).** Every row was compared with its old entry; what was restored is listed per gap in `records/runs/20261114-formal-pages/RESULTS.md`.
- **Finding 9 (SIGNATURE.md).** Σ-F27 names the Lean field (`nestedIn` of `Agents`, Obelisk/Core.lean); Σ-P14 says the Lean docstring of `GoalDirected` still words the reading put to Will on 2026-10-29, which TC-044 reworded (the Lean is not edited); Σ-F8 names `Configurations.moment`.
- **Finding 10.** Σ-S9 and the SYNTAX sort list cite W-018 for "no longer units" and W-093 for "what sits at a cell", as the approved text does.
- **Finding 11 (TRACE.md row 5).** "nothing of the theory is encoded on the inside"; the `Interior.lean` constructions are "mathematics kept from the archived interior construction, which W-091 ended"; what the inside holds is open (W-105).
- **Finding 12 (SYNTAX.md).** W-103's one-point exception is stated as GAPS, STATUS and SIGNATURE state it.
- **Finding 13.** No change needed.
- **Pointers from the claims-cleanup review.** TRACE.md's interior table (section C) and SYNTAX's T-Iota were already moved to history in round 1; ONTOLOGY.json's interior entries are now all marked. RULES.md section E and THEORY.md section 8 are to move to history files by another job; no page here links to them.

## Register

These pages are not register carriers. `make pins` and `python3 .github/scripts/claims_register.py check`: see `records/runs/20261114-formal-pages/RESULTS.md`.

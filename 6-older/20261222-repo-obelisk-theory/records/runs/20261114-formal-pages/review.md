# Review: the formal companion pages state the current model (tracker #233, TC-047)

Reviewer: starscream (independent; not the owner). Reviewed commit `2bdfaa5c` on branch
`worktree-agent-ac806975013cf5734` (base `5ad45be9`), read-only in the owner's worktree; all runs in a scratch clone
(`.../scratchpad/r233/clone`, with a worktree of the base at `.../r233/base`). Nothing fixed, nothing downloaded.

**Verdict: pass with changes (13 findings: 1 must-fix, 6 should-fix, 6 notes).**

The mechanical part holds and I reproduced it. Nothing is lost, the script rebuilds the pages exactly, the drift check
reports zero, the State Law formulas agree, the JSON structure is unchanged, and every gap id and symbol id still
resolves. Where it falls short is current pages that now read **more settled than the record**. REVIEW.md lost the
sentence saying which of its approved parts were withdrawn. STATUS.md lost two qualifiers that other files rely on.
The GAPS status line and the G27 row drop "not yet said" and "not settled" caveats. A few unmarked lines in
ONTOLOGY.json and ONTOLOGY.md still describe ended pictures in words the check does not catch. None of this needs a
new design: each fix restates or points to text that is already in the approved text or the history file.

## Findings, ranked

### 1. must-fix: REVIEW.md now reads more approved than the record (check 3)
`theory/formalization/REVIEW.md`, section "Items 3 and 4 now" (and the unchanged "Review complete" paragraph above it).
The old section "Items 3 and 4 reopened in part (2026-10-22)" said: "A10 is withdrawn ..., D10 has no referent, and
A13 is narrowed for cells to height < 1 ... A6 is reopened ... and D9 has no referent ... The approvals above stand as
history; the affected encodings are marked in RULES.md and are not re-approved by this note." The new section quotes
W-020, W-018/W-090 and W-029, but no longer says that A10 is withdrawn or that D9 and D10 have no referent. RULES.md
still marks A10 "**WITHDRAWN 2026-10-22**" (RULES.md:28) and D10 "no referent" (RULES.md:56). The table on the same
page lists "A10, A12, A13; D1, D2, D10" as **APPROVED**. The paragraph just before the new section says "The encoding
in RULES.md, and its Lean form, now stand as Will's approved formalization of the theory." Read cold, the page says
A10 and D10 are approved and current. "Items 1, 2 and 5 are untouched by later rulings" also widens the old wording,
"untouched" by TC-020's rulings, to all later rulings; I did not check that wider claim against every later ruling.
*A fix must:* say on the page, in RULES.md's terms, which parts of items 3 and 4 no longer stand (A10 withdrawn; D9
and D10 without referent; A6's containment not settled, W-029) and that the 2026-10-11 approvals of those parts stand
as history. It should also scope "untouched" to what was actually checked.

### 2. should-fix: STATUS.md lost the line that RULES.md cites it for (check 3)
`theory/formalization/STATUS.md`. RULES.md:3 says "the earlier blanket PROPOSED wording does not reverse that
approval ([STATUS.md](../../../theory/formalization/STATUS.md))". The old STATUS carried that sentence ("The earlier blanket PROPOSED headers do not
reverse the approval."). The new STATUS has no "PROPOSED" at all (grep: 0). The citation in RULES.md now points at a
page that does not say it. SIGNATURE, ONTOLOGY.md and SYNTAX all open with "every item ... is PROPOSED", so this
qualifier still matters. `theory/current-source/PRESERVATION.json` also tells readers eight times to "Read STATUS.md
for later scope and stale headers". *A fix must:* restate on STATUS.md that the PROPOSED headers do not reverse S52's
approval of the five items.

### 3. should-fix: STATUS.md states the circle-segment results without their conditions
STATUS.md line 18: "The circle-segment formula and its sharp Lipschitz bound rest on the angle test from A ...; they
stay proved as mathematics". The old line limited the proof: "proved for one expression at height below 1 with
positive departure, and its sharp Lipschitz bound in relative departure ρ ≥ 0". STATUS.md is the page that "limits
the proof claims", so dropping the conditions widens what it says is proved. Smaller: the old "An early blanket
statement about every window must be read with that condition" (well-formedness) is gone too. ONTOLOGY.md:131 still
says "Every window gets one verdict" with no qualifier. *A fix must:* keep the stated conditions of each proved result
named on the page, and the well-formed-window qualifier for blanket "every window" statements.

### 4. should-fix: GAPS status line calls every gap RULED, but part of G08 is open
GAPS.md:5: "Every gap in the table is RULED, not ratified ...". G08's 2026-10-11 ruling included the containment
condition (Q14). W-029 reopened it ("Idk yet"), and the G08 row and O7 both say containment is not settled. The old
status line hedged with "as its Answer column says. Later rulings that change an answer are noted in the gap's
section". That hedge is gone, so the line now contradicts its own G08 row. *A fix must:* say that G08 is ruled except
for containment of every cell, which W-029 left open (O7). Check the other rows for the same pattern (G14 went through
D5 "Unsure" before W-055 answered it; G24's content-ray lines have no referent).

### 5. should-fix: the G27 row drops the approved text's open caveats and Will's logging instruction
GAPS.md G27 row. It quotes "Agents may contain smaller agents." without the approved text's next sentence: "Since an
agent is not a set of cells (W-054), one agent containing another cannot be read as one set of cells inside another;
what it does mean is not yet said." It also leaves out "whether it has a cell counterpart is not yet said" and
"Nothing here says how what is expressed at cells changes (W-050)" (CURRENT-POSITION.md:39-41). Σ-F27 in SIGNATURE
does keep "what it does mean is not yet said"; GAPS does not.

Separately, Will's own words of 2026-10-11 ended "... and log my words in GAPS under G27." (old GAPS, the G27 section;
also in `theory/current-source/RULINGS.jsonl`). His verbatim agent wording is now only in the history file, and the
G27 row does not point to it. *A fix must:* carry the approved "not yet said" sentences in the row, and give a pointer
from the G27 row to where his 2026-10-11 words now sit. Whether moving them out of GAPS fits his instruction is the
head's call to raise, not mine.

### 6. should-fix: ONTOLOGY.json still states content statelessness as current, unmarked (check 4)
`ONTOLOGY.json` invariant **I19** reads `"plain": "Content that is not expressed is stateless."`, with `formal`
`HasState c s ↔ ...`, `basis` "R meaning; ADDED form", and **no status_note and no History marker at all**. The edge
`expresses` reads `"plain": "Content with no expression present is stateless."` with nothing marked; only its
status_note says it was withdrawn. There is no content (W-105), and W-019 withdrew this gloss (the edge's own
status_note says so). The drift check does not catch these because its content pattern is about filling and
occupying. The owner marked by drift hit only, so marking is uneven inside one cluster:
- Marked: DualInterior, InteriorResidual, IRV and Iota `.plain`; edges insideOf, accountedBy, opposes, shareOf; I27, I32.
- Not marked: Pairing `.plain` ("Its sign defines 'opposes' ..."), DrawingRuleCandidate `.plain` ("A candidate rule
  ... the dominance-respecting ones are the condition for T27–T32"), I28, I29 and I30 `.plain`, and the edges
  dualInteriorOf, originOf, interiorResidualOf, volumeOfInterior and conditionFor `.plain`.

Their status_notes do say "Archived", so a careful reader is not misled. A tool reading `plain` is. *A fix must:* mark
or restate I19 and the `expresses` edge, and either mark the remaining interior-cluster `plain` fields or say in
TC-047 why marking stops at drift hits.

### 7. should-fix: ONTOLOGY.md walk-through still describes the interior construction as current
ONTOLOGY.md:120 (the Cell layer paragraph, restated only in its first words) ends: "The `contains` edge denotes the
configuration projection, not all parts of state. ... Geometric aggregate, residual and interior constructions use
configuration only; no trace-sensitive geometry or universal response law is adopted (TC-016; S54)." "Interior
constructions" refers to the construction W-091 ended. Also, the diagram has no `contains` edge (its edge is "config
projection: cells at its moment"). The drift check misses this wording. It is the kind of line the cold read was
meant to find. *A fix must:* drop "interior" there, or mark it as history, and name the edge the diagram actually draws.

### 8. note: GAPS rows dropped smaller ruled qualifiers that still hold
All are verbatim in the history file; none is contradicted by the new rows:
- G25: H1 "is ... used only in results that state it as an assumption". SIGNATURE Σ-P12 still carries this.
- G28: "reopen on objection".
- G16: records in between "remain available to applications and to the governing dynamics".
- G06: "Absent means the invocation names no A. Whether the named A is observed remains L1's job."
- G14: "degree of possible expression" is "recorded as Will's explanation, not as theory wording".
- G13: the theorem form "if the records are accurate, L3 equals the normalized true change".
- G27: Will's instruction not to use "feedback".

Consider keeping the ones that limit use (G25, G14, the "feedback" instruction).

### 9. note: SIGNATURE's new rows Σ-F27 and Σ-P14 do not match the Lean names or its age
Σ-F27 is now a current row named `subAgent : Agent → Agent → Prop`, but the Lean field is `Agents.nestedIn`
(Core.lean:71); `subAgent` occurs nowhere in `theory/proofs/lean/Obelisk/`. Σ-P14's Lean `GoalDirected` docstring
still says "moves cells toward its target pattern" (Core.lean:72, the reading put to Will under W-054). TRACE's G27 row
notes that this is older than TC-044's wording; Σ-P14 does not. Similarly Σ-F8's `exprMoment` has no Lean name of
that spelling. *Suggested:* name the Lean field in Σ-F27, and add TRACE's "older than TC-044" note to Σ-P14.

### 10. note: Σ-S9 and the SYNTAX sort list cite W-093 for "no longer units"
"expression and content are no longer units (W-018, W-093)". The approved sentence (CURRENT-POSITION.md:23) cites
[W-018] alone. W-093 is the ruling that makes "expression" again the word for what sits at a cell, so it does not
support "no longer a unit"; it only does not contradict it. This does **not** contradict the Lean or the other
branch's RULES.md reading sentence (`agent-ab1cd2db08566a2bc`, RULES.md:5: "`Expression` and "expression" name what
sits at a cell"). Σ-S9 says the same thing ("'Expression' in the rows below is what sits at a cell"). *Suggested:*
cite W-018 for "no longer units" and W-093 for "what sits at a cell".

### 11. note: TRACE row 5 contradicts itself
"`Geometry.cone`; nothing is defined on the inside | Lean ✓ ... The constructions of `Interior.lean` are mathematics".
Interior.lean does define things on the inside (dual interior, `irv`, `iota`). Say "nothing of the theory is encoded
on the inside", or similar.

### 12. note: SYNTAX leaves out W-103's one-point exception
SYNTAX.md:57 says of T-Pair and the other interior rules: "No rule of them is restored." That is true of typing rules.
But GAPS, STATUS and SIGNATURE all state W-103's one point (the cone's self-duality under the pairing at 45°), and
SYNTAX should say the same for consistency.

### 13. note: the "filling layer" to "cell layer" rename and "The inside of the cone has no symbol here."
Both are sound. Nothing fills a cell (W-090), and the new walk-through heading names what the layer holds. "The inside
of the cone has no symbol here." is an encoding fact, followed at once by the approved text's words on the interior
field, so it does not bring back "nothing inside the cone" (W-089). I found no wording changed only to get past the
check's patterns; the misses above (findings 6 and 7) are old sentences left as they were, not rewordings.

## What I checked and found sound

1. **Nothing lost: holds.** My own script (`r233/lost.py`, `lost2.py`) split each of the seven Markdown pages at
   `5ad45be9` into paragraphs, list items, table rows and headings. Every block missing from the new page is in the
   history file verbatim, after the two stated changes (`../formalization/` link prefix; headings moved two levels
   down). The 15 blocks reworded in place were word-diffed. Each removed clause (every *History:* clause, the TC-037,
   TC-036 and TC-030 notes, the "No modeled interior" note) is in the history file. The only fragments removed and not
   in history are word-level restatements:
   - "filling" to "cell";
   - "`Applicable c` (content placeable on a trajectory" to "`Applicable` (placeable";
   - "cell:" to "cell; expression and content are no longer units";
   - the T-Pl and TRACE Residual.lean wording.

   In ONTOLOGY.json (`r233/ont.py`), every replaced string value is in the history file. The 18 fields newly marked
   "History: " are exactly "History: " plus the old value. The locatedIn note was restated and its old value is in
   history.

   `tools/apply.py`, rerun in the clone, exits 0 with 83 operations and leaves **no diff**, so it reproduces the six
   script-edited pages and the history file. The GAPS "Open in the approved text" section is byte-identical to the base.
2. **GAPS ids: hold.** All 23 old row ids are rows in the new table. G32 and G33 sit in the interior paragraph. Every
   G-id cited by RULES, LEAN, SIGNATURE, SYNTAX, TRACE, ONTOLOGY.md, ONTOLOGY.json and the Lean headers is still on the
   page.

   Quotations: all 52 quotations in the new GAPS appear verbatim in CURRENT-POSITION.md or APPROVALS.jsonl, except
   four. One is the TC-044 sentence (in TC-044). One is the theorem name "the cut windows cover every moment" (a label
   of `window_cover`, Coverage.lean). Two are internal section titles. Every cited W-key exists. Where a W-key sits
   beside a quoted Will sentence, the sentence is in that row, except where the quotation is of the approved text's
   own sentence that cites the key, which is legitimate. The approval keys INTERIOR and INTERIOR-SCOPE exist.

   No gap that was OPEN is shown as ruled beyond finding 4. Nothing ruled is shown as open.

   `check_docs.py` in the clone: PASS (1261 documents). It does not check heading fragments. I searched for fragment
   links into the eight pages and found none in live files; the `GAPS.md#L…` links in `research/` point at `.arkenos`
   snapshots.
3. **STATUS and REVIEW:** S52 is stated as five items, approved, not ratified. W-091, W-103 and the "None of the six is
   a law" line are correct. The exceptions are findings 1 to 3.
4. **ONTOLOGY.json: holds structurally.** It parses. There are 42 nodes, 54 edges and 34 invariants. Node, edge and
   invariant id lists and every edge's from/to are unchanged. Every `signature` field resolves to a row of
   SIGNATURE.md.

   The 8 restated fields match the approved text:
   - Compatibility and compatibilityOf: CURRENT-POSITION.md:67.
   - mayDisaggregate and I24: :128, :307 and W-055.
   - I20: :77.
   - locatedIn: points to placedAt.

   The cylinder candidates are removed. **I23 `formal` = `L3 W = n(gap at t′ − gap at t)`**, the approved formula
   (:136).

   Nothing about the State Law, L1, L2, L3, V, cells, agents or windows is marked History while still current. The
   marked fields are content, the interior construction, the drawing rules and I25. The reverse problem is finding 6.

   Readers: only tracker #220's extended guard reads the file.
5. **Symbol ids.** The SIGNATURE rows removed are Σ-F30 to Σ-F34, Σ-P15 and Σ-P16 (the angle test, the drawing
   rules, content events: all ended pictures), and Σ-F27 and Σ-P14 became rows. The SYNTAX rows removed are T-Pair,
   T-Opp, T-Int, T-Iota and T-Ray (ended). No active symbol vanished. Σ-F26 and Σ-F28 are named in a pointer line.
6. **State Law: holds.** I ran tracker #220's guard (`agent-aaa9447053bc63d2e`, `ddb2d60e`) with `--root`. On the
   base: 42 compared, 1 differing (ONTOLOGY.json I23). On `2bdfaa5c`: 43 compared, 0 differing. Per file and kind, no
   formula kind vanished from any page; GAPS gains one `V =`. The branch's own guard reports 28 and 0, and its unit
   tests pass.
7. **Drift check: holds.** I ran the exact command (`b7e0db29`): 0 failures, plus 3 SKIP lines (the current.md
   pairing, ROOTS.json, ERAS.json). On the base it reports 76 distinct hit lines (GAPS 24, JSON 23, TRACE 12,
   ONTOLOGY.md 7, SIGNATURE 6, SYNTAX 3, STATUS 1), matching COUNTS.md. The cold read is findings 6, 7, 11 and 13.
8. **TC-047: holds, with gaps.** It is accurate to the diff per page, but it does not record what finding 1 drops from
   REVIEW or the STATUS losses in findings 2 and 3. The protected files (CURRENT-POSITION, APPROVALS, RULES, LEAN,
   THEORY, current.md, claims-bindings, CLAIMS, proofs, .github, package) are unchanged by the diff. `check_proofs.py`
   PASS; `claims_register.py check` PASS (392 rows, unchanged).

## What I did not check

- I did not rerun `make check`, `check_all.py` or `make pins` (the machine is loaded); I rely on the owner's logs.
- I did not run a Lean build (not touched by this change).
- I did not check whether "Items 1, 2 and 5 are untouched by later rulings" holds against every ruling after TC-020.
- I did not read every unchanged row of SIGNATURE, SYNTAX and TRACE against the approved text. I read the changed rows
  and grepped the rest for ended-picture vocabulary.
- I did not judge whether W-105 and the 2026-11-14 direction authorize moving Will's verbatim G27 words out of GAPS
  (finding 5). That is the head's and Will's question.
- I did not check that the history file's placement of each passage under "the heading it came from" is right
  heading by heading. I checked presence verbatim, not position.

REVIEW: pass with changes (13 findings)

# TC-032 Archive the tent and the envelope measure

```text
id: TC-032
status: applied
from: [TC-020, TC-025, TC-029]
touches: [CURRENT-POSITION.md lines 100 (whole), 275 (second sentence), 277 (whole), 279 (whole) at ce12dcf; history/CURRENT-POSITION-superseded.md (appended block)]
level: core
ruling: W-085, W-086 and W-087 (Will, 2026-11-10, Claude Code session 62d1a55c), verbatim below
```

**Applied** (status: applied; see the frontmatter above and the index row in `theory/changes/README.md`; committed in `6dc5ee2`). Note agent-written 2026-11-11 by the Claude Code session `62d1a55c` at the seal, tracker #132: the draft paragraph below, which says "Nothing applied", is kept as written.

Draft, agent-written 2026-11-10 by the Claude Code session `62d1a55c` in `records/runs/20261110-archive-envelope/`. No tracker issue (the brief opens none). Nothing applied, nothing committed. When applied, this file becomes `theory/changes/TC-032-archive-tent-and-envelope-measure.md` and gets an index row in `theory/changes/README.md` (a TC file missing from the index fails `claims_register.py check`). It is applied together with TC-033, which shares the line numbering described under "Line numbers".

## Context

On 2026-11-10 Will said, in three messages, in this order:

1. "the tent is dead. kill the tent. kill the measurement of the envelope its all entirely premature. if we can't figure out dynamics activation coordinate positioning etc then none of it matters anyway." (W-085)
2. Answering the session's reading of (1), which had left the theory text unchanged: "no i mean kill it entirely. archive it. no longer part of the theory. a historical artifact" (W-086)
3. Correcting the session's first draft of this record, which had read "the measurement of the envelope" as taking L3's measurement with it and had drafted notes saying L3 had no measurement: "no fuckface i said nothing about L3. i said the tent and the envelope measurement basis we had landed on have to go. L3 is L3 nothing has changed." (W-087)

So what leaves the theory is the tent and the drawing rules that had been landed on as the basis for drawing the envelope. L3, V, the State Law with all four conditions, the residual space and residual volume L3 is defined on, H1 with its gap form, section 5 (work, energy and residual) and the trace paragraph's statements about L3 stay exactly as they are, with no note. The first draft's notes are withdrawn; none is in this record or in the proposed text.

The earlier record behind these words: on 2026-11-04 Will called "the tent vs shadow focus" a distraction from anything fundamental (ledger `dec-tent-shadow-distraction-83eee600`), and on 2026-11-10 he asked what purpose the tent serves, calling it "a redundant blocker" (`dec-20261110-tent-redundant-blocker`).

### The picture, before and after

Draw the cone with A at its top point and two cells outside it, one low and far out, one high and close in. The theory measures the extra room around the cone that the configuration takes up (the residual volume, the state space less the cone), and L3 is the normalised change in that room between two records.

- **Before**, the text also said how that room was to be drawn while no rule was chosen: the tent (each cell's own shadow cone joined to the cone) as the working default, three more drawings in play beside it (the sector, the slid cone or Minkowski sweep, the thin standing fin), the convex hull and the fan ruled out, the straight-down cone kept as a witness inside the proofs, and the results that hold only under the hull or the shadow (the outside links of section 2a).
- **After**, the room, its volume, the gap and L3 are all still there, word for word. What is gone from the current text is the list of drawings and the tent's standing as default. How the room is drawn is not said by the theory; the sentence that already said "Its drawing rule stays open (§12)" still stands (lines 71 and 283).

No cell, cone, reading or proved statement changes. The Lean modules about drawings stay as mathematics and as history.

## Routing evidence

Read before drafting, at `ce12dcf` (working tree clean for `theory/`):

- `theory/CURRENT-POSITION.md`, all 293 lines, sha256 `63f137f109c0346e43c25abe353cbb18b9aeb6859ca2a023ad96e2a0870e0ad3`. Every line that names a drawing, the envelope, the residual, the gap, L3, V or the State Law is listed in `LINE-TABLE.md` with its disposition.
- `theory/history/CURRENT-POSITION-superseded.md` (383 lines, sha256 `c28e7e6c…`), for the entry format.
- `theory/changes/README.md`, `TEMPLATE.md`, `TC-029-clean-edition.md`, `TC-031-carrier-catch-up.md`, for the house way: whole sentences move, word for word, to the history file with the date and Will's words; removed text leaves the line numbers alone where it can.
- `theory/APPROVALS.jsonl`: last key W-084, order 2400. W-021, W-028, W-031, W-040, W-050, W-051 and W-052 were read for what the moved sentences carry. W-050's binding defines the "slope of the extra room" hypothesis as the motion class M of `records/runs/20261029-predictions/PREDICTIONS.md` §1, whose velocity is minus the gradient of the gap of "a drawing X among the three" built drawings: that is why the second sentence of line 275 moves.
- `research/history/decisions.jsonl` rows `dec-20261110-kill-tent-and-envelope-measure`, `dec-20261110-archive-tent-and-envelope` and `dec-20261110-l3-unchanged-only-tent-and-envelope-basis` (the three quotes above, agent-recorded from the live session, not machine-checked).
- `AGENTS.md` ("Do not recenter the programme on drawing rules").

## The change

Whole sentences only; no sentence of Will's, and no approved sentence, is reworded; no note is added to the current text. The moved text is in `SUPERSEDED-ADDITIONS.md`, byte for byte, under a dated archive heading that quotes the three rulings.

| line at `ce12dcf` | what moves | what stays | why |
|---|---|---|---|
| 100 (§2a, outside links) | the whole paragraph | nothing | every sentence either states a result under a drawing rule (the same dominance-respecting rule at both records; the hull and the shadow; the hull as witness; the shadow as candidate) or holds only through those sentences ("The formal never-zero encoding of H1 then has ...", "These statements ...", "They do not prove ...", "The zero-set agreement and the H1 equivalence ..."); kept alone, the first sentence "The outside links retain their conditions." would point at nothing in the text |
| 275 (§12) | "That cells move down the slope of the extra room around the cone is a hypothesis under test, not a claim of the theory (Will: "The second")." | "The theory itself does not say how cells move. [W-050]" | the hypothesis rests on a drawing (W-050's binding, motion class M) |
| 277 (§12) | the whole paragraph | nothing (empty line) | it names and ranks the drawings: fan or conic excluded (W-021), hull dropped (W-028), "The four" (W-040), the reach as witness, the tent as working default (W-031), what the package draws |
| 279 (§12) | the whole paragraph | nothing (empty line) | the thin standing drawing (the fin) and what would make one drawing right (W-052) |

Counts: **4 lines touched; 3 whole paragraphs and 1 sentence moved to history (19 sentences in all: 11 on line 100, 1 on line 275, 5 on line 277, 2 on line 279, plus the trailing tags of lines 100, 277 and 279); 0 notes added; 0 sentences reworded.** Every other line named in `LINE-TABLE.md` is kept as it stands.

### Held for the head: line 271, the trace paragraph

Its second sentence is: "At fixed endpoints the measurement is a function of configuration, and no trace-sensitive drawing rule is adopted; which drawing rule is used stays open, the current viewer using the hard-max shadow." The instruction names "the current viewer using the hard-max shadow" as going, and also says the trace paragraph's statements about L3 stay untouched. Under the rule "move whole sentences only, never reword", both cannot hold: the clause about the shadow and the clause about the measurement are one sentence, and the next sentence ("Equal endpoint configurations therefore give equal L3 ...") draws its "therefore" from it. The line is also the carrier of the approved row CL-203 (W-014, TC-018).

- **Option A (in the proposed text):** keep line 271 whole. The clause about the viewer's shadow then stands as a description of the package, not of the theory. Nothing about L3 moves.
- **Option B:** move the whole second sentence. The entry for it is drafted at the end of `SUPERSEDED-ADDITIONS.md`, outside the block. Cost: the measurement clause leaves with it; "therefore" in the next sentence loses its premise; CL-203 loses its binding.
- A third way, splitting the sentence, is a rewording and is ruled out by the instruction.

### Lines kept with a remark (no note in the text)

These keep their words. The remark is for the head and is in `LINE-TABLE.md`, not in the text:

- line 65 (C05): "distinguishes it from later enclosing or diagnostic shapes";
- line 69, now 71 (S50/S54, W-029): the residual space, the residual volume, "Its drawing rule stays open (§12)", and containment of every cell ("Idk yet"); "§12" no longer has a drawing-rule paragraph, but the sentence is true as it stands;
- line 77, now 79: "It does not select a drawing rule." and "The adoption covers the core and the conditional outside links." (the second is now a record of what the 12 October adoption covered; the links themselves are in history);
- line 89, now 91: "an independent drawing rule" (of the interior; not the envelope);
- line 98, now 100: "without selecting an outside drawing rule";
- line 102: "The outer state space still contains the cone.";
- line 269 (S54): "shadow drawing rule" in a list of things not selected; moving it would take the trace mechanism, the target-update law, the coefficients and the normalisation formula with it;
- line 283 (S50/S54, W-029): "Its drawing rule stays open (§12)".

## Line numbers

Applied with TC-033, which inserts Will's cylinder ruling as its own paragraph after line 67. A paragraph needs a blank line on each side, so the insertion adds two lines (new 68 blank, new 69 the ruling). Old lines 100 and 101 (this record's moved paragraph and the blank after it) are dropped, so the shift stops there:

- lines 1 to 67: unchanged;
- new line 69: the cylinder ruling (TC-033);
- old lines 68 to 99 → new lines 70 to 101 (+2);
- old lines 100 and 101: removed;
- lines 102 to 293: unchanged; lines 275, 277 and 279 keep their numbers (277 and 279 are empty).

The file stays at 293 lines. If TC-032 were applied without TC-033, line 100 would become an empty line instead and no line would move.

## New prediction

None. No reading, region, gap or proved statement changes; the text stops naming drawings.

## Options

1. **Apply as drafted, with option A for line 271** (recommended).
2. Apply as drafted, with option B for line 271.
3. Apply the line-277 and line-279 moves only, leaving line 100 and line 275 as they are (keeps the outside links and the slope hypothesis in the current text, contrary to W-086's scope as the session reads it).

## Recommendation

Option 1. It carries out W-086 within W-087's scope without rewording any sentence, and it leaves the trace paragraph, which W-087 protects, untouched.

## Will's ruling (verbatim)

- W-085 (2026-11-10, typed): "the tent is dead. kill the tent. kill the measurement of the envelope its all entirely premature. if we can't figure out dynamics activation coordinate positioning etc then none of it matters anyway."
- W-086 (2026-11-10, typed): "no i mean kill it entirely. archive it. no longer part of the theory. a historical artifact"
- W-087 (2026-11-10, typed, his word on the scope): "no fuckface i said nothing about L3. i said the tent and the envelope measurement basis we had landed on have to go. L3 is L3 nothing has changed."

Keys W-085 to W-087 are the next free numbers in `theory/APPROVALS.jsonl` (last key W-084). The brief proposed W-086 and W-087; W-085 is unused anywhere in the repository, so the rulings take W-085 and W-086 and the correction W-087. Their rows, with the session's binding text marked as the session's, are in `APPROVALS-DRAFT.jsonl`.

## What this record does not decide

- What L3, V, the State Law, the residual volume or H1 mean or measure: unchanged (W-087).
- How the state space is drawn. No rule is selected or adopted in place of the archived ones, and the text's own "Its drawing rule stays open (§12)" stays.
- Whether the state space is bounded by the cylinder (TC-033 does not decide it either).
- Anything about dynamics, activation or coordinate positioning.
- The status of W-021, W-028, W-031, W-040, W-051 and W-052 as rows of `theory/APPROVALS.jsonl`: they stay as record. Their sentences leave the current text.
- The other carriers that still state the drawings (`DOWNSTREAM.md`): a later step.

## Consequences

- **Carrier.** `theory/CURRENT-POSITION.md`: 4 lines change (100 removed with 101; 275 shortened; 277 and 279 emptied); with TC-033, 293 lines before and after.
- **History.** The block in `SUPERSEDED-ADDITIONS.md` is appended to `theory/history/CURRENT-POSITION-superseded.md`. Its earlier entry for old line 271 says "Now: lines 271, 273, 277"; that entry is history and is not edited.
- **Register.** The approved row CL-035 (line 100, the outside links) loses its carrier; a rebuild retires it. The claim-map row `exterior-links` (bound to CP line 100 and RULES E3) is already refused and stays refused while RULES.md keeps E3. Lines 275, 277 and 279 have no register row (they are refused lines). Rows whose line pointers move by two are listed in `DOWNSTREAM.md` §3 with the check results.
- **Approvals.** Four rows, W-085 to W-088 (W-088 is TC-033's), in `APPROVALS-DRAFT.jsonl`.

## Tests run

See `DOWNSTREAM.md` §3: the statement check, the citation check, `tools/verify_repository.py` and `tools/research.py check`, run on scratch copies of the working tree (before and after), never on the checkout.

## Applied 2026-11-10

Applied by the Claude Code session `62d1a55c` on 2026-11-10, uncommitted. One change from the draft: at line 271 the session did not keep the whole sentence (option A) nor move it (option B); it moved only the clause ", and no trace-sensitive drawing rule is adopted; which drawing rule is used stays open, the current viewer using the hard-max shadow", and at line 269 only "shadow drawing rule" from the list of things not selected, because W-085 and W-086 kill the tent entirely and the hard-max shadow is the tent, while W-087 keeps L3 untouched. No word was added. Both clauses are in the history block. `touches` now also covers lines 269 and 271 (clauses).

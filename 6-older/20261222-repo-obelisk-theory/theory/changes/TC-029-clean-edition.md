# TC-029 The clean edition of the approved text: current sentences stand alone, superseded ones move to a dated history

```text
id: TC-029
status: applied
from: [TC-020, TC-025, TC-026, TC-027, TC-028]
touches: [CURRENT-POSITION.md lines 5 7 23 25 27 31 35 37 49 59 61 69 77 95-98 100 102 108 110 120 122 140 146 150 154 245 247 271 275 (old numbering; old 271 becomes 271-279, old 272-285 become 280-293), history/CURRENT-POSITION-superseded.md (new)]
level: core
ruling: W-067 (Will, 2026-10-29, head session obelisk-head-handover-a8d468, button "Yes, both") authorises the clean edition; the three added statements are W-038 "No" (2026-10-27), W-050 "The second" and W-052 "Leave it, and I do not know yet" (2026-10-29); two clauses at line 277 move to history under W-051 "Favored only" (2026-10-29)
```

tracker #106. Owner alpha-trion. Reviewer starscream. Run folder `records/runs/20261029-clean-edition/`: `brief.md` is the head's brief; `RESULTS.md` has the counts, checks, register and pins; `WILL-TABLE.md` is the before/after table for Will; `review.md` is starscream's review (pass with fixes, eight findings), whose fixes are applied here (see "Review fixes" below). **Applied 2026-10-29** in the head session's worktree; not committed by the owner, and it reaches `main` only on Will's word.

## Context

On 2026-10-29 Will clicked "Yes, both" (W-067). The message behind the button, drafted by the head, read: "Yes to both: first apply my four 15 October wordings that never reached the text, then clean up the approved text so every current sentence stands alone, old sentences moved to a dated history. Show me every changed sentence before and after." TC-028 was the first half; Will confirmed it ("ok yes confirm", W-068). This record is the second half.

Since 2026-10-22 each later ruling sat in `theory/CURRENT-POSITION.md` as a dated note beside the old sentence it superseded, and the old sentence stayed in place as history. Inventory A of the organization exercise (`records/runs/20261029-organization/inventory/A-theory-carriers.md` §3 P1) gave the examples:
- line 61, "Content fixes the ray (height and direction) at every moment", had no marker of its own; its withdrawal was in a note on line 59;
- line 271 was one paragraph of about 1,000 words holding the trace ruling, TC-020's summary and the TC-025, TC-026 and TC-027 notes;
- four sentences appeared twice, in §2 or §3 and again in §4.

### The picture, before and after

**No shape changes.** The edition moves words; it does not move a cell, the cone, the drawn region, the gap, a reading or a proved statement.

Take the one sentence that speaks most directly about a picture: where a cell may be, and how far out it is.
- Draw the cone, A at its top point, and one cell outside it at height 0.3, a distance 0.9 from the axis. The surface at that height is 0.7 from the axis, so the cell is 0.2 beyond it.
- Next moment, draw the same cell at height 0.5, 0.6 from the axis, turned a quarter-turn. The surface there is 0.5 from the axis, so it is 0.1 beyond it.
- **Before**, line 61 said content "fixes the ray (height and direction) at every moment", so the second drawing was not allowed. A note two lines up said that sentence was withdrawn on 2026-10-22 and that height and direction may change.
- **After**, line 61 says only what holds: Will's words ("we're ditching the fixity of the height when measuring the departure ray."), a cell's height and direction may both differ between moments, and departure is measured from the surface at the cell's current height. The old sentence is in the history file with its date and Will's words.

Both drawings were allowed since 2026-10-22, and both are allowed now. Only where the reader finds that out has changed.

## Routing evidence

Verified on the worktree at `1b25041` before any edit:
- `theory/CURRENT-POSITION.md`: 285 lines, sha256 `27eb5bfe…`. All 31 lines this record changes were read in full. Their pre-note text was read at the TC-020 commit `21b654b` and checked against the notes.
- Every ruling the notes cite was read in `theory/APPROVALS.jsonl`: W-014, W-016 to W-029, W-031, W-038, W-040, W-050 to W-056 and W-067. Their verbatim words are quoted in the history file from that file.
- The register rows bound to these lines were read in `theory/CLAIMS.jsonl`, with their `tc_applied` and `tc_note` fields. TC-023's register notes give the cell readings ("'expressions' reads 'cells'") that this edition writes into the text where the line's own note already said so.
- The two broken links: `APPLICATIONS-AND-SOURCE-HISTORY.md` is listed in `theory/current-source/PRESERVATION.json` under `current-source/s53/`, but it is in no folder of this repository. `../ideate-closeout-669/OBLIGATIONS.md` is outside this repository and absent. Both are now named and marked "(file not in this repository)".

## The edition

The full before and after of every changed sentence is in `records/runs/20261029-clean-edition/WILL-TABLE.md`. The old lines are in `theory/history/CURRENT-POSITION-superseded.md`, one entry per line, byte for byte. The rules applied:

1. **A dated note's current sentences stand alone.** The note's framing ("**Superseded 2026-10-22 (TC-020, W-018):**", "*For cells (TC-020):*", "**Answered 2026-10-29 (TC-026, W-054):**") moves to history. The sentences that say what holds now stay, with their ruling keys inline or in the paragraph's trailing tag. The sentences that only say what changed when also move to history ("Not revised, not retired.", "This note concerns those two items only.").
2. **A superseded sentence moves to history whole.** Examples: S47's two sentences on line 25; S24's bold gloss on line 108; the first sentence of line 61; "The theory names no smallest unit of content." on line 37; the two §2a bullets marked inapplicable to cells (old lines 96 and 97); the necessary-event and mixed-window sentences of line 100; "The hull and shadow rules remain candidates."; at line 277, "and a test on real motion is to decide" and ", so a test built on the package now could choose only among three" (W-051, "Favored only": no test selects the drawing, the choice stays Will's). A note sentence that only points at a moved result moves with it, so that the line it was on stands alone: at line 98, "this is not a complete route list" and "The Lean theorems stand for the fixed-ray encoding."; at line 100, "the necessary-event and mixed-window sentences fail as claims under the hull and shadow rules".
3. **The unit word changes only where the line's own note gave the cell version.** Line 27 ("for cells the same holds"), line 49 ("For cells (TC-020) the same two readings hold"), line 61 ("a cell is compatible with A when ...") and line 102 ("for cells: the application declares how it identifies the same cell") now say "cell". Lines whose note gave no cell version, or that had no note, keep "expression" as approved (59, 65, 69, 83 and §2a, 231, 239, 269, 283). §2a keeps its reading sentence, without its date: "expression" there is the adoption's own wording and reads "cell". See "What this record does not decide".
4. **A line whose note was only an aside returns to the words it had before the note.** Lines 59, 110, 120 and 122 are again exactly as Will approved them. Each note is in history. The line-120 note was not wholly an aside: its last two sentences are W-055's binding ("An application may measure activation, or break it down, as it declares; the theory's L2 is the value it supplies. The aggregation characterization filed in TC-020 stays evidence only and does not apply."). They stand, word for word, at line 273, after the sentence that records W-055. They are not put back on line 120 because that line is bound by its exact words to the register row CL-044 (S44): adding sentences there would change the row's key, so a rebuild would retire CL-044 and either refuse the line or mint W-055's words under S44's approval.
5. **Exact duplicates.** The first copy is kept. The second becomes an empty line, so that no line before 271 moves. The four pairs inventory A named are 19/150, 33/140, 118/146 and 120/154. Two more pairs are the same words apart from a list marker and a trailing tag: 152/245 ("L3 is read from what the two records show; ...") and 122/247 ("Agents are where an application may break L2 down ..."). The register already binds each pair to one row, so the rows are unaffected.
6. **Line numbers.** Lines 1 to 270 keep their numbers. Removed text leaves an empty line, and the certificate bullet moves from 98 to 96 so that §2a's list stays one block. This keeps valid every reference to these line numbers: the register's two claim successions to line 35, the claim-map binding "CP L73", the comparison table and the change records. Old line 271 becomes five paragraphs (271, 273, 275, 277, 279), so old lines 272 to 285 move down by eight. The comparison table's rows D12 and J12 to J14 already cited those lines two off.

## The three added statements

Each states, in the words of its binding in `theory/APPROVALS.jsonl`, a ruling of Will's that was in no carrier (inventory A §3 P2):
- **Line 140 (W-038, "No", 2026-10-27):** "A reading belongs to its stretch and is never added to another; there is no additivity requirement on readings (Will: "No"). [W-038]". The binding says "a reading belongs to its stretch and is never added to another; no additivity requirement on readings"; the sentence adds only "there is" and Will's word.
- **Line 275 (W-050, "The second", 2026-10-29):** "The theory itself does not say how cells move. That cells move down the slope of the extra room around the cone is a hypothesis under test, not a claim of the theory (Will: "The second"). [W-050]". This is the binding's first sentence word for word, then its second sentence shortened. TC-026's note on line 35 already pointed here ("Nothing here says how cells move (W-050)").
- **Line 279 (W-052, "Leave it, and I do not know yet", 2026-10-29):** "The thin standing drawing (the fin) stays among the drawings in play as listed but unbuilt; no shape is picked for it and no build is scheduled. Will does not yet say what should be true of the extra room around a point that would make one drawing right and the others wrong; no purpose for the drawing is adopted (Will: "Leave it, and I do not know yet"). [W-052]".

W-051 ("Favored only") is about how results are reported, and per the brief no statement of it is added. It does supersede two clauses of TC-025's note that the first draft of this edition kept at line 277 ("and a test on real motion is to decide", ", so a test built on the package now could choose only among three"); they are moved to the history entry for old line 271 (review finding 1). Removing them adds no word of W-051's. Line 277 now says: "Nothing is chosen among the four; the tent stays the working default (W-031). The package draws three of the four (tent, sector, sweep); the fin is not built."

## New prediction

None. No cell, region, gap, reading or proved statement changes.

## Options

None was put. Will authorised the edition (W-067) and ruled the three added statements earlier (W-038, W-050, W-052). This record carries them out; it proposes nothing.

## Recommendation

Not applicable (see Options).

## Will's ruling (verbatim)

- W-067 (2026-10-29): "Yes, both". This was a button click; its message, drafted by the head, is quoted under Context.
- W-038 (2026-10-27): "No".
- W-050 (2026-10-29): "The second".
- W-052 (2026-10-29): "Leave it, and I do not know yet".
- The rulings whose notes this edition turns into standing sentences are quoted, with their dates, in `theory/history/CURRENT-POSITION-superseded.md`. They are W-016 to W-020, W-022 to W-029, W-040, W-051, W-054 and W-055.

## Consequences

- **Carrier.** `theory/CURRENT-POSITION.md` goes from 285 to 293 lines. Of the old lines, 31 change or are removed and the rest are byte-identical at their place. No sentence is new except the three added statements and the two link sentences.
- **History.** `theory/history/CURRENT-POSITION-superseded.md` (new) holds the 31 old lines byte for byte. Each entry gives the line number, the date, the ruling (key and Will's words), what moved and where the current content stands.
- **No new content.** `records/runs/20261029-clean-edition/check_no_new_content.py` passes (`outputs/10-no-new-content.txt`). It fails on each of three planted faults (`outputs/11`).
- **Register.** No row of `theory/CLAIMS.jsonl` is edited. Rebuilding from the clean carrier gives the same statement, status and approval for every row that the current snapshot already matches. Three rows lose their binding: CL-005, CL-022 and CL-038, whose keys hash the superseded sentences on lines 23, 61 and 108. So `check --statements` reports INCOMPLETE: W-017, W-018 and W-019 "rule on unknown or retired id". Without the index row it also reports "TC-029 missing from index". A candidate, `register_fix_candidate.py`, re-keys the three rows to the hash of their line's current text. It was tested on a scratch copy; the owner did not apply it, and the head applied it with the index row and `pins_candidate.py` as bookkeeping under W-066 (RESULTS.md, "Applied by the head"). With it, the check returns 57 differences instead of 59 (0 statement, 0 status, 1 approval as before; 18 gone instead of 21; 10 added instead of 9; 28 refused as before). No row's statement, status or approval changes. Details and the pins the candidate would need: `RESULTS.md`, "Register".
- **Research contract.** `CURRENT-POSITION.md` is excluded from the research checker (`program_scope.json`), so only the pinned document set changes: 119 → 121, adding the history file and this record. THEORY.md is untouched, so no theory block is added.
- **Line pointers that moved (not edited here).** Lines 1 to 270 keep their numbers; old lines 272 to 285 moved down by eight. Fields that still name the old numbers now point at other text:
  - in `theory/CLAIMS.jsonl`, the carrier-line fields (`carriers`, `approval.carrier`) of CL-087 (273, now 281), CL-089 (277, now 285), CL-090 (279, now 287), CL-091 (281, now 289) and CL-198 (275, now 283), and of the retired CL-088 (273). The statement check does not compare these fields; its information line counts them;
  - in `design/THEORY-TEXT-COMPARISON.md`, D12 (L273; the sentence is now at 283), J12 (L275, now 285), J13 (L277, now 287) and J14 (L279, now 289). These rows were already two lines off before this edition.
  - Dated records and change records that cite old lines 271 to 285 keep their old numbers as history; the trace paragraph is still at line 271.
  Re-pointing them is for tracker #48 or a bookkeeping pass.
- **The rebuild-side row at line 31.** With the clean edition a rebuild mints a row at line 31, CL-210, "approved under S54", because the line lost only its dated aside. Its text is CL-193's S54 sentence with "cells" for "expressions", the reading TC-023 recorded on CL-193. CL-210 is CL-193's successor, a statement that differs, not a new approval of S54: Will approved the cell reading only through TC-023. Nothing is adopted while `claims_register.py build` is never run; if tracker #48 rebuilds, CL-210 is to be treated as CL-193's successor (review finding 6). *Note 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, workstream P5, after review R2, `records/runs/20261113-register-sync/review.md`, finding 9):* the id CL-210 was assigned on 2026-11-13 to line 49; line 31 binds to CL-193 itself (tracker #211).

## What this record does not decide

- **The remaining "expression" words in undated sentences** (lines 59, 65, 69, 83, §2a, 231, 239, 269 and 283). TC-023 recorded their cell readings only in the register; none of these lines carried a note giving the cell version. Writing those readings into the text is a further edition, not this one. Two of the lines also have constraints. In §2a, the W-015 proof-status sentence ("The circle-segment formula is proved for one expression ...") is bound to the register by its exact words (`claims-bindings.json` `cp_span_approvals`). And the §2a heading names "expressions" while the register's section approvals key on that heading.
- **Results proved for the older picture, in which a cell's height was fixed.** The two §2a bullets of old lines 96 and 97 ("only each content's outermost expression affects the interior"; "A rise in interior residual requires some content to appear or move out ...") and the two outside-link sentences of old line 100 (the necessary-event conditions and the mixed window) belong to the 12 October interior adoption. They fail for cells, and TC-020 marked them so; they are still proved for the older picture (the fixed-ray encoding in Lean). This edition keeps them out of the current text and in the history file. Whether they come back, marked as results for the older picture, is Will's choice; WILL-TABLE.md puts it to him (review finding 3).
- **Asked again and still open.** W-036 ("Leave it"), W-037 ("leave it"), W-039 ("No new word (yet)"), W-053 ("Still don't know") and W-056 ("I'm still unsure on this") are not added. Inventory A §4 R2 suggested a line each; the brief did not ask for them.
- **THEORY.md, RULES.md and the Lean** are not touched. No sentence of the clean edition needed a sentence that only THEORY.md has.

## Tests run

Counts and outputs are in `records/runs/20261029-clean-edition/RESULTS.md`, "Checks".

## Questions for Will

One, put in WILL-TABLE.md: keep the results proved for the older picture out of the current text, or bring them back marked as results for that picture. It does not block this record. One point is for the head to put to Will or not: whether to carry the register's cell readings of the undated sentences into the text. Both are listed above.

## Review fixes (2026-10-29)

starscream's review (`records/runs/20261029-clean-edition/review.md`, pass with fixes) found eight points; all are applied, nothing new is said and no question of meaning is decided:
1. Line 277: the two clauses W-051 superseded moved to history (see "The three added statements").
2. The W-038 sentence at line 140 is described everywhere as it stands, the binding's words with "there is" and Will's word; the gloss the head removed before commit is no longer described as present.
3. Lines 98 and 100 stand alone; the results for the older picture stay in history and are put to Will (see "What this record does not decide").
4. The run folder's copy of the old carrier is `outputs/old-CURRENT-POSITION-1b25041.txt`, so the research checker no longer reads it as a document.
5. Moved line pointers listed under Consequences.
6. CL-210 named as CL-193's successor under Consequences.
7. W-055's two binding sentences restored, at line 273 (rule 4 above says why not at line 120).
8. WILL-TABLE.md's wording corrected.
The checks after the fixes are in `RESULTS.md`, "Review fixes".

## Will's word W-069 (2026-10-29)

tracker #106. Will, typed: "i approve the organizational cleanup separately from any changed mathematical claims." (W-069, `theory/APPROVALS.jsonl`). The organization of this record is approved; no change to which mathematical claims the text makes is approved by it. The edition was therefore made purely organizational (alpha-trion, at the head's brief):

**The picture.** Take the older picture, in which each content had one fixed line out from the top point and its appearances only slid along that line. There, only the outermost appearance on each line shapes the part of the cone the configuration carves out, and that part can grow only if something appears or moves outward. Now take a cell, which may change height and direction: one cell moving inward can make the carved part grow. Before W-069 the current text kept only the second statement and sent the first to history. Now both stand, the first word for word and opened with "Fixed-ray encoding, inapplicable to cells", the second after it as before. No shape, reading or proved statement changes; the text again states every result it stated before this record.

1. **Results for the fixed-ray encoding restored, marked.** Old line 96's result, old line 97's three sentences and line 100's two outside-link sentences (the necessary event conditions and the mixed window) stand in the current text word for word, each after the lead-in "Fixed-ray encoding, inapplicable to cells (…):" made of the old lines' own words. The §2a list is back in its old layout (lines 96, 97, 98; the certificate bullet returns to line 98), so rule 6's "the certificate bullet moves from 98 to 96" no longer holds. Line 97 keeps its cell sentence and points back at the results ("this is not a complete route list"), followed by "The Lean theorems stand for the fixed-ray encoding."; line 100 keeps "For cells (TC-020), the necessary-event and mixed-window sentences fail as claims under the hull and shadow rules: …". Line 77 keeps "except where a bullet is marked inapplicable to cells". Where rule 2 and "What this record does not decide" above say these results leave the current text, read: they stand in it, marked; the question in "Questions for Will" is answered by W-069.
2. **Every rewrite classified.** Each of the 30 rewritten sentences, and each of the 74 old sentences the edition had moved only to history, was read and classified as wording only or as a change in which mathematical claim the text makes. One was the second kind: line 35's "Nothing here says how cells move (W-050) or whether agents persist across moments." was dropped, which stops the text limiting the agent definition's reach (nothing else says the definition is silent on whether agents persist; line 31, which the history entry had cited, does not mention agents). It is back at the end of line 35, word for word, and put to Will as its own question in `records/runs/20261029-clean-edition/MATH-CHANGES-HELD.md`, with the borderline changes found to be wording only.
3. **Records.** `apply_clean_edition.py` (still run on `git archive 1b25041`) writes the carrier and the history file; the history entries for old lines 35, 77, 96, 97, 98 and 100 now say what stands and cite W-069. `manifest.json` has a new kind, "marked" (four entries), which `check_no_new_content.py` checks: the old sentence word for word after a lead-in whose words occur in the named old lines.
4. **Register.** No row is edited and no statement, status or approval changes. Lines 35, 77, 91 and 100 were already refused and stay refused with new text; line 98 rejoins line 91's block, as before this record. `check --statements`: 56 differences (0 statement, 0 status, 1 approval, 18 gone, 10 added, 27 refused). The snapshot re-pin is a candidate, `pins_candidate_w069.py`; checks in `RESULTS.md`, "Will's word W-069".

## Head's corrections after review-w069 (2026-10-29)

1. **The held question is withdrawn.** The sentence restored on line 35 ("Nothing here says how cells move (W-050) or whether agents persist across moments.") stays in the text, but dropping it had lost no claim: line 31, in both the old and the new text, already says "Whether agents persist across moments is empirical." So there is no question for Will here, and nothing in this record or `MATH-CHANGES-HELD.md` should be read as one.
2. **The marker on the two outside-link results (line 100) is narrowed** to the old text's own scope: it now reads "Fixed-ray encoding; for cells the necessary-event and mixed-window sentences fail as claims under the hull and shadow rules (TC-020):", words taken from old line 100. The earlier marker "inapplicable to cells" claimed more than the old text did for these two (for every drawing, not only hull and shadow). Manifest entries 24 and 25 now take their marker words from old lines 97 and 100; the no-new-content check passes.
3. **Pins:** the line-100 refused-line fingerprint `ae93a3f3…` → `6e4ce7f4…` and the differences hash `8b8ba0e4…` → `e5f6979f…` re-pinned (no register row changed); `pins_candidate_w069.py` was applied at 3654815, so earlier "not applied" wording and the 26/109 count are superseded: the suite is 21 failed / 114 passed, the same 21; `check --statements` 56 differences (0 statement, 0 status, 1 approval).
4. Not fixed (low): the checking script would pass a planted label that reverses a meaning; labels were checked by hand in review-w069.

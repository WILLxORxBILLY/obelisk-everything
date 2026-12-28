# tracker #106: review of TC-029, the clean edition of theory/CURRENT-POSITION.md

```text
reviewer: starscream    owner: alpha-trion (head applied the addendum changes)    date: 2026-10-29
reviewed commit: 1e1f32f (tip of claude/obelisk-head-handover-a8d468); old text = 1b25041:theory/CURRENT-POSITION.md
read-only apart from this file; nothing committed; claims_register.py build never run
```

## Verdict: PASS WITH FIXES

The edition does what W-067 asked, mechanically and almost entirely in substance. Every changed old line is in the history file byte for byte, with dates and Will's words as APPROVALS.jsonl records them. No statement, status or approval in the register changed. The suite is back to the same 21 failures. One kept sentence is a real slip, though: line 277 still says a test on real motion "is to decide" the drawing, which W-051 superseded, and the edition removed the date that used to show it was older. Four record defects also need fixing before the table goes to Will.

## Three plain sentences for Will (draft, for after the fixes)

The approved theory text now says, at each place, only what holds today. Every older sentence that a later word of yours replaced, and every dated note, is moved word for word to a separate history file with its date and your words. Nothing new is claimed except three short sentences that write down answers you already gave: readings over one stretch of time are never added to another; the theory itself does not say how cells move; and the thin standing drawing stays listed but unbuilt, with what the drawing is for not yet decided. Six repeated sentences are removed, and two links to files that are not in the repository are labelled as missing. One change needs your eye: a few results that were proved for the older picture, where a cell's height was fixed, are taken out of the current text and kept only in the history file, because they do not hold for cells.

## What I reran

| check | result |
|---|---|
| `check_no_new_content.py . <git show 1b25041:…>` | PASS; counts match RESULTS (kept 290 + 10 moved, rewritten 28, new 5, link 2; 73 old sentences only in history) |
| `apply_clean_edition.py` on `git archive 1b25041` | reproduces the committed carrier and history file byte for byte; `application.patch` reverses cleanly on HEAD |
| History file, independent script | 31 entries, one per changed old line. Every code block equals the old line byte for byte. Every quoted "Will: …" equals the APPROVALS `verbatim` (0 mismatches). Every line 1–270 that differs has an entry. Old 272–285 equal new 280–293, apart from the entry for old 275. |
| `check --statements` | exit 1, **57 differences (0 statement, 0 status, 1 approval CL-206, 18 gone, 10 added, 28 refused)**, differences sha256 `d0e9235b…`, register `3d7386ab…`; the gone set is the old one minus CL-021, CL-039 and CL-203, with no row newly gone |
| `check --citations` | PASS |
| CLAIMS.jsonl diff, field by field | only the `key` field of CL-005, CL-022 and CL-038 changed |
| check-script suite | **21 failed / 114 passed**, 76 subtests; failing names identical to `outputs/01-failing-before.txt` |
| `check_research.mjs` (SETUP.md §5 loader) | pinnedDocuments **121 / `21239f43…`** = contract pin; but **20 errors, not 9** (finding 4) |
| `node --test test_research.mjs` (loader via `NODE_OPTIONS`) | 15/16, the CLI test failing as at baseline. With `--import` alone the child process misses the loader and 2 fail; that is an environment artefact. |
| Adversarial plant (scratch copy) | Changing "cannot be read" to "can be read" in the line-37 rewrite, carrier and manifest together, **passes** the check. A changed kept sentence (line 61, "not" dropped) fails it. So the check proves where the words come from, not their meaning; the owner says so. I therefore read all 28 rewrites myself. |

## Findings, ranked

**1. (Major) Line 277 keeps a sentence a later ruling superseded, and now presents it as current.** "the tent stays the working default and a test on real motion is to decide (W-031)" and "so a test built on the package now could choose only among three" are W-031's position. W-051 (2026-10-29, "Favored only") binds: "No test, synthetic or on real motion, selects the drawing … the choice remains Will's … W-031 stands: the tent is the working default until then." Before the edition, these words sat inside a note dated 2026-10-27, so a reader could see they came before W-051. The edition strips that date and stands them alone. New line 5 then says Will's "later rulings are applied in the text", which is false for W-051. This is not a question for Will: under W-067 a superseded clause moves to history. Removing it adds no W-051 content, so the brief's "do not add W-051" is respected. *Fix:* move the two clauses to the history entry for old 271, citing W-051 (Will: "Favored only"). Keep "the tent stays the working default (W-031)" and "the fin is not built". Add a row to WILL-TABLE §(a).

**2. (Moderate) The head's removal of "(its window)" is not carried through the record, so WILL-TABLE tells Will something false.** `WILL-TABLE.md` line 58 says "In the first, "(its window)" is my addition"; the text has no such words. TC-029 line 57 still explains why the gloss "is added", the `manifest.json` "why" for line 140 still describes it, and RESULTS gives the carrier's after-sha as `569a5f…` while the committed file is `a3b35e0f…`. *Fix:* delete the WILL-TABLE sentence, correct TC-029 and the manifest "why", and put the committed sha in the addendum.

**3. (Moderate) §2a: line 98 does not stand alone, and the removal of adopted results is not put to Will plainly (owner's question 4).** Old bullets 96 and 97 belong to the 12 October adoption (INTERIOR, "this was a valid pass and it belongs in the theory formally"). The edition moved them to history: "only each content's outermost expression affects the interior" and "A rise … requires some content to appear or move out …". New line 98 still refers to them: "appearance, cessation and moving in or out are not a complete route list" and "The Lean theorems stand for the fixed-ray encoding". Neither the list nor the theorems now appear in the text, which fails W-067's own test, "every current sentence stands alone". Line 100 removes the necessary-event and mixed-window sentences in the same way. Calling these "superseded" is defensible, since W-017 and W-025 removed the fixed ray that the statements assume. Still, they are approved results that remain proved for the older encoding, and TC-020 chose to keep them, marked. WILL-TABLE rows 14 and 15 say only that they "do not apply to cells", not that they are still proved for the older picture. *Fix:* either restore the two bullets' first sentences, marked "for the fixed-ray encoding, not for cells" (old words only), or keep the removal. In both cases make line 98 self-contained, and state in the table, in plain words, that proved results for the older picture leave the current text. Will decides which, and the drafted third sentence above surfaces it.

**4. (Moderate) The committed copy of the old carrier adds 11 research-checker errors.** `outputs/old-CURRENT-POSITION-1b25041.md` is Markdown with relative links that resolve wrongly from the run folder. At 1e1f32f, `check_research.mjs` reports 20 errors: the 9 at baseline plus 11 "missing or outside target" in that file. RESULTS and the addendum say "the same 9 errors"; that was true of the scratch copy, not of the commit. *Fix:* rename it to `.txt` (or drop it, since `git show 1b25041:theory/CURRENT-POSITION.md` reproduces it), update the How-to-check command, and rerun.

**5. (Low to moderate) Moved line numbers leave stale pointers that the record does not name.** Lines 1–270 are stable (checked). Old 272–285 moved by 8, so in the committed register the carrier-line fields of CL-087 (273→281), CL-089 (277→285), CL-090 (279→287), CL-091 (281→289) and CL-198 (275→283) now point at other text. For example, CL-089, approved under S39, points at line 277, which now holds the drawing-rule paragraph. CL-088 (retired) also cites 273. The statement check does not compare these fields; its information line went from "carriers 2, approval 3" to "carriers 10, approval 8". `design/THEORY-TEXT-COMPARISON.md` J12, J13 and J14 (L275/L277/L279) now land on the W-050 motion sentence, the drawing paragraph and the W-052 sentence. TC records citing "line 271" are dated history and still find the trace paragraph there. It matters only for anyone navigating by line number, but it should be written down. *Fix:* list it under Consequences in TC-029 and RESULTS, and leave the re-pointing to #48 or a bookkeeping pass.

**6. (Low) Register bookkeeping: the re-keying is bookkeeping, and the test change should be recorded.** I verified that only three `key` fields changed, with no statement, status or approval change. That matches TC-028's precedent and does not change what the register says is approved. The new rebuild-side row is a different kind of change. The test now pins that a rebuild *mints* CL-210, approved under S54 with "cells" for "expressions", where the old assertion was that no CL row is minted. Nothing is adopted while build is never run. But if #48 ever rebuilds, CL-210 would appear as a fresh S54 approval of words Will approved only through TC-023's reading. *Fix:* note in #48 that CL-210 is CL-193's successor ("statement differs"), not a new approval.

**7. (Low) W-055's binding sentences left the current text as an "aside".** The line-120 note held "An application may measure activation, or break it down, as it declares; the theory's L2 is the value it supplies. The aggregation characterization … stays evidence only and does not apply." These are W-055's binding words, and they are current. Lines 120, 122 and 273 imply most of this, but the final sentence is now only in history. *Fix (optional):* keep those two sentences at line 120.

**8. (Low) WILL-TABLE wording.**
- The summary says the two links are "fixed"; they are labelled missing.
- The summary does not mention finding 3.
- Descriptive cells use "L2" (row 21, "coverage beside L2") and the header uses "TC-029". Under the plain-words rule, keep labels to quotations and the record column.
- Line 35's trailing tag `[S48; S54]` now follows sentences that are W-054's reading. The `(W-054)` sentence after it saves traceability, so it is cosmetic.

## The owner's five questions

1. **Line 277 against W-051:** a slip; the head fixes it (finding 1).
2. **"(its window)":** resolved by the head's removal. "Stretch" sits right after line 138's "a reading represents state over a window", and those are the ruling's own words. The records still need fixing (finding 2).
3. **"a hypothesis under test" (W-050):** fine as is. These are the words of the option Will chose. The sentence states the hypothesis is *not* theory, so W-050's "No motion rule enters CURRENT-POSITION" is respected, and W-067 itself authorised a statement for W-050.
4. **§2a results for the older encoding:** genuinely Will's question, and it must be put plainly. Line 98 must be made self-contained either way (finding 3).
5. **Remaining "expression" words:** fine as is. That is a further edition, and §2a is bound to W-015 and its heading key.

## Semantic read (all 28 rewrites, the 3 new statements, the 6 duplicates)

Apart from findings 1, 3 and 7, no rewrite drops a "not", broadens or narrows a scope, or changes "expression" to "cell" without the line's own note giving the cell version. I checked lines 27, 49, 61 and 102 against their notes. Line 61 carries the W-022, W-023 and W-024 qualifiers intact, including "reading (c) is not ruled". The worked picture is correct: d = 0.9 − 0.7 = 0.2 and 0.6 − 0.5 = 0.1. Line 35 follows W-054's binding: "keeps its form with cells in place of content and expression". Line 273's open list loses exactly the items W-054 and W-055 answered. The three new statements use only their bindings' words; W-038 adds "there" and "(Will: "No")". The six duplicates are word-identical, apart from a list marker or a tag.

## Not checked

- Lean, `package/tests` and `check_all.py`; no Lean or package file changed.
- THEORY.md and RULES.md against the new text, beyond the line-number grep.
- The tracker itself; I took #106 from the brief.
- The date fields of history entries, beyond their first token.
- Records under `records/runs/` that cite old lines 271–285.

REVIEW: pass with changes (8 findings)

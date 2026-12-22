# TC-036 The angle test from A leaves the theory

```text
id: TC-036
status: applied
from: [TC-012, TC-019, TC-020, TC-029, TC-032, TC-035]
touches: [CURRENT-POSITION.md lines 3 (clause), 5 (clause), 65 (clause and sentence), 77 (whole), 79 (whole; his words added), 81 (two sentences), 83, 85, 87, 89, 91, 93, 95, 96, 97, 98, 99, 100 (whole), 102 (six sentences and tag), 104 (whole), 293 (sentence); history/CURRENT-POSITION-superseded.md (appended block)]
level: core
ruling: W-091 (Will, 2026-11-10, typed in the Claude Code session 62d1a55c), verbatim below
```

**Applied 2026-11-10** by the Claude Code session `62d1a55c` on Will's click "Yes, apply it" (ledger `dec-20261110-apply-angle-test-removal-click`), as option 1 with the ten open items settled by the session from the record (`records/runs/20261110-angle-test-out/SETTLEMENTS.md`: lines 3, 5, 65's second sentence, 102's three interior-share sentences, 104 and 293's first sentence go; line 65's first sentence, line 81's unit sentence and line 102's 45° sentence stay). Independent review: `records/runs/20261110-angle-test-out/review.md` (pass with changes, applied). Drafted No tracker issue (the owner's rules for this line of work do not use the tracker). Nothing applied, nothing committed. When applied, this file becomes `theory/changes/TC-036-angle-test-from-a-out.md` and gets an index row in `theory/changes/README.md` (a TC file missing from the index fails `claims_register.py check`); its `status` becomes `applied`. Every sentence in this record is agent wording except where Will's words are quoted, and those are quoted from `research/history/decisions.jsonl` or `theory/APPROVALS.jsonl` only.

## Findings first

1. Fourteen whole lines and parts of four more of the approved text state the angle test from A or rest on it: the whole of section 2a except a few sentences, and one clause of line 65. They move word for word to the history file; the lines stay as empty lines, so no line number changes. His words go at line 79.
2. Ten items (two of them on line 104) cannot be settled by the ruling alone, because each reads both as the angle test and as something else (the cone's inside as a solid, a unit convention departure also uses, a rule that nothing inside the cone is a reading, the open meaning of the 45° sides, two history sentences, and the title and publication lines that name the 12 October adoption). They are kept in the proposed text and listed for his word with both readings (`LINE-TABLE.md`).
3. Applying the change needs one binding fix in the same step: the claims register rebuild stops (exit 2) until the circle-segment span binding (W-015) is removed from `theory/claims-bindings.json`. With it removed, the rebuild re-binds the kept sentences of lines 81, 102 and 104 to the section-2 approval of 2026-10-11 instead of the 12 October adoption, because the section heading is gone (`DOWNSTREAM.md` §3).
4. In Lean, the sector drawing `Sec` is built on the direction-closure certificate, so every result about the sector drawing rests on the angle test; 20 of the 27 modules in the build root and 13 of the 21 outside it are affected. `OutsideComplexity` is not (`DOWNSTREAM.md` §2).

## Context

On 2026-11-10 Will asked: "what does "oppose" mean? what is the meaning behind drawing a line between A and a cell? how does the apex of the cone share spatial meaning with the expressionspace?" (ledger `dec-20261110-expression-sits-cell-is-unit`). The session answered that the approved text's "opposes" means only that two arrows drawn from A are more than a right angle apart, that he had never given that test a meaning, and that the section was agent wording adopted on 12 October on his words "this was a valid pass and it belongs in the theory formally" (`INTERIOR`). He then ruled (W-091, below), and clicked "Yes, draft it" on the session's question "Draft the change that takes the angle test out of the text, and list what it takes down with it?" (the session's wording; ledger `dec-20261110-draft-angle-test-removal-click`). The click authorises this draft only.

The same day he corrected the session: "i'm pretty sure that expression is still the word for what sits in the space. "cell" is the unit of space." The one sentence of the approved text that read "expression" as "cell" (line 79) leaves with this change; the correction is otherwise not applied here. His question of the same day about what "distance" now means is a question, not a ruling, and is not answered here; departure stays as written.

### The picture, before and after

Draw the cone with A at its top point and one cell outside it, low and a little way out from the surface.

- **Before**, the text did something more with that picture. It drew an arrow from A to the cell, and an arrow from A to every point inside the cone. Wherever the two arrows were more than a right angle apart, the text said the cell "opposes" that inside point. The inside points no cell opposes were called the accounted interior; the rest was the interior residual, with a volume and a share of the cone, and a list of proved results about how that share behaves (zero exactly when every cell is on the surface, at most half the cone for one cell, a formula for one cell, an ordering by direction). The text also said that the cone's inside is accounted for by the cells in this way.
- **After**, the cone, its surface, the cell, its height, its direction around the axis and its departure (how far it is from the surface at its height) are all still there, word for word. No arrows from A are compared. The text no longer says that the cells account for any part of the cone's inside, and it defines no interior residual or share. What the inside of the cone is stays unsaid, as the text already left it after W-089.

## Routing evidence

Read before drafting:

- `theory/CURRENT-POSITION.md` in the working tree, all 293 lines, sha256 `cae5cb0d42943b11207da6735b930ca66bc205ebe2bd7046a637c60c2699df83` (`ce12dcf` with TC-032 to TC-035 applied, uncommitted; identical to TC-035's proposed text). Every line that names the pairing, "opposes", the interior, IRV, ι, the share, the circle-segment formula, the certificate, the 45° angles, the apex or "from A" is in `LINE-TABLE.md` with its disposition.
- `theory/current-source/s53/CURRENT-POSITION.md` line 65: the S53 wording of C05 ended "No additional modeled interior is required merely because the reference cone has an interior."; the 12 October adoption replaced that sentence with "The interior is not modelled independently; its accounted part is fixed by the expressions through the self-duality of the reference cone." The first sentence of line 65, "The cone and its interior are theoretical reference geometry.", is S53 wording.
- `theory/APPROVALS.jsonl` (sha256 `020146c1…`, 136 rows; last key W-090, order 2460; W-091 and TC-036 occur nowhere in the repository): `INTERIOR`, `INTERIOR-SCOPE`, W-015 (the circle-segment span), W-020, W-085 to W-090 (house form).
- `research/history/decisions.jsonl` (sha256 `c8ff56d0…`) rows `dec-20261110-angle-test-from-a-out`, `dec-20261110-draft-angle-test-removal-click`, `dec-20261110-expression-sits-cell-is-unit`.
- `theory/history/CURRENT-POSITION-superseded.md` (560 lines, sha256 `3e54c41dce0a7d16…`), for the entry form; `theory/changes/TC-032`, `TC-034`, `TC-035`, `README.md`, `TEMPLATE.md`; `records/runs/20261110-fixed-cells/` (the drafting pattern).
- `theory/formalization/RULES.md` §E, `theory/claims-bindings.json`, `theory/CLAIMS.jsonl` (sha256 `6c143ce1…`), `.github/scripts/claims_register.py`, run on scratch copies (`DOWNSTREAM.md` §3).
- `records/runs/20261110-reconciliation/REGISTER.md` items R-7, R-14, R-15.
- `theory/proofs/lean/Obelisk/*.lean` and `Obelisk.lean`, read only (`DOWNSTREAM.md` §2).

## The change

Whole lines, sentences, clauses and one tag only, each moved word for word to `SUPERSEDED-ADDITIONS.md`; no sentence is reworded; the only new theory words are his. `LINE-TABLE.md` gives each piece's exact text and the reason.

| line | what moves | what stays |
|---|---|---|
| 65 | the clause `; its accounted part is fixed by the expressions through the self-duality of the reference cone` | the S53 sentences and `The interior is not modelled independently.` (his call), tag `[C05]` |
| 77 | the §2a heading | empty line |
| 79 | the whole paragraph on the 12 October adoption | his words: `Will: "the angle test from A has no meaning. it does not belong in the theory." [W-091]` |
| 81 | `For a place p = (x_p, h_p), its coordinates measured from A are (x_p, 1 − h_p). The pairing is:` | `Measure height and horizontal distance in one unit.` (his call) |
| 83 to 100 | the pairing, "opposes", the dual interior, the interior residual, IRV, ι, the lead-in to the core, and the six core results (lines 83, 85, 87, 89, 91, 93, 95, 96, 97, 98, 99, 100) | empty lines |
| 102 | the two circle-segment sentences, the circle-segment domain sentence and the tag `[W-020]` | the three interior-share sentences and the 45° sentence (his call); cell identity, the outer state space, A as the apex |
| 104 | `The adopted result supersedes them at this scope.` | the first and last sentences (his call) |

Counts: **18 lines change; 14 archived whole (77, 79, 83, 85, 87, 89, 91, 93, 95, 96, 97, 98, 99, 100); 4 archived in part (65, 81, 102, 104); 1 line takes his words (79); 10 items listed for his word (line 104 carries two); 0 sentences reworded; 0 notes added; 293 lines before and after; no line number changes.**

### Listed for his word (kept in the proposed text)

1. Line 3, the title's "and adopted interior result".
2. Line 5, "the later interior adoption" among what the edition incorporates.
3. Line 65, "The cone and its interior are theoretical reference geometry." (S53 wording; the cone's inside as a solid, or the accounted interior).
4. Line 65, "The interior is not modelled independently." (the adoption's wording; and whether the S53 sentence "No additional modeled interior is required merely because the reference cone has an interior." comes back).
5. Line 81, "Measure height and horizontal distance in one unit." (the pairing's first step, or a convention the departure formula and the 45° sides also use).
6. Line 102, "The interior share is never a reading. It does not enter L3, V or the State Law. It is not called compatibility." (facts about a share that leaves the text, or a boundary that protects readings).
7. Line 102, "The meaning of the 45° angles remains open." (the cone's sides, or why the cone is its own dual under the pairing).
8. Line 104, "The earlier no-interior wording and the competing independent-interior proposal remain history." and "Resource and reality interpretations retain their source status; this section selects no application interpretation." (kept, "this section" now points at §2).
9. Line 293, "the original S53 edition and the later adopted interior result remain separately bound." (a statement about what is published, or a binding fact about sources).

Kept with a remark, not listed: line 61's "Whether departure should be read along the ray from A through the cell (reading (c)) is not ruled." It is the one other place where the text draws a line from A through a cell, but it is a reading of departure, already unruled, and not the test between two places' directions.

### Where his words go

At line 79, the line that opened the section, in the form of lines 23, 61 and 69 (`Will: "..." [W-…]`). It then stands in §2 after H1, since the heading above it is archived. Alternatives: append them to line 65 after `[C05]` (as TC-035 appended W-090 to line 25; it would make line 65 a refused line in the register); or add no words, as TC-032 and TC-034 did for their archive rulings (option 4).

## New prediction

None. No reading, gap, departure or proved statement about departure changes; the text stops defining an accounted interior.

## Options

1. **Apply as drafted** (recommended): the pieces in the table move; his words at line 79; the ten listed items stay until he speaks; in the same step, `claims-bindings.json` loses the W-015 circle-segment span and the kept sentences of lines 81, 102 and 104 are bound to `INTERIOR` by span (bookkeeping, so the rebuild does not attribute them to the section-2 approval).
2. As 1, but archive the ten listed items too (the reading in which everything that names the interior or its adoption goes). The resulting lines are given in `LINE-TABLE.md`: lines 81 and 104 become empty, line 102 begins "Each application declares cell identity across records.", line 65 ends "... diagnostic shapes. [C05]" without its first sentence, and lines 3, 5 and 293 lose their clauses or sentence on the adoption. The archive block then needs entries for lines 3, 5 and 293 and longer ones for 65, 81, 102 and 104 (not drafted).

3. Narrower (added by the head after review, agent wording): archive only the pairing, "opposes", the dual interior and its residual, volume and share (lines 79 to 93 and the clause of line 65), and keep the results built on them (the circle-segment formula and bound, tilt dominance, the certificate) as history-only sentences marked "built on the angle test from A, which has no meaning in the theory". The reviewer notes the ruling names the angle test; whether it reaches the results proved from it is a reading, and this option shows the narrower one. The head's pick is option 1: the results state properties of the interior the ruling removes, so they have no object once it goes.
4. As 1, but add no words of his to the text (the form of TC-032 and TC-034); line 79 is then empty.

## Recommendation

Option 1. It takes out exactly what states or rests on the angle test, puts only his words in the theory, keeps every line number, and leaves to him every sentence whose meaning the ruling does not settle.

## Will's ruling (verbatim)

- W-091 (2026-11-10, typed in session `62d1a55c`): "the angle test from A has no meaning. it does not belong in the theory."
- Then a click, not typed words: the button labelled "Yes, draft it", answering the session's question "Draft the change that takes the angle test out of the text, and list what it takes down with it?".

W-091 is the next free key after W-090 (TC-035), order 2470. Its row, with the session's binding marked as the session's, is in `APPROVALS-DRAFT.jsonl`. The rows `INTERIOR` and `INTERIOR-SCOPE` stay as the record that he said them.

## What this record does not touch

The cone (unit height, base radius 1, 45° sides, the same for every A); its surface; departure as distance from the surface at a height (d = r − (1 − h)) and departure as compatibility; height; direction around the axis and the poles; A as the apex; the cylinder (W-088); a cell as "a fixed place" (W-090); the residual space, the residual volume and L3 (W-087); V; the State Law; H1; activation and L2; the trace paragraph; every other section.

## What stays open

- The ten items listed for his word.
- What, if anything, is inside the cone, and what its innards are (R-14; his statements of the same day about a field determined by the innards are not rulings).
- What "distance" now means (his question of the same day).
- How the apex shares spatial meaning with expressionspace (his question of the same day; not answered by this change).
- The other carriers, the register rows and the Lean headers that still present the angle test as current (`DOWNSTREAM.md`): a later step.

## Consequences

- **Carrier.** `theory/CURRENT-POSITION.md`: 18 lines change; 293 lines before and after; no line number changes. Proposed text in `CURRENT-POSITION.PROPOSED.md` (sha256 `f44a5d45e2b32d9f…`), diff in `CURRENT-POSITION.diff`.
- **History.** The block in `SUPERSEDED-ADDITIONS.md` (18 entries, one per changed line, each with the line as it stood) is appended to `theory/history/CURRENT-POSITION-superseded.md`. Earlier entries that cite the interior are history and are not edited.
- **Approvals.** One row, W-091.
- **Register.** In a rebuild, 8 more approved carrier rows retire (CL-024, CL-030, CL-031, CL-033, CL-037, CL-199, CL-206, CL-207) and 4 new rows appear on lines 65, 81, 102 and 104 bound to S40 unless re-bound (`DOWNSTREAM.md` §3). Without removing the W-015 span binding the rebuild is INCOMPLETE.
- **Ledger.** `dec-20261110-angle-test-from-a-out` names this change as its open work; on application its disposition and `current_paths` follow.
- **Reconciliation.** R-14 loses the text's interior built from the cells; R-15's wording leaves the approved text (`DOWNSTREAM.md` §5).

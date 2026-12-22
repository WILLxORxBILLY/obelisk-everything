# Results: carrier integration (tracker #38)

Owner alpha-trion. Reviewer starscream: `review.md`, pass with changes, 5 findings, all applied (`errata-applied.md`). Worktree `obelisk-head-handover-a8d468`, branch `claude/obelisk-head-handover-a8d468`. The first pass was committed by the head as `8520c7a`; the review is `71cd35d`. The errata are uncommitted, and the head commits. Change record: `theory/changes/TC-021-register-rows-follow-cell-and-hull-rulings.md`.

## Result in brief

Four register rows and one LEAN.md line now agree with rulings already on record.

- **CL-012:** the sentence W-018 reversed is out of the approved statement.
- **CL-166, its `exterior-links` mirror and CL-035:** the hull is out of the candidates sentence, per W-028.
- **LEAN.md line 225:** carries a dated note in that file's own style. The old words are kept.

The register edits only delete words, apart from a singular/plural agreement in CL-035. They keep the old statement in `revised_from` and add no wording.

The reach stays in CL-166 because no ruling on record removes it (item 2). The fin stays everywhere (item 3). #20 has an appended later-result note on H1 (item 4).

No prose carrier changed. CURRENT-POSITION, THEORY and RULES already carry the TC-020 notes. After #33's review closed, the first sentence of the claim-map row `exterior-links` was changed on the head's instruction (below). No Lean source, no declaration, no claim-map status and no approval carrier was touched.

The four layers, kept apart:

- **What Will agreed:** W-018 and W-028 (2026-10-22), and W-030 (2026-10-24, "okay agreed").
- **Research consequence:** none new.
- **Carrier text:** the register rows and the LEAN.md line edited here.
- **What Lean checked:** nothing changed. `hull_domResp`, `reach_not_domResp` and the T29 to T31 theorems stand.

## Item 1: CL-012 (no smallest unit)

- **Ruling.** W-018 (R3), Will, 2026-10-22 08:36, lead session `session_01793CubZJwPoV4Gd8C5dryL`: "expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units." TC-020's supersession table lists G27/Q10b ("The theory names no most-fundamental unit of content") as "reversed: cells are the fundamental units".
- **Before** (`theory/CLAIMS.jsonl` line 12, `statement`, status `approved`): "Agents may contain smaller agents. The theory names no smallest unit of content."
- **After:** "Agents may contain smaller agents." The old statement is in `revised_from`. The row also gets a `carrier_note` and a `tc_applied` object naming TC-021, #38, TC-020 and W-018.
- **Why minimal.** The edit only deletes the reversed sentence. What remains is S48's own words and is still part of the approval quote. The status (`approved`) and the first sentence's "pending D4" (TC-020's `tc_note`) stay as TC-020 left them. Will's positive words for the unit already sit in CL-005.
- **Correction to #36's flag G3.** The row already had a TC-020 `tc_note` recording the reversal. Only the `statement` field was stale.
- **Not changed.**
  - CURRENT-POSITION line 37 already reads "**Second sentence reversed 2026-10-22 (TC-020, W-018):** …". No other CURRENT-POSITION line says the theory names no smallest unit.
  - THEORY.md line 59 no longer has the sentence.
  - The first sentence is neither confirmed nor withdrawn. What an agent is stays open (D4, "Unsure").

## Item 2: CL-166, exterior-links and CL-035 (the hull among the candidates)

- **Ruling.** W-028 (D16), Will, 2026-10-22, Fable research session `cranky-wright-746521`: "no i don't believe so". He was answering whether two cells on opposite sides should count the space between them as gap (the hull's bridge). TC-020 records the reading: the hull is removed from the candidates for the rule L3 is built on, and it stays as mathematics and as the T29 to T31 witness. TC-021 only applies that reading.
- **CL-166** (line 166) and its **`exterior-links`** binding row (line 216, the same statement word for word):
  - Before: "… The hull, shadow and reach rules are **candidates**. …"
  - After: "… The shadow and reach rules are **candidates**. …"
- **CL-035** (line 35; carrier CURRENT-POSITION line 100), applied after review F3:
  - Before, ending: "… The hull and shadow rules remain candidates."
  - After: "… The shadow rule remains a candidate."
  - "hull and " is deleted, and the noun and verb are put in the singular so the sentence stays grammatical. A deletion alone would leave "The shadow rules remain candidates", which is ungrammatical. No other word changes.
- **All three rows** keep the old text in `revised_from` and carry `tc_applied`. CL-166 and CL-035 also carry a `carrier_note`.
- **Why minimal.** The edit deletes the hull from the candidates sentence and nothing more. Two statements of mathematics that still hold for the hull as a rule stay: CL-166's "e.g. the hull or shadow rule" (`hull_domResp`) and CL-035's "Under the hull or shadow rule, the zero sets agree" (T29).
- **The reach is kept, because no ruling covers it.**
  - W-028 is about the hull's bridge. The reach (Lean `reachFun`, each place's own 45° downward cone) is a union over places and bridges nothing.
  - W-021 excludes only rules whose gap is constant along rays from A. The reach's gap is not.
  - `reach_not_domResp` is a Lean fact about the condition, not a ruling on candidacy.
- **The register and the carrier name different candidate sets, and reconciling them needs Will.**
  - After these edits the register (CL-166) names the shadow and the reach.
  - CURRENT-POSITION line 271 (TC-020's note) says "shadow, sector, Minkowski and fin remain". RULES E3 line 139 says the same.
  - No ruling lists the candidates in Will's words. Every list on record is recorder or research text: W-028's scope, TC-020 D6, the TC-020 notes, and RECORD-PROPOSAL item 6 and its "Net for D6". The question for Will is below.
- **Not changed.**
  - No candidate was added.
  - RULES line 139 and CURRENT-POSITION lines 100 and 271 already carry the W-028 note.
  - CL-168 ("Hull and shadow qualify; reach does not", which is T27 and fails as a claim for cells per TC-020) has no note. Neither do CL-170 to CL-172 ("Hull or shadow" mathematics). These are left for the head (review F3 suggests a follow-up item).

**Claim-map change, made after #33's review closed** (head's instruction; recheck round):

- In `theory/proofs/claim-map.json` row `exterior-links` (`summary`) and in the first paragraph of `CLAIM-MAP.md` § exterior-links, word for word identical:
  - Before: "Hull and shadow are dominance-respecting candidates, not selected drawing rules."
  - After: "Hull and shadow are dominance-respecting rules, not selected drawing rules; the shadow is a candidate, and the hull is no longer a candidate for the rule L3 is built on (W-028) and stays as the witness here."
- The wording differs from the first-pass proposal in one phrase: "and neither is selected" became "not selected drawing rules". `check_proofs.py` requires the literal limit "not selected" in this row, and the first try failed with "exterior-links does not keep the required limit: not selected" (recorded below).
- Kept: "The reach candidate is not dominance-respecting, …", the status `conditional`, and the declarations.
- The register's `exterior-links` `proof_summary` now equals the claim-map summary.

## Item 3: the fin

No ruling on record drops the fin, so the carriers keep four candidate drawings (shadow, sector, Minkowski, fin). The work since 2026-10-23 uses three (tent, sector, sweep) only because the package has no fin drawing (`package/src/obelisk/regions.py`, `DRAWINGS = ("tent", "sector", "sweep")`). The earlier straight-line test (#10) found both fin variants failing on its one example, which is a computed result, not a decision to drop the fin.

Nothing changed. The body of tracker #38 says "the research records get a note". I followed the brief, which asked for this one statement in RESULTS.md only.

## Item 4: #20's H1 sentence

- **Ruling.** W-030, Will, 2026-10-24, takeover lead session: "okay agreed". He was answering "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?" Its recorded scope is the recorder's text, not Will's words. It says the law "says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law)".
- **Source of the flag.** The removal of the phrase from #31 was review finding **F6** of `records/runs/20261026-research-packet-review/review.md`. **D1** is the flag in `records/runs/20261026-pictures-for-will/EVIDENCE.md` that pointed at #20. Both are cited in the note.
- **Before.** `records/runs/20261023-where-cells-go/PACKET.md` ended with the 2026-10-26 later-results note (#31, #30). §1 and W2 say H1 "is incompatible with this candidate law under gradient speed; …".
- **After.** One paragraph is appended, "Later result (2026-10-26, tracker #38): …". It says:
  - the wording predates W-030;
  - W-030's recorded scope says the law says nothing about H1, and #31's F6 removed the same phrase;
  - read §1 and W2 this way: under gradient speed a cell reaches the surface in finite time "(proved for the tent, computed for all three; W2's tag)", so in test worlds run with that speed the surface is reached, not approached as a limit. That is a property of the declared law and not a judgement on H1, which stays as written in CURRENT-POSITION §2.

  The qualifier was restored after review F5. Against `ef17e3c` (before #38) the file has only added lines.
- **Not changed.** §1, W2, and every carrier.

## Question for Will (plain words; review F2 and recheck R1, R2 applied)

> The record disagrees about which ways of drawing the region around the cone are still in play, and nothing you said settles it. One place lists four:
>
> - the tent, where each cell is joined to the cone by straight lines;
> - everything between the cone and the line from the top point through the cell, out to the cell's own distance from the top point;
> - the cone itself slid along the straight line from the top point to the cell, so a whole cone reaches down under the cell;
> - a thin blade standing out from the cone toward the cell: broad around the axis where it meets the cone's surface, narrowing to nothing in the cell's own direction as seen from the top point, and reaching down no farther than a set depth at or below the cell's own level.
>
> Another place lists the tent and one more: a cone with the same 45° sides pointing straight down from the cell to the floor, added on its own: it does not fill the space between it and the main cone or other cells.
>
> Your answer "no i don't believe so", to whether the space between two cells on opposite sides should count as extra room the drawn region adds around the cone, removed only the drawing that wraps everything in one lump. Which of the drawings above do you want kept in play?

Context, labelled as research findings and not as decisions:

- With the straight-down cone, a cell farther out from the top point in the same direction does not cover the place of a cell nearer in. That has been checked by computer proof. So the proved links between the room outside the cone and the accounting inside it do not apply to that drawing.
- In one worked example, a cell near the top point was pulled in a straight line toward the edge of the cone's base until it was half as far from the cone's surface. The extra room grew under the blade, and also under the second drawing in the list. It shrank under the tent and under the slid cone. That is one example, computed, not a rule.
- The work since 23 October uses the first three drawings, because no software draws the blade.

What was dropped from the earlier draft, and why:

- **The cylinder.** It is not asked about, because Will did not offer it as a way of drawing. He proposed it as a boundary for measuring the room: "this is why i think perhaps the circumference of the cone base should be a cyllindrical boundary that extends up the height of the apex" (GAPS G11, 2026-10-11). Later he said "the cylinder itself is a chosen cutoff" (GAPS Q20c). The "cylinder drawing" in the claim-map is a research construction.
- **The bell and "penrosing it".** Both are dropped, because I found no primary source for either in git. Where I looked:
  - `git log --all -S'penrosing'` finds only RECORD-PROPOSAL line 78 (commit `84d151e`, which does not attribute the words to Will) and #38's own files.
  - `git log --all -S'Gaussian bell'` finds the same two.
  - `grep` over `.arkenos/` and `.optimus/` in the main checkout finds nothing relevant.
  - The nearest primary-looking source is `theory/conjectures/C-039-second-order-envelope-gaussian-scale-space.md`. It quotes Will (Discord 1561947904158081056, filed 2026-10-19): "some sort of gaussian euclidian imaginary surface could represent the more pragmatic realism". That is about a smoothed reference surface for measuring over time, an open conjecture, not a way of drawing a cell's region. It is not put to him here.

## Head items from the first pass

1. **`theory/changes/README.md` index row.** Done by the head in `8520c7a`. Updated in the errata to list CL-035 and "formalization/LEAN.md line 225 (dated note)".
2. **The claim-map wording.** Done in the recheck round (see item 2).
3. **LEAN.md line 225.** Done by the head in `8520c7a`, then redone to the file's convention in the errata (review F1). The old words are kept and followed by: "(Hull no longer a candidate for the rule L3 is built on: TC-020, W-028, 2026-10-22; it stays as the T29–T31 witness. Applied to this line by TC-021, tracker #38.)"
4. **The question for Will.** Rewritten above.

## Do not run `claims_register.py build` (review F4, reproduced)

`simbuild.py` in this folder calls the script's `build(root, previous)` without writing anything. Its output is `simbuild-output.txt`, from the working tree after the errata. A build would:

- produce 315 rows against the 285 on file, with 92 rows differing;
- set **CL-012, CL-035 and CL-166 to `retired`**;
- **mint new approved rows from the carrier lines, which still hold the superseded sentences beside their dated notes:**
  - CL-214 approved under **W-018**, containing "The theory names no smallest unit of content". That is the sentence W-018 reversed.
  - CL-220 approved under **W-028**, containing "The hull and shadow rules remain candidates".
  - CL-231 approved under INTERIOR, containing "The hull, shadow and reach rules are **candidates**".
- **revert `exterior-links`** to its wording from before this change, without `revised_from` or `tc_applied`;
- **lose 8 of the 19 `tc_note`s:** CL-005, CL-022, CL-038, CL-097, CL-162, CL-163, CL-180 and CL-188.

The review's count was 314 rows and 62 differing at `8520c7a`. The difference comes from #33's later commit and the CL-035 edit. The register stays hand-maintained until the generator can read dated notes.

## Files changed

- First pass, committed in `8520c7a`:
  - `theory/CLAIMS.jsonl` lines 12, 166 and 216;
  - `theory/changes/TC-021-…md` (new);
  - `records/runs/20261023-where-cells-go/PACKET.md` (appended);
  - `brief.md`, `RESULTS.md`;
  - from the head: `theory/changes/README.md` and `theory/formalization/LEAN.md`.
- Errata, uncommitted:
  - `theory/CLAIMS.jsonl` line 35 (CL-035). Re-serialized in its existing key order; the other lines are unchanged.
  - `theory/formalization/LEAN.md` line 225.
  - `theory/changes/README.md`, the TC-021 row.
  - `theory/changes/TC-021-…md` (header `touches`, edits table, not-changed list, verification boundary).
  - `records/runs/20261023-where-cells-go/PACKET.md` (W2's qualifier in the note).
  - This file.
  - `errata-applied.md`, `simbuild.py`, `simbuild-output.txt`, `register-check-after-errata.txt` (all new).
- First errata committed by the head in `82eb724`. Recheck round, uncommitted:
  - `RESULTS.md` (question for Will: R1, R2a, R2b; claim-map section);
  - `errata-applied.md` (R2c and a recheck section);
  - `theory/proofs/claim-map.json` and `theory/proofs/CLAIM-MAP.md` (exterior-links first sentence);
  - `theory/CLAIMS.jsonl` line 216 (`exterior-links` `proof_summary`, `tc_applied` text);
  - `theory/changes/TC-021-…md` (touches, edits table, history, consequences, boundary);
  - `theory/changes/README.md` (the TC-021 row);
  - `check-proofs-before-claim-map.txt`, `check-proofs-after-claim-map.txt`, `register-check-after-claim-map.txt` (new).

## Assumptions

- TC-020's readings of W-018 and W-028 are the binding readings on record. I did not re-derive them.
- The register's `revised_from` and `carrier_note` convention may be used for an edit that only deletes words (plus CL-035's agreement) and has no `rules_on` entry.
- `tc_applied` is a new field name. No script reads it, nor `tc_note`.

## What this does not establish

- No claim is adopted.
- No drawing rule is selected or ranked.
- Whether the straight-down cone, the blade and the others are still candidates is not decided.
- D4 stays open.
- Nothing is said about whether H1 is true.
- No Lean statement was checked or changed.

## How to check

- `git diff ef17e3c -- theory/CLAIMS.jsonl`: four lines (12, 35, 166, 216). In each, `revised_from` equals the old statement.
- `git diff ef17e3c -- records/runs/20261023-where-cells-go/PACKET.md`: additions only.
- `python3 .github/scripts/claims_register.py check` (`register-check-after-errata.txt`):
  - exit 1 with three errors: two `../experiments/register/... missing index`, and "CLAIMS.jsonl is stale";
  - the earlier week-facts error was cleared by #33;
  - the TC-021 index error was cleared by the index row;
  - "stale" predates #38 (see the build section above).
- `python3 -I records/runs/20261026-carrier-integration/simbuild.py <worktree>` reproduces the build simulation. Its output is unchanged after the claim-map change.
- `python3 .github/scripts/check_proofs.py`:
  - before the claim-map change: PASS, exit 0 (`check-proofs-before-claim-map.txt`);
  - after: PASS, exit 0 (`check-proofs-after-claim-map.txt`).
- `python3 .github/scripts/claims_register.py check` after the claim-map change (`register-check-after-claim-map.txt`): exit 1, the same three errors as before; nothing new.
- `git diff ef17e3c -- theory/CLAIMS.jsonl` now shows four lines (12, 35, 166, 216). Line 216 also carries the new `proof_summary`.
- Not run: `python -m pytest package/tests` (no package file touched), and Lean (no Lean source touched; not built, per the brief).

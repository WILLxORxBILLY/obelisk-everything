# TC-021 Register rows follow the cell and hull rulings already on record

```text
id: TC-021
status: applied
from: [TC-020]
touches: [CLAIMS.jsonl rows CL-012, CL-035, CL-166 and the exterior-links binding row, formalization/LEAN.md line 225, proofs/claim-map.json row exterior-links summary, proofs/CLAIM-MAP.md § exterior-links first paragraph]
level: core
ruling: none new; applies TC-020's W-018 (R3, Will, 2026-10-22 08:36) and W-028 (D16, Will, 2026-10-22)
```

tracker #38. Owner alpha-trion. Reviewer starscream (`records/runs/20261026-carrier-integration/review.md`, pass with changes; errata in `errata-applied.md` beside it). Run folder `records/runs/20261026-carrier-integration/`.

## Context

TC-020 recorded Will's cell rulings of 2026-10-22 and applied them to the prose carriers as dated notes beside the sentences they supersede. Some rows of the claims register, and one line of `formalization/LEAN.md`, still said something in their own text that a ruling on record has since reversed or removed:

- **CL-012** (S48; carrier CURRENT-POSITION line 37) reads "Agents may contain smaller agents. The theory names no smallest unit of content." W-018 reversed the second sentence. The row already had a TC-020 `tc_note` saying so, but its statement still presented the reversed sentence as approved. #36 found this as EVIDENCE.md flag G3. The flag's "without the W-018 reversal" overlooks the `tc_note`, but the statement field is stale, as flagged.
- **CL-166** (INTERIOR adoption; carrier RULES E3 line 139) reads "The hull, shadow and reach rules are **candidates**." W-028 removed the hull from the candidates for the rule L3 is built on. RULES E3 carries the TC-020 note; CL-166 had none (#36 flag X5, review finding 12). The register's `exterior-links` binding row repeats CL-166's statement word for word.
- **CL-035** (INTERIOR adoption; carrier CURRENT-POSITION line 100) ends "The hull and shadow rules remain candidates." This is the same defect as CL-166. Its TC-020 `tc_note` records that the hull is no longer an L3 candidate, but its statement does not (review of #38, F3).
- **LEAN.md line 225** reads "hull, shadow and reach are candidates, not selected". It is stale in the same way.

This record makes those texts agree with the rulings. It adopts nothing.

- In the register, each edit deletes words that a cited ruling reversed or removed, and keeps the old statement in `revised_from`. The one exception is CL-035, where the remaining noun and verb are put in the singular so the sentence stays grammatical.
- In LEAN.md the old words stay, and a dated note follows them. This is that file's own practice for superseded lines, as in "(A10 withdrawn by TC-020; inapplicable to cells.)".

### The picture, before and after

Two cells sit on opposite sides of the cone at the same height and the same distance out.

- **Under the hull drawing** the drawn region is one convex lump. It wraps the cone and both cells, and it also fills the space between them: a bridge over the cone's shoulder.
- **Under the tent (shadow) drawing** each cell adds only its own tent onto the cone. The space between the two tents is not drawn.

Asked whether that bridged space counts as gap, Will answered "no i don't believe so" (W-028).

- **Before:** the approved register rows list the hull among the candidate drawings. They read as if the bridged lump could still be the state space whose extra room L3 reads.
- **After:** the rows no longer list the hull as a candidate.
  - Every shape drawn under a remaining candidate is unchanged, and so is every volume computed under one. Only the list of candidates the rows offer changes.
  - The hull is still a dominance-respecting rule (`hull_domResp`) and still the witness for the zero-set results (T29 to T31). So "e.g. the hull or shadow rule" (CL-166) and "Under the hull or shadow rule, the zero sets agree" (CL-035) stay.

CL-012 changes no shape either. A configuration is a set of labelled cells, each at one point per moment. "The theory names no smallest unit" said the theory had no such unit. Since W-018 the cell is that unit, and CL-005 already carries Will's words for it.

## Will's rulings relied on (verbatim, from TC-020 and APPROVALS.jsonl)

| key | date | Will's words | what it rules |
|---|---|---|---|
| W-018 (R3) | 2026-10-22 08:36, lead session `session_01793CubZJwPoV4Gd8C5dryL` | "expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units." | One unit, the cell. TC-020 lists G27/Q10b ("The theory names no most-fundamental unit of content") as superseded: "reversed: cells are the fundamental units". |
| W-028 (D16) | 2026-10-22, Fable research session `cranky-wright-746521` | "no i don't believe so". The question was: should two cells on opposite sides count the space between them as gap (the hull's bridge)? | TC-020 records the reading: the convex hull is removed from the candidates for the rule L3 is built on, and it stays as mathematics and as the T29 to T31 witness. The drawing rule stays unselected (D6, S54). TC-021 only applies this. |

## Edits applied

| where | before | after | kept |
|---|---|---|---|
| CLAIMS.jsonl CL-012 | Agents may contain smaller agents. The theory names no smallest unit of content. | Agents may contain smaller agents. | old statement in `revised_from`; status `approved` (first sentence only, pending D4, as TC-020's note says); the TC-020 `tc_note`; approval S48 (the new statement is a part of its quote) |
| CLAIMS.jsonl CL-166 | … The hull, shadow and reach rules are **candidates**. … | … The shadow and reach rules are **candidates**. … | old statement in `revised_from`; the condition sentence ("e.g. the hull or shadow rule"); approval INTERIOR; status `approved` |
| CLAIMS.jsonl exterior-links (binding row) | same as CL-166 | same as CL-166 after; `proof_summary` brought into line with claim-map.json (below) | old statement in `revised_from` |
| CLAIMS.jsonl CL-035 | … They do not prove the approach part of the asymptotic hypothesis. The hull and shadow rules remain candidates. | … They do not prove the approach part of the asymptotic hypothesis. The shadow rule remains a candidate. | old statement in `revised_from`; "Under the hull or shadow rule, the zero sets agree."; the TC-020 `tc_note`; approval INTERIOR; status `approved`. "hull and " is deleted and "rules remain candidates" becomes "rule remains a candidate" for agreement; no other word changes. |
| formalization/LEAN.md line 225 | T27–T32 are conditional on a dominance-respecting drawing rule; hull, shadow and reach are candidates, not selected. | the same words, then: (Hull no longer a candidate for the rule L3 is built on: TC-020, W-028, 2026-10-22; it stays as the T29–T31 witness. Applied to this line by TC-021, tracker #38.) | the original words |
| proofs/claim-map.json `exterior-links` `summary`, and proofs/CLAIM-MAP.md § exterior-links first paragraph (identical; the checker requires it) | Hull and shadow are dominance-respecting candidates, not selected drawing rules. … | Hull and shadow are dominance-respecting rules, not selected drawing rules; the shadow is a candidate, and the hull is no longer a candidate for the rule L3 is built on (W-028) and stays as the witness here. … | the rest of the paragraph, including "The reach candidate is not dominance-respecting"; status `conditional`; "not selected", the limit `check_proofs.py` requires |

**LEAN.md history.** The head's first LEAN.md edit, in commit `8520c7a`, overwrote the line. It also added wording ("stays as the witness rule") and credited the removal to TC-021. The review (F1) asked for the convention to be restored, and the table above is the corrected form. The note's "stays as the T29–T31 witness" is W-028's recorded scope wording.

**Claim-map change.** This was made after #33's review closed, on the head's instruction. The wording is the one proposed in the first pass, with "and neither is selected" changed to "not selected drawing rules" so that the row keeps the limit phrase `check_proofs.py` requires for `exterior-links` ("not selected"). The first try failed that check with "exterior-links does not keep the required limit: not selected".

Each edited register row carries a `tc_applied` object naming TC-021, tracker #38, the authority (TC-020 and the W- key) and the reason. CL-012, CL-035 and CL-166 also carry a `carrier_note`, following the register's `revised_from` and `carrier_note` convention. The prose carrier lines (CURRENT-POSITION lines 37 and 100, RULES E3 line 139) already carry their TC-020 notes and are unchanged. That matches CURRENT-POSITION's practice of keeping superseded sentences in place as history.

## Not changed, and why

- **The reach stays in CL-166's candidates.** No ruling on record removes it.
  - W-028 concerns the hull's bridge. The reach (each place's own 45° downward cone, Lean `reachFun`) is a union over places and bridges nothing.
  - W-021 excludes rules whose gap is constant along rays from A, and the reach's gap is not.
  - `reach_not_domResp` (Lean) shows only that the conditional rows never apply to it.
- **The candidate lists disagree, and only Will can reconcile them.** After these edits the register (CL-166) names the shadow and the reach. The carrier text at CURRENT-POSITION line 271 (TC-020's note) says "shadow, sector, Minkowski and fin remain", and RULES E3 line 139 says the same. No ruling lists the candidates in Will's words. Every list on record is recorder or research text: W-028's scope, TC-020's D6, the TC-020 notes in RULES E3 and CURRENT-POSITION line 271, and RECORD-PROPOSAL item 6 and its "Net for D6". Reconciling the lists is a question for Will. The plain-words question is in RESULTS.md.
- **No candidate is added to CL-166 or CL-035.** The sector, the Minkowski sweep and the fin are not added: listing them would be new wording.
- **The fin stays in every carrier.** No ruling drops it. Work since 2026-10-23 uses three drawings because the package implements no fin (`package/src/obelisk/regions.py`, `DRAWINGS = ("tent", "sector", "sweep")`).
- **CURRENT-POSITION, THEORY and RULES** are unchanged. Each already carries the TC-020 note: CURRENT-POSITION lines 37, 100 and 271; THEORY §3 and §8; RULES E3 line 139.
- **In the claim-map row `exterior-links`**, the reach sentence ("The reach candidate is not dominance-respecting, …") and the status `conditional` are kept, and no declaration changed.
- **Left for the head, unannotated:**
  - CL-168, "Hull and shadow qualify; reach does not." This is T27, which TC-020 says fails as a claim for cells. The row has no note.
  - CL-170 to CL-172, which state "Hull or shadow" mathematics: zero sets, total gap, and the H1 equivalence. That mathematics holds for the hull as a rule, but the rows carry no note on the hull's status.

## Consequences

| ruling | consequence | carriers | Lean |
|---|---|---|---|
| W-018 | the register's approved statement for CL-012 no longer says the theory names no smallest unit | CLAIMS.jsonl CL-012 | none |
| W-028 | the register's approved statements for CL-166 and CL-035 no longer offer the hull as a candidate drawing; LEAN.md line 225 carries a dated note saying so; the claim-map row says the hull is no longer a candidate | CLAIMS.jsonl CL-035, CL-166, exterior-links; formalization/LEAN.md line 225; proofs/claim-map.json and CLAIM-MAP.md exterior-links | none: `hull_domResp`, the T29 to T31 hull theorems and `reach_not_domResp` stand as they are |

## Verification boundary

The change is register text, one prose line in LEAN.md, and the first sentence of the claim-map row `exterior-links`, the same sentence in `claim-map.json` and `CLAIM-MAP.md`. No Lean source, no proof, no declaration and no claim-map status changed. `python3 .github/scripts/check_proofs.py` passes after the change (`records/runs/20261026-carrier-integration/check-proofs-after-claim-map.txt`). The register check (`python3 .github/scripts/claims_register.py check`) already failed before these edits, with "CLAIMS.jsonl is stale" among its errors, because the register has been maintained by hand since TC-020's `tc_note`s.

**Do not run `claims_register.py build` as a fix.** A build regenerates rows from carrier text, and the carrier lines keep the superseded sentences with dated notes beside them. A read-only simulation of `build(root, previous)` on the working tree after these edits (`records/runs/20261026-carrier-integration/simbuild-output.txt`) reproduces the review's finding (F4):

- **CL-012, CL-035 and CL-166 would be set to `retired`.** The reason given would be "no longer present in the carriers or records".
- **New approved rows would be minted that contain the superseded sentences:**
  - one approved under **W-018**, whose text includes "The theory names no smallest unit of content". That is the sentence W-018 reversed.
  - one approved under **W-028**, whose text includes "The hull and shadow rules remain candidates".
  - one approved under INTERIOR, whose text includes "The hull, shadow and reach rules are **candidates**".
- **`exterior-links` would revert.** It would lose `revised_from` and `tc_applied`.
- **8 of the 19 `tc_note`s would be lost:** CL-005, CL-022, CL-038, CL-097, CL-162, CL-163, CL-180 and CL-188.

The register stays hand-maintained until the generator learns to read the dated notes. This record and the W- entries give any future build the facts.

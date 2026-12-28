# Review of the TC-037 downstream notes (tracker #135)

Reviewer: Starscream (independent). Date: 2026-11-11. Tracker #135.

**Version reviewed.** There is no committed version. HEAD is `6dc5ee2` and every TC-037 downstream edit is uncommitted in the working tree. I reviewed `git diff 6dc5ee2 -- theory` as it stood (sha256 `df6783d9b3739ade08372e0307dce61b960a939f11ca566ab0664b19e08881ca`; the Lean part is `git diff 6dc5ee2 -- theory/proofs/lean`). The diff also carries unrelated TC-038/W-093 lines (e.g. `theory/changes/README.md`, TC-038 row), which I did not review. Under the tracker protocol this should be committed and the commit named before the result is treated as reviewed.

**Verdict: pass with changes (5 findings, none blocking the comment-only claim).**

## Findings, ranked

1. **Medium. The "does not yet want to impose any rule" quotation is placed so that it reads as bearing on the cylinder.** It is Will's statement about whether the cast from expressionspace onto the cone may land on "nothing" (ledger `dec-20261110-cast-landing-on-nothing-not-ruled`; the relaying session says it refers to the floated "aperture rule"). It says nothing about the cylinder bound. Every Lean header note puts it between "assumption of the results that use it, not a rule" and "The results stand as mathematics under that assumption", so "that assumption" is the cylinder bound. Locations: `ConeField.lean:6-19`, `ContentLink.lean:6-18`, `CylinderModel.lean:9-22`, `DepartureMeasures.lean:6-19`, `Expressionspace.lean:6-19`, `FixedCells.lean:10-23`, `InsideInfluence.lean:6-19`, `InsideToOutside.lean:6-19`, and `theory/current.md:29`. Two further points: the quotation is cut before the ledger's next words ("do u know what i'm talking about?"), and it comes from a relayed ledger row, not `APPROVALS.jsonl`, so it is not an approval. W-092 itself is quoted correctly everywhere ("No cylinder. No need for it", checked against `APPROVALS.jsonl` and the decisions.md row). Fix: either drop the cast-landing quotation from the cylinder notes, or introduce it as a separate, unrelated unruled matter.

2. **Medium-low. Notes attribute to "his statement" a result that is about the agent's candidate encoding.** `RightAngleLaw.law_iff_cylinder` (`RightAngleLaw.lean:170`) is `OnOrOutside p -> (Law p <-> p in cylinder)`. `Law` is declared (`RightAngleLaw.lean:101-103`) as an "ADDED candidate encoding ... adopts nothing", with "on the cone" read as the cone's slanted surface (agent's reading). The note text says "both arms of his statement of the right-angle law ... reach the cone exactly when the point is in `cylinder`": `Geometry.lean:181-187`, the eight header notes above, and `theory/proofs/CLAIM-MAP.md` (TC-037 paragraph). The conditional on "on or outside the cone" is correctly stated. The gap is only the attribution; "an agent's encoding of his statement" is accurate. The notes do correctly say the law is a statement, not a ruling, and that `Law` is only a predicate (`RightAngleLaw.lean:19-25`). Nothing says it is now a rule.

3. **Medium-low. Two notes prescribe more than W-092 says.** `ONTOLOGY.json:44` ("no node or edge is to encode it as a rule") and `SIGNATURE.md:53` ("no symbol here is to encode it as a rule") are prohibitions. W-092 is "No cylinder. No need for it": no need, not a ban. They also sit awkwardly beside `Geometry.lean:181-187`, which says the set stays a definition. Reword to "not part of the model; nothing here encodes it as a rule" (a description), or leave the sentence out.

4. **Low. Some text still presents the cylinder as the model or as Will's, with no local note.** None calls it an invariant or ruling, so the check in your point (4) passes on the strict wording. But `DepartureMeasures.lean:36-37` still reads "So the room the cylinder allows at each height is part of the model" (the bracketed "[Stale...]" at line 34 is attached to the preceding clause, and the header note at lines 6-19 covers it only generally). `Residual.lean:57,67`, `FactSaturation.lean:49,125` and `Interior.lean:1929` say "Will's cylinder" with no note; none of these modules imports a noted header in a way that carries one. `PersuasionCoupling`, `OutsideComplexity` and `SignalNoise` say "every cell of the model is inside the cylinder" through `ModelCells`. Acceptable as history, but an unlabelled "Will's cylinder" after "No cylinder" will read oddly. Cheapest fix: one line in `Residual`/`FactSaturation`, or an explicit decision to leave them.

5. **Low. Housekeeping.** `check_research.mjs` is red until THEORY.md is re-pinned (RESULTS.md says so). The TC-033 row in `theory/changes/README.md` still has status `applied` with "Superseded" in the last cell; fine, but the status column carries no "superseded".

## What I checked and found sound

- **(1) Lean edits are comment-only. Confirmed independently.** I wrote my own comment stripper (nested `/- -/`, `--`) and compared `git show 6dc5ee2:<file>` with the working copy for all 12 files (11 modules plus `check/CylinderModelAxioms.lean`): stripped code is identical in every one (non-empty, 3091 to 30103 characters). Every deleted line in `git diff -U0` is inside an existing doc comment (the "-/" terminators were moved, not removed). No `sorry`, `admit` or `axiom` appears in the diff. This does not depend on the lead's script.
- **(2) Will's words.** Every quotation of W-092 is verbatim. The W-088 quotation and the W-089 to W-092 rows in `decisions.md` match `APPROVALS.jsonl` (checked programmatically). The only quotation not from `APPROVALS.jsonl` is the ledger one in finding 1.
- **(3) No overstatement found beyond findings 1 to 3.** No note says the right-angle law is a rule or that results needing the cylinder are wrong; they say the results "stand as mathematics". The notes on `cylinderNorm` correctly say W-092's words do not decide whether it stays a candidate. `CLAIMS.jsonl` CL-108, CL-137 and `cylinder-candidate` `tc_note`s are consistent with this ("row unchanged").
- **(4) Carriers.** `theory/CURRENT-POSITION.md:69` carries W-092; THEORY.md, current.md, PROOFS.md, RULES.md T10, LEAN.md, SIGNATURE.md, TRACE.md, GAPS.md, CONNECTED-RESEARCH.md, CLAIM-MAP.md and claim-map.json each have a dated, agent-labelled TC-037 note. The remaining W-088 mentions in the repo outside `runs/`, `history/` and `upstream/` are the historic records themselves.
- **(5) Accuracy about `law_iff_cylinder`.** Direction and hypothesis are right (finding 2 is about attribution only). The `Geometry.lean` docstring claim "the set stays a definition" is true.

## Adversarial case tried

I asked whether a Lean edit could hide a code change inside an edited doc comment: if a `-/` had been inserted early the stripped text would differ, and it does not. I also looked for a note that drops the "agent-written" label: all found carry it.

## Not checked

- I did not rebuild with `lake build` or run `check/CylinderModelAxioms.lean` (brief: no downloads; comment-only is established by the strip comparison). I rely on the lead's reported build for that.
- I did not rerun `claims_register.py`, `make check`, or `check_research.mjs`.
- The TC-038/W-093 parts of the shared diff, and the `W-089` to `W-091` rows' wording beyond quote verbatimness.
- Whether unsurveyed files outside `theory/` (e.g. `STATUS.md`, `NEXT-SESSION-BRIEF.md`) need notes. `STATUS.md:4` describes the work accurately.

REVIEW #135: pass with changes, 5 findings

## Fixes applied

Note 2026-11-11 (agent-written, review of TC-037 #135). Findings 1 to 4 applied to the working tree (uncommitted, on top of HEAD `6dc5ee2`); finding 5 not in scope.

1. **Finding 1.** In the TC-037 header notes of `ConeField`, `ContentLink`, `CylinderModel`, `DepartureMeasures`, `Expressionspace`, `FixedCells`, `InsideInfluence`, `InsideToOutside` the cast-landing quotation was removed from between "not a rule of the model" and "The results stand as mathematics under that assumption", so "that assumption" now follows the cylinder bound directly. The quotation is kept, verbatim and now in full (including "do u know what i'm talking about?"), as a separate sentence introduced as "A separate matter, not about the cylinder bound: whether a cast from expressionspace onto the cone may land on "nothing" stays unruled", labelled as a relayed ledger row, not an approval. `theory/current.md:29` not edited (another agent's file); the needed change is in the lead's report.
2. **Finding 2.** "both arms of his statement of the right-angle law" became "both arms of an agent's encoding of his statement of the right-angle law (the predicate `RightAngleLaw.Law`, an ADDED candidate encoding ...)" in the eight header notes, the `Geometry.lean` `cylinder` docstring and `theory/proofs/CLAIM-MAP.md` (TC-037 paragraph, line 310).
3. **Finding 3.** `ONTOLOGY.json:44` and `SIGNATURE.md:53`: the prohibition became "the cylinder is not part of the model (W-092: "No cylinder. No need for it"); kept as a definition only", with a note that it was reworded from a prohibition to a description.
4. **Finding 4.** Dated, agent-labelled note added after `DepartureMeasures.lean:36-37` marking "the room the cylinder allows at each height is part of the model" stale since W-092. "Will's cylinder" labelled as "the cylinder of W-088 (superseded by W-092)" at `Residual.lean` (theorem `residualVolume_le_room` docstring; G11 section heading), `FactSaturation.lean` (module text near line 49; `admitted` docstring) and `Interior.lean` (`SCyl` docstring). `PersuasionCoupling`, `OutsideComplexity`, `SignalNoise` (via `ModelCells`) left as history, not in the brief.

**Checks run.** (a) Comment-only: own stripper (nested `/- -/`, `--`, string literals respected) on `git show HEAD:<file>` vs working copy for all 13 Lean files touched by TC-037 or this fix (the 8 above plus `RightAngleLaw`, `Geometry`, `Residual`, `FactSaturation`, `Interior`): stripped code identical in every one. (b) `lake build` (root): success, 8952 jobs; `lake build Obelisk.<M>` for the nine out-of-root modules edited (`ConeField`, `ContentLink`, `CylinderModel`, `DepartureMeasures`, `Expressionspace`, `FixedCells`, `InsideInfluence`, `InsideToOutside`, `FactSaturation`): all success. No download command run. (c) `ONTOLOGY.json` parses. (d) `make check` from repo root: exit 0 (241 tests OK, 2 skipped; repository and operating-state checks passed). Not run: `check/*Axioms.lean`, `check_research.mjs`.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** `git diff 6dc5ee2 -- theory`, uncommitted, pinned by sha256 (tracker #135). The fixes are in the "Fixes applied" section above, committed at the seal (`de2e8b1a`).

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. Cast-landing quote placed as if about the cylinder | closed | In all eight Lean header notes (`ConeField`, `ContentLink`, `CylinderModel`, `DepartureMeasures`, `Expressionspace`, `FixedCells`, `InsideInfluence`, `InsideToOutside`), the quote is now a separate sentence ("A separate matter, not about the cylinder bound …"), quoted in full with "do u know what i'm talking about?". `theory/current.md:29` carries the same. |
| 2. "his statement" for the agent's encoding | closed | "an agent's encoding of his statement of the right-angle law" appears in the eight headers, `Geometry.lean` (line 186) and `CLAIM-MAP.md` (line 384). |
| 3. Prohibitions beyond W-092 | closed | `ONTOLOGY.json:44` and `SIGNATURE.md:53`: "the cylinder is not part of the model …; kept as a definition only". |
| 4. Cylinder still presented as Will's | closed | `DepartureMeasures.lean` (lines 42–45) has a dated stale note. `Residual.lean` (lines 57–58, 70–71), `FactSaturation.lean` (lines 51, 127) and `Interior.lean` (lines 1929–1930) say "the cylinder of W-088 (superseded by W-092)". |
| 5. Housekeeping | closed | `research_contract.current-edition.json` has `tc037Refresh`. The TC-033 row carrying "Superseded" in its last cell was accepted as fine. |

RECHECK: 0 open

# Review: archive of the tent and envelope measurement basis (TC-032) and the cylinder ruling (TC-033)

Reviewer: Starscream, 2026-11-10, session 62d1a55c. Agent-written. Reviewed the uncommitted working tree against HEAD `ce12dcf`. No tracker issue (per the brief).

## Verdict: pass with changes (1 blocking decision, 6 non-blocking)

The mechanics are sound. Every moved sentence is kept word for word, the cylinder ruling is his words only, nothing changed on the strength of the "explanations" rows, and L3, V, the State Law, the residual space and volume, §5 and H1 itself are untouched. One judgement call needs the lead's explicit decision before commit: sentences about H1 under hull/shadow were moved out of the current text.

## What I ran

- `make check`: OK (skipped=2); `verify_repository` 0 errors, 1781 local links; `operating_state.py check` passed.
- `python3 .github/scripts/claims_register.py check --statements`: FAIL, 56 differences (0 statement, 0 status, 1 approval, 14 gone, 0 returned, 10 added, 0 duplicate, 0 pointer_missing, 31 refused); register 285 rows, sha256 `ca9669dd…`. I ran the same check on a `git archive HEAD` copy: FAIL, 58 (0/0/1/19/0/10/0/0/28). The failure is therefore pre-existing and the work moves it from 58 to 56, as RESULTS says. Zero statement and zero status differences.
- `node .github/scripts/check_research.mjs`: exit 0. RESULTS.md says this check fails and the `tc032Refresh` pin "not written here". That is stale: `.github/scripts/research_contract.current-edition.json` now carries `tc032Refresh` (see finding 6).
- Byte comparison: the "as it stood" blocks in `theory/history/CURRENT-POSITION-superseded.md` equal HEAD lines 100, 275, 277, 279, 269 and 271 exactly. In `theory/THEORY.md` all three changed lines contain the old line verbatim.
- Line pointers: CL-026 to CL-034, CL-195, CL-196, CL-199, CL-197, CL-203 and `h1` checked against CURRENT-POSITION.md. Lines 73, 75, 79, 81, 85, 87, 91, 93 and 100 hold what the rows say. Pointers are +2 as claimed.
- Diff touches no Lean source and nothing under `package/`.

## Findings

1. **BLOCKING (decision, not a defect in the mechanics): H1-related sentences were moved out of current text, although W-087 says H1 is unchanged.** CURRENT-POSITION old line 100 included "The formal never-zero encoding of H1 then has an equivalent interior form" and "The zero-set agreement and the H1 equivalence stand as positional facts". The register retired CL-172 ("Hull or shadow: H1 ⇔ IRV is never zero"), CL-170, CL-171 and CL-035. RULES T31 (RULES.md:147) and THEORY.md:389 are archived the same way. H1 itself (CP:75, THEORY.md:385-387) is untouched, but these are statements about H1 and its gap form. W-087 says "L3 is L3 nothing has changed" and the TC-032 text says H1 "with its gap form" is untouched. The lead's reading (they hold only under hull/shadow, so they go with the drawing) is defensible, but it is the session's reading of his words, not his. Either record it as a reading Will can undo, or ask him. LINE-TABLE/TC-032 list the sentence-level reasoning at CP old line 100.
2. Non-blocking: CP old line 275's second sentence ("That cells move down the slope of the extra room … is a hypothesis under test, not a claim of the theory") was moved because W-050's binding ties it to a drawing. That is a dynamics sentence, and W-085 says dynamics is not decided. What remains, "The theory itself does not say how cells move", still protects the theory, so no harm, but it is also a judgement of the session's. CURRENT-POSITION.md:275-279 also now has stacked blank lines.
3. Non-blocking: dangling pointer. CURRENT-POSITION.md:71 and :283 still say "Its drawing rule stays open (§12)", but the §12 paragraphs that discussed the drawing rule (old 277, 279) are gone, so "(§12)" points at nothing. Same at GAPS.md:196. The residual space and volume rightly stay (W-087); the cross-reference should be reworded or Will asked whether "drawing rule stays open" remains as current text.
4. Non-blocking: carriers that still state a drawing rule as current. THEORY.md:116-125 (a drawing rule maps a configuration to the state space; "The general theory does not select one drawing rule") and THEORY.md:361 (application declares "the drawing rule") and THEORY.md:396 (open work: "selection and evaluation of exterior drawing rules"); RULES.md:35 and :133 (T24 prose mentions "no drawing rule"). 361 and 396 were marked "ask" in DOWNSTREAM.md and left; 396 is listed as live open work, which sits badly with "no longer part of the theory". Everything else I grepped (tent, shadow, sector, sweep, Minkowski, fin, hull) is inside a block that carries an archive note or a "Superseded" note, or is in history.
5. Non-blocking: W-087 partial quotes. THEORY.md:307, :389 (note), `theory/current.md`, `theory/decisions.md`, RULES.md, SIGNATURE.md, ONTOLOGY and CLAIM-MAP.md quote W-087 from "i said the tent…" onward inside quotation marks without saying the first sentence is omitted. RESULTS.md says this is the convention, but the carriers themselves do not flag it. Add "(second sentence on)" or an ellipsis, or quote in full.
6. Non-blocking: agent sentences not consistently labelled. Most notes say "note by the Claude Code session 62d1a55c, agent-written". Unlabelled session sentences: RULES.md:3 header summary ("§E3 … is archived in place … L3, V, the State Law and H1 are unchanged … No row of this file encodes the cylinder yet"), the PROOFS.md `exterior-links` and `cylinder-candidate` row additions, the TRACE.md W12–W17 row note, and the CLAIM-MAP.md drawing paragraphs (partly labelled). Also: RESULTS.md's "Checks" table is stale about `check_research.mjs` (it now passes; the pin was added to `.github/scripts/research_contract.current-edition.json`, a bookkeeping change the head may make alone but the results file should say so). The W-086 approvals `topic` ("The tent and the envelope measurement are archived") is wider than the W-087 scope; the binding corrects it.
7. Non-blocking: register. Retirements CL-167 and CL-173 go beyond the brief (disclosed in RESULTS). CL-173 and T32 mention "the cylinder drawing"; retiring them is fine because W-088 does not make the cylinder a drawing rule, and RULES.md:138 says so. No register row exists for W-088 or for CP:69 (a rebuild refuses it under tracker #68), so the cylinder ruling is in the carriers but not in CLAIMS.jsonl. CL-206 approval difference and the 14 "gone" rows are pre-existing.

## Your checks, in order

1. **L3, V, State Law, residual space/volume, H1: no substantive change**, apart from finding 1. Clause moves at CP 269 and 271 are drawing-rule clauses only ("shadow drawing rule"; "no trace-sensitive drawing rule is adopted; which drawing rule … hard-max shadow"); every L3 sentence of the trace paragraph is intact.
2. **Word for word, dated, TC-cited:** yes, verified byte for byte (above). Archive blocks carry date 2026-11-10, TC-032 and the three rulings.
3. **No new theory sentence of the session's in the current text:** yes. CP current text gains only his W-088 words. Agent sentences appear only in notes, bindings and history carriers (see finding 6 for labelling gaps).
4. **Cylinder ruling in his words only:** yes (CP:69, THEORY.md:98, current.md, decisions.md, RULES/SIGNATURE/LEAN/PROOFS notes). Nothing claims it decides the surface question, containment, the state/residual space, or that L3 is normalized by it; `cylinderNorm` is stated to stay a candidate; the radius-1 identification sits only in the W-088 binding, marked as the session's. Placement directly after the cone's dimensions is the session's choice (TC-033 option 1) and is not a ruling.
5. **CLAIMS.jsonl:** ten rows retired by hand with a TC-032 `tc_applied`/`tc_note` and the id reserved, as TC-030 did; CL-197 and CL-203 re-keyed to the carrier with `statement_before` kept, as TC-028/029; 13 pointer re-points correct. No statement of Will's reworded. Consistent with the register's conventions (0 statement/0 status differences on the check).
6. **Explanations rows:** nothing derived from `dec-20261110-formula-at-cell-level-first` or `dec-20261110-l3-at-a-single-moment`. No carrier contains the "cell level" or "single moment" ideas.
7. **Grep for current-theory tent/drawing-rule statements:** see finding 4; CURRENT-POSITION.md itself is clean apart from the residual-space line's "Its drawing rule stays open" (finding 3).

## Adversarial check

I tried the case "does the check pass if a moved sentence was altered?". `make check` and the register check would not catch it (they compare statements, not history blocks); my own byte comparison did, and it came back clean. So the guarantee that history is word for word rests on this review, not on a gate.

## Not checked

Lean sources and `lake build` (none changed; the untracked Lean modules and the 53 `check_proofs.py` failures predate this work). The `package/` drawings. The full text of SUPERSEDED-ADDITIONS.md, CURRENT-POSITION.PROPOSED.md and the draft files beyond what the applied files show. Every line of claim-map.json and CLAIM-MAP.md (spot-read; entries are appended notes with summaries and statuses unchanged). Whether `ONTOLOGY.json` still validates against its schema beyond `make check`.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** TC-032 and TC-033, on the uncommitted working tree over `ce12dcf`. The fixes are in this folder's `RESULTS.md` (its review-fixes section) and in the carriers, all first committed in `6dc5ee22`. Will's W-094 came later (2026-11-11).

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. H1 sentences moved (blocking decision) | closed | Recorded as decided for him and reversible by his "undo": `STATUS.md`, block "Decided for you later on 2026-11-10 …", first bullet. |
| 2. Dynamics sentence moved; stacked blank lines | closed | The moved sentence is the second bullet of the same STATUS block. The blank lines at `CURRENT-POSITION.md:282–286` are TC-032's convention of keeping every line number, not a defect. |
| 3. Dangling "(§12)" | closed, by Will | W-094 ("… so do nothing with them …"; register R-2, now Settled) keeps lines 71 and 75 exactly as they are, with no note. Line 289 (old 283) carries the same "(§12)". W-094's binding does not name it, but it is the same sentence, so I read it as covered. |
| 4. Carriers still state a drawing rule | closed | `THEORY.md:396` is archived in place. The note for `:361` sits at `:367`, because the list is bound by CL-188. `:116–125` is left, with the reason stated: it defines L3's residual space, which W-087 and W-094 keep. `RULES.md:35` is named in the dated header note at line 3. |
| 5. W-087 partial quotes | closed for the carriers named | THEORY.md, current.md, decisions.md, RULES.md, SIGNATURE.md and the CLAIM-MAP paragraphs now read "[...] i said the tent …". |
| 6. Unlabelled agent sentences | closed | Labels are present at `RULES.md:3`, `PROOFS.md:56` and `:58`, `TRACE.md:94` and the CLAIM-MAP TC-032 paragraphs. The checks table in `RESULTS.md` is corrected, and the W-086 `topic` is narrowed. |
| 7. No register row for W-088 | closed (moot) | W-092 replaced W-088 (TC-037), and `CURRENT-POSITION.md:69` now carries W-092. |

**New problem.**
- N1, low. Finding 5 did not name the Lean headers, and the same unmarked cut stands in eight of them: `Attraction`, `CellAdmissibility`, `Cells`, `Heredity`, `NeverRaisesInstances`, `ReachInSweep`, `Wedges` and `WeekFacts` (`theory/proofs/lean/Obelisk/*.lean`). Each reads: and, on the scope, "i said the tent and the envelope measurement basis we had landed on have to go. L3 is L3 nothing has changed." (W-087). His first sentence is dropped with no mark.
  - Fix: write "[...] i said the tent …", as the Markdown carriers do. The change is comment-only.

RECHECK: 1 open

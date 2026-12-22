# Brief: one combined change record of proved results, and candidate records for the five #203 modules (tracker #213)

Agent-written 2026-11-13 by alpha-trion, a subagent of the head session `b7231f99`, recording the head's brief as received. Tracker #213. DRAFT ONLY: nothing is applied to `theory/CURRENT-POSITION.md` or `theory/APPROVALS.jsonl` until Will says yes.

## Source

Ledger row `dec-20261113-combined-change-record-pasted` (row 476 of `research/history/decisions.jsonl`): a pasted block with no typed words outside it, recorded as a paste and acted on as his direction. It asks for:

- the trunk's proved results (the threshold range, the resting state that is not level, the arrow failing round the axis) and the main #203 proved results (the meridional mirror, the 45-degree fold equivalence, the arrow kept in a flat slice), in plain words for his sign-off;
- candidate records for the five #203 Lean modules;
- in the draft, his ruling "Material/constitutive is modal reachability, not is-and-isn't at once" for CURRENT-POSITION and APPROVALS;
- the polarity/catuskoti proposal kept as a held source, unadopted.

## Rules of the brief

- Work in `/Users/will/Developer/obelisk/.claude/worktrees/head-b7231f99`. Write only new files: `theory/changes/TC-043-DRAFT-proved-results-and-modal-reachability.md` (status draft), `theory/conjectures/C-081-*.md` to `C-085-*.md` (candidate records, status proved, not adopted; one per module: HiddenInformation, ConeStateSpace, ConeMirror, ArrowRate, FoldCondition), and this folder (`brief.md`, `PLAIN-WORDS.md`).
- Do not edit any existing file: another agent is editing TC-042, APPROVALS, CLAUDE.md, ANSWER.md and some `theory/` notes.
- No commits, nothing downloaded, no Lean build (read the modules; `lake env lean` read-only only if a statement is in question).
- Nothing read as activation; no meaning proposed for anything Will holds beyond his recorded words.

## Deliverables

1. **TC-043 (draft)** in the house pattern (`theory/changes/TEMPLATE.md`, TC-039 to TC-042): (a) each proved result in one plain sentence with its exact hypotheses, theorem names, record, and place in CURRENT-POSITION, each checked against the Lean statement; (b) his modal-reachability ruling, quoted exactly and attributed as pasted, its earlier appearance only in a pasted block in another assistant's voice (ledger `dec-20261113-203-worker-msg-2315`, item 4), checked against the approved text on material/constitutive and height, with any tension stated and not resolved; (c) the exact CURRENT-POSITION lines and APPROVALS rows, keys written as W-(next); (d) what stays out.
2. **C-081 to C-085**, one per module, in the house form of C-077 to C-080.
3. **PLAIN-WORDS.md**: the same content as he will read it, one page, each item one or two plain sentences, no labels he did not coin, no theorem names, picture first where it helps, ending "Say yes to apply all of it, or name the items to leave out."

## Report

The PLAIN-WORDS text in full, any tension found in (b), the files written, and `STATUS #213-D: ...`.

## Second brief, 2026-11-13: apply TC-043 on his answer (tracker #213)

Agent-written 2026-11-13 by an alpha-trion subagent of the head session `b7231f99`, recording the head's second brief as received. Will typed "yes with the fourth 45° equivalence added too" (ledger `dec-20261113-yes-tc043-with-fourth-equivalence`, row 477) to the head session's question "Yes to all of it, or yes with the fourth 45° equivalence added too?". The brief: apply everything in the draft, plus the fourth 45-degree equivalence the draft left out because of W-091 (the cone as its own dual under the pairing measured from A; `FoldCondition.four_conditions` and C-082's `dual_K` results), with a dated note that his yes sets W-091 aside for this one point and that nothing gives the 45° angle or the pairing a meaning. Rename the record without "-DRAFT", set it applied, and record his answer; apply part (c) with keys W-103 (the results) and W-104 (his sentence), and a dated note on W-091's binding; index rows for C-081 to C-085 and TC-043; the formal statement, the panel brief, `theory/current.md` and `theory/decisions.md`; the claims register by its procedure; the research pin. No commits, nothing downloaded, no Lean change; not to edit `research/history/`, `STATUS.md`, `CLAUDE.md`, `AGENTS.md` or `records/runs/20261113-empirical-roadmap/`. What was done and checked is in `theory/changes/TC-043-proved-results-and-modal-reachability.md`, "Verification".

## Third brief, 2026-11-13: apply the review (tracker #213)

Agent-written 2026-11-13 by an alpha-trion subagent of the head session `b7231f99`, recording the head's third brief as received. Tracker #213. Apply starscream's review of TC-043 (`review.md` beside this file, 13 findings) on the committed state `5b4cd491`, in two commits kept separate so that the second can be reverted on its own: **A**, records only, no line of `theory/CURRENT-POSITION.md` changed (findings 1, 6, 10, 12 and 13, and a note in W-103's binding for finding 2); **B**, the corrections to the approved text (findings 3, 4, 5a, 5b, 7, 8 and 11, with the matching record changes; finding 9 not applied), with a dated section "Corrections after review (tracker #213)" in TC-043, then the claims register by its procedure, the pins, the register tests' line expectations and the research contract, and every check. No Lean change, nothing downloaded; not to edit `research/history/`, `CLAUDE.md`, `AGENTS.md` or `STATUS.md`. While the work ran, the head relayed Will's answer to its question "Push it with those fixes?": "Yes, push it" (equal to the label of the reply button offered; typed or clicked not shown; ledger `dec-20261113-yes-push-tc043-with-fixes`, row 482, transcript line 5867), read by the head as approving the corrections of findings 3, 4, 5, 7, 8 and 11 and keeping the three sentences of finding 2; and asked that the session's message before that answer be added to `AS-PUT-TO-WILL.md`. What was done and checked is in `RESULTS.md`.

## Fourth brief, 2026-11-13: finish commit B after the machine restart (tracker #213)

Agent-written 2026-11-13 by an alpha-trion subagent of the head session `b7231f99`, recording the head's fourth brief as received. Tracker #213. Resume from HEAD `36580ae9` (clean), where the corrections to the approved text are already in the WIP commit `06be791d` (lines 279, 281, 283, 285, 290 and 291 of `theory/CURRENT-POSITION.md`, on Will's "Yes, push it", ledger `dec-20261113-yes-push-tc043-with-fixes`, row 482). Left to do: in TC-043, a dated section "Corrections after review (tracker #213)" giving each change old to new, the finding-3 note with the single-place counterexample, items 1, 3 and 6 (findings 5a, 5b, 4) and the two "a pattern" lines, a pointer in part (c), and the "Reviewed" paragraph; dated finding-3 notes in C-081 and C-084; dated notes on items 1, 3 and 6 of `PLAIN-WORDS.md`, its text kept; finding 7 in `theory/current.md` and `PANEL-BRIEF.md`; a correction note appended to W-103's `binding` (no other row or field changed); the TC-043 row of `theory/changes/README.md`; `RESULTS.md` section B; `check_docs.py` and `check_proofs.py`; one commit, nothing amended. Not to resync the claims register or re-pin anything (the head regenerates them afterwards with the new command of tracker #214, so `claims_register.py check` failing on the corrected lines is expected until then); not to edit `research/history/`, `CLAUDE.md`, `AGENTS.md`, `STATUS.md`, `.github/scripts/`, `theory/CLAIMS.jsonl`, `theory/claims-bindings.json` or the research contract; no Lean change, nothing downloaded. What was done and checked is in `RESULTS.md`, "Commit B".

# Review: dynamics, activation and coordinate positioning inventory (tracker #122)

Agent-written 2026-11-11 by the `starscream` reviewer (Opus 5.5), a subagent of the Claude Code session `62d1a55c`, on the lead's brief. Independent: I did not write the inventory. Read-only apart from this file; nothing committed, no tracker writes, no Lean builds.

## Version reviewed

Committed at `6dc5ee2` (branch `claude/session-62d1a55c-20261111`); the working tree is identical to the commit for both files (`git status` clean for this folder).

- `INVENTORY.md` sha256 `6943d6594767bea36bf95bfb4620e3355079a0585dd5d7d3bc03292cf65229d5`
- `brief.md` sha256 `2e415a44145b8f2f6f4e64fa5a6b37a1d3d2d4cbf265f312802e4f905ca469c9`

## Verdict

**Pass with changes (3 findings).** The quotations are accurate and the "kinds of words" tags hold up: I found no misquote and nothing typed by an agent passed off as his. But the inventory is a snapshot of the morning of 2026-11-10. Ten later rulings (W-085 to W-094, TC-032 to TC-038) make many of its "Settled" and "Open" statements wrong as current statements. Because the inventory is meant to be groundwork for deliberation, a reader who takes its "Settled" lists at face value would build on rulings that have since been withdrawn. A dated banner fixes this. It does not need to be rewritten.

## Findings (by severity)

1. **Major: statuses overtaken by W-085 to W-094 and TC-032 to TC-038, with no notice.** Specifically:
   - `INVENTORY.md:33` (§0 item 4), `:251` ("The cylinder as invariant" under Settled), `:269`, `:270`, `:276` (3(e)1), `:306`: the cylinder was recorded as W-088 (TC-033) and then **replaced by W-092 "No cylinder. No need for it" (TC-037)**.
   - `:35` (§0 item 6): "has not been applied ... the tent is still the working default at CP:277". **TC-032 has since been applied** (W-085, W-086, W-087).
   - `:104` ("Height and direction may change between moments" under Settled), `:234` and `:235` (W-024, W-025, W-026 listed as live rulings), and `:251` ("height and direction may change", "identity by label"): these answers were **withdrawn by W-090 "cell is "a fixed place"" (TC-035)**.
   - `:228` (W-016 listed as a ruling), `:251` ("nothing inside the cone" under Settled), `:148` (1(e)5, a tension with W-016): **W-016 was withdrawn by W-089 (TC-034)**.
   - `:34`, `:109`, `:147`, `:271`: the "A." straight-in slide is described as settled for its case. Under W-090 cells do not move, and MUST-DO item 7 lists the "A." answer as open.
   - `:230`, `:161`: W-018 ("it's "cells" and those are the fundamental units") is unqualified here. **W-093 "1st" (TC-038)** now makes a cell one fixed spot and expression "the word for what sits in the space".
   - `:131` ("interior share"), `:255` and `:306` (meaning of the 45° angles): the angle test from A is **archived by W-091 (TC-036)**. The 45° sides remain approved; the angle-test readings do not.
   - `:212`, `:304` (how L3's residual volume is read after the archive): **W-094** keeps the residual space, the density line and H1 as they are, and L3 is on hold (`dec-20261110-l3-is-a-reading-hold`).

   Fix: add a dated "Overtaken 2026-11-11" banner under the title that lists these lines and the ruling that overtakes each. Leave the body as written, because it was a true snapshot when made.
2. **Medium: no tracker citation.** `INVENTORY.md:3` and `brief.md:3` say "No tracker issue". The work is tracker #122, filed after the fact on "Do the issues stuff retroactively please". Fix: add "tracker #122 (filed retroactively 2026-11-11)" to both headers.
3. **Low: "Settled by a ruling" includes items that exist only in the ledger.** `:109` (the "A." answer, "ledger only, no W-number") and `:251` (the cylinder, "ledger, no W-number") sit under "Settled", while §0 says they are "Not yet in APPROVALS". Fix: move such items to a separate line, "his word, recorded in the ledger, not in APPROVALS".

## What I checked

- **Quotations, by script.** I checked 249 quoted spans in `INVENTORY.md` against `theory/APPROVALS.jsonl`, `research/history/decisions.jsonl`, `records/WILLS-WORDS.md`, the Gemini `TRANSCRIPT.md`, the 2026-11-09 handoff bundle, the standing pages, TC-016, TC-020, the C-036 to C-039 conjectures and `CURRENT-POSITION.md` (at `6dc5ee2`, `63f6847` and `6860954`). Matching normalised quote marks and whitespace, and split each quote at its ellipses. 234 matched outright. I resolved the other 15 by hand:
  - 12 are quotations of agent files (run-folder RESULTS and reviews) and match once line wraps are allowed for.
  - 3 are quotations of Will (C-038 line 16, Gemini turn 7, S39) and match segment by segment.
  - Mismatches: **0**.
- **Locators.** The decisions-ledger line numbers 141, 146, 148, 153 and 160 to 166 point at the named row ids, both at `6dc5ee2` and in the working tree. The APPROVALS lines for S27, W-016, W-034, W-055, W-077, W-082 and W-083 point at the named keys.
- **Tags.** W-031, W-036 and W-058 are tagged as button text. W-055 and W-054 are tagged as short answers to the head's wording. Gemini-written "rulings" are kept out of his words in §4, consistent with `TRANSCRIPT-FINDINGS.md`.
- **Currency against W-085 to W-094 and TC-032 to TC-038.** I read each approval row's topic and verbatim field and checked `theory/CURRENT-POSITION.md` lines 23 to 75 and 275 in the working tree.

## What I did not check

- The Lean modules the inventory summarises in 1(d), 2(d) and 3(d). No builds, as the brief instructs; I took their RESULTS as the inventory did.
- The run-folder one-liners in 1(c), 2(c) and 3(c), beyond the quotes above.
- Primary sources behind the [strand] and [relayed] quotations (the MacBook transcript is not on this machine). I checked only that the quotes match the bundle files they cite.
- The tracker itself (no ArtifactData access in this run).

REVIEW #122: pass with changes (3 findings)

## Fixes applied (2026-11-11, agent-written)

Agent-written 2026-11-11 by the Claude Code session `62d1a55c` (seal), a subagent applying this review on the lead's brief. Dated notes labelled agent-written; historical text kept, with corrections added beside it rather than deleted. Nothing committed, no tracker write. In `INVENTORY.md` and `brief.md`; the body of INVENTORY.md is left as written.

1. Dated "Overtaken 2026-11-11" banner under the title listing every line this finding names and the ruling that overtakes each: W-092 (cylinder), TC-032 applied (W-085 to W-087), W-090, W-089, the "A." answer under W-090, W-093, W-091 (TC-036), W-094 with the L3 hold. It states that the line numbers are those before the banner was added.
2. "tracker #122 (filed retroactively 2026-11-11)" added as a dated note under the header of both `INVENTORY.md` and `brief.md`.
3. The "A." answer (1(b)) and "The cylinder as invariant" (3(b)) moved out of "Settled" into a line "His word, recorded in the ledger, not in APPROVALS", text as written, each with a pointer to the banner.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** Commit `6dc5ee2`. The fixes are in `de2e8b1a` (seal), as the "Fixes applied" section above says.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. Statuses overtaken | closed | The "Overtaken 2026-11-11" banner is under the title of `INVENTORY.md`, and it covers every line the finding named. I checked its line numbers against the `6dc5ee22` version: lines 35, 104, 131, 212, 228 and 251 hold what the banner says they hold. |
| 2. No tracker citation | closed | Dated tracker notes (#122) are under the headers of `INVENTORY.md` and `brief.md`. |
| 3. Ledger-only items under "Settled" | closed | `INVENTORY.md` lines 125 and 270 now read "His word, recorded in the ledger, not in APPROVALS". |

RECHECK: 0 open

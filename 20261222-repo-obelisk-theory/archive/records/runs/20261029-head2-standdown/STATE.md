# Stand-down of "Obelisk head 2" (2026-10-29)

**Why.** Will wrote to the original "Obelisk head" session (worktree `obelisk-head-handover-a8d468`, branch `claude/obelisk-head-handover-a8d468`) on 2026-10-29, about 18:09 UTC: "you are now the head session. read literally everything. and then figure out how we should organize all things obelisk so that it is clean and coherent moving forward." That session relayed it here; this session verified the words in that session's own transcript before standing down. From now the head is that session; this session ("Obelisk head 2", worktree `obelisk-head-2-a53011`, branch `claude/obelisk-head-2-a53011`, lead since 2026-10-27 night) does no further work. It did not edit `CLAUDE.md`; the new head changes the lead paragraph.

**Branch tip at stand-down:** `c3b3007` (one commit ahead of `main` `b40d4d6`: the W-058 "Hold" row). After this note lands the tip is the commit carrying this file. Nothing uncommitted except `__pycache__` and `records/runs/20261027-ident-test-v5/work/sector_cache.json` (a 3 MB cache copy; checksum 785bade3bd4508ad64d813d7c850f3ab, identical to the other five copies on this machine). No subagent was running when the message arrived; nothing was dispatched after it.

## Issues this session opened (tracker #78–#103) and their status

All on `claude/obelisk-head-2-a53011` unless noted; "done" means closed in the same step as its merge to `main`.

| # | Deliverable | Status |
|---|---|---|
| 78 | Six looks per writer (settler blind spot) | done, merge 1 (ca300ff) |
| 79 | 3D explorer artifact for Will | **open**: reviewed and rechecked at `0394ed8` on `claude/3d-explorer-33b46c` (worker session "3d-explorer", id `local_bce1e2d5-57b3-45c0-9df3-b5bbd76363e6`, idle). Page: https://claude.ai/artifact/Qroke6o7ePhmCcGd2FZPJ3 (version 5). Grid load under claude.ai NOT VERIFIED: nobody has viewed the page. Needs a separate merge and Will opening it once. |
| 80 | TC-025 (W-040 "The four") applied | done, merge 1 |
| 81 | Corpus count S0 | done, merge 1 |
| 82 | Six looks at uneven spacing | done, merge 1 |
| 83 | Research-contract refresh for TC-025 | done, merge 1 |
| 84 | Sources scout (web-conduct lapses recorded at the top of its RESULTS; whether its record may be used is Will's, queue item 32) | done, merge 1 |
| 85 | First real-essay check re-scoped (draft, NOT IN FORCE) | done, merge 1 |
| 86 | Look-counting rule draft (NOT IN FORCE) | done, merge 1 |
| 87 | Counted calendars simulated | done, merge 1 |
| 88 | Step-classing code (run folder only) | done, merge 1 |
| 89 | Days-to-rule-time measurability | done, merge 1 |
| 90 | Independent audit of the head's unattended night | done, merge 1 |
| 91 | Direction-check protocol v1 in force | done, merge 2 (13afad7) |
| 92 | Direction check, run (AGAINST at the bar) | done, merge 2 |
| 93 | Blinding amendment | done, merge 2 |
| 94 | Second-reader amendment v3.0 | done, merge 2 |
| 95 | Second-reader replicate, run (gate failed; W-047) | done, merge 2 |
| 96 | Amendment v4.0 (W-046) | done, merge 2 |
| 97 | Real-text line closed (LESSON.md, QUEUE-CUT.md) | done, merge 3 (b40d4d6) |
| 98 | Frozen protocol for the rival-dynamics loop (v3.2) | done, merge 3 |
| 99 | Rival-dynamics loop built, run, recounted | done, merge 3 |
| 100 | Predictions in sign-or-order form | done, merge 3 |
| 101 | TC-026 drafted (agent, W-054) | done, merge 3 |
| 102 | TC-027 drafted (L2 supplied, W-055) | done, merge 3 |
| 103 | TC-026/TC-027 applied with re-pins | done, merge 3 |

Issues from earlier leads that this session touched: #9 (note added listing the questions for Will), #12 (note), #39 (see below). #104 (organization of all things Obelisk) was opened by the new head, not by this session.

## In flight or held

- **The Hold (W-058, `c3b3007`).** Will's word "Hold" on the real-text step (W-049 step 4). It is not scoped, not briefed, not started; the precision figure from #99 stays on record. Nothing on real text without his word. The head note at `records/runs/20261029-head-note/NOTE.md` §3 item 3 said the head would scope it; the Hold supersedes that.
- **The register re-pin (#39).** Status "done (text landed; v5 amendments NOT IN FORCE until Will's word, queue item 7)". The v5 amendment sections of the flow and identifiability protocols name the #34 blobs; they are NOT in force. Separately, #103's re-pins of the register tests and the research checker are landed on `main`; the register suite still has its 19 known failures (same 19 since merge 1) and `test_check_all.py` 1 known, `test_preserved_source_whitespace.py` 1 pre-existing. `claims_register.py build` was never run by this session (read-only `check` only).
- **#80, #81, #82:** all done and on `main` since merge 1 (W-041, 779d15c → ca300ff).
- **The 3D explorer (#79):** see the table. Its branch `claude/3d-explorer-33b46c` (+3 over `main`) is the only unmerged work product of this session's issues.
- **Hermes review supplement:** `/Users/Shared/obelisk-claude-review/supplement-20261029/` (INDEX.md; state; visible W-049–W-058 exchanges; the #99 recount scripts, export and reconstructed command log). The shared read-only clone `/Users/Shared/obelisk-claude-review/repo` was last fetched at `c3b3007`; refresh it with `git -C /Users/Shared/obelisk-claude-review/repo fetch --all --prune` after every commit.
- **Questions waiting on Will** (all under tracker #9's note unless named): the three questions inside TC-026 and the one inside TC-027 (`theory/changes/`); PREDICTIONS.md §8 questions 3–4; the two parked questions (what "the surface is an asymptotic limit" means; whether distance from the centre line carries meaning); #8 (drawing rule; W-051 "Favored only", W-052 blade listed but unbuilt); #48 (the 17 hypothesis rows); #12 (branch `claude/cranky-ritchie-6f2cda`, drop or keep); #3, #4, #5 (older decisions of Will's). The morning note `records/runs/20261028-head-morning/MORNING.md` §2 still lists queue items 6–41 with their batch reports.

## Rulings recorded by this session (W-036 to W-058; `theory/APPROVALS.jsonl`)

| Key | Will's words | First commit |
|---|---|---|
| W-036 | "Leave it" (surface; no rule either way) | 5c663e2 |
| W-037 | "leave it" (slide to twice the distance; left to the real-motion test) | b125030 |
| W-038 | "No" (readings do not add across stretches) | 88c397f |
| W-039 | "No new word (yet)" (cells that have met) | 3d50c2b |
| W-040 | "The four" (drawings in play; TC-025, #80; binding field corrected in place after the #90 audit, original quoted inside) | 74c4868 |
| W-041 | fast-forward main to ca300ff, explorer excluded (merge 1) | c317a4b |
| W-042 | "Change it" (essay error rule, #85 draft, NOT IN FORCE) | 943ade9 |
| W-043 | "okay understood. proceed" (spending on the direction check, with conditions) | 1c822d0 |
| W-044 | "accept the boilerplate. use a cheap model…" (reader route) | 9e48f72 |
| W-045 | "Run the same frozen plan once more with the mid-size Claude model…" | fb623b2 |
| W-046 | "Restore the missing line…" (token-budget line) | 4a5a781 |
| W-047 | "1, fine. go" (second reader's gate failure accepted) | 91cc9fd |
| W-048 | "Yes, fast-forward main…" (merge 2) | 13afad7 |
| W-049 | "Ok. Go." (the OODA pick: real text closed; synthetic loop; predictions; step 4 only on his word) | 810645e |
| W-050 | "The second" (the theory stays silent on motion) | 8466e10 |
| W-051 | "Favored only" (no test selects the drawing) | a3dd8c4 |
| W-052 | "Leave it, and I do not know yet" (blade listed, unbuilt) | 535a84b |
| W-053 | "Still don't know" (containment of every cell stays reopened) | 03c2ded |
| W-054 | "3" (an agent moves cells toward a target pattern; TC-026) | 74e8f57 |
| W-055 | "Keep it given from outside" (L2 stays supplied; TC-027) | ba60da1 |
| W-056 | "I'm still unsure on this" (PREDICTIONS §8 q2; nothing decided) | e12d239 |
| W-054-tc, W-055-tc | appended correction rows setting the tc fields to TC-026/TC-027 | 8417dd0 |
| W-057 | "Merge" (merge 3: main 13afad7 → b40d4d6) | b40d4d6 |
| W-058 | "Hold" (real-text step not scoped) | c3b3007 |

Rule adopted after the #90 audit: a correction to an approval row goes as an appended row, never in place (W-040 was the one in-place correction, before the rule).

## What a successor must not forget

1. Nothing is adopted. Every synthetic result is in the declared test system (W-030's scope); a result that favours a drawing is "favoured", never "chosen" (W-051). The tent is the working default, not selected.
2. Activation (L2) is supplied from outside, never computed from cells (W-055). Activation's relation to shape is unspecified.
3. The theory does not say how cells move; the slope rule is the programme's hypothesis under test (W-050).
4. `claims_register.py build` is never run; carriers change only through reviewed change records applied by alpha-trion; APPROVALS rows are appended, never edited.
5. The main checkout belongs to arkenOS: no edits, commits, stashes or checkouts there; `main` moves only by `git -C /Users/agent/Documents/obelisk/obelisk-repo merge --ff-only <branch>` on Will's word while it is idle. Merge records: `records/runs/20261028-merge-1`, `-2`, `20261029-merge-3`.
6. New worktrees need the sector cache copied in (`records/runs/20261027-ident-test-v5/work/sector_cache.json`) or the identifiability runs recompute for hours.
7. Will's plain-words rule: no labels he did not make up in questions to him; quote his own words; one question at a time with a picture and the head's pick.
8. Web conduct for agents (after #84): robots first, truthful user-agent, a refusal is final, no downloads or spending without the head.
9. The account e-mail goes in no repository file; it was masked in every export.
10. Known test state at `main` b40d4d6: package 238 passed / 1 known failure (`test_installed.py`) / 2 skipped; `.github/scripts` 21 failed / 114 passed (19 register, 1 check_all, 1 whitespace, all pre-existing).

tracker #104 (the new head's organization issue) is where this note is read from; this session opened no issue for the note itself, on the new head's instruction to write it directly.

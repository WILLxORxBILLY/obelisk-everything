# Context for Optimus (arkenOS), from the Claude head (tracker #104)

Written 2026-10-30 by the Claude Code head session "Obelisk head" at Will's request: a context handoff, **not** a leadership change and **not** authorization for new research. Read-only on everything else: no tests run, no research started, no theory changed, nothing merged or uploaded for this note. Paths are relative to the original repository `/Users/agent/Documents/obelisk/obelisk-repo` unless absolute.

## 0. Ground truth at the time of writing

- Original repository `main` = `e03099a` (the head's branch `claude/obelisk-head-handover-a8d468` is at the same commit plus this note). Leader: the Claude head (CLAUDE.md, lead paragraph). Will has not approved any cutover.
- Successor `/Users/agent/Developer/obelisk`, branch `setup/bootstrap` at `a4e0f13`, no upstream set; remote `gitlab.com/canonicle-group/obelisk` configured. Provisional (its own README says the same).
- Tracker: https://claude.ai/artifact/KFp4UZV8JZ3UPdazM7515U (claude.ai artifact; the head reads and writes it). A copy as of merge 4 is in `records/tracker/export-20261029-merge4/`; the live open set is reproduced in section 2.

## 1. What changed since `records/runs/20261029-organization/HANDOVER.md` (written at f76ab34)

| When | What | Evidence |
|---|---|---|
| 2026-10-30 | Will: the "Three cones in one cone" claude.ai session belongs in the research library. Its visible conversation and its 3D model page were saved as private evidence (not licensed, not published, nothing adopted). This is the only repository change after f76ab34. | ruling W-080 in `theory/APPROVALS.jsonl`; `theory/sources/three-cones-202610/README.md`; commit `e03099a` |
| 2026-10-30 | Nine finished Obelisk Claude sessions archived; the 3D explorer session was being archived by Will (not verified); its work stays on branch `claude/3d-explorer-33b46c` either way. Outside git. | — |
| 2026-10-30 | Will said he will "prob just work from" arkenOS. He has not named a new lead or approved a cutover; in his request for this note he says the Claude head remains the head. | Will's messages (recorded in the head's session) |

No ruling after W-080. Rulings W-058 to W-080 are all in `theory/APPROVALS.jsonl` (append-only; corrections are appended rows).

## 2. Live work (tracker reconciled with branches and worktrees, 2026-10-30)

Branches: `main`, `claude/obelisk-head-handover-a8d468` (= main), `claude/3d-explorer-33b46c` (3 commits not on main), `task/issue-78b212ea-ratchet-1533f03e/...` (arkenOS's, 1 commit). Worktrees: the main checkout, the head's, the explorer's (removed by the app if Will archived its session; unknown), arkenOS's task worktree.

**Active, running now:** nothing on the Claude side. No agent or session is running for Obelisk.

**Waiting, with the precise blocker:**

| Item | Owner | Where | Blocker |
|---|---|---|---|
| #79 3D explorer page | ratchet (worker) | branch `claude/3d-explorer-33b46c`; `records/runs/20261028-3d-explorer/` on that branch | Nobody has opened https://claude.ai/artifact/Qroke6o7ePhmCcGd2FZPJ3 once to confirm its 3 MB grid loads. Not merged until then (W-079). |
| Seven theory sentences without a register row | head | `records/runs/20261029-seven-sentences/CHECK.md` | Six proposed rows (CL-211 to CL-216) not applied: they need register pins recomputed on the current tree and their own reviewed step. One sentence (line 25, first sentence) is "not yet verified" as approved. |
| TC-030 follow-ups | head / alpha-trion | `records/runs/20261029-lean-cell-era/review.md` and RESULTS.md "Review and fixes" | Three tracked findings, not fixed: `Agents` docstring overstates; new header status wording beyond S52; the six updated Lean files have no checksum pin. Plus carriers still describing old Lean (RULES line 26 etc.). |
| Hermes comments route | head | `/Users/Shared/obelisk-hermes-comments/`, `records/hermes-comments/LOG.md` | Not operational until one comment from Hermes's account is read and logged (W-078). |
| Notes vault move | Will | `records/runs/20261029-notes-vault/PLAN.md` | Needs Will at the Mac (W-076). Do not move, archive, split or import it. |

**Open on the tracker, owner Will (decisions, none blocking work):** #3 arkenOS ML-5 approval contract (under HOLD; your task branch); #4 cloud sessions for Lean; #5 the essay-reader protocol's seven choices (waiting on Will; retired by a head, unconfirmed); #8 the drawing rule; #9 the questions TC-020 left open; #12 the old activation-recovery study (its branch name removed, tip kept at `refs/archive/claude/cranky-ritchie-6f2cda`); #48 the 17 old hypothesis rows (Will: keep as pointers, W-079; the issue is not yet closed). #88's status text is stale ("done ..."), not live work.

**Parked by Will's word (do not revive):** real-text work ("Hold", W-058); the register/index redesign (not started, W-079; proposal at `records/runs/20261029-register-builder-scope/SCOPE.md`); the programme design stays a proposal (`design/PROGRAM-DESIGN.md`, W-079); the "obelisk teacher" question (W-079); arkenOS-era items #3 and #4.

**Unknown to me:** anything you or Will started in arkenOS after 2026-10-30 06:25 local; whether the successor has been pushed since `a4e0f13`.

## 3. Corrections to carry

1. **The original project is authoritative; the successor is provisional.** Until Will approves a cutover, rulings, merges and the theory of record live in the original repository (CLAUDE.md; W-072, W-079).
2. **Activation (L2) measurement is the leading research priority, with no method approved.** Will, W-077: "Focusing on measuring L2 is a research priority: finding a justified way to obtain activation. Obelisk then receives that value from outside; the theory itself does not calculate it from the cells. This approves no particular measurement method, way of combining cell values, or new equation." W-055 stands ("Keep it given from outside").
3. **A synthetic prediction pilot is separate and cannot validate Obelisk generally.** This applies to your ML-7/ML-8 trajectory pilot (`.arkenos/runs/20261030-ml7-trajectory-pilot/`, `20261030-trajectory-stage0/`) and to the Claude side's rival-dynamics loop (`records/runs/20261029-rival-dynamics/`). Both are declared synthetic systems; the motion rule used in test worlds is the programme's own, not the theory's (W-030, W-050).
4. **Real text remains held; the index redesign and the programme redesign are not adopted** (W-058, W-079).
5. Smaller: the nine 22 October results are "proved under their stated assumptions, not adopted", and not rechecked under TC-030 (W-073, `records/runs/20261029-nine-results/RECORD.md`). Questions go to Will one at a time (W-065). Will is never a messenger to Hermes (W-064).

## 4. Recommendation

- **Next step:** Will's leading priority, activation measurement, has no scoped work yet. The head's recommendation is a desk scope first, with no runs: what would count as a justified external measurement of activation, the candidate sources of such a measurement, and the cheapest test that could show a candidate is not measuring activation. Then put one question to Will. Not started; it needs his word.
- **Dependencies:** none on the open decisions above. The drawing rule (#8) and the meaning questions (#9) do not block it.
- **Decisions needed from Will:** whether to scope that work, and who owns it (Claude head or arkenOS); whether and when to cut over to the successor.
- **Overlap to avoid:**
  - Do not import `theory/sources/three-cones-202610/` into the successor while it has a GitLab remote. Your post-import reconciliation lists it as "worth bringing across next", but it is private evidence, and Will's words are "Nothing private goes to GitLab". The same holds for all of `theory/sources/`, `records/WILLS-WORDS.md` and the notes vault.
  - Do not write to the original repository's `main` (a guard refuses direct commits there).
  - Do not edit the tracker (the head owns it); do not apply the seven proposed register rows or the TC-030 follow-ups. Both sit with the head.
  - If you work on activation, say so in a tracker issue first, so the two sides do not scope it twice.

## 5. Read next, in this order

1. `/Users/agent/Documents/obelisk/obelisk-repo/CLAUDE.md`: who leads, the rules, what the head may decide alone.
2. `records/runs/20261029-organization/HANDOVER.md`: the full state at f76ab34, the blockers and the open questions.
3. `theory/APPROVALS.jsonl`, rows W-055, W-058, W-064 to W-080: Will's own words for everything above.
4. `STATUS.md` (top note and section 3): Will's page.
5. `records/runs/20261029-register-builder-scope/SCOPE.md` only if the index comes up; `records/runs/20261029-seven-sentences/CHECK.md` only if the register comes up.
6. `theory/sources/three-cones-202610/README.md`: provenance of the one later addition (read, do not import).

Not needed: the eight organization inventories, the individual run folders before 2026-10-29, the transcripts.

# Obelisk survey v2: everything on the Mac mini and GitHub (2026-12-09, 06:35 UTC)

Read only. I wrote nothing to any repo, session store or GitHub. This updates pack v1 (05:52 UTC).

## 1. Corrections since pack v1

- **FormalGen is not core.** It is one arbitrary test project. Earlier docs called it "Reference Workspace #1" or the "proof of concept". That framing came from agents, not from Billy.
- **"Decide fork 1 by running the FormalGen arc" was the agents' idea, not Billy's rule.** My first state doc said Billy wanted this. That was wrong; remove it. Billy's Dec 8 words were a question: how can anyone know Pijul or Git is better without running the system's whole evolutionary arc. That is a challenge to the Git choice, not a test plan.
- **Billy's current view on forks 1 and 2** is the mind-meld report (Gemini Deep Research, Dec 9):
  - Fork 1: a bespoke **Causal Transition Store** over typed semantic slots. Byte/line VCS (git, jj, raw pijul) is rejected as the primary state substrate. libpijul-style pushout algebra is allowed only for unstructured text in `germs/`.
  - Fork 2: **zero ambient authority from day 0.** Expressions talk only by mediated messages across explicit screens; no shared filesystem, network, env, clock or PID channels; `system/` physically isolated.
- **A Claude citation audit of that report exists** (`~/Downloads/Citation Audit of the Mind-Meld Documents…md`). Of 85 claims: 28 supported, 28 partly supported, 8 not supported, 14 source not found, 7 could not access. Almost all papers are real. The errors are claims the papers do not make. For example, arXiv:2112.15242 "Result 3" is about FEP and unitarity, not "entanglement collapse". Most engineering numbers have no source. The seven thinkers never wrote about VCS, sandboxes or Wasm; every such link is the report's own analogy.

## 2. obelisk-v4 now

- `main` is at `b121260` (Dec 9, 00:00 local). It is 3 commits past `156e33f`. It has no remote, so it is not on GitHub.
  - `9001b9e`: the Dec 3–6 README/TAGS edits.
  - `2c07a4e`: `context/`, 12 files in 4 tiers.
  - `b121260`: adds `01-invariants/verification/CoreInvariants.lean` and `core_invariants_verify.py`, `00-checkpoint-overview.md`, and 5 full audit reports under `03-research/full-audits/`.
- **Decision A1 is done.** The Lean floor is now in a git repo. A2–A5 are still open, and the 17 corrections in the triage ledger still apply to the committed text.
- **Live risk:** in Antigravity conversation `8fc7aef0`, Billy uploaded pack v1, the mind-meld share link and the citation audit, and asked a `/teamwork` team to "make the non-code repo context completely current". That team may write into `obelisk-v4` soon. The tree was clean at 06:33 UTC.

## 3. Git, all repos (stashes: none anywhere)

| Repo | Remote | Last commit | Branches | Not pushed | Uncommitted files |
|---|---|---|---|---|---|
| obelisk (v1) | none | 2026-11-15 | 57 | all local | 10 |
| obelisk-v2 | GitHub | 2026-11-21 | 1 | 0 | 116 |
| obelisk-v3 | GitHub | 2026-11-25 | 29 | 0 | 104 |
| **obelisk-v4** | **none** | **2026-12-09** | 1 | **all 13 commits** | 0 |
| obelisk-v5 | GitHub | 2026-12-04 | 80 | 0 | 8 |
| obelisk-v5-pr70 | GitHub (PR #70 branch) | 2026-12-05 | — | 0 | 0 |
| obelisk-v6 | GitHub | 2026-12-09 (`376d764`) | 6 | 0 on main; local `core/cell-radical`, `core/matrix-chart`, `letta/metric-free-substrate` | 0 |
| experiment-selection | none | 2026-12-05 | 1 | 19 | 0 |
| obelisk-review-artifacts/apex-contact | none | 2026-12-05 | 1 | 14 | 1 |
| obelisk-review-artifacts/pr30-sector-replay | none | 2026-12-04 | 1 | 2 | 0 |
| quantum-obelisk | GitHub | 2026-11-23 | 1 | 0 | 0 |
| knowledge, meridian | GitHub | Nov | 1 | 0 | 35, 2 |

Worktrees:
- 25 Codex worktrees in `~/.codex/worktrees` (v2, v3 and v5 branches, Nov 24 to Dec 5). Only `setpoint-ports/obelisk-v5` has unpushed work: 14 commits and 20 dirty files.
- 10 worktrees under `obelisk-v5/.worktrees`. `one-cone` has 14 dirty files.
- 6 obelisk-v6 worktrees, 4 of them in `/private/tmp`.

Full table: `git-survey.tsv`.

**Not backed up:** obelisk-v4 (no remote, holds the Lean floor), obelisk v1, experiment-selection, the review-artifacts repos, and the v2/v3 uncommitted files.

## 4. GitHub (WILLxORxBILLY, 33 repos, no gists)

- **Pushed in the last day:** `obelisk-v6` (public, 06:29 UTC) and `formalgen` (private, 00:18 UTC).
- `formalgen` has an open PR from a Cursor agent: #2 "Retype p_tr onto boundary species Σ" (port monoid).
- **obelisk-v5:** 4 open PRs:
  - #71 sealed xz mode
  - #70 sandwich foundation
  - #69 metric-free core, draft
  - #48 foundations record, draft

  It also has 5 open issues, including #63 "settle the exterior field domain in Primitives.lean".
- **obelisk-v3:** 7 draft PRs (#16–#22, Dec 5) and 4 open issues.
- **obelisk (v1):** issue #4 "Recover live founder statements".
- Other Obelisk repos with no open items: `obelisk-theory` (27 branches, pushed Dec 7), `Obelisk_real`, `obelisk-public`, `obelisk-research-preview` (public), `oblsk3d`.
- Full list: `gh-survey.txt`.

## 5. Session stores

- **Antigravity:** 96 conversations (+1). 9 were active after 23:00 local Dec 8. The v4-relevant new turns are the `8fc7aef0` /teamwork request above, and "lay out everything you had landed on, everything after the cut is open". The rest is v6 work (`321812c4`, `550bbebe` Letta review, `f01e80fe`) and an "everywhere again" survey request in `58ff61e6`.
- **Claude Code:** 43 Obelisk session files. None is new except this session.
- **Codex:** 220 sessions; none after Dec 5.
- **Cursor:** 4 Obelisk workspaces (v1, v3, v5, a v3 lean-review worktree); last used Dec 6. The formalgen PR #2 agent ran in the cloud.
- **Letta:** active on obelisk-v6 tonight (`metric-free-substrate` worktree, memory note `obelisk-metric-free.md`). That is the v6 lane.
- **Gemini app:** cloud only. "Non-Git Architecture Design" produced the mind-meld report; the share link is in Billy's Antigravity turn.
- **Downloads (new):** `mind_meld_architecture_report.md`, the citation audit, and pack v1.

## 6. Where forks 1 and 2 stand

| Fork | Billy's current lean | Evidence for | Evidence against or gaps |
|---|---|---|---|
| 1 Inner substrate | Bespoke Causal Transition Store over semantic slots | Byte/line diffs cannot see meaning; measured: no VCS checks domain preservation (all 3 fail the same two cases). The store is small. | Not built or measured. Pijul passed 8/8 concurrent writers and has order-independent state hashes; the report omits this. Its engineering numbers are mostly unsourced (audit). |
| 2 OS wall | Zero ambient authority from day 0 | Measured: `sandbox-exec` blocked reads of `interior/` and network. Locked rule: expressions must not read `system/`. | "Provably side-channel-free Wasm" is too strong: timing channels remain. Cost of a day-0 hard wall on iteration speed is not measured. |

Forks 3 (host language, wire format) and 4 (first slice) are still open. The report lists them as next.

## 7. What changed vs pack v1

1. v4 gained commit `b121260`: the Lean floor and full audits are now in the repo.
2. Billy's mind-meld report and Claude's citation audit are new inputs on forks 1 and 2.
3. FormalGen is downgraded to an arbitrary test project. The "arc" test plan is withdrawn.
4. An Antigravity team was asked to update `obelisk-v4/context/`. It may conflict with the triage ledger.
5. New: a full git and GitHub inventory, a list of what is not backed up, the formalgen PR #2, and v6's new commits (`9b32942`, `143934e`, `376d764`).

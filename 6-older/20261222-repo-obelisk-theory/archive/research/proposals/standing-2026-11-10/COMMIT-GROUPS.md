# The uncommitted work on `main`, sorted into groups

> **Overtaken 2026-11-11** (banner agent-written 2026-11-11 by the Claude Code session `62d1a55c` at the seal, tracker #132). This page describes the state of 2026-11-10 and is kept as written; it is no longer the current view. It was overtaken by Will's rulings W-089 to W-093 (`theory/APPROVALS.jsonl`: nothing-inside-the-cone withdrawn, a cell is a fixed place, the angle test from A out, no cylinder, a cell is one fixed spot like a pixel or voxel) and the change records TC-034 to TC-038 (`theory/changes/`), and by the Lean work since (25 modules now sit outside the build root). For where things stand now, read `records/runs/20261111-seal/HANDOFF.md`.

Agent-written by the Claude Code head session `346801cb`, 2026-11-10. Nothing here has been committed, staged differently or pushed. `main` is `5b95917`; GitHub `main` is `da48e2a`, so `5b95917` ("Fix 16 broken links in frozen experiment snapshots") is itself unpushed.

Each group can be kept, changed or dropped without touching the others, except where "needs" says so. The order is the order they would go in.

## Group A. Checker fixes (this session)

- `tools/verify_repository.py`: only the `.lake` line and its comment.

Why: without it the repository checker fails on any machine where Lean has been built. Needs nothing else.

## Group B. Records of 2026-11-10 (this session)

- `CLAUDE.md`, `AGENTS.md`, `STATUS.md`, `README.md`
- `research/operating-state.json`, `CURRENT.md`
- `research/history/decisions.jsonl`, `research/history/README.md`
- `theory/changes/TC-031-carrier-catch-up.md`, `research/proposals/carrier-catch-up-2026-11-09.md` (one dated correction note each)
- `research/proposals/standing-2026-11-10/` (the map, the connection table, this file, four reader reports)

Why: names the current lead, corrects stale and false status statements, records Will's orders. Needs nothing else. Contains one judgement that is his to reverse: the gate `semantic-compiler-contract` reset from "verified" to "open".

## Group C. The MacBook handoff bundle (this session copied it in)

- `research/handoffs/obelisk-lead-handoff-20261109/` (9 files from the bundle, checksums, provenance)

Why: the only copy on this machine of his words on the evening of 2026-11-09. Needs group D's link exemption to pass the checker, or the exemption narrowed to cover it.

## Group D. The cone-dynamics dossier (from the MacBook, staged by another agent on 2026-11-09)

- `research/handoffs/cone-dynamics-20261109/` (16 files, already staged; identical to branch `eval/cone-dynamics` and GitHub branch `research/cone-3d-dynamics-20261109`)
- `tools/verify_repository.py`: the `HANDOFF_DOSSIERS` lines
- `.github/scripts/program_scope.json`

Why the two tool edits travel with it: the dossier contains one notation (a hatted pi with a bracketed index `i←j` followed by a bracketed `s`) that the link checker reads as a broken link to a file called `s`. The exemption covers the whole `research/handoffs/` folder.

Open with him: whether the dossier stays in the repository at all.

## Group E. The cone-dynamics Lean module (another agent, 2026-11-09)

- `theory/proofs/lean/Obelisk/ConeDynamics.lean`
- `theory/proofs/lean/check/ConeDynamicsAxioms.lean` (this session added the 32 unlisted theorems)
- `theory/proofs/lean/Obelisk.lean` (one import line)
- `theory/proofs/reproduce.sh` (four lines)

Builds, with a clean axiom report on all 70 theorems. Its header cites group D's files. The import line is what puts it in the build root beside the modules of record.

Open with him: in the build root, in the repository outside the root, or out.

## Group F. The end-to-end reconciliation (another agent, 2026-11-09)

- `research/proposals/reconciliation-end-to-end-2026-11-10.md`

A read-only inventory. Stale on two points since it was written: it names the branch as `reconcile/cone-dynamics`, and it says the `segA` half-width equality is not a theorem (it now is, in group E).

## Not part of any group

- `records/runs/20261108-link-disposition-checks/viewer-dist/`: untracked build output from 2026-11-08, unrelated to the above.

## Branches

| Branch | Where it is | Note |
|---|---|---|
| `fold/cone-dynamics`, `reconcile/cone-dynamics` | both at `5b95917`, same as `main` | empty of their own work |
| `eval/cone-dynamics` | `6266cdf`, two commits not on `main` | the dossier; on GitHub as `research/cone-3d-dynamics-20261109` |
| `claude/suite-runnable-20261107` | behind `main`, nothing ahead | already contained in `main` |
| `preserve/gitlab-scaffold` | three commits not on `main`, far behind | an earlier scaffold |
| `recovery/pre-reset-worktree-20261101` | separate | named in the history ledger as a fact, no disposition |

No branch was deleted, moved or pushed.

## Added overnight, 2026-11-10

### Group G. Four new Lean modules (this session's provers), outside the build root

- `theory/proofs/lean/Obelisk/WedgeLorentz.lean`, `MoveKinds.lean`: stated on Obelisk's own points and cells; import only modules of record.
- `theory/proofs/lean/Obelisk/LevelMotionFacts.lean`: imports `ConeDynamics`, so it needs group E.
- `theory/proofs/lean/Obelisk/CandidateLawFacts.lean`: imports only Mathlib; about the candidate law as coded.
- Their four axiom reports under `theory/proofs/lean/check/`.

None is imported by `Obelisk.lean` and none is in `reproduce.sh`. Draft claim-map rows for the first two are in `DRAFT-CLAIM-MAP-ROWS.json`, outside the claim map.

### Group H. Claims-register locator repair

- `theory/CLAIMS.jsonl`: four rows, eight line numbers. Record and undo commands in `REGISTER-REPAIR.md`.

The register's pinned fingerprints were already stale from commit `b296db0`; they are not re-pinned.

### Group B grows

- `records/runs/20261110-fold-in/` (brief, results, second review, the stopped prover's unfinished file).
- `research/proposals/standing-2026-11-10/`: `FOLD-IN.md`, `TOMORROW.md`, `five-moves.svg`, `REGISTER-REPAIR.md`, `DRAFT-CLAIM-MAP-ROWS.json`, a fifth reader report.
- Further rows in `research/history/decisions.jsonl`; further lines in `STATUS.md`.

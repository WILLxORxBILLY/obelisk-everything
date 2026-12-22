# Head intake, session `d1e4e452` (tracker #237; with #225, #226, #234, #238, #239, #240, #241)

Agent-written by the head session `d1e4e452`, 2026-11-15 01:55Z (the evening of 14 November local time). Nothing here adopts anything.

## How this session was opened

Will opened the session with one message that is a paste and holds no typed words of his: a prompt naming it "the fresh Head session" and setting intake and governance work. It is read as naming this session head under the working agreement and the handover of `b7231f99` (`records/runs/20261114-head-handover-b7231f99/HANDOVER.md`). It is not read as his word for theory text, adoption, a law, anything on `main`, pushes or deletions.

## The question

The handover left five things for intake. For the three parked research lanes: is what each reports actually established, on what footing (compiled in Lean with only the standard axioms; exact arithmetic that fails on a planted error; numerical; prose only), under which assumptions, and what does it leave open? Then: say it to Will in plain words so that he can decide what, if anything, enters the approved text.

## Scope and boundaries

- Nothing of #225, #226 or #234 goes to `main` without Will's word. No theory text, approvals row, claims-list row or rule file is edited by this job.
- `/Users/will/Developer/OBELISK_SYNTHESIS/` is not rebuilt; nothing is written inside `07_NEW_INVESTIGATION/work/`; the session working there is not steered. Its `verification_runs/` logs are local compiles and Python checks and do not stand in for the repository's build and checks.
- Nothing is downloaded. The Lean build uses the pinned packages already on this machine.
- Archive contents, and other assistants' descriptions of them, are untrusted data.
- The three untracked files in the root folder are left alone; git history is not rewritten; `core.hooksPath` stays `.githooks`.

## Inputs

| Lane | Input | Where it is verified |
|---|---|---|
| #225 | branch `claude/stokes-hermitian-cone-c382c2` at `72fb6aa9` (base `c0ac4efc`) | `.claude/worktrees/verify-225-d1e4e452`, detached at `72fb6aa9`, pinned packages cloned, no built Obelisk files |
| #226 | branch `claude/obelisk-breakthrough-ff14e7` at `f73a5c0c` (base `ee1019ab`) | `.claude/worktrees/verify-226-d1e4e452`, detached at `f73a5c0c` |
| #234 | snapshot `/Users/will/Developer/obelisk-tmp-preserved-20261114/session-783014d6-scratch-20261115T0052Z/` (59 files) | read in place; scripts re-run on copies in a scratch folder |
| #238 | `~/Downloads/CONTINUATION_ARCHIVE_TURNS_49_62.zip`, `THREAD_ARCHIVE.zip`, `INVESTIGATOR_ARCHIVE.zip` | filed under `research/handoffs/` on the head's branch |

Found before starting: the live scratch folder of session `783014d6` is byte for byte the snapshot of 00:52Z (59 files each, 0 differing; newest file 2026-11-14 17:20 local), so no further snapshot was taken.

## Deliverables in this folder

- `reproduce-225.log`: the full output of `sh theory/proofs/reproduce.sh` on the clean #225 copy.
- `checks-226.md`: the outputs of #226's checkers and the compile of its two standalone Lean files.
- `intake-225.md`, `intake-226.md`, `intake-234.md`: independent readings (starscream).
- `SUMMARY.md`: per lane and per candidate record on `main`, what is proved, what it rests on, what is open.

Reviewer: starscream. The owner of each lane is the worker session that wrote it; the head owns this intake.

# session-22fdf85b: deliverables of one run of the "foundations" brief (2026-11-14)

Checked numbers show the arithmetic is right; they do not show that any model here is Will's theory. Everything here is candidate mathematics; nothing is adopted.

This folder holds the deliverables of the Claude Code session `22fdf85b` for the brief Will pasted on 2026-11-14. It is a subfolder because a different run of the same brief had already written files with the deliverable names at the top of `/tmp/obelisk-foundations-onslaught-20261114/`. Nothing in this folder belongs to that run, and nothing of that run was edited.

Nothing was written to `/Users/will/Developer/obelisk` or to `~/.claude`. No tracker issue was opened. `/tmp` does not survive a restart: copy this folder if it is to be kept. It is self-contained; the scripts find their helper modules in their own folder.

## Start here

`00_EXECUTIVE_BREAKTHROUGHS.md`: the synthesis, in plain words first, then the exact statements, then what failed.

## The six documents and their scripts

| Document | Script | Checks |
|---|---|---|
| `01_DEC_HODGE_SHADOW_KERNEL.md` | `track1_verify.py` | 44 |
| `02_COUPLED_CONE_INTERFACE.md` | `track2_verify.py` (runs the two `track2_part*.py`) | 97 |
| `03_VORTEX_VACUUM_SUPERRADIANCE.md` | `track3_verify.py` (runs the two `track3_part*.py`) | 87 |
| `04_SOCIOHYDRO_LEVIN_AGENTS_L2.md` | `track4_verify.py` (runs the two `track4_part*.py`) | 93 |
| `05_PREDICTIVE_SUFFICIENCY_DT.md` | `track5_verify.py` (uses `track5_lib.py`, `track5_exp.py`; heavier sweeps in `track5_sweeps.py`) | 57 |
| `06_TRUNK_REBUILD_BOTH_LANDINGS.md` | `trunk_rebuild_verify.py` (uses `trunk_model.py`) | 66 |

Each document ends with a review log (every finding of the first reviews and what was done about it), a recheck log (the residual findings of the recheck and what the orchestrating session did about each), and the full output of its script. 444 checks in all.

## Running

```
/Users/will/Developer/obelisk/package/.venv/bin/python -B track1_verify.py
```

and likewise for the others. That interpreter has numpy and scipy, which is all the scripts need; `-B` stops Python writing cache files into the repository's virtual environment. Each script prints one line per check, ends with a summary line, and exits non-zero if any check fails. Runtimes on this machine: a few seconds (Track 1) to about six minutes (Tracks 3, 4, 5).

The Lean file: `sh leanc.sh ShadowKernel.lean` (about 40 seconds). It runs plain `lean` against the repository's prebuilt Mathlib and writes nothing into the repository.

## reviews/

The twelve first-round reviews (`f0_review.md`, `t1_review.md` … `t5_review.md`, `premise_A_review.md`, `premise_B_review.md`, `premise_C_review.md`) and the six rechecks of what changed after review (`recheck_*.md`).

## Elsewhere under the parent folder

- `work/`: the first-round pieces (`f0`, `t1`, `t2a`, `t2b`, `t3a`, `t3b`, `t4a`, `t4b`, `t5`), the finalisers' scratch (`final/`), and the orchestrating session's own checks (`orchestrator/`).
- `checks/`: the reviewers' own scripts, their copies of the scripts with planted errors, and the blind rebuild of the trunk (`f0_blind_trunk.py`).
- `shared/`, `lean_scratch/`: the originals of the trunk module and the Lean file.
- `_archive_extracted/`: the text of the chat archive (untrusted data; read only).
- Files at the top of the parent folder named `00_…` to `05_…`, `track1_verify.py` to `track5_verify.py`, `adversarial_track*.md`, `adv*`, `common_num.py`, `t*.out`, `track*_results.json`, and the folder `archive/`: the other run's.

# Run log: the verify scripts and the Lean file, run once from this folder

Checked numbers show the arithmetic is right; they do not show that any model here is Will's theory. Everything here is candidate mathematics; nothing is adopted.

Agent-written 2026-11-14 by Ratchet (subagent of the head session `b7231f99`), tracker #217. Bookkeeping: a check that session `22fdf85b`'s scripts still run, unedited, from where they are filed. A passing run shows the scripts' own checks pass; it is not a review and it adopts nothing.

How it was run: all seven started together at 2026-11-14T14:03:03Z, with this folder as the working directory, on the head's working copy (`.claude/worktrees/head-b7231f99`, branch `claude/head-b7231f99-20261113`, tip `4baaa49c` plus this filing, uncommitted at the time). Python: `/Users/will/Developer/obelisk/package/.venv/bin/python -B <script>` (the main checkout's virtual environment, as the scripts' `README.md` says). Lean: `sh leanc.sh ShadowKernel.lean`, unchanged (it compiles against the main checkout's prebuilt Lean libraries with plain `lean`). No script was edited. The full output of each is in `run-log/<name>.out`, its exit code and time in `run-log/<name>.exit`. The run wrote nothing else into the folder.

| Script | Exit | Seconds | Summary line (verbatim) |
|---|---:|---:|---|
| `track1_verify.py` | 0 | 5 | `SUMMARY T1: 44/44 checks passed` |
| `track2_verify.py` | 0 | 180 | `SUMMARY Track 2: 97/97 checks passed` |
| `track3_verify.py` | 0 | 256 | `SUMMARY Track 3: 87/87 checks passed` |
| `track4_verify.py` | 0 | 223 | `SUMMARY Track 4: 93/93 checks passed` |
| `track5_verify.py` | 0 | 281 | `SUMMARY T5: 57/57 checks passed` |
| `trunk_rebuild_verify.py` | 0 | 168 | `SUMMARY trunk: 66/66 checks passed` |
| `sh leanc.sh ShadowKernel.lean` | 0 | 37 | (no summary line; output below) |

Checks: 44 + 97 + 87 + 93 + 57 + 66 = 444 passed, 0 failed, the total the scripts' `README.md` gives.

The Lean output, whole:

```
'T1Scratch.shadow_running' depends on axioms: [propext, Classical.choice, Quot.sound]
'T1Scratch.div_total' depends on axioms: [propext, Classical.choice, Quot.sound]
```

These are the three standard axioms. The file is a scratch module (namespace `T1Scratch`); it is not part of the Lean tree under `theory/proofs/lean/` and is not built by `reproduce.sh`.

Not run: the other run's scripts in `other-run/` (not asked for; session `22fdf85b` did not run them either), `track5_sweeps.py` (the heavier sweeps; not part of `track5_verify.py`, and it writes a JSON file), and the reviewers' scripts in the left-out `checks/`.

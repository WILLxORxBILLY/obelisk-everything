# Checks on tracker #226's branch at `f73a5c0c` (intake under tracker #237)

Agent-written by the head session `d1e4e452`, 2026-11-15 (UTC). Adopts nothing. Run on the clean copy `.claude/worktrees/verify-226-d1e4e452` (detached at `f73a5c0c`); nothing was written into it and nothing was downloaded.

## The two standalone Lean files (run by the head)

Compiled with plain `lean` (toolchain `leanprover/lean4:v4.34.0`, no `lake`), against the prebuilt pinned packages cloned into `.claude/worktrees/verify-225-d1e4e452/theory/proofs/lean/.lake/packages`. Both files import Mathlib only, so no Obelisk module is involved.

| File | exit | theorems or lemmas in source | `#print axioms` lines | axiom reports printed | errors | warnings | `sorry`/`admit`/`native_decide` in source | axioms named |
|---|---|---|---|---|---|---|---|---|
| `records/runs/20261114-surface-state/VERIFICATION/SurfaceStateLemmas.lean` | 0 | 8 | 8 | 8 | 0 | 0 | 0 | `propext`, `Classical.choice`, `Quot.sound` (all 8) |
| `records/runs/20261114-interface-closure/VERIFICATION/InterfaceClosureLemmas.lean` | 0 | 10 | 10 | 10 | 0 | 0 | 0 | `propext`, `Classical.choice`, `Quot.sound` (6); `propext`, `Quot.sound` (4) |

These two files are not in the repository's Lean tree (`theory/proofs/lean/`), are not built by `theory/proofs/reproduce.sh`, and are not built by GitHub. A compile here shows they check on this machine with the standard axioms; it is not the repository's build.

## The exact checkers (run by the independent reviewer, starscream, from copies; its report is `intake-226.md`)

| Part | Suite | Result as the reviewer reports it |
|---|---|---|
| 1, `20261114-surface-state` | `VERIFICATION/run_all.py` | 385 checks pass, 27 planted errors caught, 29 s; at n = 9, beyond the suite's 8, 207 of 207 |
| 2, `20261114-interface-closure` | `VERIFICATION/run_all.py` | 212 checks pass, 17 planted errors caught, 10 s |
| 3, `20261114-finite-accuracy` | `VERIFICATION/run_all.py` | 42 checks pass, 10 planted errors caught, the audit passes, 19 s; `compare_states.py` reproduces `tables.txt` identically |

The reviewer's own planted errors: caught in parts 1 and 3; in part 2 a lower bound one larger than the proved one passed both bound checks it tried (its finding M6: the checker does not test that the bound is the proved one). Parts 1 and 2 use exact fractions; part 3 is mostly floating point and says so.

## Not run

- The repository's own checks (`make check`, `check_all.py`) on this branch as it stands: the branch predates the baseline layout on `main`; they are run on the trial merge instead (`records/runs/20261114-head-intake-integration/RESULTS.md` on the branch `claude/integ-225-d1e4e452`, when written).
- No full `reproduce.sh` on this branch: it changes no file under `theory/proofs/`.

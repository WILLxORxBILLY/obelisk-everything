# Did any recorded run use the stale copy of the package? (tracker #104, step 0, deliverable 1)

Owner: ratchet. Date: 2026-10-29. Read-only: nothing was re-pointed, uninstalled or installed. Evidence: `ratchet-import-check/` in this folder.

**Verdict: no recorded result depended on the stale copy.** One recorded test count did: the package-test line in `20261028-second-reader-run/RESULTS.md` (tracker #95/#96), "22 failed, 166 passed, 2 skipped, 1 error". That count describes the old copy in `loving-vaughan-7a9d78`, not that run's own code. With the run's own code, the same tests give 7 failed. The run did not touch `package/`, and its conclusion ("No file under `package/` was touched") does not rest on the count. Six small scripts would also load the old copy if run plainly. I re-ran all six both ways and the outputs are identical, byte for byte, to each other and to the committed files.

## The question in plain words

The shared Python environment `~/.venvs/obelisk` has the package installed "editable" from an old worktree, `loving-vaughan-7a9d78` (branch `claude/flow-tent-default-4ec11e` at `51d6d91`, working tree clean apart from a `__pycache__`). Any program that imports `obelisk` through that environment without first pointing the import path at its own copy gets the old code. So the question was whether any recorded run since 24 October did that.

Measured today: `~/.venvs/obelisk/bin/python -c "import obelisk"` resolves to `.claude/worktrees/loving-vaughan-7a9d78/package/src/obelisk/__init__.py`, through the one line in `site-packages/_editable_impl_obelisk.pth`.

## Method

1. **Every script, run up to its first package import.** All 291 Python files in `records/runs/2026102[4-9]-*` (outside `out/` folders) were run by `probe.py` in a scratch copy of the repository at `1d2af3d` (made with `git archive`). Each ran under `~/.venvs/obelisk/bin/python -B` with `PYTHONPATH` unset, the run folder as the first argument, stdin closed, a 20-second limit, the network blocked, and every child process blocked except read-only `git` queries. A hook on the import system stopped each script at its first `obelisk` import and wrote down which file that import would load. Anything a script wrote went into the scratch copy. Results: `ratchet-import-check/probe-results.tsv`.
   - A first pass without the network and child-process guards stopped after 156 files, because one script read the rest of the file list from stdin. I re-ran every file with the guards. None of the 156 scripts in that first pass can reach the network: the two that mention `urllib` only quote it in text. A check by modification time found no file changed in any other worktree. The head's own edits are the only changes in this one.
2. **Scripts the probe could not take that far.** Some scripts need arguments, for example the main drivers `run_protocol.py`, `run_ident.py` and `rule_floor.py`. I read these by hand. Every one registers `package/src` of its own checkout as the `obelisk` package before importing, by its own code or through `20261023-flow-tent-default/_load.py`. Each also logs or asserts "obelisk.flow resolves to ...".
3. **Recorded commands.** I searched every file in those folders for `venvs/obelisk`, `PYTHONPATH`, `sys.path`, `import obelisk`, `from obelisk` and `pytest ... package/tests`. I also searched every recorded output for `loving-vaughan` and for "resolves to".
4. **For each script at risk**, I compared `package/src/obelisk` at `51d6d91` with the run's commit, and re-ran the script both ways.

## What the 291 scripts do with no PYTHONPATH

| Class | Count | What it means |
|---|---|---|
| Safe: loads its own checkout | 51 | Builds `obelisk` from its own `package/src` (a stub module, or `sys.path.insert(0, SRC)`) before the first import |
| Safe: explicit path | 74 | The path is set by an argument, or written as an absolute path to the worktree the run used (`obelisk-head-handover-a8d468`, `obelisk-head-2-a53011`, `flow-test-run-f86d00`, `blissful-wing-0015ba`) |
| Not a package run | 160 | Imports no `obelisk` at all, directly or through a local module (checkers, readers, request gates, test runners for the direction check) |
| **At risk: would load the old copy** | **6** | No path setting of its own; the import falls through to the editable install |

The 125 safe scripts include every driver behind a result of record: the flow tests (v3, v4 rerun, v5), the identifiability tests (v3, v4, v5), the cache builder, and the scripts behind the pilots: rule-floor, settler, six-looks, uneven-spacing, counted calendars, rate, mixed populations, shared bias, squeeze, neighbour map, own-target, real-motion scope and blur bias. The same goes for the rival-dynamics loop and the predictions check. No recorded output anywhere in these folders shows the package resolving to `loving-vaughan`. Every "obelisk.flow resolves to" line in the outputs (51 of them) names `obelisk-head-handover-a8d468` or `obelisk-head-2-a53011`.

## The scripts and commands at risk, one by one

| Run (tracker) | What ran without an override | Modules it imports | `git diff 51d6d91 <run commit> -- package/src/obelisk/<module>.py` | Re-run both ways | Result affected? |
|---|---|---|---|---|---|
| `20261028-second-reader-run` (#95, #96): `package-tests-output.txt` and `package-tests-output-96.txt` | `~/.venvs/obelisk/bin/python -m pytest package/tests` with no `PYTHONPATH`, recorded as such in the first line of each file | the whole package | at `863d9cd` (and `1474d03`): `flow.py` +/-107 lines, `polar.py` 81, `regions.py` 173, `worlds/flow_world.py` 6; `geometry.py`, `cells.py`, `window.py` identical | At `863d9cd` (git-archive copy): no override gives **22 failed, 165 passed, 3 skipped, 1 error** (recorded: 22 failed, 166 passed, 2 skipped, 1 error); with `PYTHONPATH=package/src` it gives **7 failed, 180 passed, 3 skipped, 1 error**. The extra 15 failures are the old copy: label, step-reach and near-surface tests of `flow`, `polar` and `regions`. Logs: `ratchet-import-check/pytest863-*.txt` | **The recorded count is wrong for its checkout. No result rests on it.** RESULTS.md line 188 reads it as "as before this change"; the run changed no package file. The one-skip difference from the record was not chased. |
| `20261029-real-text-close` (#97, #9): `pictures/draw_q0.py`, `draw_q1.py`, `raster_q0.py`, `raster_q1.py`, `raster_q2.py` | Each file's docstring gives `PYTHONPATH=package/src python draw_q0.py ...`. A relative `PYTHONPATH` works only from the repository root, while the command names the file as if run from `pictures/`. The command actually run is not recorded. | `flow` (`FlowCell`, `FlowSetting`, `run`); `geometry.Place`; `regions.member` | at `810645e` and `d9c28de`: `flow.py`, `polar.py`, `regions.py` differ as above; `geometry.py` identical; the text of `member` is the same | All five outputs are byte-identical: own copy, old copy and committed file have the same md5 (`ratchet-import-check/stale-scripts-rerun.txt`). The motion end points printed to stderr differ in the 12th decimal place, which is below the drawing's resolution. | No |
| `20261027-drawings-in-play` (#80): `review-probe-probe_package_reach_in_sweep.py` (starscream's probe) | Command not recorded; the script sets no path | `geometry.Place`, `regions.in_sweep_of` | at `7bd9dfc` (the reviewed commit): `regions.py` differs; the text of `in_sweep_of` is the same; `geometry.py` identical | Identical output both ways: "reach points 619, reach-not-in-sweep 0; sweep points 2460, sweep-not-in-reach-or-cone 677", the numbers `review.md` line 59 reports | No |

Other recorded uses of the environment, and why they are safe:
- `20261027-contract-refresh-2` (#61) ran pytest plainly first, saw 16 failures against the old copy, said so in RESULTS.md ("The first run tested the wrong checkout"), and recorded the rerun with `PYTHONPATH`. That is handled and recorded.
- `20261027-register-check` (#57) borrowed another environment, `status-check-406531/.venv`, with `PYTHONPATH=package/src`. Its output records that `obelisk` resolved to the run's own checkout.
- Every other `package/tests` count in these folders was recorded with `PYTHONPATH=package/src` or `PYTHONPATH=<worktree>/package/src`: #24/#26 fix, #34, #37, #41, #62, #68, #83, #99, #103, merge 2 and the handovers. Run-folder test suites (#88, #92, #95, #99) either import no `obelisk` or set the path themselves.
- `check_all.py`'s `core-python` and `worlds` lanes never test the old copy. They compare it with the checkout and report UNAVAILABLE ("Installed source differs from checkout: polar.py", measured again today).
- The `obelisk` console command in `~/.venvs/obelisk/bin/` runs the old copy. No run record calls it; only `test_installed.py` does, which is the known failure.

## What this check did not cover

- Commands typed by hand and never written down. The check covers the scripts and the commands written into the records. If a session ran a plain `python -c "import obelisk ..."` and copied a number into a record without its command, this check cannot see it.
- Runs before 24 October, and runs in other worktrees that never reached a record.
- Scripts were probed at `1d2af3d`, not each at its own commit. Run-folder scripts are written once, but a script edited after its run would show its later import code.
- The 15 failures above are named from their test names and the module diff, and were not traced line by line.

## For the head

Re-pointing the environment, by removing the editable install and setting each run's import path, changes no recorded result. One record could get a status note: the package-test count in `20261028-second-reader-run/RESULTS.md` lines 93 and 188, which describes the old copy. Deciding on that note is the head's call. I did not edit the record.

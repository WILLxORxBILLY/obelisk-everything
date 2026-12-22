# A separate kernel replay for the Obelisk core

The [scope and current result](snapshot/status.json) describe a checkpoint. Use the `complete` flag to distinguish a completed run from a prefix. The [per-object table](snapshot/objects.tsv) lists every source and compiled object, with hashes recorded when the snapshot was taken. An object's `pass` line is the unit of credit. An object merely started, and all later objects, receive no credit.

The supplemental process was deliberately stopped at 19:48:59 Chicago time on December 12, 2026, after about five minutes of execution. At the cutoff, **189 of 463 objects had passed**. These include all 143 `Obelisk.*` modules and 46 of the 319 core `ObeliskV6.*` modules. The completed objects contain 19,143 constant records, including 15,157 theorem records. Removing 164 unsafe or partial records and four prior names yields 18,975 fresh eligible names. The in-progress `ObeliskV6.Bridges.FormBoundary` and the remaining 273 objects are outside this result. The five slowest completed objects consumed 171.544 of 299.284 seconds of measured object time.

## Scope and trust

The root `core/Obelisk.lean` imports 143 `Obelisk` submodules and 319 `ObeliskV6` core modules. With the root this gives **463 objects**. The imported objects expose 37,292 constant records, including 29,234 theorem records. These counts include generated entries and repeat occurrences. The selection excludes `ObeliskV6.Analysis`.

[ReplayCore.lean](ReplayCore.lean) obtains the compiled closure of `Obelisk` and builds a second kernel environment from its external imports only. It rejects a base that already contains a project module. It then verifies that every local import has already passed before submitting the next object to Lean's standard `Kernel.Environment.replay`. It checks for duplicate keys within an object and verifies that every eligible declaration is present after replay. The [transcript](snapshot/replay.tsv) records exceptions by name.

- `skipped` marks an unsafe or partial entry, excluded by Lean's replay implementation. A theorem in this category would abort this driver.
- `prior` marks a name already present in the cumulative environment. Lean may accept a duplicate theorem with the same name, type, level parameters and declaration group without checking its second proof body. The number of fresh eligible names excludes every prior name.
- `pass` gives the module, constant records, theorem records, skips, prior names, milliseconds for this object and cumulative milliseconds. `complete` requires a processed root. [snapshot.py](snapshot.py) checks the transcript against the root's direct local import list before generating the report.

This is an import-relative kernel check of already compiled files. The base trusts the Lean, Init and Std imports. The digest table documents the files observed here. It does not establish that rebuilding the source files independently would produce identical binaries. Any source replay, axiom audit and empty-kernel replay have distinct scopes.

## Why the broader runs are difficult to time

The installed Lean 4.36 source in `src/lean/LeanChecker.lean`, lines 41–43, runs `--fresh` against the entire imported map from an empty kernel. The edition's `ReplayLocal.lean` instead sends one combined project map above its dependency base. Neither command reports the last completed declaration. The standard implementation at `src/lean/Lean/Replay.lean`, lines 76–103 and 176–190, recursively follows dependencies and skips unsafe or partial constants. CPU time alone cannot determine the fraction completed.

At the pinned checkout, `AGENTS.md` line 113 describes a CI kernel run exceeding one hour. The CI definition, `.github/workflows/ci.yml` lines 102–135, uses `lake check` with a different scope that includes guard files. A more specific cost example appears in `OPEN.md`, lines 2029–2032. It reports roughly 2, 4 and 5.5 minutes for three swap-partition computations, with a peak of 2.7 GB. They fall within this core selection. These are historical cost indicators. They cannot be used as a clock for another machine or command.

This run also illustrates the timing variation directly. The kernel processed 1,351 records in `Obelisk.Readings.RingChains` in 4.187 seconds. The 596 records in `Obelisk.Readings.Pairing.Chain` took 29.297 seconds. [PairingSpectator](snapshot/slowest.tsv) needed 45.532 seconds for just 71 records. Counting records or bytes would obscure these differences. The source imports of the three expensive swap-partition modules occur at lines 422–424 of `core/Obelisk.lean`.

## Reproduce

Use an existing build at commit `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8` with Lean 4.36. Set `V6` if the checkout is elsewhere than `~/Developer/obelisk-v6`. From this directory, create a fresh run and a new output directory.

```sh
bash run.sh > local-replay.log 2> local-replay.stderr
python3 snapshot.py --log local-replay.log --output local-snapshot
```

The driver uses one Lean worker and flushes each record. The second command can also run while the first is active. It freezes only complete lines and leaves the live transcript unchanged.

## A complete subset

The [coverage table](snapshot/coverage.tsv) separates the two module prefixes from the umbrella root. **All 143 modules under `Obelisk.*` passed** by 146.436 seconds of the supplemental run. Their 16,682 records include 13,409 theorem records. There were 145 ineligible records and four prior-name occurrences, leaving 16,533 fresh eligible names. The transcript identifies those prior occurrences as `Obelisk.InInterior.eq_1` once and `Lean.Grind.OrderedRing.congr_simp` three times. The umbrella `Obelisk` module also imports the 319 core modules under `ObeliskV6.*`. Its checkpoint status depends on that larger selection.

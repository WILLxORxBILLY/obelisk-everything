# Build receipt

Original explanatory prose in this file is licensed under [CC BY 4.0](../../LICENSES/CC-BY-4.0.txt).

## Local run, 2026-11-14, second: the four roots after review-222 (succeeded; tracker #222)

Order: tracker #222, the head's decisions on review-222. The run checks the revised `reproduce.sh`, which is generated from `lean/ROOTS.json`. It checks the nine pinned packages first, sends every report through `report`, and ends with the axiom gate. The groups are core 10, instrument 9, candidate 54 and history 34. Record: `records/runs/20261114-lean-roots/`.

- Host and toolchain as in the run below (Lean 4.34.0, commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`; Lake 5.0.0-src+293d5d0). Nothing installed or downloaded.
- Command: `cd theory/proofs && sh reproduce.sh > records/runs/20261114-lean-roots/reproduce-222-b.log 2>&1`. **The log is of commit `c006382edcd492a66c432256e599335f4422f682`**, which the log names itself (`commit:` line). Its `git status --porcelain` lists only the log and the times file of this run as untracked. The package guard found all nine packages of `lake-manifest.json` present at their pinned revisions (Mathlib `5ed2965256430c3649e86755f9576b54eca72435`). `lake exe cache get` was not run; this is not a cold compile of Mathlib.
- Builds: `lake build`: `Build completed successfully (9001 jobs)`. Then the three other groups: 8968, 9013 and 8964 jobs, each completed successfully. The three `lake env lean <root>` checks printed nothing.
- Warnings: 228 `warning:` lines, replayed from unchanged sources, the same as the run below. No error lines.
- Axiom reports: 103 run (core 6, instrument 9, candidate 54, history 34), 10,365 results: 8,003 on `propext`, `Classical.choice` and `Quot.sound`; 1,355 on `propext`; 691 on `propext`, `Quot.sound`; 11 on `Quot.sound`; 1 on `Classical.choice`; 304 on none. No other axiom and no `sorryAx`. The script's own gate printed "axiom-gate: 10365 results (10061 with axioms, 304 with none); other axioms: none" and passed. `check/RuledOutBasesAudit.lean` passed.
- Wall time: 20:41:44Z to 20:52:20Z (10 min 36 s, on the oleans of the run below); exit 0. Log SHA-256: `21dfb8b3be37a711f9f293fdac8faec55c5f04a159fb08750c5721fb592048ce`.

A passing build shows that the stated Lean theorems follow from their encoded assumptions. Being listed in a root adopts nothing.

## Local run, 2026-11-14: the four roots (succeeded; tracker #222)

*Note (review-222 note 7):* this log (`reproduce-222.log`) does not name its commit; it is of the tree of `4743bf6a`, as this receipt states. `git diff 4743bf6a 90ca4b61` touches nothing under `theory/proofs/lean` or `reproduce.sh`, as the reviewer confirmed. The group the run calls "approved-text" is "core" since review-222.

Order: tracker #222 (the head session `b7231f99`, on Will's typed direction of 2026-11-14). The run checks the layout of four roots (`lean/ROOTS.json`): `Obelisk.lean` (approved-text, 10 modules, the default target), `ObeliskInstrument.lean` (9), `ObeliskCandidates.lean` (54) and `ObeliskHistory.lean` (34), 107 modules in all. Record: `records/runs/20261114-lean-roots/`.

- Host: macOS arm64. Toolchain: the elan install under `~/.elan` with `leanprover/lean4:v4.34.0` (Lean 4.34.0, arm64-apple-darwin24.6.0, commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`; Lake 5.0.0-src+293d5d0). Nothing new was installed and nothing was downloaded.
- Command: `cd theory/proofs && sh reproduce.sh > records/runs/20261114-lean-roots/reproduce-222.log 2>&1` at commit `4743bf6a` (branch `worktree-agent-a34fa0e84fc2fe7d1`, based on `main` `5b0c7141`). The package tree and the compiled oleans were an APFS clone (`cp -cR`) of the main checkout's `.lake`, at the manifest revision (Mathlib `5ed2965256430c3649e86755f9576b54eca72435`); a warm-up `lake build` of every module ran first in the same worktree. `lake exe cache get` was not run; this is not a cold compile of Mathlib.
- Builds: `lake build` (the default root): `Build completed successfully (9001 jobs)`. The other three groups' modules, each with one `lake build Obelisk.<M> ...`: 8968 jobs (instrument), 9013 (candidate), 8964 (history), each completed successfully; `lake env lean` of `ObeliskInstrument.lean`, `ObeliskCandidates.lean` and `ObeliskHistory.lean` printed nothing.
- Warnings: 228 `warning:` lines, all replayed from earlier compiles of unchanged sources (`Interior` 116, `Cells` 36, `BalancedOrDriven` 33, `CheckRoundTrip` 21, `CircleSegment` 20, `CheckWavesInsideCone` 2); none in the root files. No error lines.
- Axiom reports: 103 reports run (approved-text 6, instrument 9, candidate 54, history 34; `check/CellEraUpdateAxioms.lean` and `check/Axioms.lean` serve the six original modules without reports of their own, `check/InteriorAxioms.lean` is Interior's), 10,365 printed results: 8,003 on `propext`, `Classical.choice` and `Quot.sound`; the rest on a subset of these (1,355 `propext`; 691 `propext`, `Quot.sound`; 11 `Quot.sound`; 1 `Classical.choice`) or on none (304). No other axiom and no `sorryAx` appears; no line names `sorry`. Counted by `records/runs/20261114-lean-roots/audit/axiom_summary.py`. The dependency audit `check/RuledOutBasesAudit.lean` passed.
- Wall time: 19:33:43Z to 19:57:09Z (23 min 26 s); exit 0. Log SHA-256: `bf9ad7ad9d008adfba5d28525390fc73a8c2ac7ca3abf4b8e48fa1d1ad39c449` (`records/runs/20261114-lean-roots/reproduce-222.log`).

A passing build shows that the stated Lean theorems follow from their encoded assumptions. Being listed in a root adopts nothing. It does not show that an empirical application meets those assumptions, and it does not ratify the theory.

## Local run, 2026-10-15: consequences file (succeeded)

Order: Will's ruling W-012 on C-008 (Hermes desktop session `20261015_033247_ed4ec5`, message 95). The run checks the added file `lean/Obelisk/Consequences.lean` (E7a, E7c, E7d) with the rest of the project.

- Host: macOS arm64. Shell: Hermes terminal. Toolchain: the same elan install with `leanprover/lean4:v4.34.0` (Lean 4.34.0, commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`; Lake 5.0.0-src+293d5d0). Nothing new was installed.
- Command: `sh proofs/reproduce.sh` at commit `b86c3dfd`. The package tree was present from an earlier run of the same command in this worktree, at the manifest revision. `lake exe cache get` reused the Mathlib olean cache; this is not a cold compile of Mathlib.
- `lake build`: `Build completed successfully (8932 jobs)`. `lake build Obelisk.Consequences`: `Build completed successfully (8928 jobs)`.
- Warnings: none in `Obelisk/Consequences.lean`. The other warnings are the known ones in `Obelisk/Interior.lean`.
- Axiom reports (`check/Axioms.lean`, `check/InteriorAxioms.lean`, `check/ConsequencesAxioms.lean`): 106 lines. 104 depend only on `propext`, `Classical.choice` and `Quot.sound`. 2 depend on no axioms. No report names `sorryAx`.
- Wall time: 09:16:49Z to 09:17:45Z. Full log SHA-256: `c63cb70caf27ca9422df94ed74ff0d0bd682b5758fecfe15d8eec8eb7eb0da21` (kept beside the order receipts on the host).

A passing build shows that the stated Lean theorems follow from their encoded assumptions. It does not show that an empirical application meets those assumptions, and it does not ratify the theory.

## Local run, 2026-10-14 (succeeded)

Will gave the dependency permission that blocked the 2026-10-13 attempt: the Lean build may run outside the Cursor sandbox on this host, with network access to fetch the pinned Lean dependencies and permission to create their git metadata ([Discord message 1559934205474115635](https://discord.com/channels/1544765860248555600/1544765940355567696/1559934205474115635)). No other sandbox was relaxed.

- Host: macOS arm64. Shell: Hermes terminal, not a Cursor reader.
- Toolchain: elan 4.2.4, already installed in the user's home with `leanprover/lean4:v4.34.0`. Nothing new was installed. `lean --version`: Lean 4.34.0, arm64-apple-darwin24.6.0, commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`. `lake --version`: Lake 5.0.0-src+293d5d0.
- Command: `sh proofs/reproduce.sh` from the repository root at `e9c35e85cb5f7fa54eac09b1500841cb8d1ad8fb`, in a fresh worktree with no `.lake` directory.
- Package tree: absent before the run. Lake cloned the revisions in `lake-manifest.json` (Mathlib `5ed2965256430c3649e86755f9576b54eca72435`).
- `lake exe cache get`: decompressed 8,716 cached Mathlib files. This is cache use, not a cold compile of Mathlib.
- `lake build`: `Build completed successfully (8932 jobs)`. 33 warnings, all in `Obelisk/Interior.lean`: deprecated Mathlib names (`push_neg`, `Set.diff_*`, `Set.mem_diff`), unused variable names, and one no-op `change`. None is an error. The sources were not changed.
- Axiom reports (`check/Axioms.lean`, `check/InteriorAxioms.lean`): 95 declarations. 93 depend only on `propext`, `Classical.choice` and `Quot.sound`. 2 depend on no axioms. No report names `sorryAx`. The log contains no `sorry`.
- Wall time: 14:33:21Z to 14:38:23Z. Full log SHA-256: `6ef143b9bb1a92c4797072d71e57de69484e3bb46334a8172f9de7bf21e2f35e` (kept beside the order receipts on the host).

A passing build shows that the stated Lean theorems follow from their encoded assumptions. It does not show that an empirical application meets those assumptions, and it does not ratify the theory.

## Attempt, 2026-10-13 (did not finish)

This is the local reproduction attempt on 2026-10-13. It did not finish. No success is claimed.

## Toolchain seen

`lean --version` reported Lean 4.34.0, arm64-apple-darwin, commit 293d5d0c0c3f3dded4688b3ccd6a33939ac5102b. `lake --version` reported Lake 5.0.0-src+293d5d0. That matches `proofs/lean/lean-toolchain`.

## Command

From `proofs/lean`, with elan on `PATH`:

```sh
lake build
```

## Result

Lake deleted the prepared Mathlib tree and tried to clone `https://github.com/leanprover-community/mathlib4`. Git stopped before any dependency compile:

```text
info: mathlib: URL has changed; deleting '/Users/founder/Developer/obelisk-proof-integration/proofs/lean/.lake/packages/mathlib' and cloning again
info: mathlib: cloning https://github.com/leanprover-community/mathlib4
info: stderr:
Cloning into '/Users/founder/Developer/obelisk-proof-integration/proofs/lean/.lake/packages/mathlib'...
/Users/founder/Developer/obelisk-proof-integration/proofs/lean/.lake/packages/mathlib/.git: Operation not permitted
error: external command 'git' exited with code 1
```

A clone into `/tmp` failed one step later:

```text
error: could not write config file /private/tmp/obelisk-proof-lake/packages/mathlib/.git/config: Operation not permitted
fatal: could not set 'core.repositoryformatversion' to '0'
```

The sandbox permits the repository's own `.git` and blocks creating another git config. A request to run the build outside the sandbox was rejected. No olean cache was used, and Mathlib was not compiled. There is no warning list because the build did not reach Lean.

## What this does not reuse

The historical incremental build recorded in `proofs/upstream/STATUS.md` is not this run. The package trees already on disk at revision `5ed2965256430c3649e86755f9576b54eca72435` were not accepted by Lake without a git remote it could write.

## Whitespace on preserved receipts

`git diff --cached --check` reports a blank line at end of file for `proofs/upstream/ONTOLOGY.md`, `RULES.md`, and `SIGNATURE.md`. Those bytes match the staged manifest. They were not rewritten.

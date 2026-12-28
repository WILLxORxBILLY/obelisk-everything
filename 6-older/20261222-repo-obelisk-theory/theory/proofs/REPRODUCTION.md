# Reproduction

Original explanatory prose in this file is licensed under [CC BY 4.0](../../LICENSES/CC-BY-4.0.txt).

## Command

From the monorepo root, with `lake` and `lean` on `PATH`:

```sh
cd oversight/obelisk
sh theory/proofs/reproduce.sh
```

The script reads `proofs/lean/lean-toolchain`. The required compiler is `leanprover/lean4:v4.34.0`. Install that toolchain with elan. Do not add Lean to the Python package or to application runtime dependencies.

The structural check does not compile Lean (run from `oversight/obelisk`):

```sh
python3 .github/scripts/check_proofs.py
```

## What the script does (since 2026-11-14, tracker #222)

From this repository's root: `PATH="$HOME/.elan/bin:$PATH" sh theory/proofs/reproduce.sh`. The script is generated from `lean/ROOTS.json` by `.github/scripts/lean_roots.py`; `check_proofs.py` regenerates it and fails if it differs by one byte, so an edit by hand, an `exit 0`, a `|| true` or a build inside `if false` fails the check.

1. It prints the toolchain, the commit (`git rev-parse HEAD`) and `git status --porcelain`, so a log names the tree it is of.
2. Downloads: it runs no download command. It never runs `lake exe cache get` (which downloads prebuilt Mathlib oleans and is not a cold compile of Mathlib) or `lake update`, and `OBELISK_FETCH_CACHE` is ignored. Before any build it checks that every package pinned in `lake-manifest.json` is present under `.lake/packages` and, where git metadata exists, checked out at the pinned revision, and stops with a plain message otherwise. It cannot otherwise constrain what Lake does.
3. It builds the four roots, one per group of `lean/ROOTS.json`: `lake build` (the default target, `Obelisk.lean`, core, 10 modules listed); then, for `ObeliskInstrument.lean` (instrument, 9), `ObeliskCandidates.lean` (candidate, 54) and `ObeliskHistory.lean` (history, 34), one `lake build Obelisk.<M> ...` of the group's modules followed by `lake env lean <root>`. The preserved, hash-pinned `lakefile.toml` is unchanged and declares only the library `Obelisk`, so those three roots are not Lake targets. Every module under `lean/Obelisk/` is listed in exactly one root, so the four builds compile all 107. What each root means is in [README.md](README.md#the-four-roots-tracker-222-2026-11-14); listing adopts nothing.
4. It runs every module's axiom report, grouped and labelled by group (`axiom-report [group] Module: check/...`): `check/<M>Axioms.lean` for each module, and for Core, StateLaw, Geometry, Residual, Model and Coverage, which have no report of their own, `check/CellEraUpdateAxioms.lean` and the preserved `check/Axioms.lean`. The preserved `check/InteriorAxioms.lean` imports `Obelisk` and needs `Interior` in the default build's import closure, which `check_proofs.py` checks. 103 axiom reports in all. A report that fails to run stops the script.
5. It runs `check/RuledOutBasesAudit.lean`, the dependency audit of tracker #144.
6. Last, the axiom gate: it reads every report's output and fails if any result names an axiom other than `propext`, `Classical.choice` and `Quot.sound`, or names `sorryAx`, or if there are no results. Before 2026-11-14 the script did not fail on a non-standard axiom; only a reading of the log afterwards could catch one.

## What the script did before 2026-11-14 (history)

1. If `proofs/lean/.lake/packages` is absent, Lake fetches the git revisions in `lake-manifest.json`. That fetch is a cold download of the pinned sources.
2. If that directory is already present, the script reports the Mathlib revision when git metadata is available. Reusing a tree already at the manifest revision is package-cache reuse, not a new clone.
3. `lake exe cache get` reuses Mathlib's prebuilt oleans for revision `5ed2965256430c3649e86755f9576b54eca72435`. This is not a cold compile of Mathlib. *Note, 2026-11-11 (agent-written, tracker #132):* `lake exe cache get` downloads, so the script runs it only when `OBELISK_FETCH_CACHE=1` is set; by default it skips it and `lake build` uses the oleans already in `.lake`.
4. `lake build` compiles the Obelisk library from `proofs/lean`.
5. `lake env lean check/Axioms.lean` and `lake env lean check/InteriorAxioms.lean` print the kernel axioms of the named declarations.
6. `lake build Obelisk.Consequences` compiles the consequences file (E7a, E7c, E7d; Will's ruling W-012). The preserved `Obelisk.lean` does not import it, so the default `lake build` does not reach it. `lake env lean check/ConsequencesAxioms.lean` then prints its kernel axioms.
*TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed. `Placement` no longer has the `ray`/`on_ray` fields (results that need fixed height take `OlderEncodingFixedRay` as an explicit hypothesis), and `Agents` now encodes W-054 (an agent moves cells toward a target; the `cluster` field is gone). See `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`; this line is left as written until the carrier refresh.*

7. `lake build Obelisk.CircleSegment` compiles the added single-expression formula.
   `lake env lean check/CircleSegmentAxioms.lean` imports it and prints the axioms
   of the segment-area, cone-volume, carved-region and final formula declarations.
   Neither added module changes the preserved `Obelisk.lean` root import.
8. *Added 2026-11-11 (agent-written, tracker #132):* for each of the 25 modules kept outside the build root (`OUT_OF_ROOT_MODULES` in `.github/scripts/check_proofs.py`), `lake build Obelisk.<M>` compiles it and `lake env lean check/<M>Axioms.lean` prints the kernel axioms of its declarations. The root `lake build` does not reach them.

A cold dependency rebuild is `lake build` without `lake exe cache get`, after the pinned sources are present. The verification command does not do that. It would compile Mathlib and its dependencies from source.

## CI

[obelisk-proofs.yml](https://github.com/canonicledaddy/canonicle/blob/main/.github/workflows/obelisk-proofs.yml) runs the structural check, installs elan, and runs `sh theory/proofs/reproduce.sh` on Ubuntu. The elan installer is taken from the elan repository's master branch. The compiler version still comes from `lean-toolchain`. GitHub's package and olean downloads are cache use of the same pins, not a cold compile of Mathlib.

## Recorded local run

*2026-11-14 (tracker #222):* the four-root layout ran end to end on 2026-11-14, exit 0, 103 axiom reports with only the standard axioms; see the first entry of [BUILD-RECEIPT.md](BUILD-RECEIPT.md). The rest of this paragraph is the record of October.

[BUILD-RECEIPT.md](BUILD-RECEIPT.md) records both local runs. On 2026-10-14 the command above succeeded on macOS arm64 from a fresh worktree: Lake fetched the pinned packages, reused the Mathlib olean cache, built 8,932 jobs, and printed the axiom reports. No declaration uses `sorry`. The 2026-10-13 attempt exited 1 because the sandbox refused to create a dependency git config; it did not compile the project.

## Limits

A successful build checks the Lean statements under classical logic and the assumptions carried as structure fields. It does not validate measurements, choose a drawing rule, assert H1, or ratify the whole theory. Warnings from the interior module are part of the build log for the run that produced them. The historical log in [LEAN.md](upstream/LEAN.md) is not a substitute for that run.

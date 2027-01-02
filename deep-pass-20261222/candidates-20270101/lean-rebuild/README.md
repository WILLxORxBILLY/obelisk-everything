# Build check: three Lean files from paper-03 (fermionic multi-entropy)

Agent-written, 2027-01-02 (UTC).

## What was built

Three Lean files from the paper package
`4-outside-problems/20261222-repo-obelisk-research-20261220/local-paper-packages-2026-12-19/paper-03-fermionic-multi-entropy`
at commit `d92abba426b55635cc47e15e88d22c280556e9bf`:

| File | SHA-256 (matches the package's `SHA256SUMS`) |
|---|---|
| `lean/GeneralBounds.lean` | `8270a62336d73fb15d1cc7d2630ccb0e9cd85f706bd0d14cab1e2f4a493cb3d4` |
| `lean/MinOneReduction.lean` | `715f2f8b851fb27c73ab0748998ad7d37cbee056d9606f9bdcf9af2ad2fcfbb0` |
| `lean/GeneralDimensionReduction.lean` | `1df10ddc56cbc42fbc129be5b301f115cfb54e44c805f95926e740ce4326d24d` |

They were taken unchanged with `git show` and were not edited. The package's other three Lean files were not part of this check.

Also built: `Chain.lean` in this folder. It is a small file written for this check and is not part of the paper.

## Versions

- Lean 4.36.0, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`. This is the version the paper names.
- Mathlib tag `v4.36.0`, commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` (2026-11-16). Its dependencies are pinned in `lake-manifest.json`.

## How

- The package has no Lake setup of its own, so a new Lake project was made. Its `lakefile.toml`, `lake-manifest.json` and `lean-toolchain` are in this folder.
- elan installed Lean 4.36.0 into a scratch folder, written `<scratch>` in the logs.
- Mathlib and its dependencies were fetched at the exact commits in the manifest. `lake exe cache get` downloaded Mathlib's prebuilt files for only the modules these files import. No part of Mathlib was built from source.
- Each file was compiled on its own with `lake env lean`. The paper files were copied unchanged into `Lean03/` in the project. This way the same run also writes a compiled module (`Lean03.GeneralBounds` and so on).
- Each compiled module was then rechecked by the Lean kernel with `leanchecker`, which comes with Lean, one module per run. Given several modules in one run, this `leanchecker` crashes. That is a fault in the tool, not in these files.

## Results

- All three paper files compile unchanged, with no errors and no warnings.
- Each file ends with its own `#print axioms` lines. All 13 public theorems depend only on Lean's three standard axioms: `propext`, `Classical.choice` and `Quot.sound`.
- The code has no `sorry`, `admit`, `native_decide`, `axiom` declarations, `decide := true` or `set_option`. Those words appear only in one comment, on line 16 of `GeneralDimensionReduction.lean`.
- The kernel recheck passes for every module (exit code 0).
- Two of the files import `Mathlib.Basic.Complex.Basic`. It exists in Mathlib v4.36.0 (it is present from the v4.34.0 release on), so no import had to change.

## What `Chain.lean` adds

The conclusions of `schur_psd_implies_4x4_contraction` (in MinOneReduction) are exactly the hypotheses of `general_11MC_nonnegative` and `general_11MC_sharp_bounds` (in GeneralBounds). `Chain.lean` joins them. Take the real numbers b, j, l1, l2 under the hypotheses of the first theorem, and write

- X = (1 + l1²)(1 + l2²) + 2(b + j)²(1 + l1·l2) + (b + j)⁴
- Y = (1 + b²)((1 + l1)(1 + l2) + (b + j)²)

Then `chain_min_one_nonneg` proves X ≤ Y, and `chain_min_one_upper` proves 81·Y ≤ 125·X. Both compile, use only the same three standard axioms, and pass the kernel recheck.

These are inequalities about four real numbers. The step from a fermionic Gaussian state to these numbers is described in the comments of the paper files, but it is not proved in Lean.

## Files here

- `Chain.lean`: the joining check.
- `build-GeneralBounds.log`, `build-MinOneReduction.log`, `build-GeneralDimensionReduction.log`, `build-Chain.log`: each command, its full output including the `#print axioms` lines, the exit codes and times, and the `leanchecker` run.
- `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`: the Lake project.

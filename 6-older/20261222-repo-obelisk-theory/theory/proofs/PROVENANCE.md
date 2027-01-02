# Provenance

Original explanatory prose in this file is licensed under [CC BY 4.0](../../LICENSES/CC-BY-4.0.txt).

## Source

The preserved files come from `canonicledaddy/canonicle`, revision `00505c3d3eaceb86e4525227fe8a02deb3d82b35`, directory `oversight/obelisk/records/formalization/`. The byte manifest is [SOURCE-MANIFEST.json](upstream/SOURCE-MANIFEST.json), sha256 `f97e14f5cac3dabe1b0c46d4e2e7f916b72170a4d8f5e11bae4f4a7ec892ada3`. This Obelisk repository base is `c8a28015efa6484a70f0fd0152fcf89c46f85e87`.

A path in the manifest is copied unchanged. A key under `lean/` lives at `proofs/lean/`. Every other key lives at `proofs/upstream/`. The historical receipts are not rewritten. [STATUS.md](upstream/STATUS.md) and [LEAN.md](upstream/LEAN.md) stay historical records of earlier checks. They are not the receipt for the build in this repository.

## License

The supplied Lean and receipt files contain no license header. This integration does not relicense them. Mathlib and the other packages named in `lake-manifest.json` are fetched at build time and keep their own licenses. They are not vendored in this commit.

Original verification code in `.github/scripts/check_proofs.py`, `.github/scripts/test_check_proofs.py`, and `theory/proofs/reproduce.sh` is MIT, as original software in this repository. Original prose in this folder and in `theory/PROOFS.md` is CC BY 4.0. See [LICENSE.md](../../LICENSE.md).

## Pins

The Lean compiler pin is `leanprover/lean4:v4.34.0` in `proofs/lean/lean-toolchain`. Mathlib's manifest revision is `5ed2965256430c3649e86755f9576b54eca72435`, input revision `v4.34.0`. The other package revisions are the entries in `proofs/lean/lake-manifest.json`.

## Added single-expression result (2026-10-19)

`lean/Obelisk/CircleSegment.lean` and `lean/check/CircleSegmentAxioms.lean` are
additions after preservation, not substitutions for original source bytes.
Will requested the formula in #deep-research message `1561896744080384141` and
its integration in #hermes message `1561931624625610876`. The exact proof source
has SHA-256 `f1784d629a431914b2690d7dae55cb68901ef56b248c9e3630d5261dc35db242`.
The added files are listed separately in `claim-map.json`; `reproduce.sh` builds
the new module and imports it through the axiom report. The original source
manifest, root import file and previous receipts stay unchanged.

## Originals kept, live files updated (TC-030, 2026-10-29)

tracker #107. On Will's word W-071 (2026-10-29: he clicked the button "Update them", whose message, drafted by the head, read "Update the oldest proofs to say what I have said since, and keep a dated copy of the originals."), `lean/Obelisk.lean` and `lean/Obelisk/Core.lean`, `StateLaw.lean`, `Geometry.lean`, `Residual.lean`, `Model.lean` and `Interior.lean` were updated to encode Will's later rulings (change record `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`). The source bytes named by the manifest for those eight keys are kept unchanged in `lean/history/2026-10-29-canonicle-originals/`, with the same sha256; `Coverage.lean` needed no change and is kept there too, while its live file stays identical. `check_proofs.py` now checks the manifest's pins against that dated copy for the updated files (and against both copies for `Coverage.lean`); the manifest and its own sha256 are unchanged. `check/Axioms.lean`, `check/InteriorAxioms.lean`, `lakefile.toml`, `lake-manifest.json` and `lean-toolchain` are unchanged. The dated copy is not built.

## What was not changed

Until TC-030 (2026-10-29, above), no Lean definition was replaced. No historical receipt was edited. The current theory files were not edited to match the proofs.

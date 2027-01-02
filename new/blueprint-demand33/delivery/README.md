# Blueprint 33 · Distribution

[Source snapshot](https://github.com/WILLxORxBILLY/obelisk-everything/tree/225857edee77db70fe6f5ccb1e41ed7f50458024/new/blueprint-demand33) · [Read the proof](../REPORT-33.md) · [Peer handoff](../HANDOFF.md)

| File | Purpose |
|---|---|
| [Report.html](Report.html) | Downloadable technical reader with MathML, both plates and the live signed execution atlas |
| [Plates.pdf](Plates.pdf) | Two vector plates for print |
| [Obelisk-Demand-33.zip](Obelisk-Demand-33.zip) | Source, proofs, tests, archive, native interpreter inputs, Lean, visualizations and data |
| [SHA256SUMS](SHA256SUMS) | Digests of this delivery and the separate atlas |
| [Inventory](inventory.log) | 1,317 entries, 1,316 manifest digests and 1,315 exact source files |
| [Cold replay](../logs/cold.log) | Rebuilt interpreter and Swift bridge, checked the historical archive and the full study |
| [Extracted replay](bundle.log) | Fresh unzipped source with the verified executables and browser tests |
| [Reader checks](browser.log) | Both banks, undo and two-error controls, no network loads, four viewport sizes |

The archive contains 17,443,840 bytes. Its SHA-256 is `2bf0a4f1b6845a046abc682614b87734cc677cc601007249920578fb92cd52ee`. The independent Git checkout and the local source generated identical ZIPs. The delivery directory is outside the archive to avoid self-reference. The HTML reader needs no network for the proofs, figures or interactive program. Source links open the corresponding checkpoint on GitHub.

From this directory run `sha256sum --quiet -c SHA256SUMS` and `python3 -B inventory.py`. The latter needs the historical checkout or its Git objects. Rebuild with `python3 -B reader.py` using Pandoc and `python3 -B plates.py` using Chromium and Playwright. Generated PDF metadata may differ. Test with `python3 -B check.py`. See [replay](../REPLAY.md) for the toolchain and binary contract. Publication provides a handoff, with no assertion of third-party receipt.

# Blueprint 28 · Verified distribution

[Self-contained report with both explorers](Report-28.html) · [Replay ZIP](Obelisk-Incidence-28.zip) · [Three print plates](Plates-28.pdf) · [Instructions](../REPLAY.md) · [Digests](SHA256SUMS)

The ZIP contains all 163 study files at [ab7c8aa008fa7fe1fdb006a11164f59c1d88393a](https://github.com/WILLxORxBILLY/obelisk-everything/tree/ab7c8aa008fa7fe1fdb006a11164f59c1d88393a/new/blueprint-incidence) plus the pinned engine, historical discovery and counting dependencies. It has 716 entries, 5,344,512 bytes and SHA-256 `7bc2ecd396a3f8a2cbe8d5e29cb89fcbbf5bd496836b5a560dae74dd51e2f291`. The local tree and a separate checkout of the publication commit produced identical archive bytes. Toolchains, third-party registry cache and browser binaries are external.

[Cold replay](cold.log) rebuilds the original engine and Core, compares the December records, runs the fresh Lean and archive checks, the native discovery and diagnostic programs, the Rust transducer, both visualization suites and the packet verifier. [Extracted replay](extracted.log) uses the same pinned engines without rebuilding them. [Inspection](inspect.log) checks the reading edition at four widths and operates both embedded apps offline. [Pin receipt](sources.log) contains the Git object IDs checked against each study import. The larger Lean source manifest is [in the archive](../archive/manifest.json).

The original StandardComplexity full build remains blocked by unavailable PanelEntropy and Mathlib. The separately marked 29-module build, adapted excerpt and 45 new theorems have their own receipts. No kernel proof is claimed for the complexity transfer, physical provenance or complete executable.

Run `python3 -B check.py` in this directory to verify file digests, ZIP integrity, the complete member manifest and equality with this study. `python3 -B reader.py` requires Pandoc. `python3 -B inspect_report.py` and `python3 -B ../visual/print.py plates.pdf` use Playwright and Chromium. PDF metadata can vary.


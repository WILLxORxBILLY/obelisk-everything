# Blueprint 22 · Release

[Illustrated report](Report-22.html) · [Nine static plates](Obelisk-Gate-22-Plates.pdf) · [Full replay](Obelisk-Gate-22.zip) · [All routes](../visual/index.html) · [Signed-state tour](../lift/index.html)

Open the downloaded HTML files locally. They work offline. Embedded GitHub references to other files require repository access. The illustrated report collects the proof, probe bound, shared ledger entry, costs and reproduction instructions.

**[Source checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/9dceab04ea651e940a9460c0920f16f21d6ee93d/new/blueprint-gate)** contains 123 files. The distribution includes all 123 as well as the original language sources, archived controls and integrity manifest. It omits this delivery directory. The 226-entry ZIP is 2,822,778 bytes with SHA-256 `b3abfc90aabc25b522ce7f86db171000e69850433f39b8d1fbfaa267a132010e`.

Two builds, including one from an independent fetch, were byte identical. The [cold replay](cold.log) ran in an isolated extraction. The distribution has exactly the same programs, drivers and evidence as that extraction. Only the six Markdown documents at the root of the study were subsequently edited or added. For prerequisites and commands see [Replay](../REPLAY.md). In a checkout run `python3 -B delivery/check.py` from the study root to compare the release with every source file and verify all 560 generated programs individually.

Run `python3 -B delivery/reader.py` with Pandoc installed to build the reader, then `python3 -B delivery/inspect_report.py` with Playwright and Chromium to check four screen widths. [Rendering test](inspect.log). To concatenate the plates, use `pdfunite visual/plates.pdf lift/plate.pdf delivery/Obelisk-Gate-22-Plates.pdf`. PDF metadata can vary by renderer.

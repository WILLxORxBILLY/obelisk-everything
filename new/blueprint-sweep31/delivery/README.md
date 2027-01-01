# Blueprint 31 release

[Combined offline reader](Report.html) · [Three plates for printing](Plates.pdf) · [Self-contained replay sources and data](Obelisk-Fresh-31.zip) · [Integrity](SHA256SUMS)

The archive was assembled twice at [be0db328](https://github.com/WILLxORxBILLY/obelisk-everything/tree/be0db32851110dc69bbb4732684a9b7ae4b2cfc9/new/blueprint-sweep31), including from an independently fetched checkout. Both copies were byte-identical. The 1,041 entries include a manifest for the other 1,040. The archive omits delivery directories and external toolchains. See [reproduction instructions](../REPLAY.md). The two interactive programs and original vector plates are also in the archive.

[Cold source check](../cold.log) includes a full build and archived interpreter baselines. [Extracted archive check](bundle.log) uses the pinned prebuilt interpreter and Core binaries and repeats all new native, Lean, Rust, Python, Node and browser suites including parity exhibit regeneration. [Reader control](browser.log) replays every four-site compiled endpoint in JavaScript and tests both embedded frames.

Use `python3 reader.py` with Pandoc, `python3 check.py` with Playwright and Chromium, and `python3 plates.py` for the printable sheets. Browser rendering and PDF metadata may vary by platform. The ZIP file is the deterministic release.

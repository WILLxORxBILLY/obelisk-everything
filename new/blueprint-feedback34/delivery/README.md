# Blueprint 34 · Distribution

[Verified source tree](https://github.com/WILLxORxBILLY/obelisk-everything/tree/210e72006e65278f2cf3b3fb1eab260e61658967/new/blueprint-feedback34) · [Main report](../REPORT-34.md) · [Allocation proof](../ALLOCATION.md) · [Cross-session handoff](../HANDOFF.md)

| File | Purpose |
|---|---|
| [Report.html](Report.html) | Offline reader with both functioning experiments, three vector plates and nine linked proof and replay sections |
| [Plates.pdf](Plates.pdf) | Three print plates for contact, allocation and cost |
| [Obelisk-Feedback-34.zip](Obelisk-Feedback-34.zip) | Reproducible source distribution with the two standalone interactive experiments, all proofs, archived sources, Rust, Lean, original native fixtures and dependencies |
| [Inventory](inventory.log) | Counts, size and SHA-256 from checking each source entry |
| [Archive replay](bundle.log) | Run after extraction against the pinned executables |
| [Browser checks](browser.log) | Four widths, both installed banks, both compiled graphs, inverse and two-error controls |
| [Hashes](SHA256SUMS) | Check the distribution with `sha256sum -c SHA256SUMS` in this directory |

The ZIP has 1,461 entries and 18,753,786 bytes. SHA-256 is `342594d570bb7dcc7914b3b82df1bcda22c70380b305e6b6c853ff979b8594b9`. Local and independently fetched source produced identical archives. Inside the ZIP, verify the separate manifest at its root and use [the replay instructions](../REPLAY.md). Source and proofs are in the archive. Publication wrappers are outside it to avoid self-reference.

To rebuild the report and PDF from the source tree run `python3 -B delivery/reader.py` with Pandoc installed and `python3 -B delivery/plates.py` with Python Playwright and Chromium. Run `python3 -B delivery/check.py` to exercise the embedded programs locally. Browser and document metadata can vary across toolchains.

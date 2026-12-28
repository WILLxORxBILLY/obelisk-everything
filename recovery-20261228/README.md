# Dot recovery and verification bank — 2026-12-28
This directory is new in the consolidation; it is not a substitute for the native Mini history.

- `reports/`: exact Markdown/TeX from the recovery Library corpus. Large files are split under their original filename plus `.parts/`; see receipts.
- `data/`: exact machine-readable ledgers/checksums. 
- `archive-index/`: the Dec 27 navigation index, 326 recovery files and one candidate, plus six Dec 28 additions. Old ZIP editions overlap; the index is not a unique-byte total.
- `recent-archives/`: two Dec 28 ZIPs, preserved byte-for-byte in numbered pieces.
- `replay/`: independently written checks from those ZIPs, their reports/receipts. Review code before execution.
- `LIBRARY-BYTE-RECEIPTS.json`: source file IDs, Library version, exact size/SHA-256 and stored paths for 133 files. All 175 payload objects verified against Git blob IDs on upload. `PAYLOAD-MANIFEST.json` records checkout path, size, SHA-256 and Git blob.
- Older bulky archive editions remain in the user's Library/Drive and original Git repositories, with locators in the index. They were not duplicated in this checkout. Drive last verified signed out; no post-sign-out upload claim.

To reconstruct a split file locally, concatenate the numbered pieces in order and compare SHA-256 and length in LIBRARY-BYTE-RECEIPTS.json. The supplied script performs verification and reconstruction into a new destination without editing the source.

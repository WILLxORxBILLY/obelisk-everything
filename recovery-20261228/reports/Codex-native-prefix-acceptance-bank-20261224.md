# Native-prefix acceptance checkpoint bank

This package preserves **180 distinct prefix hash pins for 169 recorded source segments across 150 historical Codex sessions**, derived from 755 source observations in five exact pinned archive manifests. Four Grand150/GrandFinal snapshots have 600 ancestry records, including 144 rows with parents (36 per snapshot). No same-path, same-line-count hash conflicts were found. 88 of the distinct pins refer to a compressed source's decompressed physical lines. These are preincident checkpoints, not claims that the overnight native bytes have been recovered.

The latest GrandFinal capture cutoff is 2026-12-20T21:28:28.337Z, before the requested incident start at 2026-12-21T00:15:00Z. The checkpoint proves only what a future exported copy matches; no current native host or native file was accessed. The original capture's code indicates it hashes binary physical lines, decompressing .zst inputs. The joined roster independently reports prefix verification for earlier planned segments. Source manifest hashes and exact ZIP locations are in SOURCE-RECEIPTS.json.

## Files

- PREFIX-PINS.json: distinct expected prefix lengths and SHA256, source/session IDs, all prior observations.
- SNAPSHOT-ANCESTRY.jsonl: capture cutoff, parent index, stop, inherited/local count, last observed address and reader hash.
- CONFLICTING-PINS.json: conflicting same-address expectations (empty).
- COPY-MAPPING-TEMPLATE.tsv: a user-controlled mapping of historical identifiers to explicitly authorized **exported copies**, not live files.
- verify_explicit_export_copies.py: accepts only supplied mappings; no discovery, no traversal of original native log directories, no execution of recovered scripts. Compressed copies can be decompressed by zstd, but raw bytes are never normalized. Synthetic exact-match, mismatch, insufficient-line, missing-copy, and compressed-copy tests passed.

## January 3 reconciliation

Populate the mapping only with copies obtained through supported, authorized export/recovery mechanisms. Run the verifier with the pin JSON and filled mapping. Every exact match establishes that the provided copy contains the recorded prefix through that physical line count. A mismatch is not proof of deletion: it may indicate a rewritten header, changed export format, wrong copy, or genuinely altered history. Never use the earlier prefix as a conclusion about later turns. Combine with the separate 30-line fixture, exact chronology and fork-parent checks. Keep the 121 visual continuity boundaries and 44 unresolved other historical source references explicitly open until actual matching material is available.

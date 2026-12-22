# Snapshot and integrity

[Home](README.md) · [Session tree](conversation/README.md) · [Source map](Source-map.csv)

Snapshot prepared 2026-12-21 00:39 UTC. The research date is December 20 in Chicago. Work created after capture is outside this revision.

## Scope

The discovery session led to the main portfolio review. Three more user discussions branched from the portfolio. The parent links and research branch records identify 41 threads in total. The [timeline](conversation/timeline.csv) enumerates the visible user requests, progress and answers in the five discussions and the delivered answers of 36 research branches. There are 77 answer messages. The [branch table](conversation/threads.csv) preserves IDs and parentage. The two supplied reports and companion screenshot are under [inputs](inputs).

The revised audit scores, historical reports, original registers, manuscript discoveries, linked research documents, mathematical source files, formal checks, diagnostics, proof corrections, numerical certificates and later foundational reductions have separate directories. The trajectory study was in progress during this capture. No future synchronization is implied.

## File coverage

The source map reconciles 12,600 references. Of these, 12,349 have archived file copies, including one compressed Lean certificate. Six documents from GrandRead have different current hashes. Their copies are under [later versions](sources/later-versions) with the prior digests recorded separately. Another 19 records are external references. The remaining 226 records are indexed without copying the underlying material. These include raw session stores, nonresearch or restricted paths, archives and database records. The source hash for a compressed file is measured after decompression.

The [packet inventory](frontier-closure-20261220/packets) preserves the seven recovered archive member lists. The [extracted packet material](sources/packets) contains 755 selected manuscript, proof and check files across the seven versions, with 212 distinct digests. Each was checked against its original inventory. The large repeated archives, nested execution histories and review screenshots are excluded. The historical log catalogue preserves paths and hashes. It does not imply that every historical log was copied.

The archive omits private system and developer instructions, hidden reasoning, raw assistant state, credential-bearing browser content, two saved conference web pages with embedded key fields, dependency installs, compiled Lean cache files and transient export files. The original mathematical sources and registers may retain historical absolute paths. For relocated evidence, look up the original path in Source-map.csv. The file frontier-second-pass-20261220/SourceDelta.csv.gz expands to the original source table.

## Verification

Run the following in the repository root on macOS to verify every tracked file except the checksum list itself.

```sh
shasum -a 256 -c SHA256SUMS
```

The [reductions manifest](obelisk-reductions-20261220/manifest.sha256) was separately checked against the later report. Preserve the dates and hypotheses on the historical Lean logs. The export verifies file integrity, not the truth of each theorem.

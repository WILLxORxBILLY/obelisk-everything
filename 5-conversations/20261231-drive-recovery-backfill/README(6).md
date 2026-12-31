# Historical transcript-source recovery: 67 session IDs

**Actual archived transcript text**, separately from the 383 reader notes recovered earlier. The source is the owner's private repository `WILLxORxBILLY/obelisk-observatory-context`, pinned commit `8ea4f859e64a16667fcc2433e91c791af9d86094`. Its root manifest SHA-256 is 916cfeaf81046795853afde42fa1f9b9284c18afb93d5e8370ae4de94f5d231a. The Grand150 close register SHA-256 is d2d37cbff8b542ca1794b4946f66053e94a87e44e0200d618e23710284d63631, cut December 20 21:14:41.352 UTC.

## Scope and custody

The previous research archive map listed 102 index-only Codex session path references. Matching the native session UUID in the Grand150 close register identified 77 references for 67 distinct IDs. Actual `Grand150/src/N` text for **all 67 IDs** was retrieved, totaling 25,023,571 bytes, and independently verified against the repository's root SHA-256 manifest. 65 also match the closing register's expected size/hash; two are earlier snapshots with different close-register expected size and digest (rows 1–2). They are not lost or corrupt at the pinned revision; both match the archive's actual root manifest. Preserve the mismatch and the extended later text, never silently change the close record. The remaining 25 source references are not matched by this specific register and may exist elsewhere.

These are human-readable archived histories, not raw original Codex rollout JSONL bytes, not necessarily the exact close snapshot, and not original post-cutoff overnight history. No assertion is made that all lines appeared in source messages unaudited by the archivist. The 121 visual boundaries remain separate.

## Three load-bearing extended histories

Compare actual source positions by locator and role and hash the extracted body (trailing record-delimiter newlines excluded). Same-numbered GrandRead extended histories share the actual position identifiers; the exact old archive and extended later archive bytes are retained side by side, and the detailed JSON records every comparison.

| Grand150 row / session | Earlier positions | GrandRead later positions | Same body | Later-only | Changed body |
|---|---:|---:|---:|---:|---:|
| 1 / 01a289a3-e270-7983-a305-30f99b414afe (Synthesize sessions with subagents) | 143 | 172 | 143 | 29 | 0 |
| 2 / 01a29494-d45e-7053-a0cb-3ad1f7afb0f4 (Portfolio) | 86 | 109 | 84 | 23 | 2 |
| 3 / 01a294a0-bbcb-7770-878c-b70ac3780903 (Finalize .obl language blueprint) | 64 | 94 | 64 | 30 | 0 |

Total: 291 shared exact extracted bodies; 82 later-only positions; two formerly withheld Portfolio positions at locators 2.1.4790 (A) and 2.1.4799 (U) now contain 6,327 and 241 bytes respectively in the later archive. Both prior bodies were the ten-byte placeholder `[withheld]`. Their later text is retained exactly. These are historical extensions, not inferred text and not independently authenticated raw native message bytes. Old row 3's close record also names a later expected version than its actual stored copy; row 3 was added as a specific blueprint continuity check, outside the 67 index matches.

The extracted later-only/unmasked Markdown files carry the unchanged archived headers and body bytes, and the complete original archive text files are included, so no need to trust a synthesis or manually splice versions. It matters that the source records actually do extend beyond the earlier notes' stopping positions rather than merely offering a longer interpretive summary.

## Map

- `historical-src/`: 67 exact text copies named by native session ID.
- `Grand150-close.json`, `SHA256SUMS`: exact pinned source register and repository manifest.
- `GRAND150-INDEX-ONLY-MATCH.json`: 77 original index references and native ID matches.
- `HISTORICAL-VERIFIED-REPO-MANIFEST.json`: observed digest and expected close digest separately.
- `Grand150-src-3`, `GrandRead-history-1` through `3`: additional exact archive versions.
- `EXTENDED-THREE-READER-COMPARISON.json`: complete position-by-position comparison with body digests, not just aggregate numbers.
- `historical-index/SESSION-INDEX.csv` and selected .md extractions.
- `BUNDLE-SHA256.json`: SHA-256 of all included files.

Next: for the 25 unmatched Codex index path references, inspect GrandRead expanded mapping, GrandFinal and the study-folder message-level exports by session UUID. Compare the 82 later positions against the already recovered historical body hashes to distinguish copies from genuinely new evidence. No overnight native turn is to be invented.

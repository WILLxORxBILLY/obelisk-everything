# Obelisk — December 31 complete research custody delta

**Baseline:** December 31, 14:44 UTC: Codex-Obelisk-late-afternoon-ten-session-complete-delta-20261231.zip (SHA256 bfafea72b7238bf911ddf3dde7e220a574347dbc529515a3613cff4df4d9fa52). This is the later pinned delta, not the original missing Mini transcript. Source snapshot captured at ~19:45 UTC, with parent branch e9c60b71da5b7dcfd2adf75197043598086e1870.

## Exact scope and verification
- **12 named Codex threads**, 1,181 accessible visible messages, of which 1,171 are new and 10 overlap the previous archive by exact message ID and text. Two newer papers sessions captured from the beginning. No truncated text in this captured set. Raw chronological metadata and readable Markdown both included.
- **42 checked refs**, 29 advancing branches, 409 distinct immutable commit objects, 19,657 commit/final-path preimage and postimage receipts.
- **7,368 exact source blobs**, comprising 7,041 included new objects (793,248,721 bytes) and 327 prior verified objects (7,028,834 bytes). Reused blobs were reverified from previous owner archives or their previously downloaded exact backing bytes; no duplicate archive payloads included. Source errors: zero; no LFS pointers or gitlinks in this changed-file set.
- A metadata-only Git partial clone established the immutable local commit/tree map without checkout; selected objects were fetched by exact Git identifier, then every blob was individually SHA1, byte-count and SHA256 checked. No repository writes, imported-script execution or new Lean replay.
- The 4 private comparison refs were checked separately through the authorized connector and unchanged. Main and consolidated unchanged. 9 Claude branch tips checked (6 advanced) and complete changed source bytes covered; no claim of direct Claude chat-history access.

## Read first
1. **SYNTHESIS.md**: conditional mathematical frontier and twelve named lanes, including the source-vs-geometry separation.
2. **parent-packet/**: directly readable exact 40-file parent theorem packet from the pinned head. This small convenience copy is hash-identical to the matching object bank; it contains proofs, scripts and check JSON.
3. **TRANSCRIPT-INDEX.json** and **transcripts/**: exact visible user/assistant content. Markdown for human reading; JSON for complete captured message fields. Attachment references remain references unless matching source bytes occur in Git. No hidden context window or missing native transcript inferred.
4. **VERSION-RECEIPTS.csv / JSON**: every path, commit, parent, file mode, source change side, Git blob SHA1, SHA256 and byte length. **FINAL-MAPS.json** gives exact branch final changes. **commits/** contains exact raw immutable commit bytes. **ALL-REMOTE-REFS.json**, **BRANCH-COMMITS.json**, **COMMIT-INDEX.json**: named refs, all intermediate commits and former baseline links.
5. **objects/**: SHA-named immutable binary/text payloads. **OBJECT-MANIFEST.json** records exact hashes, byte counts and storage. **REUSED-PRIOR-OBJECTS.json** identifies earlier archive member or earlier verified owner file/Library backing rather than copying prior content. The included **RESTORE-CHANGED.py** recovers final changed paths or individual blob payloads with hash verification (no source execution). Unchanged files are in earlier history, not duplicated here.
6. **SOURCE-STATS.json**, **ARCHIVE-STATS.json**, **SOURCE-ERRORS.json** and **LFS-POINTERS.json** are explicit coverage receipts. The ZIP is tested by CRC and each member is read back against its source hash.

## Custody boundaries
Parent branch 5553eb549acacd8d9d565c7f9b9f683b583f33c4 (Freshness-Hall and two accompanying files) was announced after the fixed source snapshot. That increment and any subsequent peer changes are next-delta work; they are not falsely represented as included.
The original 121 unresolved visual continuity boundaries and 44 historical index-only references remain unchanged. No Mini access until Jan 3, and no interruption of live sessions. The archive does not establish which unobserved native turns occurred.

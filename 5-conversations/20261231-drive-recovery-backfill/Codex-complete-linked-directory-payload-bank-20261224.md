# Self-contained linked-directory bank

Every directory member in the previously indexed linked-project scope is now represented by actual exact bytes, except for any entries explicitly listed in UNRESOLVED.json. This is not a reconstruction of absent native Codex dialogue.

- 6,988 distinct repository/path/digest references across 7,079 linked-directory occurrences.
- 5,544 distinct SHA-256 payloads preserved (349,907,732 exact source bytes).
- 759 digest payloads additionally fetched from pinned repositories to remove dependence on prior external archive receipts; 2,851 newly acquired in the preceding pass are included.
- 0 unresolved distinct digests in this specific linked-directory scope.
- The 121 overnight visual continuity boundaries and 44 other historical source references remain separate, not counted as closed.

START with DIRECTORY-PATH-INDEX.tsv. Every row gives original repository/path and exact digest, byte count, and payload location in this ZIP. PAYLOAD-INDEX.jsonl contains original and prior archive provenance, all aliases, and Git SHA where directly fetched. LINK-OCCURRENCES.jsonl preserves the original directory-link parent and path mapping. The digest directory removes duplicate byte copies without losing original path identities. Historical reader content is exact as archived, with .md filename extensions for previously extensionless sources.

All payloads were SHA-256 verified before writing; the completed archive is verified again independently. No Lean compilation, interpretation, or editing of source bytes. No live host access.

# Historical reader integrity and omission ledger

This is a second-level check of the **internal transcript manifests** against currently archived exact file bytes, distinct from checking the repository-published blob hashes. It does not establish original native-log completeness.

## Grand150 and GrandFinal snapshots
596 of 600 reader snapshot checks match the claimed internal reader length and SHA-256. All four nonmatches are the same historical reader, session 102, “Investigate tilted three-level witness,” across start/pre/close/review. The archived copy is 11,519 bytes, versus 15,031 bytes in the claimed older reader hash. The corresponding GrandRead corpus index identifies three differing body addresses: 102.1.7, 102.1.224, and 102.1.806. The archived bodies explicitly contain automated-context omission markers; this is one repeated reader variant, not four missing sessions.

## GrandRead corpus
- 178 reader identities, 32,508 manifest rows.
- 147 complete reader SHA-256 matches directly.
- Six additional complete reader SHA-256 matches after the archive's documented composition rules (1/2/3 append archived add files; 9/12/13 substitute separately archived restored rows at identical addresses). All six exact composed Markdown files are included.
- 153/178 whole-reader hashes therefore match the internal corpus claim.
- 25 whole-reader hashes differ from the older internal manifest. Every row-level differing body has an explicit omission marker in the actual published archive variant, not a demonstrably missing native turn. Of the 437 body-level differences outside the original manifest's stated transformations, 434 contain an automated-context omission marker alone, two contain a private contact/account-value omission marker, and one contains both an automated-context and account-details omission marker. Those omitted bodies are not reconstructed or guessed.
- All 32,508 declared addresses were found in order. 30,676 bodies matched original recorded body SHA-256; 1,395 further differences had documented transformation status in the corpus manifest; 437 had explicit omission markers in the later archived copies. A body-level match is not necessarily verification of the raw native physical line.

## Index
READER-WHOLE-RECEIPTS.json gives every reader identity, expected and actual whole digest, composition method, and body-level counts.
READER-BODY-RECEIPTS.jsonl gives every indexed address, expected/actual body hash, character count, actual byte range in the checked reader and result.
ARCHIVE-OMISSION-ROWS.jsonl identifies the 437 later-variant body omissions with exact addresses and marker labels; it does not expose or invent original omitted contents.
SNAPSHOT-RECEIPTS.json enumerates all 600 prior reader snapshot checks.
GrandRead-composed-*.md are byte-exact verified composed reader documents.
The underlying exact source bytes are in Codex-complete-linked-directory-payload-bank-20261224.zip. The 121 overnight visual boundaries, 44 historical source references, and original native-stream reconciliation are separate. No new overnight turns are claimed.

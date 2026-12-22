# Brief: contract refresh 2 and statement-snapshot re-pin (tracker #61)

From the head to ratchet, 2026-10-27, after 52ee3be.

Task A: #60 (TC-024) added theory/changes/TC-024-register-notes-for-amended-carrier-lines.md and an index row, so the research contract's checkedDocuments pin (110, fingerprint c3245c4b…) no longer matches and test_research.mjs fails. The message as sent asked for a `tc024Refresh` block carrying only the documents pin, following the #41 pattern; the owner found that a pin-only block would be ignored (the pin is read from checkedDocuments only) and re-pinned in place, with the reason recorded in RESULTS.md and confirmed by the review. THEORY.md did not change in this batch (whole-file sha256 must still be 9f8f964f…), so no theory digest moves. Run the real node checker and tests with OBELISK_NODE_MODULES and the resolve hook as records/runs/20261027-checker-scope documents; also check_docs.py and check_proofs.py.

Task B: #57's statement check (test_claims_register.py, 4815cbb) pins text hashes and whole-register hashes; two snapshot tests were failing at HEAD. Re-pin the snapshot to the committed register at HEAD, nothing else in the test file; record that the only failures left are the pre-existing ones. Print the register's sha256 before and after everything (must stay d587347a…). Never run `claims_register.py build`; never write theory/CLAIMS.jsonl.

Record commands, outputs and hashes in records/runs/20261027-contract-refresh-2/RESULTS.md. Note #60's tooling finding (a forged note citing a non-existent ruling passes every check) as a follow-up, not fixed. Cite tracker #61.

# Obelisk recovery: receiver-side reading and verification (2026-12-23)

## Start here — no 11 GB download required

1. [Breakthrough reading map](https://chatgpt.com/library?file_id=libfile_fde3_f-84fa906c8104819185a22f4d3f392f2c_f0ff8a969f6481918a8dff3c036eba42&account_id=personal)
2. [How the breakthroughs became possible](https://chatgpt.com/library?file_id=libfile_fde3_f-ccbd65db976c81919fa4caa9886b507f_f0ff8a969f6481918a8dff3c036eba42&account_id=personal)
3. [All recoverable breakthrough passages and source evidence](https://chatgpt.com/library?file_id=libfile_fde3_f-6bcb066fca188191bb3c603fbc427e81_f0ff8a969f6481918a8dff3c036eba42&account_id=personal) — ~4 MB
4. [Contact proof bank and memory law](https://chatgpt.com/library?file_id=libfile_fde3_f-58cdf1a880908191a3788558b453f1c2_f0ff8a969f6481918a8dff3c036eba42&account_id=personal) — ~1.5 MB, later source retrieval; [report](https://chatgpt.com/library?file_id=libfile_fde3_f-071f5fbe9a188191bc88c84ef612337b_f0ff8a969f6481918a8dff3c036eba42&account_id=personal).
5. [Portable master verification kit](https://chatgpt.com/library?file_id=libfile_fde3_f-963d973bec708191a4297fdfc61ed39e_f0ff8a969f6481918a8dff3c036eba42&account_id=personal) — ~5.8 MB
6. [Private Google Drive cold backup](https://drive.google.com/drive/folders/13e31s1DH1Dum2GBhbzFGwXoprqVt3NF7). The original v11 is 11,284,035,411 bytes, SHA-256 30167b039d7c7afe5a0f0f75c8493322a02c440db170b5f3a3d71e7aff14e37c. All 15 parts confirmed by filename and displayed sizes on Dec 23; a new independent Drive-origin reassembly was not performed in this check.

## Receiver replay — PASS

The two linked ZIPs in steps 3 and 5 were retrieved afresh from Library into an otherwise clean directory, not copied from existing reconstruction files. Python 3.12.16; standard library only, no external imports, no repository, no network needed once inputs downloaded. Place the original named files in an inputs/ subdirectory, and run:

```sh
python3 -I verify_receiver.py inputs
```

Expected and actual: exit 0, 12 kit member hashes and 112 evidence archive member hashes, 71 exact tail member payloads, 18,342 indexed original-member receipt rows plus root index, 99 source hashes, every 13,495 evidence-block line range byte-for-byte as UTF-8 text, every 15,975 nonblank source line covered, 5,259 claim/limitation occurrences and 397 grade-token source references. Exact stdout in REPLAY-OUTPUT.txt. All two archive SHA-256 values matched independently.

Two scope/consumer gotchas discovered during the replay:

- The older V10-RECONCILED-ALL-18343-PATHS.csv retains 70 old unresolved entries with empty final hashes. The newer V10-FULL-MEMBER-REBUILD-RECEIPTS.csv supersedes them; all 70 are present in the embedded recovered tail and independently verified, as is the root FILE-INDEX.csv. The nested tail ZIP has 71 original paths and three recovery-documentation files. Do not count all 74 as original payloads.
- The evidence_unit_id is an exact normalized text identity, not an occurrence ID. There are 11,540 distinct text IDs among 13,495 occurrences. Use (evidence_unit_id, source_id, line_start, line_end) as a composite occurrence key; all 13,495 are unique on that key. Grade rows were resolved through that key to their exact source text, not by text ID alone.

## Separate statuses

- Archive integrity: two freshly retrieved small ZIPs verified end-to-end. Full original v11 local SHA was verified earlier, not recomputed from Drive here.
- Receiver replay: bounded evidence-index check succeeded with the supplied files alone. This is not a full v10 rebuild; the supplied full-rebuild script requires the other source packages and frame volumes listed in its kit. It is not a Lean kernel replay.
- Native session status: Mini out of play until Jan 3. 121 original recording boundaries remain unresolved; original in-window native roster unverified. No new dialogue or missing source hashes recovered by this check. Index coverage is only for the named 99-document evidence corpus, not all native conversations.

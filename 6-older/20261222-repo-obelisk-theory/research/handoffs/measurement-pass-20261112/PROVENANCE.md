# Provenance of this folder

Agent-recorded 2026-11-13 (UTC) by the Claude Code session `e13cf057` (lead for the bookkeeping fixes). Tracker #199. Pinned on Will's pasted direction of 2026-11-13 (ledger `dec-20261113-measurement-proposals-go-ahead-pasted`; a paste, recorded as a paste).

**What this is.** Byte copies of the working files of the measurement session: a worker session started on 2026-11-11, on Will's request, to work with him on how to test the theory and what to measure. Its own hand-over note is `HANDOVER.md`; its running index is `README.md`. The source folder is outside the repository, in the app's shared notes for that group of sessions (`side-session-notes/local_69566bbe-4ce4-4275-a62b-bc41d3e9d094/measurement-pass-20261111/`). 582 files, 85,870,012 bytes (167 at first, 415 added later the same day; see below); every file's hash is in `CHECKSUMS.sha256`, and each copy was checked against its source's hash when it was made. Nothing in any file was altered.

**Standing.** A held source. Not theory, not adopted, not reviewed as a whole. Everything in it is a worker session's findings. Will's typed words and clicks in that session are recorded in the ledger from the session's own transcript (`research/history/decisions.jsonl`, rows `dec-20261111-86df4ae0-*` to `dec-20261113-86df4ae0-*`), not from this folder; the ledger does not hold the address.

**What is here now, and what changed (2026-11-13, later the same day).** The folder was first pinned without `transcript/` and `scratch-copy/`, on Will's pasted direction to leave out the files holding the contact address he had typed. He then typed, to this session: include the full raw transcript, the scratch copy and the unredacted files, the address among them, and update the hashes (ledger `dec-20261113-include-transcript-scratch-and-address`). Both folders are now here, 415 more files, as byte copies; `CHECKSUMS.sha256` was rebuilt over all 582 files. Ten of the added files hold an address-like string: his contact address is in the transcript, as he said it could be.

**His API key is in none of the files.** His standing rule that the key is never copied was not lifted and was not set aside. Before the two folders were copied, every file in them, and every member of the packed session export, was tested for the key itself, true or false only, against the copy the shell already holds in its environment; none holds it, and the 167 files pinned earlier were tested the same way. A pattern scan found key-like strings in five files; every one is a placeholder or a header line with a variable's name in it. Nothing was printed in either test.

**The one file above the repository scanner's size limit.** `transcript/session-export-20261112.zip` (58,026,271 bytes) is over the 8 MB limit above which `tools/verify_repository.py` refuses a file it cannot scan for secrets. On Will's answer "Exempt that one file" (ledger `dec-20261113-exempt-transcript-export`) it is exempt by name and by its exact sha256 (`SIZE_EXEMPT` in that script); any change to it, or any other large file, still fails. The scanner does not read it; the key test and the pattern scan above did.

**Still left out, for size**, with their hashes recorded so that they can be matched later: the packed raw pages of the 40-article encyclopedia pilot (third-party page content, and by that session's own rule never to be used in a later test), and the raw outputs of the learning-agent bench runs. His direction named the transcript, the scratch copy and the unredacted files; these were left out for size, not for privacy, and are not added.

| File left out for size | Bytes | sha256 |
|---|---|---|
| `raw_failures/runs.json` | 1,549,442 | `9441997f7eee64097d35a20d7aafbe6ecfdc07b5210600ae383ed555d17d67da` |
| `raw_failures/script_hashes.txt` | 245 | `944d86534da8da9a2c23bb07c38a785ecffcb1de98c9db1008ad6fa1bb851fcc` |
| `raw_failures2/runs.json` | 6,013,966 | `45ea46e41b032d4d9f66c228846d34c3b8547f908da4195e4c4dcdc59f36165e` |
| `raw_failures2/script_hashes.txt` | 247 | `02fc716b0bca4f4b0e7d7e2d4e80034e5294c2372f932c16147313dc4c124d26` |
| `raw_rung1/followup.json` | 38,330 | `d76d1f119a922cbf3d9667ca01b9d9c7a65a108dc6e159d26d7b6e9bd774d31f` |
| `raw_rung1/main.json` | 2,703,424 | `52e8b1e1a63907bfe047e94bcf5490f386312047d1a028ed6e4573c687b38ecb` |
| `raw_rung1/script_hashes.txt` | 164 | `556c17464614fc4c374a7a2dadbcd6278d55d2aedb0a79dfcda5f3d77300a82e` |
| `surface_pilot_raw_20261112.tgz` | 7,211,322 | `ea98d8a23d9da4c079abc42814075e48af0b3408608caba05b398c7eaa45d9d2` |

**Corrections to read beside these files.** The independent review of this session's intake (`records/runs/20261112-measurement-handover-intake/review.md`, findings M1 to M3 and its section on the evidence sheet) found the following in `rain/RAIN-TEST-RESULT.md`, `HANDOVER.md` and the rain section of `PANEL-EVIDENCE-SHEET.md`. The files here are unaltered and still carry them.

1. "Under rules fixed first" (or "in advance"): the plan was written before the data were opened, but four rules were then fitted to the table's layout. That this was before any outcome was computed rests on that session's account; the files cannot show the order. Under the plan exactly as first written the test could not say.
2. "Predicted about 32 mm an hour more; took in about 1 more ... 55 experiments at 14 sites": the two millimetre figures are from the 80 experiments with a usable top step (18 sites), not from the 55 behind the index, and they are upper medians (true medians about 30 and about 1). On the 55 the medians are about 41 predicted and about −5 observed.
3. "The usable ones are the plots that settle fast": that describes the forgetting-rate test's set, not the rest-curve test's. Of the 55 experiments behind the index, 41 fail the plan's own guard against a first run still creeping upward; so whether the second run's higher share sent back is a change in the plots or first runs not yet at rest, the record cannot say.
4. The evidence sheet's rain section gives 272 experiments where the reader finds 276, and "checked independently" there means that session's own checker.

Everything the hand-over lists as unsettled (its section 6) is still unsettled.

**What cites this folder.** The panel brief's section 7, the formal statement's "What is not established", `theory/conjectures/C-040-the-surface-ledger.md` and `C-045-the-interiors-store.md` (dated notes of 2026-11-13, tracker #198), and this session's intake record (`records/runs/20261112-measurement-handover-intake/`, tracker #197).

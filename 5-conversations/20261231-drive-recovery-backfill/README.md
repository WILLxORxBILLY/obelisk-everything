# Drive recovery backfill, Dec 23 to 31

Agent-written, 2026-12-31. Copied at Billy's word ("Fold in Drive files", Dec 31) from his Google
Drive folder `obelisk` (`13e31s1DH1Dum2GBhbzFGwXoprqVt3NF7`), through the Drive connector, byte for
byte. Nothing was changed, renamed or unzipped here.

**What they are.** On Dec 31, between about 13:54 and 14:13 UTC, the Codex recovery effort uploaded
199 files it had made from Dec 23 to Dec 31, plus `Obelisk-Drive-backfill-20261231-manifest.csv`,
which lists all 199 with size and SHA-256. They are:
- recovery and custody packages (index closure, linked-directory passes, historical-session
  reconciliation, original-media mirror receipts);
- research syntheses of later work in the branches of this repository (Dec 25 to 31), each with an
  audit and a zip of exact Git blobs and receipts.

They are later research and recovered sources, not native overnight transcript. They say the 121
recorded boundaries and 44 index-only references stay open, and that the Mac mini is out of reach
until Jan 3.

**Checks done when copying.**
- All 179 copied files match the manifest's SHA-256 and byte count. The manifest is copied too.
- All 65 zips pass a full zip test.
- None of the 199 files was already in this repo: each was compared by size and SHA-256 with every
  file tracked on this branch.
- Checksums: `../20261231-drive-recovery-backfill.sha256`.
- No script inside the zips was run.

**Not checked.** Whether the files inside the zips duplicate files already in this repo or its
branches. Many zips say they hold exact Git blobs from branches of `WILLxORxBILLY/obelisk-everything`;
those branches are the primary copies.

**Not copied: 20 files over the connector's 10 MB download limit** (2,510,026,805 bytes in
total). They stay on Drive. Their names, sizes, Drive ids and the start of each SHA-256 (full value in
the manifest):

| File | Bytes | Drive id | SHA-256 |
|---|---|---|---|
| `Codex-recovery-complete-catchup-and-mandate-20261224.zip` | 472,184,762 | `16VmrZ54H32sTdcN-Gh4P4yr691eSbpPJ` | `56fec8adc944a79c…` |
| `Codex-recovery-consolidated-supplement-volume-02-20261224.zip` | 416,823,753 | `1ZAG6ZlQGHN9neM2V1ZAhD6S8HY6B3x1T` | `13b9f210add48446…` |
| `Codex-recovery-late-source-reconciliation-SUPPLEMENT-20261224.zip` | 312,012,016 | `1EYvU4K9_HFcqPIFamf1vFYmKFjtNqu-2` | `2c86b093c58faafa…` |
| `Codex-complete-archived-dialogue-and-linked-artifact-bank-20261224.zip` | 242,815,450 | `1moG-KTHbC3dmIqbaiQkZojhTibBZTAix` | `b1ac08042f0b853e…` |
| `Codex-Obelisk-afternoon-seven-session-complete-delta-20261230.zip` | 195,654,309 | `1pRUaxO92GNOuD4oGMa10uYFLscXuj8KK` | `cee93321ea4fe491…` |
| `Codex-121-recorded-boundaries-handoff-20261223.zip` | 160,707,658 | `1HrpM_iO2LRYks5_lxR5RwLBZtRpNcLcP` | `739a907338462d9b…` |
| `Codex-Obelisk-overnight-eight-session-complete-delta-20261231.zip` | 137,561,033 | `1bqKVzhDsGmJ27oU_hv-cqshzxAXdnIEs` | `136cb6c521c05432…` |
| `Codex-complete-linked-directory-payload-bank-20261224.zip` | 121,366,706 | `1Dwk_fjw2gXoh9SpfE-S-I0hyYcokUbe0` | `3f9eeba276708b20…` |
| `Codex-final-binary-archive-closure-20261224.zip` | 96,721,007 | `11bOP8xCh_jRv_a75wLLuZBh3h_Dikiz6` | `f37b04f04e0a9a24…` |
| `Codex-Obelisk-morning-eight-session-complete-delta-20261231.zip` | 79,445,464 | `1E2iG7rbq01LJbamfYN2wcwc6l_g2I__s` | `fdd292a03cdc7329…` |
| `Codex-Obelisk-afternoon-ten-session-complete-delta-20261231.zip` | 51,438,316 | `1Vh3wf7Sqb7EMbrxS57EBuUhTAlU8EVuz` | `db9a757d36ff349c…` |
| `Codex-local-project-artifacts-WALL-Krylov11-20261224.zip` | 50,465,932 | `1WqNdLRJiQBJDcHznZng3safOP5XzzE5_` | `1373a35dabcef507…` |
| `Codex-other-index-only-historical-content-recovery-20261224.zip` | 32,155,763 | `1rOmOT25z7Op2bCKyVrjAyhpeEM00c6pe` | `e2eeed8553981e9b…` |
| `Codex-final-scoped-worktree-source-map-20261224.zip` | 31,361,337 | `1HAPZjiYuEj9yx7We63zoPUWXrZKmNNFV` | `2ae1a69699bfda49…` |
| `Codex-linked-directory-pass-COMPLETE-20261224.zip` | 24,122,743 | `1mCX4G7Rm6zhUBbSqa-PP99WaJlWgu7tt` | `e37082b8ca5d84b7…` |
| `Codex-continuation-sprint-consolidated-v2-20261224.zip` | 23,904,213 | `1x5jtZ017wPOFQjBNqH1nGXWoMMqlBvmP` | `d70dc0c2cf303035…` |
| `Codex-Observatory-Otherness-Krylov-source-bank-20261224.zip` | 18,356,040 | `1XJR3sm5TYc6bEyaNZIrAyAnXrFYcL9PY` | `88bc73339e7d3b50…` |
| `Codex-Obelisk-eleven-branch-complete-delta-20261229.zip` | 17,866,835 | `17TIPCq4ssheKsb6waEX3wraAO5xuVL6P` | `a168348c4a010fd2…` |
| `Codex-linked-directory-pass-01-20261224.zip` | 14,255,013 | `1KYDNlfgz5dNDuR2jgY1zy9AeWbeX4k7z` | `bd54995931c08c9d…` |
| `Codex-late-frontier-Pass62-BlindSpots-source-bank-20261224.zip` | 10,808,455 | `1kP6g-qmu-vx7jp9Ytjoqh8KiDC9ofAYK` | `8dac329daba4c9b7…` |

**Markdown files here: 109.** What they add to the current work is in
`../../beal-pickup-20261223/DRIVE-FOLD-IN-20261231.md`.

**Added later the same day (not in the manifest).** Uploaded to Drive at 15:01 UTC and copied byte for
byte (sizes equal Drive's): `Obelisk-20261231-late-afternoon-SYNTHESIS.md` and
`Obelisk-20261231-late-afternoon-README.md`. Not copied: their archive
`Codex-Obelisk-late-afternoon-ten-session-complete-delta-20261231.zip` (82,382,612 bytes, Drive id
`1yQ25Fyer6sGeWvMv5FlhKaUF9Y9v9kaG`), over the 10 MB limit. The synthesis has nothing on B16.

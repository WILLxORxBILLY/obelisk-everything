# Drive files added after the Dec 22 copy (copy in progress)

Agent-written, 2027-01-02. Copies of files in Billy's Google Drive folder `obelisk` that changed after 2026-12-22 and were in no Git object of this repository, published here at his request on 2027-01-02.

**State.** 36 files are here, pushed in two batches (commits `5d2a91cf` and `830cf1c0`). The copy stopped when the computer that ran it went to sleep; the rest follows when it resumes, with `SHA256SUMS` (every copied file), `NOT-COPIED.tsv` (every file left out, with the reason) and `REDACTED.tsv` (every changed file, with its original and published SHA-256).

**Changes.** Strings that look like API keys or private keys are replaced by `[key removed]`: 59 strings in 6 files. Otherwise the files are unchanged. A check on 2027-01-02 found every set of pieces equal to its SHA-256, every zip intact (CRC test of every member), and no key left.

**Ignore commit `8683b8eb`.** It came from a stopped run whose key filter was too broad and changed ordinary text; commit `5d2a91cf` replaced every file it added.

**Layout.** Files over 90 MiB are stored in pieces in `<file>.parts`; `../../rejoin.sh` rebuilds and checks them.

**Not copied in this step.** Files already in a Git object of this repository (many Drive files up to 1 January were copied earlier on other branches); the full 3.26 GB Dec 22 recovery zip, whose new and changed files are in `5-conversations/20261222-codex-recovery-additions/`; and the 12 GB v11 recovery master in 15 parts, whose new and changed files are to be stored separately, as for the earlier versions.

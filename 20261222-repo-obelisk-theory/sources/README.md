# Sources and preservation policy

This area preserves source evidence and its provenance without silently revising historical text. The [catalog](catalog.json) is the source inventory; its entries distinguish required local snapshots from optional external references and carry scope and integrity metadata.

## Historical links and integrity

Files under `sources/primary/**` are verbatim snapshots. The committed `research/arkenos-reviews/**` corpus is likewise historical proposals, reviews and operating records, not current authority. Their internal relative links are historical and exempt from link resolution: they refer to the original source context, not necessarily this workspace's layout. Do not rewrite snapshots to repair those links or modernize their claims. Integrity is carried by required catalog `sha256` coverage of every retained file, not by successful resolution of historical links. New or changed files fail until explicitly reviewed and cataloged; unsafe links remain refused. Verification enforces these hashes and exemptions without validating historical claims or reading managed archives.

New interpretations, corrections and contextual explanations belong in research or theory prose with source references, never patched into preserved snapshots. Implementation copies and intake records are separate from primary statements; do not equate their presence or successful execution with authorial adoption or empirical support.

The [unavailable-target ledger](unavailable-targets.json) separately records missing citations in exact Kant copies and dated historical/intake records. The catalog's `unavailable_target_sources` lists each eligible file exactly, not a directory-wide exemption. Every source is hash-bound and every full target, including anchors and occurrence counts, must match. As of 2026-11-08 it records **389 occurrences** in 10 source files: **354 Kant occurrences** and **35 residual occurrences**. It records local evidence availability only: not nonexistence, invalidity, approval, or recovery. Changed source bytes, newly unavailable targets and restored targets all fail verification until explicitly reviewed. It never suppresses unsafe links or unrelated broken links in the same file.

## Sensitive material

Sensitive source content is never copied. Exclude credentials, private keys, passwords and other sensitive content from preservation intake, quotations and reports; record only safe provenance and exclusion metadata where appropriate. Do not rewrite an existing snapshot or backfill a hash to conceal an integrity discrepancy: stop and report it for inspection.

The [new preservation intake](intake/preservation-20261104.md) and [structured inventory](intake/preservation-20261104.json) report bounded metadata observations, journal caveats and source leads. Neither full archive coverage nor unread payload availability has been established. No key/password contents or raw preservation databases were imported. Originals and prior run evidence remain unchanged.

The subsequent [substantive content review](intake/backup-content-review-20261104.md) and [structured index](intake/backup-content-review-20261104.json) distinguish exact local counterparts, bounded candidates, history, exclusions and unresolved content. Three exact historical notes were recovered from separately supplied context and curated with hashes; this does not adopt their claims or restore the retired architecture. Physical backup readings and identical-copy context readings have separate scopes. No disposition authorizes deletion.

## Current external locations

The [external relocation index](external-relocations.json) maps old audit prefixes to current locations under `/Users/will/Documents/Archives/Obelisk/`. On 2026-11-05 Tutor moved the encrypted repository preservation container and the evaluation backup experiment snapshot whole, then the 38 remaining preservation containers into `recovery-collection` in one same-filesystem rename pass. Historical audit records and catalog provenance fields remain unchanged; resolve their old prefixes through this index, not by rewriting evidence. Receipts and the authoritative external map remain under `/Users/will/Documents/Archives/`. The [cutover report](../.arkenos/runs/20261105-recovery-cutover/report.md) records the identity checks and limits. This is a location update, not architecture or migration approval.


See the [research program](../research/README.md) for investigation and lineage conventions.

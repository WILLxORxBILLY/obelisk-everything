# Executed remote-restoration verification

Completed **2026-10-29T06:42:38.589965+00:00**. This is actual execution, not a proposed acceptance test.

## What ran

1. Cloned `WILLxORxBILLY/Obelisk_real` from GitHub into a fresh isolated directory at commit `66eedf6864a295dd87302a3937d59ba872079b01`.
2. Confirmed the repository was private.
3. Read both remote releases and matched every asset name, uploaded state, byte size and server SHA-256 digest to the manifests in that clone.
4. Downloaded **all 18 packs from GitHub**, rather than copying or symlinking local pack files.
5. Used the cloned restoration implementation to validate each downloaded pack, reject unsafe member paths, decompress every object and verify its content hash before writing it into the fresh clone.
6. Ran the complete catalog verifier against the restored object tree and compared the returned counts to the committed `coverage/CURRENT-INTEGRITY.json`.

Result: **exit 0**, all expected counts matched:

- Catalog records: **176,178**.
- Unique objects: **111,509**.
- Unique uncompressed object bytes: **23,403,580,391**.
- Downloaded and restored release packs: **18**.

The archive tooling's **7 unit tests** also passed against the fresh clone. Those tests cover custody/deduplication/tamper detection, privacy filtering, preservation of ordinary research fields, changed-source editions, library source-text recovery, pack restoration and unsafe-path rejection.

## Evidence

- [Machine-readable execution receipt](REMOTE-RESTORE-RECEIPT.json), including remote asset IDs and digests.
- [Actual restoration output](remote-full-restore.txt).
- [Executed verification driver](verify_remote_restore.py). This preserves the original run's local paths; use the portable restoration commands in the project README for ordinary use.

The receipt binds the catalog/payload edition at the cloned commit. Adding this receipt does not change those catalog or payload bytes. Downloaded temporary pack files were removed only after checked restoration; the restored object tree remained available for the full verification.

## Earlier failed native-ingestion notification

The first native-ingestion process failed on a schema in which `type` was a dictionary, producing `TypeError: unhashable type: 'dict'`. The collector was corrected to handle that shape; the successor native ingestion completed, and its records are included in the verified corpus. A late notification about the original failed process is not a failure of the corrected run. The regression test retains that input shape.

## Limits

This establishes remote payload delivery and exact restoration of the **published, bounded edition**. It does not establish that every lifetime source was discovered, that all records are independently authored founder statements, that every source has been contextually interpreted, or that private content is suitable for public release. Read [coverage](../COVERAGE.md) for inaccessible stores, discovery limits and exclusions.

The public project's application CI is separate and passed at `58714a60094713bddabe45da1cd96e8ada89552b`: [hosted run](https://github.com/WILLxORxBILLY/obelisk-public/actions/runs/40827740495). Its local Lean rebuild and application checks are documented in the public repository, not substituted for private archive verification.

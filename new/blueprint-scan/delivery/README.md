# Blueprint 08 · Verified delivery

[Download Obelisk-Scan-08.zip](Obelisk-Scan-08.zip) · [Report](../REPORT-08.md) · [Offline gate explorer](../visual/index.html) · [Full rebuild](../REPLAY.md)

The ZIP freezes all 47 study files at `955d643f2fb0a939497ce750f03a17fbd5e96e8e` on `research/obelisk-shared-boundary-5d1b7f0-7e7d98cd`. The following release commit adds this directory so the archive does not contain itself.

**6,292,237 bytes**
SHA-256 `832f6a1856616ef01bdff2884d755a9f9d9b5128d64b29cdd4c47c8718e9c31c`

In this directory run

```sh
sha256sum -c SHA256SUMS
python3 -B check.py
```

The independent release check verifies the outer digest, ZIP structure, all 845 member hashes, 47 source files, two-commit chain and 119 historical pins. It rebinds every one of the 60 source images from their actual incoming records and checks the historical evaluator's source digest. This includes checking that Pop receives no actor pins and that the packed boundary returns to zero. The repeated multi-megabyte bodies occur just once per program in the archive.

The [full verification log](../evidence/verification.log) records regeneration, native evaluation, strict Rust and Lean checks, storage and replay, and offline browser checks. The [post-extraction run](extracted.log) independently repeats compilation, Rust tests, strict Lean and offline checks in receipt mode. The release check does not require a Git connection. Start at `START.md` in the extracted ZIP to rerun the evaluator. Toolchains, browser and third-party package caches are external.

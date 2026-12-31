# Blueprint 10 · Verified anonymous restoration bundle

[Download Obelisk-Tree-10.zip](Obelisk-Tree-10.zip) · [Report](../REPORT-10.md) · [Interactive register](../visual/index.html) · [Replay](../REPLAY.md)

The ZIP contains **7,298,753 bytes**. Its SHA-256 is `4639fe123d85a1b9c6d2e37647ece080c55e52047bac176c11226f290a15cd5a`.

Four checkpoints from `0504bc0f59790fc3d7e4403e6638b57cae6dacb7` through `b2a2f17db3e057a8e1ced2245c3d0fa2d01f3a6c` on `research/obelisk-shared-boundary-5d1b7f0-7e7d98cd` supply the 67 study files. The bundle reads them from an independent fetch. This subsequent commit adds the release directory so the archive need not include itself.

Run from this directory without a Git connection

```sh
sha256sum -c SHA256SUMS
python3 -B check.py
```

The checker verifies 954 member hashes, the release manifest, four commits, 119 historical pins, the peer files, all 43 bound native source digests, the exact 69-bit root packets and the original children at each one of 116 internal nodes. It checks each cold split and rejoin against the saved inputs.

The [full source run](../evidence/verification.log) uses the archived evaluator. The [extracted rebuild](extracted.log) repeats compilation, saved receipt verification, Lean proofs, gate replay, Rust tests and offline Chromium checks. The evaluator rebuilt from the extracted archive matched the original [77 programs and 289 judgments](archive.tsv). See `START.md` inside the ZIP for a full replay. Third-party dependencies, browsers, binaries and toolchains are external.

# Blueprint 09 · Verified seven-byte register

[Download the replay bundle](Obelisk-Joint-09.zip) · [Report](../REPORT-09.md) · [Proof](../PROOF.md) · [Live gate explorer](../visual/index.html) · [Replay](../REPLAY.md)

**Obelisk-Joint-09.zip** has 6,794,889 bytes. Its SHA-256 is `782484f965c0fff8affaf86dc3faf09f374ce4f0165ed0f81b2cc4aa9ae4f7a1`.

The archive freezes 42 study files at `211bf11e2eea7eaf7bd6438c8b3184c797f7d702`, following `c9dc1010889afe6a0bc97d43276c6b7e5929a6ba` on `research/obelisk-shared-boundary-5d1b7f0-7e7d98cd`. The next commit adds this directory so the archive does not include itself. The source comes from an independent fetch of that research branch.

Check from this directory with

```sh
sha256sum -c SHA256SUMS
python3 -B check.py
```

The offline checker compares all 887 member hashes, 42 study files, 119 archived pins, three source commits, every bound source digest and the actual seven-byte handoffs in both directions. The binary fixture stores nine independent addresses in 63 bytes, little-endian with no per-lane header.

The [full verification](../evidence/verification.log) includes the archived interpreter, two independent native sessions, the emitted-source audit, Rust checks, Lean proofs and browser tests. The [fresh extraction](extracted.log) repeats compilation, saved receipt checks and visual tests without invoking the interpreter again. The historical baseline [from the extracted archive](archive.tsv) also matches the archived 77 programs. Begin with `START.md` inside the ZIP to run the full verification. External tools and third-party caches are listed in the replay guide.

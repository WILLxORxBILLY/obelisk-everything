# Reports 19–22 · History, exterior and actual composition

[Download the tested ZIP](obelisk-history-08bf697f.zip) · [Offline replay log](offline-08bf697f.log) · [Checksums](SHA256SUMS) · [Theorem atlas](../history/ATLAS.md) · [Verification details](../CHECKS.md)

Source [08bf697f](https://github.com/WILLxORxBILLY/obelisk-everything/tree/08bf697fb9e100da44a2c0fb933db342db0f8618/new/observer-composition) includes the new reports, self-contained lab, six static plates, PDF and exact finite data. The ZIP adds the interpreter, locked crates, foundation sources and selected peer evidence. Older release binaries are excluded.

```bash
sha256sum --check SHA256SUMS
unzip obelisk-history-08bf697f.zip
cd obelisk-history
bash REPLAY.sh
```

The first line checks a complete release directory. For a standalone ZIP, the inner replay checks its own manifest before building. See README.txt inside for system prerequisites. Open new/observer-composition/history/index.html for the offline experiments.

The clean extraction used a fresh Cargo home outside Git with offline resolution. The frozen build and the complete 19–22 suite passed, including individual reversals of 168 native judgments, 116 Lean dependency checks, the exact finite audits and the browser suite. The checked archive was unchanged after replay. Every rebuilt file under history matched the source package byte for byte. The source run also verified peer contents against actual Git objects. This release uses the repository stand-in core because the original v8 implementation is absent.

# Reports 14–18 · source release

[Download the tested ZIP](obelisk-realization-6f27cc57.zip) · [Offline replay log](offline-6f27cc57.log) · [Checksums](SHA256SUMS) · [Theorem atlas](../ATLAS.md) · [Build details](../CHECKS.md)

Packaged from [6f27cc57](https://github.com/WILLxORxBILLY/obelisk-everything/tree/6f27cc57d3b09f5fd9d34ca9ecf737280431083a). The release files are omitted from subsequent source exports so bundles cannot embed earlier bundles.

From this directory, verify and extract into a fresh directory on Linux with the prerequisites listed in the build details.

```bash
sha256sum --check SHA256SUMS
unzip obelisk-realization-6f27cc57.zip
cd obelisk-realization
bash REPLAY.sh
```

The independent extraction used an empty Cargo home outside the checkout. The manifest verified before and after the replay. The frozen native build, all component and local checks, and the browser suite exited 0. The four JSON datasets, interactive HTML and PDF compared byte for byte with the committed versions. Only the two source-checkout attestations were absent from the regenerated verifier log. Peer sources in the archive are checked by their saved digests. The source run additionally compared them with Git.

The archive includes the interpreter sources, the repository stand-in core and vendored locked crates. It requires the system toolchain. It does not distribute the missing historical v8 core.

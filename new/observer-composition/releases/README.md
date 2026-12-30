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

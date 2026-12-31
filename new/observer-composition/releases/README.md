# Reports 25–26 · When closure builds a register

[Download ZIP](obelisk-closure-0b402741.zip) · [Clean replay](offline-0b402741.log) · [Checksums](SHA256SUMS) · [Compiler guide](../collapse/ATLAS.md) · [Explorer](../collapse/index.html) · [Plates](../collapse/evidence/plates.pdf)

[First checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/commit/c533c0200e41ebf7f5bde01767d741d8393eced9) · [Frozen source](https://github.com/WILLxORxBILLY/obelisk-everything/commit/0b40274158f061e0a66f0549ac29b57e3e5417fb) · [Scope and tested versions](../CHECKS.md) · [Peer hashes](../collapse/pins.tsv).

```bash
set -eo pipefail
echo "dd954ad05faa8daac49cae51b1a113a86a984608b7fe64598c89afdad9725424  obelisk-closure-0b402741.zip" | sha256sum -c -
unzip -q obelisk-closure-0b402741.zip
cd obelisk-closure
bash REPLAY.sh
sha256sum --check --quiet MANIFEST.sha256
```

The archive has 1,770 manifest entries. The fresh run used an empty Cargo cache, frozen vendored dependencies, the pinned replacement core and no Git checkout. It rebuilt the native interpreter, reran 111 Lean declaration checks and 140 individually reversed native judgments, exercised both packet schedules and regenerated the five plates. The [mathematical scope](../REPORT-26.md) limits internal alphabet optimality to the specified one-recipient architecture. It prices a live register separately from fixed program control and the larger direct profile slots.

Two adjacent results help delimit this release. The [deep pass on line composition](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c6cc3c8352e15f3ea3d9bbd11095f25c86eb1ad4/deep-pass-20261222/open-questions/CONTRACTS.md) explains why generated profiles cannot simply serve as endpoints for the dictionary's `compose`. Our emitted programs sequence two-profile `turn` calls, and their finite order and routing have to be available. The [parallel exclusion study](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ff4b1b757e892e8b05d029b78821357d6f95a962/new/fork-beal/after/pure/REPORT.md) addresses implicit access to disclosed circuits. Here a polynomial pair test assumes a complete, expanded diagram. These adjacent sources are outside the offline proof dependencies.

The immutable export verified against its manifest before and after replay. Of the 87 files under `collapse/`, 86 matched the rebuilt working tree byte for byte, including the HTML, PDF, programs and calculation outputs. The single difference was `evidence/plate-3.png`. Eight pixels in the box x = 30–31, y = 198–233 in its 1190 × 897 raster, at the phase input border, differed by at most one level per RGB channel. The frozen PNG has SHA-256 `5677957800d10262a9bd67e05618378b401f6080e9c01e09929e9ade5c7b6051`. The fresh PNG has SHA-256 `5daf67279beb06fec83df02670c8de8b0de3dfa0e1c78ceeb976546b8a88c232`.

# Reports 23–24 · Operational closure

[Download the tested ZIP](obelisk-operational-2cf9513c.zip) · [Main offline replay](offline-2cf9513c.log) · [Midpoint addendum](MIDPOINT.md) · [Addendum replay](midpoint-81e9bb42.log) · [Checksums](SHA256SUMS) · [Atlas](../operational/ATLAS.md) · [Plates](../operational/evidence/plates.pdf)

[First checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/commit/f472b401b23a4d215fee4782226a3150909f0ac2) · [Frozen source](https://github.com/WILLxORxBILLY/obelisk-everything/commit/2cf9513c127d22413fea3e0cc26b56e9357110b2) · [Scope and prerequisites](../CHECKS.md). The source package has a second, independently checked folder for the [midpoint peer update](https://github.com/WILLxORxBILLY/obelisk-everything/blob/81e9bb429b5c5b5c2dc09a4c27d2414f3c1b7487/new/relational-origin/REPORT-22.md) received after source freeze. It contains the pinned peer inputs, the new affine-width proof, replay script and its own manifest. No Git checkout is needed for either replay.

```bash
set -eo pipefail
echo "9cdecb52277d33d76af1c3d6cddb7218df66cc05d3b4180d40c3d1e93e4c1eaa  obelisk-operational-2cf9513c.zip" | sha256sum -c -
unzip -q obelisk-operational-2cf9513c.zip
cd obelisk-operational
log=$(mktemp)
bash REPLAY.sh 2>&1 | tee "$log"
work=$(awk '/Replaying in/ {print $3; exit}' "$log")
bash midpoint/check.sh "$work/target/debug/obelisk-lang"
```

Open `new/observer-composition/operational/index.html` for the offline explorer. The six mathematical plates are at `new/observer-composition/operational/evidence/plates.pdf`.

The saved main log trims a trailing space on line 295. The main package was extracted outside Git with a new Cargo home and frozen vendored inputs. Its original manifest verified both before and after replay. The final ZIP was extracted again, both manifests verified and the entire main tree compared byte for byte to that tested package. The extra midpoint replay used the interpreter built during the clean run. The interpreter includes the repository stand-in core since the original v8 core was absent.

* The main run checked 210 printed Lean dependencies including 40 new, 399 native judgments in 31 files and every individual verdict reversal. The midpoint addendum checked two additional peer dependencies and 20 reversed native judgments. The printed dependencies count selected statements, not lines of proof. The period bound and other results identified in the atlas are written proofs.
* All regenerated files under `operational` matched the source byte for byte except `evidence/plate-1.png`. Eight pixels at the left border of the first selection control varied by one channel level in the clean browser replay. The six-page PDF, other PNGs, self-contained HTML, code, generated tables and mathematical results matched exactly. The PDF SHA-256 is `40fc4650500c2c914cd556f19cc53edbd0adecca789a1fe766b148c16fef10de`.
* The [source ledger](../operational/pins.tsv) and [peer heads](../operational/heads-final.tsv) define the main replay boundary. Midpoint is a separate receipt. No claim about unrelated later commits is required for these checks.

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

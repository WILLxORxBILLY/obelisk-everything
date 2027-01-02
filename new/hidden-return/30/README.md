# 30 · The hidden carrier

[Article, 37 pages](Report-30.pdf) · [3D atlas](atlas/index.html) · [Seven plates](atlas/Atlas-30.pdf) · [Sources](LEDGER.md) · [Handoff](HANDOFF.md)

![What the same physical detector costs](atlas/07.png)

Report 29's 135 singular differences, eight turn commands and detector 1 persist. Both noisy releases must be correct conditional on every positive history, including repeated questions at one cut. The first command can be a release. The two hardware contracts differ in whether the apparatus receives an external stage selection.

| Service | Addressed stages | Same physical instrument |
|---|---:|---:|
| Six turns with arbitrary private history | 13–50 | 13–100 |
| Six turns, stationary position encoding before the first request | 50 | 50–100 |
| Arbitrary turns and private history, at most two releases | 50 | 70–100 |
| Persistent qubits in the last row | 6 | 7 |

Intervals give bounds. **The general six-turn minimum remains open.** The stationary one-answer price is 35. With two releases, the blind projector of the original signed five-against-five field supplies the 50-level write and all eight reversible updates. The two positive conditional instruments use a calibrated inverse. A single instrument can use a private stage flag. Its continued lower bound uses the effect of an actual intermediate observation.

## Read and test

* [Protocol and result](REPORT-30.md) · [Seven finite exclusions](SHORT.md) · [The positive instrument](CARRIER.md)
* [Optimal stationary memory and continuation](WEYL.md) · [One answer and two false inferences](ONE.md) · [One instrument](UNTAGGED.md)
* [Verification, finite equations and resources](AUDIT.md) · [Exact checks](checks/core.log) · [Independent browser checks](checks/browser.log)

Save the HTML locally and open in a modern browser. Drag the root projection, switch between the two late histories and inspect the charged hits and conditional answers. The calibration tab deliberately permits failed parameters. In Closure, set 6, 2,273, 8,460 or 9,790 turns to compare the proved bounds. The embedded Report 29 uses browser gzip decompression. All display calculations run offline.

## Reproduce

Run from the extracted bundle root with a new absolute scratch directory.

    sha256sum --quiet -c BUNDLE.sha256
    sha256sum --quiet -c SHA256SUMS
    cd 30
    CARGO_NET_OFFLINE=true sh replay.sh /tmp/obelisk-30-run
    python3 checks/orbits.py | diff -u checks/orbits.log -
    cd ..
    sha256sum --quiet -c BUNDLE.sha256

The full ZIP includes studies 01–30, pinned engine sources and Lean inputs. [Tool versions](checks/versions.txt) and system packages are external. Use the locked Cargo dependencies in cache for offline builds, GNU tools, Lean 4.36.0, Node, Pandoc, Latin Modern, TeX Live with XeLaTeX, Poppler, NumPy, Matplotlib, Playwright and system Chromium. Byte-exact rendering assumes the recorded versions. The script rebuilds the preceding core in scratch and all of Report 30. Earlier studies have their own replay scripts.

An independent [orbital check](checks/orbits.py) computes the commutant dimension in 30.35 from the original comparison rows. The 16 disjoint ordered-pair orbit indicators span the stabilizer invariants on the position matrices. Compress each indicator $M$ on both sides by the blind projection $R$. The trace of this orthogonal projection on invariants is the sum of $\langle M,RMR\rangle/\langle M,M\rangle$, exactly three. The same check obtains silent-sum eigenspace sizes 1, 14 and 35 by integer matrix identities.

The archived certifier stops at a missing import. Its failure is tested. Only that import is removed in separate checked copies. Native, formal and mathematical scopes are in [30.27](AUDIT.md). To inspect source blobs in a checkout containing the pinned commits run `python3 checks/pins.py` here. To build the archive at a clean publication commit run `python3 checks/package30.py /tmp/Obelisk-30.zip` from the parent directory.

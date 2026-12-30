# Report 06 · Verified replay bundle

[Download Obelisk-Port-06.zip](Obelisk-Port-06.zip) · [Report](../REPORT-06.md) · [Offline atlas](../visual/index.html) · [Replay commands](../REPLAY.md)

The ZIP freezes the 63 study files at `f4b849b3d07b3265bbde0c6481f0743f56224a65`. The subsequent delivery commit adds this directory so the archive never needs to contain itself. The ZIP has exactly **1,796,956 bytes**. SHA-256 is `4ec03e995e3fc351d769ca9c0ac9f32e2aa3180eba67d56ce33b1b6f1879c7c1`.

Check the archive in this directory with `sha256sum -c SHA256SUMS` and `python3 -B check.py`. The latter tests the ZIP structure, all 695 interior hashes, source snapshot, ordered publication receipt and 119 separately pinned December inputs. The archive carries the preceding Blueprint replay chain and seven peer texts. Archived inputs are copied at their pinned versions and may be absent as loose files in a sparse checkout.

After extraction start with `START.md`. The package includes the raw missing-import diagnostics and the adjusted Lean certificates. The pair support theorem was extended during the final audit. The clean Rust and native rebuild used the same compiler, programs, tests and atlas as the final ZIP. Only the proof text, Python pair routine, corresponding check outputs and snapshot metadata changed between the two extractions. The entire verifier was rerun against the rebuilt evaluator, and the changed pair test was also rerun directly on the final extraction.

[charts.py](charts.py) is a supplemental release check. It independently enumerates every binary affine matrix and translation from dimensions zero through three to a target of at most that dimension. From this directory run

```sh
export CARGO_TARGET_DIR="$(mktemp -d)"
cargo build --release --locked --manifest-path ../Cargo.toml
python3 -B charts.py "$CARGO_TARGET_DIR/release/blueprint-port" | diff -u charts.log -
```

The rebuilt evaluator also matched all 77 original programs (289 judgments) and passed the earlier five-program, 63-judgment bridge suite. See the [native rebuild log](native-rebuild.log). The new pair and erasure controls contribute 16 separate native judgments. The inherited raw import limitation is detailed in the [guide](../REPLAY.md).

The [release result](charts.log) checks decoded target payloads, inverse operation and uniqueness of destination-code/digit pairs. These checks apply to the affine shortcut. Rejection for deficient rank can call for explicit types, as illustrated by the reset example.

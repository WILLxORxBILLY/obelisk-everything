# Learning on one live bank

[Discrete proof](LIFT.md) · [Continuous proof and finite gate](OVERWRITE.md) · [Interactive atlas](atlas.html) · [Plate](plate.pdf) · [Evidence](SOURCE.md) · [For other lanes](HANDOFF.md)

A joint question can look answered while the next intervention is still unpredictable. For the supplied comparison turns, the missing information is exactly three pair-product sums per address class in addition to one public bit. Two sites per class suffice for every combination. Even overlapping buttons allow one restoring experiment with 3k+1 taps and at most 10k commands. The proof handles silent triples and gives the exact rank at each depth.

A separate issue is whether the system can **replace** an earlier answer. In the smooth three-coordinate law the default loop strength fails a sharp overwrite test. An exact finite-drive threshold holds in a specified range even against adaptive pulses. With a stronger coupling and a full-field preparation service the archived discrete update supports repeated XOR at a finite predicted-mean margin.

![Information loss, control threshold, writes and live response margins](plate.png)

### Run the release

Extract Obelisk-Scale-II.zip. In its folder run the following commands with Python 3.12, Lean 4.36, Cargo and Rust 1.90 and a C linker installed.

```sh
sha256sum -c SHA256SUMS --quiet
python -m pip install -r requirements.txt
sh replay.sh
```

Open atlas.html directly. The optional UI checks use Playwright 1.62.0 and /usr/bin/chromium with CHECK_BROWSER=1. The ZIP bundles the Rust interpreter, the repository's v8 compatibility stand-in, vendored Cargo dependencies and the required v3 modules. Once the Python packages and toolchains are present the extracted replay runs offline. In a complete repository checkout the same script uses the pinned branch's archived files. Replay writes into a fresh directory. package.py builds the release from a Git checkout and Cargo cache, excluding the ZIP itself.

The computations are formal and simulated. Their key limits are the supplied addressing and sign meter, the analog error budget and the high price of clamping. Consult SOURCE.md for the precise division between proofs, machine checks and numerical examples.

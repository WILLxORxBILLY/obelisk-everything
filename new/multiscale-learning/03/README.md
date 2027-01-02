# Multiscale Geometry and Learning · III

[Profile theorem](NATIVE.md) · [Quiet repair](REPAIR.md) · [Port certificate](PORTS.md) · [Interactive atlas](atlas.html) · [Plate](plate.pdf) · [Ledger](SOURCE.md) · [Handoff](HANDOFF.md)

**A stored comparison can be moved to any profile direction with at most two turns.** This gives an exact reversible exchange of two previously unknown relationships. The writer takes back the old answer. A separate test of the archived six-port model removes full-field feedback and replaces the ideal mean read with noisy one-bit taps.

The surprising part of the read is the interval after the probe has pushed the receiver across zero. The two intact relationships restore the negative sign during quiet. A stronger probe can destroy the answer. The quiet law admits an exact basin theorem. The finite-step experiment has its own interval proof with nonzero field residue.

![Quiet repair, disturbance, sampled paths and error bounds](plate.png)

### Reproduce

Extract Obelisk-Scale-III.zip. From the extracted directory, with Python 3.12, Lean 4.36.0, Cargo and Rust 1.90 and a C linker, run

```sh
sha256sum -c SHA256SUMS --quiet
python -m pip install -r requirements.txt
sh replay.sh
```

Use CHECK_BROWSER=1 for optional Playwright 1.62.0 tests with /usr/bin/chromium. Open atlas.html directly. The release contains the historical Rust interpreter, repository compatibility core, Cargo vendor tree, v3 modules, matrices, tests and plots. Offline replay requires the Python packages and toolchains already installed. Fresh outputs go into a replay directory. package.py assembles the ZIP from the pinned Git tree and a populated Cargo cache.

The proof is for the stated mathematical model. The simulated device needs accurate pulses, a clock, a phase reference and fresh measured noise. Signal generation and an observation port are separate assumptions from F18. No laboratory device or learning benchmark is claimed.

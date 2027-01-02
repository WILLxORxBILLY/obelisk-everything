# Multiscale Geometry and Learning · V

[Charge proof](CHARGE.md) · [Original rates](FIELD.md) · [Exact scale cost](SCALE.md) · [Offline atlas](atlas.html) · [Plate](plate.pdf) · [Evidence](SOURCE.md) · [Handoff](HANDOFF.md)

**A circuit can write the control product, update the target and recover it using only stored charge after initialization.** Coast.cir uses 110 nMOS transistors, resistors and capacitors. It has no source waveform, behavioral comparator, click generator or software controller. The command order is prepared in RC discharges. In all 24 simulated cases the controls had decayed before the target was admitted and the target had decayed before the inverse was enabled.

**A second circuit accepts a genuinely later target.** Return.cir uses 104 transistors and finite-impedance external commands. With inputs withdrawn it regenerates each erased contact from the other two. Removing two together creates a provable ambiguity.

**The original 18-mode equations also admit moderate rates.** An interval argument restores damping 6 and coupling 1, down from 720000 and 120000. This uses a strong carrier drive and a finite reciprocal load on the receiver. The transistor network realizes the decoded comparison task on another state space. It does not reproduce the field's analog trajectory.

**One extra retained comparison reduces the required signed rules.** On m arms the count falls from 32 binom(m,2) to the optimum 12m under the stated linear-contact service. The six-terminal implementation trades longer settling for less energy and fewer devices.

![Stored charge, repair, original field rates and measured circuit tradeoff](plate.png)

### Reproduce

Extract Obelisk-Scale-V.zip. Use Python 3.12, Rust and Cargo 1.90, a C linker, Lean 4.36.0 and ngspice 44.2. Install the Python dependencies once. Run from the extracted top directory.

~~~sh
sha256sum -c SHA256SUMS --quiet
python -m pip install -r requirements.txt
sh replay.sh
~~~

The release contains historical source, the compatibility core, vendored Rust dependencies, v3 modules, matrices, circuits and outputs. It does not include the toolchains or installed Python environment. The replay builds in a fresh directory, uses Cargo offline inside the distribution and prints the output path. Set CHECK_BROWSER=1 with Playwright and /usr/bin/chromium for the interactive tests. Open atlas.html locally. package.py builds the distribution in a checkout containing the pinned historical objects and populated Cargo cache.

For a short independent check of the source-free deck, run ngspice -n -b Coast.cir in a scratch directory. Its test.dat contains time, the assertion rails in order n0 n1 d0 d1 r0 r1, the six opposite nodes, the ten capacitor leads, the two target lines, rail and tank. The supplied example starts with 110. Its final high rails are n1, d1 and r0. The simulator writes a time series. No file is read back by the circuit.

This is proof and simulation. Initialization, tolerance and leakage budgets, supply energy, monotone release windows and continuing dynamics are explicit. Real parts have not been measured. No perpetual operation or learning advantage is claimed.

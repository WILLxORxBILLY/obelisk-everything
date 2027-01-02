# Multiscale Geometry and Learning · IV

[Theorem and proof](THEOREM.md) · [Counts and lower bounds](EVENTS.md) · [Atlas](atlas.html) · [Plate](plate.pdf) · [Evidence ledger](SOURCE.md) · [Handoff](HANDOFF.md)

**Write the product of two controls. Disconnect both. Later, update a fresh target. Disconnect it too. Recover that target using just the two stored answers.**

This works for all eight triples in a three-cell continuous circuit simulation. The mathematical construction tolerates arbitrary extension of the storage intervals. Even replacement of the entire fast field during storage leaves the delayed answer recoverable. The lasting distinction is a signed relationship in the slow coordinates. A parity-only history loses it.

One cell implements either parity or NOR depending on port wiring. Two independent currents and a fixed competing drive supply the missing nonlinearity for the native turn. There is no full-field clamp. A separate counter experiment uses only ordered detector labels, including for deciding when to start voting. The historical interpreter supplies the comparison specification and the counter transition table. The dynamical model, calibrated drivers, arrival process and wiring are additional assumptions.

![Electrical turn, reflection, detector marks and error bounds](plate.png)

## Reproduce

Extract Obelisk-Scale-IV.zip and run from its top directory. The tested environment has Python 3.12.14, Lean 4.36.0, Cargo and Rust 1.90.0, a C linker and ngspice 44.2 on PATH. Install the Python packages once. The extracted replay uses vendored Rust dependencies.

~~~sh
sha256sum -c SHA256SUMS --quiet
python -m pip install -r requirements.txt
sh replay.sh
~~~

Use CHECK_BROWSER=1 for the optional Playwright test with /usr/bin/chromium. The atlas works directly as an offline file. The proof check alone requires matrices.json, python-flint and python certify.py. For the complete experiment the replay creates a fresh working directory and compares all recorded outputs, with numerical tolerances described in SOURCE.md. package.py reconstructs the distribution from a Git checkout with the historical objects and Cargo cache. It does not bundle Python, ngspice, Rust, Lean or the browser.

Inspect Gap.cir for delayed reuse, Turn.cir for the continuously wired computation and Memory.cir for the single-device transient. The ngspice decks use ideal controlled sources. Neither the formal proof nor a simulated transient establishes laboratory realization, prediction improvement, a universal scale law or a resource advantage.

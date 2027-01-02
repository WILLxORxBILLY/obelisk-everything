# Multiscale Geometry and Learning

[Theorem and proofs](THEOREM.md) · [Evidence ledger](SOURCE.md) · [Handoff](HANDOFF.md) · [Downloadable atlas](atlas.html) · [Vector plate](plate.pdf)

One shared comparison can need **five bits** of predictive memory when two groups of three move separately. Merge their controls and three bits suffice. The lost two bits cannot be reconstructed at a later split from the parent alone. The six-port example makes a past comparison change an actual mathematical coupling even at equal field return.

![Comparison scales, loss, moving frame and controls](plate.png)

### Reproduce

Download Multiscale-Geometry-and-Learning.zip and extract it. Open atlas.html locally in a browser. In the extracted directory verify with `sha256sum -c SHA256SUMS` and run `sh replay.sh`. The script uses a fresh replay.* folder. It never builds in an archived path. A full checkout may also run the script here, using locked Cargo dependencies from its cache or registry. For a sparse checkout use the ZIP.

Tested with Lean 4.36.0 (Std only), Rust and Cargo 1.90.0, a C linker, Python 3.12.14 and the versions in requirements.txt. The archive includes only the necessary research sources plus Cargo vendor dependencies. Python packages, browser and toolchains must already be installed for offline replay. Set `CHECK_BROWSER=1` for the optional Playwright 1.62.0 checks with /usr/bin/chromium. Charts and tables are self-contained. The UI test loads the HTML string in memory. The generated PDF is a one-page plate.

* **finite.py** derives the transition table from grade transvections and checks a separate XOR implementation against every state and edge. Moore refinement begins with the joint reply alone. [finite.json](finite.json) records eight layouts. Scale.obl uses the unchanged historical Rust language evaluator with the documented Dec24 stand-in for missing v8 Space and receipt. The two-argument turn uses Space.turn. The three-argument graph turn computes directly in engine.rs. Both routes are compared with independent dense grade arithmetic, including all graph rows. 1,527 assignments, 96 matched judgments including one refutation, plus a deliberately rejected false proof. This is a compiled algebraic replay. Repeated SSA expressions on E model separately prepared instances. Group delivery, scheduling, simultaneous physical copies and actuators are not built by the language.
* **Scale.lean** proves one-step correspondence, merge compatibility, involution, two-probe separation given the present bit, fold and arbitrary-word transport on a block. [lean.log](lean.log) prints axiom dependencies. No sorry. Only propext occurs in the printed list for words. General counts, optimality, geometry and error estimates are written proofs.
* **audit.py** uses star permutations for the closed schedule and overlapping masks, verifies binary-encoder loss and explicit threshold rows, and checks delayed field ranks. **geometry.py** imports pinned v3 code, replays its archived protocol and evaluates the distinct controlled shears and rotating-frame bound. [geometry.json](geometry.json) lists L2, L3 and dynamism in that order. Numerical controls are not physical experiments.
* **plate.py** renders the plate and injects checked JSON into atlas.in. Plot B assumes uniform codes, full blocks and uniformly chosen character tests. **browser_test.py** exercises three widths, a round trip, the counterexample and controls. [verification.log](verification.log) records the checkout run with the temporary directory normalized. Discrete outputs are checked bytewise, geometry within absolute or relative 1e−7.

The ZIP omits itself and contains a hash manifest. Run `python package.py` in this branch's checkout with Cargo available to regenerate it. No edits to protected trees or CI are needed.

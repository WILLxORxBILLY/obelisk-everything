# Reproduction

Download [the portable ZIP](release/Obelisk-Correspondences-25.zip), compare SHA-256 against [the release digest](release/SHA256SUMS), and extract into an empty directory. Inside Obelisk-25 run

~~~sh
python -IB replay.py
~~~

Python 3.12.14, standard library only. Leave assertions enabled. This verifies SHA256SUMS, regenerates the HTML, checks SVG structure and PDF header, independently constructs the finite forms, checks the exhaustive searches and regenerates both .obl inputs. Skipped external checks are explicit. To reproduce the archive run python -IB pack.py in the unchanged extracted folder. GitHub cannot run the HTML inline. Open the extracted atlas.html in a browser with JavaScript enabled. It uses no remote dependencies.

For full replay export absolute paths for the following variables.

* REPO is the obelisk-everything repository with all 281 objects and corresponding Git histories in inputs.tsv. V6 contains the original THEORY.md and OPEN.md at [5ef91bb9](https://github.com/WILLxORxBILLY/obelisk-v6/tree/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89).
* OBELISK is the d92abba4 Rust reader. To build from the checked source trees and locked dependencies, use bash native-build.sh /fresh/absolute/directory "$REPO" and take the printed executable path. It uses the historical numerical core stand-in. LEAN is the Lean 4.24.0 executable.
* PAPERS optionally holds two prior PDFs named by unversioned arXiv ID with .pdf extension. Exact version and hash are listed in prior.tsv. For 0511178 use quant-ph/0511178v1. No redistribution is needed.

~~~sh
python -IB replay.py
python -IB native.py --run
"$LEAN" --trust=0 -DwarningAsError=true Six.lean
python -IB browser.py
~~~

Use the original Bravyi PDF from https://arxiv.org/pdf/quant-ph/0511178v1 and the Navascués PDF from https://arxiv.org/pdf/1710.02470v4. The portable run does not access the network.

The separate browser pass requires Python Playwright and Chromium (tested with 156.0.8078.79). It exercises all 56 live/history choices, 102 spectra including wrong order, rank and retry controls at two widths. To regenerate figures on a scratch copy run python -IB display.py then python -IB browser.py --write. PDF timestamps may differ. The archive includes the original rendered bytes.

## Scope of checks

* rank.py independently expands generic two-letter matrix words, computes binary ranks, enumerates affine supports at five and six, verifies all 242 signed coefficient buckets in the six-letter identity over integers, and computes the qutrit bound using diagonal specialization. The two qubit ranks at the threshold are 30 and 53. The qutrit ranks are 256 and 506. The latter lower bound uses all 63 nonzero kernel weights. The ranks are executable certificates outside Lean.
* walsh.py checks all seven selection rules on the original pair, elementary controls and 2,048 seeded exact quaternion pairs, a wrong order in two places, the qutrit failure, probability and cost. All successful word products have a common phase and denominator. The checked reset amplitude has magnitude 64/125. Probabilities use rational arithmetic.
* physical.py compares cleared Gaussian-integer amplitudes for crossing signs, inverse flips, block repair, all 16 join tags on all four occupation pairs and the full 64-column data read. It reruns inject.py for 1,152 signed basis and measurement cases. A wrong exchange or correction record is a negative control.
* native.py derives two grade/sign fixtures for 197 with seven live/probe settings and the source twin. It checks input hashes. The d92abba4 Rust reader must exit 0 with all 41 judgments passed for each and 2 for each mutated program with only index 16 or 22 failed (zero-based). A deliberate source or projection collision is reversed in those controls.
* Six.lean checks the alternating matrix products and scalar reset over arbitrary commutative rings, a numerical weight exclusion given the kernel weights, and a general force collision. The four printed axiom reports contain only the standard propext, Classical.choice and Quot.sound dependencies or none. No custom axioms or sorry. The algebraic relations are formal. Physical contracts, the stabilizer reduction, rank certificates and stochastic argument are written mathematics and executable checks.

The native and Lean checks are distinct. Both concern the specified model. No hardware or provider was contacted. See release/Verified.md in the repository for the packaging receipt.

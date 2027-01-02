# Reproduction

Download [the portable ZIP](release/Obelisk-Correspondences-23.zip), compare SHA-256 against [the release digest](release/SHA256SUMS), and extract into an empty directory. Inside Obelisk-23 run

~~~sh
python -IB replay.py
~~~

Python 3.12.14, standard library only. Leave assertions enabled. This verifies SHA256SUMS, regenerates the HTML, checks SVG structure and PDF header, independently constructs the finite forms, checks the exhaustive searches and regenerates both .obl inputs. Skipped external checks are explicit. To reproduce the archive run python -IB pack.py in the unchanged extracted folder. GitHub cannot run the HTML inline. Open the extracted atlas.html in a browser with JavaScript enabled. It uses no remote dependencies.

For full replay export absolute paths for the following variables.

* REPO is the obelisk-everything repository with all 239 objects and corresponding Git histories in inputs.tsv. V6 contains the original THEORY.md and OPEN.md at [5ef91bb9](https://github.com/WILLxORxBILLY/obelisk-v6/tree/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89).
* OBELISK is the d92abba4 Rust reader. To build from the checked source trees and locked dependencies, use bash native-build.sh /fresh/absolute/directory "$REPO" and take the printed executable path. It uses the historical numerical core stand-in. LEAN is the Lean 4.24.0 executable.
* PAPERS optionally holds four prior PDFs named by unversioned arXiv ID with .pdf extension. Exact version and hash are listed in prior.tsv. Download from https://arxiv.org/pdf/ followed by each versioned ID. No redistribution is required.

~~~sh
python -IB replay.py
python -IB native.py --run
"$LEAN" --trust=0 -DwarningAsError=true Bridge.lean
python -IB browser.py
~~~

The separate browser pass requires Python Playwright and a Chromium executable (tested with 156.0.8078.79). It checks the offline atlas against all 15,876 signed paths and costs, two widths, support changes, phase and witness controls. To regenerate the visual assets run python -IB display.py then python -IB browser.py --write on a scratch copy. PDF timestamps can change. The checked PDF is included as bytes.

The Rust reader is expected to return exit 0 for both genuine programs, each with 14 judgments. Inverting the coverage claim must return 2 with only zero-based index 8 failed in each. Each reader receipt's input hash is checked against the exact supplied bytes. Lean checks five declarations, no sorry or custom axioms. Two report propext only. The three general logical lemmas are axiom-free. Neither the finite searches nor the general mathematical proofs have been fully formalized. No test exercises actual lattice hardware.

The exact signed search appears in compile23.txt. The injection tests compare every cleared integer coefficient on all active basis inputs for both orientations. They include 1,152 basis and measurement combinations and reject the flipped correction record in all cases. The scalar controls in witness.py include ordinary floating-point evaluations of the statistical design. The general missing-endpoint trace proof, nullity theorem and statistical arguments are written mathematics. Lean checks the table signs, both finite costs, the abstract cancellative echo, retained input and the indistinguishable-world obstruction. The four supplied dependencies derived from Papers 22 include standalone control.py and surface.py. Their older main routines can be run separately. For this pass the replay uses their definitions through setup22.py.

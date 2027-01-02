# Reproduction

Download [the portable ZIP](release/Obelisk-Correspondences-22.zip), compare SHA-256 against [the release digest](release/SHA256SUMS), and extract into an empty directory. Inside Obelisk-22 run

~~~sh
python -IB replay.py
~~~

Python 3.12.14, standard library only. Leave assertions enabled. This verifies SHA256SUMS, regenerates the HTML, checks SVG structure and PDF header, independently constructs the finite forms, checks the exhaustive searches and regenerates both .obl inputs. Skipped external checks are explicit. To reproduce the archive run python -IB pack.py in the unchanged extracted folder. GitHub cannot run the HTML inline. Open the extracted atlas.html in a browser with JavaScript enabled. It uses no remote dependencies.

For full replay export absolute paths for the following variables.

* REPO is the obelisk-everything repository with all 213 objects and corresponding Git histories in inputs.tsv. V6 contains the original THEORY.md and OPEN.md at [5ef91bb9](https://github.com/WILLxORxBILLY/obelisk-v6/tree/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89).
* OBELISK is the d92abba4 Rust reader. To build from the checked source trees and locked dependencies, use bash native-build.sh /fresh/absolute/directory "$REPO" and take the printed executable path. It uses the historical numerical core stand-in. LEAN is the Lean 4.24.0 executable.
* PAPERS holds the original PDFs and TeX archives. From an empty destination path run bash fetch.sh /path/to/new/folder and set PAPERS to the resulting folder. Upstream availability and byte stability are external. Poppler 25.03.0 was used for page digests. For extraction version differences use python -IB sources.py "$PAPERS" --bytes-only to compare archives, members and PDFs without comparing layout digests. No article files are redistributed.

~~~sh
python -IB replay.py
python -IB native.py --run
"$LEAN" --trust=0 -DwarningAsError=true Bridge.lean
python -IB browser.py
~~~

The separate browser pass requires Python Playwright and a Chromium executable (tested with 156.0.8078.79). It checks the offline atlas against all 19,845 paths, two widths, support changes and metric controls. To regenerate the visual assets run python -IB display.py then python -IB browser.py --write on a scratch copy. PDF timestamps can change. The checked PDF is included as bytes.

The Rust reader is expected to return exit 0 for both genuine programs, each with 21 judgments. Inverting the coverage claim must return 2 with only zero-based index 8 failed in each. Each reader receipt's input hash is checked against the exact supplied bytes. Lean checks five declarations, no sorry or custom axioms. Four report propext only, the split has no dependencies on axioms. Neither the finite searches nor the general mathematical proofs have been fully formalized. No test exercises actual lattice hardware.

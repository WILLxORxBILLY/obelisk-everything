# Reproduction

Download [the portable ZIP](release/Obelisk-Correspondences-24.zip), compare SHA-256 against [the release digest](release/SHA256SUMS), and extract into an empty directory. Inside Obelisk-24 run

~~~sh
python -IB replay.py
~~~

Python 3.12.14, standard library only. Leave assertions enabled. This verifies SHA256SUMS, regenerates the HTML, checks SVG structure and PDF header, independently constructs the finite forms, checks the exhaustive searches and regenerates both .obl inputs. Skipped external checks are explicit. To reproduce the archive run python -IB pack.py in the unchanged extracted folder. GitHub cannot run the HTML inline. Open the extracted atlas.html in a browser with JavaScript enabled. It uses no remote dependencies.

For full replay export absolute paths for the following variables.

* REPO is the obelisk-everything repository with all 258 objects and corresponding Git histories in inputs.tsv. V6 contains the original THEORY.md and OPEN.md at [5ef91bb9](https://github.com/WILLxORxBILLY/obelisk-v6/tree/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89).
* OBELISK is the d92abba4 Rust reader. To build from the checked source trees and locked dependencies, use bash native-build.sh /fresh/absolute/directory "$REPO" and take the printed executable path. It uses the historical numerical core stand-in. LEAN is the Lean 4.24.0 executable.
* PAPERS optionally holds four prior PDFs named by unversioned arXiv ID with .pdf extension. Exact version and hash are listed in prior.tsv. For 0511178 use quant-ph/0511178v1. For the other three use the versioned identifiers in prior.tsv. No redistribution is needed.

~~~sh
python -IB replay.py
python -IB native.py --run
"$LEAN" --trust=0 -DwarningAsError=true Supply.lean
python -IB browser.py
~~~

The separate browser pass requires Playwright for Python and Chromium. It checks all 510 tree transcripts, omission of a comparison, distinct visibilities, recurrence and prices at two viewport widths. To regenerate the visual assets in a scratch copy run python -IB display.py then python -IB browser.py --write. The PDF can acquire a new timestamp. The supplied static bytes are pinned.

The Rust reader must exit 0 for each genuine 30-judgment input. The two mutations per input must exit 2 with exactly index 16 or 22 failing, zero-based. The receipt hash must match the input. The chart model and expected columns are supplied by native.py. The reader checks grade profiles. The independent ordered signs and inverse paths are checked in sign.py using words.tsv.

Supply.lean prints axiom dependencies for nine results. Five.separate proves separation up to sign for the two reduced matrices with arbitrary word tails. Other declarations check the contraction and converse arithmetic, local and panel inequalities, commuting hidden actions, relative bits and the fibre obstruction. No sorry or custom axioms. The quantum model, spectral arguments, sampling proof, support-code representation and physical conclusions remain written mathematics.

The portable controls cover the following.

* factory and inject check every transcript through 18 modes in four phase conventions, 256 phase tables, and 1,152 active-basis injection cases including wrong-record controls.
* shorten checks all 256 local support sets, 3,920 sampled networks including extra shortened words, and transversal controls. The samples supplement the all-size proof.
* return_test checks permutation periods through D=6, 147,456 monomial pairs, 1,391,038 reserve inequalities, a fixed-cutoff selection trap and the private history count. echo checks 32,766 positive words and exact rational crossing errors at seven depths. Display rounding has no role in the inequalities.
* panel enumerates the full admissible menu and checks the deletion collisions. sign verifies explicit path certificates. Search for a shorter library path is outside the replay. The factory construction avoids that library.

All external paths are optional for the portable run. None of the verification runs actuates a physical detector.

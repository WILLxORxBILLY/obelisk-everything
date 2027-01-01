# 26 · One irrational ceiling

[25-page report](Report-26.pdf) · [Interactive atlas](atlas/index.html) · [Six mathematical plates](atlas/Atlas-26.pdf) · [Proof ledger](LEDGER.md) · [Report 25](../25/README.md)

**Theorem.** Finite rational quantum attainment and finite rational classical attainment are equivalent for the two-wait minimax problem. Either one is equivalent to expressing the midpoint $m$ by an exponentially decaying rational matrix series evaluated on the prefixes of the lower mechanical word $L$.

![The rational series criterion](atlas/01.png)

The equivalence is proved in both directions. Whether this specific $m$ admits the series, and therefore the exact minimum rational attainment dimension, remains open. Both rational classes have infimum $C/16$ at every dimension at least two. A rank-two product on a Fibonacci factor rules out attainment in either class even at large dimension. The late maximum must be transcendental. A rational control in §26.18 exhibits a different transcendental maximum at exactly the same history.

[Problem and results](REPORT-26.md) · [Extract from any finite optimum](EXTRACTION.md) · [Compile from a scalar witness](SYNTHESIS.md) · [Rank and arithmetic obstructions](OBSTRUCTIONS.md) · [Checks and interpretation](AUDIT.md)

## Explore

Open [the HTML](atlas/index.html) in a browser with DecompressionStream support. All data and the previous viewer are embedded. Select the same prefix across views, edit from the selected cut, play it or export the trajectory. The 48-letter display cap is a UI choice. The proof has no cap. The controls share the issued word. Their private dynamics differ.

| View | Try | Static exports |
|---|---|---|
| Rank test | Vary both ranks independently. Check which cases the proof covers. | [PNG](atlas/01.png) · [SVG](atlas/01.svg) |
| First disagreement | Compare the extreme suffix with one changed letter and inspect the integer gaps. | [Slopes](atlas/02.png) · [SVG](atlas/02.svg) · [Score](atlas/03.png) · [SVG](atlas/03.svg) |
| 3D phase | Rotate the density cone. Play A waits and insert a B to conjugate the phase. | [PNG](atlas/04.png) · [SVG](atlas/04.svg) |
| Precision | Change the cap on the constant spent read. | [PNG](atlas/05.png) · [SVG](atlas/05.svg) |
| Smoothing | Compare conditioning on a different answer with issuing a move, a refused wait and a repair. | [PNG](atlas/06.png) · [SVG](atlas/06.svg) |

[Results](data/results.json) · [Slope certificates](data/slope.csv) · [Word samples](data/words.csv) · [Precision](data/calibration.csv) · [Phase](data/phase.csv) · [Sign](data/sign.csv)

## Replay

From the extracted Obelisk-26 directory, with a fresh absolute scratch path, run

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 26
CARGO_NET_OFFLINE=true sh replay.sh "$PWD/../../fresh-26"
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

[Replay](replay.sh) rebuilds the pinned engine, runs the previous core on scratch copies, checks the new [Python](ceiling.py), [independent audit](checks/independent.py), [Rust](checks/audit.rs), [Lean](proof/Score.lean) and [native](native) evidence, rebuilds both PDFs and exercises the HTML with offline Chromium. It verifies file hashes again. [Core log](checks/core.log) · [Browser log](checks/browser.log) · [Lean inventory](proof/Score.log). Raw certification encounters the historical missing StandardComplexity import. Both the raw and one-import-adapted evidence are preserved.

The fast arithmetic replay is `python3 ceiling.py && python3 checks/independent.py`. In a Git checkout containing the listed commits, run `python3 checks/pins.py` to verify source objects. In the parent study directory, `python3 checks/package26.py /absolute/output.zip` recreates the bundle from tracked files.

Build environment follows [Report 25](../25/README.md). External requirements include Lean 4.36.0, Rust and locked Cargo cache, Python 3.12 with [pinned packages](../requirements.txt), Node, Chromium, Pandoc, XeLaTeX, Latin Modern and Poppler. Byte comparisons depend on matching versions and paths. The ZIP contains the study through 26 and the required project source inputs. It excludes external compilers, caches and fonts.

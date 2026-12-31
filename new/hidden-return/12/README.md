# Hidden return 12 · The arithmetic of three probes

[Report · 23 pages](Report-12.pdf) · [Article](REPORT-12.md) · [Offline atlas](atlas/index.html) · [Seven plates](atlas/Atlas-12.pdf) · [Ledger](LEDGER.md) · [Series](../README.md)

**General decidability remains open.** There are two new complete decisions on restricted ranges. [Appendix A](SECTOR.md) proves a sharp common period of 24 over a full-dimensional sector of 35678. [Appendix B](RECIPROCAL.md) classifies an entire parabolic boundary of 34678 with a sharp repeat interval and a parity-dependent minimum order. On fifteen of the nineteen masks left from Report 10, no single finite period works for all feasible rational inputs. That fact is consistent with a computable cutoff depending on the input.

## Run the exact decisions

Use the 12 directory and supply fractions as strings. These examples use only Python's standard library. The numerical examples and tables are part of the replay package.

~~~sh
python3 sector.py '["1/19","1/19","3/19","-9/19",null,"-9/19","-11/19","7/19","9/19",null]'
python3 boundary.py '["3/25","1/25","11/25","1/5","-11/25","-11/25","-1/5","13/25"]'
python3 density.py 2/11
python3 density.py 1/6 --expand
~~~

* [sector.py](sector.py) expects ten positions AC, AB, CB, BB′, AA′, CC′, AB′, CB′, BA′, BC′. Use null for an omitted entry. The first example is plan 22. Its weight groups contain conditional mixtures of A,C,B words. The sign and phase choices are uniform. The procedure decides the sector on 35678 and its images. A cut with missing entries removed only rejects when their coefficients vanish.
* [boundary.py](boundary.py) takes exactly eight entries AC, AB, CB, BB′, AA′, AB′, CB′, BA′. The second example is the maximum-repeat endpoint for $p=5$ and $b=1/25$. The whole equality test includes arbitrary skew and repeat rate. [drift.py](drift.py) supplies the minimum-repeat construction. [density.py](density.py) takes only the rate, on the centered curve with minimum repeats. A plan lists a row weight and the words A,C,B. The extra columns of a plan are actual realized moments.
* A status starting with **outside** is inconclusive. In particular, the 82 tests alone accept the [lag-five counterexample](checks/exclude.py) beyond their decision range. None of these programs purports to decide arbitrary inputs.

## Visual index

Open the downloaded HTML directly in a browser. It has no network dependencies. Set a rate, threshold, plan or comparison and advance the time cursor. Each lower diagnostic conditions on the selected row, an initial phase and the indicated sign experiment. Backward playback changes the viewed date. The graph distinguishes the legal wait from smoothing. The bit chart uses [04's signed geometry](../04/paths.py). No embedding of the whole feasibility region or motion law is assumed.

| New interactive study | Suggested comparison | Static plate and data |
|---|---|---|
| Reciprocal rates | Compare periods five and twelve at neighboring denominators. | [PNG](atlas/01.png) · [SVG](atlas/01.svg) · [Rows](data/density.json) |
| Forbidden gaps | Select 2/11 and 1/5. The rejected target uses a labeled reference word. | [PNG](atlas/02.png) · [SVG](atlas/02.svg) · [Cuts](data/gaps.json) |
| Skew and parity | At scaled skew one switch from 1/5 to 1/6. | [Cases](data/drift.json) · [Parity proof](proof/Skew.lean) |
| Repeat interval | Follow aligned and opposed ranks at a fixed rate. | [PNG](atlas/07.png) · [SVG](atlas/07.svg) · [Rows](data/boundary.json) |
| 82 inequalities | Follow the components of plans 22 and 24. | [PNG](atlas/04.png) · [SVG](atlas/04.svg) · [Vertices](data/expanded.json) |
| Why 24? | Compare three separate constructions after 12 and 24 waits. | [PNG](atlas/05.png) · [SVG](atlas/05.svg) · [Exclusion](data/twelve.json) |
| Beyond the test | Compare a lag-five negative and a rejection inside the range. | [Targets](data/examples.json) · [Charges](data/poly.json) |
| Resource comparison | Compare point counts with the effect of dilution. | [PNG](atlas/03.png) · [SVG](atlas/03.svg) · [Filler](data/filler.json) |
| Updated 19 menus | The old index now includes all fifteen known unbounded masks. | [PNG](atlas/06.png) · [SVG](atlas/06.svg) · [Mask actions](../11/data/coverage.json) |

[Atlas builder](build.py) · [Animation](panels.js) · [Exact paths](data/paths.json) · [Path generator](experiments.py) · [Plates](plates.py) · [Browser checks](checks/browser.py)

## Replay

Start in the extracted Obelisk-12 directory. The scratch path must be fresh, absolute and outside the archive.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 12
sha256sum --quiet -c SHA256SUMS
sh replay.sh "$PWD/../../fresh-12"
sha256sum --quiet -c SHA256SUMS
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

[Packaging](../checks/package12.py) includes the pinned engine, Lean dependencies and Blueprint sources. The [replay](replay.sh) rebuilds the dependencies, checks earlier computations in copies and runs the [core](checks/exact.sh), [overlap checks](checks/overlap.sh), browser and two PDF builds. A missing historical import affects native certification. The raw failed output and separately checked copies are both included. See [the ledger](LEDGER.md).

Tested on Linux, Python 3.12.14 with [pinned packages](../requirements.txt), Chromium 156 on PATH, Lean 4.36.0, Rust and Cargo 1.91.1 with locked crates, Pandoc, XeLaTeX with [print settings](checks/report.sh), Poppler and standard shell tools. Cached crates allow CARGO_NET_OFFLINE=true. Tool versions, font files and absolute Lean installation paths can affect regenerated bytes.

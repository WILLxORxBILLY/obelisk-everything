# Hidden return 08 · Where does a computation begin?

[17-page report](Report-08.pdf) · [Article](REPORT-08.md) · [Full proof](REDUCTION.md) · [Offline atlas](atlas/index.html) · [Five plates](atlas/Atlas-08.pdf) · [Evidence](LEDGER.md) · [Series](../README.md)

**Finite realization is recursively enumerable complete even at a single recurrent entrance with fixed probe names and a fixed guard.** A single positive delay can have its own comparison menu. Two marginally fair signs are released with a real undo between them. Every finite horizon in the reduction admits an exact finite realization. No computable depth bound for the [flat window test](../07/transport.py) exists even given all rational probabilities.

The decision problem asks whether *some* finite device works for all admitted scripts. Each run uses its initial point throughout, with no external clock or fresh preparation. Undecidability applies when private finite plans are unbounded. A supplied device budget still gives a finite test.

## Explore the atlas

Download the [self-contained HTML](atlas/index.html) and open it locally. Change experiment and rule, play forward, reverse, step, or drag the time cursor. The diagnostic, path, posterior, uncertainty and costs use that selection. A private event is visible here for inspection. The interface itself never releases a third answer. Reverse playback follows conditional probabilities under the stated law. Only declared commands act on a point.

1. **Private start** selects a row in the compiled four-phase device. Mark date one and visit dates two and three. The underlying joint masses are 1/288 and 1/576. At each date the average normalized value stays 15/32. The first legal menu is unchanged.
2. **Early exit** compares the true decrement and a proposed split. For count four, step from date three to four. The endpoint drops below zero. The negative transported score already diagnosed the impossibility at date one. The lower graph follows a threshold on a common uniform coordinate.
3. **Fixed input** follows two residues. The lower trajectory conditions the second initial residue to zero for display. All cross comparisons average over both. For input 1/8, the bare private constraints force order eight and 64 seeds. Remove balance or the cross comparison to see two distinct failures.
4. **Reset** compares the legal halt to premature wraps. The elapsed event mass is expressed in logical units. The seed bound counts the pre-return columns and a point outside their union.
5. The [22 earlier experiments](../07/README.md) include the delayed read, odd ring, pulse, private stop and fault controls. The rotatable 3D view uses the earlier signed compression identity. Only the displayed binary diagnostic and its conditional variance have this interpretation. No isometric embedding of the word law or computation is assumed.

## Read the sources

| Plate | Files | Evidence |
|---|---|---|
| 01 · Private start | [PNG](atlas/01.png) · [SVG](atlas/01.svg) | [Joint table](data/sync.json) · [Machine equations](data/linear.json) · [Compiler](device.py) |
| 02 · Exit delay | [PNG](atlas/02.png) · [SVG](atlas/02.svg) | [Exact trajectories](data/drain.json) · [Scores](proof/Drain.lean) · [Simulation](proof/Simulation.lean) |
| 03 · Input rigidity | [PNG](atlas/03.png) · [SVG](atlas/03.svg) | [Residues and controls](data/frequency.json) · [Moments](proof/Frequency.lean) · [Order and supports](data/order.json) |
| 04 · Elapsed mass | [PNG](atlas/04.png) · [SVG](atlas/04.svg) | [Prefix laws](data/age.json) · [Bounds](proof/Order.lean) |
| 05 · Decision boundary | [PNG](atlas/05.png) · [SVG](atlas/05.svg) | [Positive side](../06/REPORT-06.md) · [Negative side](REDUCTION.md) · [Example guard](data/guard.json) |

[Static builder](plates.py) · [Atlas builder](build.py) · [Panels](panels.js) · [Exact paths](data/paths.json) · [Controls](experiments.py) · [Offline browser checks](checks/browser.py)

In [linear.json](data/linear.json) each row contains two lists of coefficient and variable pairs plus an inequality flag. An @ prefix refers to the next column. Variable one denotes a 1/36 conditional unit. In [guard.json](data/guard.json) the entries are first name, delay code, second name and ternary agreement probability. An empty code means zero, 1 means the neighbor, and * means all offsets including zero. Colors 0 through 2 are the palette and name 3 is the common mark. All four phases use the same rows. [Device totals](data/device.json) include SHA-256 digests for the two packed witness factors and for the binary comparison stream. See merge in device.py for the little-endian row encoding and the agreement probabilities. The JSON stores a generating description to avoid millions of repeated entries.

## Portable replay

From the extracted Obelisk-08 directory, choose a new absolute scratch path outside the bundle.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 08
sha256sum --quiet -c SHA256SUMS
sh replay.sh "$PWD/../../fresh-build-08"
sha256sum --quiet -c SHA256SUMS
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

[Packaging](../checks/package08.py) includes the pinned Rust and Lean source dependencies and previous reports. No Git checkout is required to replay the ZIP. For a checkout use the three middle steps from this directory. Toolchains and locked Cargo crates are external. With a cached registry set CARGO_NET_OFFLINE=true. The tested stack uses Python 3.12.14 and [requirements](../requirements.txt), Rust and Cargo 1.91.1, Lean 4.36.0, Chromium 156 on PATH, Pandoc, XeLaTeX with Latin Modern and the [listed packages](checks/report.sh), Poppler and standard Linux tools. Version changes can change output bytes.

The [replay](replay.sh) runs the exact 06 and 07 baselines in scratch, verifies the new cases and proof files, rebuilds the figures, HTML and PDF, exercises the atlas offline and rasterizes every page. The historical raw certifier exits 2 at the unavailable StandardComplexity import. Raw evidence is preserved and Lean checks the generated claims with that one unused import removed. The full reduction is a written proof. [Exact run](checks/run.log) · [Browser](checks/browser.log) · [Source pins](checks/sources.log)

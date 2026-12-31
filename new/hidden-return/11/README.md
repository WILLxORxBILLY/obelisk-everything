# Hidden return 11 · Five steps and an unbounded clock

[Report · 19 pages](Report-11.pdf) · [Article](REPORT-11.md) · [Offline atlas](atlas/index.html) · [Six plates](atlas/Atlas-11.pdf) · [Ledger](LEDGER.md) · [Series](../README.md)

**Four step comparisons have a uniform bound. Five can force arbitrarily large orders.** The exact minimum is $2m-1$ on a family of noisy rational inputs. [Appendix A](COUNTING.md) gives a computable input-dependent cutoff on a sector containing that family. Its boundary has infinitely many corners. [Appendix B](CUTOFF.md) gives two period-twelve decisions, one on bounded ranges of all 19 residual menus, another at zero budget with no amplitude restriction. The latter cutoff is sharp. General decidability remains open.

[Supplement 11.7](SEEDS.md) prices the minimum physical and prepared memory at the minimum order. Its reduced signed copies are checked [separately](checks/price.py). The atlas illustrates the simpler fully doubled plans.

## Explore the experiments

Save and open [index.html](atlas/index.html) in a browser. It needs no server. Change the experiment and variant, step, play or reverse the display. The gold column tracks the diagnostic date. The upper sign table shows potential answers on one selected component, with its complementary orientation available through the sign trajectory. Each trial releases only two answers. The lower charts follow [04's diagnostic law](../04/paths.py), conditional on that row and phase start, with the signed geometry of a bit. They do not assign geometric positions to general feasible laws.

| Study | Change in the atlas | Print and data |
|---|---|---|
| Odd clocks | Select an interval length, then advance to its last edge. The longest interval ends at phase zero. | [PNG](atlas/01.png) · [SVG](atlas/01.svg) · [Rows](data/clock.json) |
| Shared tail | Switch between upper and lower AB. Each A column still has one match with the initial C. | [PNG](atlas/02.png) · [SVG](atlas/02.svg) · [Plans](data/clock.json) |
| Decision | Compare a corner, an interior mixture and two rejections. A rejected case shows a labeled reference strip. | [PNG](atlas/03.png) · [SVG](atlas/03.svg) · [Cases](data/clock.json) |
| Noise floor | Increase the number of rows. The global bounds grow even though the common period fits twice the odd length. | [PNG](atlas/04.png) · [SVG](atlas/04.svg) · [Mixtures](data/clock.json) |
| 19 menus | Choose a mask. Read the sufficient radius, certificate counts and separate status for unrestricted magnitudes. | [PNG](atlas/05.png) · [SVG](atlas/05.svg) · [Table](data/coverage.json) |
| Zero budget | Follow either of two phase clocks to their simultaneous return at twelve. | [PNG](atlas/06.png) · [SVG](atlas/06.svg) · [Sharp example](data/face.json) |

The previous 37 studies remain in the selector. [Browser checks](checks/browser.py) test 243 paths and 1,927 ticks at each width. [Diagnostics](experiments.py) · [Phase data](data/paths.json) · [Builder](build.py) · [Animation logic](panels.js) · [Static source](plates.py)

## Exact decisions

Run from this directory with Python assertions enabled. The contract requires one shared preparation, recurrent starts, actual restoration before the second wait, fair sign marginals, and a single cross tail. Check redundant rows and tail consistency before supplying the saturated list. The ten columns are product means. Use integers, quoted rational numbers and null for a missing comparison. Never pass rounded decimals.

| 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|
| AC | AB | CB | BB′ | AA′ | CC′ | AB′ | CB′ | BA′ | BC′ |

~~~sh
python3 clocks.py '["1/5","-1/15"]'
python3 clocks.py '["3/20","-9/140"]' --expand
python3 clocks.py '["1/5","-1/10"]'
python3 face.py '["-1/36","1/36","1/36","-1/36",null,"-17/18","17/18","1/36","-8/9",null]'
python3 boxes.py '["-1/4","-1/4","-1/4","-1/4","-1/4","-1/4","-1/4","-1/4","-1/4","-1/4"]'
~~~

* [clocks.py](clocks.py) takes parameters $r,k$ or $r,k,b,H$ from [A5](COUNTING.md), **not** a ten-column list. Two parameters give the full target. Four select the 35678 sector. The first example has minimum order five. The second expands a mixture at order seventy. The third is impossible. Computation of the rates needs no word enumeration. Expansion can be very large. On success, order and seeds give necessary bounds, cutoff gives a sufficient common period and orderUsed gives the actual constructed order when expanded.
* [face.py](face.py) takes the list. It checks whether the repeat bound is violated or forced tight on either endpoint. The example needs twelve. For a negative linear-program answer, normalize with the indicated swap followed by the A flip. The dual rows are normalization, one plus the cancellation coordinate, and one plus each active normalized mean.
* [boxes.py](boxes.py) takes the list. It uses [verified vertices](data/boxes.json) and exact phase-I simplex. The example violates a six-sign square bound. The dual uses normalization and one plus each requested mean. If local entries are missing a negative bounded-completion result leaves unrestricted completions open. An outside-scope message from any test is inconclusive.
* A direct plan row is a weight followed by words A, C and B. A grouped plan supplies a group weight and a conditional list of rows. In either format, use uniform phase and a common fair sign independently of the selected triple. Keep the phase in the device. Reads and their actual undos may act identically.

## Portable replay

From the extracted Obelisk-11 directory, run the following with a fresh absolute scratch path outside the archive.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 11
sha256sum --quiet -c SHA256SUMS
sh replay.sh "$PWD/../../fresh-11"
sha256sum --quiet -c SHA256SUMS
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

[Packaging](../checks/package11.py) includes earlier studies and pinned engine, Lean and Blueprint sources. The [replay](replay.sh) rebuilds the pinned dependencies, checks the 06–10 baselines in scratch copies, runs the new [exact controls](checks/exact.sh), rebuilds the atlas, checks the offline browser and renders both PDFs. The historical native certifier reports a missing StandardComplexity module. The raw failure is retained. A second check removes exactly that unused import. See [scope](LEDGER.md).

Tested on Linux with Python 3.12.14 and [requirements](../requirements.txt), Chromium 156 on PATH, Lean 4.36.0, Rust and Cargo 1.91.1 with locked crates, Pandoc, XeLaTeX and [font and package settings](checks/report.sh), Poppler and common shell utilities. Use CARGO_NET_OFFLINE=true with cached crates. Versions, toolchain paths and fonts can affect generated bytes. Use the bundled files for hash comparison.

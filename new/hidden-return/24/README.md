# 24 · Every wait loop loses

[34-page report](Report-24.pdf) · [Offline interactive atlas](atlas/index.html) · [Seven plates](atlas/Atlas-24.pdf) · [Evidence and scope](LEDGER.md) · [Previous report](../23/README.md)

**Two blank waits break finite-rank sufficiency.** The binary move has full support with a margin of 3/8. Its ordered response has rank three. Every fixed nonempty loop loses its signal on repetition. Across arbitrary schedules the exact infimum of worst single-read error is **0.050717743441678354…**, the same for finite classical and finite quantum memory. A single finite horizon can always be fitted exactly.

![Two indistinguishable channel limits and their different required answers](atlas/07.png)

## Read and try

1. [Contract and verdict](REPORT-24.md) · [Planar obstruction](OBSTRUCTION.md) · [Parameter and switching proof](SWITCHING.md) · [Rank, horizon and damping](COST.md).
2. [Dimension-independent obstruction](UNIFORM.md) · [Sharp minimax theorem and constructive upper bound](MINIMAX.md) · [Adversarial controls and attribution](AUDIT.md).
3. Open [index.html](atlas/index.html) directly. Scrub, drag to rotate or switch to the plane. A and B wait, 1 and 2 inspect read branches and R offers repair. Branching replaces the remaining schedule. Select ABBA and BAAB under Hidden difference, then test A. Under Periodic loss compare the best short loops to the 34-letter block. Under Error floor try the midpoint and open the cut context in the trajectory. Report 23 and its earlier viewers are embedded. No network or server is needed.
4. [Exact rational enclosures](data/exact.json) · [Slope bounds, error, reversal and read extrema](data/minimax.json) · [32,767 matrix products](data/words.csv) · [Core log](checks/core.log) · [Browser log](checks/browser.log). The 3D coordinates are two predictive variables and a display index, with no spatial or physical interpretation.

| Plate | Raster | Vector |
|---|---|---|
| Trajectories | [PNG](atlas/01.png) | [SVG](atlas/01.svg) |
| Composition collision | [PNG](atlas/02.png) | [SVG](atlas/02.svg) |
| Static fit | [PNG](atlas/03.png) | [SVG](atlas/03.svg) |
| Spectral precision | [PNG](atlas/04.png) | [SVG](atlas/04.svg) |
| Square and trace | [PNG](atlas/05.png) | [SVG](atlas/05.svg) |
| Horizon | [PNG](atlas/06.png) | [SVG](atlas/06.svg) |
| Uniform price | [PNG](atlas/07.png) | [SVG](atlas/07.svg) |

## Reproduce

Inside the extracted `Obelisk-24` directory use a fresh absolute scratch path on each run.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 24
CARGO_NET_OFFLINE=true sh replay.sh "$PWD/../../fresh-24"
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

[Replay](replay.sh) rebuilds the original Rust engine and pinned Lean dependencies in scratch. It reruns Report 23's controls on a copy, verifies the new tables and checks, then regenerates all seven plates, tests seven views at three offline widths and renders every PDF page. [Core steps](checks/core.sh) can be rerun against a prepared scratch directory. The numerical proofs use only the Python standard library. Run `python3 switch.py && python3 sharp.py` for that part alone. The repository-only object audit is `python3 checks/pins.py` with the indexed objects present. To make another ZIP from a complete Git checkout run `python3 checks/package24.py /absolute/output.zip` in the parent study directory.

The environment uses Python 3.12.14, the [study packages](../requirements.txt), [SymPy](../16/requirements.txt), Lean 4.36.0, Rust 1.91.1 with locked Cargo dependencies, Node 24, Chromium 156, Playwright, Pandoc, XeLaTeX, Latin Modern and Poppler. Use the [prior setup](../23/README.md). The bundle contains all study sources and pinned local inputs. System packages, toolchains, fonts and Cargo cache are separate. Exact bytes for PDFs, plots and diagnostics depend on the pinned environment and Lean location. Both original certifier failures are retained with the adapted successful checks. See [scope](LEDGER.md).

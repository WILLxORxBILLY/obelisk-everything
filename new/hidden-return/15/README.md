# Hidden return 15 · What survives the last tick?

[27-page report](Report-15.pdf) · [Article](REPORT-15.md) · [Interactive atlas](atlas/index.html) · [Print plates](atlas/Atlas-15.pdf) · [Evidence ledger](LEDGER.md) · [Series](../README.md)

**Two clocks can have the same least predictor rank.** Both strictly noisy examples need C rank two. One needs order four, the other twelve. [Appendix A](PHASE.md) gives an exact replacement test for each even C modulus and a computable sufficient cutoff from algebraic cross-spectral cancellation. The unrestricted three-probe cutoff remains open.

**A final profile can answer a future question even when it forgets the original pairing.** [Appendix B](WALK.md) identifies which six-bin queries survive and prices exact recovery with noisy measurements. [Appendix C](MEMORY.md) proves the least autonomous invertible linear dimension through each acquisition horizon. An actual reverse step on a sampled pair has its own receipt price.

## Five new studies

Open the [HTML](atlas/index.html) locally without network access. Choose a study, case and tick. Play and Backward follow the same conditional trajectory. The mass tables evolve by the physical law. The selected path uses terminal evidence. The diagnostic plot and signed 3D view concern the binary test named on that path. The latter is the [signed-coordinate construction](../04/paths.py) and gives no physical embedding of an unordered pair. Rounded percentages and curves are display aids. The underlying [trajectory data](data/paths.json) and [study settings](data/demo.json) are available separately.

| Study | Try this | Exact evidence |
|---|---|---|
| PairFold [PNG](atlas/02.png) · [SVG](atlas/02.svg) | Compare I and II at 1, 2 and 3. Then select square 04 in six bins. | [Both positive tables](data/walk.json) |
| Tap design [PNG](atlas/04.png) · [SVG](atlas/04.svg) | Hold 04 fixed. Compare the last installed cut with the moving design at tick four. | [Noise gains and witnesses](data/margin.json) |
| Last tick [PNG](atlas/03.png) · [SVG](atlas/03.svg) | Follow 01 across odd and even times. Compare 04 and 13. | [Matrices and ranks](data/walk.json) · [Sharp prediction](data/details.json) |
| State cost [PNG](atlas/05.png) · [SVG](atlas/05.svg) | Select six bins. Move from horizon four to eight. Earlier dates use the minimum acquisition horizon. | [Dimensions and realizations](data/lifts.json) |
| Three probes [PNG](atlas/01.png) · [SVG](atlas/01.svg) | Compare Hard row 6 with Small row 1. Each row is a supported word within a mixture. | [Plans and dual bounds](data/phase.json) · [Clock test](data/cutoff.json) |

The other studies remain available through the selector. The two contracts are independent. Reading a private transition backward on screen does not issue an undo.

## Run the decisions

In 15, use JSON integers and fraction strings, in the order AC, AB, CB, BB′, AA′, CC′, AB′, CB′, BA′, BC′. The first coordinate is the saturated value. A null omits an optional measurement.

~~~sh
python3 phase.py '["1/2","1/2","1/2","3/4","1/4","1/2","1/4","1/2","3/4","1/2"]'
python3 cutoff.py '["1/2",0,0,"-3/4","3/4","1/2","1/4",0,"-1/4",0]' 1 --solve
python3 cutoff.py '[0,0,0,0,0,0,0,0,0,0]' 1
~~~

1. [Period pricing](phase.py) requires the five defining coordinates and zero slack in A6. It returns a shortest order and rational plan or twelve exclusions. For transported inputs first apply the symmetry as in [14](../14/edge.py).
2. [Algebraic test](cutoff.py) takes a positive window radius. It extracts forced edges, tests the common rational identity, and returns the even q and a W multiple. With `--solve` it runs the finite q-flow when bounded. The graph can grow exponentially, even when computing q is cheap. A yes plan is sufficient. Use [13](../13/README.md) for separate rank caps.
3. The last graph is unrestricted. `open` refers only to this test. For instance independent fair columns cyclically repeated at length two already realize the all-zero means.

## Replay from the extracted bundle

Work in a copy of Obelisk-15 with an unused absolute scratch path outside the bundle.

~~~sh
sha256sum -c --quiet BUNDLE.sha256
sha256sum -c --quiet SHA256SUMS
cd 15
sha256sum -c --quiet SHA256SUMS
CARGO_NET_OFFLINE=true sh replay.sh "$PWD/../../fresh-15"
sha256sum -c --quiet SHA256SUMS
cd ..
sha256sum -c --quiet BUNDLE.sha256
~~~

[Replay stages](replay.sh) · [Packaging](../checks/package15.py) · [Source pins](checks/sources.log). Linux, Python 3.12.14 with [common dependencies](../requirements.txt) and [SymPy](requirements.txt), Chromium 156, Rust and Cargo 1.91.1, Lean 4.36.0, Pandoc, XeLaTeX with Latin Modern and the [print dependencies](checks/report.sh), Poppler and shell tools. The archive includes the pinned compiler and Lean inputs. Offline Cargo requires the locked crate cache. Versions and installation paths can affect logs and rendered bytes. The historical certifier's missing import and the precise adapter are documented in the [ledger](LEDGER.md).

# Hidden return 14 · When does a return count?

[27-page report](Report-14.pdf) · [Article](REPORT-14.md) · [Animated atlas](atlas/index.html) · [Print plates](atlas/Atlas-14.pdf) · [Evidence ledger](LEDGER.md) · [Series](../README.md)

**A common equation can force a small predictor where neither sign alone has one on the permitted paths.** On two branching supports the answer is order six or impossibility. The [general spectral test](MODES.md) computes a bound when all coupled directions can be eliminated. On the [orbit equality face](WINDOWS.md), one can replace every feasible law by a mixture from eleven rows, including when the spectral test never finishes eliminating directions. The best C rank there is one or two.

The general minimum-rank cutoff is open. The same fixed rational input can have arbitrarily high ranks on both endpoints of some supported orbits and a representative of order four. Approximating a boundary point, matching raw windows and restoring a specific private point answer different questions.

## Five animated experiments

Choose a study, an interface and a time. Press Play or step through the command sequence. Use Backward to replay the conditional path. The lower geometry is the signed diagnostic from the selected state and time. The HTML includes the earlier experiments and runs without network access.

| Study and static figure | Reproducible input | What to try |
|---|---|---|
| Active return [PNG](atlas/04.png) · [SVG](atlas/04.svg) | [Receipts](data/receipts.json) · [Cuts and permutations](data/cuts.json) | Compare two bypasses with two genuine inverses at tick four. |
| Order loss [PNG](atlas/05.png) · [SVG](atlas/05.svg) | [Conditional loss matrices](data/receipts.json) | Replace a right error by another left error. |
| Branching support [PNG](atlas/01.png) · [SVG](atlas/01.svg) | [Edges, costs and exact words](data/filters.json) | Switch from the six-date word to the five-date trial. Inspect lag two. |
| Window error [PNG](atlas/02.png) · [SVG](atlas/02.svg) | [Words](data/windows.json) · [Scale](data/decay.json) | Move one tick beyond the selected radius. |
| Eleven recipes [PNG](atlas/03.png) · [SVG](atlas/03.svg) | [Hull, witnesses and dual](data/face.json) | Compare paired C orientations within one recipe. |

[Return proofs](RETURN.md) include the weaker terminal service with only two verdicts. At two sites and four pairs the reversible price for equality alone is four, for both verdicts eight and for full site flags plus fidelity nine. The main cut chart compares equality and full site flags. The two-verdict machine is tabulated in C9.

## Try the decisions

In directory 14 supply AC, AB, CB, BB′, AA′, CC′, AB′, CB′, BA′, BC′ in order. The first coordinate names the saturated AC value. Use JSON integers and fraction strings. A null omits an optional measurement.

~~~sh
python3 edge.py '["1/2","1/2","1/2","3/4","1/4","1/2","1/4","1/2","3/4","1/2"]'
python3 edge.py '["5/31",0,"8/31","11/31","-17/31","7/31","-12/31","-12/31","12/31","8/31"]'
python3 support14.py '[0,"1/3",0,"-1/3","1/3","-1/3","1/3","2/3","1/3","-2/3"]' 1
~~~

1. [edge.py](edge.py) gives a rank-two C realization of order four on the fixed input of B7. This order is minimal. The skew $f\ne j$ excludes orders one and two. At odd order every neutral path is impossible because AB alternates, so C would be constant and $e=1$. The second call rejects the radius-one seam mixture. Outside the tested inequalities and equality surfaces the solver returns `outside`.
2. [support14.py](support14.py) takes a final radius argument. The third call extracts the eight-vertex graph, computes the ratio and gives a conservative bound on *individual Fourier orders*. Empty support rejects. A surviving plane or collection of rays leaves this test inconclusive. The output is a bound, without allocating the enormous lcm or running that final LP. [A6](MODES.md) solves the examples by short identities. [Report 13](../13/README.md) supplies the finite-rank solvers.

## Replay from the extracted bundle

Use a fresh absolute scratch directory outside the bundle. Start in Obelisk-14. Run on a copy when preserving the originals.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 14
sha256sum --quiet -c SHA256SUMS
sh replay.sh "$PWD/../../fresh-14"
sha256sum --quiet -c SHA256SUMS
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

[Replay script](replay.sh) · [Packaging](../checks/package14.py) · [Source pins](checks/sources.log). Use Linux with Python 3.12.14 and both [shared packages](../requirements.txt) and [SymPy](requirements.txt), Chromium 156 on PATH, Lean 4.36.0, Rust and Cargo 1.91.1, Pandoc, XeLaTeX with Latin Modern and the [print packages](checks/report.sh), Poppler and standard shell tools. The archive contains pinned compiler and Lean inputs. Cargo needs the locked crates locally for `CARGO_NET_OFFLINE=true`. Tool versions and installation paths can affect rendered bytes and logs. The [ledger](LEDGER.md) documents the unavailable original import and exactly which generated certificates were checked.

# Hidden return 16 · Can a prediction return?

[29-page report](Report-16.pdf) · [Article](REPORT-16.md) · [Interactive atlas](atlas/index.html) · [Undo lab](atlas/orders.html) · [Five plates](atlas/Atlas-16.pdf) · [Evidence ledger](LEDGER.md) · [Series](../README.md)

**Every pair fits. The triple fails.** On the same seven background moments, $(-8,8,8)/25$ requires rank nine and order ten while $(-8,8,7)/25$ cannot arise even on a stationary saturated law. Each pair on the second input has its own finite common preparation. [Appendix A](RESIDUAL.md) proves sharp minima $2p-1,2p$ on explicit full-dimensional boxes for all primes $p\ge5$. The gap of two tested projection errors measures the entire squared loss of C at equality. The general rational three-probe decision is still open.

[Appendix B](SERVICE.md) decides reversible classification of regularly specified deliveries with inverse and reset obligations. [Appendix C](APERTURE.md) charges the first-stop decision, compares selective PairFold taps and prices an answer left outside a purification. [Appendix D](ORDER.md) uses Origin's two-bank aperture. With the actual paid subset visible, chronological reversal costs 26 points on the star, three on the edge and 235 on the symmetrically wired four-batch tap log.

## Replay visually

Both HTML files are standalone. The main atlas preserves the previous studies. Choose a case, use the time slider or Play and compare forward transport with backward conditioning. The mass graph uses the indicated preview law. The 3D coordinates apply to the selected signed test of [04](../04/paths.py), with no claimed embedding of banks or mass tables. The separate order lab displays an executed inverse sequence from a checked finite trajectory. Its history picker is outside the log.

| Study | Suggested test | Sources |
|---|---|---|
| Joint BC | Toggle Broken i at prime five. The broken trial shows a valid comparator. | [Words](data/residual.json) · [PNG](atlas/01.png) · [SVG](atlas/01.svg) |
| Spectrum | Step through the even moduli at seven. The last step stops the loss. | [Energy and residuals](data/projection.json) · [PNG](atlas/02.png) · [SVG](atlas/02.svg) |
| Start test | Advance the four-state counter to its first return. | [Automata](data/receiver.json) · [PNG](atlas/03.png) · [SVG](atlas/03.svg) |
| Aperture | Compare full and selected rim, then miss tap three. | [Gates](data/aperture.json) · [PNG](atlas/04.png) · [SVG](atlas/04.svg) |
| Reference | Compare blind, rim and complete. The score uses the full cube. | [Axes](data/cube.json) · [PNG](atlas/05.png) · [SVG](atlas/05.svg) |
| [Actual order](atlas/orders.html) | Compare histories with the same paid set. Undo removes the last committed site. | [170 logs](data/orders.json) · [Checker](order.py) |

## Exact inputs in 16

Use rational integers or fraction strings in the order AC, AB, CB, BB′, AA′, CC′, AB′, CB′, BA′, BC′. The box classifier says `outside` when its promise fails. Unscaled centers use the [earlier face solver](../13/pairs.py) and A5.

~~~sh
python3 -c 'from residual import *; print(json.dumps(box(5),default=str))' | xargs -0 python3 residual.py
python3 -c 'from residual import *; print(decide(box(7, True)))'
python3 -c 'from receiver import *; print(solve({"new":word(""),"seen":(2,0,[1],[(0,"a",1),(1,"a",1)])}))'
~~~

`receiver.py input.json` takes a `labels` object of named automata and an optional `reset` automaton. Each is an array containing state count, initial index, accepting indices and edges. Each edge lists source, letter and destination. Use consecutive zero-based indices, lowercase ASCII generators, uppercase for inverse and the empty string for silence. The search after the obstruction test can be very large. An acquisition or physical progress check remains the caller's separate model obligation.

## Replay from the extracted bundle

Work in a copy of Obelisk-16 with an unused absolute scratch path outside the bundle.

~~~sh
sha256sum -c --quiet BUNDLE.sha256
sha256sum -c --quiet SHA256SUMS
cd 16
sha256sum -c --quiet SHA256SUMS
CARGO_NET_OFFLINE=true sh replay.sh "$PWD/../../fresh-16"
sha256sum -c --quiet SHA256SUMS
cd ..
sha256sum -c --quiet BUNDLE.sha256
~~~

[Replay stages](replay.sh) · [Packaging](../checks/package16.py) · [Source pins](checks/sources.log). Linux, Python 3.12.14 with [common dependencies](../requirements.txt) and [SymPy](requirements.txt), Chromium 166, Rust and Cargo 1.91.1, Lean 4.36.0, Pandoc, XeLaTeX with Latin Modern and the [print dependencies](checks/report.sh), Poppler and shell tools. The archive includes the pinned compiler and Lean inputs. Offline Cargo requires the locked crate cache. Versions and installation paths can affect logs and rendered bytes. The historical certifier's missing import and the precise adapter are documented in the [ledger](LEDGER.md).

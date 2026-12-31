# Hidden return 13 · What actually came back?

[Report · 32 pages](Report-13.pdf) · [Article](REPORT-13.md) · [Offline atlas](atlas/index.html) · [Six plates](atlas/Atlas-13.pdf) · [Evidence](LEDGER.md) · [Series](../README.md)

A finite realization exists exactly when a compatible balanced block has a singular Gram of time shifts for one endpoint. This is a certificate with a terminating test at fixed rank. **No cutoff for all rational three-probe inputs has been established.** The public AC rank can stay one while the required temporal rank grows. Even choosing a different endpoint per orbit does not give a uniform bound.

* [Prediction](DECISION.md) gives the certificate, graph classification, sharp common period twelve with a rank-one choice on each orbit and growing lower bounds.
* [Observable region](PAIRS.md) decides all ten positions on the equality surface. The cost of an adjacent defect pair determines the exact sloping boundary. Either of two additional readings can force a longer clock.
* [Return](SERVICE.md) distinguishes hidden action, Bayesian inference and a verified same-point return. It derives the exact token alphabet, signed projection losses and a parity example where access to a conditional score matters.

## Run a decision

In directory 13 use Python 3 with fractions as strings. The ten coordinates are AC, AB, CB, BB′, AA′, CC′, AB′, CB′, BA′, BC′. Use null for a missing coordinate except AC. These examples use only Python's standard library and the earlier files included in the bundle.

~~~sh
python3 pairs.py '["3/25","1/25","11/25","9/25","-3/5","9/25","-7/25","-1/5","9/25","11/25"]'
python3 predict.py 1 '[0,0,0,0,0,0,0,0,0,0]'
python3 mixed.py 1 '[0,0,0,0,0,0,0,0,0,0]'
python3 four.py '[0,0,0,0,"1/2","1/2","1/2","1/2","-1/2","-1/2"]'
python3 calibrate.py '[0,0,0,0,0,"-1/3",0,0,0,0]' '["-1/3","-1/3","-1/3"]'
~~~

1. [pairs.py](pairs.py) returns minimum order ten. Replacing both optional readings at indices 5 and 9 with null lets order five work. Outside the detected equality surfaces the procedure makes no decision.
2. [predict.py](predict.py) rejects under a common C rank cap of one. [mixed.py](mixed.py) accepts the same target when each orbit may choose either side and its own recurrence. The return order of a witness need not be minimal.
3. [four.py](four.py) implements the smaller test with at most 96 candidates. The example requires both choices of endpoint at rank one. An exclusion under a cap addresses that cap only.
4. [calibrate.py](calibrate.py) takes the **additional** list of consecutive C self products. The displayed data force a recurrence of degree three. If no singularity is supplied the test can be inconclusive.
5. [support.py](support.py) constructs a graph from deterministic rows. [predict.solve_graph](predict.py) takes an explicit finite graph. Unbounded lag span refers to all permitted walks before matching target moments.

A weighted plan lists mass and three cyclic strings in A,C,B order. Use uniform phase and both common signs. Mixtures are evaluated before judging the cross tail. No read or undo is authorized by a table entry alone.

## Visual index

Open the HTML locally. Choose an experiment and a configuration. The selected date links the upper experiment, transition graph, intervention track, evidence, predictive classes and signed bit view. Use Play, reverse playback and the time slider to follow the diagnostic. Lower views for a word fix its row and phase and vary the common sign. The bit may be a private diagnostic. The gold path conditions on the final evidence, including when that evidence is unavailable to the public controller. The cone and folded hemisphere follow the signed single-bit construction of [04](../04/paths.py). The remaining tabs retain earlier studies under their respective assumptions.

| New study | Suggested comparison | Plate and exact source |
|---|---|---|
| Contact | Open a tap during the turn, then change parity. | [PNG](atlas/01.png) · [SVG](atlas/01.svg) · [Profiles](data/service.json) |
| Return receipt | Set seven phases and two allowed delays. Compare hold and move after two waits. | [PNG](atlas/02.png) · [SVG](atlas/02.svg) · [Tag map](service.py) |
| Noisy evidence | At error 1/5 advance to the third answer, then compare error 1/2. | [PNG](atlas/03.png) · [SVG](atlas/03.svg) · [Loss](data/service.json) |
| Observable region | At denominator five switch from an isolated to a paired row. | [PNG](atlas/04.png) · [SVG](atlas/04.svg) · [Weighted plans](data/region.json) |
| Endpoint rank | At odd length nine compare a single repetition and a single defect. | [PNG](atlas/05.png) · [SVG](atlas/05.svg) · [Traces](data/demo.json) |
| Lag obstruction | With seven-slot windows compare the words at delay eight. | [PNG](atlas/06.png) · [SVG](atlas/06.svg) · [All lags](data/support.json) |

[Path generator](experiments.py) · [Rational data](data/paths.json) · [Assembly](build.py) · [Interaction](panels.js) · [Print figures](plates.py) · [Offline browser checks](checks/browser.py)

## Replay

Start inside the extracted Obelisk-13 directory. Supply a fresh absolute scratch directory outside the archive. The previous reports remain in place. The 13 wrapper builds the prerequisites of the Report 12 overlap check before invoking it.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 13
sha256sum --quiet -c SHA256SUMS
sh replay.sh "$PWD/../../fresh-13"
sha256sum --quiet -c SHA256SUMS
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

[Packaging](../checks/package13.py) supplies the pinned engine, Lean dependencies and Blueprint inputs. The [replay](replay.sh) checks earlier computations in scratch copies, runs the two new suites and rebuilds both PDFs and the interactive atlas. The [ledger](LEDGER.md) records the archived native certifier's missing import, raw logs and adapted proofs. No network is needed for the browser. Cargo can use CARGO_NET_OFFLINE=true with the locked crates cached.

Tested with Linux, Python 3.12.14, [pinned packages](../requirements.txt), Chromium 156 on PATH, Lean 4.36.0, Rust and Cargo 1.91.1, Pandoc, XeLaTeX with [these settings](checks/report.sh), Poppler and standard shell tools. Tool versions, fonts and absolute Lean installation paths can affect the bytes of regenerated files.

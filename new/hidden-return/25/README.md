# 25 · One bit at the optimum

[23-page report](Report-25.pdf) · [Interactive atlas](atlas/index.html) · [Six plates](atlas/Atlas-25.pdf) · [Claim and source ledger](LEDGER.md) · [Report 24](../24/README.md)

**The minimax error is attained.** The initial read is 5/8. After the first legal wait use the constant midpoint $m=1/2+C/16$. The resulting two-state device achieves the optimal worst-case error of **5.071774344… percentage points**. One private state, or a recurrent return to the entrance forecast, costs 6.25 points. The read probabilities are computable real parameters.

![Sharp small-device boundaries for ordered predictions](atlas/04.png)

## Read and explore

[Operational contract](REPORT-25.md) · [Attainment at every length](ATTAIN.md) · [Two-state order and calibration](RIGIDITY.md) · [Three states versus a qubit](TRANSPORT.md) · [Evidence and interpretation](AUDIT.md)

The sharp minimum counts private states behind an open site. Both dimensions equal two for unrestricted attainment or for a nonzero AB versus BA contrast. If both wait updates must also be injective, the minimum is three classical states or one qubit. The common-retention thresholds of 25.17 apply to the specified family of forecasts. No native or physical qubit is assumed.

Open the [single HTML file](atlas/index.html) locally in a current browser. No server or network is needed. The active word and cut are shared across the new views. The prior viewer is embedded as a gzip stream, decoded locally with DecompressionStream.

| View | Try | Plate |
|---|---|---|
| Device | Select a cut, issue a move, try a refused wait, then repair. Compare with the constant forecast. | [PNG](atlas/01.png) · [SVG](atlas/01.svg) |
| Endpoint test | Load BBAA, then select the first winner BABA. The gain stays five. | [PNG](atlas/02.png) · [SVG](atlas/02.svg) |
| Order and smoothing | Set the depth to match the contrast. Change the observed shift at AB. | [PNG](atlas/03.png) · [SVG](atlas/03.svg) |
| Feasibility | Select 0.90 retention and compare the two exact thresholds. The plot shows a detail of the admissible rectangle. | [PNG](atlas/04.png) · [SVG](atlas/04.svg) |
| 3D qubit | Drag the Bloch ball or view its XZ section. Try the blocked case at unit retention. | [PNG](atlas/05.png) · [SVG](atlas/05.svg) |
| Backward comparison | Load AB in the order view. Compare the final posterior with reopening. | [PNG](atlas/06.png) · [SVG](atlas/06.svg) |

[Enclosures and trajectories](data/results.json) · [Integer cases](data/cuts.csv) · [Threshold grid](data/region.csv) · [Exact Choi matrices](data/choi.json) · [Input products](../24/data/words.csv)

## Reproduce

From the extracted `Obelisk-25` directory use a fresh absolute scratch path on each run.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 25
CARGO_NET_OFFLINE=true sh replay.sh "$PWD/../../fresh-25"
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

[Replay](replay.sh) rebuilds the pinned compiler and Lean inputs, replays Report 24's core on a scratch copy, reruns [the new core](checks/core.sh), regenerates data, checks native cases and their individual reversals, tests the offline atlas and renders every PDF page. See [core output](checks/core.log), [browser checks](checks/browser.log) and [Lean axiom inventory](proof/Attain.log). The original certification dependency failure and one-import adaptation are preserved. The all-length integer lemma is Lean-checked. The analytic and realization theorems are written proofs.

For just the arithmetic run `python3 attain.py && python3 checks/independent.py` from here. To verify Git source pins, run `python3 checks/pins.py` in a checkout with the indexed objects. To reproduce the complete ZIP, run `python3 checks/package25.py /absolute/output.zip` in the parent study directory.

The build uses Python 3.12.14, [study packages](../requirements.txt), Lean 4.36.0, Rust 1.91.1 with locked Cargo cache, Node 24, Chromium 156, Playwright, Pandoc, XeLaTeX, Latin Modern and Poppler. Toolchains, language caches, browser, fonts and system packages are external. The exact PDF and diagnostic bytes depend on the [saved environment](../24/README.md) including the Lean installation path.

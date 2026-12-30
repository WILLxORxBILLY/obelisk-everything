# Hidden return 07 · Can every finite test pass?

[21-page report](Report-07.pdf) · [Article](REPORT-07.md) · [Proof appendix](RECURRENCE.md) · [Interactive atlas](atlas/index.html) · [Five plates](atlas/Atlas-07.pdf) · [Evidence ledger](LEDGER.md) · [Series](../README.md)

A one-vertex recurrent entrance, one wait, two fair binary releases and an actual intervening undo suffice for a rational target passing every finite horizon without a finite realization. Five fixed names suffice. The seven-name version isolates the failure at a single endpoint of a line. A finite device exists exactly when some balanced window of simultaneous answers has stopped gaining independent columns **for each response separately**. This search need not terminate on negative inputs. The general decision problem with a fully recurrent entrance remains open.

## Follow one preparation

Save the [HTML file](atlas/index.html) and open it locally. Choose an experiment and a rule. Play, pause, step or scrub. Reverse follows the conditional graph of the displayed law. It gives no new command. The selected trajectory and highlighted phase share the same clock. A plotted private sign or projected prefix need not itself be released. The future-test weight changes the metric in the Gram display.

1. **Recurrent test** compares the forced correlation with a word of length three or five started at a uniform phase. At five waits the five-phase witness returns to 5/16. The exact zero-error law would require 305/1024. Select the open word to inspect the first five dates without the wrap. The five-name variant uses a different shared path and scales the hidden product by 1/5. [Edges](data/five.json) · [Exact words](data/fivewords.json) · [Source](five.py).
2. **Phase seam** follows one word conditional on its selection. At phase four the next A disagrees with B. C agrees with the next B. The ensemble probability averages across the complete source.
3. **Two probes** shows the sharp interval. Ask for 3/4 when X stays only half the time. The lower graph follows the repair at 1/2.
4. **Flat window** compares the two complementary words. Both signs of both words occur in the full law. Their weighted autocorrelations cancel off multiples of the public period.
5. **Undo ports** changes which launches have to be undone by the same present command. The figure shows every launch. The lower path conditions on class zero. No remembered sender or extra return instruction is supplied.

The other seventeen experiments include the [06 reduction](../06/README.md), [odd ring](../05/README.md), [partial inverses](../04/README.md), [actuator and realization tests](../03/README.md) and [earlier dynamics](../02/README.md). The draggable signed chart represents the diagnostic bit and its conditional variance under the earlier compression identity. No embedding of the entire hidden-word space into that chart is claimed.

## Visual and numerical index

| Plate | Files | Exact sources |
|---|---|---|
| 01 · Arithmetic return | [PNG](atlas/01.png) · [SVG](atlas/01.svg) | [Series](data/series.json) · [Measured products](data/echo.json) · [Lean](proof/Recurrent.lean) |
| 02 · Simultaneous answers | [PNG](atlas/02.png) · [SVG](atlas/02.svg) | [Guard](data/guard.json) · [Words](data/word5.json) · [Seams](data/seams.json) · [Variants](data/variant.json) |
| 03 · Cost near zero | [PNG](atlas/03.png) · [SVG](atlas/03.svg) | [Counts](data/stats.json) · [Exact generator](recurrent.py) · [Rust](checks/independent.rs) |
| 04 · Probe count | [PNG](atlas/04.png) · [SVG](atlas/04.svg) | [225 menus](data/two.json) · [Flat search](data/flat.json) · [Clocks](data/clocks.json) · [Witnesses](data/aligned.json) |
| 05 · Joint port | [PNG](atlas/05.png) · [SVG](atlas/05.svg) | [Partitions](data/ports.json) · [Transport](transport.py) · [Native seam](native/Seam.obl) |

[Static builder](plates.py) · [Atlas builder](build.py) · [New panels](panels.js) · [Projected paths](data/paths.json) · [Experiment builder](experiments.py) · [Offline browser tests](checks/browser.py)

**Read the data.** In guard.json, local gives the ordered sign products, one the two exceptional copies and every the three all-delay products. Indices follow names. For each date of a word the seven bits, least significant first, indicate positive signs. Each word weight is its listed numerator divided by den. The closed preparation also divides by the number of phases. The inherited path schema is defined in [06](../06/README.md). Exact rational data drive all calculations apart from rendering, entropy labels and numerical browser checks.

**Use the solver.** In this directory import window from transport. Call `window(width,n,local,edge,stars,exact=True,budget=None)` with fair signs and one public vertex. Supply lists of triples of zero-based name indices and rational correlation. Use Fraction for nonintegral inputs. The last list contains the saturated tail. The result gives the law or None and the number of faces visited at that depth. Without exact=True it returns one outer witness or a dual. It can require exponential space even to write down the words. The physical budget in the exact search bounds the number of supported prefixes. To decide a budget N use depth N+1.

## Portable replay

From the extracted Obelisk-07 folder use a fresh absolute scratch destination outside the bundle.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 07
sha256sum --quiet -c SHA256SUMS
sh replay.sh "$PWD/../../fresh-build-07"
sha256sum --quiet -c SHA256SUMS
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

The [package builder](../checks/package07.py) includes the pinned source dependencies. No repository access is required in the ZIP. In a checkout, run the middle three commands inside 07 and choose an absolute scratch path. Toolchains, locked Cargo crates, fonts and the browser are external. The tested stack uses Python 3.12.14, [requirements](../requirements.txt), Rust and Cargo 1.91.1, Lean 4.36.0, Chromium on PATH, Pandoc, XeLaTeX with Latin Modern and the [listed packages](checks/report.sh), Poppler and standard Linux tools. With cached crates use CARGO_NET_OFFLINE=true. Other versions can change generated bytes.

**Verification boundary.** [Replay](replay.sh) rebuilds 06 in scratch, runs the new exact controls, checks Lean and native claims, regenerates HTML and print, tests offline and rasterizes every page. The historical native certifier exits 2 on the missing StandardComplexity module. Raw outputs remain intact. Removing just this unused import allows Lean to check every generated declaration. [Run receipt](checks/run.log) · [Browser](checks/browser.log) · [Source objects](checks/sources.log).

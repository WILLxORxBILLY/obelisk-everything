# 08 · Low-degree proposals

**[Numbered report](REPORT.md) · [Seven-view interactive atlas](atlas.html) · [Exact source data](atlas.json)**

[Theorem and algorithm](SPAN.md) · [Rank and averaging](Learn.lean) · [Lean log](Learn.log) · [Native fixture, reversals and commands](native/README.md) · [Previous report](../replace/REPORT.md)

Starting point `c6695e0bcc10e15bf286e930238f2a6644490bd6`. For a partial sampler a frequent verified word together with a low-degree cover on retained tapes suffices under fixed exclusion. The proof permits hidden low-rank errors. These are sufficient hypotheses. No general sampler or new language rule is assumed.

With Lean 4.36.0 and Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` on the search path, run `lean -j2 -DwarningAsError=true Learn.lean` here. Four dependency reports check the rank budget and transfer from a per-span bound to a fixed test index. The [native proof](native/Interpolate.lean) checks six interpolation statements. The structural arguments, explicit generator use and complexity reductions are written mathematics.

[Sharp degree threshold](DEGREE.md) · [Binary oracle reduction](SHIELD.md) · [Conditional hierarchy theorem](ORACLES.md) · [Reply checks](Shield.lean)

The full proof driver imports all four handwritten modules together. Run these commands in this folder with the above toolchain, Python 3.12 and the Mathlib checkout at the stated pin.

```sh
set -eo pipefail
python3 -IB verify.py /path/to/mathlib4 | diff -u rebuild.log -
python3 -IB controls.py | diff -u controls.log -
```

[Rebuild log](rebuild.log) · [Ranks and encodings](controls.log) · [Raw witness and rank data](controls.json). The eight reports for Shield check integer amplification, reply cases, a finite union estimate and summing the assumed per-factor costs. The degree filtration, sharp examples, complexity arguments and oracle constructions are written proofs. The verified cases are finite controls. The native verifier has separate dependencies and both export paths in its [replay notes](native/README.md#4-replay).

[Complete witnesses](TRACE.md) · [Character estimates](Character.lean) · [Wire tests](wires.py) · [Log](wires.log) · [Exact data](wires.json)

The proof driver now includes Character with four further dependency reports. Run `python3 -IB wires.py | diff -u wires.log -` with pipefail to check the saved model traces, complete coordinate degrees, projected optima and 720 rational edit bounds. The underlying Fourier and complexity arguments are written proofs with the exact Lean coverage specified in §5.

## Seven-view explorer

[Interpolation](figures/span.png) · [Sampling](figures/density.png) · [Degree](figures/degree.png) · [Budgets](figures/budget.png) · [Shield](figures/shield.png) · [Oracle](figures/oracle.png) · [Witnesses](figures/trace.png)

Use Python 3.12.14, Playwright 1.62.0, Chromium 156.0.8078.79 at `/usr/bin/chromium` and Liberation fonts. Run from this directory.

```sh
set -eo pipefail
python3 -IB atlas.py | diff -u atlas.log -
python3 -IB render.py | diff -u render.log -
```

[Source](template.html) · [Data build](atlas.py) · [Data log](atlas.log) · [Render driver](render.py) · [Render log](render.log). The file embeds all data and works offline. The browser exercised 1,209 states, then actual input changes, promise reversals and width checks down to 320 px. Default execution verifies bytes. Use `--write` with controls.py, wires.py, atlas.py and render.py in that order to regenerate their outputs. Renders depend on the stated environment. The plots use formulas at large sizes. No asymptotic conclusion rests on a screenshot or exhaustive finite check.

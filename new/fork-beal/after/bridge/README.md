# 03 · Legal anchors and failed fixes

**[Numbered proof report](REPORT.md) · [Offline interactive atlas](bridge.html) · [Exact data](bridge.json) · [Figures](figures) · [Previous study](../witness/README.md)**

[1. Promise separators, sharpness and class consequences](SEPARATOR.md) · [2. Failed restrictions, advice and common omissions](OMISSION.md) · [3. Blueprint support, Force and mass](READINGS.md) · [Two guarded fixes in native Obelisk](native/README.md)

## Verification

| Lean module | Formal content | Reports |
|---|---|---|
| [CoverSide](CoverSide.lean) | Missing flips, negative safety and averaging | [3](CoverSide.log) |
| [Separator](Separator.lean) | Halving, cover and simultaneous separation | [3](Separator.log) |
| [Pull](Pull.lean) | Legal representation from the earlier tuple theorem | [1](Pull.log) |
| [Tail](Tail.lean) | Descent and a common negative tail | [3](Tail.log) |
| [Escape](Escape.lean) | Simultaneous exclusions and the forced third rank | [4](Escape.log) |
| [Common](Common.lean) | Commonality and the canonical converse | [3](Common.log) |
| [Sides](Sides.lean) | Counts, Force Both and count parity | [3](Sides.log) |

[Rebuild log](rebuild.log) · [Native verification](native/verify.log) · [Exact checks](build.log) · [Chromium replay](render.log). All recorded checks exited zero. The seven new Lean modules provide 20 reports. [verify.py](verify.py) builds all 34 study modules in a fresh temporary directory, compares each report, checks for nonstandard dependencies and imports the modules together. The proof of the complexity statements is written. There is no Lean formalization of time complexity classes here.

Use Lean 4.36.0 (commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), built Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and Python 3.12. From this directory run the following, with `MATHLIB` set to the Mathlib checkout.

```sh
set -eo pipefail
python3 -IB verify.py "$MATHLIB" | diff -u rebuild.log -
python3 -IB build.py | diff -u build.log -
python3 -IB render.py | diff -u render.log -
```

For the native replay use [the exact interpreter, dictionary and import instructions](native/README.md#3-what-the-replay-checks). The original dictionary lacks StandardComplexity. Both a filtered certificate and the raw certificate with the documented independent replacement dependency were checked. Each judgment was separately reversed. No substitute foundational rule was added.

## Atlas

Open `bridge.html` locally with JavaScript enabled. No network or server is needed. Choose a tab or use the corresponding URL fragment. The [builder](build.py) reuses the [encoder](../witness/scale/scale.py), [tag family and labelled stops](../witness/controls.json), [finite chart CSV](../atlas/scale/width.csv) and [native cases](native/fixtures.json). It round-trips the new layouts, enumerates their witnesses, checks all two-point multivalued tables and the cyclic comparison, and checks all four filters of each full-word example.

| View | What to vary | Static capture |
|---|---|---|
| [01](bridge.html#guards) | Rank and switch, including failed fixes | [Guards](figures/guards.png) |
| [02](bridge.html#escape) | Number of fixes, the pair of ranks, source satisfiability | [Exclusions](figures/escape.png) |
| [03](bridge.html#anchors) | Test tag, label and positive anchor | [Coverage](figures/anchors.png) |
| [04](bridge.html#tails) | Arity and finite relation, with highest coordinate first | [Advice](figures/tails.png) |
| [05](bridge.html#scale) | Tag and address lengths, hypothetical endpoint | [Scale](figures/scale.png) |
| [06](bridge.html#word) | Weight table and retained sides | [Blueprint](figures/word.png) |

Regenerate with `python3 -IB build.py --write` followed by `python3 -IB render.py --write`. [render.py](render.py) uses Playwright with Chromium at `/usr/bin/chromium` and checks desktop and narrow layouts, selected interactions and figure bytes. Pixel identity depends on the recorded Chromium version and Liberation fonts. The JSON and arithmetic checks require only the Python standard library.

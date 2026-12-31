# 14 · Safe prefixes and actual selection

[Numbered report](REPORT.md) · [Study](../../README.md) · [Starting pins](pins.tsv) · [Original source ledger](../../PROVENANCE.md)

* [Two-point theorem](MATCHING.md) · [Generator](matching.py) · [Cases](matching.json) · [Output](matching.log) · [Lean](Packets.lean) · [Log](Packets.log)

Run from this directory with Python 3.11 or newer. Use [the Report 13 Lean environment](../issue/README.md) with Lean 4.36.0 and Mathlib at fc4f59e577feb1a4956671bc04ac18aaaf8cd842.

~~~sh
python3 -IB matching.py | diff -u matching.log -
lean -j2 -DwarningAsError=true Packets.lean | diff -u Packets.log -
~~~

* [Quadratic compiler](QUADRATIC.md) · [Extraction](quadratic.py) · [Cases](quadratic.json) · [Output](quadratic.log) · [Lean](Quadratic.lean) · [Log](Quadratic.log)

Repeat the comparisons above with quadratic.py and Quadratic.lean and their matching logs.

* [Dual criterion](DUAL.md) · [Solver and local barrier](dual.py) · [Cases](dual.json) · [Log](dual.log) · [Lean](Prices.lean) · [Dependencies](Prices.log)
* [Merged circuits](FOREST.md) · [Implementation](forest.py) · [CNF, paths and states](forest.json) · [Log](forest.log)
* [Actual site acquisition](SITE.md) · [Compiler and decoder](site.py) · [Data](site.json) · [Output](site.log) · [Lean](Site.lean) · [Dependencies](Site.log)
* [Fixed schedule](native/Lane.obl) · [Runs](native/lanes.json) · [Force](native/Receipt.obl) · [Cases](native/fixtures.json) · [Unedited certificate](native/Receipt.raw.lean) · [Dependencies](native/Receipt.lean.log) · [Replay](native/verify.py) · [Log](native/verify.log) · [Peer control](native/peer.py) · [Results](native/peer.log)
* [Joint Lean audit](verify.py) · [Rebuild](rebuild.log)

Use the [original pinned CLI](../../native/README.md#reproduction-and-limits) and [StandardReplay](../../standard/README.md#unedited-native-certificates) as in Report 13. From outside a checkout set OBELISK_PEER_REPO to a local repository with Blueprint 4612506b. The isolated dependency run omits only the unused StandardComplexity import. StandardReplay verifies the unedited export separately. Every one of the 14 judgments is reversed individually. The 25 handwritten dependency reports cover the named lemmas. General algorithms, reductions and clocks are written proofs with finite controls. Five of nine Claude tips advanced at this report's start. The pins include the additional research lanes.

~~~sh
set -eo pipefail
python3 -IB verify.py /path/to/mathlib4 | diff -u rebuild.log -
for name in site boost quadratic dual matching forest atlas render; do python3 -IB "$name.py" | diff -u "$name.log" -; done
(cd native && python3 -IB verify.py "$BIN" --kernel "$KERNEL" | diff -u verify.log -)
(cd native && python3 -IB peer.py "$BIN" | diff -u peer.log -)
~~~

## Ten views

[Open the self-contained interactive atlas](atlas.html) · [Structured exact source](atlas.json) · [Template](template.html) · [Build](atlas.py) · [Build log](atlas.log) · [Pixel and interaction tests](render.py) · [Render log](render.log)

* [01 · Budget](figures/budget.png) · Walk either full path and compare overflow charges.
* [02 · Prices](figures/prices.png) · Test fractional purchases and read the long parity masks.
* [03 · Weights](figures/weights.png) · Pick any tape and inspect each ancestor.
* [04 · Graphs](figures/graphs.png) · Compare exact-class growth and conditional stops.
* [05 · Matching](figures/matching.png) · Inspect the two-sample shear and four-sample circuit clock.
* [06 · Contact](figures/contact.png) · Switch installed rails or examine a bypass and a substituted receipt.
* [07 · Sparse taps](figures/sparse.png) · Compare projections, repeated events and the sharp opposing pair.
* [08 · Word cube](figures/cube.png) · Reveal the product that distinguishes two full faces.
* [09 · Limits](figures/limits.png) · Change the assumptions of a proposed reduction.
* [10 · Rank cuts](figures/boost.png) · Trace all six cuts. [Proof](BOOST.md) · [Generator](boost.py) · [Exact ranks](boost.json) · [Log](boost.log).

The atlas serializes large counts as decimal strings for browser precision. The original JSON files retain the exact records. Pixel replay uses Python 3.12 with Playwright 1.62.0 and Chromium 156.0.8078.79 on the same fonts. On a different platform regenerate locally with python3 -IB render.py --write. The structural clocks do not include the optional offline visualization or exhaustive test drivers.

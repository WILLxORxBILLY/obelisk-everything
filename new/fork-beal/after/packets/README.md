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

Use the [original pinned CLI](../../native/README.md#reproduction-and-limits) and [StandardReplay](../../standard/README.md#unedited-native-certificates) as in Report 13. From outside a checkout set OBELISK_PEER_REPO to a local repository with Blueprint 4612506b. The isolated dependency run omits only the unused StandardComplexity import. StandardReplay verifies the unedited export separately. Every one of the 14 judgments is reversed individually. The 22 handwritten dependency reports cover the named lemmas. General algorithms, reductions and clocks are written proofs with finite controls. Five of nine Claude tips advanced at this report's start. The pins include the additional research lanes.

~~~sh
set -eo pipefail
python3 -IB verify.py /path/to/mathlib4 | diff -u rebuild.log -
for name in site quadratic dual matching forest; do python3 -IB "$name.py" | diff -u "$name.log" -; done
(cd native && python3 -IB verify.py "$BIN" --kernel "$KERNEL" | diff -u verify.log -)
(cd native && python3 -IB peer.py "$BIN" | diff -u peer.log -)
~~~

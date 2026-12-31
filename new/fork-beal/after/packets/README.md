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

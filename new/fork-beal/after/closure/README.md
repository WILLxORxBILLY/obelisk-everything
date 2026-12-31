# Report 16 · Verification index

[Report](REPORT.md) · [Study](../../README.md) · [Starting branch pins](pins.tsv) · [Provenance](../../PROVENANCE.md)

* [Signed descent](CLOSURE.md) · [Common multiset](COMMON.md) · [Lean support](Polar.lean) · [Dependencies](Polar.log) · [Program](polar.py) · [Data](polar.json) · [Tests](polar.log)

Use the [Report 15 environment](../lift/README.md) with Python 3.12, Lean 4.36.0 and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. General reductions are written proofs. Scripts and Lean verify the indicated instances and supporting propositions.

~~~sh
set -eo pipefail
lean -j2 -DwarningAsError=true Polar.lean | diff -u Polar.log -
python3 -IB polar.py | diff -u polar.log -
~~~

* [G1–6 · Graph responses](graph/README.md) · [New proof](graph/Graph.lean) · [Source check](graph/source.py) · [Seven checks at Claude’s pin](graph/source.log) · [Graph data](graph/graph.json) · [Rerun](graph/README.md#g6-replay-and-scope)

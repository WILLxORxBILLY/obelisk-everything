# 15 · Lifted observations and certified selection

[Report](REPORT.md) · [Study](../../README.md) · [Starting pins](pins.tsv) · [Historical provenance](../../PROVENANCE.md)

* [L1–5 · Compiler](LIFT.md) · [Code](lift.py) · [Cases](lift.json) · [Results](lift.log) · [Lean](Lift.lean) · [Dependencies](Lift.log)
* [B1–5 · Separation](BARRIER.md) · [Code](barrier.py) · [Cases](barrier.json) · [Results](barrier.log) · [Lean](Barrier.lean) · [Dependencies](Barrier.log)

Use the [Report 14 environment](../packets/README.md) with Python 3.12, Lean 4.36.0 and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Each #print axioms reports the dependencies of one supporting lemma. General compiler, separation and clock proofs are written mathematics with separate finite executions.

~~~sh
set -eo pipefail
for name in lift barrier; do python3 -IB "$name.py" | diff -u "$name.log" -; done
for name in Lift Barrier; do lean -j2 -DwarningAsError=true "$name.lean" | diff -u "$name.log" -; done
~~~

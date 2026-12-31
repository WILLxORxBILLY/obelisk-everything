# 12 · Uniform repair of exclusion

[Numbered report](REPORT.md) · [Report 11](../pure/REPORT.md) · [Study](../../README.md) · [Provenance](../../PROVENANCE.md)

* [Reversible capacities](CAPACITY.md) · [Lean](Capacity.lean) · [Dependency check](Capacity.log) · [Test](route.py) · [Data](route.json) · [Log](route.log)
* [Program quantifiers and sparse features](GRID.md) · [Test](grid.py) · [Data](grid.json) · [Log](grid.log)
* [Group optimality and native replay](native/README.md) · [Source](native/Buckets.obl) · [Results](native/verify.log) · [Complete models](native/fixtures.json) · [Lean](native/Route.lean) · [Dependencies](native/Route.lean.log)
* [Two-level theorem](NESTED.md) · [Lean](Nested.lean) · [Dependencies](Nested.log) · [Controls](obstruction.py) · [Data](obstruction.json) · [Results](obstruction.log)
* [Packing precision](PRECISION.md) · [Lean](Precision.lean) · [Dependencies](Precision.log) · [Controls](tight.py) · [Data](tight.json) · [Results](tight.log)
* [Branch pins](pins.tsv) compare all nine remote Claude heads with Report 11. Six advanced. See Report 12 §4 for the scope of the new One Bit Witness result.

## Reproduction

Use Python 3.12, Lean 4.36.0 and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Follow the [native instructions](native/README.md#5-rebuild-and-scope) for the additional pinned CLI, kernel and StandardReplay modules. Run from here.

~~~sh
set -eo pipefail
python3 -IB verify.py /path/to/mathlib4 | diff -u rebuild.log -
for name in grid route obstruction tight; do python3 -IB "$name.py" | diff -u "$name.log" -; done
(cd native && python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/kernel | diff -u verify.log -)
~~~

[The proof driver](verify.py) checks warnings, dependency reports and joint import from a fresh build directory. [Build log](rebuild.log). Isolated native certification needs the unused StandardComplexity import removed. The full StandardReplay setup replays the unedited export separately. The asymptotic, complexity, translation and program-existence results are written deductions. Each note specifies its formal and numerical scope. Data generators verify saved bytes by default. Use --write for intentional changes and regenerate dependent data in order.

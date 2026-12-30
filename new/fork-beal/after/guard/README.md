# 10 · Guarded search on disclosed circuits

[Report 09](../factor/REPORT.md) · [Study](../../README.md) · [December 21 ledger](../../PROVENANCE.md)

The contract asks for at least one enabled seed, traced back to the original disclosed gates. The starting revision is 77517c73ca62de32de7e17e91ad4b2b8122788ab. The results here are independent deductions. No new Obelisk operation or foundational assumption is used.
* [One witness and almost full input sets](ONE.md) · [Extractor counting in Lean](Rows.lean) · [Exact sampler](rows.py) · [Data](rows.json) · [Replay](rows.log).
* [All-field obstruction](BAND.md) · [Explicit circuit](band.py) · [Data](band.json) · [Replay](band.log).

* [Joint list theorem](LISTS.md) · [Lean packing](Packing.lean) · [11-bit control](phases.py) · [Data](phases.json) · [Log](phases.log).
* [Modular obstruction](RESIDUE.md) · [Mask and histogram checks](residue.py) · [Data](residue.json) · [Log](residue.log).
* [Native section, cost and conflicting queries](native/README.md) · [Obelisk](native/Route.obl) · [Paid face](native/Face.obl) · [Lean on all rectangles](native/Orthogonal.lean) · [Native replay](native/verify.log).
* [General triangular minor](Triangular.lean) · [Joint Lean replay](rebuild.log).

## Replay

Use Python 3.12.14, Lean 4.36.0 and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Run here. [The native instructions](native/README.md) specify the additional compiler, dictionary and StandardReplay dependencies.

~~~sh
set -eo pipefail
python3 -IB verify.py /path/to/mathlib4 | diff -u rebuild.log -
for name in phases residue rows band; do python3 -IB "$name.py" | diff -u "$name.log" -; done
(cd native && python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -)
~~~

The proof driver compiles in a fresh directory with warnings as errors, checks dependency reports and imports all handwritten modules together. The general algorithms, asymptotic estimates, complexity equivalences and translations are written proofs. The finite native controls test actual syntax and every single reversed judgment. No claim relies on a hidden oracle answer.

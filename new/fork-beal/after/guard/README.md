# 10 · Guarded search on disclosed circuits

**[Numbered report](REPORT.md) · [Interactive atlas](atlas.html) · [Source data](atlas.json)**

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

## Interactive and static evidence

[Standalone explorer](atlas.html) · [Template](template.html) · [Bundler](atlas.py) · [Bundler log](atlas.log) · [Render and test driver](render.py) · [Browser log](render.log). The offline explorer embeds the checked JSON from each fixture. Run with Playwright 1.62.0, Chromium 156.0.8078.79 at /usr/bin/chromium and Liberation fonts for byte-identical screenshots.

~~~sh
set -eo pipefail
python3 -IB atlas.py | diff -u atlas.log -
python3 -IB render.py | diff -u render.log -
~~~

The default runs verify saved bytes. For intentional regeneration use --write on phases.py, residue.py, band.py, rows.py, then atlas.py and render.py. The graph fixture enumerates actual gates on the small graph and computes resource counts from the explicit graph generator at larger scales. The extractor fixture uses small hyperplanes. It does not instantiate the asymptotic extractor. The phase fixture uses exact counts to simulate legal threshold lists. The algorithms do not have an assumed counting oracle.

[One witness](figures/witness.png) · [Threshold pruning](figures/pruning.png) · [Rare misses](figures/rows.png) · [Graph](figures/circuit.png) · [Triangular minor](figures/rank.png) · [Residue masks](figures/residues.png) · [Proof limits](figures/limits.png)

[Branch comparison](pins.tsv) records the nine Claude heads read at the start of this increment against the earlier study inventory. The provenance for the actual native semantics remains in [the source ledger](../../PROVENANCE.md) and [native notes](native/README.md).

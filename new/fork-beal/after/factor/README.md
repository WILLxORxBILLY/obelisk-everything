# Report 09 · Disclosed gates and witness recovery

**[Numbered report](REPORT.md) · [Interactive atlas](atlas.html) · [Exact data](atlas.json)**

[Report 08](../propose/REPORT.md) · [Study](../../README.md) · [Source ledger](../../PROVENANCE.md)

* [Native product elimination and verified sections](native/README.md) includes the exact tagged model set, an impossible port and a collision of histories. [Lean](native/Sections.lean) · [Obelisk](native/Stages.obl) · [Log](native/verify.log).
* [Obstruction for exact support in every raw order](SHIFT.md) includes the disjoint-fibre construction and a separate approximate support estimate. Run **python3 -IB shift.py | diff -u shift.log -** here with pipefail. [Source](shift.py) · [Data](shift.json) · [Log](shift.log).

These results concern methods of constructing witnesses. No exclusion collapse or separation is assumed.

## Compilation and scope

* [1. Synthesis proof and algorithm](COMPILE.md) · [2. All-split obstruction and guarded rewrite](SWITCH.md) · [3. Affine transcripts](PARITY.md) · [4. History theorem and cross-reading](RESOURCES.md).
* [Compiler](linear.py) · [Control driver](control.py) · [Exact bit strings, models, ranks and reversals](control.json) · [Log](control.log). The 9-bit and 33-bit controls use the stated finite lists of shifts. They test the layout, extraction and gluing, without substituting finite estimates for the asymptotic proof. The 9-bit control compares all 512 words on all nine circuits. The 33-bit search compiles the four guard branches directly and checks the source models. The binary expansion of the order-three extension-field transform is checked through eight pairs.
* [Lean](Rep.lean) · [Log](Rep.log) · [Rebuild driver](verify.py) · [Joint import](rebuild.log). The new modules check row transfer, actual representative recovery, product distributivity and the section controls. Algorithms, time bounds, estimates, asymptotic obstructions and the general history theorem are written proofs. [History data](history.json) · [Replay](history.log).

Run here with Python 3.12, Lean 4.36.0 and Mathlib at fc4f59e577feb1a4956671bc04ac18aaaf8cd842. The native run additionally uses the pinned CLI, dictionary and StandardReplay path in the [native replay notes](native/README.md).

```sh
set -eo pipefail
python3 -IB verify.py /path/to/mathlib4 | diff -u rebuild.log -
for t in shift control history parity family; do python3 -IB "$t.py" | diff -u "$t.log" -; done
(cd native && python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -)
```

## Parity restrictions

[3. After arbitrary affine readings](PARITY.md) sharpens the single-split obstruction. [Grid.lean](Grid.lean) proves the kernel of the exponential dot-product matrix is trivial in every dimension over a field with the chosen element different from one. Apply it to an element of order three. [Dependency log](Grid.log) · [Grid and weight checks](parity.py) · [Data](parity.json) · [Log](parity.log). Run **python3 -IB parity.py | diff -u parity.log -**. The asymptotic pivot argument and the finite-field rank comparison are written proofs.

## Uniform construction and figures

[Source and recognizer](family.py) · [Symbolic lengths](family.json) · [Log](family.log). The two asymptotic families use explicit finite-field lists. The builder emits their literal syntax on request. Even the first asymptotic parameters require a very large output. The replay computes the lengths symbolically, verifies the count of zero shifts by direct enumeration in small fields, and exercises literal recognition and restriction handling on the compact shift list. In a field of order 2^d, the number of elements of exact degree e for e dividing d is 2^e less the counts at proper divisors of e. For each such element the first l powers span min(l,e) dimensions. This determines the number of orthogonal multipliers and hence the exact total edge count. No giant instance is claimed to have run.

[Source template](template.html) · [Bundle](atlas.py) · [Data check](atlas.log) · [Browser replay](render.py) · [Render log](render.log). The interactive file embeds its data with no network dependency. Use Python 3.12.14, Playwright 1.62.0, Chromium 156.0.8078.79 at /usr/bin/chromium and Liberation fonts for byte-identical PNGs. Default runs verify saved artifacts. To regenerate, pass --write to the individual data scripts before atlas.py and render.py, passing --write to these last two as well.

```sh
set -eo pipefail
python3 -IB atlas.py | diff -u atlas.log -
python3 -IB render.py | diff -u render.log -
```

[Circuit](figures/circuit.png) · [Cut ranks](figures/rank.png) · [Parity](figures/parity.png) · [Ports](figures/ports.png) · [Product budget](figures/budget.png) · [Histories](figures/history.png) · [Proof limits](figures/scope.png)

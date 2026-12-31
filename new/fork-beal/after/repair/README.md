# 12 · Uniform repair of exclusion

[Numbered report](REPORT.md) · [Report 11](../pure/REPORT.md) · [Study](../../README.md) · [Provenance](../../PROVENANCE.md)

* [Reversible capacities](CAPACITY.md) · [Lean](Capacity.lean) · [Dependency check](Capacity.log) · [Test](route.py) · [Data](route.json) · [Log](route.log)
* [Program quantifiers and sparse features](GRID.md) · [Test](grid.py) · [Data](grid.json) · [Log](grid.log)
* [Group optimality and native replay](native/README.md) · [Source](native/Buckets.obl) · [Results](native/verify.log) · [Complete models](native/fixtures.json) · [Lean](native/Route.lean) · [Dependencies](native/Route.lean.log)
* [Two-level theorem](NESTED.md) · [Lean](Nested.lean) · [Dependencies](Nested.log) · [Controls](obstruction.py) · [Data](obstruction.json) · [Results](obstruction.log)
* [Packing precision](PRECISION.md) · [Lean](Precision.lean) · [Dependencies](Precision.log) · [Controls](tight.py) · [Data](tight.json) · [Results](tight.log)
* [Branch pins](pins.tsv) compare all nine remote Claude heads with Report 11. Six advanced. See Report 12 §4 for the scope of the new One Bit Witness result.

## Visual atlas

[Open the eight-view atlas](atlas.html) locally in a browser. No network requests or installation are needed for the explorer. The [combined records](atlas.json) embed the data from the five generators. [Template](template.html) · [Assembler](atlas.py) · [Assembly check](atlas.log) · [Browser checks](render.py) · [Render log](render.log).

| Static plate | What to try in the explorer | Proof |
|---|---|---|
| [01 · Repair](figures/repair.png) | Change the error direction and precision, follow a highlighted pair and compare the child sum with its parent. | [C2–C4](CAPACITY.md) |
| [02 · Sparse forms](figures/features.png) | Shift the product by one and compare its zeros with the minimum deletions in the raw dictionary. | [G2](GRID.md#g2-sharp-failure-of-raw-sparse-features) |
| [03 · Witnesses](figures/blocks.png) | Select a mixed restriction. Change the suffix from zero to one and read the full tagged model. | [Native §4](native/README.md#4-disclosed-source-controls) |
| [04 · Group cost](figures/groups.png) | Change the number inspected and the two budgets. Follow a slot through the five switches. | [Native §§2–3](native/README.md) |
| [05 · Precision](figures/precision.png) | Move from four to five accepting words. Inspect both circuits and the product cost at different clause counts. | [P1–P4](PRECISION.md) |
| [06 · Nesting](figures/growth.png) | Change any one address in a protected region. Check where the parent transcript first breaks. | [N6–N7](NESTED.md) |
| [07 · Menus](figures/menu.png) | Start from the tie and change the third cell while keeping a blocker. | [N2 and N7](NESTED.md) |
| [08 · Scope](figures/limits.png) | Compare the contract, the specified wrapper and the extra estimates. | [C1](CAPACITY.md#c1-implementation-choice) |

## Reproduction

Use Python 3.12, Lean 4.36.0 and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Follow the [native instructions](native/README.md#5-rebuild-and-scope) for the additional pinned CLI, kernel and StandardReplay modules. The last render test uses Playwright 1.62.0 with system Chromium 156.0.8078.79 at /usr/bin/chromium. Pixel comparisons are exact and require the same browser, fonts and platform. Use python3 -IB render.py --write on another platform to regenerate the PNGs and run the interaction tests. Run from here.

~~~sh
set -eo pipefail
python3 -IB verify.py /path/to/mathlib4 | diff -u rebuild.log -
for name in grid route obstruction tight atlas render; do python3 -IB "$name.py" | diff -u "$name.log" -; done
(cd native && python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/kernel | diff -u verify.log -)
~~~

[The proof driver](verify.py) checks warnings, dependency reports and joint import from a fresh build directory. [Build log](rebuild.log). Isolated native certification needs the unused StandardComplexity import removed. The full StandardReplay setup replays the unedited export separately. The asymptotic, complexity, translation and program-existence results are written deductions. Each note specifies its formal and numerical scope. Data generators verify saved bytes by default. Use --write for intentional changes and regenerate dependent data in order.

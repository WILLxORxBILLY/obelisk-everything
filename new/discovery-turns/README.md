# Exact minimum turn cost of a 38-reading panel

**55 turns, down from 74.** All 5,806,080 valid panels of minimum size have been classified. Six attain 55. All six respect the three-turn limit at every location. Removing that limit leaves the optimum unchanged. [Download the six plans](data/minima.json) · [One directly executable route list](native/panel.json) · [Cost table](data/profiles.json)

Each reading is one exact signed coefficient of an unchanged member of the [4,320-state bank](../discovery-recursion/STATE.md). The panel is fixed before the first read. As in the [74-turn measurement convention](../discovery-37/REPEAT.md), start each pullback at any of the ten original readers and charge one per original actor. Sum the independent shortest route lengths. The result prices 38 readings at that convention. It does not price sequential reuse of a moving atlas, sharing intermediate turns across separate observations, noisy inference or physical acquisition.

![Total cost and center dependence](plate.png)

## What forces the answer

1. The [previous theorem](../discovery-37/EXCLUSION.md) forces at least 38 fixed readings by exhibiting equal records with different required answers below that size. Here we condition on size 38.
2. The [new census](CENSUS.md) classifies every feasible panel before imposing a price. A support with just four hits forces a reference point at which all incident supports have exactly four. The remaining excess has the form of two point pencils. Exhaustion forces both points to coincide. A [second solver](SECOND.md) works directly on missing sign distinctions without assuming the two pencils and reproduces all 17 normalized completions.
3. The [structure theorem](FACTORS.md) turns optimization into two independent choices at a common center. Choose one of 672 spanning sets in a quotient and take both lifts of each of its 15 points. Choose one of 64 ovoids through the center and take the other eight points. Every combination works. Each panel has a unique center and decomposition. There are 135 × 672 × 64 choices.
4. [Direct synthesis](factors.py) from the ten cases gives the minimum of 47 turns for the pairs plus 8 for the exterior **at either winning center**, grades 6 and 33. Each has three optimal pair choices and one exterior choice. Optimizing the halves at different centers gives an unattainable 46 + 5. [Full orbit traversal](ORBIT.md) independently reproduces the complete distribution. Four panels cost 56.
5. [Native and Lean replay](NATIVE.md) checks the grade turns, all minimizing panels and deletions, the final force decision, route potential and component price bound. The full proof uses incidence mathematics and finite enumeration outside Lean. The analytical choices, algorithms and search orders are supplied methods. The original charge, otherness, turn and force rules determine the bank and what preserves the answer under the stated contract.

## Using the plans

In [minima.json](data/minima.json) each entry gives a center, total pair price, exterior price, multiplicity of shortest routes and a plan. Its first 30 rows are the lifted pairs and the final eight are exterior. A row contains the target grade, initial reader, list of actors in pullback order and the sign correction bit. Use the ten historical cases in order for that reference. In [panel.json](native/panel.json) the same row format is sorted by grade. The six minimizers use either seven zero-turn, twelve one-turn, fourteen two-turn and five three-turn readings, or seven, eleven, sixteen and four respectively.

## Replay

Use a checkout with history, CPython 3.12.14 with assertions, GCC 14.2, Lean 4.15.0, Linux x86-64, Matplotlib 3.10.8 and DejaVu Sans. The original [engine build](../force-discovery/build.sh) needs Cargo and Swift. A prepared binary can be reused. [Measured ledger](bill.json) · [Individual receipts](ledger/) · [Detached replay and handoff](REPEAT.md)

```bash
git fetch origin 1f86809486d83a35fc0c2828353fcb285ba6edd9
cd new/discovery-turns
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
bash verify.sh
python3 -B bill.py | diff -u bill.json -
```

[verify.sh](verify.sh) verifies the manifest, replays the original files with the documented [reader compatibility pass](../discovery-37/README.md), regenerates the signed bank and routes, checks both extension methods and the independent orbit, synthesizes the six plans without a seed, checks Lean and native outputs and reproduces the figure. Only historical runtime samples are retained as measurements. To synthesize just the plans after the theorem, run the following from this directory with the same source commit available.

```bash
out=$(mktemp -d)
OUT="$out" PYTHONPATH=../discovery-37 python3 -B factors.py
diff -qr data "$out"
```

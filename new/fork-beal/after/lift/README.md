# 15 · Lifted observations and certified selection

[Report](REPORT.md) · [Study](../../README.md) · [Starting pins](pins.tsv) · [Historical provenance](../../PROVENANCE.md)

* [L1–5 · Compiler](LIFT.md) · [Code](lift.py) · [Cases](lift.json) · [Results](lift.log) · [Lean](Lift.lean) · [Dependencies](Lift.log)
* [B1–5 · Separation](BARRIER.md) · [Code](barrier.py) · [Cases](barrier.json) · [Results](barrier.log) · [Lean](Barrier.lean) · [Dependencies](Barrier.log)

Use the [Report 14 environment](../packets/README.md) with Python 3.12, Lean 4.36.0 and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Each #print axioms reports the dependencies of one supporting lemma. General compiler, separation and clock proofs are written mathematics with separate finite executions.

~~~sh
set -eo pipefail
for name in lift barrier switch; do python3 -IB "$name.py" | diff -u "$name.log" -; done
for name in Lift Barrier Grid; do lean -j2 -DwarningAsError=true "$name.lean" | diff -u "$name.log" -; done
~~~

* [Six-bin PairFold](PAIR.md) · [Code](pair.py) · [Matrices and controls](pair.json) · [Log](pair.log) · [Lean](Pair.lean) · [Dependencies](Pair.log)
* [Adaptive stopping](STAR.md) · [Optimizer](star.py) · [Cases](star.json) · [Log](star.log)
* [Reversible and tagged histories](ORDER.md) · [Decoder](order.py) · [Cases](order.json) · [Log](order.log) · [Lean](Order.lean) · [Dependencies](Order.log)
* [Selection](native/Choose.obl) · [Capture](native/Tap.obl) · [Generate inverse tapes](native/emit.py) · [Native tests](native/verify.py) · [Controls](native/runs.json) · [Raw export](native/Choose.raw.lean) · [Dependencies](native/Choose.lean.log) · [All results](native/verify.log)
* [Fresh joint Lean build](verify.py) · [Log](rebuild.log)

Use the [pinned CLI](../../native/README.md#reproduction-and-limits) and [StandardReplay](../../standard/README.md#unedited-native-certificates). As before the isolated build drops the unavailable unused StandardComplexity import, and the full certificate replay checks the unedited export. Native execution uses a fixed host schedule to deliver measured words and route generated circuits as specified in P4.

~~~sh
python3 -IB verify.py /path/to/mathlib4 | diff -u rebuild.log -
for name in pair star order; do python3 -IB "$name.py" | diff -u "$name.log" -; done
(cd native && python3 -IB verify.py "$BIN" --kernel "$KERNEL" | diff -u verify.log -)
~~~

* [S1–5 · Higher degrees and grid barrier](SWITCH.md) · [Code](switch.py) · [Cases](switch.json) · [Log](switch.log) · [Lean](Grid.lean) · [Dependencies](Grid.log)

* [F1–3 · Literal Force bridge](BRIDGE.md) · [CNF compiler](bridge.py) · [Models](bridge.json) · [Log](bridge.log) · [Switches](blocks.py) · [Lengths](blocks.json) · [Log](blocks.log) · [Lean](Packet.lean) · [Dependencies](Packet.log)

Run both Python checks from this directory.

~~~sh
for name in bridge blocks; do python3 -IB "$name.py" | diff -u "$name.log" -; done
~~~

## Offline atlas

[Interactive HTML](atlas.html) · [Data](atlas.json) · [Template](template.html) · [Assembler](atlas.py) · [Output](atlas.log) · [Render tests](render.py) · [Checks](render.log)

| Plates | Subject |
|---|---|
| [01](figures/eliminate.png) · [02](figures/grids.png) · [03](figures/covers.png) | Elimination, grid prices, limits on exact covers |
| [04](figures/choose.png) · [05](figures/decode.png) · [06](figures/necessity.png) | Mask selection, live arithmetic replay of logged packets, ten necessary readings |
| [07](figures/custody.png) · [08](figures/order.png) | Custody boundary, reversible order and tagged moments |
| [09](figures/force.png) · [10](figures/cube.png) · [11](figures/scope.png) | Population prefixes, switch panel comparisons and dependencies |

~~~sh
python3 -IB atlas.py | diff -u atlas.log -
python3 -IB render.py | diff -u render.log -
~~~

Use Playwright for Python with /usr/bin/chromium, version in the log. Pixel identity requires the recorded browser and matching system fonts. The atlas embeds the data, formatting integers outside the JavaScript safe range as decimal strings. No connection is needed. The browser computes the host inverse on demand from the recorded test data. Physical acquisition is simulated in the native tests. All reported hypotheses and limitations are in the linked proofs.

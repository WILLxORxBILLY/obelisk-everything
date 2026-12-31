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

* [N1–4 · Derivative norms and clique separation](NORM.md) · [Program](norm.py) · [Data](norm.json) · [Results](norm.log)

~~~sh
python3 -IB norm.py | diff -u norm.log -
~~~

| Side | Source | Reply | Formula | Witness |
|---|---|---|---|---|
| 6 | [source](case6.source.gz) | [reply](case6.reply.gz) | [cnf](case6.cnf.gz) | [model](case6.model.gz) |
| 10 | [source](case10.source.gz) | [reply](case10.reply.gz) | [cnf](case10.cnf.gz) | [model](case10.model.gz) |
| 16 | [source](case16.source.gz) | [reply](case16.reply.gz) | [cnf](case16.cnf.gz) | [model](case16.model.gz) |

* [A1–5 · Selective aperture](aperture/README.md) · [Window](aperture/Window.obl) · [Guard](aperture/Guard.obl) · [Native data](aperture/runs.json) · [All replay commands](aperture/README.md#a5-reproduction)
* [Joint Lean rebuild](verify.py) · [Dependencies](rebuild.log)

~~~sh
python3 -IB verify.py /path/to/mathlib4 | diff -u rebuild.log -
~~~

* [Mass profile](MASS.md) · [Lattice census](lattice.py) · [Data](lattice.json) · [Log](lattice.log)

~~~sh
python3 -IB lattice.py | diff -u lattice.log -
~~~

* [Production, recognition and affine access](FRONTIER.md) · [Unrestricted partition enumeration](width.py) · [All three-bit results](width.json) · [Output](width.log)

~~~sh
python3 -IB width.py | diff -u width.log -
~~~

## Offline atlas

[Interactive HTML](atlas.html) · [Embedded data](atlas.json) · [Template](template.html) · [Assembler](atlas.py) · [Log](atlas.log) · [Render tests](render.py) · [Checks](render.log)

| Plates | Inspect |
|---|---|
| [01](figures/sign.png) · [02](figures/eliminate.png) · [03](figures/walk.png) · [04](figures/price.png) | Orientation, dense overlaps, the actual capacity walk and asymptotic pricing |
| [05](figures/orbits.png) · [06](figures/width.png) · [07](figures/cube.png) | Colour orbits, width and the surviving affine answer cube |
| [08](figures/taps.png) · [09](figures/guard.png) | Actual measured differences and thirteen window controls |
| [10](figures/mass.png) · [11](figures/cnf.png) · [12](figures/scope.png) | Change the mass and retained slots, inspect CNF prefixes, trace dependencies |

~~~sh
python3 -IB atlas.py | diff -u atlas.log -
python3 -IB render.py | diff -u render.log -
~~~

Use Playwright for Python and /usr/bin/chromium with the recorded browser version and fonts for exact PNG replay. No network connection is needed by the HTML. The two mathematical source replays use distinct Lean versions as indicated in G6. Native evidence uses the pinned evaluator of the [parent study](../../native/README.md) and [StandardReplay](../../standard/README.md). No task here changes the underlying language.

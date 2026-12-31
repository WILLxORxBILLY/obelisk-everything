# Report 19 · Verification index

[Numbered proof](REPORT.md) · [Study](../../README.md) · [Peer pins](pins.tsv) · [Pinned object manifest](objects.json)

This study starts at [Report 18](../normal/REPORT.md) on `codex/fork-beal-saturation-24d3d68`. All label numbers are one-based in the fixed [entropy 36 order](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/descent.json). The packet, original transport lengths, nonlinear census and historical weights are peer inputs. The future theorem, compatibility and private feedback arguments are developed here.

* [Source reconstruction](source.py) · [receipt](source.log) · [inputs](origin.json). Replay all eight names and return each actual register, then verify the supplied packet. A Git clone containing the objects in the manifest is required.
* [Independent census](census.py) · [check](census.log) · [data](census.json). Exact integer counts and rational losses. No sampling.
* [General Lean theorem](Future.lean) · [scope](FUTURE-SCOPE.md) · [axiom log](Future.log) · [clean build](verify.py). The code checks the mathematical interface, independently of the native implementation.

From this folder in the [Report 18 environment](../normal/README.md#full-replay) run

~~~sh
set -eo pipefail
python3 -IB source.py "$REPO" | diff -u source.log -
python3 -IB census.py | diff -u census.log -
python3 -IB verify.py "$M" | diff -u rebuild.log -
~~~

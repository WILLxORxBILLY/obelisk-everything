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

## Execution and pricing

* [Installed expression](Seam.obl) · [lowering](emit.py) · [section ledger](cost.json) · [emission](emit.log). [Independent replay](native.py) checks native binding costs, every named transport stage, labels, service and counterfactuals. [Log](native.log) · [exact results](native.json).
* [Kernel transcription](kernel.py) · [closed proofs](Seam.lean) · [log](Seam.log). A packed Nat has one bit per phase. A cell is its bitset. `split` intersects with a question and its complement and discards empty cells. `covers` checks every target on each remaining cell. `force` classifies exactly the selected slice. The generator specializes the physical formulas and parses Boolean reads and terminal claims. Lean decides these calculations by kernel reduction, including the 512-bit tape, 17 label tables and both physical returns. The transcription and its correspondence with native syntax are outside the proof. The other five Lean files prove general laws.
* [Common-model audit](common/README.md) includes 109 historical native judgments and individual reversals, the shifted word proof, all 720 shortest schedules and the visibility of actual cost. [Product proof](paid/README.md) gives the 17 prices and scope of the finite C++17 exclusions.

From this directory also run

~~~sh
python3 -IB emit.py | diff -u emit.log -
python3 -IB kernel.py | diff -u kernel.log -
python3 -IB native.py "$BIN" | diff -u native.log -
python3 -IB common/peer.py "$REPO" "$BIN" | diff -u common/peer.log -
python3 -IB common/bill.py | diff -u common/bill.log -
python3 -IB paid/check.py | diff -u paid/check.log -
~~~

[One-bit feedback](feedback.py) · [data](feedback.json) · [replay](feedback.log) · [cycle criterion](Edges.lean) · [dependencies](Edges.log). Run `python3 -IB feedback.py | diff -u feedback.log -`. Section 6 of the proof analyzes an encoder after a reset. The final expression uses the two-product encoder from section 9 on the live public scratch, and reuses just the emitted reply bit in its private update.

## Interactive atlas and plates

Open [atlas.html](atlas.html) locally. All [source data](atlas.json) are embedded. Change the phase, erase the tag, change the bank, test a public menu, or alter one feedback rule and follow an odd closed path. [Generator](atlas.py) · [template](template.html) · [generation log](atlas.log) · [browser checks](render.py) · [receipt](render.log). The browser independently evaluates 8,704 circuit rows, chronological widths and the edge equations. A plate with altered toggles is deliberately inconsistent.

| Physical and logical cuts | Reuse and counterexamples |
|---|---|
| [Tape, transport, bank and reverse](figures/transport.png) | [Phase and projection](figures/phase.png) |
| [All prices](figures/paid.png) · [Six-gate proof for 1](paid/STRIP.md) | [Disclosure of actual movement](figures/leak.png) |
| [Joint menus](figures/join.png) | [Force and refusal](figures/force.png) |
| [One-bit feedback](figures/feedback.png) | [Closed-path obstruction](figures/cycles.png) |

## Full replay

From `new/fork-beal/after/joint` run `bash replay.sh`. The [script](replay.sh) rebuilds and compares all checks, with no write flags. Use Python 3.12, g++ with C++17, Playwright with `/usr/bin/chromium` (version in the render receipt), Lean 4.36.0, and the following absolute paths.

* `REPO` points to an Obelisk repository containing all commits in [source objects](objects.json), the [historical log](common/peer.log) and the [clock log](common/clock.log). Remote archival ZIP files alone do not carry Git history.
* `M` points to a built mathlib checkout at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` with dependencies. The verifier sets its own temporary Lean search path.
* `BIN` points to the original [native CLI](../../native/README.md) with the digest in [native.log](native.log). This is a replay of the installed implementation. No extension to its vocabulary or interpreter is required.

For a different local binary or renderer, distinguish version and image-byte differences from failed mathematical assertions. The exact comparison deliberately includes the binary digest, Chromium version and PNG bytes. To regenerate the atlas in a separate copy run `python3 -IB atlas.py --write` and `python3 -IB render.py --write`. Source pins, software dependencies and hardware assumptions lie outside the Lean derivations.

## Final common-model update

[Order without a clock](figures/order.png) · [Lean](common/Return.lean) · [dependencies](common/Return.log) · [exhaustive replay](common/clock.py) · [data](common/clock.json) · [log](common/clock.log). The last two peer updates to the framework and language in the clock log supplement the starting pins. The script runs the pinned many-question checks, reconstructs the clock distinction from the published Common_1 and tests the two return contracts. It exercises a private alternative controller on the retained list, with no change to the single published native expression. See section 11 of the report.

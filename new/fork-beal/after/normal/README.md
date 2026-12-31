# Report 18 · Verification index

[Proof report](REPORT.md) · [Previous result](../reuse/FOUR.md) · [Peer comparison at start](pins.tsv) · [Study](../../README.md)

In the **obl research** study on `codex/fork-beal-saturation-24d3d68`, starting at `c8ae8895e9f8544b79f5272766e5e8bdbb7f05cc`. The fourth-moment equivalence and adaptive frame acquisition are inputs from Report 17. The new results concern recognition, composition, Force, extension gates and verification under a certified family promise. No new operational primitive or claim of physical attestation.

* [normal.py](normal.py) takes a disclosed calibrated cube. It builds and checks a canonical certificate, compiles Boolean circuits, solves joint Force and synthesizes scalar parities. [Exact fixtures](normal.json), [generated program](Section.obl), [checks](normal.log). The integer masks for tensors in JSON are decimal strings. Native columns are initialized mathematical cases.
* [Incidence.lean](Incidence.lean) imports [Four](../reuse/Four.lean). [Dependencies](Incidence.log). [Flow.lean](Flow.lean) proves the component dependency criterion under explicit local interfaces. [Scope](FLOW-SCOPE.md), [dependencies](Flow.log).
* [verify.py](verify.py) checks the pinned Lean and mathlib versions, rebuilds into an empty temporary directory, checks the dependencies and imports all modules together. [Log](rebuild.log). The printed standard logical dependencies give no computational oracle.

For the core replay use the [Report 17 environment](../reuse/README.md), then from this folder

~~~sh
set -eo pipefail
python3 -IB verify.py "$M" | diff -u rebuild.log -
python3 -IB normal.py "$BIN" | diff -u normal.log -
~~~

The general proofs in the report are written mathematics. The Lean proofs support the specified subclaims. The Python code, lowering, native process and operating environment are outside the Lean proofs.

### Extensions and exact controls

* [Formal incidence scope](INCIDENCE-SCOPE.md). [Context theorem](CONTEXT.md) with [executable explorer](paths.py), [output](paths.json) and [checks](paths.log). [Point.lean](Point.lean) proves both directions of pointed agreement and Force for the unary gate language under an explicit coordinate interface, including singleton selection, filtering and the essential-input support law. Section 5 derives these hypotheses for actual frames by products of literals and flipping input bits. [Log](Point.log). The higher-arity extension, degree equality, width and sharp tree constructions are written proofs.
* [Native study](native/README.md) includes the full tree-cost proof, Lean degree bound, tuple and gate restrictions, complete generated Force exports, independent finite solver, actual turn bodies and resource ledgers. Run its four Python checks and compare to its versioned logs. [Degree.lean](native/Degree.lean) is also in the joint build.
* [Confidence proofs](HOLDOUT.md), [pinned peer replay](source.py), [source hashes](source.log), [direct determinant and panel checks](bill.py), [data](bill.json), [run](bill.log) and [Parity.obl](Parity.obl). From this directory run `python3 -IB source.py "$REPO"` with the original repository containing `b75db6c6541121c9947ecf9f57b0ab9d321d5cfa`, `python3 -IB paths.py` and `python3 -IB bill.py "$BIN"`, comparing to the respective logs.

### Installed product and atlas

[Theorem 18.8](PACKED.md) · [General emitter](pack.py) · [Fixed installed body](Packed.obl) · [Inputs and trace hashes](pack.json) · [Execution log](pack.log) · [Abstract diagonal and decoding laws](Packed.lean) · [Lean dependencies](Packed.log).

Open [atlas.html](atlas.html) locally. It is self-contained. The [data bundle](atlas.json) embeds the exact cases from the five source tables. [Generator](atlas.py), [template](template.html), [browser checks](render.py) and [render log](render.log). [Build record](atlas.log). The browser checks compare every compiled lane, all partial records and the two feedback trees with the source data. Static plates follow.

| Logic and compilation | Access and cost |
|---|---|
| [Atom graph](figures/atoms.png) | [Width and tree](figures/width.png) |
| [Compilation](figures/compile.png) | [Fixed unit actor](figures/feedback.png) |
| [Rejected square](figures/reject.png) | [Parity escape](figures/panel.png) |
| [Partial fibre](figures/force.png) | [Confidence](figures/holdout.png) |
| [Cross-atom failure](figures/cross.png) | [Packed installed product](figures/packed.png) |

### Full replay

Run `bash replay.sh` here with the surrounding `new/fork-beal` tree intact. [Script](replay.sh) uses the absolute environment variables from [Report 17](../reuse/README.md#replay) and the [original native kernel](../../native/README.md), with [StandardReplay](../../standard/README.md#unedited-native-certificates) and its dependencies on `LEAN_PATH`. Use Python 3.12 with Playwright, Node, Lean 4.36.0, mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and the Obelisk CLI whose digest appears in [native/run.log](native/run.log). Set `M` to that built mathlib checkout, `BIN` to the executable, `KERNEL` to the original kernel objects and `REPO` to a clone containing the pinned Holdout commit. The external Git objects and built environments are prerequisites, outside this archive. Browser replay compares PNG bytes, so use the same Chromium at `/usr/bin/chromium`, fonts and rasterization for byte equality. Each verifier runs without write flags. To regenerate figures intentionally use `python3 -IB atlas.py --write` followed by `python3 -IB render.py --write`. No tests depend on a physical device or on hosted execution.

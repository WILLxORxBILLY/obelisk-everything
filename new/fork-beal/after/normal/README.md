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

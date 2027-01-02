# Computational charge and handoff

[Code checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/d1377868117480d2c2bf2a3e9a966dc663ff3bc1/new/discovery-37) · [Individual receipts](ledger/) · [Summed bill](bill.json) · [Harness](../discovery-free/charge.py)

## Resource accounting

The initial campaign logged 62.906 wall seconds and 62.985 CPU seconds over 20 receipts. This includes exploratory trials, two failed assumptions, extraction, checking, drawing and native replay with a prepared build. The [local full replay](ledger/local.json) cost 41.012 seconds. The separate detached GitHub checkout of the code checkpoint verified all 68 manifest entries and repeated the full test in [41.320](ledger/remote.json) seconds, exiting zero with a clean tree. The final bill, detached receipt and these notes are packaging after that test.

| Selected operation | Wall seconds | Peak child KiB |
|---|---:|---:|
| Native compatibility replay, 2,426 judgments | 7.116 | 484656 |
| Reconstruction from ten ordered cases and comparison | 0.143 | 20904 |
| Pencil, previous 36 proof and first complete exclusion | 12.794 | 17868 |
| Pencil, 36, second exclusion with flip, block extraction and axiom-free Lean check | 13.173 | 343492 |
| Rust controls for both pair lists | 3.370 | 351340 |
| Fresh 38 synthesis with compilation and Rust checks | 2.415 | 137012 |

Rows overlap. [bill.py](bill.py) sums logged calls exactly once each. Peak RSS is the largest single-process peak reported for child jobs. Two failed calls are included. Restricting the first terminal search to supports with two internal hits retained solutions. Passing a multivalued tag to Boolean derive failed and was replaced by six explicit tag bits. An earlier successful count-only experiment suggested a panel but its sign records collided. The final verifier checks the stronger conditions.

The cost of this research also includes unmetered planning, edits, inspection, short exploratory shell work, source hydration, model inference and publication. There is no measured all-in total for these. Historical discovery and the [earlier 250.509 s cold build](../discovery-cost/cold.json) are separate. The general minimum-panel problem admits a standard test-cover formulation on pairs. Neither the finite enumeration nor its symmetry reduction implies a generic efficient synthesis method.

## Operational comparison

The new list contains 3, 7, 17 and 11 locations at distances 0, 1, 2 and 3 respectively. Its 38 indices alone need 38 bytes at one byte per grade. The route actors add 74 bytes in a one-byte-per-actor representation, plus starting reader numbers, route lengths and reference signs. This excludes decoder storage. A base-three transcript has at most 38 trits, or 61 bits rounded up, before compression. The state identifier needs 13 bits. A new decoder implementation and device timings were outside the fixed-reading question.

Under the same independent reset convention, the [existing adaptive policy](../discovery-recursion/STATE.md) uses at most 25 pullback turns and 19 reads. The new fixed implementation uses 74 turns and 38 reads. For serial additive charges p per reading and t per turn, nonnegative, this gives a saving of at least 19p+49t per state comparing these specific implementations before overhead. If incremental adaptive setup costs C and per-state control adds h, the break-even count is at most ceil(C/(19p+49t−h)) when C is nonnegative and the denominator positive. Installed width, parallel access, state lifetime, noise, resets and preparation may change the comparison. No wall-clock acquisition gain is established.

## Handoff

* **Joint acquisition and core concordance** can replace the 37–38 interval with 38 under the [exact scalar model](../discovery-recursion/STATE.md). Keep the order of the ten original cases for the sign reference. Consume [the routes](native/deployment.json) and [the 43 pairs](blocks.json). A different cost problem remains for minimizing total turns among optimal panels or for a moving atlas without resets.
* **Foundations and Lean** can use [Fibre.lean](Fibre.lean) as the axiom-free endpoint. The remaining formalization boundary is the derivation of those propositions from the signed-state action, the incidence lemma, the prior 36 exclusion and the finite orbit reductions.
* **Integration and papers** can cite the [paired checks](NATIVE.md) and [source reduction](AUDIT.md) separately. The ratio two concerns exact fixed versus worst-case adaptive observations. A three-turn limit per location allows multiple resets. The original force test needs a specified observation family and demand. A proof of necessity in that model does not choose those premises.

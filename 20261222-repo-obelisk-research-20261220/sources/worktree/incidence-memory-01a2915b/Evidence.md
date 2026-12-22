# Checks and reproduction

[Derivation](Proof.md) · [Explorer](index.html) · [Rendered preview](preview.png) · [Verification log](check.log)

All files are isolated in this study. From here, `bash verify.sh` rechecks Probe.lean, runs the two Python experiments with the pinned core and local programs, regenerates the explorer and checks it. `bash verify.sh full` first refreshes queries, fixture replays and language certification against the local workspace. Use `bash inspect.sh` to render the preview separately. The existing caches are read-only. No Lake build is needed.

* [Lean](Probe.lean) and [axiom output](proof/lean.log) cover 24 local declarations plus the existing recovery theorem. Statements cover the geometry, the two-order mixed-cut necessity, the table 12 construction, calibration, actual shared port, ordered setpoint handoff, field reversal, instantaneous failure and delayed recovery. The graph enumeration and the uniqueness proof for the two-order condition in the report are separate from these kernel checks.
* [Wire.obl](Wire.obl) builds the rival and both controlled turns from the original mixed comparisons. [Interpreter output](Wire.json) and [kernel certificate](Wire.cert.json) check six judgments including lossless intermediate decoding in one order, failed decoding in the other, and the collisions on each arm. The [generated file](Wire.lean) has 221 checked declarations. An initial generated proof exceeded the recursion depth. [The final generator](make.py) uses J²=id to simplify the first output and applies the last actor directly to the decoded first label. The last actor is zero or r, so its turn commutes with E. The final certificate passes with standard settings. The [native checker](native/wire.py) independently checks every row against the earlier rival.
* [Raw test](native/raw.py) uses the earlier raw-factor turn and F19 tables, verifying all 18 strict positions, their inverse, first returns and incoming bits. [Raw receipt](native/raw.receipt.json). The calibrated test uses the new .obl results and the [previous calibrated ordering](../admission-01a2915b/native/summary.json). It tests the full ordered action on all 16 ambient star targets and checks all 24 tables and all 362,880 uncalibrated bijections. [Data](native/results.json) · [Run log](native/log).
* [Native launcher](native/launch.py) records requests and pinned replays. Eleven finite computations have matching digest receipts. The [previous fixture replay log](proof/replays) covers 488 requests selected by the [replay script](replay.py). The native memory calculation minimizes the current reading under the specified successor actions. It is independent of whether the instantaneous target already factors through the reading.
* The [test harness](test.cjs) checks both wiring modes, all 36 position views, all 24 order panels and the reversal controls. [Audit](audit.py) verifies receipts, certificate hashes, the allowed kernel axiom list and links.

| Native view | Target or interpretation | Receipt |
|---|---|---|
| Raw pair | Incoming β after a possible turn | [raw](native/raw.receipt.json) |
| Calibrated pair | Next pair | [next](native/next.receipt.json) |
| Calibrated pair | Incoming β | [charge](native/charge.receipt.json) |
| Fixed low or high bank | β | [first](native/first.receipt.json) and [second](native/second.receipt.json) |
| Bank and known side | β | [fieldfirst](native/fieldfirst.receipt.json) and [fieldsecond](native/fieldsecond.receipt.json) |
| Current radial endpoint | β and future classes | [point](native/point.receipt.json) |
| Exterior only, two named actions | β | [exterior](native/exterior.receipt.json) |
| M-first mixed record | Input identity | [otherorder](native/otherorder.receipt.json) |
| Second radial reply | β with first-index equality probes | [delay](native/delay.receipt.json) |

Units and choices are explicit. One field bit means the choice of the two members of a strict mirror pair. A three-valued memory means the alphabet of an intermediate receiver after one observation. One continuation means one admitted successor, with no metric or duration attached. The finite dynamics and placement of symbols at depths are constructions for testing logical implication, not canon additions.

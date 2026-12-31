# A receipt in motion · Reports 30–32

[Interactive explorer](index.html) · [Five mathematical plates](evidence/plates.pdf) · [Law](../REPORT-30.md) · [Installation](../REPORT-31.md) · [Price and geometry](../REPORT-32.md) · [Replay log](evidence/replay.log)

Start at call 18 in rank six. Open **Certification** and compare 13,888 distinct ordered messages with zero specimens proved by their equations. Go to the end. Back on **Acquisition**, select **Most misses** or **All hits**. The controller always pays for 24 probes. The populated law address drives **Live turns**. Run to the end to inspect the restored work, then change the actor or the target. The **Junction** tab fixes the standard law and two real incoming requests. Discarding the middle removes the one bit that matters to undo. **Restoration** changes the unknown to a single starting specimen.

The explorer runs without a network. It contains every rank-four and rank-six law trajectory, both literal turn programs, all the selected price policies and four native junction traces. Its controls select inspection cases only. Live turns are reevaluated letter by letter in the browser. The junction shows native checkpoints. The host and the analytical rival counts are outside the executing object.

## Dependency atlas

| Result | Physical or mathematical premise | What was checked |
|---|---|---|
| $m=2t(t-1)$ certificate lower bound | Disclosed binary coordinates, alternating nondegenerate promise, only signed equations | [Lean parity argument](parity/Star.lean) proves `Star.certificate` for all $t$. [Proof map](parity/README.md). |
| Matching positive certificate | Chosen for **one** target, actual labels available | [Lean block](positive/Upper.lean) and [normalization](positive/Normalize.lean) prove `Receipt.upper` for every target. [Source](peer/positive/README.md) and [Node checker](peer/positive/verify.mjs) through rank 20. [Independent enumeration](positive/audit.py). |
| Adaptive price $2m$ | All pairs requestable, both answers readable, actual positive equations required | [Lean adversary](parity/Star.lean) proves `Star.worst`. [Pivot lemmas](law/Pivot.lean) support the [written general construction](../REPORT-30.md#4--exact-online-price-of-positive-delivery). [Controller](law/model.py) and [every trial](law/check.py) in ranks 4 and 6. No end-to-end Lean extraction of the controller. |
| Signed adaptive and fixed optima | No label advice, one returned bit per call | [Odd restriction and difference proof](../REPORT-30.md#3--signed-learning) and `Star.signed` for the omitted bit. [Decision tables and bit counts](law/results.json). |
| Fixed positive bank | Directed coverage with optional minimum-subset requirement | [Exhaustion](law/fixed.cpp) and [certificate](law/fixed.txt) give 12 at rank four. Rank six fixed optimum open. |
| Named operands and generated operands | Standard law, specified addresses, survival of earlier operands when reused | [Extra endpoints](positive/README.md), [Lean perturbation](positive/Repair.lean), [one extra seed](law/bridge.py), [formation schedules](law/seed.json). Generation cannot add literal ports. |
| Law and event certification | Authenticated delivery, agreement of the named evidence fibres | [Origin 27](peer/Origin27.md), [finite roster](peer/Origin30.md), [partition](peer/Origin31.md), [cycle test](peer/Network.md), [independent role acquisition](../REPORT-32.md#5--an-additional-sharp-calibration-price). |
| Exact finite realization | Finite trials, one feasible decoder and consistent controller, actual states and their joint permitted tuples | [31 §1](../REPORT-31.md#1--exact-criterion), written finite reachability proof building on [27](../REPORT-27.md). No claim about infinite-state decision. |
| Law enters a physical rail | Mixed hook, accessible recipient, blank and routed comparisons | [Cell lemmas](rails/Cell.lean), [native sensor](rails/sense.py), [installed cases](rails/sense.json), [exact ranges and bills](rails/ports.json). |
| Common law executor | External command and issue fabric, stored address, initialized binary wires, three fixed actors | [Gate compiler](rails/reuse.py), [literal execution costs](rails/reuse.json), [prior peak theorem](../REPORT-29.md). The pure reuse alphabet excludes acquisition. |
| Anonymous two-path return | Capture before release, correlated actor order and middle, four hit flags | [Native graph](rails/joint.py) and [checkpoints](rails/joint.json). The supplied law branch determines the standard experiment's **setup**, the measured rails determine the subsequent operations. |
| Weighted diagnosis and exact return | Known law and affine population for the integral, positive costs, total acts | [PRICE](peer/PRICE.md), [route proof](priced/README.md), [Lean path](priced/Path.lean), [sparse decision](priced/Sparse.lean), [six-site solver](priced/pathn.py), [explicit controllers](priced/controllers.json). |
| Observable count | Positive weights, adequate centered panel, same deterministic cuts | [32](../REPORT-32.md), [rational audit](law/count.py), [all prefixes](law/geometry.json), [calibration](../junction/geometry/GEOMETRY.md). |
| Related contracts | Recursive literal children, changing live name, closed walk parity | [Blueprint tree](peer/Blueprint.md), [access](peer/Access.md), [network](peer/NetworkBridges.md). Their costs belong to their own interfaces. |

## Replay and audit

Use `bash REPLAY.sh` at the root of the unpacked release. A clean build uses Cargo offline. In a repository with the specified Rust evaluator already compiled, set `B` to its absolute executable path and run `CHECK_REFS=1 bash verify.sh` here. The latter option compares the mirror with Git objects, which require the recorded peer commits locally. [Pins](pins.tsv) give local path, SHA-256, full revision and exact source path. [Initial](heads-start.tsv) and [subsequent](heads-final.tsv) remote snapshots record the research interval. Mirrored documents keep their original relative links. Resolve those at their source revisions.

To export a standalone complete rank-six graph from this directory run

```bash
python3 -B rails/joint.py 6 1 /tmp/First.obl
"$B" run /tmp/First.obl
```

Use 4 instead of 1 for the opposite actor order, or 4 in the rank field for the smaller device. The generated graph is the scheduled branch of the adaptive experiment. `rails/sense.py` separately replays the selection loop on live evaluator answers. The C++ cover algorithm, dynamic programs, serialized branch tables and browser are independent of the native evaluator's built-in assertions. Native test probes are instrumentation. They never select a branch. Program selection and authenticated external messaging are explicit extra interfaces.

The source archive includes prior work for context. Verification in this directory reruns this installment and its enumerated dependencies. [Versions](../CHECKS.md) · [Build script](package.sh) · [Offline runner](offline.sh).
